#include <iostream>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <memory>
#include <set>
#include <SDL.h>
#include "app/app.h"
#include "app/hud_overlays.h"
#include "app/menu.h"
#include "app/stage.h"
#include "audio/bgm.h"
#include "core/ad_stubs.h"
#include "data/cipher.h"
#include "gameplay/entity.h"
#include "graphics/display.h"

using namespace lf2;

void test_battle_setup_characters()
{
    std::cout << "[+] Testing 1:1 Battle Setup Parameters & Vitals (0x00436900)..." << std::endl;
    global_t world;
    std::memset(&world, 0, sizeof(world));

    std::vector<player_slot_t> slots(2);
    // Player 1: Davis, Team 1
    slots[0].active = true;
    slots[0].char_id = DAVIS_DAT;
    slots[0].team = 1;
    slots[0].is_human = true;

    // Player 2: Dennis, Team 2
    slots[1].active = true;
    slots[1].char_id = DENNIS_DAT;
    slots[1].team = 2;
    slots[1].is_human = false;

    setup_battle_characters(&world, slots, 100, 500, 150, 350);

    // Verify Player 1
    assert(world.is_object_exists[0] == 1);
    object_t* p1 = world.objects[0];
    assert(p1 != nullptr);
    assert(p1->hp == 500);
    assert(p1->dark_hp == 500);
    assert(p1->max_hp == 500);
    assert(p1->mp == 500);
    assert(p1->invincible_time == 75);
    assert(p1->team == 1);
    assert(p1->x >= 100 && p1->x <= 500);
    assert(p1->y == 0);
    assert(p1->z >= 150 && p1->z <= 350);

    // Verify Player 2
    assert(world.is_object_exists[1] == 1);
    object_t* p2 = world.objects[1];
    assert(p2 != nullptr);
    assert(p2->hp == 500);
    assert(p2->dark_hp == 500);
    assert(p2->max_hp == 500);
    assert(p2->mp == 500);
    assert(p2->invincible_time == 75);
    assert(p2->team == 2);

    // Clean up allocated objects
    delete p1; world.objects[0] = nullptr;
    delete p2; world.objects[1] = nullptr;

    std::cout << "    Starting vitals (500 HP/MP, 75 invincibility) and spawn bounds verified!" << std::endl;
}

void test_stage_parser_and_progression()
{
    std::cout << "[+] Testing Stage Script Parser & Phase Progression..." << std::endl;

    std::string script = R"(
<stage> id: 1
    <phase> bound: 1000
        music: bgm\stage1.wma
        id: 30 hp: 60 times: 2 # bandit
    <phase_end>

    <phase> bound: 2000
        music: bgm\stage2.wma
        id: 31 hp: 120 times: 1 boss: 1 # hunter boss
    <phase_end>
<stage_end>
)";

    stage_manager_t stage_mgr;
    bool ok = stage_mgr.parse_stage_text(script);
    assert(ok == true);
    assert(stage_mgr.get_stage_count() == 1);

    const stage_definition_t* stage = stage_mgr.get_stage(1);
    assert(stage != nullptr);
    assert(stage->phases.size() == 2);
    assert(stage->phases[0].bound == 1000);
    assert(stage->phases[0].enemies.size() == 1);
    assert(stage->phases[0].enemies[0].id == 30);
    assert(stage->phases[0].enemies[0].times == 2);

    // Test stage initialization in game world
    global_t world;
    std::memset(&world, 0, sizeof(world));

    // Player 1 in slot 0
    object_t player;
    object_init(&player);
    player.hp = 500;
    player.team = 1;
    world.objects[0] = &player;
    world.is_object_exists[0] = 1;

    stage_mgr.start_stage(1, &world);
    assert(stage_mgr.get_current_phase_index() == 0);

    // Verify 2 enemies spawned on team 5 in slots 10 and 11
    assert(world.is_object_exists[10] == 1);
    assert(world.is_object_exists[11] == 1);
    assert(world.objects[10]->team == 5);
    assert(world.objects[11]->team == 5);
    assert(world.objects[10]->hp == 60);

    // Defeat 1 enemy: phase should not advance yet
    world.objects[10]->hp = 0;
    stage_mgr.update_stage(&world, 500);
    assert(stage_mgr.get_current_phase_index() == 0);
    assert(stage_mgr.is_stage_cleared() == false);

    // Defeat second enemy: phase should advance to phase 1 (boss phase)
    world.objects[11]->hp = 0;
    stage_mgr.update_stage(&world, 500);
    assert(stage_mgr.get_current_phase_index() == 1);

    // Verify boss spawned in slot 12
    assert(world.is_object_exists[12] == 1);
    assert(world.objects[12]->hp == 120);

    // Defeat boss: stage should be cleared!
    world.objects[12]->hp = 0;
    stage_mgr.update_stage(&world, 1000);
    assert(stage_mgr.is_stage_cleared() == true);
    assert(stage_mgr.is_stage_failed() == false);

    // Clean up allocated objects
    for (uint32_t i = 10; i < 15; ++i) {
        if (world.objects[i]) {
            delete world.objects[i];
            world.objects[i] = nullptr;
        }
    }

    std::cout << "    Stage phase transitions, enemy wave spawning, and clearance verified!" << std::endl;
}

void test_authentic_stage_dat_loading()
{
    std::cout << "[+] Testing Authentic Little Fighter 2 stage.dat Decryption & Parsing..." << std::endl;
    stage_manager_t stage_mgr;
    const std::string paths[] = { "data/stage.dat", "build/data/stage.dat", ".legacy/data/stage.dat" };
    bool ok = false;
    for (const auto& p : paths) {
        if (stage_mgr.load_stages(p)) {
            ok = true;
            break;
        }
    }
    if (ok) {
        assert(stage_mgr.get_stage_count() > 0);
        const stage_definition_t* s50 = stage_mgr.get_stage(50); // Survival Stage
        assert(s50 != nullptr);
        assert(!s50->phases.empty());
        std::cout << "    Authentic stage.dat loaded " << stage_mgr.get_stage_count()
                  << " stages (Stage 50 has " << s50->phases.size() << " phases)!" << std::endl;
    } else {
        std::cout << "    (Authentic stage.dat skipped: not found in path)" << std::endl;
    }
}

