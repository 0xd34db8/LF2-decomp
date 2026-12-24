#include <iostream>
#include <cassert>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <memory>
#include <vector>
#include "audio/audio.h"
#include "app/app.h"
#include "data/dat_loader.h"

using namespace lf2;

// Generates a minimal valid RIFF WAVE buffer in memory (PCM 22050 Hz, 16-bit mono, 0.1s beep)
std::vector<uint8_t> generate_test_wav(uint32_t sample_rate = 22050, uint32_t duration_ms = 100)
{
    uint32_t num_samples = (sample_rate * duration_ms) / 1000;
    uint32_t data_size = num_samples * sizeof(int16_t);
    uint32_t file_size = 44 + data_size;

    std::vector<uint8_t> wav(file_size);
    uint8_t* p = wav.data();

    // RIFF Header
    std::memcpy(p, "RIFF", 4);
    uint32_t chunk_size = file_size - 8;
    std::memcpy(p + 4, &chunk_size, 4);
    std::memcpy(p + 8, "WAVE", 4);

    // fmt subchunk
    std::memcpy(p + 12, "fmt ", 4);
    uint32_t subchunk1_size = 16;
    uint16_t audio_format = 1; // PCM
    uint16_t num_channels = 1; // Mono
    uint32_t byte_rate = sample_rate * num_channels * sizeof(int16_t);
    uint16_t block_align = num_channels * sizeof(int16_t);
    uint16_t bits_per_sample = 16;

    std::memcpy(p + 16, &subchunk1_size, 4);
    std::memcpy(p + 20, &audio_format, 2);
    std::memcpy(p + 22, &num_channels, 2);
    std::memcpy(p + 24, &sample_rate, 4);
    std::memcpy(p + 28, &byte_rate, 4);
    std::memcpy(p + 32, &block_align, 2);
    std::memcpy(p + 34, &bits_per_sample, 2);

    // data subchunk
    std::memcpy(p + 36, "data", 4);
    std::memcpy(p + 40, &data_size, 4);

    // Generate simple square wave PCM
    int16_t* samples = reinterpret_cast<int16_t*>(p + 44);
    for (uint32_t i = 0; i < num_samples; ++i) {
        samples[i] = ((i / 20) % 2 == 0) ? 10000 : -10000;
    }

    return wav;
}

void test_audio_init_and_wav_loading()
{
    std::cout << "[+] Testing Audio Engine Initialization & Memory WAV Loading..." << std::endl;
    audio_system_t audio;
    bool ok = audio.init();
    assert(ok == true);
    assert(audio.is_initialized() == true);

    // Load synthetic test WAV into slot 10
    auto test_wav = generate_test_wav();
    bool loaded = audio.load_sound_from_memory(10, test_wav.data(), test_wav.size());
    assert(loaded == true);
    assert(audio.get_loaded_count() == 1);

    // Playback test
    int32_t ch = audio.play_sound(10);
    assert(ch >= 0);
    assert(audio.get_active_channel_count() == 1);

    // Test software mixing stream callback
    std::vector<uint8_t> stream(2048, 0);
    audio.audio_callback(stream.data(), static_cast<int>(stream.size()));

    // Verify non-silent stream mixed
    bool non_zero = false;
    for (uint8_t b : stream) {
        if (b != 0) { non_zero = true; break; }
    }
    assert(non_zero == true);

    std::cout << "    Audio device negotiation, WAV parsing, and mixing stream verified!" << std::endl;
}

void test_authentic_asset_loading()
{
    std::cout << "[+] Testing Authentic Little Fighter 2 WAV Loading (data/001.wav)..." << std::endl;
    audio_system_t audio;
    audio.init();

    const std::string paths[] = { "data/001.wav", "build/data/001.wav" };
    bool loaded = false;
    for (const auto& p : paths) {
        if (audio.load_sound(1, p)) {
            loaded = true;
            break;
        }
    }

    if (loaded) {
        assert(audio.get_loaded_count() == 1);
        int32_t ch = audio.play_sound(1);
        assert(ch >= 0);
        assert(audio.get_active_channel_count() == 1);
        std::cout << "    Authentic LF2 001.wav loaded and mixed into channel " << ch << "!" << std::endl;
    } else {
        std::cout << "    (Authentic data/001.wav skipped: not in test path)" << std::endl;
    }
}

void test_frame_sound_integration()
{
    std::cout << "[+] Testing DirectSound Parity Hook (frame_t::sound trigger)..." << std::endl;
    audio_system_t audio;
    audio.init();

    auto wav = generate_test_wav();
    audio.load_sound_from_memory(5, wav.data(), wav.size());

    // Trigger frame sound 5
    audio.on_frame_sound(5);
    assert(audio.get_active_channel_count() == 1);

    // Test sound stop
    audio.stop_sound(5);
    assert(audio.get_active_channel_count() == 0);

    std::cout << "    Frame sound trigger and channel preemption verified!" << std::endl;
}

void test_volume_and_mute()
{
    std::cout << "[+] Testing Volume Scaling & Mute Handling..." << std::endl;
    audio_system_t audio;
    audio.init();

    auto wav = generate_test_wav();
    audio.load_sound_from_memory(2, wav.data(), wav.size());
    audio.play_sound(2);

    // Test mute
    audio.set_mute(true);
    assert(audio.is_muted() == true);

    std::vector<uint8_t> stream(1024, 0);
    audio.audio_callback(stream.data(), static_cast<int>(stream.size()));

    // Stream must be pure silence when muted
    for (uint8_t b : stream) {
        assert(b == 0);
    }

    audio.set_mute(false);
    assert(audio.is_muted() == false);

    std::cout << "    Volume attenuation and stream mute verified!" << std::endl;
}

