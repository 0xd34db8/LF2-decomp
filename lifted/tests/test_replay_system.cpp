#include <iostream>
#include <cassert>
#include <cstring>
#include <cstdio>
#include "app/app.h"
#include "core/random.h"
#include "core/replay.h"
#include "core/file.h"
#include "data/cipher.h"
#include <filesystem>
#include <fstream>

using namespace lf2;

void test_control_txt_config() {
    std::cout << "[+] Testing data/control.txt Save & Load (0x004233E0 / 0x00423480)..." << std::endl;

    control_config_t cfg{};
    // Setup player 1 keys (Up, Down, Left, Right, Attack, Jump, Defend...)
    cfg.player_keys[0] = { 200, 208, 203, 205, 30, 31, 32, 0, 0, 0, 0 };
    cfg.player_keys[1] = { 17, 31, 30, 32, 36, 37, 38, 0, 0, 0, 0 };
    cfg.player_keys[2] = { 1, 2, 3, 4, 5, 6, 7, 0, 0, 0, 0 };
    cfg.player_keys[3] = { 8, 9, 10, 11, 12, 13, 14, 0, 0, 0, 0 };

    // Player names with spaces (authentic grave accent conversion)
    cfg.player_names[0] = "Little Bear"; // Marti Wong (Siu Hung)
    cfg.player_names[1] = "Starsky Wong";
    cfg.player_names[2] = "Davis Master";
    cfg.player_names[3] = "Firen Frost";

    cfg.demo_mode = 0;
    cfg.replay_mode = 0;

    const std::string tmp_path = "tests_control_tmp.txt";
    assert(cfg.save_to_file(tmp_path));

    // Load back
    control_config_t loaded{};
    assert(loaded.load_from_file(tmp_path));

    // Verify keys
    for (size_t p = 0; p < MAX_CONTROL_PLAYERS; ++p) {
        for (size_t k = 0; k < KEYS_PER_PLAYER; ++k) {
            assert(loaded.player_keys[p][k] == cfg.player_keys[p][k]);
        }
    }

    // Verify player names with spaces restored
    assert(loaded.player_names[0] == "Little Bear");
    assert(loaded.player_names[1] == "Starsky Wong");
    assert(loaded.player_names[2] == "Davis Master");
    assert(loaded.player_names[3] == "Firen Frost");

    std::remove(tmp_path.c_str());
    std::cout << "    data/control.txt key mappings & space-to-accent encoding verified 100%!" << std::endl;
}

void test_replay_filename_generation() {
    std::cout << "[+] Testing Replay Filename Pattern Generation (0x0042D080)..." << std::endl;

    std::string vs_name = replay_recorder_t::generate_filename(0, 0);
    assert(vs_name.find("_VS.lfr") != std::string::npos);

    std::string stage_name = replay_recorder_t::generate_filename(1, 2);
    assert(stage_name.find("_Stage_3.lfr") != std::string::npos);

    std::string surv_name = replay_recorder_t::generate_filename(1, 5);
    assert(surv_name.find("_Survival.lfr") != std::string::npos);

    std::cout << "    Replay timestamp & game mode filename assembly verified!" << std::endl;
}

void test_replay_record_and_playback() {
    std::cout << "[+] Testing Deterministic 1:1 Replay (.lfr) Record & Playback..." << std::endl;

    replay_header_t hdr{};
    hdr.magic = LF2_REPLAY_MAGIC;
    hdr.prng_seed = 1542; // Seed index into 3,000-byte table
    hdr.game_mode = 0;    // VS Mode
    hdr.stage_number = 0;
    hdr.difficulty = 3;   // CRAZY!
    hdr.player_count = 4;

    hdr.slots[0] = { 1, 1, 0 };  // Davis, Team 1, Human
    hdr.slots[1] = { 2, 2, 1 };  // Woody, Team 2, CPU
    hdr.slots[2] = { 3, 1, 1 };  // Dennis, Team 1, CPU
    hdr.slots[3] = { 4, 2, 0 };  // Freeze, Team 2, Human

    const std::string tmp_lfr = "tests_battle_tmp.lfr";
    replay_recorder_t recorder;
    assert(recorder.start_recording(hdr, tmp_lfr));
    assert(recorder.is_recording());

    // Record 60 frames of deterministic actions
    for (size_t f = 0; f < 60; ++f) {
        uint8_t inputs[8]{};
        inputs[0] = static_cast<uint8_t>((f % 2 == 0) ? 0x08 : 0x04); // Attack / Right
        inputs[1] = static_cast<uint8_t>((f % 3 == 0) ? 0x10 : 0x02); // Jump / Up
        inputs[2] = 0x20;                                             // Defend
        inputs[3] = static_cast<uint8_t>((f % 5 == 0) ? 0x40 : 0x80); // Down / Left
        recorder.record_frame(inputs, (f == 30) ? 0x01 : 0x00);        // F1 pause at frame 30
    }

    assert(recorder.get_recorded_frames() == 60);
    assert(recorder.finish_recording());
    assert(!recorder.is_recording());

    // Playback and verify exact deterministic reproduction
    replay_player_t player;
    assert(player.open_replay(tmp_lfr));
    assert(player.is_open());
    assert(player.get_total_frames() == 60);

    const auto& loaded_hdr = player.get_header();
    assert(loaded_hdr.magic == LF2_REPLAY_MAGIC);
    assert(loaded_hdr.prng_seed == 1542);
    assert(loaded_hdr.difficulty == 3);
    assert(loaded_hdr.player_count == 4);
    assert(loaded_hdr.slots[0].character_id == 1);
    assert(loaded_hdr.slots[1].character_id == 2);
    assert(loaded_hdr.slots[2].character_id == 3);
    assert(loaded_hdr.slots[3].character_id == 4);

    for (size_t f = 0; f < 60; ++f) {
        uint8_t read_inputs[8]{};
        uint8_t flags = 0;
        assert(player.read_frame(read_inputs, flags));

        uint8_t exp_0 = static_cast<uint8_t>((f % 2 == 0) ? 0x08 : 0x04);
        uint8_t exp_1 = static_cast<uint8_t>((f % 3 == 0) ? 0x10 : 0x02);
        uint8_t exp_2 = 0x20;
        uint8_t exp_3 = static_cast<uint8_t>((f % 5 == 0) ? 0x40 : 0x80);
        uint8_t exp_flag = (f == 30) ? 0x01 : 0x00;

        assert(read_inputs[0] == exp_0);
        assert(read_inputs[1] == exp_1);
        assert(read_inputs[2] == exp_2);
        assert(read_inputs[3] == exp_3);
        assert(flags == exp_flag);
    }

    assert(player.is_finished());
    player.close();

    std::remove(tmp_lfr.c_str());
    std::cout << "    Replay recording & playback frame stream verified 100% bit-for-bit!" << std::endl;
}