void test_stage_dat_loader_binary_parity()
{
    std::cout << "[+] Testing 1:1 stage_dat_loader Parity (0x0040c910)..." << std::endl;
    // Also exercises two authentic shipped stage.dat quirks:
    //  - Stage 50 omitting <stage_end> directly before the next "<stage> id: 0"
    //  - Inline "#milk" token followed by "ratio: 0.75" on the same line
    const std::string multiline_script =
        "<stage> id: 50 #Survival\n"
        "<phase> bound: 1500\n"
        "id: 122 x: 100 #milk ratio: 0.75\n"
        "<phase_end>\n"
        "<stage>\n"
        "id: 0\n"
        "<phase>\n"
        "bound: 900\n"
        "music: bgm\\stage1.wma\n"
        "id: 30 hp: 350 x: 960 y: -20 times: 2 reserve: 1 join: 100 join_reserve: 1 act: 12 ratio: 0.5 <boss>\n"
        "id: 31 <soldier>\n"
        "id: 32\n"
        "when_clear_goto_phase: 2\n"
        "<phase_end>\n"
        "<stage_end>\n"
        "<stage>\n"
        "id: 60\n"
        "<phase>\n"
        "bound: 500\n"
        "id: 30\n"
        "<phase_end>\n"
        "<stage_end>\n";

    const std::string tmp_stage_dat = "_test_tmp_stage_parity.dat";
    {
        std::vector<uint8_t> enc = cipher_t::encrypt(multiline_script);
        std::ofstream out(tmp_stage_dat, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    }

    stage_manager_t mgr;
    assert(mgr.load_stages(tmp_stage_dat));
    std::remove(tmp_stage_dat.c_str());

    // Stage 60 is out of [0, 60) range and must be ignored; Stage 50 (missing <stage_end>) & Stage 0 survive!
    assert(mgr.get_stage(60) == nullptr);
    assert(mgr.get_stage_count() == 2);

    const stage_definition_t* st50 = mgr.get_stage(50);
    assert(st50 != nullptr && st50->phases.size() == 1);
    assert(st50->phases[0].enemies.size() == 1);
    assert(st50->phases[0].enemies[0].id == 122 && st50->phases[0].enemies[0].spawn_x == 100);
    assert(std::fabs(st50->phases[0].enemies[0].ratio - 0.75) < 1e-9);

    const stage_definition_t* st0 = mgr.get_stage(0);
    assert(st0 != nullptr && st0->phases.size() == 1);
    const stage_phase_t& ph0 = st0->phases[0];
    assert(ph0.bound == 900);
    assert(ph0.music == "bgm\\stage1.wma");
    assert(ph0.when_clear_goto_phase == 2);
    assert(ph0.enemies.size() == 3);

    // Spawn 0: explicit boss attributes
    assert(ph0.enemies[0].id == 30);
    assert(ph0.enemies[0].hp == 350);
    assert(ph0.enemies[0].spawn_x == 960);
    assert(ph0.enemies[0].spawn_y == -20);
    assert(ph0.enemies[0].times == 2);
    assert(ph0.enemies[0].reserve == 1);
    assert(ph0.enemies[0].join == 100);
    assert(ph0.enemies[0].join_reserve == 1);
    assert(ph0.enemies[0].act == 12);
    assert(std::fabs(ph0.enemies[0].ratio - 0.5) < 1e-9);
    assert(ph0.enemies[0].is_boss && ph0.enemies[0].role == 2);

    // Spawn 1: <soldier> sets role=1, times=50, and inherits default x = bound + 80 = 980, hp=500, act=9
    assert(ph0.enemies[1].id == 31);
    assert(ph0.enemies[1].is_soldier && ph0.enemies[1].role == 1);
    assert(ph0.enemies[1].times == 50);
    assert(ph0.enemies[1].spawn_x == 980);
    assert(ph0.enemies[1].hp == 500);
    assert(ph0.enemies[1].act == 9);
    assert(ph0.enemies[1].ratio == 0.0);

    // Spawn 2: unadorned spawn inherits all authentic binary defaults
    assert(ph0.enemies[2].id == 32);
    assert(ph0.enemies[2].hp == 500 && ph0.enemies[2].times == 1 && ph0.enemies[2].act == 9);
    assert(ph0.enemies[2].spawn_x == 980 && ph0.enemies[2].spawn_y == 0 && ph0.enemies[2].role == 0);

    std::cout << "    0x0040c910 multi-line tokens, bound+80 default x, <soldier> times=50 & defaults verified!" << std::endl;
}

void test_hud_overlays_loading_and_charmenu()
{
    std::cout << "[+] Testing Replay HUD, Select/Border Rects, Menu BG, Loading Tick, Pump & Charmenu..." << std::endl;

    // 1. Offline ad stubs linkage checks (0x00423b00, 0x0043c4a0, 0x0043c690, 0x0043c710)
    int dummy_lbtn = 0;
    ad_banner_render(&dummy_lbtn);
    assert(ad_banner_init() == 0);
    ad_info_reset();
    ad_info_save();

    // 2. Display context create_window_and_device (0x0043bdd0)
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    display_context_t disp;
    int pmode = 0;
    assert(disp.create_window_and_device(false, &pmode, true));
    assert(pmode == 3);
    assert(disp.create_window_and_device(true, &pmode, true));
    assert(pmode == 2);

    // Switch back to windowed software renderer for pixel-accurate readback checks
    assert(disp.create_window_and_device(false, &pmode, true));
    renderer_t renderer(disp.get_renderer());

    auto read_pixel = [&](int px, int py) -> uint32_t {
        SDL_Rect r = { px, py, 1, 1 };
        uint32_t pix = 0;
        assert(SDL_RenderReadPixels(disp.get_renderer(), &r, SDL_PIXELFORMAT_ARGB8888, &pix, 4) == 0);
        return pix & 0x00FFFFFFu;
    };

    // 3. load_game_art_clear (0x0043e8e0) & present_backbuffer (0x0043e940)
    uint32_t fmt = 0;
    renderer.fill_color_rect(10, 10, 8, 8, 0x112233u);
    assert(load_game_art_clear(renderer, &fmt));
    assert(read_pixel(12, 12) == 0x000000u);
    assert(present_backbuffer(renderer, 1) == 0);
    assert(present_backbuffer(renderer, 3) == 0);
    assert(present_backbuffer(renderer, 99) == 99);

    // 4. draw_border_rect (0x00438ad0) & draw_select_rect (0x004389a0)
    renderer.fill_surface(0x000000u);
    draw_border_rect(renderer, 20, 30, 12, 10, 0xFF0000u);
    assert(read_pixel(20, 30) == 0x000000u); // clipped corner untouched
    assert(read_pixel(21, 30) == 0xFF0000u); // top edge
    assert(read_pixel(21, 39) == 0xFF0000u); // bottom edge
    assert(read_pixel(20, 31) == 0xFF0000u); // left edge
    assert(read_pixel(31, 31) == 0xFF0000u); // right edge

    uint32_t anim = 0;
    renderer.fill_surface(0x000000u);
    draw_select_rect(renderer, 50, 60, 12, 10, 0x00FF00u, anim);
    assert(anim == 1);
    assert(read_pixel(50, 59) == 0x000000u); // thin 1px phase

    renderer.fill_surface(0x000000u);
    draw_select_rect(renderer, 50, 60, 12, 10, 0x00FF00u, anim);
    assert(anim == 2);
    assert(read_pixel(50, 59) == 0x00FF00u); // thick 2px outer ring
    assert(read_pixel(50, 60) == 0x00FF00u); // thick 2px inner ring
    draw_select_rect(renderer, 50, 60, 12, 10, 0x00FF00u, anim);
    draw_select_rect(renderer, 50, 60, 12, 10, 0x00FF00u, anim);
    assert(anim == 0);

    // 5. render_replay_hud (0x0041b390)
    replay_hud_layout_t rh_battle = render_replay_hud(&renderer, 4, 108000, 45, "Marti", "Final");
    assert(rh_battle.show_author && rh_battle.author_y == 0x9b);
    assert(rh_battle.show_info && rh_battle.info_y == 0xb1);
    assert(rh_battle.timer_text == "00:02 / 01:00:00");

    replay_hud_layout_t rh_hidden = render_replay_hud(&renderer, 0, 900, 15, "<No name>", "<No info>");
    assert(!rh_hidden.show_author && !rh_hidden.show_info);
    assert(rh_hidden.timer_text == "00:01 / 00:30");

    // 6. menu_bg_load (0x00423840) & menu_bg_free (0x00423910)
    menu_bg_state_t mbg{};
    menu_bg_load(renderer, mbg, 0);
    assert(mbg.bg_index == 1 && mbg.resource_name == "MENU_BACK1");
    menu_bg_load(renderer, mbg, 25);
    assert(mbg.bg_index == 13 && mbg.resource_name == "MENU_BACK13");
    menu_bg_free(renderer, mbg);
    assert(mbg.texture == nullptr && mbg.bg_index == 0 && mbg.resource_name.empty());

    // 7. lf2_pump_one_event (0x0043d230)
    while (lf2_pump_one_event(nullptr)) {}
    SDL_Event pushed{};
    pushed.type = SDL_USEREVENT;
    pushed.user.code = 777;
    assert(SDL_PushEvent(&pushed) == 1);
    SDL_Event popped{};
    assert(lf2_pump_one_event(&popped) == true);
    assert(popped.type == SDL_USEREVENT && popped.user.code == 777);
    assert(lf2_pump_one_event(&popped) == false);

    // 8. loading_progress_tick (0x004242e0)
    loading_progress_state_t lp{};
    lp.mouse_x = 900;
    lp.mouse_y = 600;
    assert(loading_progress_tick(lp, &renderer, "Loading...", 1000, false) == false);
    assert(lp.last_wait_ms == 5);
    assert(loading_progress_tick(lp, &renderer, "Loading...", 1034, false) == true);
    assert(lp.last_tick_ms == 1033 && lp.pulse_phase == 1 && lp.last_text_color == 0xff6464u);
    assert(lp.clamped_cursor_x == 0x307 && lp.clamped_cursor_y == 0x217);

    // Lag clamp (>100ms): base snaps to 1500 - 100 = 1400, then +33 -> 1433
    assert(loading_progress_tick(lp, &renderer, "Loading...", 1500, false) == true);
    assert(lp.last_tick_ms == 1433 && lp.pulse_phase == 2 && lp.last_text_color == 0xffb4b4u);
    loading_progress_tick(lp, nullptr, "Loading...", 1534, false); // phase 3
    loading_progress_tick(lp, nullptr, "Loading...", 1568, false); // phase 4
    loading_progress_tick(lp, nullptr, "Loading...", 1602, false); // phase 5 -> white
    assert(lp.pulse_phase == 5 && lp.last_text_color == 0xffffffu);

    renderer.clear_textures();
    disp.destroy_window();
    SDL_Quit();

    // 9. charmenu_flow card geometry & scene execution (0x00429730)
    int32_t cx = 0, cy = 0;
    app_t::get_charmenu_card_pos(0, cx, cy);
    assert(cx == 147 && cy == 94);
    app_t::get_charmenu_card_pos(7, cx, cy);
    assert(cx == 606 && cy == 306);
    std::string rpath = app_t::format_charmenu_replay_path(0, 0);
    assert(rpath.find("recording\\") == 0 && rpath.find("_VS.lfr") != std::string::npos);

    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));
    app.change_scene(scene_t::CHAR_SELECT);
    app.render();
    app.shutdown();

    std::cout << "    Replay HUD, select/border rect, menu BG, loading pacer & charmenu verified 100%!" << std::endl;
}

