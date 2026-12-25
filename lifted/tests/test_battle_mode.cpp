#include "app/app.h"
#include "app/battle.h"
#include "app/hud_overlays.h"
#include "core/file.h"
#include "core/random.h"
#include "data/cipher.h"
#include "gameplay/entity.h"
#include <cassert>
#include <cstdio>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>

using namespace lf2;

static void test_squad_quota_math() {
    std::cout << "[+] Running Test 1: Squad Allocation & Ratio Distribution Math (0x00438B40)...\n";

    int32_t active = 0;
    int32_t reserve = 0;

    // Normal case: base 3 active, 9 total, scale factor 3
    // scaled_total = 9*3/3 = 9, scaled_active = 3*3/3 = 3 -> active = 3, reserve = 6
    calculate_squad_quota(3, 9, 3, active, reserve);
    assert(active == 3);
    assert(reserve == 6);
    assert(active + reserve == 9);

    // Clamping to 1 active when total > 0 but scaled_active < 1:
    // base_active = 1, base_total = 3, scale = 1:
    // scaled_total = 3*1/3 = 1, scaled_active = 1*1/3 = 0 -> clamped to active = 1, reserve = 0
    calculate_squad_quota(1, 3, 1, active, reserve);
    assert(active == 1);
    assert(reserve == 0);

    // Zero quota
    calculate_squad_quota(0, 0, 3, active, reserve);
    assert(active == 0);
    assert(reserve == 0);

    std::cout << "    [PASSED] Squad quota calculation and active clamping verified.\n";
}

static void test_archetype_presets() {
    std::cout << "[+] Running Test 2: Archetype Preset Configurations...\n";

    battle_army_t army;

    // Archetype: NONE
    apply_archetype_preset(army, battle_archetype_t::NONE, 10);
    assert(army.get_total_troops() == 0);
    assert(army.get_total_active() == 0);
    assert(army.get_total_reserve() == 0);
    assert(army.is_annihilated());

    // Archetype: INFERIOR (Bandits & Hunters)
    apply_archetype_preset(army, battle_archetype_t::INFERIOR, 10);
    assert(army.archetype == battle_archetype_t::INFERIOR);
    assert(army.slots.size() == 10);
    assert(army.slots[0].active_count == 6);
    assert(army.slots[0].reserve_count == 12);
    assert(army.slots[0].unit_hp == 300);
    assert(army.get_total_troops() == 180);
    assert(!army.is_annihilated());

    // Archetype: BALANCED (Standard Martial Artists)
    apply_archetype_preset(army, battle_archetype_t::BALANCED, 10);
    assert(army.slots[0].active_count == 3);
    assert(army.slots[0].reserve_count == 6);
    assert(army.slots[0].unit_hp == 500);
    assert(army.get_total_troops() == 90);

    // Archetype: HEAVY_GIANT (Knights & Bosses)
    apply_archetype_preset(army, battle_archetype_t::HEAVY_GIANT, 10);
    assert(army.slots[0].active_count == 2);
    assert(army.slots[0].reserve_count == 4);
    assert(army.slots[0].unit_hp == 1000);
    assert(army.get_total_troops() == 60);

    // Archetype: CUSTOM_ALL_OUT (1:1 with 0x00438B40 lines 1885-1927)
    apply_archetype_preset(army, battle_archetype_t::CUSTOM_ALL_OUT, 10);
    assert(army.slots[0].active_count == 2);
    assert(army.slots[0].reserve_count == 30);
    assert(army.slots[1].active_count == 1);
    assert(army.slots[1].reserve_count == 15);
    assert(army.slots[3].active_count == 3);
    assert(army.slots[3].reserve_count == 3);

    std::cout << "    [PASSED] All archetype presets matched Ghidra specification.\n";
}

