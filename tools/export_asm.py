#!/usr/bin/env python3
"""
Batch export authentic bare x86-32 assembly listings into decompiled/ASM/ using Ghidra headless.
Zero external dependencies (Python 3 standard library only).
"""

from __future__ import annotations

import argparse
import csv
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_PATH = ROOT / "decompiled" / "functions.csv"
RAW_PREFIX = "decompiled/RAW/"
ASM_ROOT = ROOT / "decompiled" / "ASM"
SCRIPTS_DIR = ROOT / "tools" / "ghidra_scripts"


def find_analyze_headless(ghidra_dir: str | None) -> Path:
    base = Path(ghidra_dir) if ghidra_dir else Path(os.environ.get("GHIDRA_INSTALL_DIR", ""))
    if not str(base):
        raise SystemExit(
            "Error: Ghidra directory not set. Pass --ghidra-dir or set GHIDRA_INSTALL_DIR."
        )
    candidates = [
        base / "support" / "analyzeHeadless.bat",
        base / "support" / "analyzeHeadless",
    ]
    for candidate in candidates:
        if candidate.is_file():
            return candidate.resolve()
    raise SystemExit(f"Error: analyzeHeadless not found under {base / 'support'}")


def normalize_addr(value: str) -> str:
    clean = value.strip().lower()
    if not clean.startswith("0x"):
        clean = "0x" + clean
    if not re.fullmatch(r"0x[0-9a-f]{1,8}", clean):
        raise SystemExit(f"Error: invalid hex address {value!r}")
    return f"0x{int(clean, 16):08x}"


def load_targets(subsystem: str | None, address: str | None) -> list[tuple[str, str, Path]]:
    if not CSV_PATH.is_file():
        raise SystemExit(f"Error: inventory CSV not found: {CSV_PATH}")

    addr_filter = normalize_addr(address) if address else None
    targets: list[tuple[str, str, Path]] = []

    with CSV_PATH.open("r", encoding="utf-8", newline="") as handle:
        for row in csv.DictReader(handle):
            raw_rel = (row.get("raw_file") or "").strip().replace("\\", "/")
            if not raw_rel:
                continue
            if subsystem and row.get("subsystem") != subsystem:
                continue
            row_addr = normalize_addr(row["address"])
            if addr_filter and row_addr != addr_filter:
                continue
            if not raw_rel.startswith(RAW_PREFIX) or not raw_rel.endswith(".c"):
                raise SystemExit(f"Error: unexpected raw_file path format: {raw_rel!r}")

            sub_rel = raw_rel[len(RAW_PREFIX) : -2] + ".asm"
            out_path = (ASM_ROOT / sub_rel).resolve()
            name = (row.get("name") or row.get("ghidra_name") or row_addr).strip()
            targets.append((row_addr, name, out_path))

    return targets


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Export bare x86-32 Ghidra disassembly for all RAW-tracked LF2 functions."
    )
    parser.add_argument(
        "--binary",
        default=os.environ.get("LF2_BINARY", ""),
        help="Path to the original lf2.exe binary (or set LF2_BINARY env var).",
    )
    parser.add_argument(
        "--ghidra-dir",
        default=os.environ.get("GHIDRA_INSTALL_DIR", ""),
        help="Path to Ghidra installation root (defaults to GHIDRA_INSTALL_DIR).",
    )
    parser.add_argument(
        "--subsystem",
        help="Optional subsystem filter (app, audio, core, data, gameplay, graphics, net).",
    )
    parser.add_argument(
        "--address",
        help="Optional single function entry address filter (e.g. 0x004246b0).",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the resolved target list without launching Ghidra.",
    )
    args = parser.parse_args()

    targets = load_targets(args.subsystem, args.address)
    if not targets:
        print("Error: no matching functions found in decompiled/functions.csv.", file=sys.stderr)
        return 1

    print(f"[*] Selected {len(targets)} target function(s) for ASM export.")
    if args.dry_run:
        for addr, name, out_path in targets:
            rel = out_path.relative_to(ROOT).as_posix()
            print(f"  {addr}  {name:<36}  -> {rel}")
        return 0

    if not args.binary:
        print("Error: pass --binary <path-to-lf2.exe> or set LF2_BINARY.", file=sys.stderr)
        return 1
    binary_path = Path(args.binary).resolve()
    if not binary_path.is_file():
        print(f"Error: binary not found: {binary_path}", file=sys.stderr)
        return 1

    analyze_headless = find_analyze_headless(args.ghidra_dir)

    with tempfile.TemporaryDirectory(prefix="lf2_ghidra_asm_") as tmp:
        tmp_dir = Path(tmp)
        manifest_path = tmp_dir / "manifest.tsv"
        with manifest_path.open("w", encoding="utf-8", newline="\n") as mf:
            for addr, name, out_path in targets:
                mf.write(f"{addr}\t{name}\t{out_path}\n")

        cmd = [
            str(analyze_headless),
            str(tmp_dir),
            "lf2_asm_proj",
            "-import",
            str(binary_path),
            "-scriptPath",
            str(SCRIPTS_DIR),
            "-postScript",
            "ExportAsm.java",
            str(manifest_path),
            "-deleteProject",
        ]
        print(f"[*] Running Ghidra headless exporter: {analyze_headless.name} ({len(targets)} entries)")
        proc = subprocess.run(cmd, check=False)
        if proc.returncode != 0:
            print(f"[FAIL] analyzeHeadless exited with code {proc.returncode}.", file=sys.stderr)
            return proc.returncode

    missing = [p for _, _, p in targets if not p.is_file() or p.stat().st_size == 0]
    if missing:
        print(f"[FAIL] {len(missing)} expected .asm file(s) missing or empty:", file=sys.stderr)
        for path in missing:
            print(f"  - {path}", file=sys.stderr)
        return 1

    print(f"[PASS] Exported and verified {len(targets)} authentic .asm file(s) into decompiled/ASM/.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
