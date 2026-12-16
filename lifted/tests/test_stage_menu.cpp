#include <iostream>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <SDL.h>
#include "app/app.h"
#include "app/hud_overlays.h"
#include "app/menu.h"
#include "app/stage.h"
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
    std::cout << "[SUCCESS] All Stage Mode & Menu Management tests passed with 100% precision!" << std::endl;
    return 0;
}