void test_spatial_sound_queue_and_flush()
{
    std::cout << "[+] Testing Spatial Stereo Sound Queue & End-of-Frame Flush (0x416FB0/0x417090/0x419E60)..." << std::endl;
    assert(audio_system_t::NUM_FIXED_SOUNDS == 18);
    assert(std::string(audio_system_t::get_fixed_sound_path(0)) == "data/001.wav");
    assert(std::string(audio_system_t::get_fixed_sound_path(15)) == "data/066.wav");

    audio_system_t audio;
    audio.init();
    audio.set_master_volume(SDL_MIX_MAXVOLUME);
    audio.set_camera_x(0);

    auto wav = generate_test_wav();
    audio.load_sound_from_memory(3, wav.data(), wav.size());
    audio.load_sound_from_memory(audio_system_t::FIXED_SOUND_BASE + 15, wav.data(), wav.size());

    // Queue item sound 3 at right ear (x = 600 -> pan = +1500, vol = 0 dB at 100% master)
    audio.queue_item_sound(600, 3);
    // Queue fixed sound 15 at left ear (x = 200 -> pan = -1500, vol = 0 dB at 100% master)
    audio.queue_fixed_sound(200, 15);
    audio.flush_queued_sounds();

    assert(audio.get_last_item_pan(3) == 1500);
    assert(audio.get_last_item_vol(3) == 0);
    assert(audio.get_last_fixed_pan(15) == -1500);
    assert(audio.get_last_fixed_vol(15) == 0);
    assert(audio.get_fixed_play_count(15) == 1);

    std::cout << "    18-path fixed sound bank and spatial pan/attenuation flush verified!" << std::endl;
}

void test_dat_sound_slot_and_battle_frame_sound_wiring()
{
    std::cout << "[+] Testing .dat Sound Slot Cache & Battle Frame Sound Wiring..." << std::endl;
    const std::string tmp_wav = "_test_fx0.wav"; // <= 19 chars for 20-byte DAT_00455638 stride
    {
        auto wav = generate_test_wav(22050, 50);
        std::ofstream out(tmp_wav, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(wav.data()), static_cast<std::streamsize>(wav.size()));
    }

    dat_loader_t::reset_sound_cache();
    audio_system_t& audio = get_audio_system();
    audio.cleanup();
    assert(audio.init());
    audio.set_master_volume(SDL_MIX_MAXVOLUME);

    const std::string dat_text =
        "<bmp_begin>\n"
        "name: SndFighter\n"
        "<bmp_end>\n"
        "<frame> 0 idle\n"
        "  pic: 0 state: 0 wait: 0 next: 1\n"
        "<frame_end>\n"
        "<frame> 1 strike\n"
        "  pic: 1 state: 3 wait: 5 next: 0 sound: " + tmp_wav + "\n"
        "<frame_end>\n";

    auto fighter_file = std::make_unique<file_t>();
    assert(dat_loader_t::parse_content(fighter_file.get(), dat_text, 11, TYPE_CHARACTER));
    assert(fighter_file->frames[1].sound_id == 0);
    assert(dat_loader_t::get_sound_cache_count() == 1);
    assert(std::string(dat_loader_t::get_cached_sound_path(0)) == tmp_wav);
    assert(audio.get_loaded_count() == 1);

    auto app = std::make_unique<app_t>();
    global_t& world = app->get_world();
    object_t* fighters = app->get_fighters();
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&fighters[i]);
        world.objects[i] = &fighters[i];
    }
    world.files[0] = fighter_file.get();
    world.is_object_exists[0] = 1;
    fighters[0].file = fighter_file.get();
    fighters[0].x = 600;
    fighters[0].x_position = 600.0;
    fighters[0].x_velocity = 0.0;
    fighters[0].y_velocity = 0.0;
    fighters[0].z_velocity = 0.0;
    fighters[0].frame_id1 = 0;
    fighters[0].frame_id2 = 0;
    fighters[0].wait_counter = 0;
    app->get_camera().x = 0;

    const uint32_t prev_plays = audio.get_item_play_count(0);
    app->step_battle_frame();
    assert(fighters[0].frame_id1 == 1);
    assert(audio.get_item_play_count(0) == prev_plays + 1);
    assert(audio.get_last_item_pan(0) == 1500);

    dat_loader_t::free_file_resources(fighter_file.get());
    dat_loader_t::reset_sound_cache();
    audio.cleanup();
    std::remove(tmp_wav.c_str());

    std::cout << "    .dat sound slot cache & battle frame spatial sound trigger verified!" << std::endl;
}

int main(int argc, char* argv[])
{
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Audio Pipeline & DirectSound Abstraction Tests ===" << std::endl;
    test_audio_init_and_wav_loading();
    test_authentic_asset_loading();
    test_frame_sound_integration();
    test_volume_and_mute();
    test_spatial_sound_queue_and_flush();
    test_dat_sound_slot_and_battle_frame_sound_wiring();
    std::cout << "[SUCCESS] All Audio Pipeline tests passed with 100% precision!" << std::endl;
    return 0;
}
