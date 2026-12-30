# Untouched Ghidra Exports

This directory contains the **pristine, unmodified decompiler output** extracted directly from `lf2.exe` (v1.9c / v2.0a, 32-bit x86 MSVC++) using Ghidra and REA.

Every file in this directory corresponds 1:1 to a verified procedure entry point in the binary, validated by the automated verifier [`verify_raw_entries.py`](../verify_raw_entries.py). All files preserve authentic decompiler semantics as forensic ground truth without hand-written shortcuts.

---

## Directory Structure

```text
decompiled/RAW/
├── app/         # Window management, WinMain, WindowProc, game state transitions, replay setup
├── audio/       # DirectSound initialization, WAV streaming, 32-voice sound buffer management
├── core/        # Precomputed circular PRNG, mathematical utility routines, collision overlap
├── data/        # File I/O, Vigenère data decryption, stage/frame data loaders, control.txt
├── gameplay/    # Entity physics, state machines, combat hitbox collision, AI behavior trees
├── graphics/    # DirectDraw blitting, viewport clipping, parallax background scrolling
└── net/         # WinSock lockstep network protocol, packet serialization, desync verification
```

---

## Technical Characteristics & Ghidra Artifacts

Because these files are direct exports from the decompiler, they exhibit standard decompilation artifacts:
- **`in_ECX` Register Convention:** Functions utilizing the MSVC `__thiscall` convention receive the object pointer in the `ECX` register. In raw decompiler output, this appears as an uninitialized local variable `int in_ECX;`.
- **Global Data References (`DAT_`):** Absolute memory addresses referenced in the executable (e.g., `DAT_00451d48`, `DAT_00458438`) appear as undefined external symbols without explicit type declarations.
- **Synthetic Types:** Types such as `undefined1`, `undefined4`, `undefined8`, `byte`, and `float10` represent generic memory blocks or x87 floating-point registers.
- **Standard Library Inlining:** Several runtime calls (such as `_time64`, `sprintf`, `operator new`) are referenced directly with MSVC CRT mangling.
- **Omitted `__thiscall` `ECX` & Inferred Call Arguments:** In certain DirectDraw surface blitters (`0x0043f010`, `0x0043f310`, `0x0040be70`) and resource/text helpers (`0x0043ee50`, `0x00401290`), Ghidra's C decompiler strips the incoming `ECX` surface pointer or inferred parameters. Consult the sibling bare x86-32 disassembly archive in [`decompiled/ASM/`](../ASM/README.md) (which mirrors these 185 files 1:1) for exact register moves, stack pushes, and `.rdata` string literals, and see [`decompiled/README.md`](../README.md#binary-section--third-party-boundary) for documented `.text` exclusions.

For a buildable C target with all synthetic types, calling convention shims, and global memory mappings resolved, refer to the sibling [`decompiled/Compilable/`](../Compilable/) suite. For the modernized, cross-platform C++20 SDL2 implementation, refer to [`lifted/`](../../lifted/).

---

## Function Index (185 Decompiled Routines)