void test_spawn_unit_parity()
{
    std::cout << "[+] Testing 1:1 spawn_unit Parity (0x00437400)..." << std::endl;
    reset_spawn_hero_bag();

    global_t world{};
    std::vector<std::unique_ptr<object_t>> pool;
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        pool.push_back(std::make_unique<object_t>());
        world.objects[i] = pool.back().get();
    }

    std::vector<std::unique_ptr<file_t>> files;
    auto make_file = [&](uint32_t id, uint32_t type, int32_t whp = 100) -> file_t* {
        files.push_back(std::make_unique<file_t>());
        file_t* f = files.back().get();
        std::memset(f, 0, sizeof(file_t));
        f->id = id;
        f->type = type;
        f->weapon_hp = whp;
        return f;
    };

    const uint32_t hero_ids[10] = { 1, 2, 4, 5, 6, 11, 9, 10, 8, 7 };
    uint32_t fidx = 0;
    for (uint32_t hid : hero_ids) {
        world.files[fidx++] = make_file(hid, TYPE_CHARACTER);
    }
    world.files[fidx++] = make_file(BANDIT_DAT, TYPE_CHARACTER);
    world.files[fidx++] = make_file(HUNTER_DAT, TYPE_CHARACTER);
    world.files[fidx++] = make_file(MARK_DAT, TYPE_CHARACTER);
    world.files[fidx++] = make_file(CRIMINAL_DAT, TYPE_CRIMINAL);
    world.files[fidx++] = make_file(MILK_DAT, TYPE_DRINK, 50);

    // 1. Slot allocation & reservation skip
    uint8_t reserved[MAX_OBJECTS]{};
    reserved[20] = 1;
    stage_spawn_env_t env{};
    env.difficulty = 0;
    env.bg_width = 2000;
    env.bg_zmin = 350;
    env.bg_zmax = 470;
    env.slot_reserved = reserved;

    stage_unit_spawn_state_t st{};
    st.id = BANDIT_DAT;
    st.hp = 200;
    st.spawn_x = 500;
    st.act = 12;
    st.spawn_y = -15;
    int32_t s_bandit = spawn_unit(&world, st, 0, env);
    assert(s_bandit == 21);
    assert(st.spawned_slots[0] == 21 && st.spawned_count == 1);
    assert(world.objects[21]->hp == 200 && world.objects[21]->team == 5);
    assert(world.objects[21]->blink_time == 20 && world.objects[21]->frame_id1 == 12);
    assert(world.objects[21]->y == -15);
    assert(world.objects[21]->y_velocity == 0.0 && world.objects[21]->z_velocity == 0.1);
    assert(world.objects[21]->x >= 500 && world.objects[21]->x < 800);
    assert(world.objects[21]->z >= 350 && world.objects[21]->z < 470);
    assert(world.objects[21]->facing == ((env.bg_width - 794 < world.objects[21]->x) ? FACING_LEFT : FACING_RIGHT));

    // 2. Difficulty scaling: CRAZY! (-1 -> 1.5x), Easy (2 -> 0.75x), Criminal (300) exempt
    env.difficulty = -1;
    st.id = BANDIT_DAT;
    st.hp = 200;
    int32_t s_crazy = spawn_unit(&world, st, 1, env);
    assert(s_crazy >= 20 && world.objects[s_crazy]->hp == 300);

    env.difficulty = 2;
    int32_t s_easy = spawn_unit(&world, st, 2, env);
    assert(s_easy >= 20 && world.objects[s_easy]->hp == 150);

    st.id = CRIMINAL_DAT;
    st.hp = 200;
    int32_t s_crim = spawn_unit(&world, st, 3, env);
    assert(s_crim >= 20 && world.objects[s_crim]->hp == 200 && world.objects[s_crim]->team == 5);

    // 3. Milk (122) spawns as item at y = -300, team = 0, hp forced to 200
    env.difficulty = 0;
    st.id = MILK_DAT;
    st.hp = 500;
    st.spawn_x = -1000;
    int32_t s_milk = spawn_unit(&world, st, 4, env);
    assert(s_milk >= 20);
    assert(world.objects[s_milk]->hp == 200 && world.objects[s_milk]->team == 0);
    assert(world.objects[s_milk]->blink_time == 0 && world.objects[s_milk]->y == -300);
    assert(world.objects[s_milk]->x <= -150 || world.objects[s_milk]->x >= env.bg_width + 150);

    // 4. Random hero bag (id == 1000): 10 unique heroes across 10 draws
    st.id = 1000;
    st.hp = 500;
    st.spawn_x = 100;
    std::set<uint32_t> drawn_heroes;
    for (int k = 0; k < 10; ++k) {
        int32_t sh = spawn_unit(&world, st, k, env);
        assert(sh >= 20);
        drawn_heroes.insert(world.objects[sh]->file->id);
    }
    assert(drawn_heroes.size() == 10);

    // 5. Pools 3000 (Bandit/Hunter) and 3001 (Mark 4x HP or Bandit/Hunter)
    st.id = 3000;
    st.hp = 100;
    for (int k = 0; k < 8; ++k) {
        int32_t sr = spawn_unit(&world, st, k, env);
        assert(sr >= 20);
        uint32_t rid = world.objects[sr]->file->id;
        assert(rid == BANDIT_DAT || rid == HUNTER_DAT);
    }
    st.id = 3001;
    for (int k = 0; k < 12; ++k) {
        int32_t sr = spawn_unit(&world, st, k, env);
        assert(sr >= 20);
        uint32_t rid = world.objects[sr]->file->id;
        if (rid == MARK_DAT) {
            assert(world.objects[sr]->hp == 400);
        } else {
            assert(rid == BANDIT_DAT || rid == HUNTER_DAT);
            assert(world.objects[sr]->hp == 100);
        }
    }

    // 6. Full world returns -1
    std::memset(world.is_object_exists, 1, sizeof(world.is_object_exists));
    assert(spawn_unit(&world, st, 0, env) == -1);
    assert(st.spawned_slots[0] == -1);

    std::cout << "    0x00437400 spawn_unit pools, scaling, offscreen X, milk & full-world verified!" << std::endl;
}

