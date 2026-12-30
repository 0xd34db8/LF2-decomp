# Parity & Headless Verification Architecture

`LF2-decomp` verifies mathematical and state-machine parity with `lf2.exe` without distributing proprietary freeware game assets (`data/`, `sprite/`, `bg/`, `sound/`, `bgm/`) in the repository or requiring an interactive desktop session in CI.

---

## 1. Current Verification Layers

### Compilable Legacy Archive (`decompiled/Compilable/test_legacy.c`)
- Exercises decompiled C routines directly against verified struct layouts (`sizeof` and `offsetof` assertions for `bdy_t`, `itr_t`, `opoint_t`, `bpoint_t`, `cpoint_t`, `wpoint_t`, `frame_t`, `file_t`, `object_t`, and `global_t`), circular PRNG (`0x00417170`), `zlib` + secondary replay cipher (`0x0043dd60` / `0x0043e620`), Rudolf teleport (`0x00403270`), AI decisions, combo recognizers, and the `0x0041bc90` battle frame tick.
- Executed via `mingw32-make -C decompiled/Compilable test`.

### Modernized Source Lift (`lifted/tests/` + 30-Frame Smoke Test)
- **16 standalone C++20 unit test binaries** (`verify_memory_maps`, `test_data_loader`, `test_graphics`, `test_entity_physics`, `test_combat_system`, `test_grapple_weapon`, `test_ai_controller`, `test_audio_system`, `test_bgm_system`, `test_stage_menu`, `test_network_sync`, `test_replay_system`, `test_tournament`, `test_battle_mode`, `test_survival_mode`, `test_options_control`) construct synthetic in-memory `file_t`, `frame_t`, `object_t`, and `global_t` fixtures to test deterministic behavior without proprietary `.dat` files on disk.
- **Headless 30-frame engine smoke test:** `lf2.exe --test --frames 30` initializes the SDL2 `app_t` core, validates cheat-code state machines (`lf2.net`, `herofighter.com`, `ABC`), and steps 30 frames cleanly under `SDL_VIDEODRIVER=dummy` and `SDL_AUDIODRIVER=dummy`.

---

## 2. Deterministic `.lfr` Replay Parity Roadmap

Little Fighter 2's replay format (`.lfr`, `0x0043dd60` / `0x0043e620`) is naturally suited for headless differential parity testing modeled on deterministic replay harnesses such as OpenRCT2's `ReplayTests`:

1. **Self-Contained Replay State:**
   - Every `.lfr` stream encodes the initial 3,000-byte circular PRNG table (`0x0044ff90`), slot/character configuration, **10-byte per-frame input records** (`+0x2B38 + frame * 10`), and periodic **150-frame cumulative active-HP checksums** (`+0x14B8 + (frame / 150) * 4`).
2. **Synthetic Headless Replay Runner:**
   - Construct minimal synthetic `file_t` character definitions in memory (no proprietary sprites required), record or load a deterministic `.lfr` fixture in `lifted/tests/`, step `step_battle_frame()` in headless mode without rendering, and assert frame-by-frame equivalence against the `decompiled/Compilable/` C reference implementation (`lf2_battle_frame_tick`).
3. **Mismatch Detection:**
   - Any divergence in HP checksums, object coordinates `(x, y, z)`, velocities, or `frame_id1` immediately surfaces the exact frame index and entity slot where lifted C++ behavior diverges from the decompiled x86 reference.

---

## 3. Binary Section, Initialized Globals & `zlib 1.1.4` Boundary

### PE Section Layout (`lf2.exe`, Image Base `0x00400000`)

