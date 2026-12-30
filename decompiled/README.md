# Decompiled Archive (Ghidra & x86 Disassembly)

This directory contains the decompiled logic and ground-truth pseudocode extracted from `lf2.exe` (v1.9c / v2.0a, 32-bit x86 MSVC++) using Ghidra and REA.

The archive contains the following suites and extracted artifacts:

```text
decompiled/
├── README.md        # Master directory index & architectural overview
├── ASM/             # Pristine bare Ghidra x86-32 disassembly listings (mirrors RAW)
│   ├── README.md    # Dedicated documentation for the bare assembly archive
│   ├── app/
│   ├── audio/
│   ├── core/
│   ├── data/
│   ├── gameplay/
│   ├── graphics/
│   └── net/
├── RAW/             # Pristine, untouched Ghidra decompiler exports
│   ├── README.md    # Dedicated documentation for the raw forensic suite
│   ├── app/
│   ├── audio/
│   ├── core/
│   ├── data/
│   ├── gameplay/
│   ├── graphics/
│   └── net/
├── Compilable/      # Self-contained, compilable legacy C suite
│   ├── README.md    # Dedicated documentation, compilation instructions & type map
│   ├── Makefile     # GNU Make build & verification harness rules
│   ├── test_legacy.c # Parity verification suite across decompiled subsystems
│   ├── include/     # legacy_types.h, legacy_globals.h, legacy_signatures.h
│   ├── app/
│   ├── audio/
│   ├── core/        # legacy_globals.c + core math routines
│   ├── data/
│   ├── gameplay/
│   ├── graphics/
│   └── net/
├── verify_asm_entries.py # Automated entry-address verifier for ASM listings
├── verify_raw_entries.py # Automated entry-address verifier for RAW exports
└── resources/       # Embedded PE resources extracted from the binary
    ├── icon/        # Application icon (lf2.ico)
    ├── manifest/    # Assembly dependency manifest (lf2.exe.manifest)
    └── ui/          # Bitmap image assets extracted from the PE resource table
```

---

## Suite Summary & Documentation

- **[`decompiled/ASM/`](ASM/README.md):**
  Houses the 185 pristine bare x86-32 disassembly listings exported directly from `lf2.exe` via Ghidra headless (`tools/export_asm.py`), mirroring `RAW/` 1:1 and verified via [`verify_asm_entries.py`](verify_asm_entries.py). Preserves instruction bytes, register moves (`ECX`/`PUSH`), symbols, and probed ASCII string literals omitted by C decompilation.
  *Read the full guide: [ASM/README.md](ASM/README.md)*

- **[`decompiled/RAW/`](RAW/README.md):**
  Houses the 185 pristine decompiler exports directly as emitted by Ghidra, verified 1:1 against genuine function entry points in `lf2.exe` via [`verify_raw_entries.py`](verify_raw_entries.py). Preserves raw `DAT_` pointers, synthetic registers (`in_ECX`), and original formatting without hand-written shortcuts. Serves as immutable forensic evidence for mathematical validation.
  *Read the full guide: [RAW/README.md](RAW/README.md)*

- **[`decompiled/Compilable/`](Compilable/README.md):**
  Houses the complete compilable legacy suite (75 library translation units + test runner) with synthetic types (`legacy_types.h`), calling convention bridges, external global memory declarations (`legacy_globals.h`), and binary-verified `.rdata`/`.data` initializers (`legacy_globals.c`). Compiles with 0 syntax or symbol errors under GCC and Clang.
  *Read the full guide: [Compilable/README.md](Compilable/README.md)*

- **[`decompiled/resources/`](resources/):**
  Houses raw resources extracted directly from inside the `lf2.exe` executable binary's Portable Executable (PE) `.rsrc` section:
  - **[`ui/`](resources/ui/):** Raw bitmap assets embedded internally within the binary's `RT_BITMAP` resource directory (unlike loose disk assets like `data/`, `bg/`, or `sprite/`).
  - **[`icon/`](resources/icon/):** Authentic 32x32 application icon (`lf2.ico`) reconstructed from the binary's `RT_GROUP_ICON` and `RT_ICON` tables.
  - **[`manifest/`](resources/manifest/):** Original CRT and MFC dependency manifest (`lf2.exe.manifest`) extracted from `RT_MANIFEST`.

- **Modern C++20 Port ([`lifted/`](../lifted/)):**
  The production engine rewrite in `lifted/` lifts the mathematical and physical state machine logic from these decompiled routines into clean, modern, portable C++20 with SDL2, completely independent of legacy Win32, DirectDraw, and DirectSound.

---

## Binary Section & Third-Party Boundary

| Range | Classification | Notes |
| :--- | :--- | :--- |
| `0x00401000`–`0x0043F310` | Game `.text` | 183 verified functions tracked in [`functions.csv`](functions.csv) |
| `0x0043F37E`–`0x004450AC` | Import thunks | 24 IAT thunks (`category=import_thunk`, excluded from game totals) |
| `0x0043F400`–`0x00444D00` | `zlib 1.1.4` | 37 static library routines (`category=vendor_zlib`); wrappers `0x0043F4B0` / `0x0043F4D0` |
| `0x00444D00`–`0x0044630A` | MSVC CRT / SEH | Runtime startup, cookie, and exception helpers (excluded) |
| `0x00447000`–`0x0044C6C0` | `.rdata` | Constants, obfuscated credits/URL, and `zlib 1.1.4` banners |
| `0x0044D000`–`0x0044EFFF` | Initialized `.data` | 8,192 B of static tables reconciled in [`legacy_globals.c`](Compilable/core/legacy_globals.c) |
| `0x0044F000`–`0x00459724` | `.bss` tail | Zero-initialized on disk (e.g., `0x0044FF90` PRNG table seeded at runtime) |

See [`../docs/PARITY_TESTING.md`](../docs/PARITY_TESTING.md) for the complete `.rdata`/`.data` audit summary and `zlib 1.1.4` vs `zlib 1.3.1` `.lfr` interoperability results (10/10 stock demos bit-for-bit identical).

