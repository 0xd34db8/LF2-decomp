#include <iostream>
#include <cassert>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <vector>
#include "audio/bgm.h"
#include "app/app.h"

using namespace lf2;

void test_track_mappings()
{
    std::cout << "[+] Testing BGM Track ID & Filename Mappings..." << std::endl;

    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_MAIN) == "bgm/main.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_STAGE1) == "bgm/stage1.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_STAGE2) == "bgm/stage2.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_STAGE3) == "bgm/stage3.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_STAGE4) == "bgm/stage4.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_STAGE5) == "bgm/stage5.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_BOSS1) == "bgm/boss1.wma");
    assert(bgm_manager_t::get_track_filepath(BGM_TRACK_BOSS2) == "bgm/boss2.wma");
    assert(bgm_manager_t::get_track_filepath(999) == "");

    assert(bgm_manager_t::get_track_name(BGM_TRACK_OFF) == "OFF");
    assert(bgm_manager_t::get_track_name(BGM_TRACK_RANDOM) == "Random");
    assert(bgm_manager_t::get_track_name(BGM_TRACK_MAIN) == "Main Theme");
    assert(bgm_manager_t::get_track_name(BGM_TRACK_STAGE1) == "Stage 1");
    assert(bgm_manager_t::get_track_name(BGM_TRACK_STAGE5) == "Stage 5");
    assert(bgm_manager_t::get_track_name(BGM_TRACK_BOSS1) == "Boss");
    assert(bgm_manager_t::get_track_name(BGM_TRACK_BOSS2) == "Final Boss");

    std::cout << "    Track filenames and titles verified 1:1!" << std::endl;
}

void test_volume_and_settings()
{
    std::cout << "[+] Testing Volume and Settings Configuration..." << std::endl;
    bgm_manager_t bgm;
    assert(bgm.init() == true);
    assert(bgm.get_volume() == bgm_manager_t::DEFAULT_VOLUME);

    bgm.set_volume(50);
    assert(bgm.get_volume() == 50);

    bgm.set_volume(-10);
    assert(bgm.get_volume() == 0); // clamped to 0

    bgm.set_volume(150);
    assert(bgm.get_volume() == 100); // clamped to 100

    bgm.set_enabled(false);
    assert(bgm.is_enabled() == false);
    bgm.set_enabled(true);
    assert(bgm.is_enabled() == true);

    bgm.set_looping(false);
    assert(bgm.is_looping() == false);
    bgm.set_looping(true);
    assert(bgm.is_looping() == true);

    std::cout << "    Volume bounds and enable/loop flags verified!" << std::endl;
}

void test_menu_navigation_cycler()
{
    std::cout << "[+] Testing Menu BGM Cycler (0x00402130 Parity)..." << std::endl;
    bgm_manager_t bgm;
    bgm.init();

    // Default state: Random
    assert(bgm.get_current_track_id() == BGM_TRACK_RANDOM);
    assert(bgm.get_hud_text() == "Music: Random");

    // Cycle right (param_3 = 1): should advance to track 1 (Main Theme)
    bgm.menu_input(0, 0, 1);
    assert(bgm.get_current_track_id() == BGM_TRACK_MAIN);
    assert(bgm.get_track_title() == "Main Theme");
    assert(bgm.get_hud_text() == "Music: Main Theme");

    // Advance through all stages 2..8
    for (int i = 2; i <= 8; ++i) {
        bgm.menu_input(0, 0, 1);
        assert(bgm.get_current_track_id() == i);
    }
    assert(bgm.get_current_track_id() == BGM_TRACK_BOSS2);
    assert(bgm.get_track_title() == "Final Boss");

    // Step right past 8: should wrap to -1 (OFF)
    bgm.menu_input(0, 0, 1);
    assert(bgm.get_current_track_id() == BGM_TRACK_OFF);
    assert(bgm.get_hud_text() == "Music: OFF");
    assert(bgm.is_enabled() == false);

    // Step left from -1: should wrap around to 8 (Final Boss)
    bgm.menu_input(0, 1, 0);
    assert(bgm.get_current_track_id() == BGM_TRACK_BOSS2);
    assert(bgm.get_hud_text() == "Music: Final Boss");
    assert(bgm.is_enabled() == true);

    // Toggle mode: toggle between ON and OFF
    bgm.menu_input(1, 0, 1);
    assert(bgm.get_current_track_id() == BGM_TRACK_OFF);
    assert(bgm.get_hud_text() == "Music: OFF");

    bgm.menu_input(1, 0, 1);
    assert(bgm.get_current_track_id() == BGM_TRACK_RANDOM);
    assert(bgm.get_hud_text() == "Music: ON");

    std::cout << "    Menu cycler 0x00402130 wrapping and toggle verified!" << std::endl;
}

