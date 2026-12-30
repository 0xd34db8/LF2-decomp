# Bare Ghidra Assembly Archive (`decompiled/ASM/`)

This directory holds **185** authentic, immutable x86-32 disassembly listings exported directly from `lf2.exe` by Ghidra headless ([`../../tools/ghidra_scripts/ExportAsm.java`](../../tools/ghidra_scripts/ExportAsm.java)). It mirrors [`../RAW/`](../RAW/README.md) 1:1 across all subsystem folders and is verified by [`../verify_asm_entries.py`](../verify_asm_entries.py).

---

## Why This Archive Exists

Ghidra's C decompiler output in [`../RAW/`](../RAW/README.md) occasionally omits:
- `__thiscall` `ECX` surface pointers passed to blitters (`0x0043f010`, `0x0043f310`, `0x0040be70`),
- Call arguments dropped by aggressive signature inference (`FUN_0043ee50()`, `FUN_00401290()`),
- Exact `.rdata` string literals or immediate bytes obscured behind overlapping `.rsrc` symbols.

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

## Binary Coverage & `.text` Exclusions

Across the entire `.text` section (`0x00401000`–`0x0044630A`), every non-padding (`0xCC`/`0x90`) byte outside the 185 exported instruction streams falls into one of three documented non-instruction or runtime/vendor categories:

1. **Inline `switch` Jump-Table `Data` Blocks Inside Game `.text`:**
   - `0x00403170`–`0x004031A3` (`52` bytes after `0x00402ec0` [`net/func_00402ec0_net_async_socket_msg.asm`](net/func_00402ec0_net_async_socket_msg.asm))
   - `0x0043BC44`–`0x0043BDC7` (`388` bytes after `0x0043b3d0` [`app/func_0043b3d0_wndproc.asm`](app/func_0043b3d0_wndproc.asm))
   - *Reason:* MSVC places 32-bit target-address arrays and 8-bit case-index tables inline after a function's `RET`. Ghidra's switch analyzer classifies those lookup arrays as `Data` outside `func.getBody()` (so pointer bytes are not mis-decoded as x86 opcodes) while labeling every resolved branch target (`caseD_*`) directly inside the `.asm` listing.
2. **3-Byte CRT Static-Initializer Identity Constructor (`0x00414440`–`0x00414442`):**
   - Bytes `8b c1 c3` (`MOV EAX, ECX; RET`): a compiler-emitted empty C++ default constructor returning `this`. Zero game routines `CALL` it; its sole incoming reference is a tail-jump (`jmp 0x00414440`) from the MSVC `_initterm` dynamic-initializer stub at `0x004462F0` (`mov ecx, 0x458af8; jmp 0x00414440`). Excluded alongside CRT startup stubs in both [`../functions.csv`](../functions.csv) and [`../RAW/`](../RAW/README.md).
3. **Non-Game `.text` Tail (`0x0043F37E`–`0x0044630A`, matching [`../RAW/`](../RAW/README.md)):**
   - **24 `import_thunk`s** (`0x0043F37E`–`0x0043F3F6` and `0x004450A0`–`0x004450AC`): 6-byte `JMP dword ptr [__imp_...]` Win32 DLL trampolines (`status=excluded`).
   - **35 internal `vendor_zlib` routines** (`0x0043F400`–`0x00444D00`): statically linked third-party `zlib 1.1.4` internals (`status=excluded`); only the 2 game-called top-level wrappers [`data/func_0043f4b0_zlib_compress.asm`](data/func_0043f4b0_zlib_compress.asm) (`0x0043f4b0`) and [`data/func_0043f4d0_zlib_uncompress.asm`](data/func_0043f4d0_zlib_uncompress.asm) (`0x0043f4d0`) are exported.
   - **MSVC 8.0 CRT & SEH runtime** (`0x00444D00`–`0x0044630A`): standard compiler startup, `/GS` security cookie, `_ftol2_sse`, SEH unwind handlers, and `_initterm` dynamic initializers.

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