void test_app_manifest_and_bgm_wiring()
{
    std::cout << "[+] Testing app_t Manifest Pipeline, Arena 99 & BGM Wiring..." << std::endl;

    const std::string tmp_davis = "_tmp_mf_davis.dat";
    const std::string tmp_ball  = "_tmp_mf_ball.dat";
    const std::string tmp_stick = "_tmp_mf_stick.dat";
    const std::string tmp_etc   = "_tmp_mf_etc.dat";
    const std::string tmp_bw    = "_tmp_mf_bw.dat";
    const std::string tmp_bg    = "_tmp_mf_bg.dat";
    const std::string tmp_stg   = "_tmp_mf_stage.dat";
    const std::string tmp_data  = "_tmp_mf_data.txt";

    auto write_enc = [](const std::string& path, const std::string& plain) {
        auto enc = cipher_t::encrypt(plain);
        std::ofstream out(path, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };

    write_enc(tmp_davis, "<bmp_begin>\nname: Davis\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_ball,  "<bmp_begin>\nname: Ball\n<bmp_end>\n<frame> 0 fly\n pic: 0 state: 3000 wait: 2 next: 0\n<frame_end>\n");
    write_enc(tmp_stick, "<bmp_begin>\nname: Stick\nweapon_hp: 100\n<bmp_end>\n<frame> 0 idle\n pic: 0 state: 1000 wait: 2 next: 0\n<frame_end>\n");
    write_enc(tmp_etc,   "<bmp_begin>\nname: Etc\n<bmp_end>\n<frame> 0 idle\n pic: 0 state: 0 wait: 2 next: 0\n<frame_end>\n");
    write_enc(tmp_bw,    "<bmp_begin>\nname: Broken\n<bmp_end>\n<frame> 0 idle\n pic: 0 state: 0 wait: 2 next: 0\n<frame_end>\n");
    write_enc(tmp_bg,    "name: TestHKC\nwidth: 1600 zboundary: 320 480\nlayer:\n bg\\test.bmp\n width: 800 x: 0 y: 0\nlayer_end\n");
    write_enc(tmp_stg,   "<stage>\nid: 1\n<phase>\nbound: 800\nmusic: bgm\\stage1.wma\nid: 11 times: 1\n<phase_end>\n<stage_end>\n");

    {
        std::ofstream mf(tmp_data);
        mf << "<object>\n"
           << "id: 11 type: 0 file: " << tmp_davis << "\n"
           << "id: 207 type: 3 file: " << tmp_ball << "\n"
           << "id: 100 type: 1 file: " << tmp_stick << "\n"
           << "id: 998 type: 5 file: " << tmp_etc << "\n"
           << "id: 999 type: 5 file: " << tmp_bw << "\n"
           << "<object_end>\n"
           << "<background>\n"
           << "id: 4 file: " << tmp_bg << "\n"
           << "<background_end>\n";
    }

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    // Menu scene starts main BGM
    assert(get_bgm_manager().is_initialized());
    assert(get_bgm_manager().is_playing());
    assert(get_bgm_manager().get_current_track_path() == "bgm/main.wma");

    // Load manifest & verify all object IDs, arenas, Arena 99, stage.dat, CRC
    assert(app.load_game_manifest(tmp_data, tmp_stg, false));
    assert(app.is_manifest_loaded());
    assert(app.get_loaded_file_count() == 5);
    assert(app.find_loaded_file(DAVIS_DAT) != nullptr);
    assert(app.find_loaded_file(DAVIS_BALL_DAT) != nullptr);
    assert(app.find_loaded_file(STICK_DAT) != nullptr);
    assert(app.find_loaded_file(ETC_DAT) != nullptr);
    assert(app.find_loaded_file(BROKEN_WEAPON_DAT) != nullptr);
    assert(app.find_background(4) != nullptr && app.find_background(4)->name == "TestHKC");
    assert(app.find_background(99) != nullptr && app.find_background(99)->name == "Lee On Road");
    assert(app.get_data_crc() != 0);
    assert(app.get_stage_manager().get_stage_count() == 1);

    // Enter Stage 1 via LOADING scene; verify BGM transitions and F1 pause/resume works
    app.set_selected_mode(MODE_STAGE);
    app.set_selected_bg_id(4);
    app.set_slot_config(0, true, true, 1, 1);
    app.change_scene(scene_t::LOADING);
    app.update(); // calls start_battle() and switches to BATTLE
    assert(app.get_scene() == scene_t::BATTLE);
    assert(app.get_background().name == "TestHKC");
    assert(get_bgm_manager().get_current_track_path() == "bgm/stage1.wma");
    assert(get_bgm_manager().is_playing());

    // Phase 0 F1 pause toggles BGM paused state
    app.set_key_state(VK_LF2_F1, 'd');
    app.step_battle_frame(); // phase 1
    app.step_battle_frame(); // phase 0 latches F1 -> pause_req=1, next phase 0 latches pause_state=1
    app.step_battle_frame(); // phase 1
    app.step_battle_frame(); // phase 0 -> paused
    assert(app.is_battle_paused() == true);
    assert(get_bgm_manager().is_paused() == true);
    app.set_key_state(VK_LF2_F1, 'd');
    app.step_battle_frame(); // phase 1
    app.step_battle_frame(); // phase 0 latches unpause
    app.step_battle_frame(); // phase 1
    app.step_battle_frame(); // phase 0 -> running
    assert(app.is_battle_paused() == false);
    assert(get_bgm_manager().is_playing() == true);

    // Returning to menu preserves manifest files!
    app.set_key_state(VK_LF2_ESCAPE, 'd');
    app.update();
    assert(app.get_scene() == scene_t::MODE_SELECT);
    assert(app.is_manifest_loaded() == true);
    assert(app.find_loaded_file(DAVIS_BALL_DAT) != nullptr);

    app.shutdown();
    std::remove(tmp_davis.c_str());
    std::remove(tmp_ball.c_str());
    std::remove(tmp_stick.c_str());
    std::remove(tmp_etc.c_str());
    std::remove(tmp_bw.c_str());
    std::remove(tmp_bg.c_str());
    std::remove(tmp_stg.c_str());
    std::remove(tmp_data.c_str());

    std::cout << "    Manifest loading, Arena 99, stage BGM & F1 pause/resume verified!" << std::endl;
}

void test_render_scene_scoreboard_and_recording_notify()
{
    std::cout << "[+] Testing render_scene (0x0041a5a0), Scoreboard & recording_notify (0x004028a0)..." << std::endl;

    // 1. Visibility & shadow culling parity (0x0041a5a0)
    assert(app_t::is_entity_visible(0) == true);
    assert(app_t::is_entity_visible(1) == true);
    assert(app_t::is_entity_visible(2) == false);
    assert(app_t::is_entity_visible(3) == false);
    assert(app_t::is_entity_visible(-24) == true);
    assert(app_t::is_entity_visible(-25) == false);

    auto f = std::make_unique<file_t>();
    std::memset(f.get(), 0, sizeof(file_t));
    f->id = DAVIS_DAT;
    f->type = TYPE_CHARACTER;
    f->frames[0].present = 1;
    f->frames[0].state = STATE_STANDING;
    f->frames[0].centerx = 40;
    f->frames[0].centery = 79;

    object_t o{};
    o.file = f.get();
    o.frame_id1 = 0;
    assert(app_t::is_shadow_visible(&o) == true);
    o.weapon_type = -1;
    assert(app_t::is_shadow_visible(&o) == false);
    o.weapon_type = 0;
    o.blink_time = -70;
    assert(app_t::is_shadow_visible(&o) == false);
    o.blink_time = 0;
    f->frames[0].state = 3005;
    assert(app_t::is_shadow_visible(&o) == false);
    f->frames[0].state = 9997;
    assert(app_t::is_shadow_visible(&o) == false);
    f->frames[0].state = STATE_STANDING;
    f->id = 223;
    assert(app_t::is_shadow_visible(&o) == false);
    f->id = DAVIS_DAT;

    // 2. Headless render_battle(): ghost culling, SPARK advance, Arena 99, PAUSE/DEMO/scoreboard/debugger
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));
    app.change_scene(scene_t::BATTLE);

    global_t& world = app.get_world();
    object_t* objs = app.get_fighters();
    // Ghost slot 0: valid file pointer, but is_object_exists[0] == 0 -> must NOT advance spark or draw
    world.objects[0] = &objs[0];
    objs[0].file = f.get();
    objs[0].spark_count = 1;
    objs[0].spark_kind[0] = 0;
    world.is_object_exists[0] = 0;

    // Active slot 1: is_object_exists[1] == 1 -> spark_kind advances 0 -> 1
    world.objects[1] = &objs[1];
    objs[1].file = f.get();
    objs[1].hp = 400; objs[1].dark_hp = 450; objs[1].max_hp = 500; objs[1].mp = 300;
    objs[1].x = 300; objs[1].z = 380; objs[1].team = 1;
    objs[1].spark_count = 1;
    objs[1].spark_kind[0] = 0;
    objs[1].spark_x[0] = 300;
    objs[1].spark_y[0] = 340;
    world.is_object_exists[1] = 1;

    app.set_selected_mode(MODE_DEMO);
    app.set_round_counter(120); // triggers post-round scoreboard
    app.render();
    assert(objs[0].spark_kind[0] == 0); // Ghost slot untouched!
    assert(objs[1].spark_kind[0] == 1); // Active slot spark advanced!

    // 3. recording_notify (0x004028a0) state machine
    app.set_key_state(VK_LF2_F11, 'd');
    app.render_recording_notify();
    assert(app.get_volume_level() == 950);
    assert(app.get_volume_display_timer() == 99);
    assert(app.get_last_notify_text() == "Volume: 95");
    assert(app.get_last_notify_bgr() == 0x00ff00u);
    app.set_key_state(VK_LF2_F11, 'u');

    app.trigger_recording_notify(1, "test.lfr");
    app.render_recording_notify();
    assert(app.get_last_notify_text() == "Start recording 'test.lfr'...");
    assert(app.get_last_notify_bgr() == 0xff7800u);
    assert(app.get_recording_notify_timer() == 1);

    app.trigger_recording_notify(2, "test.lfr");
    app.render_recording_notify();
    assert(app.get_last_notify_text() == "Recording file 'test.lfr' saved!");
    assert(app.get_last_notify_bgr() == 0x00ff00u);

    app.trigger_recording_notify(3, "");
    app.render_recording_notify();
    assert(app.get_last_notify_text() == "Recording canceled!");
    assert(app.get_last_notify_bgr() == 0x0000ffu);
    assert(app.get_recording_notify_timer() == 2); // +1 normal +1 canceled

    for (int i = 0; i < 125; ++i) {
        app.render_recording_notify();
    }
    assert(app.get_recording_notify_state() == 0);
    assert(app.get_recording_notify_timer() == 0);

    app.shutdown();
    std::cout << "    0x0041a5a0 ghost culling/SPARK/scoreboard & 0x004028a0 notifications verified!" << std::endl;
}