void test_secondary_cipher_parity() {
    std::cout << "[+] Testing LF2 v2.0 Secondary Cipher Parity (0x0044D7A0 / 0x0043DD60 / 0x0043E620)..." << std::endl;

    assert(std::strlen(REPLAY_CIPHER_KEY) == 1345);
    assert(std::strncmp(REPLAY_CIPHER_KEY, "15456611235456134545631153456894", 32) == 0);

    // Test buffer larger than key (3,000 bytes)
    std::vector<uint8_t> test_buf(3000);
    std::vector<uint8_t> orig_buf(3000);
    for (size_t i = 0; i < test_buf.size(); ++i) {
        test_buf[i] = static_cast<uint8_t>((i * 73 + 17) & 0xFF);
        orig_buf[i] = test_buf[i];
    }

    replay_cipher_encrypt(test_buf.data(), test_buf.size());
    assert(test_buf != orig_buf);
    // Bytes after 1345 must remain untouched
    for (size_t i = 1345; i < test_buf.size(); ++i) {
        assert(test_buf[i] == orig_buf[i]);
    }

    replay_cipher_decrypt(test_buf.data(), test_buf.size());
    assert(test_buf == orig_buf);

    std::cout << "    1,345-character secondary cipher encryption & decryption verified 100%!" << std::endl;
}

void test_dual_format_playback() {
    std::cout << "[+] Testing Dual Replay Formats (Raw Legacy & Modern v2.0 Compressed)..." << std::endl;

    replay_header_t hdr{};
    hdr.magic = LF2_REPLAY_MAGIC;
    hdr.prng_seed = 2024;
    hdr.game_mode = 1;    // Stage Mode
    hdr.stage_number = 3; // Stage 4
    hdr.difficulty = 1;   // Normal
    hdr.player_count = 2;
    hdr.slots[0] = { 1, 1, 0 }; // Davis
    hdr.slots[1] = { 5, 2, 1 }; // Dennis

    const std::string raw_lfr = "tests_raw_replay.lfr";
    const std::string comp_lfr = "tests_comp_replay.lfr";

    // 1. Record raw uncompressed replay
    replay_recorder_t raw_recorder;
    assert(raw_recorder.start_recording(hdr, raw_lfr, false));
    for (size_t f = 0; f < 100; ++f) {
        uint8_t inputs[8]{};
        inputs[0] = static_cast<uint8_t>(f & 0xFF);
        inputs[1] = static_cast<uint8_t>((f * 3) & 0xFF);
        raw_recorder.record_frame(inputs, static_cast<uint8_t>(f % 4));
    }
    assert(raw_recorder.finish_recording());

    // 2. Record v2.0 compressed replay
    replay_recorder_t comp_recorder;
    assert(comp_recorder.start_recording(hdr, comp_lfr, true));
    for (size_t f = 0; f < 100; ++f) {
        uint8_t inputs[8]{};
        inputs[0] = static_cast<uint8_t>(f & 0xFF);
        inputs[1] = static_cast<uint8_t>((f * 3) & 0xFF);
        comp_recorder.record_frame(inputs, static_cast<uint8_t>(f % 4));
    }
    assert(comp_recorder.finish_recording());

    // 3. Play back raw replay and verify format detection
    replay_player_t raw_player;
    assert(raw_player.open_replay(raw_lfr));
    assert(raw_player.get_format() == replay_format_t::LEGACY_RAW);
    assert(raw_player.get_total_frames() == 100);

    // 4. Play back compressed replay and verify format detection
    replay_player_t comp_player;
    assert(comp_player.open_replay(comp_lfr));
    assert(comp_player.get_format() == replay_format_t::V2_COMPRESSED);
    assert(comp_player.get_total_frames() == 100);

    // 5. Compare frame-by-frame inputs between both formats
    for (size_t f = 0; f < 100; ++f) {
        uint8_t in_raw[8]{}, in_comp[8]{};
        uint8_t flag_raw = 0, flag_comp = 0;
        assert(raw_player.read_frame(in_raw, flag_raw));
        assert(comp_player.read_frame(in_comp, flag_comp));

        assert(std::memcmp(in_raw, in_comp, sizeof(in_raw)) == 0);
        assert(flag_raw == flag_comp);
    }

    raw_player.close();
    comp_player.close();
    std::remove(raw_lfr.c_str());
    std::remove(comp_lfr.c_str());

    std::cout << "    Dual format detection and bit-for-bit frame consistency verified 100%!" << std::endl;
}

