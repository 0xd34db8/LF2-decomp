#!/usr/bin/env python3
"""
LF2 ASM Archive Integrity Verifier
Verifies that:
1. Every .asm listing in decompiled/ASM/ has a valid hex entry point in its filename.
2. Every filename entry point matches a verified Ghidra function entry in decompiled/verify_raw_entries.py.
3. No two .asm files represent the same entry point.
4. Every RAW-tracked entry in decompiled/functions.csv maps 1:1 to a matching .asm file.
5. Each .asm file is non-empty, uses LF line endings, contains its entry-address instruction line, and has no #include directives.
"""

from __future__ import annotations

import csv
import importlib.util
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CSV_PATH = ROOT / "decompiled" / "functions.csv"
RAW_PREFIX = "decompiled/RAW/"
ASM_DIR = ROOT / "decompiled" / "ASM"
RAW_VERIFIER = ROOT / "decompiled" / "verify_raw_entries.py"


def load_verified_entries() -> set[str]:
    spec = importlib.util.spec_from_file_location("_lf2_verify_raw", RAW_VERIFIER)
    if spec is None or spec.loader is None:
        raise RuntimeError(f"Could not load {RAW_VERIFIER}")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return {addr.lower() for addr in mod.VERIFIED_ENTRIES}


def main() -> int:
    if not ASM_DIR.is_dir():
        print(f"Error: ASM directory not found at {ASM_DIR}", file=sys.stderr)
        return 1

    verified_entries = load_verified_entries()
    asm_files = sorted(ASM_DIR.rglob("*.asm"))
    print(f"[*] Scanning {len(asm_files)} files in decompiled/ASM/...")

    errors: list[str] = []
    seen_rel_by_addr: dict[str, str] = {}

    for full_path in asm_files:
        rel = full_path.relative_to(ROOT).as_posix()
        filename = full_path.name
        match = re.search(r"00([0-9a-fA-F]{6})", filename)
        if not match:
            errors.append(f"{rel}: Missing hex virtual address in filename")
            continue

        short_hex = match.group(1).lower()
        addr_short = f"0x{short_hex}"
        addr_norm = f"0x00{short_hex}"

        if addr_short not in verified_entries:
            errors.append(f"{rel}: Address {addr_short} is NOT a verified Ghidra function entry!")

        if addr_norm in seen_rel_by_addr:
            errors.append(f"{rel}: Duplicate entry point {addr_norm} (already in {seen_rel_by_addr[addr_norm]})")
        else:
            seen_rel_by_addr[addr_norm] = rel

        raw_bytes = full_path.read_bytes()
        if not raw_bytes:
            errors.append(f"{rel}: File is empty (0 bytes)")
            continue
        if b"\r\n" in raw_bytes:
            errors.append(f"{rel}: Contains CRLF line endings (expected LF)")

        content = raw_bytes.decode("utf-8", errors="ignore")
        if re.search(r"^\s*#\s*include\b", content, re.MULTILINE):
            errors.append(f"{rel}: Contains unexpected #include directive")

        entry_line_re = re.compile(rf"^00{short_hex}  ", re.MULTILINE | re.IGNORECASE)
        if not entry_line_re.search(content):
            errors.append(f"{rel}: Missing entry instruction line matching '^00{short_hex}  '")

        if not re.search(rf"^; Entry: 0x00{short_hex}\b", content, re.MULTILINE | re.IGNORECASE):
            errors.append(f"{rel}: Missing header '; Entry: 0x00{short_hex}'")

    if CSV_PATH.is_file():
        expected_by_addr: dict[str, str] = {}
        with CSV_PATH.open("r", encoding="utf-8", newline="") as cf:
            for row in csv.DictReader(cf):
                raw_rel = (row.get("raw_file") or "").strip().replace("\\", "/")
                if not raw_rel:
                    continue
                if not raw_rel.startswith(RAW_PREFIX) or not raw_rel.endswith(".c"):
                    errors.append(f"functions.csv: Unexpected raw_file path {raw_rel!r}")
                    continue
                addr = row.get("address", "").strip().lower()
                expected_by_addr[addr] = "decompiled/ASM/" + raw_rel[len(RAW_PREFIX) : -2] + ".asm"

        for addr, exp_rel in sorted(expected_by_addr.items()):
            actual_rel = seen_rel_by_addr.get(addr)
            if actual_rel is None:
                errors.append(f"functions.csv: {addr} missing expected ASM file {exp_rel}")
            elif actual_rel != exp_rel:
                errors.append(f"functions.csv: {addr} ASM path {actual_rel!r} does not match expected {exp_rel!r}")

        for addr, actual_rel in sorted(seen_rel_by_addr.items()):
            if addr not in expected_by_addr:
                errors.append(f"{actual_rel}: Unexpected ASM file with no matching raw_file entry for {addr}")

    if errors:
        print(f"[FAIL] ASM archive integrity verification FAILED with {len(errors)} error(s):", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    print(
        f"[PASS] ASM archive integrity verified! All {len(asm_files)} files map 1:1 to RAW-tracked function entry points."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