void test_menu_input_reset_and_mouse_navigation()
{
    std::cout << "[+] Testing menu_input (0x00431b70), menu_reset (0x00431c70) & menu_main (0x00431d10)..." << std::endl;

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    // 1. poll_menu_input (0x00431b70) rising-edge latch & release via object_t::click_*
    global_t& world = app.get_world();
    object_t* objs = app.get_fighters();
    world.objects[0] = &objs[0];
    objs[0].click_up = 1;

    auto t1 = app.poll_menu_input();
    assert(t1.up == true && t1.down == false && t1.attack == false);
    auto t2 = app.poll_menu_input(); // still held -> must NOT re-fire
    assert(t2.up == false);
    objs[0].click_up = 0;
    auto t3 = app.poll_menu_input(); // released -> clears latch
    assert(t3.up == false);
    objs[0].click_up = 1;
    auto t4 = app.poll_menu_input(); // rising edge again
    assert(t4.up == true);

    // 2. reset_input (0x00431c70) clears keys, mouse, triggers, latches, and click_* flags
    app.set_key_state('A', 'd');
    app.set_mouse_state(300, 220, true, true);
    app.reset_input();
    assert(app.get_key_state('A') == 'u');
    assert(!app.is_mouse_lbutton() && !app.is_mouse_rbutton());
    assert(objs[0].click_up == 0);
    assert(!app.get_menu_triggers().up);

    // 3. Title mouse hover & click (row 0 -> MODE_SELECT, row 2 -> OPTIONS)
    app.change_scene(scene_t::TITLE);
    app.render(); // renders opaque MENU_BACK*, MENU_CLIP/WORDS, and LF2_CURSOR.bmp
    app.set_mouse_state(320, 225, false); // row 0 (Game Start)
    app.update();
    assert(app.get_scene() == scene_t::TITLE && app.get_title_cursor() == 0);
    app.set_mouse_state(320, 225, true);
    app.update();
    assert(app.get_scene() == scene_t::MODE_SELECT);
    app.render(); // renders opaque MENU_BACK*, MENU_CLIP3, and LF2_CURSOR.bmp

    // 4. Mode select mouse hover & click (row 1 -> Stage Mode CHAR_SELECT, row 7 -> TITLE)
    app.set_mouse_state(320, 202 + 1 * 28 + 10, false); // release + hover row 1
    app.update();
    assert(app.get_mode_cursor() == 1);
    app.set_mouse_state(320, 202 + 1 * 28 + 10, true);
    app.update();
    assert(app.get_scene() == scene_t::CHAR_SELECT && app.get_selected_mode() == MODE_STAGE);
    app.render();

    // Options render check (opaque MENU_BACK1 + LF2_CURSOR.bmp)
    app.change_scene(scene_t::OPTIONS);
    app.render();

    // Escape from MODE_SELECT returns to TITLE
    app.change_scene(scene_t::MODE_SELECT);
    app.reset_input();
    app.set_mouse_state(320, 202 + 7 * 28 + 10, true); // Quit row returns to TITLE
    app.update();
    assert(app.get_scene() == scene_t::TITLE);

    // Title keyboard navigation: Down x2 -> Control Settings -> Enter -> OPTIONS
    app.reset_input();
    app.set_key_state(VK_LF2_DOWN, 'd'); app.update();
    app.set_key_state(VK_LF2_DOWN, 'u'); app.update();
    app.set_key_state(VK_LF2_DOWN, 'd'); app.update();
    assert(app.get_title_cursor() == 2);
    app.set_key_state(VK_LF2_DOWN, 'u'); app.update();
    app.set_key_state(VK_LF2_RETURN, 'd'); app.update();
    assert(app.get_scene() == scene_t::OPTIONS);

    app.shutdown();
    std::cout << "    0x00431b70, 0x00431c70 & 0x00431d10 keyboard/mouse navigation verified!" << std::endl;
}

void test_charmenu_gating_arena_difficulty_and_demo()
{
    std::cout << "[+] Testing charmenu lf2.net gating, arena/difficulty selector & DEMO mode..." << std::endl;

    // 1. lf2.net roster gating parity (0x00429730)
    assert(app_t::is_roster_entry_selectable(0, false) == true);   // Random
    assert(app_t::is_roster_entry_selectable(11, false) == true);  // Davis
    assert(app_t::is_roster_entry_selectable(30, false) == false); // Bandit locked
    assert(app_t::is_roster_entry_selectable(39, false) == false); // Justin locked
    assert(app_t::is_roster_entry_selectable(50, false) == false); // LouisEX locked
    assert(app_t::is_roster_entry_selectable(51, false) == false); // Firzen locked
    assert(app_t::is_roster_entry_selectable(52, false) == false); // Julian locked
    assert(app_t::is_roster_entry_selectable(30, true) == true);
    assert(app_t::is_roster_entry_selectable(52, true) == true);

    const std::string tmp_davis = "tmp_menu_davis.dat";
    const std::string tmp_bg    = "tmp_menu_bg.dat";
    const std::string tmp_stg   = "tmp_menu_stg.dat";
    const std::string tmp_data  = "tmp_menu_data.txt";
    auto write_enc = [](const std::string& path, const std::string& plain) {
        auto enc = cipher_t::encrypt(plain);
        std::ofstream out(path, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };
    write_enc(tmp_davis, "<bmp_begin>\nname: Davis\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bg, "name: TestArena\nwidth: 1400 zboundary: 320 480\nlayer:\n bg\\test.bmp\n width: 800 x: 0 y: 0\nlayer_end\n");
    write_enc(tmp_stg, "<stage>\nid: 0\n<phase>\nbound: 1000\nid: 11 times: 1\n<phase_end>\n<stage_end>\n");
    {
        std::ofstream mf(tmp_data);
        mf << "<object>\nid: 11 type: 0 file: " << tmp_davis << "\n<object_end>\n"
           << "<background>\nid: 4 file: " << tmp_bg << "\n<background_end>\n";
    }

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));
    assert(app.load_game_manifest(tmp_data, tmp_stg, false));

    // Custom player name from control config renders cleanly in CHAR_SELECT
    app_control_config_t cfg = app.get_control_config();
    std::strcpy(cfg.players[0].name, "HeroP1");
    app.set_control_config(cfg);

    // Locked roster skips 30..39 and 50..52
    app.set_cheat_flags(false, false);
    const auto& roster = get_game_roster();
    int idx = app.step_roster_index(0, -1); // wraps backward from Random -> should land on Deep (1), NOT Julian (52)
    assert(roster[static_cast<size_t>(idx)].id < 30);

    // Unlocked roster allows stepping onto Julian (52)
    app.set_cheat_flags(true, false);
    int idx_unlocked = app.step_roster_index(0, -1);
    assert(roster[static_cast<size_t>(idx_unlocked)].id == 52);

    // Difficulty gating: CRAZY! (-1) unavailable without lf2.net, available with lf2.net
    app.set_cheat_flags(false, false);
    app.set_difficulty(0); // Difficult
    app.cycle_difficulty(1);
    assert(app.get_difficulty() == 2 && std::string(app_t::get_difficulty_name(2)) == "Easy");
    app.cycle_difficulty(1);
    assert(app.get_difficulty() == 1 && std::string(app_t::get_difficulty_name(1)) == "Normal");
    app.cycle_difficulty(1);
    assert(app.get_difficulty() == 0 && std::string(app_t::get_difficulty_name(0)) == "Difficult");

    app.set_cheat_flags(true, false);
    app.cycle_difficulty(1);
    assert(app.get_difficulty() == -1 && std::string(app_t::get_difficulty_name(-1)) == "CRAZY!");

    // Selectable arenas include Random (-1), loaded TestArena (4), and Lee On Road (99)
    auto bg_ids = app.get_selectable_bg_ids();
    assert(bg_ids.size() == 3 && bg_ids[0] == -1 && bg_ids[1] == 4 && bg_ids[2] == 99);

    // VS CHAR_SELECT full flow: Join P1 -> Ready -> Jump skip countdown -> CPU_COUNT -> MATCH_OPTIONS -> Fight!
    app.set_selected_mode(MODE_VS);
    app.change_scene(scene_t::CHAR_SELECT);
    app.reset_input();
    int32_t cx = 0, cy = 0;
    app_t::get_charmenu_card_pos(0, cx, cy);
    app.set_mouse_state(static_cast<int16_t>(cx + 20), static_cast<int16_t>(cy + 20), true);
    app.update(); // join P1 via click
    assert(app.get_slot(0).joined == true && app.get_slot(0).is_ready == false);
    app.reset_input();
    app.set_mouse_state(static_cast<int16_t>(cx + 20), static_cast<int16_t>(cy + 20), true);
    app.update(); // lock P1 ready via click
    assert(app.get_slot(0).is_ready == true);
    app.reset_input();
    app.set_mouse_state(static_cast<int16_t>(cx + 20), static_cast<int16_t>(cy + 20), true);
    app.update(); // skip countdown -> enters CPU_COUNT
    assert(app.get_char_select_phase() == char_select_phase_t::CPU_COUNT);
    app.render();

    // Confirm CPU count 1 -> enters MATCH_OPTIONS
    app.reset_input();
    app.set_key_state(VK_LF2_RETURN, 'd');
    app.update();
    assert(app.get_char_select_phase() == char_select_phase_t::MATCH_OPTIONS);
    app.cycle_arena_or_stage(1); // Random -> TestArena (4)
    assert(app.get_selected_bg_id() == 4);
    app.cycle_arena_or_stage(1); // TestArena (4) -> Lee On Road (99)
    assert(app.get_selected_bg_id() == 99);
    app.render();

    // Fight! -> LOADING -> BATTLE on Lee On Road
    app.reset_input();
    app.set_key_state(VK_LF2_RETURN, 'd');
    app.update();
    assert(app.get_scene() == scene_t::LOADING);
    app.update();
    assert(app.get_scene() == scene_t::BATTLE);
    assert(app.get_background().id == 99 && app.get_background().name == "Lee On Road");

    // MODE_DEMO launches directly from MODE_SELECT with 4 AI fighters and exits on F4
    app.change_scene(scene_t::MODE_SELECT);
    app.reset_input();
    app.set_mouse_state(320, 202 + MODE_DEMO * 28 + 10, true);
    app.update();
    assert(app.get_selected_mode() == MODE_DEMO);
    assert(app.get_scene() == scene_t::LOADING);
    for (int i = 0; i < 4; ++i) {
        assert(app.get_slot(i).joined && !app.get_slot(i).is_human);
    }
    app.update();
    assert(app.get_scene() == scene_t::BATTLE);
    app.reset_input();
    app.set_key_state(VK_LF2_F4, 'd');
    app.update();
    assert(app.get_scene() == scene_t::MODE_SELECT);

    app.shutdown();
    std::remove(tmp_davis.c_str());
    std::remove(tmp_bg.c_str());
    std::remove(tmp_stg.c_str());
    std::remove(tmp_data.c_str());
    std::cout << "    lf2.net gating, names, arena/difficulty selector & DEMO mode verified!" << std::endl;
}