static void test_multiplier_scaling_and_cycling() {
    std::cout << "[+] Running Test 3: Army Roster Multiplier Scaling & Cycling...\n";

    // Format tests matching 0x00438B40 "x %d.%d"
    assert(format_battle_multiplier(100) == "x 1.0");
    assert(format_battle_multiplier(150) == "x 1.5");
    assert(format_battle_multiplier(200) == "x 2.0");
    assert(format_battle_multiplier(250) == "x 2.5");
    assert(format_battle_multiplier(300) == "x 3.0");

    // Cycling forward (Next)
    int32_t mult = 100;
    mult = cycle_battle_multiplier_next(mult); assert(mult == 150);
    mult = cycle_battle_multiplier_next(mult); assert(mult == 200);
    mult = cycle_battle_multiplier_next(mult); assert(mult == 250);
    mult = cycle_battle_multiplier_next(mult); assert(mult == 300);
    mult = cycle_battle_multiplier_next(mult); assert(mult == 100); // Wrap

    // Cycling backward (Prev)
    mult = cycle_battle_multiplier_prev(mult); assert(mult == 300); // Wrap
    mult = cycle_battle_multiplier_prev(mult); assert(mult == 250);
    mult = cycle_battle_multiplier_prev(mult); assert(mult == 200);
    mult = cycle_battle_multiplier_prev(mult); assert(mult == 150);
    mult = cycle_battle_multiplier_prev(mult); assert(mult == 100);

    // Multiplier effect on army troop generation
    battle_army_t army_1x;
    army_1x.multiplier = 100;
    apply_archetype_preset(army_1x, battle_archetype_t::BALANCED, 10);

    battle_army_t army_2x;
    army_2x.multiplier = 200;
    apply_archetype_preset(army_2x, battle_archetype_t::BALANCED, 10);

    assert(army_2x.get_total_troops() == army_1x.get_total_troops() * 2);
    assert(army_2x.slots[0].active_count == army_1x.slots[0].active_count * 2);
    assert(army_2x.slots[0].reserve_count == army_1x.slots[0].reserve_count * 2);

    std::cout << "    [PASSED] Multipliers scale troop quotas and wrap correctly.\n";
}

static void test_reinforcement_replenishment() {
    std::cout << "[+] Running Test 4: Battlefield Reinforcement Replenishment (0x00437860)...\n";

    battle_skirmish_simulator_t sim;
    battle_army_t army;
    army.team_id = 1;
    army.target_max_active = 10;
    apply_archetype_preset(army, battle_archetype_t::BALANCED, 10);
    // At Balanced 1x: 10 slots each with 3 active and 6 reserve -> total active = 30, reserve = 60
    // Let's set initial active to 8, reserve to 20
    army.slots.resize(2);
    army.slots[0].active_count = 4;
    army.slots[0].reserve_count = 10;
    army.slots[1].active_count = 4;
    army.slots[1].reserve_count = 10;
    // Current total active: 8, target_max_active: 10
    sim.add_army(army);

    // Initial replenishment should deploy 2 units to reach max 10
    int32_t spawned = sim.replenish_reinforcements(0);
    assert(spawned == 2);
    assert(sim.get_armies()[0].get_total_active() == 10);
    assert(sim.get_armies()[0].get_total_reserve() == 18);

    // No further spawn when already at max capacity
    assert(sim.replenish_reinforcements(0) == 0);

    // Record 4 casualties on slot 0
    sim.record_casualty(0, 0);
    sim.record_casualty(0, 0);
    sim.record_casualty(0, 0);
    sim.record_casualty(0, 0);

    // Casualties immediately trigger replenishment from reserve back up to target_max_active
    assert(sim.get_armies()[0].casualties == 4);
    assert(sim.get_armies()[0].get_total_active() == 10);
    assert(sim.get_armies()[0].get_total_reserve() == 14);

    // Deplete all reserves
    for (auto& s : sim.get_armies()[0].slots) {
        s.reserve_count = 0;
    }
    assert(sim.get_armies()[0].get_total_reserve() == 0);

    // Now when units die, reserve cannot replenish
    sim.record_casualty(0, 0);
    assert(sim.get_armies()[0].get_total_active() == 9);
    assert(sim.get_armies()[0].casualties == 5);

    std::cout << "    [PASSED] Reinforcement replenishment and casualty mechanics verified.\n";
}

