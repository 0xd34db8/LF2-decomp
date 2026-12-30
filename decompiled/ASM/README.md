# Bare Ghidra Assembly Archive (`decompiled/ASM/`)

This directory holds **185** authentic, immutable x86-32 disassembly listings exported directly from `lf2.exe` by Ghidra headless (`tools/ghidra_scripts/ExportAsm.java`). It mirrors [`../RAW/`](../RAW/README.md) 1:1 across all subsystem folders.

---

## Why This Archive Exists

Ghidra's C decompiler output in [`../RAW/`](../RAW/README.md) occasionally omits:
- `__thiscall` `ECX` surface pointers passed to blitters (`0x0043f010`, `0x0043f310`, `0x0040be70`),
- Call arguments dropped by aggressive signature inference (`FUN_0043ee50()`, `FUN_00401290()`),
- Exact `.rdata` string literals obscured behind overlapping `.rsrc` symbols.

Every `.asm` listing here preserves the exact instruction address, raw hex bytes, register moves (`MOV ECX, ...`, `PUSH ...`), Ghidra symbol names, and probed printable ASCII C-strings referenced by data operands. Treat all `.asm` files as **immutable forensic evidence**.

---

## Directory Layout

| Folder | Entries | Contents |
| :--- | :---: | :--- |
| `app/` | 45 | Menus, title/options, character select, tournaments, battle setup, stage/survival, replay HUD |
| `audio/` | 19 | DirectSound WAV loading/playback and DirectShow BGM manager |
| `core/` | 8 | PRNG, math helpers, and core state utilities |
| `data/` | 27 | `.dat`/`stage.dat`/`data.txt` loaders, replay cipher/pack, plus 2 `zlib 1.1.4` wrappers |
| `gameplay/` | 38 | AI controllers, physics, combat (`attack_process`), combos, camera bounds |
| `graphics/` | 40 | DirectDraw core, blitters, arena/background/scene renderers, HUD bars, text box |
| `net/` | 8 | WinSock setup, handshake, lobby input, and battle main loop |
| **Total** | **185** | **183 game routines + 2 `zlib 1.1.4` wrapper routines** |

---

## Regenerating & Verifying

Requires `GHIDRA_INSTALL_DIR` (or `--ghidra-dir`) and a local copy of `lf2.exe`:

```bash
# Preview the 185 target paths without invoking Ghidra
python tools/export_asm.py --dry-run

# Export all 185 authentic .asm listings via Ghidra headless
python tools/export_asm.py --binary <path-to-lf2.exe>

# Filter to a single subsystem or entry address
python tools/export_asm.py --binary <path-to-lf2.exe> --subsystem graphics
python tools/export_asm.py --binary <path-to-lf2.exe> --address 0x004246b0

# Verify 1:1 mapping against decompiled/functions.csv and RAW entry points
python decompiled/verify_asm_entries.py
```

---

## Listing Format

```text
; Function: <logical_name> (<ghidra_name>)
; Entry: 0x004xxxxx
; Size: <bytes> bytes

004xxxxx  <hex bytes>               <instruction>  ; <symbol>, str="<probed ASCII>"
```

- All files use UTF-8 encoding and LF (`\n`) line endings.
- Do not hand-edit `.asm` files; re-export via [`../../tools/export_asm.py`](../../tools/export_asm.py) if exporter formatting changes.