void test_stage_survival_bounds_and_curtain()
{
    std::cout << "[+] Testing Stage (1-5), 0x0041b5d0 bounds, Go->, Survival & curtain (0x00437220)..." << std::endl;

    const std::string tmp_davis  = "tmp_stg_davis.dat";
    const std::string tmp_bandit = "tmp_stg_bandit.dat";
    const std::string tmp_bg     = "tmp_stg_bg.dat";
    const std::string tmp_stg    = "tmp_stg_script.dat";
    const std::string tmp_data   = "tmp_stg_data.txt";
    auto write_enc = [](const std::string& path, const std::string& plain) {
        auto enc = cipher_t::encrypt(plain);
        std::ofstream out(path, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };
    write_enc(tmp_davis,  "<bmp_begin>\nname: Davis\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bandit, "<bmp_begin>\nname: Bandit\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bg, "name: StageBG\nwidth: 2400 zboundary: 350 470\nlayer:\n bg\\test.bmp\n width: 800 x: 0 y: 0\nlayer_end\n");
    write_enc(tmp_stg,
        "<stage> id: 0\n"
        "  <phase> bound: 1000\n    id: 30 hp: 50 times: 1\n  <phase_end>\n"
        "  <phase> bound: 1800\n    id: 30 hp: 50 times: 1\n  <phase_end>\n"
        "<stage_end>\n"
        "<stage> id: 1\n"
        "  <phase> bound: 1000\n    id: 30 hp: 60 times: 1\n  <phase_end>\n"
        "<stage_end>\n"
        "<stage> id: 50\n"
        "  <phase> bound: 1200\n    id: 30 hp: 50 times: 1\n  <phase_end>\n"
        "<stage_end>\n");
    {
        std::ofstream mf(tmp_data);
        mf << "<object>\n"
           << "id: 11 type: 0 file: " << tmp_davis << "\n"
           << "id: 30 type: 0 file: " << tmp_bandit << "\n"
           << "<object_end>\n"
           << "<background>\nid: 1 file: " << tmp_bg << "\n<background_end>\n";
    }

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));
    assert(app.load_game_manifest(tmp_data, tmp_stg, false));

    // 1. Stage selector cycles Stage 1..5 (0..4) and Survival Stage (5)
    app.set_selected_mode(MODE_STAGE);
    app.set_selected_stage_choice(0);
    app.cycle_arena_or_stage(-1);
    assert(app.get_selected_stage_choice() == 5);
    app.cycle_arena_or_stage(1);
    assert(app.get_selected_stage_choice() == 0);

    // 2. Start Stage 1-1 (id 0) and verify initial bounds (bound=1000 -> cam=206, player_x=1000)
    app.set_slot_config(0, true, true, 1, 1);
    app.set_difficulty(1); // Normal (+150 HP recovery on stage clear)
    app.change_scene(scene_t::LOADING);
    app.update();
    assert(app.get_scene() == scene_t::BATTLE);
    assert(app.get_stage_manager().get_current_stage_id() == 0);
    assert(app.get_stage_player_x_bound() == 1000);
    assert(app.get_stage_camera_bound() == 1000 - 794);

    // Player X clamped to m_stage_player_x_bound (0x0041b5d0)
    global_t& world = app.get_world();
    world.objects[0]->x_position = 1500.0;
    world.objects[0]->blink_time = 0;
    app.apply_camera_and_stage_bounds();
    assert(world.objects[0]->x == 1000);

    // Move player back before phase bound, then defeat phase-0 enemy -> Go -> activates & unlocks player X scroll
    world.objects[0]->x = 200;
    world.objects[0]->x_position = 200.0;
    for (uint32_t i = 10; i < MAX_OBJECTS; ++i) {
        if (world.is_object_exists[i] && world.objects[i]->team == 5) {
            world.objects[i]->hp = 0;
        }
    }
    app.step_battle_frame(); // phase 1
    app.step_battle_frame(); // phase 0 checks enemies -> activates Go ->
    assert(app.is_stage_go_indicator_active() == true);
    assert(app.get_stage_player_x_bound() == 0);
    assert(app.get_stage_camera_bound() == 1800 - 794);
    app.render();

    // Cross threshold -> advances to phase 1
    world.objects[0]->x = 950;
    world.objects[0]->x_position = 950.0;
    app.step_battle_frame();
    assert(app.is_stage_go_indicator_active() == false);
    assert(app.get_stage_manager().get_current_phase_index() == 1);

    // Damage player to 200 HP, kill phase-1 enemy -> advances to Stage 1-2 (id 1) with +150 HP recovery (0x00436fc0)
    world.objects[0]->hp = 200;
    world.objects[0]->dark_hp = 200;
    for (uint32_t i = 10; i < MAX_OBJECTS; ++i) {
        if (world.is_object_exists[i] && world.objects[i]->team == 5) {
            world.objects[i]->hp = 0;
        }
    }
    app.step_battle_frame();
    assert(app.get_stage_manager().get_current_stage_id() == 1);
    assert(world.objects[0]->hp == 350);

    // 3. Survival Stage (choice 5 -> id 50), wave advance, vitals recovery, and curtain (0x00437220)
    app.set_selected_mode(MODE_STAGE);
    app.set_selected_stage_choice(5);
    app.set_slot_config(0, true, true, 1, 1);
    app.change_scene(scene_t::LOADING);
    app.update();
    assert(app.is_survival_stage() == true);
    assert(app.get_survival_manager().get_current_wave() == 1);

    // Kill wave 1 enemy -> advances to wave 2 and spawns procedural wave
    world.objects[0]->hp = 250;
    world.objects[0]->dark_hp = 250;
    for (uint32_t i = 10; i < MAX_OBJECTS; ++i) {
        if (world.is_object_exists[i] && world.objects[i]->team == 5) {
            world.objects[i]->hp = 0;
        }
    }
    app.step_battle_frame();
    assert(app.get_survival_manager().get_current_wave() == 2);
    assert(world.objects[0]->hp == 400);

    // Kill player & advance round counter to 100 -> triggers ENDING.bmp curtain
    world.objects[0]->hp = 0;
    app.set_round_counter(99);
    app.step_battle_frame();
    assert(app.is_curtain_active() == true);
    app.render();

    // Advance curtain state machine through all states (0 -> 2 -> 3 -> 4 -> 5) -> returns to MODE_SELECT
    app.set_key_state(VK_LF2_SPACE, 'd');
    for (int step = 0; step < 200 && app.is_curtain_active(); ++step) {
        app.step_battle_frame();
    }
    assert(app.is_curtain_active() == false);
    assert(app.get_scene() == scene_t::MODE_SELECT);

    app.shutdown();
    std::remove(tmp_davis.c_str());
    std::remove(tmp_bandit.c_str());
    std::remove(tmp_bg.c_str());
    std::remove(tmp_stg.c_str());
    std::remove(tmp_data.c_str());
    std::cout << "    Stage 1-5, 0x0041b5d0 bounds, Go->, Survival & 0x00437220 curtain verified!" << std::endl;
}

void test_battle_status_phase_and_reinforcements()
{
    std::cout << "[+] Testing 0x00437860 battle_status phase/reinforcement state machine..." << std::endl;
    stage_manager_t mgr;
    assert(mgr.parse_stage_text(
        "<stage> id: 0\n"
        "  <phase> bound: 900\n"
        "    id: 30 hp: 50 times: 2 ratio: 1.0\n"
        "  <phase_end>\n"
        "  <phase> bound: 1300\n"
        "    id: 30 hp: 60 times: 1\n"
        "  <phase_end>\n"
        "<stage_end>\n"));

    global_t world{};
    std::vector<std::unique_ptr<object_t>> pool;
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        pool.push_back(std::make_unique<object_t>());
        world.objects[i] = pool.back().get();
    }
    auto f_hero = std::make_unique<file_t>(); f_hero->id = LOUIS_DAT; f_hero->type = TYPE_CHARACTER;
    auto f_bandit = std::make_unique<file_t>(); f_bandit->id = BANDIT_DAT; f_bandit->type = TYPE_CHARACTER;
    world.files[0] = f_hero.get();
    world.files[1] = f_bandit.get();

    // 1 active player -> ratio 1.0 => concurrent_cap = 1, total_to_spawn = 2
    world.is_object_exists[0] = 1;
    world.objects[0]->file = f_hero.get();
    world.objects[0]->team = 1;

    mgr.prepare_battle_status(0, 0, 2400, 350, 470);
    assert(mgr.is_battle_status_active() && mgr.get_battle_phase_idx() == -1);

    int32_t cam_bound = 0, x_bound = 0, banner = 70, clear_st = 0, curtain = 0;
    bool go_ind = false;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain);
    assert(mgr.get_battle_phase_idx() == 0);
    assert(x_bound == 900 && cam_bound == 900 - 794);
    assert(banner == 69);

    int32_t first_enemy = -1;
    int32_t enemy_count = 0;
    for (int32_t i = 20; i < static_cast<int32_t>(MAX_OBJECTS); ++i) {
        if (world.is_object_exists[i]) { first_enemy = i; enemy_count++; }
    }
    assert(enemy_count == 1 && first_enemy >= 20);
    assert(world.objects[first_enemy]->y_velocity == 0.0);

    // Defeat first bandit -> 2-pass respawn spawns reinforcement 2/2 in phase 0
    world.is_object_exists[first_enemy] = 0;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain);
    assert(mgr.get_battle_phase_idx() == 0);
    int32_t second_enemy = -1;
    enemy_count = 0;
    for (int32_t i = 20; i < static_cast<int32_t>(MAX_OBJECTS); ++i) {
        if (world.is_object_exists[i]) { second_enemy = i; enemy_count++; }
    }
    assert(enemy_count == 1 && second_enemy >= 20);

    // Defeat second bandit -> phase 0 cleared; next step advances to phase 1
    world.is_object_exists[second_enemy] = 0;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain);
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain);
    assert(mgr.get_battle_phase_idx() == 1);
    assert(x_bound == 1300 && cam_bound == 1300 - 794);

    std::cout << "    0x00437860 phase advance, ratio cap & 2-pass reinforcement respawn verified!" << std::endl;
}