void test_authentic_10byte_replay_and_backup() {
    std::cout << "[+] Testing Authentic 6.4MB Replay Block (0x630E18), 10B Records & 150-Frame HP Checksums..." << std::endl;
    assert(AUTHENTIC_LFR_BLOCK_SIZE == 0x630E18);

    // 1. Verify replay_backup_state_t save & restore (0x0043DF00 / 0x0043DFA0)
    replay_backup_state_t bk{};
    bk.difficulty = 2;
    bk.player_names[0] = "HeroOne";
    bk.profile_name = "Alice";
    bk.profile_info = "Info";
    bk.profile_email = "alice@lf2.test";
    bk.unlock_chars = 1;
    bk.unlock_fkeys = 1;

    std::vector<uint8_t> block(AUTHENTIC_LFR_BLOCK_SIZE, 0);
    bk.write_to_block(block);

    replay_backup_state_t restored{};
    restored.restore_from_block(block);
    assert(restored.difficulty == 2);
    assert(restored.player_names[0] == "HeroOne");
    assert(restored.profile_name == "Alice");
    assert(restored.profile_info == "Info");
    assert(restored.profile_email == "alice@lf2.test");
    assert(restored.unlock_chars == 1 && restored.unlock_fkeys == 1);

    // 2. Record 152 authentic 10-byte frames & verify 150-frame HP checksum validation
    const std::string auth_lfr = "tests_authentic_v2.lfr";
    replay_recorder_t rec;
    assert(rec.start_authentic_recording(1, 0, 1, 0, auth_lfr));
    for (size_t f = 0; f < 152; ++f) {
        replay_frame_10_t rf{};
        rf.inputs[0] = static_cast<uint8_t>((f & 0x7F) | 0x01);
        rf.func_flags = (f == 10) ? REPLAY_FKEY_F6 : 0;
        rf.unlock_flags = (f == 5) ? REPLAY_UNLOCK_LF2NET : 0;
        int32_t hp_sum = (f < 150) ? 1000 : 850;
        assert(rec.record_frame_10(rf, hp_sum));
    }
    assert(rec.finish_recording());

    replay_player_t player;
    assert(player.open_replay(auth_lfr));
    assert(player.get_format() == replay_format_t::AUTHENTIC_V2_RAW);

    for (size_t f = 0; f < 150; ++f) {
        replay_frame_10_t rf{};
        bool ok = false;
        assert(player.read_frame_10(rf, 1000, ok));
        assert(ok == true);
        if (f == 5) assert((rf.unlock_flags & REPLAY_UNLOCK_LF2NET) != 0);
        if (f == 10) assert((rf.func_flags & REPLAY_FKEY_F6) != 0);
    }

    // Frame 150 checks second 150-frame checksum entry (850): mismatch must flag ok == false
    replay_frame_10_t rf150{};
    bool ok_mismatch = true;
    assert(player.read_frame_10(rf150, 999, ok_mismatch));
    assert(ok_mismatch == false);

    player.close();
    std::remove(auth_lfr.c_str());

    std::cout << "    Authentic 0x630E18 replay recording, 150-frame HP checksum, and backup/restore verified!" << std::endl;
}

void test_replay_buffer_slot_free() {
    std::cout << "[+] Testing Replay Buffer Slot Deallocator (0x0043D280 & 0x0043D2A0)..." << std::endl;

    // 1. Raw pointer slot overload: frees non-null heap buffer & nulls slot; no-ops on null
    uint8_t* raw_slot = new uint8_t[1024];
    raw_slot[0] = 0x42;
    replay_free_buffer_slot(raw_slot);
    assert(raw_slot == nullptr);
    replay_free_buffer_slot(raw_slot); // Must safely no-op when already nullptr
    assert(raw_slot == nullptr);

    // 2. Vector slot overload & recorder/player teardown release full 6.49 MB heap capacity
    std::vector<uint8_t> vec_slot(AUTHENTIC_LFR_BLOCK_SIZE, 0xAB);
    assert(vec_slot.capacity() >= AUTHENTIC_LFR_BLOCK_SIZE);
    replay_free_buffer_slot(vec_slot);
    assert(vec_slot.empty() && vec_slot.capacity() == 0);

    replay_recorder_t rec;
    assert(rec.start_authentic_recording(1, 0, 0, 0, "_unused_cancel.lfr"));
    assert(rec.get_raw_block().size() == AUTHENTIC_LFR_BLOCK_SIZE);
    rec.cancel_recording();
    assert(rec.get_raw_block().empty() && rec.get_raw_block().capacity() == 0);

    std::cout << "    Replay heap buffer slot release & nulling verified 100%!" << std::endl;
}