| Section | Virtual Address Range | Raw Size | Notes |
| :--- | :--- | :--- | :--- |
| `.text` | `0x00401000`–`0x0044630A` | `0x46000` | Game code, statically linked `zlib 1.1.4`, import thunks, and MSVC CRT/SEH |
| `.rdata` | `0x00447000`–`0x0044C6C0` | `0x6000` | Read-only strings, obfuscated UI credits/URL (`0x00449204`–`0x004498D8`), `zlib` strings |
| `.data` | `0x0044D000`–`0x00459724` | `0x2000` | Initialized globals (`0x0044D000`–`0x0044EFFF`, 8,192 B); `.bss` zero-initialized tail (`0x0044F000`–`0x00459724`) |
| `.rsrc` | `0x0045A000`–`0x0074E2F0` | `0x2F5000` | Embedded `RT_BITMAP`, `RT_GROUP_ICON`, `RT_ICON`, and `RT_MANIFEST` resources |

All initialized `.rdata` and `.data` globals referenced by [`decompiled/Compilable/`](../decompiled/Compilable/) are reconciled against the shipped binary in [`legacy_globals.c`](../decompiled/Compilable/core/legacy_globals.c) and [`legacy_globals.h`](../decompiled/Compilable/include/legacy_globals.h) with `// GLOBAL: LF2 0x004xxxxx` annotations and startup assertions in [`test_legacy.c`](../decompiled/Compilable/test_legacy.c). Key verified tables include:
- **Obfuscated credits & URL (`.rdata`):** `0x00449204` (`http://www.LittleFighter.com`), `0x004498B8` (`1999-2008, all rights reserved`), `0x004498D8` (`by Marti Wong, Starsky Wong`), each encoded with `+(i & 3)`.
- **Audio & display defaults (`.data`):** `0x0044D000` = `100` (default BGM volume), `0x0044D014`/`0x0044D018` = `800×575` outer window size, `0x0044D78C`/`0x0044D790` = `794×550` client viewport, `0x0044D03C` = `30` (`0x1E` network/replay version byte).
- **Tournament & stage tables (`.data`):** `0x0044D080`..`0x0044D0FC` (initial 500 HP, `-1` slots, `0..7` seed order), `0x0044D120` (14-int bracket box dimensions), `0x0044D158` (112-int bracket coordinates), `0x0044D324` (10-entry random hero bag `{1,2,4,5,6,11,9,10,8,7}`).
- **Battle Mode preset tables (`.data`):** `0x0044D350` (11 unit IDs `{30,31,33,34,39,32,35,36,37,122,123}`), `0x0044D388` (5×11 preset total counts), `0x0044D468` (5×11 preset active counts), `0x0044D548`/`0x0044D5A0`/`0x0044D5F8`/`0x0044D650` (reserve/active arrays), `0x0044D6A8`/`0x0044D700` (quotas/caps), `0x0044D758`/`0x0044D75C` = `100` (defense multipliers).
- **Replay cipher & security cookie (`.data`):** `0x0044D7A0` (1,345-byte secondary cipher key, SHA-256 `a1e3e58e52cb7091bff6e1ea7ed8e14274b882f51134af69ca4ce0a72cc8613b`, verified byte-exact), `0x0044EEA4` = `0xBB40E64E` (initial MSVC `/GS` cookie).
- **Zero-initialized `.bss` note:** `0x0044FF90` (3,000-byte PRNG table) is zeroed on disk in `.data` and populated at runtime by `FUN_00422AC0`.

### Third-Party & Runtime Exclusions

Tracked in [`decompiled/functions.csv`](../decompiled/functions.csv) so coverage metrics measure authentic game logic cleanly:
- **Game code (`category=game`):** 183 verified entries.
- **Statically linked `zlib 1.1.4` (`category=vendor_zlib`):** 37 routines spanning `0x0043F400`–`0x00444D00` (banner strings at `0x0044A2B4`, `0x0044A2C0`, and `0x0044AF88`), with thin wrappers `0x0043F4B0` (`compress`) and `0x0043F4D0` (`uncompress`) preserved as `// LIBRARY:` entries in [`replay_cipher.c`](../decompiled/Compilable/data/replay_cipher.c).
- **Import thunks (`category=import_thunk`):** 24 thunks spanning `0x0043F37E`–`0x004450AC`.
- **Inline `switch` jump-table `Data` & CRT static-init empty ctor:** `0x00403170`–`0x004031A3` (`52` B after `0x00402EC0`) and `0x0043BC44`–`0x0043BDC7` (`388` B after `0x0043B3D0`) are compiler-emitted jump-table `Data` arrays (branch targets resolved inline in `decompiled/ASM/`); `0x00414440`–`0x00414442` (`3` B, `mov eax, ecx; ret`) is an uncalled empty default constructor jumped to solely by the `_initterm` thunk at `0x004462F0`.
- **MSVC CRT & SEH runtime:** `0x00444D00`–`0x0044630A` (excluded from game coverage).