static void test_skirmish_annihilation_victory() {
    std::cout << "[+] Running Test 5: Multi-Team Skirmish Resolution & Annihilation...\n";

    battle_skirmish_simulator_t sim;

    // Team 1 (Blue)
    battle_army_t blue_army;
    blue_army.army_id = 0;
    blue_army.team_id = 1;
    apply_archetype_preset(blue_army, battle_archetype_t::BALANCED, 2);

    // Team 2 (Red)
    battle_army_t red_army;
    red_army.army_id = 1;
    red_army.team_id = 2;
    apply_archetype_preset(red_army, battle_archetype_t::HEAVY_GIANT, 2);

    // Team 3 (Green)
    battle_army_t green_army;
    green_army.army_id = 2;
    green_army.team_id = 3;
    apply_archetype_preset(green_army, battle_archetype_t::INFERIOR, 2);

    sim.add_army(blue_army);
    sim.add_army(red_army);
    sim.add_army(green_army);

    sim.step_simulation();
    assert(!sim.is_battle_over());
    assert(sim.get_winning_team() == -1);

    // Annihilate Team 3 (Green)
    for (auto& s : sim.get_armies()[2].slots) {
        s.active_count = 0;
        s.reserve_count = 0;
    }
    assert(sim.get_armies()[2].is_annihilated());

    sim.step_simulation();
    assert(!sim.is_battle_over()); // Teams 1 and 2 still alive

    // Annihilate Team 2 (Red)
    for (auto& s : sim.get_armies()[1].slots) {
        s.active_count = 0;
        s.reserve_count = 0;
    }
    assert(sim.get_armies()[1].is_annihilated());

    sim.step_simulation();
    assert(sim.is_battle_over());
    assert(sim.get_winning_team() == 1); // Team 1 (Blue) is victorious!

    // Mutual annihilation case
    for (auto& s : sim.get_armies()[0].slots) {
        s.active_count = 0;
        s.reserve_count = 0;
    }
    sim.reset();
    sim.add_army(blue_army); // Dead
    for (auto& s : sim.get_armies()[0].slots) {
        s.active_count = 0;
        s.reserve_count = 0;
    }
    sim.step_simulation();
    assert(sim.is_battle_over());
    assert(sim.get_winning_team() == -1); // Tie / total mutual destruction

    std::cout << "    [PASSED] Multi-team victory and annihilation condition verified.\n";
}

static void test_hud_and_replay_formatting() {
    std::cout << "[+] Running Test 6: In-Game HUD & Battle Replay Filename Formatting...\n";

    // 1:1 with 0x00437860 sprintf format strings
    // With reserve > 0: "Man: %3d      HP: %4d     Reserve: %3d"
    std::string hud_with_res = format_battle_status_hud(12, 4500, 35);
    assert(hud_with_res == "Man:  12      HP: 4500     Reserve:  35");

    // With reserve == 0: "Man: %3d      HP: %4d"
    std::string hud_no_res = format_battle_status_hud(8, 2400, 0);
    assert(hud_no_res == "Man:   8      HP: 2400");

    // Stage format: STAGE %d-%d
    assert(format_stage_hud(42) == "STAGE 5-3");
    assert(format_stage_hud(0) == "STAGE 1-1");
    assert(format_stage_hud(19) == "STAGE 2-10");

    // Survival stage format: Survival Stage: %d
    assert(format_survival_stage_hud(5) == "Survival Stage: 5");

    // Battle replay filename format: %4d%02d%02d_%02d%02d%02d_Battle.lfr
    std::string replay_fn = format_battle_replay_filename(2026, 11, 1, 14, 30, 0);
    assert(replay_fn == "20261101_143000_Battle.lfr");

    std::cout << "    [PASSED] In-game HUD strings and authentic .lfr filename match.\n";
}