void test_stage_advance_curtain_and_reserve_negation()
{
    std::cout << "[+] Testing 0x00437860/0x00436fc0 GO->, curtain, stage_advance & reserve negation..." << std::endl;
    stage_manager_t mgr;
    assert(mgr.parse_stage_text(
        "<stage> id: 0\n"
        "  <phase> bound: 900\n"
        "    id: 30 hp: 50 times: 1\n"
        "  <phase_end>\n"
        "<stage_end>\n"
        "<stage> id: 1\n"
        "  <phase> bound: 1000\n"
        "    id: 30 hp: 50 times: 1\n"
        "  <phase_end>\n"
        "<stage_end>\n"));

    global_t world{};
    std::vector<std::unique_ptr<object_t>> pool;
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        pool.push_back(std::make_unique<object_t>());
        object_init(pool.back().get());
        world.objects[i] = pool.back().get();
    }
    auto f_hero = std::make_unique<file_t>(); f_hero->id = DAVIS_DAT; f_hero->type = TYPE_CHARACTER;
    auto f_bandit = std::make_unique<file_t>(); f_bandit->id = BANDIT_DAT; f_bandit->type = TYPE_CHARACTER;
    auto f_stick = std::make_unique<file_t>(); f_stick->id = STICK_DAT; f_stick->type = TYPE_LIGHT_WEAPON;
    world.files[0] = f_hero.get();
    world.files[1] = f_bandit.get();
    world.files[2] = f_stick.get();

    // Player in slot 0 with damaged HP and custom AI target
    world.is_object_exists[0] = 1;
    world.objects[0]->file = f_hero.get();
    world.objects[0]->team = 1;
    world.objects[0]->max_hp = 500;
    world.objects[0]->dark_hp = 200;
    world.objects[0]->hp = 180;
    world.objects[0]->x = 400;
    world.objects[0]->x_position = 400.0;
    world.objects[0]->frame_id1 = 10; // running 9..11 -> reset to 0
    world.objects[0]->ai_target_x = 123;
    world.objects[0]->ai_target_z = 456;

    // 3 clones owned by slot 0 (cap is 2) and 1 unheld weapon (must despawn)
    for (int c = 25; c <= 27; ++c) {
        world.is_object_exists[c] = 1;
        world.objects[c]->file = f_hero.get();
        world.objects[c]->team = 1;
        world.objects[c]->clone = 0;
        world.objects[c]->weapon_type = -1; // skip non-character branch
    }
    world.is_object_exists[28] = 1;
    world.objects[28]->file = f_stick.get();
    world.objects[28]->weapon_type = 0; // unheld weapon

    // Ally with reserve >= 2 and ally with reserve == 1
    world.is_object_exists[29] = 1;
    world.objects[29]->file = f_bandit.get();
    world.objects[29]->team = 1;
    world.objects[29]->reserve = 3;
    world.objects[29]->clone = -1;
    world.is_object_exists[30] = 1;
    world.objects[30]->file = f_bandit.get();
    world.objects[30]->team = 1;
    world.objects[30]->reserve = 1;
    world.objects[30]->clone = -1;

    mgr.prepare_battle_status(0, 0, 2400, 350, 470);
    int32_t cam_bound = 0, x_bound = 0, banner = 0, clear_st = 0, curtain = 0;
    int32_t cam_x = 500, cam_vx = 12;
    bool go_ind = false;

    // Step 1: spawns phase 0 bandit
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(mgr.get_battle_phase_idx() == 0);
    // Kill spawned bandit
    for (uint32_t i = 20; i < MAX_OBJECTS; ++i) {
        if (world.is_object_exists[i] && world.objects[i]->team == 5) {
            world.is_object_exists[i] = 0;
        }
    }

    // Step 2: phase cleared with banner==0 -> starts GO-> countdown (169 -> 168)
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(go_ind == true && x_bound == 0 && banner == 168);

    // Countdown 168 -> 101 wraps to 280
    while (banner != 280) {
        mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    }
    assert(go_ind == true && curtain == 0);

    // Player x < cur_bound (900) blocks curtain close
    assert(world.objects[0]->x < 900);
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(curtain == 0);

    // Cross cur_bound -> curtain closes 1..10, at step 11 calls stage_advance (0x00436fc0)
    world.objects[0]->x = 900;
    world.objects[0]->x_position = 900.0;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(curtain == 2); // set to 1 then run_curtain_close increments to 2
    while (curtain < 11) {
        mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    }
    assert(mgr.get_current_stage_id() == 1);
    assert(banner == 70 && go_ind == false && clear_st == 0);
    assert(cam_x == 0 && cam_vx == 0);
    assert(world.objects[0]->x >= 50 && world.objects[0]->x < 80);
    assert(world.objects[0]->dark_hp == 300 && world.objects[0]->hp == 300); // +(0+2)*50 = +100
    assert(world.objects[0]->frame_id1 == 0);
    assert(world.objects[0]->ai_target_x == -1000 && world.objects[0]->ai_target_z == -1000);
    assert(world.is_object_exists[28] == 0); // unheld weapon despawned
    int32_t alive_clones = world.is_object_exists[25] + world.is_object_exists[26] + world.is_object_exists[27];
    assert(alive_clones == 2); // clone cap = 2

    // Curtain opens 11..20 -> resets to 0
    while (curtain != 0) {
        mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    }
    // Verify ally reserve negation when no player in slots 0..19 is alive
    world.objects[0]->hp = 0;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(world.objects[29]->reserve == -3); // reserve >= 2 negated
    assert(world.objects[30]->reserve == 1);  // reserve == 1 unchanged

    // Re-enable slot 0 alive -> negative reserve flips back positive
    world.objects[0]->hp = 100;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(world.objects[29]->reserve == 3);

    // Clear final substage (id: 1) -> sets clear_state = 1 (0x004384d7)
    for (uint32_t i = 20; i < MAX_OBJECTS; ++i) {
        if (world.is_object_exists[i] && world.objects[i]->team == 5) {
            world.is_object_exists[i] = 0;
        }
    }
    banner = 0;
    mgr.step_battle_status(&world, cam_bound, x_bound, banner, go_ind, clear_st, curtain, &cam_x, &cam_vx);
    assert(clear_st == 1 && mgr.is_stage_cleared() && go_ind == false && banner == 0);

    std::cout << "    0x00437860/0x00436fc0 GO->, curtain, stage_advance & reserve negation verified!" << std::endl;
}