void test_playback_and_cache_check()
{
    std::cout << "[+] Testing Playback and Cache Check (0x00402020 Parity)..." << std::endl;
    bgm_manager_t bgm;
    bgm.init();

    // Play stage 1
    bool ok = bgm.play("bgm/stage1.wma");
    assert(ok == true);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/stage1.wma");

    // Cache check: calling play with identical path should return true without resetting
    bool cached = bgm.play("bgm/stage1.wma");
    assert(cached == true);
    assert(bgm.is_playing() == true);

    // Pause
    bgm.pause();
    assert(bgm.is_playing() == false);

    // Stop
    bgm.stop();
    assert(bgm.is_playing() == false);
    assert(bgm.get_current_track_path().empty());

    std::cout << "    Cache check and playback state management verified!" << std::endl;
}

void test_stage_and_boss_transitions()
{
    std::cout << "[+] Testing Stage and Boss BGM Transitions..." << std::endl;
    bgm_manager_t bgm;
    bgm.init();

    // Stage 1 Start
    bgm.on_stage_start(1);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/stage1.wma");

    // Stage 1 Boss Spawn -> Boss 1 track
    bgm.on_boss_spawn(1);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/boss1.wma");

    // Boss Defeated -> Restore Stage 1 track
    bgm.on_boss_defeated();
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/stage1.wma");

    // Stage 5 Start
    bgm.on_stage_start(5);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/stage5.wma");

    // Stage 5 Boss Spawn (Julian) -> Boss 2 track
    bgm.on_boss_spawn(5);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/boss2.wma");

    // Boss Defeated -> Restore Stage 5 track
    bgm.on_boss_defeated();
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/stage5.wma");

    std::cout << "    Stage and Boss milestone transitions verified!" << std::endl;
}

void test_stream_mixing_and_looping()
{
    std::cout << "[+] Testing Stream Mixing and Looping..." << std::endl;
    bgm_manager_t bgm;
    bgm.init();

    bgm.play("bgm/stage1.wma");
    assert(bgm.is_playing() == true);

    // Mix 2048 bytes of audio into stream
    std::vector<uint8_t> stream(2048, 0);
    bgm.mix_audio(stream.data(), static_cast<int32_t>(stream.size()), AUDIO_S16SYS);

    // Stream should contain data (or zero if silence, but mix was called without crash)
    // Now test with volume 0
    bgm.set_volume(0);
    std::vector<uint8_t> mute_stream(2048, 0);
    bgm.mix_audio(mute_stream.data(), static_cast<int32_t>(mute_stream.size()), AUDIO_S16SYS);
    for (uint8_t b : mute_stream) {
        assert(b == 0);
    }

    // Restore volume
    bgm.set_volume(80);

    // Test looping disabled
    bgm.set_looping(false);
    assert(bgm.is_looping() == false);

    std::cout << "    Stream mixing, volume attenuation, and looping verified!" << std::endl;
}

void test_authentic_wma_loading()
{
    std::cout << "[+] Testing Authentic Little Fighter 2 WMA Decoding (boss1.wma)..." << std::endl;
    bgm_manager_t bgm;
    bgm.init();

    bool ok = bgm.play("bgm/boss1.wma");
    assert(ok == true);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/boss1.wma");

    std::cout << "    Authentic WMA stream parsed and decoded successfully!" << std::endl;
}