### `zlib 1.1.4` vs System `zlib 1.3.1` `.lfr` Interoperability

System MSYS2 UCRT64 `zlib` (`1.3.1`) was audited directly against all 10 stock LF2 v2.0 `.lfr` recordings (`Demo_1on1.lfr`, `Demo_2on2.lfr`, `Demo_Battle.lfr`, `Demo_Stage_1.lfr`–`Demo_Stage_5.lfr`, `Demo_Survival.lfr`, `Demo_VS.lfr`):

| Stock Recording | Compressed Size (B) | RFC 1950 Header | Adler-32 Trailer | Uncompressed Size | `zlib 1.3.1` `compress()` Match |
| :--- | ---: | :--- | :--- | :--- | :--- |
| `Demo_1on1.lfr` | 10,607 | `78 9c` | `a9b2e3d8` | `0x630E18` | Bit-identical |
| `Demo_2on2.lfr` | 10,750 | `78 9c` | `87502af0` | `0x630E18` | Bit-identical |
| `Demo_Battle.lfr` | 12,537 | `78 9c` | `02317738` | `0x630E18` | Bit-identical |
| `Demo_Stage_1.lfr` | 12,849 | `78 9c` | `16af9bcb` | `0x630E18` | Bit-identical |
| `Demo_Stage_2.lfr` | 12,976 | `78 9c` | `9801f405` | `0x630E18` | Bit-identical |
| `Demo_Stage_3.lfr` | 16,643 | `78 9c` | `bd239b23` | `0x630E18` | Bit-identical |
| `Demo_Stage_4.lfr` | 14,504 | `78 9c` | `018a250e` | `0x630E18` | Bit-identical |
| `Demo_Stage_5.lfr` | 18,901 | `78 9c` | `c5f6e250` | `0x630E18` | Bit-identical |
| `Demo_Survival.lfr` | 21,686 | `78 9c` | `1ac4645b` | `0x630E18` | Bit-identical |
| `Demo_VS.lfr` | 11,642 | `78 9c` | `799f0f85` | `0x630E18` | Bit-identical |

**Result:** Both [`decompiled/Compilable/`](../decompiled/Compilable/data/replay_cipher.c) (`FUN_0043f4b0` / `FUN_0043f4d0`) and [`lifted/src/core/replay.cpp`](../lifted/src/core/replay.cpp) (`compress_replay_stream` / `decompress_replay_stream`) produce RFC 1950 `78 9c` streams (`Z_DEFAULT_COMPRESSION`, level 6) that are **10/10 bit-for-bit identical** to `zlib 1.1.4` output (identical compressed length, deflate blocks, and Adler-32 checksum) and fully bidirectional with the original `lf2.exe`. No vendored `zlib 1.1.4` copy is required in either build.

---

## 4. Headless Differential `.lfr` Verification Harness

### Single-Replay Verifier (`--verify-replay`)
[`lifted/src/app/main.cpp`](../lifted/src/app/main.cpp) exposes a headless verification mode using `SDL_VIDEODRIVER=dummy` and `SDL_AUDIODRIVER=dummy`:

```powershell
.\lifted\build\lf2.exe --verify-replay match.lfr --max-frames 300 --json-out report.json [--data-dir path\to\lf2]
```

