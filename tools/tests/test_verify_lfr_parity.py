import io
import json
import subprocess
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest import mock

TOOLS_DIR = Path(__file__).resolve().parents[1]
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

import verify_lfr_parity as vlp  # noqa: E402


class VerifyLfrParityTests(unittest.TestCase):
    def test_discover_lfr_files_dedup_and_missing(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            root = Path(tmpdir)
            sub = root / "nested"
            sub.mkdir()
            a = root / "alpha.lfr"
            b = sub / "beta.LFR"
            c = root / "ignore.txt"
            a.write_bytes(b"a")
            b.write_bytes(b"b")
            c.write_bytes(b"c")

            files, missing = vlp.discover_lfr_files([str(root), str(a), str(root / "missing.lfr")])
            self.assertEqual(files, [a.resolve(), b.resolve()])
            self.assertEqual(missing, [str(root / "missing.lfr")])

    def test_build_verify_command_optional_flags(self) -> None:
        cmd = vlp.build_verify_command(
            Path("lf2.exe"),
            Path("match.lfr"),
            Path("out.json"),
            data_dir=Path("assets"),
            max_frames=300,
        )
        self.assertEqual(
            cmd,
            [
                "lf2.exe",
                "--verify-replay",
                "match.lfr",
                "--json-out",
                "out.json",
                "--data-dir",
                "assets",
                "--max-frames",
                "300",
            ],
        )

    def test_batch_all_pass_writes_aggregate_json_and_dummy_env(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            root = Path(tmpdir)
            exe = root / "lf2.exe"
            exe.write_bytes(b"")
            lfr1 = root / "one.lfr"
            lfr2 = root / "two.lfr"
            lfr1.write_bytes(b"1")
            lfr2.write_bytes(b"2")
            agg = root / "summary.json"
            seen_envs: list[dict[str, str]] = []

            def fake_run(cmd: list[str], env: dict[str, str], **kwargs):
                seen_envs.append(env)
                jout = Path(cmd[cmd.index("--json-out") + 1])
                lfr_arg = cmd[cmd.index("--verify-replay") + 1]
                jout.write_text(
                    json.dumps(
                        {
                            "ok": True,
                            "replay_path": lfr_arg,
                            "error_reason": "",
                            "total_frames": 170,
                            "frames_executed": 170,
                            "hp_checks_passed": 2,
                            "hp_checks_failed": 0,
                            "first_desync_frame": -1,
                            "expected_hp_sum": 0,
                            "actual_hp_sum": 0,
                            "final_state_digest": "0x0123456789abcdef",
                        }
                    ),
                    encoding="utf-8",
                )
                return subprocess.CompletedProcess(cmd, 0, "", "")

            buf = io.StringIO()
            with mock.patch.object(vlp.subprocess, "run", side_effect=fake_run):
                with redirect_stdout(buf):
                    rc = vlp.main([str(root), "--exe", str(exe), "--json-out", str(agg)])

            self.assertEqual(rc, 0)
            self.assertEqual(len(seen_envs), 2)
            for env in seen_envs:
                self.assertEqual(env["SDL_VIDEODRIVER"], "dummy")
                self.assertEqual(env["SDL_AUDIODRIVER"], "dummy")
            report = json.loads(agg.read_text(encoding="utf-8"))
            self.assertEqual(report["passed"], 2)
            self.assertEqual(report["failed"], 0)
            self.assertIn("Summary: 2/2 passed, 0 failed.", buf.getvalue())

    def test_desync_and_timeout_return_nonzero(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            root = Path(tmpdir)
            exe = root / "lf2.exe"
            exe.write_bytes(b"")
            lfr1 = root / "desync.lfr"
            lfr2 = root / "hang.lfr"
            lfr1.write_bytes(b"1")
            lfr2.write_bytes(b"2")

            def fake_run(cmd: list[str], env: dict[str, str], **kwargs):
                lfr_arg = cmd[cmd.index("--verify-replay") + 1]
                if lfr_arg.endswith("hang.lfr"):
                    raise subprocess.TimeoutExpired(cmd, timeout=5)
                jout = Path(cmd[cmd.index("--json-out") + 1])
                jout.write_text(
                    json.dumps(
                        {
                            "ok": False,
                            "replay_path": lfr_arg,
                            "error_reason": "HP checksum mismatch at 150-frame interval",
                            "total_frames": 170,
                            "frames_executed": 151,
                            "hp_checks_passed": 1,
                            "hp_checks_failed": 1,
                            "first_desync_frame": 150,
                            "expected_hp_sum": 999,
                            "actual_hp_sum": 950,
                            "final_state_digest": "0xdeadbeef00000000",
                        }
                    ),
                    encoding="utf-8",
                )
                return subprocess.CompletedProcess(cmd, 2, "", "")

            buf = io.StringIO()
            with mock.patch.object(vlp.subprocess, "run", side_effect=fake_run):
                with redirect_stdout(buf):
                    rc = vlp.main([str(lfr1), str(lfr2), "--exe", str(exe), "--timeout", "5"])

            self.assertEqual(rc, 1)
            out = buf.getvalue()
            self.assertIn("FAIL", out)
            self.assertIn("150", out)
            self.assertIn("expected=999, actual=950", out)
            self.assertIn("Timed out after 5s", out)
            self.assertIn("Summary: 0/2 passed, 2 failed.", out)


if __name__ == "__main__":
    unittest.main()