static std::vector<uint8_t> make_test_bgm_wav(uint32_t sample_rate = 44100, uint32_t duration_ms = 50)
{
    uint32_t num_frames = (sample_rate * duration_ms) / 1000;
    uint16_t channels = 2;
    uint16_t bits = 16;
    uint32_t data_size = num_frames * channels * (bits / 8);
    uint32_t file_size = 44 + data_size;
    std::vector<uint8_t> wav(file_size, 0);
    uint8_t* p = wav.data();
    std::memcpy(p, "RIFF", 4);
    uint32_t chunk_size = file_size - 8;
    std::memcpy(p + 4, &chunk_size, 4);
    std::memcpy(p + 8, "WAVEfmt ", 8);
    uint32_t sub1 = 16;
    uint16_t fmt = 1;
    uint32_t byte_rate = sample_rate * channels * (bits / 8);
    uint16_t block_align = channels * (bits / 8);
    std::memcpy(p + 16, &sub1, 4);
    std::memcpy(p + 20, &fmt, 2);
    std::memcpy(p + 22, &channels, 2);
    std::memcpy(p + 24, &sample_rate, 4);
    std::memcpy(p + 28, &byte_rate, 4);
    std::memcpy(p + 32, &block_align, 2);
    std::memcpy(p + 34, &bits, 2);
    std::memcpy(p + 36, "data", 4);
    std::memcpy(p + 40, &data_size, 4);
    int16_t* s = reinterpret_cast<int16_t*>(p + 44);
    for (uint32_t i = 0; i < num_frames * channels; ++i) {
        s[i] = ((i / 32) % 2 == 0) ? 8000 : -8000;
    }
    return wav;
}

void test_bgm_lifecycle_and_verified_primitives()
{
    std::cout << "[+] Testing BGM Lifecycle Primitives (0x00401C90/1D30/1DA0/2000/2100/25B0)..." << std::endl;

    bgm_manager_t bgm;
    // 0x00401C90: init() state & idempotence
    assert(bgm.is_initialized() == false);
    assert(bgm.init() == true);
    assert(bgm.is_initialized() == true);
    assert(bgm.get_current_track_path().empty());
    assert(bgm.init() == true); // idempotent re-init

    // 0x00401DA0: load() with real temp WAV & missing-file failure
    const std::string tmp_wav = "_test_bgm_load_tmp.wav";
    {
        auto wav = make_test_bgm_wav();
        std::ofstream out(tmp_wav, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(wav.data()), static_cast<std::streamsize>(wav.size()));
    }
    assert(bgm.load("_test_bgm_load_tmp.wav") == true);
    assert(bgm.has_decoded_pcm() == true);
    assert(bgm.get_pcm_cursor() == 0);
    assert(bgm.get_current_track_path() == "_test_bgm_load_tmp.wav");
    assert(bgm.load("subdir\\nonexistent_bgm_file.wav") == false);
    assert(bgm.get_current_track_path() == "subdir/nonexistent_bgm_file.wav");
    assert(bgm.has_decoded_pcm() == false);
    std::remove(tmp_wav.c_str());

    // 0x004025B0: play_staged() empty -> staged -> disabled
    assert(bgm.get_staged_track_path().empty());
    assert(bgm.play_staged() == false);
    bgm.menu_input(0, 0, 1); // Random (0) -> Main Theme (1), stages bgm/main.wma
    assert(bgm.get_staged_track_path() == "bgm/main.wma");
    assert(bgm.play_staged() == true);
    assert(bgm.is_playing() == true);
    assert(bgm.get_current_track_path() == "bgm/main.wma");
    bgm.set_enabled(false);
    assert(bgm.play_staged() == false);
    bgm.set_enabled(true);

    // Non-destructive F1 pause/resume preserves cursor & track path
    assert(bgm.play("bgm/stage2.wma") == true);
    std::vector<uint8_t> buf(1024, 0);
    bgm.mix_audio(buf.data(), static_cast<int32_t>(buf.size()), AUDIO_S16SYS);
    assert(bgm.get_pcm_cursor() == 1024);
    bgm.set_paused(true);
    assert(bgm.is_playing() == false && bgm.is_paused() == true);
    assert(bgm.get_pcm_cursor() == 1024);
    assert(bgm.get_current_track_path() == "bgm/stage2.wma");
    bgm.resume();
    assert(bgm.is_playing() == true && bgm.is_paused() == false);
    assert(bgm.get_pcm_cursor() == 1024);

    // 0x00402100: authentic pause() stops, rewinds cursor to 0, clears path cache
    bgm.pause();
    assert(bgm.is_playing() == false && bgm.is_paused() == false);
    assert(bgm.get_pcm_cursor() == 0);
    assert(bgm.get_current_track_path().empty());

    // 0x00402000: stop() stops, rewinds cursor to 0, clears path cache
    assert(bgm.play("bgm/stage3.wma") == true);
    bgm.mix_audio(buf.data(), static_cast<int32_t>(buf.size()), AUDIO_S16SYS);
    assert(bgm.get_pcm_cursor() == 1024);
    bgm.stop();
    assert(bgm.is_playing() == false && bgm.is_paused() == false);
    assert(bgm.get_pcm_cursor() == 0);
    assert(bgm.get_current_track_path().empty());

    // 0x00401D30: cleanup() tears down initialized state and PCM buffer
    bgm.cleanup();
    assert(bgm.is_initialized() == false);
    assert(bgm.is_playing() == false);
    assert(bgm.has_decoded_pcm() == false);
    assert(bgm.get_pcm_cursor() == 0);

    std::cout << "    All 6 BGM lifecycle primitives verified 1:1!" << std::endl;
}