static void test_battle_mode_hud_and_reserve_spawner() {
    std::cout << "[+] Running Test 7: Battle Mode HUD & Reserve Troop Spawner (0x0043A860)...\n";

    assert(format_battle_formation(0, 0, 100) == "Zero");
    assert(format_battle_formation(1, 0, 100) == "Balanced(S)");
    assert(format_battle_formation(3, 1, 150) == "Ranged attack(M)    Defense: 1.5");
    assert(format_battle_formation(5, 2, 100) == "Giant(L)");
    assert(format_battle_formation(-1, 0, 200) == "Defense: 2.0");

    lf2_random_reset();
    global_t* world = new global_t();
    std::memset(world, 0, sizeof(*world));
    object_t* objs = new object_t[MAX_OBJECTS]();
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&objs[i]);
        world->objects[i] = &objs[i];
    }

    file_t* bandit_tpl = new file_t();
    std::memset(bandit_tpl, 0, sizeof(*bandit_tpl));
    bandit_tpl->id = 0x1e; // Bandit -> 50 HP
    bandit_tpl->type = TYPE_CHARACTER;

    file_t* knight_tpl = new file_t();
    std::memset(knight_tpl, 0, sizeof(*knight_tpl));
    knight_tpl->id = 0x25; // Knight -> 200 HP, Team 1 pic_no_gain = 0x72
    knight_tpl->type = TYPE_CHARACTER;

    file_t* tpl_table[2] = { bandit_tpl, knight_tpl };

    battle_hud_context_t ctx{};
    ctx.slot_count = 3; // 1 unit slot + 2 trailing slots -> trooploop = 1
    ctx.unit_ids[0] = 0x1e;
    ctx.unit_ids[1] = 0x25;
    ctx.file_templates = tpl_table;
    ctx.file_count = 2;
    ctx.bg_width = 1600;
    ctx.bg_zmin = 320;
    ctx.bg_zmax = 480;
    // Team 1 (team_base=0): reserve 2 bandits, cap 1; plus reserve 1 knight, cap 1
    ctx.reserve_counts[0] = 2; ctx.active_caps[0] = 1;
    ctx.reserve_counts[1] = 1; ctx.active_caps[1] = 1;
    // Team 2 (team_base=3): reserve 2 bandits, cap 1
    ctx.reserve_counts[3] = 2; ctx.active_caps[3] = 1;
    ctx.team1_kills_or_deaths = 4;
    ctx.team2_kills_or_deaths = 7;
    ctx.team1_formation = 1; ctx.team1_ratio_mode = 1; ctx.team1_defense = 100;
    ctx.team2_formation = 2; ctx.team2_ratio_mode = 2; ctx.team2_defense = 120;

    battle_hud_result_t res = render_battle_mode_hud(nullptr, world, ctx);
    // Spawns 3 units: slot 20 (T1 Bandit), slot 21 (T1 Knight), slot 22 (T2 Bandit)
    assert(res.spawned_count == 3);
    assert(world->is_object_exists[20] == 1 && objs[20].team == 1 && objs[20].hp == 50 && objs[20].x == -100 && objs[20].pic_no_gain == 0x8c);
    assert(objs[20].y_velocity == 0.0 && objs[20].z_velocity == 0.1); // 0x0043adba: y_velocity=0.0, z_velocity untouched
    assert(world->is_object_exists[21] == 1 && objs[21].team == 1 && objs[21].hp == 200 && objs[21].pic_no_gain == 0x72);
    assert(objs[21].y_velocity == 0.0 && objs[21].z_velocity == 0.1);
    assert(world->is_object_exists[22] == 1 && objs[22].team == 2 && objs[22].hp == 50 && objs[22].x == 1700 && objs[22].facing == 1);
    assert(objs[22].y_velocity == 0.0 && objs[22].z_velocity == 0.1);
    assert(ctx.reserve_counts[0] == 1 && ctx.reserve_counts[1] == 0 && ctx.reserve_counts[3] == 1);
    assert(ctx.battle_over == 0);
    assert(res.team1_line == "Man:   0     HP:    0     Reserve:   1     Die:   4");
    assert(res.team2_line == "Man:   0     HP:    0     Reserve:   1     Die:   7");
    assert(res.team1_formation_line == "Balanced(M)");
    assert(res.team2_formation_line == "Inferior(L)    Defense: 1.2");

    // Second tick: newly spawned men counted in Man/HP; Team 1 Bandit already at cap 1, Team 1 Knight reserve=0, Team 2 reserve=1 at cap 1 -> no new spawns
    battle_hud_result_t res2 = render_battle_mode_hud(nullptr, world, ctx);
    assert(res2.spawned_count == 0);
    assert(res2.team1_men == 2 && res2.team1_hp == 250);
    assert(res2.team2_men == 1 && res2.team2_hp == 50);

    delete knight_tpl;
    delete bandit_tpl;
    delete[] objs;
    delete world;

    std::cout << "    [PASSED] Battle HUD tally, reserve spawner & formation formatter verified 100%.\n";
}