| Virtual Address | File Path | Subsystem | Original Routine Description |
| :--- | :--- | :--- | :--- |
| `0x00401000` | [`graphics/func_00401000_ddraw_create_init.c`](graphics/func_00401000_ddraw_create_init.c) | Graphics | DirectDraw startup, cooperative level & display mode setup (DDStartup) |
| `0x00401090` | [`graphics/func_00401090_ddraw_create_flip_surfaces.c`](graphics/func_00401090_ddraw_create_flip_surfaces.c) | Graphics | DirectDraw complex flipping primary & attached backbuffer surface creator |
| `0x00401110` | [`graphics/func_00401110_ddraw_create_fake_flipper.c`](graphics/func_00401110_ddraw_create_fake_flipper.c) | Graphics | DirectDraw windowed primary & offscreen backbuffer creator (DDCreateFakeFlipper) |
| `0x004011d0` | [`graphics/func_004011d0_ddraw_init_windowed_clipper.c`](graphics/func_004011d0_ddraw_init_windowed_clipper.c) | Graphics | Windowed fake-flipper creation, DirectDraw clipper attachment & ShowWindow |
| `0x00401250` | [`graphics/func_00401250_ddraw_fill_surface.c`](graphics/func_00401250_ddraw_fill_surface.c) | Graphics | DirectDraw full-surface solid color fill via Blt(DDBLT_COLORFILL) |
| `0x00401290` | [`graphics/func_00401290_gdi_draw_text.c`](graphics/func_00401290_gdi_draw_text.c) | Graphics | DirectDraw surface GetDC + GDI TextOutA string renderer |
| `0x00401300` | [`graphics/func_00401300_ddraw_full_configure.c`](graphics/func_00401300_ddraw_full_configure.c) | Graphics | Fullscreen DirectDraw double/single/fake-flipper fallback configuration (DDFullConfigure) |
| `0x004013d0` | [`graphics/func_004013d0_ddraw_copy_bitmap.c`](graphics/func_004013d0_ddraw_copy_bitmap.c) | Graphics | Copy GDI HBITMAP onto DirectDraw surface via StretchBlt (DDCopyBitmap) |
| `0x004014e0` | [`audio/func_004014e0_sound_load_wav.c`](audio/func_004014e0_sound_load_wav.c) | Audio | RIFF WAVE audio parser & secondary buffer allocation |
| `0x00401970` | [`audio/func_00401970_sound_init.c`](audio/func_00401970_sound_init.c) | Audio | DirectSound subsystem initialization |
| `0x004019b0` | [`audio/func_004019b0_sound_cleanup.c`](audio/func_004019b0_sound_cleanup.c) | Audio | DirectSound device release & buffer destruction |
| `0x00401a30` | [`audio/func_00401a30_sound_play.c`](audio/func_00401a30_sound_play.c) | Audio | Sound buffer playback cursor reset & voice trigger |
| `0x00401a80` | [`graphics/func_00401a80_ddraw_release.c`](graphics/func_00401a80_ddraw_release.c) | Graphics | DirectDraw surface release & interface cleanup |
| `0x00401ae0` | [`graphics/func_00401ae0_window_destroy.c`](graphics/func_00401ae0_window_destroy.c) | Graphics | Win32 main window destruction |
| `0x00401b00` | [`graphics/func_00401b00_create_window_windowed.c`](graphics/func_00401b00_create_window_windowed.c) | Graphics | Windowed display mode creation & viewport setup |
| `0x00401bf0` | [`graphics/func_00401bf0_create_window_fullscreen.c`](graphics/func_00401bf0_create_window_fullscreen.c) | Graphics | Fullscreen exclusive display mode window creation |
| `0x00401c90` | [`audio/func_00401c90_bgm_init.c`](audio/func_00401c90_bgm_init.c) | Audio | DirectShow COM Filter Graph & Interface Init |
| `0x00401d30` | [`audio/func_00401d30_bgm_close.c`](audio/func_00401d30_bgm_close.c) | Audio | DirectShow Graph Release & Cleanup |
| `0x00401da0` | [`audio/func_00401da0_bgm_load.c`](audio/func_00401da0_bgm_load.c) | Audio | DirectShow Media File Render & graph.log diagnostics |
| `0x00401e90` | [`audio/func_00401e90_bgm_loop.c`](audio/func_00401e90_bgm_loop.c) | Audio | DirectShow Media Seeking & Track Loop Check |
| `0x00401f30` | [`audio/func_00401f30_bgm_volume.c`](audio/func_00401f30_bgm_volume.c) | Audio | DirectShow Audio Volume Control (dB calculation) |
| `0x00402000` | [`audio/func_00402000_bgm_stop.c`](audio/func_00402000_bgm_stop.c) | Audio | DirectShow Playback Stop |
| `0x00402020` | [`audio/func_00402020_bgm_play.c`](audio/func_00402020_bgm_play.c) | Audio | DirectShow Playback Run & Graph Init Dispatch |
| `0x00402100` | [`audio/func_00402100_bgm_pause.c`](audio/func_00402100_bgm_pause.c) | Audio | DirectShow Playback Pause |
| `0x00402130` | [`audio/func_00402130_bgm_menu.c`](audio/func_00402130_bgm_menu.c) | Audio | BGM Track Selection HUD & Menu Input Handling |
| `0x004025b0` | [`audio/func_004025b0_bgm_play_current.c`](audio/func_004025b0_bgm_play_current.c) | Audio | Play Current Track Selection |
| `0x004025d0` | [`audio/func_004025d0_bgm_select.c`](audio/func_004025d0_bgm_select.c) | Audio | Stage / Boss / Random Track Selection |
| `0x00402810` | [`audio/func_00402810_volume_adjust.c`](audio/func_00402810_volume_adjust.c) | Audio | Master sound effects volume attenuator |
| `0x004028a0` | [`app/func_004028a0_recording_notify.c`](app/func_004028a0_recording_notify.c) | App | Recording screen HUD notifications & volume |
| `0x00402a60` | [`net/func_00402a60_net_is_public_ipv4.c`](net/func_00402a60_net_is_public_ipv4.c) | Network | Filter private/loopback/link-local IPv4 prefixes (10., 192.168, 169.254, 127) |
| `0x00402ad0` | [`net/func_00402ad0_net_select_local_ip.c`](net/func_00402ad0_net_select_local_ip.c) | Network | Scan hostent address list for first public IPv4 adapter via net_is_public_ipv4 |
| `0x00402b60` | [`net/func_00402b60_net_init.c`](net/func_00402b60_net_init.c) | Network | WinSock initialization, socket binding & WSAAsyncSelect |
| `0x00402d70` | [`net/func_00402d70_net_close_and_exit.c`](net/func_00402d70_net_close_and_exit.c) | Network | Send "Client want to EXIT." disconnect packet, close socket & WSACleanup |
| `0x00402ec0` | [`net/func_00402ec0_net_async_socket_msg.c`](net/func_00402ec0_net_async_socket_msg.c) | Network | WSAAsyncSelect handler for FD_ACCEPT handshake, PRNG sync, FD_READ/CONNECT/CLOSE |
| `0x004031b0` | [`net/func_004031b0_net_lobby_input_ctor.c`](net/func_004031b0_net_lobby_input_ctor.c) | Network | Network IP/lobby text field constructor (zeros state & length fields) |
| `0x004031d0` | [`net/func_004031d0_net_lobby_key_msg.c`](net/func_004031d0_net_lobby_key_msg.c) | Network | Network IP/lobby text field keystroke handler (alphanumeric, dot, backspace, enter) |
| `0x00403270` | [`gameplay/func_00403270_teleport.c`](gameplay/func_00403270_teleport.c) | Gameplay | Rudolf team teleportation coordinate resolution |
| `0x004034e0` | [`core/func_004034e0_abs.c`](core/func_004034e0_abs.c) | Core | Fast integer absolute value computation |
| `0x004034f0` | [`gameplay/func_004034f0_ai_dodge.c`](gameplay/func_004034f0_ai_dodge.c) | Gameplay | AI combat dodge / evasive roll maneuver & defense |
| `0x00403a40` | [`gameplay/func_00403a40_ai_char_special.c`](gameplay/func_00403a40_ai_char_special.c) | Gameplay | AI character-specific special move decision tree |
| `0x004061a0` | [`gameplay/func_004061a0_is_between.c`](gameplay/func_004061a0_is_between.c) | Gameplay | 1D interval coordinate betweenness test |
| `0x004061d0` | [`gameplay/func_004061d0_object_init.c`](gameplay/func_004061d0_object_init.c) | Gameplay | Entity constructor & default state initialization |
| `0x004064d0` | [`gameplay/func_004064d0_firzen_fusion.c`](gameplay/func_004064d0_firzen_fusion.c) | Gameplay | Firen + Freeze -> Firzen fusion collision check & transformation |
| `0x00406a20` | [`gameplay/func_00406a20_opoint_spawn.c`](gameplay/func_00406a20_opoint_spawn.c) | Gameplay | Dynamic world object, projectile & particle spawner (slots 50..399) |
| `0x00406ba0` | [`gameplay/func_00406ba0_hit_fa_chase.c`](gameplay/func_00406ba0_hit_fa_chase.c) | Gameplay | `hit_Fa` homing projectile & chase physics |
| `0x00408cb0` | [`gameplay/func_00408cb0_ai_weapon_decision.c`](gameplay/func_00408cb0_ai_weapon_decision.c) | Gameplay | AI weapon pickup, throw & drink decision helper |
| `0x004094b0` | [`gameplay/func_004094b0_ai_controller.c`](gameplay/func_004094b0_ai_controller.c) | Gameplay | Primary AI controller, target acquisition & state machine |
| `0x0040bbf0` | [`data/func_0040bbf0_frame_ctor.c`](data/func_0040bbf0_frame_ctor.c) | Data | Frame structure constructor & zeroing |
| `0x0040bd90` | [`data/func_0040bd90_load_dat_sound_slot.c`](data/func_0040bd90_load_dat_sound_slot.c) | Data | Deduplicated .dat WAV sound slot loader & cache lookup |
| `0x0040be70` | [`data/func_0040be70_calc_frame_coords.c`](data/func_0040be70_calc_frame_coords.c) | Data | Sprite sheet UV cell coordinate calculator |
| `0x0040bf30` | [`graphics/func_0040bf30_file_get_frame_width.c`](graphics/func_0040bf30_file_get_frame_width.c) | Graphics | Frame sprite cell width lookup from file_t sheet table |
| `0x0040bfb0` | [`graphics/func_0040bfb0_file_get_frame_height.c`](graphics/func_0040bfb0_file_get_frame_height.c) | Graphics | Frame sprite cell height lookup from file_t sheet table |
| `0x0040c030` | [`graphics/func_0040c030_load_bg_surfaces.c`](graphics/func_0040c030_load_bg_surfaces.c) | Graphics | Allocate and load DirectDraw BMP surfaces for a background slot |
| `0x0040c0e0` | [`graphics/func_0040c0e0_free_bg_surfaces.c`](graphics/func_0040c0e0_free_bg_surfaces.c) | Graphics | Release DirectDraw surfaces and free wrappers for a background slot |
| `0x0040c160` | [`data/func_0040c160_load_bg_dat.c`](data/func_0040c160_load_bg_dat.c) | Data | Decrypt and parse background bg.dat layer & parallax script |
| `0x0040c910` | [`data/func_0040c910_stage_dat_loader.c`](data/func_0040c910_stage_dat_loader.c) | Data | Decrypt and parse data\stage.dat stage, phase, wave & boss script |
| `0x0040d0a0` | [`data/func_0040d0a0_save_dat.c`](data/func_0040d0a0_save_dat.c) | Data | Character `.dat` file serializer |
| `0x0040d940` | [`data/func_0040d940_frame_present.c`](data/func_0040d940_frame_present.c) | Data | Frame presence validation check on `.dat` slot |
| `0x0040d960` | [`gameplay/func_0040d960_object_frame_advance.c`](gameplay/func_0040d960_object_frame_advance.c) | Gameplay | Per-object frame timer, sound trigger & `frame.next` advancement |
| `0x0040de30` | [`graphics/func_0040de30_draw_entity.c`](graphics/func_0040de30_draw_entity.c) | Graphics | Sprite entity rendering, facing flip & palette blit |
| `0x0040e170` | [`gameplay/func_0040e170_combo_timer_check.c`](gameplay/func_0040e170_combo_timer_check.c) | Gameplay | Combo timer window (`== 5`) interruption check helper |
| `0x0040e2d0` | [`gameplay/func_0040e2d0_frame_transition.c`](gameplay/func_0040e2d0_frame_transition.c) | Gameplay | Frame transition, MP cost deduction & hit-state reset helper |
| `0x0040e450` | [`gameplay/func_0040e450_input_history_push.c`](gameplay/func_0040e450_input_history_push.c) | Gameplay | 5-entry object input history shift register (`+0x408..+0x418`) |
| `0x0040e490` | [`gameplay/func_0040e490_object_physics_tick.c`](gameplay/func_0040e490_object_physics_tick.c) | Gameplay | Per-object physics, velocity integration, gravity, landing & opoint tick |
| `0x0040ef70` | [`data/func_0040ef70_load_dat.c`](data/func_0040ef70_load_dat.c) | Data | Master `.dat` script lexer & block parser |
| `0x004122f0` | [`data/func_004122f0_load_data_txt.c`](data/func_004122f0_load_data_txt.c) | Data | Master data\data.txt manifest parser (<object> & <background> loader) |
| `0x00412800` | [`gameplay/func_00412800_combo_dra.c`](gameplay/func_00412800_combo_dra.c) | Gameplay | Special-move combo recognizer (`D > R > A` -> `hit_Fa`) |
| `0x004128f0` | [`gameplay/func_004128f0_combo_dla.c`](gameplay/func_004128f0_combo_dla.c) | Gameplay | Special-move combo recognizer (`D > L > A` -> `hit_Fa`) |
| `0x004129e0` | [`gameplay/func_004129e0_combo_dua.c`](gameplay/func_004129e0_combo_dua.c) | Gameplay | Special-move combo recognizer (`D > U > A` -> `hit_Ua` + Louis armor break) |
| `0x00412ac0` | [`gameplay/func_00412ac0_combo_dda.c`](gameplay/func_00412ac0_combo_dda.c) | Gameplay | Special-move combo recognizer (`D > D > A` -> `hit_Da` + Firzen counter reset) |
| `0x00412ba0` | [`gameplay/func_00412ba0_combo_drj.c`](gameplay/func_00412ba0_combo_drj.c) | Gameplay | Special-move combo recognizer (`D > R > J` -> `hit_Fj`) |
| `0x00412c90` | [`gameplay/func_00412c90_combo_dlj.c`](gameplay/func_00412c90_combo_dlj.c) | Gameplay | Special-move combo recognizer (`D > L > J` -> `hit_Fj`) |
| `0x00412d80` | [`gameplay/func_00412d80_combo_duj.c`](gameplay/func_00412d80_combo_duj.c) | Gameplay | Special-move combo recognizer (`D > U > J` -> `hit_Uj`) |
| `0x00412e60` | [`gameplay/func_00412e60_combo_ddj.c`](gameplay/func_00412e60_combo_ddj.c) | Gameplay | Special-move combo recognizer (`D > D > J` -> `hit_Dj`) |
| `0x00412f40` | [`gameplay/func_00412f40_combo_dja.c`](gameplay/func_00412f40_combo_dja.c) | Gameplay | Special-move combo recognizer (`D > J > A` -> `hit_ja`) |
| `0x00413080` | [`gameplay/func_00413080_object_input_tick.c`](gameplay/func_00413080_object_input_tick.c) | Gameplay | Master per-object input/state tick & combo recognizer dispatcher |
| `0x004143d0` | [`data/func_004143d0_file_ctor.c`](data/func_004143d0_file_ctor.c) | Data | Character file data structure constructor |
| `0x00414450` | [`data/func_00414450_cipher_cli_vk_to_char.c`](data/func_00414450_cipher_cli_vk_to_char.c) | Data | Virtual-key to ASCII character translator for dat_cipher_cli |
| `0x004146b0` | [`data/func_004146b0_encrypt_dat.c`](data/func_004146b0_encrypt_dat.c) | Data | Character `.dat` encryption cipher serializer |
| `0x004148a0` | [`data/func_004148a0_decrypt_dat.c`](data/func_004148a0_decrypt_dat.c) | Data | 123-byte header skip & Vigenère cipher decrypter |
| `0x00414a30` | [`data/func_00414a30_decrypt_dat_to_file.c`](data/func_00414a30_decrypt_dat_to_file.c) | Data | Decrypted `.dat` file exporter |
| `0x00414b70` | [`data/func_00414b70_dat_cipher_cli.c`](data/func_00414b70_dat_cipher_cli.c) | Data | Interactive .dat encrypt/decrypt CLI tool ("Doing what ('E'=encrp, 'D'=decrp)?", helpme) |
| `0x00415140` | [`graphics/func_00415140_consume_key_press.c`](graphics/func_00415140_consume_key_press.c) | Graphics | Single-shot virtual key press consumer ('d' -> 'u' in DAT_00455378) |
| `0x00415160` | [`graphics/func_00415160_fill_color_rect.c`](graphics/func_00415160_fill_color_rect.c) | Graphics | Backbuffer solid-color rectangle fill via DirectDraw Blt(DDBLT_COLORFILL) |
| `0x004151d0` | [`graphics/func_004151d0_frame_debugger.c`](graphics/func_004151d0_frame_debugger.c) | Graphics | Frame debugger HUD, sprite rendering dispatch & box overlay |
| `0x00416c70` | [`app/func_00416c70_unlock_chars_toggle.c`](app/func_00416c70_unlock_chars_toggle.c) | App | Secret character unlock toggle (`lf2.net`) & replay unlock flag |
| `0x00416ca0` | [`app/func_00416ca0_unlock_fkeys_toggle.c`](app/func_00416ca0_unlock_fkeys_toggle.c) | App | Secret F-key unlock toggle (`herofighter.com`) & replay unlock flag |
| `0x00416cd0` | [`app/func_00416cd0_fkey_f4_exit.c`](app/func_00416cd0_fkey_f4_exit.c) | App | F4 match exit, recording cancel & replay restoration handler |
| `0x00416dd0` | [`app/func_00416dd0_fkey_f1_pause.c`](app/func_00416dd0_fkey_f1_pause.c) | App | F1 battle pause toggle handler |
| `0x00416df0` | [`app/func_00416df0_fkey_f2_step.c`](app/func_00416df0_fkey_f2_step.c) | App | F2 single-frame step handler |
| `0x00416e10` | [`app/func_00416e10_fkey_f3_lock.c`](app/func_00416e10_fkey_f3_lock.c) | App | F3 function-key lock handler |
| `0x00416e30` | [`app/func_00416e30_fkey_f5_speed.c`](app/func_00416e30_fkey_f5_speed.c) | App | F5 simulation speed toggle handler |
| `0x00416e60` | [`app/func_00416e60_fkey_f6_mp.c`](app/func_00416e60_fkey_f6_mp.c) | App | F6 unlimited MP toggle handler |
| `0x00416eb0` | [`app/func_00416eb0_fkey_f7_recover.c`](app/func_00416eb0_fkey_f7_recover.c) | App | F7 HP/MP full recovery handler |
| `0x00416f10` | [`app/func_00416f10_fkey_f8_weapons.c`](app/func_00416f10_fkey_f8_weapons.c) | App | F8 sky weapon drop trigger handler |
| `0x00416f60` | [`app/func_00416f60_fkey_f9_destroy.c`](app/func_00416f60_fkey_f9_destroy.c) | App | F9 destroy items / stage enemies handler |
| `0x00416fb0` | [`audio/func_00416fb0_sound_pan_calc_1.c`](audio/func_00416fb0_sound_pan_calc_1.c) | Audio | Positional audio panning calculator pass 1 |
| `0x00417090` | [`audio/func_00417090_sound_pan_calc_2.c`](audio/func_00417090_sound_pan_calc_2.c) | Audio | Positional audio panning calculator pass 2 |
| `0x00417170` | [`core/func_00417170_random.c`](core/func_00417170_random.c) | Core | 3,000-byte precomputed circular PRNG lookup |
| `0x004171c0` | [`core/func_004171c0_overlap.c`](core/func_004171c0_overlap.c) | Core | 1D coordinate interval overlap detector |
| `0x00417200` | [`gameplay/func_00417200_broadphase_overlap.c`](gameplay/func_00417200_broadphase_overlap.c) | Gameplay | Broad-phase `itr` vs `bdy` 2D bounding box overlap pre-check |
| `0x00417400` | [`gameplay/func_00417400_does_attack_success.c`](gameplay/func_00417400_does_attack_success.c) | Gameplay | 3D AABB hitbox intersection testing (itr vs bdy) |
| `0x00417f80` | [`gameplay/func_00417f80_wpoint_process.c`](gameplay/func_00417f80_wpoint_process.c) | Gameplay | Held weapon wpoint anchor synchronization |
| `0x004187b0` | [`gameplay/func_004187b0_cpoint_process.c`](gameplay/func_004187b0_cpoint_process.c) | Gameplay | Grapple cpoint caught anchor synchronization |
| `0x00418c30` | [`gameplay/func_00418c30_cpoint_chain.c`](gameplay/func_00418c30_cpoint_chain.c) | Gameplay | Grapple cpoint throw release & damage chaining |
| `0x00419380` | [`gameplay/func_00419380_entity_tick.c`](gameplay/func_00419380_entity_tick.c) | Gameplay | Master 400x400 pairwise collision pass & rest-timer reset |
| `0x004196f0` | [`gameplay/func_004196f0_velocity_average.c`](gameplay/func_004196f0_velocity_average.c) | Gameplay | Physics velocity/impulse averaging pass across 400 objects |
| `0x004197a0` | [`gameplay/func_004197a0_input_unpack_net.c`](gameplay/func_004197a0_input_unpack_net.c) | Gameplay | Remote/network input bits unpacking & flag latching |
| `0x004198f0` | [`gameplay/func_004198f0_input_latch_local.c`](gameplay/func_004198f0_input_latch_local.c) | Gameplay | Local player input bits latching & replay recording |
| `0x00419a60` | [`gameplay/func_00419a60_input_ai_dispatch.c`](gameplay/func_00419a60_input_ai_dispatch.c) | Gameplay | Master per-slot controller / AI input dispatch & loop |
| `0x00419e40` | [`gameplay/func_00419e40_global_ctor.c`](gameplay/func_00419e40_global_ctor.c) | Gameplay | Global game manager state constructor / existence reset |
| `0x00419e60` | [`audio/func_00419e60_sound_flush.c`](audio/func_00419e60_sound_flush.c) | Audio | Spatialized sound queue flush & DirectSound pan/volume dispatch |
| `0x0041a050` | [`graphics/func_0041a050_render_default_arena_bg.c`](graphics/func_0041a050_render_default_arena_bg.c) | Graphics | Built-in fallback arena background & perspective grid renderer |
| `0x0041a250` | [`graphics/func_0041a250_background_update.c`](graphics/func_0041a250_background_update.c) | Graphics | Background update, parallax scrolling layer calculation & camera bounds |
| `0x0041a5a0` | [`graphics/func_0041a5a0_render_scene.c`](graphics/func_0041a5a0_render_scene.c) | Graphics | Master scene rendering dispatcher & Z-sorting pass |
| `0x0041ae60` | [`graphics/func_0041ae60_render_hud_bars.c`](graphics/func_0041ae60_render_hud_bars.c) | Graphics | In-game HUD HP/MP gauge bar renderer |
| `0x0041b130` | [`graphics/func_0041b130_render_hud_status.c`](graphics/func_0041b130_render_hud_status.c) | Graphics | In-game HUD player status & score renderer |
| `0x0041b390` | [`app/func_0041b390_render_replay_hud.c`](app/func_0041b390_render_replay_hud.c) | App | Replay playback HUD overlay renderer (author, info & elapsed/total timer) |
| `0x0041b5d0` | [`gameplay/func_0041b5d0_camera_stage_bounds.c`](gameplay/func_0041b5d0_camera_stage_bounds.c) | Gameplay | Stage camera bounds, phase scroll lock & enemy wave spawner |
| `0x0041bc90` | [`net/func_0041bc90_battle_main_loop.c`](net/func_0041bc90_battle_main_loop.c) | Network | Master battle main loop, lockstep frame pacing & input sampling |
| `0x00422ac0` | [`core/func_00422ac0_prng_seed.c`](core/func_00422ac0_prng_seed.c) | Core | PRNG lookup table re-seed & linear congruential init |
| `0x00422b00` | [`app/func_00422b00_key_name.c`](app/func_00422b00_key_name.c) | App | Virtual Key to text name translation & width adjust |
| `0x00422f60` | [`app/func_00422f60_vk_to_char.c`](app/func_00422f60_vk_to_char.c) | App | Virtual Key to ASCII char translation with shift/caps |
| `0x00423230` | [`data/func_00423230_control_save.c`](data/func_00423230_control_save.c) | Data | Save key configuration to control.txt |
| `0x00423480` | [`data/func_00423480_control_txt.c`](data/func_00423480_control_txt.c) | Data | Player key config & grave-accent serializer (control.txt) |
| `0x004236d0` | [`graphics/func_004236d0_display_mode.c`](graphics/func_004236d0_display_mode.c) | Graphics | Display mode enumeration & resolution check |
| `0x004237e0` | [`graphics/func_004237e0_display_validate.c`](graphics/func_004237e0_display_validate.c) | Graphics | Windowed display mode validation |
| `0x00423840` | [`app/func_00423840_menu_bg.c`](app/func_00423840_menu_bg.c) | App | Menu background image loader & DirectDraw surface cache |
| `0x00423910` | [`app/func_00423910_menu_bg_free.c`](app/func_00423910_menu_bg_free.c) | App | Menu background surface deallocation & release |
| `0x00423940` | [`graphics/func_00423940_text_box.c`](graphics/func_00423940_text_box.c) | Graphics | In-game text box string rendering with shadow |
| `0x00423a70` | [`graphics/func_00423a70_text_shadow.c`](graphics/func_00423a70_text_shadow.c) | Graphics | Drop-shadowed text blit helper |
| `0x00423b00` | [`app/func_00423b00_ad_banner_render.c`](app/func_00423b00_ad_banner_render.c) | App | Menu ad banner rotator, hover highlight & click URL launcher (ShellExecuteA) |
| `0x004242e0` | [`app/func_004242e0_loading_progress_tick.c`](app/func_004242e0_loading_progress_tick.c) | App | 30 FPS asset loading progress bar tick, ad click handler & message pump |
| `0x004246b0` | [`app/func_004246b0_options_screen.c`](app/func_004246b0_options_screen.c) | App | Options & control configuration screen state machine |
| `0x00429730` | [`app/func_00429730_charmenu_flow.c`](app/func_00429730_charmenu_flow.c) | App | Character select menu flow, replay filename formatting & mode transitions |
| `0x0042e100` | [`gameplay/func_0042e100_attack_process.c`](gameplay/func_0042e100_attack_process.c) | Gameplay | Master 4,000-line combat attack effect dispatcher |
| `0x00431b70` | [`app/func_00431b70_menu_input.c`](app/func_00431b70_menu_input.c) | App | Menu player join & controller input polling |
| `0x00431c70` | [`app/func_00431c70_menu_reset.c`](app/func_00431c70_menu_reset.c) | App | Menu input reset & keyboard buffer restore |
| `0x00431d10` | [`app/func_00431d10_menu_main.c`](app/func_00431d10_menu_main.c) | App | Main menu navigation, replay loader & links |
| `0x00432ab0` | [`app/func_00432ab0_tournament.c`](app/func_00432ab0_tournament.c) | App | Championship tournament bracket state machine |
| `0x00434ab0` | [`app/func_00434ab0_tournament_2on2.c`](app/func_00434ab0_tournament_2on2.c) | App | 2-on-2 championship tournament state machine |
| `0x00436fc0` | [`app/func_00436fc0_stage_advance.c`](app/func_00436fc0_stage_advance.c) | App | Stage/survival wave advance & player vitals recovery |
| `0x00437220` | [`app/func_00437220_survival_curtain.c`](app/func_00437220_survival_curtain.c) | App | Stage clear / survival game-over transition curtain |
| `0x00437400` | [`app/func_00437400_spawn_unit.c`](app/func_00437400_spawn_unit.c) | App | Unit spawn allocation & world object table insert |
| `0x00437860` | [`app/func_00437860_battle_status.c`](app/func_00437860_battle_status.c) | App | Battle status HUD, reinforcement waves & survival timer |
| `0x004389a0` | [`app/func_004389a0_draw_select_rect.c`](app/func_004389a0_draw_select_rect.c) | App | Selection cursor animated border renderer |
| `0x00438ad0` | [`app/func_00438ad0_draw_border_rect.c`](app/func_00438ad0_draw_border_rect.c) | App | Outlined rectangle border renderer |
| `0x00438b40` | [`app/func_00438b40_battle_mode.c`](app/func_00438b40_battle_mode.c) | App | Master Battle Mode army & skirmish squad manager |
| `0x0043a860` | [`app/func_0043a860_battle_mode_hud.c`](app/func_0043a860_battle_mode_hud.c) | App | Battle Mode army HUD (Man/HP/Reserve/Die/Defense) & reserve troop spawner |
| `0x0043b3d0` | [`app/func_0043b3d0_wndproc.c`](app/func_0043b3d0_wndproc.c) | App | Win32 WindowProc, key table & cheat code recognizers |
| `0x0043bdd0` | [`app/func_0043bdd0_create_window.c`](app/func_0043bdd0_create_window.c) | App | Win32 CreateWindowEx setup |
| `0x0043bec0` | [`graphics/func_0043bec0_init_display.c`](graphics/func_0043bec0_init_display.c) | Graphics | DirectDraw 6 display mode initialization |
| `0x0043bf10` | [`core/func_0043bf10_joystick_init.c`](core/func_0043bf10_joystick_init.c) | Core | DirectInput joystick controller initialization |
| `0x0043c0c0` | [`core/func_0043c0c0_http_download.c`](core/func_0043c0c0_http_download.c) | Core | WinINet HTTP background update downloader |
| `0x0043c240` | [`core/func_0043c240_ad_thread_proc.c`](core/func_0043c240_ad_thread_proc.c) | Core | Background WinINet advertising manifest & banner download worker thread |
| `0x0043c450` | [`core/func_0043c450_ad_thread_start.c`](core/func_0043c450_ad_thread_start.c) | Core | Advertising banner worker thread starter |
| `0x0043c4a0` | [`app/func_0043c4a0_ad_banner_init.c`](app/func_0043c4a0_ad_banner_init.c) | App | Parse data\adinfo.txt schedule timestamp and select active ad banner slot |
| `0x0043c690` | [`app/func_0043c690_ad_info_reset.c`](app/func_0043c690_ad_info_reset.c) | App | Reset data\adinfo.txt to default ("now 0 4 <end>") and init ad0 paths |
| `0x0043c710` | [`app/func_0043c710_ad_info_save.c`](app/func_0043c710_ad_info_save.c) | App | Save current ad schedule state and active ad slot to data\adinfo.txt |
| `0x0043c780` | [`graphics/func_0043c780_load_ui_surfaces.c`](graphics/func_0043c780_load_ui_surfaces.c) | Graphics | Embedded UI bitmap surface loader |
| `0x0043cc60` | [`graphics/func_0043cc60_load_ui_2_surface.c`](graphics/func_0043cc60_load_ui_2_surface.c) | Graphics | Embedded UI secondary surface cache loader |
| `0x0043cf40` | [`app/func_0043cf40_winmain.c`](app/func_0043cf40_winmain.c) | App | WinMain entry point & 30.3 FPS game loop |
| `0x0043d230` | [`app/func_0043d230_win32_message_pump.c`](app/func_0043d230_win32_message_pump.c) | App | Non-blocking Win32 PeekMessageA / TranslateMessage / DispatchMessageA pump |
| `0x0043d280` | [`data/func_0043d280_replay_buffer_slot_free.c`](data/func_0043d280_replay_buffer_slot_free.c) | Data | Free and null out single heap replay buffer pointer slot |
| `0x0043d2a0` | [`data/func_0043d2a0_replay_buffers_free.c`](data/func_0043d2a0_replay_buffers_free.c) | Data | Replay recording & playback buffer deallocator |
| `0x0043d2c0` | [`app/func_0043d2c0_replay_pack_initial_state.c`](app/func_0043d2c0_replay_pack_initial_state.c) | App | Allocate 6.49 MB replay buffer and pack initial match state, names & PRNG table |
| `0x0043db40` | [`data/func_0043db40_replay_write_frame.c`](data/func_0043db40_replay_write_frame.c) | Data | Per-frame 10-byte replay input recorder |
| `0x0043dc50` | [`data/func_0043dc50_replay_read_frame.c`](data/func_0043dc50_replay_read_frame.c) | Data | Per-frame 10-byte replay input reader |
| `0x0043dd60` | [`data/func_0043dd60_replay_save.c`](data/func_0043dd60_replay_save.c) | Data | Replay file save, zlib compression & secondary cipher |
| `0x0043df00` | [`data/func_0043df00_replay_restore_cfg.c`](data/func_0043df00_replay_restore_cfg.c) | Data | Replay difficulty, player name & profile string restorer |
| `0x0043dfa0` | [`data/func_0043dfa0_replay_unpack.c`](data/func_0043dfa0_replay_unpack.c) | Data | Replay memory buffer state unpacking & entity restoration |
| `0x0043e620` | [`data/func_0043e620_replay_load.c`](data/func_0043e620_replay_load.c) | Data | Replay file load, secondary cipher de-obfuscation & inflation |
| `0x0043e860` | [`graphics/func_0043e860_ddraw_check_surfaces.c`](graphics/func_0043e860_ddraw_check_surfaces.c) | Graphics | DirectDraw primary/backbuffer IsLost surface check |
| `0x0043e890` | [`graphics/func_0043e890_ddraw_restore.c`](graphics/func_0043e890_ddraw_restore.c) | Graphics | DirectDraw surface restoration handler |
| `0x0043e8e0` | [`app/func_0043e8e0_load_game_art_clear.c`](app/func_0043e8e0_load_game_art_clear.c) | App | Query primary surface pixel format and clear backbuffer (LoadGameArt) |
| `0x0043e940` | [`app/func_0043e940_present_backbuffer.c`](app/func_0043e940_present_backbuffer.c) | App | Present frame via DirectDraw Flip (fullscreen modes 1/2) or Blt (windowed mode 3) |
| `0x0043e9a0` | [`app/func_0043e9a0_game_mode_mgr.c`](app/func_0043e9a0_game_mode_mgr.c) | App | Game mode setup & developer cheat switches |
| `0x0043ed10` | [`graphics/func_0043ed10_ddraw_load_bitmap.c`](graphics/func_0043ed10_ddraw_load_bitmap.c) | Graphics | Load BMP resource or file into new DirectDraw surface (DDLoadBitmap) |
| `0x0043ee50` | [`graphics/func_0043ee50_load_bmp_surface.c`](graphics/func_0043ee50_load_bmp_surface.c) | Graphics | Load BMP art surface wrapper and apply black source color key |
| `0x0043ef50` | [`graphics/func_0043ef50_release_surface.c`](graphics/func_0043ef50_release_surface.c) | Graphics | Release DirectDraw surface COM pointer in sprite wrapper |
| `0x0043ef70` | [`graphics/func_0043ef70_clip_rect.c`](graphics/func_0043ef70_clip_rect.c) | Graphics | 2D software clipping against screen boundaries |
| `0x0043f010` | [`graphics/func_0043f010_surface_blit.c`](graphics/func_0043f010_surface_blit.c) | Graphics | DirectDraw surface blit wrapper |
| `0x0043f310` | [`graphics/func_0043f310_surface_subrect_blit.c`](graphics/func_0043f310_surface_subrect_blit.c) | Graphics | Opaque sub-rectangle DirectDraw Blt(DDBLT_WAIT) from sprite wrapper surface |
| `0x0043f4b0` | [`data/func_0043f4b0_zlib_compress.c`](data/func_0043f4b0_zlib_compress.c) | Data | zlib compress buffer wrapper |
| `0x0043f4d0` | [`data/func_0043f4d0_zlib_uncompress.c`](data/func_0043f4d0_zlib_uncompress.c) | Data | zlib uncompress buffer wrapper |