void test_replay_pack_initial_state() {
    std::cout << "[+] Testing Initial Replay State Packer (0x0043D2C0)..." << std::endl;

    file_t dummy_file{};
    dummy_file.id = 11; // Davis

    object_t p0{};
    object_init(&p0);
    p0.file = &dummy_file;
    p0.team = 1;
    p0.blink_time = 20;
    p0.x = 250;
    p0.y = -10;
    p0.z = 380;
    p0.mp = 450;
    p0.owner = 0;
    p0.max_hp = 500;
    p0.transformed_to_id = -1;
    p0.player_index = 1;
    p0.armor_multiplier = 100;

    uint8_t exists[18] = {};
    object_t* objs[18] = {};
    exists[0] = 1;
    objs[0] = &p0;

    uint8_t fake_prng[3001] = {};
    fake_prng[0] = 0xAA;
    fake_prng[3000] = 0x55;

    replay_initial_state_t st{};
    st.game_mode = 4;
    st.difficulty = -1;
    st.stage_number = 12;
    st.unlock_chars = 1;
    st.unlock_fkeys = 1;
    st.bg_id = 3;
    st.data_crc = 0x123456;
    st.version_code = 0x1E;
    st.player_names[0] = "DavisP1";
    st.player_names[7] = "Julian8";
    st.author_name = "Marti";
    st.info_text = "Replay parity test";
    st.password_header = "LF2PWD";
    st.bgm_path = "bgm\\stage1.wma";
    st.is_object_exists = exists;
    st.objects = objs;
    st.troop_active[0] = 3;
    st.troop_max[0] = 6;
    st.troop_reserve[0] = 9;
    st.troop_cap[0] = 12;
    st.prng_index = 77;
    st.prng_table_3001 = fake_prng;
    st.stage_random_fighters[0] = 30;
    st.stage_random_extra = 2;
    st.stage_seed = 999;

    std::vector<uint8_t> block;
    assert(replay_pack_initial_state(block, st));
    assert(block.size() == AUTHENTIC_LFR_BLOCK_SIZE);

    auto read_i32 = [&](size_t off) -> int32_t {
        int32_t v = 0;
        std::memcpy(&v, block.data() + off, sizeof(int32_t));
        return v;
    };

    assert(read_i32(0) == -1);
    assert(read_i32(4) == 12);
    assert(read_i32(8) == 1);
    assert(read_i32(12) == 1);
    assert(read_i32(0x52 * 4) == 4);
    assert(read_i32(0x69 * 4) == 3);
    assert(std::strcmp(reinterpret_cast<const char*>(block.data() + 0x14c), "DavisP1") == 0);
    assert(std::strcmp(reinterpret_cast<const char*>(block.data() + 0x14c + 7 * 11), "Julian8") == 0);
    assert(std::strcmp(reinterpret_cast<const char*>(block.data() + 0x630bc0), "Marti") == 0);
    assert(std::strcmp(reinterpret_cast<const char*>(block.data() + 0x630c24), "Replay parity test") == 0);
    assert(std::strcmp(reinterpret_cast<const char*>(block.data() + 0x630db4), "LF2PWD") == 0);

    // Slot 0 entity fields around base_off = 0x238
    assert(read_i32(0x238) == 1);
    assert(read_i32(0x238 - 0x90) == 1);
    assert(read_i32(0x238 - 0x48) == 11);
    assert(read_i32(0x238 + 0x48) == 20);
    assert(read_i32(0x238 + 0x90) == 250);
    assert(read_i32(0x238 + 0xd8) == -10);
    assert(read_i32(0x238 + 0x120) == 380);
    assert(read_i32(0x238 + 0x168) == 450);
    assert(read_i32(0x238 + 0x1b0) == 0);
    assert(read_i32(0x238 + 0x1f8) == 500);
    assert(read_i32(0x238 + 0x240) == -1);
    assert(read_i32(0x238 + 0x288) == 1);
    assert(read_i32(0x238 + 0x2d0) == 100);

    assert(std::strcmp(reinterpret_cast<const char*>(block.data() + 0x550), "bgm\\stage1.wma") == 0);
    assert(read_i32(0x1d1 * 4) == 0x123456);
    assert(read_i32(0x1d2 * 4) == 0x1E);
    assert(read_i32(0x1d3 * 4) == 3 && read_i32(0x1e9 * 4) == 6 && read_i32(0x1ff * 4) == 9 && read_i32(0x215 * 4) == 12);
    assert(read_i32(0x231 * 4) == 77);
    assert(block[0x8c8] == 0xAA && block[0x8c8 + 3000] == 0x55);
    assert(read_i32(0x522 * 4) == 30 && read_i32(0x52c * 4) == 2 && read_i32(0x52d * 4) == 999);

    // Verify zlib RFC 1950 default header (0x78 0x9C) & cipher roundtrip on full 0x630E18 block
    std::vector<uint8_t> comp_stream;
    assert(compress_replay_stream(block.data(), block.size(), comp_stream));
    assert(comp_stream.size() >= 2 && comp_stream[0] == 0x78 && comp_stream[1] == 0x9C);
    replay_cipher_encrypt(comp_stream.data(), comp_stream.size());
    replay_cipher_decrypt(comp_stream.data(), comp_stream.size());
    std::vector<uint8_t> roundtrip_block;
    assert(decompress_replay_stream(comp_stream.data(), comp_stream.size(), roundtrip_block, AUTHENTIC_LFR_BLOCK_SIZE));
    assert(roundtrip_block.size() == block.size() && roundtrip_block == block);

    replay_free_buffer_slot(block);
    assert(block.empty());
    std::cout << "    Full 6.49 MB replay state pack verified 100%!" << std::endl;
}