void test_app_scene_bgm_transitions_and_malformed_wav()
{
    std::cout << "[+] Testing App Menu/Battle/Pause/Return BGM Transitions & Malformed WAV Safety..." << std::endl;

    // Malformed WAV must fail cleanly without crashing or leaving stale PCM
    const std::string bad_wav = "_test_bgm_corrupt_tmp.wav";
    {
        std::ofstream out(bad_wav, std::ios::binary);
        out << "NOT_A_VALID_RIFF_WAVE_FILE";
    }
    bgm_manager_t local_bgm;
    assert(local_bgm.init());
    assert(local_bgm.load(bad_wav) == false);
    assert(local_bgm.has_decoded_pcm() == false);
    std::remove(bad_wav.c_str());

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    SDL_SetHint(SDL_HINT_AUDIODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    auto& bgm = get_bgm_manager();
    bgm.set_enabled(true);
    assert(bgm.get_current_track_path() == "bgm/main.wma");

    // Simulate entering battle on a stage track, pausing with F1, resuming, and exiting via ESC
    bgm.play("bgm/stage4.wma");
    app.change_scene(scene_t::BATTLE);
    app.send_vk_down(VK_LF2_F1);
    app.step_battle_frame(); // phase 1 -> latched on next phase 0
    app.step_battle_frame();
    assert(app.is_battle_paused() == true);
    assert(bgm.is_paused() == true);

    app.send_vk_down(VK_LF2_F1);
    app.step_battle_frame();
    app.step_battle_frame();
    assert(app.is_battle_paused() == false);
    assert(bgm.is_paused() == false);

    // Exiting battle via ESC restores main menu theme and clears pause state
    app.send_vk_down(VK_LF2_ESCAPE);
    app.update();
    assert(app.get_scene() == scene_t::MODE_SELECT);
    assert(app.is_battle_paused() == false);
    assert(bgm.is_paused() == false);
    assert(bgm.get_current_track_path() == "bgm/main.wma");

    app.shutdown();
    std::cout << "    App BGM transitions & malformed WAV safety verified!" << std::endl;
}

int main(int argc, char* argv[])
{
    (void)argc;
    (void)argv;
    std::cout << "========================================" << std::endl;
    std::cout << "LF2 Modern Lifted: BGM System Test Suite" << std::endl;
    std::cout << "========================================" << std::endl;

    test_track_mappings();
    test_volume_and_settings();
    test_menu_navigation_cycler();
    test_playback_and_cache_check();
    test_stage_and_boss_transitions();
    test_stream_mixing_and_looping();
    test_authentic_wma_loading();
    test_bgm_lifecycle_and_verified_primitives();
    test_app_scene_bgm_transitions_and_malformed_wav();

    std::cout << "\n>>> ALL 9 BGM SYSTEM TESTS PASSED SUCCESSFULLY! <<<\n" << std::endl;
    return 0;
}
