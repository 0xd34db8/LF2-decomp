#include <iostream>
#include <cassert>
#include <cstdio>
#include <cstring>
#include <filesystem>
#include <fstream>
#include "cipher.h"
#include "data_txt.h"
#include "dat_loader.h"
#include "audio/audio.h"
#include "graphics/background.h"
#include "app/stage.h"

static std::string resolve_test_path(const std::string& rel) {
    if (std::filesystem::exists(rel)) return rel;
    if (std::filesystem::exists("build/" + rel)) return "build/" + rel;
    if (std::filesystem::exists(".legacy/" + rel)) return ".legacy/" + rel;
    return "";
}

int main(int argc, char* argv[]) {
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Data-Driven Core Verification ===" << std::endl;

    // -------------------------------------------------------------
    // Test 1: Cipher In-Memory Round-Trip
    // -------------------------------------------------------------
    std::cout << "[+] Testing Cipher Encryption & Decryption Round-Trip..." << std::endl;
    const std::string original_text = "LF2_TEST_PAYLOAD: <frame> 0 standing\n   pic: 0  state: 0  wait: 5\n<frame_end>\n";
    std::vector<uint8_t> encrypted = lf2::cipher_t::encrypt(original_text);
    assert(encrypted.size() == lf2::CIPHER_HEADER_SIZE + original_text.size());

    std::string decrypted = lf2::cipher_t::decrypt(encrypted);
    assert(decrypted == original_text);
    std::cout << "    Round-trip successfully restored exact plaintext!" << std::endl;

    // -------------------------------------------------------------
    // Test 2: Decrypt Authentic data/template.dat
    // -------------------------------------------------------------
    std::cout << "[+] Testing Decryption of Authentic data/template.dat..." << std::endl;
    std::string template_text;
    std::string t_path = resolve_test_path("data/template.dat");
    if (!t_path.empty()) {
        bool dec_ok = lf2::cipher_t::decrypt_file(t_path, template_text);
        assert(dec_ok && !template_text.empty());
        assert(template_text.find("<bmp_begin>") != std::string::npos);
        assert(template_text.find("name: Template") != std::string::npos);
        assert(template_text.find("<bmp_end>") != std::string::npos);
        std::cout << "    template.dat decrypted successfully (" << template_text.size() << " bytes)!" << std::endl;
    } else {
        std::cout << "    (Authentic data/template.dat skipped: not found in test path)" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 3: Parse Authentic data/data.txt
    // -------------------------------------------------------------
    std::cout << "[+] Testing Parser for Authentic data/data.txt..." << std::endl;
    lf2::data_txt_t data_manifest;
    std::string d_path = resolve_test_path("data/data.txt");
    if (!d_path.empty()) {
        bool manifest_ok = data_manifest.load_from_file(d_path);
        assert(manifest_ok);
        assert(!data_manifest.get_objects().empty());
        assert(!data_manifest.get_backgrounds().empty());

        // Davis (ID 11)
        const lf2::object_entry_t* davis_entry = data_manifest.find_object(11);
        assert(davis_entry != nullptr);
        assert(davis_entry->type == 0);
        assert(davis_entry->file == "data\\davis.dat");

        // Julian (ID 52)
        const lf2::object_entry_t* julian_entry = data_manifest.find_object(52);
        assert(julian_entry != nullptr);
        assert(julian_entry->type == 0);
        assert(julian_entry->file == "data\\julian.dat");

        // Stick weapon (ID 100)
        const lf2::object_entry_t* stick_entry = data_manifest.find_object(100);
        assert(stick_entry != nullptr);
        assert(stick_entry->type == 1);
        assert(stick_entry->file == "data\\weapon0.dat");

        std::cout << "    data.txt loaded " << data_manifest.get_objects().size() << " objects and " 
                  << data_manifest.get_backgrounds().size() << " backgrounds." << std::endl;
    } else {
        std::cout << "    (Authentic data/data.txt skipped: not found in test path)" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 4: Full Parse of Authentic data/davis.dat into file_t
    // -------------------------------------------------------------
    std::cout << "[+] Testing Full .dat Parser on data/davis.dat..." << std::endl;
    std::string davis_path = resolve_test_path("data/davis.dat");
    if (!davis_path.empty()) {
        lf2::file_t* davis_file = new lf2::file_t();
        bool load_ok = lf2::dat_loader_t::load_file(davis_file, davis_path, 11, 0);
        assert(load_ok);

        // Verify header metadata
        assert(std::string(davis_file->name) == "Davis");
        assert(std::string(davis_file->head) == "sprite\\sys\\davis_f.bmp");
        assert(std::string(davis_file->small) == "sprite\\sys\\davis_s.bmp");
        assert(davis_file->walking_frame_rate == 3);
        assert(davis_file->walking_speed == 5.0);
        assert(davis_file->walking_speedz == 2.5);
        assert(davis_file->running_speed == 10.0);
        assert(davis_file->jump_height == -16.299999);

        // Verify Sprite Sheet metadata
        assert(davis_file->bmp_count == 3);
        assert(std::string(davis_file->bmp_paths[0]) == "sprite\\sys\\davis_0.bmp");
        assert(davis_file->sheet_start[0] == 0 && davis_file->sheet_w[0] == 79 && davis_file->sheet_h[0] == 79);
        assert(davis_file->sheet_row[0] == 10 && davis_file->sheet_col[0] == 7);
        assert(std::string(davis_file->bmp_paths[1]) == "sprite\\sys\\davis_1.bmp");
        assert(davis_file->sheet_start[1] == 70);
        assert(std::string(davis_file->bmp_paths[2]) == "sprite\\sys\\davis_2.bmp");
        assert(davis_file->sheet_start[2] == 140);

        // Verify Frame 0 (Standing)
        const lf2::frame_t& f0 = davis_file->frames[0];
        assert(f0.present == 1);
        assert(f0.pic == 0);
        assert(f0.state == 0);
        assert(f0.wait == 5);
        assert(f0.next == 1);
        assert(f0.centerx == 39);
        assert(f0.centery == 79);
        assert(f0.bpoint.x == 39 && f0.bpoint.y == 34);
        assert(f0.wpoint.kind == 1 && f0.wpoint.x == 23 && f0.wpoint.y == 55);
        assert(f0.bdys_size == 1);
        assert(f0.bdys != nullptr);
        assert(f0.bdys[0].x == 21 && f0.bdys[0].y == 18 && f0.bdys[0].w == 43 && f0.bdys[0].h == 62);

        // Verify Frame 5 (Walking with catch itr)
        const lf2::frame_t& f5 = davis_file->frames[5];
        assert(f5.present == 1);
        assert(f5.pic == 4);
        assert(f5.state == 1);
        assert(f5.wait == 3);
        assert(f5.next == 999);
        assert(f5.itrs_size == 1);
        assert(f5.itrs != nullptr);
        assert(f5.itrs[0].kind == 1); // itr_catch
        assert(f5.itrs[0].x == 40 && f5.itrs[0].y == 16 && f5.itrs[0].w == 25 && f5.itrs[0].h == 65);
        assert(f5.itrs[0].catching_act_1 == 120);
        assert(f5.itrs[0].caught_act_1 == 130);

        std::cout << "    davis.dat parsed successfully:" << std::endl;
        std::cout << "      Name: " << davis_file->name << std::endl;
        std::cout << "      Head: " << davis_file->head << std::endl;
        std::cout << "      Walking speed: " << davis_file->walking_speed << std::endl;
        std::cout << "      Frame 0: pic=" << f0.pic << ", bdy=(" << f0.bdys[0].w << "x" << f0.bdys[0].h << ")" << std::endl;
        std::cout << "      Frame 5: pic=" << f5.pic << ", catch itr=(" << f5.itrs[0].w << "x" << f5.itrs[0].h << ")" << std::endl;

        // -------------------------------------------------------------
        // Test 5: Serialization & Re-Parsing Verification
        // -------------------------------------------------------------
        std::cout << "[+] Testing Serialization to String & Re-parsing..." << std::endl;
        std::string serialized = lf2::dat_loader_t::serialize_to_string(davis_file);
        assert(!serialized.empty());

        lf2::file_t* reloaded_file = new lf2::file_t();
        bool reparse_ok = lf2::dat_loader_t::parse_content(reloaded_file, serialized, 11, 0);
        assert(reparse_ok);
        assert(std::string(reloaded_file->name) == "Davis");
        assert(reloaded_file->frames[0].bdys_size == 1);
        assert(reloaded_file->frames[0].bdys[0].w == 43);
        assert(reloaded_file->frames[5].itrs[0].kind == 1);

        lf2::dat_loader_t::free_file_resources(davis_file);
        delete davis_file;
        lf2::dat_loader_t::free_file_resources(reloaded_file);
        delete reloaded_file;
    } else {
        std::cout << "    (Authentic data/davis.dat skipped: not found in test path)" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 6: Frame Presence Check (0x0040D940)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Frame Presence Validation (0x0040d940)..." << std::endl;
    {
        auto* f = new lf2::file_t();
        std::memset(f, 0, sizeof(lf2::file_t));
        f->frames[0].present = 1;
        f->frames[1].present = 0;
        f->frames[2].present = 2;          // Low byte != 1 -> false
        f->frames[399].present = 0x0101u;  // Low byte == 1 -> true

        assert(!lf2::dat_loader_t::is_frame_present(nullptr, 0));
        assert(!lf2::dat_loader_t::is_frame_present(f, -1));
        assert(!lf2::dat_loader_t::is_frame_present(f, 400));
        assert(lf2::dat_loader_t::is_frame_present(f, 0));
        assert(!lf2::dat_loader_t::is_frame_present(f, 1));
        assert(!lf2::dat_loader_t::is_frame_present(f, 2));
        assert(lf2::dat_loader_t::is_frame_present(f, 399));
        delete f;
    }

    // -------------------------------------------------------------
    // Test 7: Deduplicated .dat Sound Slot Cache Loader (0x0040BD90)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Deduplicated .dat Sound Slot Cache (0x0040bd90)..." << std::endl;
    {
        lf2::dat_loader_t::reset_sound_cache();
        assert(lf2::dat_loader_t::get_sound_cache_count() == 0);

        int32_t s0 = -1, s1 = -1, s_dup = -1, s_preset = 77;
        lf2::dat_loader_t::load_dat_sound_slot(nullptr, &s0, nullptr);
        assert(s0 == -1 && lf2::dat_loader_t::get_sound_cache_count() == 0);

        lf2::dat_loader_t::load_dat_sound_slot("data\\001.wav", &s0, nullptr);
        lf2::dat_loader_t::load_dat_sound_slot("data\\021.wav", &s1, nullptr);
        lf2::dat_loader_t::load_dat_sound_slot("data\\001.wav", &s_dup, nullptr);
        // Authentic quirk: when *out_slot != -1 and path is a cache miss, *out_slot stays unchanged
        lf2::dat_loader_t::load_dat_sound_slot("data\\099.wav", &s_preset, nullptr);

        assert(s0 == 0 && s1 == 1 && s_dup == 0);
        assert(s_preset == 77);
        assert(lf2::dat_loader_t::get_sound_cache_count() == 2);
        assert(std::string(lf2::dat_loader_t::get_cached_sound_path(0)) == "data\\001.wav");
        assert(std::string(lf2::dat_loader_t::get_cached_sound_path(1)) == "data\\021.wav");

        // Verify integration with dat_loader_t::parse_content weapon & frame sound fields
        const std::string snd_dat_txt =
            "<bmp_begin>\n"
            "name: TestWeapon\n"
            "weapon_hit_sound: data\\021.wav\n"
            "weapon_drop_sound: data\\broken.wav\n"
            "weapon_broken_sound: data\\001.wav\n"
            "<bmp_end>\n"
            "<frame> 0 idle\n"
            "  pic: 0 state: 0 wait: 2 next: 0 sound: data\\broken.wav\n"
            "<frame_end>\n";
        auto* wf = new lf2::file_t();
        assert(lf2::dat_loader_t::parse_content(wf, snd_dat_txt, 100, 1));
        assert(wf->weapon_hit_sound_id == 1);    // Hit existing "data\021.wav"
        assert(wf->weapon_drop_sound_id == 2);   // Newly allocated non-numeric "data\broken.wav"
        assert(wf->weapon_broken_sound_id == 0); // Hit existing "data\001.wav"
        assert(wf->frames[0].sound_id == 2);     // Hit deduplicated "data\broken.wav"
        lf2::dat_loader_t::free_file_resources(wf);
        delete wf;
        lf2::dat_loader_t::reset_sound_cache();
    }

    // -------------------------------------------------------------
    // Test 8: Master Manifest Loader, Arena 99 Defaults & CRC (0x004122F0)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Master data.txt Manifest Orchestrator & Arena 99 Defaults (0x004122f0)..." << std::endl;
    {
        lf2::data_txt_t manifest;
        const auto& arena99 = manifest.get_default_arena();
        assert(arena99.name == "Lee On Road");
        assert(arena99.random_label == "Random");
        assert(arena99.width == 2400);
        assert(arena99.zboundary_min == 350 && arena99.zboundary_max == 470);
        assert(arena99.shadow_w == 37 && arena99.shadow_h == 9);
        assert(arena99.shadow_name == "shadow1");
        assert(arena99.back_layers[0] == "back99_1" &&
               arena99.back_layers[1] == "back99_2" &&
               arena99.back_layers[2] == "back99_3");

        const std::string tmp_obj_dat = "_test_manifest_obj.dat";
        const std::string tmp_bg_dat  = "_test_manifest_bg.dat";
        const std::string tmp_stg_dat = "_test_manifest_stage.dat";
        const std::string tmp_manifest = "_test_manifest_data.txt";

        {
            auto enc_obj = lf2::cipher_t::encrypt(
                "<bmp_begin>\nname: MiniHero\nwalking_speed 4.5\n<bmp_end>\n"
                "<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
            std::ofstream f(tmp_obj_dat, std::ios::binary);
            f.write(reinterpret_cast<const char*>(enc_obj.data()), static_cast<std::streamsize>(enc_obj.size()));
        }
        {
            auto enc_bg = lf2::cipher_t::encrypt(
                "name: Forest_Test\nwidth: 1200 zboundary: 310 460\n"
                "layer:\n bg\\forest.bmp\n width: 900 x: 0 y: 100\nlayer_end\n");
            std::ofstream f(tmp_bg_dat, std::ios::binary);
            f.write(reinterpret_cast<const char*>(enc_bg.data()), static_cast<std::streamsize>(enc_bg.size()));
        }
        {
            auto enc_stg = lf2::cipher_t::encrypt(
                "<stage>\nid: 1\n<phase>\nbound: 700\nid: 11 <soldier>\n<phase_end>\n<stage_end>\n");
            std::ofstream f(tmp_stg_dat, std::ios::binary);
            f.write(reinterpret_cast<const char*>(enc_stg.data()), static_cast<std::streamsize>(enc_stg.size()));
        }
        {
            std::ofstream f(tmp_manifest);
            f << "<object>\nid: 11 type: 0 file: " << tmp_obj_dat << "\n<object_end>\n"
              << "<background>\nid: 4 file: " << tmp_bg_dat << "\n<background_end>\n";
        }

        std::vector<lf2::file_t*> loaded_files;
        std::vector<lf2::background_t> loaded_bgs;
        lf2::stage_manager_t loaded_stages;
        assert(manifest.load_manifest_assets(tmp_manifest, loaded_files, loaded_bgs, &loaded_stages, tmp_stg_dat));
        assert(loaded_files.size() == 1);
        assert(std::string(loaded_files[0]->name) == "MiniHero");
        assert(loaded_bgs.size() == 1);
        assert(loaded_bgs[0].name == "Forest Test" && loaded_bgs[0].width == 1200);
        assert(loaded_stages.get_stage(1) != nullptr);
        assert(loaded_stages.get_stage(1)->phases[0].enemies[0].times == 50);
        assert(manifest.get_data_crc() != 0);

        for (auto* fp : loaded_files) {
            lf2::dat_loader_t::free_file_resources(fp);
            delete fp;
        }
        std::remove(tmp_obj_dat.c_str());
        std::remove(tmp_bg_dat.c_str());
        std::remove(tmp_stg_dat.c_str());
        std::remove(tmp_manifest.c_str());
    }

    // -------------------------------------------------------------
    // Test 9: Developer Cipher CLI VK Translator & State Machine (0x00414450 & 0x00414B70)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Cipher CLI VK Translator & Interactive State Machine (0x00414450 & 0x00414b70)..." << std::endl;
    {
        assert(lf2::cipher_cli_vk_to_char(0x20, false, false) == ' ');
        assert(lf2::cipher_cli_vk_to_char('A', false, false) == 'a');
        assert(lf2::cipher_cli_vk_to_char('A', true,  false) == 'A');
        assert(lf2::cipher_cli_vk_to_char('A', false, true)  == 'A');
        assert(lf2::cipher_cli_vk_to_char('A', true,  true)  == 'a');
        assert(lf2::cipher_cli_vk_to_char(0x65, false, false) == '5');
        assert(lf2::cipher_cli_vk_to_char(0x6b, false, false) == '+');
        assert(lf2::cipher_cli_vk_to_char(0xbd, false, false) == '-');
        assert(lf2::cipher_cli_vk_to_char(0xbd, true,  false) == '_');
        assert(lf2::cipher_cli_vk_to_char(0xdc, false, false) == '\\');
        assert(lf2::cipher_cli_vk_to_char(0x31, true,  false) == '!');
        assert(lf2::cipher_cli_vk_to_char(0x70, false, false) == '\0'); // F1 unmapped

        // Verify 77-entry helpme batch list boundaries
        assert(std::string(lf2::dat_cipher_cli_t::HELPME_BATCH_FILES[0]) == "data\\template.txt");
        assert(std::string(lf2::dat_cipher_cli_t::HELPME_BATCH_FILES[76]) == "data\\data.txt");

        const std::string cli_txt = "_cli_rt.txt";
        const std::string cli_dat = "_cli_rt.dat";
        const std::string cli_dec = "_cli_dec_tmp.txt";
        const std::string payload = "name: CliCipherTest\nwalking_speed 6.0\n";
        {
            std::ofstream f(cli_txt, std::ios::binary);
            f << payload;
        }

        uint8_t keys[lf2::CIPHER_CLI_KEY_TABLE_SIZE];
        std::memset(keys, 'u', sizeof(keys));
        lf2::dat_cipher_cli_t cli;

        // State 0 -> press 'E' -> State 1 (Encrypt)
        keys[0x45] = 'd';
        cli.step(keys, false, nullptr, cli_dec);
        assert(cli.get_state() == 1 && keys[0x45] == 'u');

        // Type "_cli_rt.txx", backspace 'x', type 't', press Enter -> produces _cli_rt.dat and returns to State 0
        auto tap_char = [&](uint32_t vk, bool shift) {
            keys[0x10] = shift ? 'd' : 'u';
            keys[vk] = 'd';
            cli.step(keys, false, nullptr, cli_dec);
            keys[0x10] = 'u';
        };
        tap_char(0xbd, true);  // '_'
        tap_char('C', false);  // 'c'
        tap_char('L', false);  // 'l'
        tap_char('I', false);  // 'i'
        tap_char(0xbd, true);  // '_'
        tap_char('R', false);  // 'r'
        tap_char('T', false);  // 't'
        tap_char(0xbe, false); // '.'
        tap_char('T', false);  // 't'
        tap_char('X', false);  // 'x'
        tap_char('X', false);  // 'x'
        assert(cli.get_input() == "_cli_rt.txx");
        tap_char(0x08, false); // Backspace
        tap_char('T', false);  // 't'
        assert(cli.get_input() == "_cli_rt.txt");

        keys[0x0d] = 'd'; // Enter
        cli.step(keys, false, nullptr, cli_dec);
        assert(cli.get_state() == 0 && std::filesystem::exists(cli_dat));

        // State 0 -> press 'D' -> State 2 (Decrypt) -> empty Enter cancels back to State 0
        keys[0x44] = 'd';
        cli.step(keys, false, nullptr, cli_dec);
        assert(cli.get_state() == 2);
        keys[0x0d] = 'd';
        cli.step(keys, false, nullptr, cli_dec);
        assert(cli.get_state() == 0);

        // State 0 -> press 'D' -> type "_cli_rt.dat" -> Enter decrypts into cli_dec
        keys[0x44] = 'd';
        cli.step(keys, false, nullptr, cli_dec);
        tap_char(0xbd, true);  tap_char('C', false); tap_char('L', false); tap_char('I', false);
        tap_char(0xbd, true);  tap_char('R', false); tap_char('T', false); tap_char(0xbe, false);
        tap_char('D', false);  tap_char('A', false); tap_char('T', false);
        assert(cli.get_input() == "_cli_rt.dat");
        keys[0x0d] = 'd';
        cli.step(keys, false, nullptr, cli_dec);
        assert(cli.get_state() == 0);

        std::ifstream dec_in(cli_dec, std::ios::binary);
        assert(dec_in.is_open());
        std::string restored((std::istreambuf_iterator<char>(dec_in)), std::istreambuf_iterator<char>());
        dec_in.close();
        assert(restored == payload);

        std::remove(cli_txt.c_str());
        std::remove(cli_dat.c_str());
        std::remove(cli_dec.c_str());
    }

    // -------------------------------------------------------------
    // Test 10: Default frame.wait == 0 and cpoint.throwvx == 0 parity (0x0040bbf0 / 0x0040ef70)
    // -------------------------------------------------------------
    std::cout << "[+] Testing default frame.wait == 0 and cpoint.throwvx == 0 parity..." << std::endl;
    {
        auto f = std::make_unique<lf2::file_t>();
        const std::string dat =
            "<bmp_begin>\nname: CpointDefault\n<bmp_end>\n"
            "<frame> 0 stand\n pic: 0 state: 0\n<frame_end>\n"
            "<frame> 120 catch\n pic: 1 state: 9 wait: 3 next: 0\n"
            "  cpoint:\n    kind: 1 x: 30 y: 40 vaction: 130\n  cpoint_end:\n"
            "<frame_end>\n";
        assert(lf2::dat_loader_t::parse_content(f.get(), dat, 11, lf2::TYPE_CHARACTER));
        assert(f->frames[0].wait == 0);
        assert(f->frames[1].wait == 0);
        assert(f->frames[120].cpoint.kind == 1);
        assert(f->frames[120].cpoint.vaction == 130);
        assert(f->frames[120].cpoint.throwvx == 0);
        lf2::dat_loader_t::free_file_resources(f.get());
    }

    // -------------------------------------------------------------
    // Test 11: Top-level <weapon_strength_list> after <bmp_end> including zwidth:
    // -------------------------------------------------------------
    std::cout << "[+] Testing top-level <weapon_strength_list> with zwidth: parsing..." << std::endl;
    {
        auto f = std::make_unique<lf2::file_t>();
        const std::string dat =
            "<bmp_begin>\nname: BatTest\nweapon_hp: 100\n<bmp_end>\n"
            "<weapon_strength_list>\n"
            "  entry: 1 normal_attack\n"
            "    dvx: 8 dvy: -4 fall: 40 arest: 12 vrest: 6 respond: 1 effect: 0 bdefend: 20 injury: 35 zwidth: 18\n"
            "  entry: 2 jump_attack\n"
            "    injury: 55 zwidth: 24\n"
            "<weapon_strength_list_end>\n";
        assert(lf2::dat_loader_t::parse_content(f.get(), dat, 100, lf2::TYPE_LIGHT_WEAPON));
        assert(f->attacking_itrs[1].dvx == 8);
        assert(f->attacking_itrs[1].dvy == -4);
        assert(f->attacking_itrs[1].fall == 40);
        assert(f->attacking_itrs[1].injury == 35);
        assert(f->attacking_itrs[1].zwidth == 18);
        assert(f->attacking_itrs[2].injury == 55);
        assert(f->attacking_itrs[2].zwidth == 24);
        lf2::dat_loader_t::free_file_resources(f.get());
    }

    std::cout << "[SUCCESS] All Data-Driven Core tests passed with 100% precision!" << std::endl;
    return 0;
}