void test_stage_join_rescue_and_reserve_respawn()
{
    std::cout << "[+] Testing 0x0041bc90 join_hp rescue & ally reserve respawn float-only update..." << std::endl;
    auto app = std::make_unique<app_t>();
    app->set_selected_mode(MODE_STAGE);
    global_t& world = app->get_world();
    object_t* objs = app->get_fighters();
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&objs[i]);
        world.objects[i] = &objs[i];
    }
    auto f_hero = std::make_unique<file_t>(); f_hero->id = DAVIS_DAT; f_hero->type = TYPE_CHARACTER;
    auto f_bandit = std::make_unique<file_t>(); f_bandit->id = BANDIT_DAT; f_bandit->type = TYPE_CHARACTER;
    f_bandit->frames[230].state = STATE_LYING;
    f_bandit->frames[230].wait = 5;
    f_bandit->frames[230].next = 230;
    f_bandit->frames[212].state = STATE_JUMPING;
    f_bandit->frames[212].wait = 5;
    f_bandit->frames[212].next = 212;
    f_hero->frames[0].state = STATE_STANDING;
    f_hero->frames[0].wait = 5;
    world.files[0] = f_hero.get();
    world.files[1] = f_bandit.get();

    // Alive player teammate at (500, 300)
    world.is_object_exists[0] = 1;
    objs[0].file = f_hero.get();
    objs[0].team = 1;
    objs[0].hp = 500;
    objs[0].x = 500; objs[0].z = 300;
    objs[0].x_position = 500.0; objs[0].z_position = 300.0;
    objs[0].x_velocity = 0.0; objs[0].y_velocity = 0.0; objs[0].z_velocity = 0.0;

    // Dying team-5 unit with join_hp & join_reserve -> clears join_reserve and wait_counter
    world.is_object_exists[20] = 1;
    objs[20].file = f_bandit.get();
    objs[20].team = 5;
    objs[20].hp = 0;
    objs[20].join_hp = 250;
    objs[20].join_reserve = 4;
    objs[20].blink_time = 2;
    objs[20].wait_counter = 3;
    objs[20].frame_id1 = 230;
    objs[20].x = 200; objs[20].z = 250;
    objs[20].x_position = 200.0; objs[20].z_position = 250.0;
    objs[20].x_velocity = 0.0; objs[20].y_velocity = 0.0; objs[20].z_velocity = 0.0;

    // Dying ally with reserve >= 2 -> updates float x_position/z_position near teammate
    world.is_object_exists[21] = 1;
    objs[21].file = f_bandit.get();
    objs[21].team = 1;
    objs[21].hp = 0;
    objs[21].join_hp = 0;
    objs[21].reserve = 3;
    objs[21].blink_time = 2;
    objs[21].frame_id1 = 230;
    objs[21].x = 123; objs[21].z = 111;
    objs[21].x_position = 123.0; objs[21].z_position = 111.0;
    objs[21].x_velocity = 0.0; objs[21].y_velocity = 0.0; objs[21].z_velocity = 0.0;

    app->step_battle_frame();

    assert(objs[20].team == 1);
    assert(objs[20].hp == 250 && objs[20].dark_hp == 250 && objs[20].max_hp == 250);
    assert(objs[20].reserve == 4 && objs[20].join_hp == 0 && objs[20].join_reserve == 0);
    assert(objs[20].wait_counter == 0 && objs[20].frame_id1 == 219);

    assert(objs[21].reserve == 2);
    assert(objs[21].hp == objs[21].max_hp && objs[21].frame_id1 == 212);
    assert(objs[21].y == -300 && objs[21].y_position == -300.0);
    // Average of surviving team-1 teammates: slot 0 (500, 300) and rescued slot 20 (200, 250) -> (350, 275)
    assert(objs[21].x_position >= 324.0 && objs[21].x_position <= 375.0);
    assert(objs[21].z_position >= 259.0 && objs[21].z_position <= 289.0);

    std::cout << "    0x0041bc90 join_hp rescue & ally reserve respawn verified!" << std::endl;
}

void test_live_ux_fixes_stage_clear_tournament_battle_setup_and_keys()
{
    std::cout << "[+] Testing live UX fixes (Stage clear, keys, focus-lost, repeat, clicks, 2P input, F11)..." << std::endl;

    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    // 1. Extended key mapping via SDL events (Insert/Delete/Home/End/PageUp/PageDown/CapsLock)
    auto push_key = [](SDL_Keycode sym, bool down, uint8_t repeat = 0) {
        SDL_Event ev{};
        ev.type = down ? SDL_KEYDOWN : SDL_KEYUP;
        ev.key.keysym.sym = sym;
        ev.key.repeat = repeat;
        SDL_PushEvent(&ev);
    };
    push_key(SDLK_INSERT, true);
    push_key(SDLK_HOME, true);
    push_key(SDLK_PAGEDOWN, true);
    push_key(SDLK_CAPSLOCK, true);
    app.process_events();
    assert(app.is_key_down(VK_LF2_INSERT));
    assert(app.is_key_down(VK_LF2_HOME));
    assert(app.is_key_down(VK_LF2_PAGEDOWN));
    assert(app.is_key_down(VK_LF2_CAPSLOCK));

    // 2. SDL_WINDOWEVENT_FOCUS_LOST clears stuck keys
    SDL_Event focus_ev{};
    focus_ev.type = SDL_WINDOWEVENT;
    focus_ev.window.event = SDL_WINDOWEVENT_FOCUS_LOST;
    SDL_PushEvent(&focus_ev);
    app.process_events();
    assert(!app.is_key_down(VK_LF2_INSERT));

    // 3. Key repeat must not double-toggle F10 dev debugger
    app.set_key_state('A', 'u');
    push_key(SDLK_a, true, 0);
    push_key(SDLK_b, true, 0);
    push_key(SDLK_c, true, 0);
    app.process_events();
    assert(app.is_dev_mode_enabled());
    push_key(SDLK_F10, true, 0);
    app.process_events();
    assert(app.is_frame_debugger_active() == true);
    push_key(SDLK_F10, true, 1); // repeat event ignored
    app.process_events();
    assert(app.is_frame_debugger_active() == true);

    // 4. F11 via on_key_down followed by render_recording_notify must NOT double-step volume
    const int32_t v0 = app.get_volume_level();
    app.send_vk_down(VK_LF2_F11);
    app.render_recording_notify();
    assert(app.get_volume_level() == v0 - 50);

    // 5. Tournament mouse click outside Start button does NOT start tournament; inside Start button DOES
    app.enter_tournament_scene(MODE_1ON1);
    app.reset_input();
    app.set_mouse_state(10, 10, true);
    app.update();
    assert(app.get_tournament_manager().get_state() == tournament_state_t::SELECT);
    app.set_mouse_state(10, 10, false);
    app.update();
    app.set_mouse_state(350, 475, true);
    app.update();
    assert(app.get_tournament_manager().get_state() == tournament_state_t::LADDER);

    // 6. Battle Mode Setup mouse click on Fight! (y=355) launches LOADING; row 0 switches team
    app.enter_battle_setup();
    app.reset_input();
    app.set_mouse_state(300, 140, true); // row 0 (Editing Team)
    app.update();
    assert(app.get_scene() == scene_t::BATTLE_SETUP);
    app.set_mouse_state(300, 140, false);
    app.update();
    app.set_mouse_state(300, 355, true); // row 5 (Fight!)
    app.update();
    assert(app.get_scene() == scene_t::LOADING);

    // 7. Stage Mode final-stage clear sets is_stage_cleared() and advances round counter
    app.set_selected_mode(MODE_STAGE);
    app.get_stage_manager().parse_stage_text("<stage> id: 40\n<phase> bound: 900\n<phase_end>\n<stage_end>\n");
    app.get_stage_manager().start_stage(40, &app.get_world());
    app.set_round_counter(0);
    file_t fighter_f{};
    fighter_f.id = DAVIS_DAT;
    fighter_f.type = TYPE_CHARACTER;
    fighter_f.frames[0].present = 1;
    fighter_f.frames[0].wait = 5;
    fighter_f.frames[0].next = 0;
    object_t* objs = app.get_fighters();
    std::memset(app.get_world().is_object_exists, 0, sizeof(app.get_world().is_object_exists));
    object_init(&objs[0]);
    objs[0].file = &fighter_f;
    objs[0].hp = 500; objs[0].dark_hp = 500; objs[0].max_hp = 500; objs[0].team = 1; objs[0].owner = 0;
    app.get_world().objects[0] = &objs[0];
    app.get_world().is_object_exists[0] = 1;
    app.step_battle_frame();
    assert(app.get_stage_manager().is_stage_cleared() == true);
    assert(app.get_round_counter() == 1);
    app.step_battle_frame();
    assert(app.get_round_counter() == 2); // no soft-lock at 1!

    // 8. Simultaneous 2-player keyboard input dispatches cleanly to both fighters
    app.set_selected_mode(MODE_VS);
    app.set_slot_config(0, true, true, 1, 1);
    app.set_slot_config(1, true, true, 1, 2);
    object_init(&objs[1]);
    objs[1].file = &fighter_f;
    objs[1].hp = 500; objs[1].dark_hp = 500; objs[1].max_hp = 500; objs[1].team = 2; objs[1].owner = 1;
    app.get_world().objects[1] = &objs[1];
    app.get_world().is_object_exists[1] = 1;
    app.reset_input();
    app.set_key_state(static_cast<uint8_t>(app.get_control_config().players[0].keys[4]), 'd'); // P1 Right
    app.set_key_state(static_cast<uint8_t>(app.get_control_config().players[1].keys[3]), 'd'); // P2 Left
    app.step_battle_frame();
    app.step_battle_frame();
    assert(objs[0].click_right == 1);
    assert(objs[1].click_left == 1);

    app.shutdown();
    std::cout << "    All live UX fixes verified!" << std::endl;
}

int main(int argc, char* argv[])
{
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Stage Mode & Menu Management Tests ===" << std::endl;
    test_battle_setup_characters();
    test_stage_parser_and_progression();
    test_authentic_stage_dat_loading();
    test_stage_dat_loader_binary_parity();
    test_hud_overlays_loading_and_charmenu();
    test_spawn_unit_parity();
    test_battle_status_phase_and_reinforcements();
    test_stage_advance_curtain_and_reserve_negation();
    test_stage_join_rescue_and_reserve_respawn();
    test_app_manifest_and_bgm_wiring();
    test_render_scene_scoreboard_and_recording_notify();
    test_menu_input_reset_and_mouse_navigation();
    test_charmenu_gating_arena_difficulty_and_demo();
    test_stage_survival_bounds_and_curtain();
    test_live_ux_fixes_stage_clear_tournament_battle_setup_and_keys();
    std::cout << "[SUCCESS] All Stage Mode & Menu Management tests passed with 100% precision!" << std::endl;
    return 0;
}