void test_app_autorecord_browser_and_playback_roundtrip() {
    std::cout << "[+] Testing app_t auto-record -> .lfr browser -> playback restore roundtrip..." << std::endl;
    const auto orig_cwd = std::filesystem::current_path();
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    const std::string tmp_dir   = "tmp_replay_dir";
    const std::string tmp_davis = "tmp_rpl_davis.dat";
    const std::string tmp_bg    = "tmp_rpl_bg.dat";
    const std::string tmp_stg   = "tmp_rpl_stg.dat";
    const std::string tmp_data  = "tmp_rpl_data.txt";
    std::error_code ec;
    std::filesystem::remove_all(tmp_dir, ec);

    auto write_enc = [](const std::string& path, const std::string& plain) {
        auto enc = cipher_t::encrypt(plain);
        std::ofstream out(path, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };
    write_enc(tmp_davis, "<bmp_begin>\nname: Davis\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bg, "name: RplArena\nwidth: 1400 zboundary: 320 480\nlayer:\n bg\\test.bmp\n width: 800 x: 0 y: 0\nlayer_end\n");
    write_enc(tmp_stg, "<stage> id: 0\n  <phase> bound: 1000\n    id: 11 times: 1\n  <phase_end>\n<stage_end>\n");
    {
        std::ofstream mf(tmp_data);
        mf << "<object>\nid: 11 type: 0 file: " << tmp_davis << "\n<object_end>\n"
           << "<background>\nid: 4 file: " << tmp_bg << "\n<background_end>\n";
    }

    assert(app.load_game_manifest(tmp_data, tmp_stg, false));
    app.set_replay_dir(tmp_dir);

    app_control_config_t cfg = app.get_control_config();
    cfg.replay_mode = 1;
    std::strcpy(cfg.profile_name, "RecAuthor");
    std::strcpy(cfg.profile_info, "RecInfoTest");
    std::strcpy(cfg.players[0].name, "RecP1");
    app.set_control_config(cfg);

    lf2_random_reset();
    app.set_selected_mode(MODE_VS);
    app.set_selected_bg_id(4);
    app.set_difficulty(0); // Difficult
    app.set_slot_config(0, true, true, 1, 1);
    app.set_slot_config(1, true, false, 1, 2);
    app.change_scene(scene_t::LOADING);
    app.update(); // start_battle() auto-starts .lfr recording
    assert(app.get_replay_recorder().is_recording());
    app.step_battle_frame();
    app.step_battle_frame();
    app.get_world().objects[1]->hp = 0;
    app.set_round_counter(100);
    app.step_battle_frame(); // round_counter == 101 finishes & saves .lfr
    assert(!app.get_replay_recorder().is_recording());

    // Change local user config to confirm playback overrides & return_to_menu restores it
    cfg.replay_mode = 0;
    std::strcpy(cfg.profile_name, "OtherUser");
    std::strcpy(cfg.players[0].name, "OtherP1");
    app.set_control_config(cfg);
    app.set_difficulty(2);
    app.set_selected_bg_id(99);

    // Enter REPLAY_BROWSER via MODE_SELECT
    app.change_scene(scene_t::MODE_SELECT);
    app.reset_input();
    app.set_mouse_state(320, 202 + MODE_PLAYBACK * 28 + 10, true);
    app.update();
    assert(app.get_scene() == scene_t::REPLAY_BROWSER);
    assert(app.get_replay_files().size() == 1);
    app.render();

    // Launch playback via browser click/attack
    app.reset_input();
    app.send_vk_down(VK_LF2_RETURN);
    app.update();
    assert(app.get_scene() == scene_t::BATTLE);
    assert(app.get_difficulty() == 0);
    assert(app.get_background().id == 4 && app.get_background().name == "RplArena");
    assert(app.get_replay_author() == "RecAuthor");
    assert(app.get_replay_info() == "RecInfoTest");
    assert(std::string(app.get_control_config().players[0].name) == "RecP1");
    app.render();
    app.step_battle_frame();

    // Exiting playback restores user's backed-up settings
    app.reset_input();
    app.send_vk_down(VK_LF2_ESCAPE);
    app.update();
    assert(app.get_scene() == scene_t::MODE_SELECT);
    assert(app.get_difficulty() == 2);
    assert(std::string(app.get_control_config().profile_name) == "OtherUser");
    assert(std::string(app.get_control_config().players[0].name) == "OtherP1");

    app.shutdown();
    std::filesystem::remove_all(tmp_dir, ec);
    std::remove(tmp_davis.c_str());
    std::remove(tmp_bg.c_str());
    std::remove(tmp_stg.c_str());
    std::remove(tmp_data.c_str());
    std::error_code cwd_ec;
    std::filesystem::current_path(orig_cwd, cwd_ec);
    std::cout << "    app_t auto-record -> browser -> playback restore verified 100%!" << std::endl;
}

void test_multiframe_combat_projectile_weapon_replay_parity() {
    std::cout << "[+] Testing multi-frame combat/projectile/weapon deterministic .lfr parity..." << std::endl;
    const auto orig_cwd = std::filesystem::current_path();
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    SDL_SetHint(SDL_HINT_AUDIODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    const std::string tmp_fighter = "tmp_mf_fighter.dat";
    const std::string tmp_ball    = "tmp_mf_ball.dat";
    const std::string tmp_stick   = "tmp_mf_stick.dat";
    const std::string tmp_bg      = "tmp_mf_bg.dat";
    const std::string tmp_stg     = "tmp_mf_stg.dat";
    const std::string tmp_data    = "tmp_mf_data.txt";
    const std::string tmp_lfr     = "tmp_mf_combat.lfr";
    const std::string tmp_bad_lfr = "tmp_mf_tampered.lfr";

    auto write_enc = [](const std::string& path, const std::string& plain) {
        auto enc = cipher_t::encrypt(plain);
        std::ofstream out(path, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };

    const std::string fighter_dat =
        "<bmp_begin>\nname: Fighter\n<bmp_end>\n"
        "<frame> 0 stand\n"
        " pic: 0 state: 0 wait: 3 next: 0 dvx: 0 dvy: 0 centerx: 40 centery: 79 hit_a: 60\n"
        " bdy:\n  kind: 0 x: 20 y: 20 w: 40 h: 60\n bdy_end\n"
        "<frame_end>\n"
        "<frame> 60 punch\n"
        " pic: 1 state: 3 wait: 2 next: 61 dvx: 3 dvy: 0 centerx: 40 centery: 79\n"
        " bdy:\n  kind: 0 x: 20 y: 20 w: 40 h: 60\n bdy_end\n"
        " itr:\n  kind: 0 x: 35 y: 20 w: 45 h: 45 dvx: 3 injury: 25 vrest: 8\n itr_end\n"
        " opoint:\n  kind: 1 x: 65 y: 40 action: 0 dvx: 12 dvy: 0 oid: 207 facing: 0\n opoint_end\n"
        "<frame_end>\n"
        "<frame> 61 recover\n"
        " pic: 0 state: 0 wait: 4 next: 0 dvx: 0 dvy: 0 centerx: 40 centery: 79\n"
        " bdy:\n  kind: 0 x: 20 y: 20 w: 40 h: 60\n bdy_end\n"
        "<frame_end>\n";
    const std::string ball_dat =
        "<bmp_begin>\nname: Ball\n<bmp_end>\n"
        "<frame> 0 flying\n"
        " pic: 0 state: 3000 wait: 4 next: 0 dvx: 10 dvy: 0 centerx: 20 centery: 20\n"
        " itr:\n  kind: 0 x: 0 y: 0 w: 40 h: 40 dvx: 4 injury: 15 vrest: 10\n itr_end\n"
        "<frame_end>\n";
    const std::string stick_dat =
        "<bmp_begin>\nname: Stick\nweapon_hp: 100\n<bmp_end>\n"
        "<frame> 0 idle\n"
        " pic: 0 state: 1000 wait: 4 next: 0 dvx: 0 dvy: 0 centerx: 15 centery: 15\n"
        " bdy:\n  kind: 0 x: 0 y: 0 w: 30 h: 30\n bdy_end\n"
        "<frame_end>\n";

    write_enc(tmp_fighter, fighter_dat);
    write_enc(tmp_ball, ball_dat);
    write_enc(tmp_stick, stick_dat);
    write_enc(tmp_bg, "name: ParityArena\nwidth: 1400 zboundary: 320 480\nlayer:\n bg\\test.bmp\n width: 800 x: 0 y: 0\nlayer_end\n");
    write_enc(tmp_stg, "<stage> id: 0\n  <phase> bound: 1000\n    id: 11 times: 1\n  <phase_end>\n<stage_end>\n");
    {
        std::ofstream mf(tmp_data);
        mf << "<object>\n"
           << "id: 11 type: 0 file: " << tmp_fighter << "\n"
           << "id: 207 type: 3 file: " << tmp_ball << "\n"
           << "id: 100 type: 1 file: " << tmp_stick << "\n"
           << "<object_end>\n"
           << "<background>\nid: 4 file: " << tmp_bg << "\n<background_end>\n";
    }

    assert(app.load_game_manifest(tmp_data, tmp_stg, false));

    // Set up deterministic 2-fighter + dropped weapon battle & record 170 frames
    global_t& w = app.get_world();
    std::memset(w.is_object_exists, 0, sizeof(w.is_object_exists));
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        w.objects[i] = &app.get_fighters()[i];
        object_init(w.objects[i]);
    }
    file_t* f_char = app.find_loaded_file(11);
    file_t* f_stick = app.find_loaded_file(100);
    assert(f_char && f_stick);

    object_t* p1 = w.objects[0];
    object_t* p2 = w.objects[1];
    object_t* wp = w.objects[2];
    p1->file = f_char; p1->team = 1; p1->owner = 0; p1->player_index = 1;
    p1->x = 300; p1->z = 380; p1->x_position = 300.0; p1->z_position = 380.0;
    p1->hp = p1->dark_hp = p1->max_hp = 500; p1->mp = 500; p1->facing = 0;
    p2->file = f_char; p2->team = 2; p2->owner = 1; p2->player_index = 2;
    p2->x = 420; p2->z = 380; p2->x_position = 420.0; p2->z_position = 380.0;
    p2->hp = p2->dark_hp = p2->max_hp = 500; p2->mp = 500; p2->facing = 1;
    wp->file = f_stick; wp->team = 0; wp->owner = 2; wp->weapon_hp = 100;
    wp->x = 350; wp->z = 380; wp->x_position = 350.0; wp->z_position = 380.0;
    wp->hp = wp->dark_hp = wp->max_hp = 100;
    w.is_object_exists[0] = 1;
    w.is_object_exists[1] = 1;
    w.is_object_exists[2] = 1;

    lf2_random_reset();
    replay_initial_state_t init{};
    init.game_mode = MODE_VS;
    init.difficulty = 1;
    init.bg_id = 4;
    init.is_object_exists = w.is_object_exists;
    init.objects = w.objects;
    init.prng_index = static_cast<int32_t>(lf2_random_get_index());
    init.prng_table_3001 = nullptr; // uses active 3,000-byte table at +0x8C8

    // Record directly using deterministic frame inputs across 170 frames (crosses f=0 and f=150)
    app.set_selected_mode(MODE_VS);
    app.set_selected_bg_id(4);
    app.set_difficulty(1);
    app.set_slot_config(0, true, true, 1, 1);
    app.set_slot_config(1, true, true, 1, 2);

    // Pre-build a 170-frame authentic replay with attack pulses that trigger punch + opoint ball
    replay_recorder_t rec;
    assert(rec.start_authentic_recording_with_state(init, tmp_lfr));
    for (int f = 0; f < 170; ++f) {
        replay_frame_10_t rf{};
        // Pulse Attack (bit 0x08) and Right (0x10) on P1, Attack + Left (0x20) on P2
        rf.inputs[0] = (f == 10 || f == 40 || f == 90) ? 0x19 : 0x01;
        rf.inputs[1] = (f == 25 || f == 75) ? 0x29 : 0x01;
        assert(rec.record_frame_10(rf, 0));
    }
    assert(rec.finish_recording());

    // Patch real 150-frame HP sums by running a reference pass with the exact playback engine
    replay_player_t ref_player;
    assert(ref_player.open_replay(tmp_lfr));
    std::vector<uint8_t> patched_block = ref_player.get_raw_block();
    ref_player.close();
    assert(patched_block.size() == AUTHENTIC_LFR_BLOCK_SIZE);
    {
        // Compute exact HP sums at frame 0 and frame 150 by running verify_replay_file once and reading report
        replay_verify_options_t probe_opts{};
        probe_opts.max_frames = 170;
        replay_verify_report_t probe_report{};
        app.verify_replay_file(tmp_lfr, probe_opts, probe_report);
        // Frame 0 sum is 1100 (500 + 500 + 100); read exact sum recorded at frame 150 from probe
        int32_t sum_f0 = 0;
        int32_t sum_f150 = 0;
        for (const auto& fd : probe_report.frame_digests) {
            if (fd.frame == 0) sum_f0 = probe_report.expected_hp_sum == 0 ? 1100 : probe_report.actual_hp_sum;
            if (fd.frame == 150) sum_f150 = fd.active_hp_sum;
        }
        std::memcpy(patched_block.data() + AUTHENTIC_LFR_HP_CHECKSUM_OFFSET, &sum_f0, sizeof(int32_t));
        // If frame 150 wasn't reached in probe (because frame 0 checksum failed), re-patch f0 and re-probe
        if (probe_report.first_desync_frame == 0) {
            sum_f0 = probe_report.actual_hp_sum;
            std::memcpy(patched_block.data() + AUTHENTIC_LFR_HP_CHECKSUM_OFFSET, &sum_f0, sizeof(int32_t));
            std::vector<uint8_t> comp;
            assert(compress_replay_stream(patched_block.data(), patched_block.size(), comp));
            replay_cipher_encrypt(comp.data(), comp.size());
            std::ofstream out(tmp_lfr, std::ios::binary);
            uint32_t csz = static_cast<uint32_t>(comp.size());
            out.write(reinterpret_cast<const char*>(&csz), 4);
            out.write(reinterpret_cast<const char*>(comp.data()), static_cast<std::streamsize>(comp.size()));
            out.close();

            replay_verify_report_t probe2{};
            app.verify_replay_file(tmp_lfr, probe_opts, probe2);
            assert(probe2.first_desync_frame == 150);
            sum_f150 = probe2.actual_hp_sum;
            std::memcpy(patched_block.data() + AUTHENTIC_LFR_HP_CHECKSUM_OFFSET + 4, &sum_f150, sizeof(int32_t));
            std::vector<uint8_t> comp2;
            assert(compress_replay_stream(patched_block.data(), patched_block.size(), comp2));
            replay_cipher_encrypt(comp2.data(), comp2.size());
            std::ofstream out2(tmp_lfr, std::ios::binary);
            uint32_t csz2 = static_cast<uint32_t>(comp2.size());
            out2.write(reinterpret_cast<const char*>(&csz2), 4);
            out2.write(reinterpret_cast<const char*>(comp2.data()), static_cast<std::streamsize>(comp2.size()));
            out2.close();
        }
    }

    // Run verifier TWICE on the valid 170-frame .lfr -> must pass identically
    replay_verify_options_t vopts{};
    vopts.max_frames = 0; // uses +0x144 total_frames == 170
    replay_verify_report_t r1{}, r2{};
    assert(app.verify_replay_file(tmp_lfr, vopts, r1));
    assert(app.verify_replay_file(tmp_lfr, vopts, r2));
    assert(r1.ok && r2.ok);
    assert(r1.total_frames == 170 && r1.frames_executed == 170);
    assert(r1.hp_checks_passed == 2 && r1.hp_checks_failed == 0);
    assert(r1.first_desync_frame == -1);
    assert(r1.final_state_digest == r2.final_state_digest);
    assert(r1.frame_digests.size() == 170 && r2.frame_digests.size() == 170);
    for (size_t i = 0; i < r1.frame_digests.size(); ++i) {
        assert(r1.frame_digests[i].digest == r2.frame_digests[i].digest);
    }

    // Tamper with frame-150 HP checksum (+0x14B8 + 4) -> must detect exact desync at frame 150
    int32_t bad_sum = 0;
    std::memcpy(&bad_sum, patched_block.data() + AUTHENTIC_LFR_HP_CHECKSUM_OFFSET + 4, sizeof(int32_t));
    bad_sum += 77;
    std::memcpy(patched_block.data() + AUTHENTIC_LFR_HP_CHECKSUM_OFFSET + 4, &bad_sum, sizeof(int32_t));
    {
        std::vector<uint8_t> comp;
        assert(compress_replay_stream(patched_block.data(), patched_block.size(), comp));
        replay_cipher_encrypt(comp.data(), comp.size());
        std::ofstream out(tmp_bad_lfr, std::ios::binary);
        uint32_t csz = static_cast<uint32_t>(comp.size());
        out.write(reinterpret_cast<const char*>(&csz), 4);
        out.write(reinterpret_cast<const char*>(comp.data()), static_cast<std::streamsize>(comp.size()));
    }
    replay_verify_report_t r_bad{};
    assert(!app.verify_replay_file(tmp_bad_lfr, vopts, r_bad));
    assert(!r_bad.ok);
    assert(r_bad.first_desync_frame == 150);
    assert(r_bad.hp_checks_passed == 1 && r_bad.hp_checks_failed == 1);
    assert(r_bad.expected_hp_sum == bad_sum && r_bad.actual_hp_sum == bad_sum - 77);

    // JSON serialization smoke check
    const std::string tmp_json = "tmp_mf_report.json";
    assert(write_replay_verify_json(tmp_json, r_bad));
    std::ifstream jin(tmp_json);
    const std::string jtxt((std::istreambuf_iterator<char>(jin)), std::istreambuf_iterator<char>());
    jin.close();
    assert(jtxt.find("\"first_desync_frame\": 150") != std::string::npos);
    assert(jtxt.find("\"ok\": false") != std::string::npos);

    app.shutdown();
    std::remove(tmp_fighter.c_str());
    std::remove(tmp_ball.c_str());
    std::remove(tmp_stick.c_str());
    std::remove(tmp_bg.c_str());
    std::remove(tmp_stg.c_str());
    std::remove(tmp_data.c_str());
    std::remove(tmp_lfr.c_str());
    std::remove(tmp_bad_lfr.c_str());
    std::remove(tmp_json.c_str());
    std::error_code cwd_ec;
    std::filesystem::current_path(orig_cwd, cwd_ec);
    std::cout << "    170-frame combat/projectile/weapon .lfr determinism & desync detection verified 100%!" << std::endl;
}

void test_replay_bg_index_and_stage_seed_restoration() {
    std::cout << "[+] Testing replay bg_id index lookup, hero bag & stage_seed restoration..." << std::endl;
    const std::string orig_cwd = std::filesystem::current_path().string();
    const std::filesystem::path tmp_path = std::filesystem::temp_directory_path() / "tmp_replay_idx_test";
    std::error_code ec;
    std::filesystem::remove_all(tmp_path, ec);
    std::filesystem::create_directories(tmp_path);
    const std::string tmp_dir = tmp_path.generic_string();

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    const std::string tmp_obj = tmp_dir + "/hero.dat";
    const std::string tmp_bg0 = tmp_dir + "/bg0.dat";
    const std::string tmp_bg1 = tmp_dir + "/bg1.dat";
    const std::string tmp_stg = tmp_dir + "/stage.dat";
    const std::string tmp_data = tmp_dir + "/data.txt";
    const std::string tmp_lfr = tmp_dir + "/idx.lfr";

    auto write_enc = [](const std::string& p, const std::string& txt) {
        auto enc = cipher_t::encrypt(txt);
        std::ofstream f(p, std::ios::binary);
        f.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };
    write_enc(tmp_obj, "<bmp_begin>\nname: Dummy\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bg0, "name: ArenaZero\nwidth: 1111 zboundary: 300 450\n");
    write_enc(tmp_bg1, "name: ArenaOne\nwidth: 2222 zboundary: 310 460\n");
    write_enc(tmp_stg, "<stage> id: 0\n<phase> bound: 900\n<phase_end>\n<stage_end>\n");
    {
        std::ofstream f(tmp_data);
        f << "<object>\n"
          << "id: 11 type: 0 file: " << tmp_obj << "\n"
          << "<object_end>\n"
          << "<background>\n"
          << "id: 4 file: " << tmp_bg0 << "\n"
          << "id: 7 file: " << tmp_bg1 << "\n"
          << "<background_end>\n";
    }

    auto write_lfr = [&](int32_t bg_idx, int32_t stage_seed, const int32_t bag[10], int32_t extra) {
        std::vector<uint8_t> block(AUTHENTIC_LFR_BLOCK_SIZE, 0);
        auto w32 = [&](size_t off, int32_t v) { std::memcpy(block.data() + off, &v, 4); };
        w32(0x52 * 4, 0); // MODE_VS
        w32(0x69 * 4, bg_idx);
        for (int k = 0; k < 10; ++k) w32((0x522 + k) * 4, bag[k]);
        w32(0x52c * 4, extra);
        w32(0x52d * 4, stage_seed);
        std::vector<uint8_t> comp;
        assert(compress_replay_stream(block.data(), block.size(), comp));
        replay_cipher_encrypt(comp.data(), comp.size());
        std::ofstream out(tmp_lfr, std::ios::binary);
        uint32_t csz = static_cast<uint32_t>(comp.size());
        out.write(reinterpret_cast<const char*>(&csz), 4);
        out.write(reinterpret_cast<const char*>(comp.data()), static_cast<std::streamsize>(comp.size()));
    };

    assert(app.load_game_manifest(tmp_data, tmp_stg, false));
    assert(app.get_backgrounds().size() == 2);

    const int32_t bag[10] = { 11, 10, 9, 8, 7, 6, 5, 4, 2, 1 };
    write_lfr(1, 1, bag, 4); // bg_id=1 indexes m_backgrounds[1] ("ArenaOne"), NOT id==7
    assert(app.start_replay_playback(tmp_lfr));
    assert(app.get_background().name == "ArenaOne");
    assert(app.get_background().width == 2222);
    assert(app.get_input_phase() == 1);
    int32_t out_bag[10]{};
    int32_t out_cursor = -1;
    get_spawn_hero_bag(out_bag, out_cursor);
    assert(out_cursor == 4);
    for (int k = 0; k < 10; ++k) assert(out_bag[k] == bag[k]);

    // bg_id=99 selects default Arena 99 ("Lee On Road")
    write_lfr(99, 0, bag, 0);
    assert(app.start_replay_playback(tmp_lfr));
    assert(app.get_background().name == "Lee On Road");
    assert(app.get_input_phase() == 0);

    app.shutdown();
    std::filesystem::current_path(orig_cwd, ec);
    std::filesystem::remove_all(tmp_path, ec);
    std::cout << "    Replay bg_id index lookup, hero bag & stage_seed restoration verified!" << std::endl;
}

void test_replay_browser_scroll_and_backup_restore_on_exit() {
    std::cout << "[+] Testing Replay Browser scrolling (>10 files), safe click & backup restore..." << std::endl;
    const std::filesystem::path tmp_dir = std::filesystem::temp_directory_path() / "tmp_replay_scroll_test";
    std::error_code ec;
    std::filesystem::remove_all(tmp_dir, ec);
    std::filesystem::create_directories(tmp_dir);

    auto write_dummy_lfr = [&](const std::string& path, int32_t diff, int32_t unlock_c, const char* p1name) {
        std::vector<uint8_t> block(AUTHENTIC_LFR_BLOCK_SIZE, 0);
        auto w32 = [&](size_t off, int32_t v) { std::memcpy(block.data() + off, &v, 4); };
        w32(0 * 4, diff);
        w32(2 * 4, unlock_c);
        w32(0x52 * 4, 0); // MODE_VS
        w32(0x69 * 4, 99);
        w32(0x144, 10);   // 10 frames stored at AUTHENTIC_LFR_FRAMES_OFFSET so F4 triggers mid-playback
        std::strncpy(reinterpret_cast<char*>(block.data() + 0x14C), p1name, 10);
        std::vector<uint8_t> comp;
        assert(compress_replay_stream(block.data(), block.size(), comp));
        replay_cipher_encrypt(comp.data(), comp.size());
        std::ofstream out(path, std::ios::binary);
        uint32_t csz = static_cast<uint32_t>(comp.size());
        out.write(reinterpret_cast<const char*>(&csz), 4);
        out.write(reinterpret_cast<const char*>(comp.data()), static_cast<std::streamsize>(comp.size()));
    };

    for (int i = 0; i < 13; ++i) {
        char fname[64];
        std::snprintf(fname, sizeof(fname), "20260101_0000%02d_VS.lfr", i);
        write_dummy_lfr((tmp_dir / fname).string(), 2, 1, "ReplayP1");
    }

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    app_control_config_t orig_cfg = app.get_control_config();
    std::strcpy(orig_cfg.players[0].name, "UserOrig");
    app.set_control_config(orig_cfg);
    app.set_difficulty(1);
    app.set_cheat_flags(false, false);

    app.set_replay_dir(tmp_dir.string());
    app.enter_replay_browser();
    assert(app.get_replay_files().size() == 13);
    assert(app.get_replay_cursor() == 0 && app.get_replay_scroll() == 0);

    // Clicking outside any row does NOT launch playback
    app.reset_input();
    app.set_mouse_state(30, 30, true);
    app.update();
    assert(app.get_scene() == scene_t::REPLAY_BROWSER);
    app.set_mouse_state(30, 30, false);
    app.update();

    // Scroll down past row 10 -> scroll window follows cursor
    for (int i = 0; i < 11; ++i) {
        app.send_vk_down(VK_LF2_DOWN); app.update();
        app.send_vk_up(VK_LF2_DOWN);   app.update();
    }
    assert(app.get_replay_cursor() == 11);
    assert(app.get_replay_scroll() == 2);

    // Play selected replay, confirm overrides applied, exit with F4, confirm backup restored
    const std::string chosen = (tmp_dir / app.get_replay_files()[11]).string();
    assert(app.start_replay_playback(chosen));
    assert(app.get_difficulty() == 2);
    assert(app.is_lf2net_unlocked() == true);
    assert(std::string(app.get_control_config().players[0].name) == "ReplayP1");

    app.send_vk_down(VK_LF2_F4);
    app.step_battle_frame();
    app.step_battle_frame();
    assert(app.get_difficulty() == 1);
    assert(app.is_lf2net_unlocked() == false);
    assert(std::string(app.get_control_config().players[0].name) == "UserOrig");

    app.shutdown();
    std::filesystem::remove_all(tmp_dir, ec);
    std::cout << "    Replay Browser scroll (>10 files), safe click & F4 backup restore verified!" << std::endl;
}

int main(int argc, char* argv[]) {
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Battle Replay & Save Configuration Tests ===" << std::endl;

    test_control_txt_config();
    test_replay_filename_generation();
    test_secondary_cipher_parity();
    test_replay_record_and_playback();
    test_dual_format_playback();
    test_authentic_10byte_replay_and_backup();
    test_replay_buffer_slot_free();
    test_replay_pack_initial_state();
    test_app_autorecord_browser_and_playback_roundtrip();
    test_multiframe_combat_projectile_weapon_replay_parity();
    test_replay_bg_index_and_stage_seed_restoration();
    test_replay_browser_scroll_and_backup_restore_on_exit();

    std::cout << "[SUCCESS] All Replay & Save System tests passed with 100% precision!" << std::endl;
    return 0;
}