---

## Master Function & Memory Address Index

| Virtual Address | Subsystem | Function / Purpose | RAW Suite | Compilable Suite |
| :--- | :--- | :--- | :--- | :--- |
| `0x00401000` | Graphics | DirectDraw object creation & cooperative level setup | [`RAW/graphics`](RAW/graphics/func_00401000_ddraw_create_init.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x00401090` | Graphics | DirectDraw flippable primary & attached backbuffer surface setup | [`RAW/graphics`](RAW/graphics/func_00401090_ddraw_create_flip_surfaces.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x00401110` | Graphics | DirectDraw windowed fake-flipper primary & offscreen surface creation | [`RAW/graphics`](RAW/graphics/func_00401110_ddraw_create_fake_flipper.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x004011d0` | Graphics | Windowed DirectDraw clipper attachment & window show setup | [`RAW/graphics`](RAW/graphics/func_004011d0_ddraw_init_windowed_clipper.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x00401250` | Graphics | DirectDraw surface color-fill blit helper | [`RAW/graphics`](RAW/graphics/func_00401250_ddraw_fill_surface.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x00401290` | Graphics | DirectDraw surface GDI TextOutA text renderer | [`RAW/graphics`](RAW/graphics/func_00401290_gdi_draw_text.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x00401300` | Graphics | Fullscreen multi-backbuffer DirectDraw configuration fallback chain | [`RAW/graphics`](RAW/graphics/func_00401300_ddraw_full_configure.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x004013d0` | Graphics | HBITMAP to DirectDraw surface StretchBlt copy helper | [`RAW/graphics`](RAW/graphics/func_004013d0_ddraw_copy_bitmap.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x004014e0` | Audio | RIFF WAVE sound buffer loader | [`RAW/audio`](RAW/audio/func_004014e0_sound_load_wav.c) | [`Compilable/audio`](Compilable/audio/sound_load_wav.c) |
| `0x00401970` | Audio | DirectSound subsystem initialization | [`RAW/audio`](RAW/audio/func_00401970_sound_init.c) | [`Compilable/audio`](Compilable/audio/sound_init.c) |
| `0x004019b0` | Audio | DirectSound device release & buffer cleanup | [`RAW/audio`](RAW/audio/func_004019b0_sound_cleanup.c) | [`Compilable/audio`](Compilable/audio/sound_init.c) |
| `0x00401a30` | Audio | DirectSound voice trigger | [`RAW/audio`](RAW/audio/func_00401a30_sound_play.c) | [`Compilable/audio`](Compilable/audio/sound_play.c) |
| `0x00401a80` | Graphics | DirectDraw backbuffer, primary surface & device release | [`RAW/graphics`](RAW/graphics/func_00401a80_ddraw_release.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x00401ae0` | Graphics | DirectDraw teardown & Win32 window destruction | [`RAW/graphics`](RAW/graphics/func_00401ae0_window_destroy.c) | [`Compilable/graphics`](Compilable/graphics/window_setup.c) |
| `0x00401b00` | Graphics | Windowed 794x550 Win32 window registration & creation | [`RAW/graphics`](RAW/graphics/func_00401b00_create_window_windowed.c) | [`Compilable/graphics`](Compilable/graphics/window_setup.c) |
| `0x00401bf0` | Graphics | Fullscreen topmost WS_POPUP Win32 window registration & creation | [`RAW/graphics`](RAW/graphics/func_00401bf0_create_window_fullscreen.c) | [`Compilable/graphics`](Compilable/graphics/window_setup.c) |
| `0x00401c90` | Audio | DirectShow COM filter graph init | [`RAW/audio`](RAW/audio/func_00401c90_bgm_init.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00401d30` | Audio | DirectShow interface release & graph teardown | [`RAW/audio`](RAW/audio/func_00401d30_bgm_close.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00401da0` | Audio | DirectShow media file render | [`RAW/audio`](RAW/audio/func_00401da0_bgm_load.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00401e90` | Audio | Media event loop & track rewind (looping) | [`RAW/audio`](RAW/audio/func_00401e90_bgm_loop.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00401f30` | Audio | Audio volume level configurator | [`RAW/audio`](RAW/audio/func_00401f30_bgm_volume.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00402000` | Audio | BGM stream playback stop | [`RAW/audio`](RAW/audio/func_00402000_bgm_stop.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00402020` | Audio | Master BGM playback dispatcher with cache check | [`RAW/audio`](RAW/audio/func_00402020_bgm_play.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00402100` | Audio | BGM playback pause & rewind to origin | [`RAW/audio`](RAW/audio/func_00402100_bgm_pause.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00402130` | Audio | Menu BGM selector & HUD text cycler | [`RAW/audio`](RAW/audio/func_00402130_bgm_menu.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x004025b0` | Audio | Play staged current track | [`RAW/audio`](RAW/audio/func_004025b0_bgm_play_current.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x004025d0` | Audio | Master track selector & stage randomizer | [`RAW/audio`](RAW/audio/func_004025d0_bgm_select.c) | [`Compilable/audio`](Compilable/audio/bgm_manager.c) |
| `0x00402810` | Audio | Master sound effects volume attenuator | [`RAW/audio`](RAW/audio/func_00402810_volume_adjust.c) | [`Compilable/audio`](Compilable/audio/sound_play.c) |
| `0x004028a0` | App | Recording screen HUD notifications & volume (includes `0x00402980` compat alias) | [`RAW/app`](RAW/app/func_004028a0_recording_notify.c) | [`Compilable/app`](Compilable/app/replay_notify.c) |
| `0x00402a60` | Network | Public vs RFC1918/loopback IPv4 string filter | [`RAW/net`](RAW/net/func_00402a60_net_is_public_ipv4.c) | [`Compilable/net`](Compilable/net/net_init.c) |
| `0x00402ad0` | Network | Local IP address & adapter resolution helper | [`RAW/net`](RAW/net/func_00402ad0_net_select_local_ip.c) | [`Compilable/net`](Compilable/net/net_init.c) |
| `0x00402b60` | Network | WinSock initialization & socket setup (includes `0x00402b80` compat alias) | [`RAW/net`](RAW/net/func_00402b60_net_init.c) | [`Compilable/net`](Compilable/net/net_init.c) |
| `0x00402d70` | Network | Network exit notice sender, socket close & WinSock teardown | [`RAW/net`](RAW/net/func_00402d70_net_close_and_exit.c) | [`Compilable/net`](Compilable/net/net_session.c) |
| `0x00402ec0` | Network | Async socket message dispatcher & `FD_ACCEPT` PRNG/slot handshake | [`RAW/net`](RAW/net/func_00402ec0_net_async_socket_msg.c) | [`Compilable/net`](Compilable/net/net_session.c) |
| `0x004031b0` | Network | Lobby IP address text input state constructor | [`RAW/net`](RAW/net/func_004031b0_net_lobby_input_ctor.c) | [`Compilable/net`](Compilable/net/net_lobby_input.c) |
| `0x004031d0` | Network | Lobby IP address text entry key message handler | [`RAW/net`](RAW/net/func_004031d0_net_lobby_key_msg.c) | [`Compilable/net`](Compilable/net/net_lobby_input.c) |
| `0x00403270` | Gameplay | Rudolf teleportation targeting logic | [`RAW/gameplay`](RAW/gameplay/func_00403270_teleport.c) | [`Compilable/gameplay`](Compilable/gameplay/teleport.c) |
| `0x004034e0` | Core | Fast integer absolute value computation | [`RAW/core`](RAW/core/func_004034e0_abs.c) | [`Compilable/core`](Compilable/core/abs.c) |
| `0x004034f0` | Gameplay | AI combat dodge / evasive roll maneuver & defense | [`RAW/gameplay`](RAW/gameplay/func_004034f0_ai_dodge.c) | [`Compilable/gameplay`](Compilable/gameplay/ai_process.c) |
| `0x00403a40` | Gameplay | AI character-specific special move decision tree | [`RAW/gameplay`](RAW/gameplay/func_00403a40_ai_char_special.c) | [`Compilable/gameplay`](Compilable/gameplay/ai_process.c) |
| `0x004061a0` | Gameplay | 1D interval coordinate betweenness test | [`RAW/gameplay`](RAW/gameplay/func_004061a0_is_between.c) | [`Compilable/gameplay`](Compilable/gameplay/object_init.c) |
| `0x004061d0` | Gameplay | Entity constructor & default state initialization | [`RAW/gameplay`](RAW/gameplay/func_004061d0_object_init.c) | [`Compilable/gameplay`](Compilable/gameplay/object_init.c) |
| `0x004064d0` | Gameplay | Firen + Freeze -> Firzen fusion check & transform (includes `0x004068b0` compat alias) | [`RAW/gameplay`](RAW/gameplay/func_004064d0_firzen_fusion.c) | [`Compilable/gameplay`](Compilable/gameplay/grapple_sync.c) |
| `0x00406a20` | Gameplay | Dynamic world object, projectile & particle spawner (slots `50..399`) | [`RAW/gameplay`](RAW/gameplay/func_00406a20_opoint_spawn.c) | [`Compilable/gameplay`](Compilable/gameplay/ai_process.c) |
| `0x00406ba0` | Gameplay | `hit_Fa` homing projectile & chase physics | [`RAW/gameplay`](RAW/gameplay/func_00406ba0_hit_fa_chase.c) | [`Compilable/gameplay`](Compilable/gameplay/ai_process.c) |
| `0x00408cb0` | Gameplay | AI weapon pickup, throw & drink decision helper (includes `0x00408ce0` compat alias) | [`RAW/gameplay`](RAW/gameplay/func_00408cb0_ai_weapon_decision.c) | [`Compilable/gameplay`](Compilable/gameplay/weapon_sync.c) |
| `0x004094b0` | Gameplay | Primary AI controller, target acquisition & state machine | [`RAW/gameplay`](RAW/gameplay/func_004094b0_ai_controller.c) | [`Compilable/gameplay`](Compilable/gameplay/ai_process.c) |
| `0x0040bbf0` | Data | Frame structure constructor & zeroing | [`RAW/data`](RAW/data/func_0040bbf0_frame_ctor.c) | [`Compilable/data`](Compilable/data/frame_ctor.c) |
| `0x0040bd90` | Data | Deduplicated `.dat` sound slot cache & DirectSound volume setup | [`RAW/data`](RAW/data/func_0040bd90_load_dat_sound_slot.c) | [`Compilable/data`](Compilable/data/load_dat_sound.c) |
| `0x0040be70` | Data | Sprite sheet UV cell coordinate calculator | [`RAW/data`](RAW/data/func_0040be70_calc_frame_coords.c) | [`Compilable/data`](Compilable/data/calc_frame_coords.c) |
| `0x0040bf30` | Graphics | Frame wait/next helper (`lf2_draw_object` sprite cell lookup) | [`RAW/graphics`](RAW/graphics/func_0040bf30_file_get_frame_width.c) | [`Compilable/graphics`](Compilable/graphics/draw_object.c) |
| `0x0040bfb0` | Graphics | Frame sprite sheet height lookup (`sub_h`) | [`RAW/graphics`](RAW/graphics/func_0040bfb0_file_get_frame_height.c) | [`Compilable/graphics`](Compilable/graphics/bg_surfaces.c) |
| `0x0040c030` | Graphics | Background parallax layer BMP surface loader | [`RAW/graphics`](RAW/graphics/func_0040c030_load_bg_surfaces.c) | [`Compilable/graphics`](Compilable/graphics/bg_surfaces.c) |
| `0x0040c0e0` | Graphics | Background parallax layer BMP surface deallocator | [`RAW/graphics`](RAW/graphics/func_0040c0e0_free_bg_surfaces.c) | [`Compilable/graphics`](Compilable/graphics/bg_surfaces.c) |
| `0x0040c160` | Data | Background descriptor (`bg.dat` / `bg.txt`) parser & checksum | [`RAW/data`](RAW/data/func_0040c160_load_bg_dat.c) | [`Compilable/data`](Compilable/data/load_bg_dat.c) |
| `0x0040c910` | Data | Encrypted `data\stage.dat` wave & enemy spawn table loader | [`RAW/data`](RAW/data/func_0040c910_stage_dat_loader.c) | [`Compilable/data`](Compilable/data/stage_dat_loader.c) |
| `0x0040d0a0` | Data | Character `.dat` file serializer | [`RAW/data`](RAW/data/func_0040d0a0_save_dat.c) | [`Compilable/data`](Compilable/data/save_dat.c) |
| `0x0040d940` | Data | Frame presence validation check on `.dat` slot | [`RAW/data`](RAW/data/func_0040d940_frame_present.c) | [`Compilable/data`](Compilable/data/frame_ctor.c) |
| `0x0040d960` | Gameplay | Per-object frame timer, sound trigger & `frame.next` advancement | [`RAW/gameplay`](RAW/gameplay/func_0040d960_object_frame_advance.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x0040de30` | Graphics | Sprite entity rendering, facing flip & palette blit | [`RAW/graphics`](RAW/graphics/func_0040de30_draw_entity.c) | [`Compilable/graphics`](Compilable/graphics/draw_object.c) |
| `0x0040e170` | Gameplay | Combo timer window (`== 5`) interruption check helper | [`RAW/gameplay`](RAW/gameplay/func_0040e170_combo_timer_check.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x0040e2d0` | Gameplay | Frame transition, HP/MP cost deduction & hit-state reset helper | [`RAW/gameplay`](RAW/gameplay/func_0040e2d0_frame_transition.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x0040e450` | Gameplay | 5-entry object input history shift register (`+0x408..+0x418`) | [`RAW/gameplay`](RAW/gameplay/func_0040e450_input_history_push.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x0040e490` | Gameplay | Per-object physics, velocity integration, gravity & ground landing | [`RAW/gameplay`](RAW/gameplay/func_0040e490_object_physics_tick.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x0040ef70` | Data | Master `.dat` script lexer & block parser | [`RAW/data`](RAW/data/func_0040ef70_load_dat.c) | [`Compilable/data`](Compilable/data/load_dat.c) |
| `0x004122f0` | Data | Master `data.txt` manifest loader & arena slot 99 initializer | [`RAW/data`](RAW/data/func_004122f0_load_data_txt.c) | [`Compilable/data`](Compilable/data/load_data_txt.c) |
| `0x00412800` | Gameplay | Special-move combo recognizer (`D > R > A` -> `hit_Fa`) | [`RAW/gameplay`](RAW/gameplay/func_00412800_combo_dra.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x004128f0` | Gameplay | Special-move combo recognizer (`D > L > A` -> `hit_Fa`) | [`RAW/gameplay`](RAW/gameplay/func_004128f0_combo_dla.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x004129e0` | Gameplay | Special-move combo recognizer (`D > U > A` -> `hit_Ua` + Louis transform) | [`RAW/gameplay`](RAW/gameplay/func_004129e0_combo_dua.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00412ac0` | Gameplay | Special-move combo recognizer (`D > D > A` -> `hit_Da` + Firzen counter reset) | [`RAW/gameplay`](RAW/gameplay/func_00412ac0_combo_dda.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00412ba0` | Gameplay | Special-move combo recognizer (`D > R > J` -> `hit_Fj`) | [`RAW/gameplay`](RAW/gameplay/func_00412ba0_combo_drj.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00412c90` | Gameplay | Special-move combo recognizer (`D > L > J` -> `hit_Fj`) | [`RAW/gameplay`](RAW/gameplay/func_00412c90_combo_dlj.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00412d80` | Gameplay | Special-move combo recognizer (`D > U > J` -> `hit_Uj`) | [`RAW/gameplay`](RAW/gameplay/func_00412d80_combo_duj.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00412e60` | Gameplay | Special-move combo recognizer (`D > D > J` -> `hit_Dj`) | [`RAW/gameplay`](RAW/gameplay/func_00412e60_combo_ddj.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00412f40` | Gameplay | Special-move combo recognizer (`D > J > A` -> `hit_ja`) | [`RAW/gameplay`](RAW/gameplay/func_00412f40_combo_dja.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x00413080` | Gameplay | Master per-object input/state tick & combo recognizer dispatcher | [`RAW/gameplay`](RAW/gameplay/func_00413080_object_input_tick.c) | [`Compilable/gameplay`](Compilable/gameplay/entity_tick.c) |
| `0x004143d0` | Data | Character file data structure constructor | [`RAW/data`](RAW/data/func_004143d0_file_ctor.c) | [`Compilable/data`](Compilable/data/file_ctor.c) |
| `0x00414450` | Data | Virtual key to ASCII input mapper for developer cipher CLI | [`RAW/data`](RAW/data/func_00414450_cipher_cli_vk_to_char.c) | [`Compilable/data`](Compilable/data/dat_cipher_cli.c) |
| `0x004146b0` | Data | Character `.dat` encryption cipher serializer | [`RAW/data`](RAW/data/func_004146b0_encrypt_dat.c) | [`Compilable/data`](Compilable/data/decrypt_dat.c) |
| `0x004148a0` | Data | 123-byte header skip & Vigenère cipher decrypter | [`RAW/data`](RAW/data/func_004148a0_decrypt_dat.c) | [`Compilable/data`](Compilable/data/decrypt_dat.c) |
| `0x00414a30` | Data | Decrypted `.dat` file exporter | [`RAW/data`](RAW/data/func_00414a30_decrypt_dat_to_file.c) | [`Compilable/data`](Compilable/data/decrypt_dat.c) |
| `0x00414b70` | Data | Interactive `.dat`/`.txt` developer encryption/decryption CLI | [`RAW/data`](RAW/data/func_00414b70_dat_cipher_cli.c) | [`Compilable/data`](Compilable/data/dat_cipher_cli.c) |
| `0x00415140` | Graphics | Consume latched virtual-key down state (`d` -> `u`) | [`RAW/graphics`](RAW/graphics/func_00415140_consume_key_press.c) | [`Compilable/graphics`](Compilable/graphics/bg_surfaces.c) |
| `0x00415160` | Graphics | Backbuffer solid color rectangle fill helper | [`RAW/graphics`](RAW/graphics/func_00415160_fill_color_rect.c) | [`Compilable/graphics`](Compilable/graphics/bg_surfaces.c) |
| `0x004151d0` | Graphics | Interactive developer frame, hitbox & attachment-point debugger | [`RAW/graphics`](RAW/graphics/func_004151d0_frame_debugger.c) | [`Compilable/graphics`](Compilable/graphics/frame_debugger.c) |
| `0x00416c70` | App | Secret character unlock toggle (`lf2.net`) & replay flag | [`RAW/app`](RAW/app/func_00416c70_unlock_chars_toggle.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416ca0` | App | Secret F-key unlock toggle (`herofighter.com`) & replay flag | [`RAW/app`](RAW/app/func_00416ca0_unlock_fkeys_toggle.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416cd0` | App | F4 match exit, recording cancel & replay restoration handler | [`RAW/app`](RAW/app/func_00416cd0_fkey_f4_exit.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416dd0` | App | F1 battle pause toggle handler | [`RAW/app`](RAW/app/func_00416dd0_fkey_f1_pause.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416df0` | App | F2 single-frame step handler | [`RAW/app`](RAW/app/func_00416df0_fkey_f2_step.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416e10` | App | F3 function-key lock handler | [`RAW/app`](RAW/app/func_00416e10_fkey_f3_lock.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416e30` | App | F5 simulation speed toggle handler | [`RAW/app`](RAW/app/func_00416e30_fkey_f5_speed.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416e60` | App | F6 unlimited MP toggle handler | [`RAW/app`](RAW/app/func_00416e60_fkey_f6_mp.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416eb0` | App | F7 HP/MP full recovery handler | [`RAW/app`](RAW/app/func_00416eb0_fkey_f7_recover.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416f10` | App | F8 sky weapon drop trigger handler | [`RAW/app`](RAW/app/func_00416f10_fkey_f8_weapons.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416f60` | App | F9 destroy items / stage enemies handler | [`RAW/app`](RAW/app/func_00416f60_fkey_f9_destroy.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00416fb0` | Audio | Positional audio panning calculator pass 1 | [`RAW/audio`](RAW/audio/func_00416fb0_sound_pan_calc_1.c) | [`Compilable/audio`](Compilable/audio/sound_play.c) |
| `0x00417090` | Audio | Positional audio panning calculator pass 2 | [`RAW/audio`](RAW/audio/func_00417090_sound_pan_calc_2.c) | [`Compilable/audio`](Compilable/audio/sound_play.c) |
| `0x00417170` | Core | 3,000-byte precomputed circular PRNG lookup | [`RAW/core`](RAW/core/func_00417170_random.c) | [`Compilable/core`](Compilable/core/random.c) |
| `0x004171c0` | Core | 1D coordinate interval overlap detector | [`RAW/core`](RAW/core/func_004171c0_overlap.c) | [`Compilable/core`](Compilable/core/overlap.c) |
| `0x00417200` | Gameplay | Broad-phase `itr` vs `bdy` 2D bounding box overlap test | [`RAW/gameplay`](RAW/gameplay/func_00417200_broadphase_overlap.c) | [`Compilable/gameplay`](Compilable/gameplay/slot_input.c) |
| `0x00417400` | Gameplay | 3D AABB hitbox intersection testing (`itr` vs `bdy`) | [`RAW/gameplay`](RAW/gameplay/func_00417400_does_attack_success.c) | [`Compilable/gameplay`](Compilable/gameplay/does_attack_success.c) |
| `0x00417f80` | Gameplay | Carried weapon `wpoint` sync, Milk/Beer drinking & throw | [`RAW/gameplay`](RAW/gameplay/func_00417f80_wpoint_process.c) | [`Compilable/gameplay`](Compilable/gameplay/weapon_sync.c) |
| `0x004187b0` | Gameplay | Grapple `cpoint` caught-target coordinate sync & injury | [`RAW/gameplay`](RAW/gameplay/func_004187b0_cpoint_process.c) | [`Compilable/gameplay`](Compilable/gameplay/grapple_sync.c) |
| `0x00418c30` | Gameplay | Grapple `cpoint` chain combos, Rudolf transform & throw | [`RAW/gameplay`](RAW/gameplay/func_00418c30_cpoint_chain.c) | [`Compilable/gameplay`](Compilable/gameplay/grapple_sync.c) |
| `0x00419380` | Gameplay | Master `400x400` pairwise collision pass & rest-timer update | [`RAW/gameplay`](RAW/gameplay/func_00419380_entity_tick.c) | [`Compilable/gameplay`](Compilable/gameplay/slot_input.c) |
| `0x004196f0` | Gameplay | Physics velocity/impulse averaging pass across 400 objects | [`RAW/gameplay`](RAW/gameplay/func_004196f0_velocity_average.c) | [`Compilable/gameplay`](Compilable/gameplay/slot_input.c) |
| `0x004197a0` | Gameplay | Remote/network input bits unpacking & flag latching | [`RAW/gameplay`](RAW/gameplay/func_004197a0_input_unpack_net.c) | [`Compilable/gameplay`](Compilable/gameplay/slot_input.c) |
| `0x004198f0` | Gameplay | Local player input bits latching & replay recording | [`RAW/gameplay`](RAW/gameplay/func_004198f0_input_latch_local.c) | [`Compilable/gameplay`](Compilable/gameplay/slot_input.c) |
| `0x00419a60` | Gameplay | Master per-slot controller / AI input dispatch & loop | [`RAW/gameplay`](RAW/gameplay/func_00419a60_input_ai_dispatch.c) | [`Compilable/gameplay`](Compilable/gameplay/slot_input.c) |
| `0x00419e40` | Gameplay | Global game manager state constructor / existence reset | [`RAW/gameplay`](RAW/gameplay/func_00419e40_global_ctor.c) | [`Compilable/gameplay`](Compilable/gameplay/object_init.c) |
| `0x00419e60` | Audio | Spatialized sound queue flush & DirectSound pan/volume dispatch | [`RAW/audio`](RAW/audio/func_00419e60_sound_flush.c) | [`Compilable/audio`](Compilable/audio/sound_play.c) |
| `0x0041a050` | Graphics | Default arena sky, building, fence & road parallax renderer | [`RAW/graphics`](RAW/graphics/func_0041a050_render_default_arena_bg.c) | [`Compilable/graphics`](Compilable/graphics/bg_surfaces.c) |
| `0x0041a250` | Graphics | Background update, parallax layer math & camera bounds (includes `0x0041a2dd` compat alias) | [`RAW/graphics`](RAW/graphics/func_0041a250_background_update.c) | [`Compilable/graphics`](Compilable/graphics/parallax_calc.c) |
| `0x0041a5a0` | Graphics | Master scene rendering dispatcher & Z-sorting pass | [`RAW/graphics`](RAW/graphics/func_0041a5a0_render_scene.c) | [`Compilable/graphics`](Compilable/graphics/draw_object.c) |
| `0x0041ae60` | Graphics | In-game 8-panel HUD portrait, HP, healing-blink & MP gauge renderer | [`RAW/graphics`](RAW/graphics/func_0041ae60_render_hud_bars.c) | [`Compilable/graphics`](Compilable/graphics/hud_render.c) |
| `0x0041b130` | Graphics | In-game mode & difficulty label HUD overlay | [`RAW/graphics`](RAW/graphics/func_0041b130_render_hud_status.c) | [`Compilable/graphics`](Compilable/graphics/hud_render.c) |
| `0x0041b390` | App | Replay author, info & elapsed/total timestamp HUD overlay | [`RAW/app`](RAW/app/func_0041b390_render_replay_hud.c) | [`Compilable/app`](Compilable/app/hud_overlays.c) |
| `0x0041b5d0` | Gameplay | Stage Z/X bounds clamp, entity despawn & smooth camera tracking | [`RAW/gameplay`](RAW/gameplay/func_0041b5d0_camera_stage_bounds.c) | [`Compilable/gameplay`](Compilable/gameplay/camera_stage_bounds.c) |
| `0x0041bc90` | Network | Master battle loop, lockstep pacing & input sampling (includes `0x0041c5f0` compat alias) | [`RAW/net`](RAW/net/func_0041bc90_battle_main_loop.c) | [`Compilable/net`](Compilable/net/net_lockstep.c) |
| `0x00422ac0` | Core | PRNG lookup table re-seed & LCG initialization | [`RAW/core`](RAW/core/func_00422ac0_prng_seed.c) | [`Compilable/core`](Compilable/core/random.c) |
| `0x00422b00` | App | Virtual Key to text name translation & font width adjustment | [`RAW/app`](RAW/app/func_00422b00_key_name.c) | [`Compilable/app`](Compilable/app/key_name.c) |
| `0x00422f60` | App | Virtual Key to ASCII char translation with shift/caps | [`RAW/app`](RAW/app/func_00422f60_vk_to_char.c) | [`Compilable/app`](Compilable/app/vk_to_char.c) |
| `0x00423230` | Data | Save player key config & grave-accent names (`control.txt`) | [`RAW/data`](RAW/data/func_00423230_control_save.c) | [`Compilable/data`](Compilable/data/control_txt.c) |
| `0x00423480` | Data | Load player key config & grave-accent names (`control.txt`) | [`RAW/data`](RAW/data/func_00423480_control_txt.c) | [`Compilable/data`](Compilable/data/control_txt.c) |
| `0x004236d0` | Graphics | Thread-safe background ad rotation & reload handler | [`RAW/graphics`](RAW/graphics/func_004236d0_display_mode.c) | [`Compilable/graphics`](Compilable/graphics/window_setup.c) |
| `0x004237e0` | Graphics | Ad-banner schedule timestamp validation & HTTP thread trigger | [`RAW/graphics`](RAW/graphics/func_004237e0_display_validate.c) | [`Compilable/graphics`](Compilable/graphics/window_setup.c) |
| `0x00423840` | App | Randomized menu splash background BMP resource loader | [`RAW/app`](RAW/app/func_00423840_menu_bg.c) | [`Compilable/app`](Compilable/app/menu_loading.c) |
| `0x00423910` | App | Menu splash background BMP surface deallocator | [`RAW/app`](RAW/app/func_00423910_menu_bg_free.c) | [`Compilable/app`](Compilable/app/menu_loading.c) |
| `0x00423940` | Graphics | In-game text box string rendering with shadow | [`RAW/graphics`](RAW/graphics/func_00423940_text_box.c) | [`Compilable/graphics`](Compilable/graphics/text_box.c) |
| `0x00423a70` | Graphics | Drop-shadowed text blit helper | [`RAW/graphics`](RAW/graphics/func_00423a70_text_shadow.c) | [`Compilable/graphics`](Compilable/graphics/text_box.c) |
| `0x00423b00` | App | Interactive main-menu ad banner, update prompt & click launcher | [`RAW/app`](RAW/app/func_00423b00_ad_banner_render.c) | [`Compilable/app`](Compilable/app/ad_banner.c) |
| `0x004242e0` | App | 33ms loading progress ticker, ad grid & cursor renderer | [`RAW/app`](RAW/app/func_004242e0_loading_progress_tick.c) | [`Compilable/app`](Compilable/app/menu_loading.c) |
| `0x004246b0` | App | Options & control configuration screen state machine | [`RAW/app`](RAW/app/func_004246b0_options_screen.c) | [`Compilable/app`](Compilable/app/options_screen.c) |
| `0x00429730` | App | Character select menu flow & replay filename formatting (includes `0x0042d080` compat alias) | [`RAW/app`](RAW/app/func_00429730_charmenu_flow.c) | [`Compilable/app`](Compilable/app/replay_filename.c) |
| `0x0042e100` | Gameplay | Master 4,000-line combat attack effect dispatcher | [`RAW/gameplay`](RAW/gameplay/func_0042e100_attack_process.c) | [`Compilable/gameplay`](Compilable/gameplay/attack_process.c) |
| `0x00431b70` | App | Menu player join & controller input polling | [`RAW/app`](RAW/app/func_00431b70_menu_input.c) | [`Compilable/app`](Compilable/app/menu_input.c) |
| `0x00431c70` | App | Menu input reset & keyboard buffer restore | [`RAW/app`](RAW/app/func_00431c70_menu_reset.c) | [`Compilable/app`](Compilable/app/menu_reset.c) |
| `0x00431d10` | App | Main menu navigation, replay loader & links | [`RAW/app`](RAW/app/func_00431d10_menu_main.c) | [`Compilable/app`](Compilable/app/menu_main.c) |
| `0x00432ab0` | App | Championship tournament bracket state machine | [`RAW/app`](RAW/app/func_00432ab0_tournament.c) | [`Compilable/app`](Compilable/app/tournament.c) |
| `0x00434ab0` | App | 2-on-2 championship tournament state machine | [`RAW/app`](RAW/app/func_00434ab0_tournament_2on2.c) | [`Compilable/app`](Compilable/app/tournament_2on2.c) |
| `0x00436fc0` | App | Stage/survival wave advance & player vitals recovery | [`RAW/app`](RAW/app/func_00436fc0_stage_advance.c) | [`Compilable/app`](Compilable/app/stage_advance.c) |
| `0x00437220` | App | Stage clear / survival game-over transition curtain | [`RAW/app`](RAW/app/func_00437220_survival_curtain.c) | [`Compilable/app`](Compilable/app/survival_curtain.c) |
| `0x00437400` | App | Unit spawn allocation & world object table insert | [`RAW/app`](RAW/app/func_00437400_spawn_unit.c) | [`Compilable/app`](Compilable/app/spawn_unit.c) |
| `0x00437860` | App | Battle status HUD, reinforcement waves & survival timer | [`RAW/app`](RAW/app/func_00437860_battle_status.c) | [`Compilable/app`](Compilable/app/battle_status.c) |
| `0x004389a0` | App | Selection cursor animated border renderer | [`RAW/app`](RAW/app/func_004389a0_draw_select_rect.c) | [`Compilable/app`](Compilable/app/draw_select_rect.c) |
| `0x00438ad0` | App | Outlined rectangle border renderer | [`RAW/app`](RAW/app/func_00438ad0_draw_border_rect.c) | [`Compilable/app`](Compilable/app/draw_border_rect.c) |
| `0x00438b40` | App | Master Battle Mode army & skirmish squad manager | [`RAW/app`](RAW/app/func_00438b40_battle_mode.c) | [`Compilable/app`](Compilable/app/battle_mode.c) |
| `0x0043a860` | App | Battle Mode HUD counters, formation strings & reserve reinforcement spawner | [`RAW/app`](RAW/app/func_0043a860_battle_mode_hud.c) | [`Compilable/app`](Compilable/app/hud_overlays.c) |
| `0x0043b3d0` | App | Win32 WindowProc, key table & cheat code recognizers | [`RAW/app`](RAW/app/func_0043b3d0_wndproc.c) | [`Compilable/app`](Compilable/app/wndproc.c) |
| `0x0043bdd0` | App | Win32 `CreateWindowEx` setup | [`RAW/app`](RAW/app/func_0043bdd0_create_window.c) | [`Compilable/app`](Compilable/app/create_window.c) |
| `0x0043bec0` | Graphics | DirectDraw 6 display mode initialization | [`RAW/graphics`](RAW/graphics/func_0043bec0_init_display.c) | [`Compilable/graphics`](Compilable/graphics/init_display.c) |
| `0x0043bf10` | Core | WinMM joystick enumeration, capture & calibration slot init | [`RAW/core`](RAW/core/func_0043bf10_joystick_init.c) | [`Compilable/core`](Compilable/core/joystick_init.c) |
| `0x0043c0c0` | Core | WinINet HTTP file downloader with primary/fallback URL retry | [`RAW/core`](RAW/core/func_0043c0c0_http_download.c) | [`Compilable/core`](Compilable/core/http_ad_thread.c) |
| `0x0043c240` | Core | Background ad-banner worker thread (`ad.php` & BMP downloader) | [`RAW/core`](RAW/core/func_0043c240_ad_thread_proc.c) | [`Compilable/core`](Compilable/core/http_ad_thread.c) |
| `0x0043c450` | Core | Thread-safe background ad-banner worker launcher | [`RAW/core`](RAW/core/func_0043c450_ad_thread_start.c) | [`Compilable/core`](Compilable/core/http_ad_thread.c) |
| `0x0043c4a0` | App | Parse `data/adinfo.txt` ad schedule & version configuration | [`RAW/app`](RAW/app/func_0043c4a0_ad_banner_init.c) | [`Compilable/app`](Compilable/app/ad_banner.c) |
| `0x0043c690` | App | Reset `data/adinfo.txt` and ad path globals to defaults | [`RAW/app`](RAW/app/func_0043c690_ad_info_reset.c) | [`Compilable/app`](Compilable/app/ad_banner.c) |
| `0x0043c710` | App | Save current ad schedule & version configuration to `data/adinfo.txt` | [`RAW/app`](RAW/app/func_0043c710_ad_info_save.c) | [`Compilable/app`](Compilable/app/ad_banner.c) |
| `0x0043c780` | Graphics | Parse `data/ad%d.txt` banner coordinates, timers & target URLs | [`RAW/graphics`](RAW/graphics/func_0043c780_load_ui_surfaces.c) | [`Compilable/graphics`](Compilable/graphics/bmp_surface.c) |
| `0x0043cc60` | Graphics | Load `sprite/sys/ad%d.bmp` UI surface & 11 sub-rectangle table | [`RAW/graphics`](RAW/graphics/func_0043cc60_load_ui_2_surface.c) | [`Compilable/graphics`](Compilable/graphics/bmp_surface.c) |
| `0x0043cf40` | App | WinMain entry point & 30.3 FPS game loop | [`RAW/app`](RAW/app/func_0043cf40_winmain.c) | [`Compilable/app`](Compilable/app/winmain.c) |
| `0x0043d230` | App | Non-blocking single-event Win32 message pump helper | [`RAW/app`](RAW/app/func_0043d230_win32_message_pump.c) | [`Compilable/app`](Compilable/app/menu_loading.c) |
| `0x0043d280` | Data | Free single replay heap buffer slot & clear pointer | [`RAW/data`](RAW/data/func_0043d280_replay_buffer_slot_free.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043d2a0` | Data | Replay recording & playback buffer deallocator | [`RAW/data`](RAW/data/func_0043d2a0_replay_buffers_free.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043d2c0` | App | Pack initial 18-slot match state, player names & PRNG table into 6.49 MB replay buffer | [`RAW/app`](RAW/app/func_0043d2c0_replay_pack_initial_state.c) | [`Compilable/app`](Compilable/app/replay_pack.c) |
| `0x0043db40` | Data | Per-frame 10-byte replay input recorder | [`RAW/data`](RAW/data/func_0043db40_replay_write_frame.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043dc50` | Data | Per-frame 10-byte replay input reader | [`RAW/data`](RAW/data/func_0043dc50_replay_read_frame.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043dd60` | Data | LF2 v2.0 replay save, zlib compression & secondary cipher | [`RAW/data`](RAW/data/func_0043dd60_replay_save.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043df00` | Data | Replay difficulty, player name & profile string restorer | [`RAW/data`](RAW/data/func_0043df00_replay_restore_cfg.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043dfa0` | Data | Replay memory buffer state unpacking & entity restoration | [`RAW/data`](RAW/data/func_0043dfa0_replay_unpack.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043e620` | Data | LF2 v2.0 replay load, secondary decipher & zlib inflation | [`RAW/data`](RAW/data/func_0043e620_replay_load.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043e860` | Graphics | DirectDraw primary & backbuffer surface lost check & restore | [`RAW/graphics`](RAW/graphics/func_0043e860_ddraw_check_surfaces.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x0043e890` | Graphics | DirectDraw full surface loss recovery & window re-init handler | [`RAW/graphics`](RAW/graphics/func_0043e890_ddraw_restore.c) | [`Compilable/graphics`](Compilable/graphics/ddraw_core.c) |
| `0x0043e8e0` | App | Fullscreen pixel-format probe & backbuffer clear helper | [`RAW/app`](RAW/app/func_0043e8e0_load_game_art_clear.c) | [`Compilable/app`](Compilable/app/menu_loading.c) |
| `0x0043e940` | App | DirectDraw primary/backbuffer page flip & windowed present | [`RAW/app`](RAW/app/func_0043e940_present_backbuffer.c) | [`Compilable/app`](Compilable/app/menu_loading.c) |
| `0x0043e9a0` | App | Game mode setup & developer cheat switches | [`RAW/app`](RAW/app/func_0043e9a0_game_mode_mgr.c) | [`Compilable/app`](Compilable/app/game_mode_mgr.c) |
| `0x0043ed10` | Graphics | Load BMP file or PE bitmap resource onto new DirectDraw surface | [`RAW/graphics`](RAW/graphics/func_0043ed10_ddraw_load_bitmap.c) | [`Compilable/graphics`](Compilable/graphics/bmp_surface.c) |
| `0x0043ee50` | Graphics | Allocate `0x1F50` BMP surface manager, load art & set color key | [`RAW/graphics`](RAW/graphics/func_0043ee50_load_bmp_surface.c) | [`Compilable/graphics`](Compilable/graphics/bmp_surface.c) |
| `0x0043ef50` | Graphics | Release DirectDraw surface held by `lf2_bmp_surf_t` manager | [`RAW/graphics`](RAW/graphics/func_0043ef50_release_surface.c) | [`Compilable/graphics`](Compilable/graphics/bmp_surface.c) |
| `0x0043ef70` | Graphics | 2D software clipping against screen boundaries | [`RAW/graphics`](RAW/graphics/func_0043ef70_clip_rect.c) | [`Compilable/graphics`](Compilable/graphics/clip_rect.c) |
| `0x0043f010` | Graphics | DirectDraw surface blit wrapper | [`RAW/graphics`](RAW/graphics/func_0043f010_surface_blit.c) | [`Compilable/graphics`](Compilable/graphics/surface_blit.c) |
| `0x0043f310` | Graphics | DirectDraw unclipped sub-rectangle surface blit helper | [`RAW/graphics`](RAW/graphics/func_0043f310_surface_subrect_blit.c) | [`Compilable/graphics`](Compilable/graphics/bmp_surface.c) |
| `0x0043f4b0` | Vendor | zlib `compress` buffer wrapper | [`RAW/data`](RAW/data/func_0043f4b0_zlib_compress.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
| `0x0043f4d0` | Vendor | zlib `uncompress` buffer wrapper | [`RAW/data`](RAW/data/func_0043f4d0_zlib_uncompress.c) | [`Compilable/data`](Compilable/data/replay_cipher.c) |