What it verifies on every replay:
1. Unpacks the authentic `0x630E18`-byte replay block (`+0x144` total frame count, `+0x8C4` PRNG cursor, `+0x8C8` 3,000-byte PRNG table, and 18 initial entity slots).
2. Steps `step_battle_frame()` on every unpaused frame matching the `0x0041BC90` / `0x0043DC50` 1-record-per-frame playback cadence.
3. Validates every 150-frame active-HP sum (`+0x14B8 + (frame / 150) * 4`) and halts immediately with exit code `2` on any mismatch (`first_desync_frame`, `expected_hp_sum`, `actual_hp_sum`).
4. Computes an FNV-1a 64-bit per-frame state digest over `lf2_random_get_index()` and every active entity's `(x, y, z)`, velocities, `(hp, dark_hp, mp)`, and `frame_id1`, emitting a structured JSON report (all frames when `<= 512`, or initial/150-frame checkpoint/desync/final samples for longer replays).

### Batch Runner (`tools/verify_lfr_parity.py`)
[`tools/verify_lfr_parity.py`](../tools/verify_lfr_parity.py) is a zero-dependency Python CLI runner that discovers `.lfr` recordings across files or directories, invokes `lifted/build/lf2.exe --verify-replay` headlessly, prints a pass/fail table, and writes an optional aggregate JSON report:

```powershell
python tools/verify_lfr_parity.py path\to\recordings --data-dir path\to\lf2 --max-frames 300 --json-out summary.json
```

Covered by unit tests in [`tools/tests/test_verify_lfr_parity.py`](../tools/tests/test_verify_lfr_parity.py) and by the self-contained 170-frame combat/projectile/weapon deterministic regression test (`test_multiframe_combat_projectile_weapon_replay_parity`) in [`lifted/tests/test_replay_system.cpp`](../lifted/tests/test_replay_system.cpp), which asserts identical frame-by-frame digests across repeated runs and exact frame-150 desync detection on a tampered checksum.

### Full-Length Stock v2.0 Demo Parity Results (10/10 PASS)

Running `python tools/verify_lfr_parity.py <recordings_dir> --data-dir <lf2_dir>` with no `--max-frames` cap verifies every frame and every 150-frame active-HP checkpoint across all 10 stock LF2 v2.0 demo recordings (**139,422 frames**, **934 / 934** HP checkpoints passed, **0** desyncs):

| Demo | Mode | Frames Verified | 150-Frame HP Checkpoints | Final State Digest | Result |
| :--- | :--- | ---: | ---: | :--- | :--- |
| `Demo_1on1.lfr` | 1-on-1 Championship | `1527/1527` | `11/0` | `0x46cc1988a95df2d4` | PASS |
| `Demo_2on2.lfr` | 2-on-2 Championship | `1301/1301` | `9/0` | `0xe0a0f1867d5b6c9a` | PASS |
| `Demo_Battle.lfr` | Battle Mode | `6419/6419` | `43/0` | `0x958d195f9b9c6861` | PASS |
| `Demo_Stage_1.lfr` | Stage Mode 1 | `11864/11864` | `80/0` | `0x04a9fb088806bcf7` | PASS |
| `Demo_Stage_2.lfr` | Stage Mode 2 | `12117/12117` | `81/0` | `0x33ea78618448bfcf` | PASS |
| `Demo_Stage_3.lfr` | Stage Mode 3 | `20199/20199` | `135/0` | `0x97f0a718e3855c54` | PASS |
| `Demo_Stage_4.lfr` | Stage Mode 4 | `15891/15891` | `106/0` | `0xde82ec05a111f0af` | PASS |
| `Demo_Stage_5.lfr` | Stage Mode 5 | `30982/30982` | `207/0` | `0x566cb28ce0da4c5e` | PASS |
| `Demo_Survival.lfr` | Survival Stage | `35730/35730` | `239/0` | `0x5ebbeb0d364faa87` | PASS |
| `Demo_VS.lfr` | VS Mode | `3392/3392` | `23/0` | `0x8d661d18ec7e3579` | PASS |
| **Total** | **All 10 Stock Demos** | **`139422/139422`** | **`934/0`** | — | **10/10 PASS** |
