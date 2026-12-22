#!/usr/bin/env python3
"""Batch headless differential verifier for Little Fighter 2 (.lfr) replays.

Runs `lifted/build/lf2.exe --verify-replay` across one or more `.lfr` files or
directories under dummy SDL2 video/audio drivers and summarizes per-file frame
execution, 150-frame HP checksum checks, first desync frame, and state digests.
"""

from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path
from typing import Any


def discover_lfr_files(targets: list[str]) -> tuple[list[Path], list[str]]:
    """Expand file/directory arguments into sorted unique `.lfr` Paths."""
    found: dict[Path, None] = {}
    missing: list[str] = []
    for raw in targets:
        p = Path(raw)
        if not p.exists():
            missing.append(raw)
            continue
        if p.is_file():
            if p.suffix.lower() == ".lfr":
                found[p.resolve()] = None
        else:
            for child in sorted(p.rglob("*")):
                if child.is_file() and child.suffix.lower() == ".lfr":
                    found[child.resolve()] = None
    return sorted(found.keys(), key=lambda x: str(x).lower()), missing


def build_verify_command(
    exe: Path,
    lfr_path: Path,
    json_out: Path,
    data_dir: Path | None = None,
    max_frames: int = 0,
) -> list[str]:
    """Build the command-line invocation for `--verify-replay`."""
    cmd = [
        str(exe),
        "--verify-replay",
        str(lfr_path),
        "--json-out",
        str(json_out),
    ]
    if data_dir is not None:
        cmd.extend(["--data-dir", str(data_dir)])
    if max_frames > 0:
        cmd.extend(["--max-frames", str(max_frames)])
    return cmd


def run_single_verify(
    exe: Path,
    lfr_path: Path,
    data_dir: Path | None = None,
    max_frames: int = 0,
    timeout: int = 120,
) -> dict[str, Any]:
    """Invoke the lifted verifier binary on one `.lfr` file and parse its report."""
    env = os.environ.copy()
    env["SDL_VIDEODRIVER"] = "dummy"
    env["SDL_AUDIODRIVER"] = "dummy"

    with tempfile.TemporaryDirectory(prefix="lf2_verify_") as tmpdir:
        report_path = Path(tmpdir) / "report.json"
        cmd = build_verify_command(exe, lfr_path, report_path, data_dir, max_frames)
        try:
            proc = subprocess.run(
                cmd,
                env=env,
                capture_output=True,
                text=True,
                timeout=timeout,
                check=False,
            )
        except subprocess.TimeoutExpired:
            return {
                "ok": False,
                "replay_path": str(lfr_path),
                "error_reason": f"Timed out after {timeout}s",
                "exit_code": -1,
                "total_frames": 0,
                "frames_executed": 0,
                "hp_checks_passed": 0,
                "hp_checks_failed": 0,
                "first_desync_frame": -1,
                "expected_hp_sum": 0,
                "actual_hp_sum": 0,
                "final_state_digest": "0x0000000000000000",
            }
        except OSError as exc:
            return {
                "ok": False,
                "replay_path": str(lfr_path),
                "error_reason": f"Failed to execute verifier: {exc}",
                "exit_code": -1,
                "total_frames": 0,
                "frames_executed": 0,
                "hp_checks_passed": 0,
                "hp_checks_failed": 0,
                "first_desync_frame": -1,
                "expected_hp_sum": 0,
                "actual_hp_sum": 0,
                "final_state_digest": "0x0000000000000000",
            }

        if report_path.is_file():
            try:
                data = json.loads(report_path.read_text(encoding="utf-8"))
                data["exit_code"] = proc.returncode
                if proc.returncode != 0:
                    data["ok"] = False
                return data
            except (json.JSONDecodeError, OSError) as exc:
                return {
                    "ok": False,
                    "replay_path": str(lfr_path),
                    "error_reason": f"Malformed JSON report: {exc}",
                    "exit_code": proc.returncode,
                    "total_frames": 0,
                    "frames_executed": 0,
                    "hp_checks_passed": 0,
                    "hp_checks_failed": 0,
                    "first_desync_frame": -1,
                    "expected_hp_sum": 0,
                    "actual_hp_sum": 0,
                    "final_state_digest": "0x0000000000000000",
                }

        reason = (proc.stderr or proc.stdout).strip().splitlines()
        msg = reason[-1] if reason else f"Exited with code {proc.returncode} without report"
        return {
            "ok": False,
            "replay_path": str(lfr_path),
            "error_reason": msg,
            "exit_code": proc.returncode,
            "total_frames": 0,
            "frames_executed": 0,
            "hp_checks_passed": 0,
            "hp_checks_failed": 0,
            "first_desync_frame": -1,
            "expected_hp_sum": 0,
            "actual_hp_sum": 0,
            "final_state_digest": "0x0000000000000000",
        }