static void test_app_battle_setup_and_live_spawner() {
    std::cout << "[+] Running Test 8: app_t Battle Setup & Live Reserve Spawner...\n";
    const auto orig_cwd = std::filesystem::current_path();
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
    app_t app;
    assert(app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    const std::string tmp_davis  = "tmp_btl_davis.dat";
    const std::string tmp_bandit = "tmp_btl_bandit.dat";
    const std::string tmp_knight = "tmp_btl_knight.dat";
    const std::string tmp_bg     = "tmp_btl_bg.dat";
    const std::string tmp_stg    = "tmp_btl_stg.dat";
    const std::string tmp_data   = "tmp_btl_data.txt";
    auto write_enc = [](const std::string& path, const std::string& plain) {
        auto enc = cipher_t::encrypt(plain);
        std::ofstream out(path, std::ios::binary);
        assert(out.is_open());
        out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
    };
    write_enc(tmp_davis,  "<bmp_begin>\nname: Davis\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bandit, "<bmp_begin>\nname: Bandit\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_knight, "<bmp_begin>\nname: Knight\n<bmp_end>\n<frame> 0 stand\n pic: 0 state: 0 wait: 3 next: 0\n<frame_end>\n");
    write_enc(tmp_bg, "name: BtlArena\nwidth: 1600 zboundary: 320 480\nlayer:\n bg\\test.bmp\n width: 800 x: 0 y: 0\nlayer_end\n");
    write_enc(tmp_stg, "<stage> id: 0\n  <phase> bound: 1000\n    id: 30 times: 1\n  <phase_end>\n<stage_end>\n");
    {
        std::ofstream mf(tmp_data);
        mf << "<object>\n"
           << "id: 11 type: 0 file: " << tmp_davis << "\n"
           << "id: 30 type: 0 file: " << tmp_bandit << "\n"
           << "id: 37 type: 0 file: " << tmp_knight << "\n"
           << "<object_end>\n"
           << "<background>\nid: 4 file: " << tmp_bg << "\n<background_end>\n";
    }

    assert(app.load_game_manifest(tmp_data, tmp_stg, false));

    // Enter BATTLE_SETUP, verify exact 0x0044d350 unit order and 0x0044d388/0x0044d468 presets
    app.enter_battle_setup();
    assert(app.get_scene() == scene_t::BATTLE_SETUP);
    app.apply_battle_setup_preset(0, 1, 2, 150); // Balanced L (scale=3): Bandit total=20, active=7
    const std::array<int32_t, 11> exp_ids = { 30, 31, 33, 34, 39, 32, 35, 36, 37, 122, 123 };
    assert(app.get_battle_hud_context().unit_ids == exp_ids);
    assert(app.get_battle_hud_context().reserve_counts[0] == 20);
    assert(app.get_battle_hud_context().active_caps[0] == 7);
    app.apply_battle_setup_preset(0, 2, 2, 150); // Inferior L (scale=3): Bandit total=42, active=20
    assert(app.get_battle_hud_context().reserve_counts[0] == 42);
    assert(app.get_battle_hud_context().active_caps[0] == 20);
    app.apply_battle_setup_preset(0, 6, 2, 150); // Full: slot 7 total=16/active=1, slot 9 total=33/active=3
    assert(app.get_battle_hud_context().reserve_counts[7] == 16 && app.get_battle_hud_context().active_caps[7] == 1);
    assert(app.get_battle_hud_context().reserve_counts[9] == 33 && app.get_battle_hud_context().active_caps[9] == 3);

    // Configure Zero + custom troop counts (Team 1: 1 Bandit at slot 0; Team 2: 1 Knight at slot 8)
    app.apply_battle_setup_preset(0, 0, 0, 150);
    app.apply_battle_setup_preset(1, 0, 0, 100);
    app.adjust_battle_unit_count(0, 0, 1); // Bandit (30) slot 0 -> 1 reserve
    app.adjust_battle_unit_count(1, 8, 1); // Knight (37) slot 8 -> 1 reserve
    app.render();

    app.set_selected_bg_id(4);
    app.set_slot_config(0, true, true, 1, 1);
    app.change_scene(scene_t::LOADING);
    app.update();
    assert(app.get_scene() == scene_t::BATTLE);

    // Step frame -> live render_battle_mode_hud spawns Bandit (team 1) and Knight (team 2) into slots 20..399
    app.step_battle_frame();
    global_t& w = app.get_world();
    int32_t t1_slot = -1, t2_slot = -1;
    for (uint32_t i = 20; i < MAX_OBJECTS; ++i) {
        if (w.is_object_exists[i] && w.objects[i]) {
            if (w.objects[i]->player_index == 1 && w.objects[i]->team == 1) t1_slot = static_cast<int32_t>(i);
            if (w.objects[i]->player_index == 2 && w.objects[i]->team == 2) t2_slot = static_cast<int32_t>(i);
        }
    }
    assert(t1_slot >= 20 && t2_slot >= 20);
    app.render();

    // Kill Team 2 Knight -> Die counter increments & battle_over triggers round completion
    w.objects[t2_slot]->hp = 0;
    app.step_battle_frame();
    assert(app.get_battle_hud_context().team2_kills_or_deaths >= 1);
    assert(app.get_battle_hud_context().battle_over == 1);
    assert(app.get_round_counter() >= 1);

    app.shutdown();
    std::remove(tmp_davis.c_str());
    std::remove(tmp_bandit.c_str());
    std::remove(tmp_knight.c_str());
    std::remove(tmp_bg.c_str());
    std::remove(tmp_stg.c_str());
    std::remove(tmp_data.c_str());
    std::error_code cwd_ec;
    std::filesystem::current_path(orig_cwd, cwd_ec);
    std::cout << "    [PASSED] Battle Setup, live reserve spawner, Die counter & battle_over verified.\n";
}

int main(int argc, char* argv[]) {
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Battle Mode & Skirmish Simulator Test Suite ===\n";

    test_squad_quota_math();
    test_archetype_presets();
    test_multiplier_scaling_and_cycling();
    test_reinforcement_replenishment();
    test_skirmish_annihilation_victory();
    test_hud_and_replay_formatting();
    test_battle_mode_hud_and_reserve_spawner();
    test_app_battle_setup_and_live_spawner();

    std::cout << "\n[SUCCESS] All 8 Battle Mode test suites passed with 100% precision!\n";
    return 0;
}