def format_summary_table(results: list[dict[str, Any]]) -> str:
    """Format a compact ASCII table summarizing batch replay verification."""
    header = (
        f"{'File':<28} {'Result':<6} {'Frames':>13} {'HP Checks':>12} "
        f"{'Desync':>7} {'Digest':<18}"
    )
    sep = "-" * len(header)
    lines = [header, sep]
    for r in results:
        name = Path(r["replay_path"]).name
        if len(name) > 28:
            name = name[:25] + "..."
        status = "PASS" if r.get("ok") else "FAIL"
        frames = f"{r.get('frames_executed', 0)}/{r.get('total_frames', 0)}"
        checks = f"{r.get('hp_checks_passed', 0)}/{r.get('hp_checks_failed', 0)}"
        desync = str(r.get("first_desync_frame", -1))
        digest = str(r.get("final_state_digest", "0x0000000000000000"))
        lines.append(
            f"{name:<28} {status:<6} {frames:>13} {checks:>12} {desync:>7} {digest:<18}"
        )
        if not r.get("ok") and r.get("error_reason"):
            detail = r["error_reason"]
            if r.get("first_desync_frame", -1) >= 0:
                detail += (
                    f" (expected={r.get('expected_hp_sum', 0)}, "
                    f"actual={r.get('actual_hp_sum', 0)})"
                )
            lines.append(f"  -> {detail}")
    passed = sum(1 for r in results if r.get("ok"))
    lines.append(sep)
    lines.append(f"Summary: {passed}/{len(results)} passed, {len(results) - passed} failed.")
    return "\n".join(lines)


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Batch headless differential .lfr replay verifier for LF2."
    )
    parser.add_argument(
        "targets",
        nargs="+",
        help="One or more .lfr files or directories containing .lfr recordings.",
    )
    parser.add_argument(
        "--exe",
        default="lifted/build/lf2.exe",
        help="Path to lifted lf2.exe binary (default: lifted/build/lf2.exe).",
    )
    parser.add_argument(
        "--data-dir",
        default=None,
        help="Optional directory containing LF2 data/ assets for manifest loading.",
    )
    parser.add_argument(
        "--max-frames",
        type=int,
        default=0,
        help="Maximum frames to execute per replay (0 = full replay total_frames).",
    )
    parser.add_argument(
        "--json-out",
        default=None,
        help="Optional path to write the aggregate JSON parity report.",
    )
    parser.add_argument(
        "--timeout",
        type=int,
        default=120,
        help="Per-replay timeout in seconds (default: 120).",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)
    exe = Path(args.exe)
    if not exe.is_file():
        print(f"[ERROR] Verifier executable not found: {exe}", file=sys.stderr)
        return 2

    files, missing = discover_lfr_files(args.targets)
    for m in missing:
        print(f"[ERROR] Path not found: {m}", file=sys.stderr)
    if missing or not files:
        if not files and not missing:
            print("[ERROR] No .lfr replay files found.", file=sys.stderr)
        return 2

    data_dir = Path(args.data_dir) if args.data_dir else None
    results = [
        run_single_verify(exe, f, data_dir=data_dir, max_frames=args.max_frames, timeout=args.timeout)
        for f in files
    ]

    print(format_summary_table(results))

    if args.json_out:
        out_path = Path(args.json_out)
        out_path.parent.mkdir(parents=True, exist_ok=True)
        payload = {
            "total": len(results),
            "passed": sum(1 for r in results if r.get("ok")),
            "failed": sum(1 for r in results if not r.get("ok")),
            "results": results,
        }
        out_path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    return 0 if all(r.get("ok") for r in results) else 1


if __name__ == "__main__":
    raise SystemExit(main())
