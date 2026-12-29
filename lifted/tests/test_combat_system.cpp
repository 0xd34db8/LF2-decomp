#include <iostream>
#include <cassert>
#include <cstring>
#include <memory>
#include <new>
#include "core/global.h"
#include "gameplay/entity.h"
#include "app/app.h"
#include "audio/audio.h"

using namespace lf2;

void test_attack_damage_and_flinch()
{
    std::cout << "[+] Testing 1:1 combat damage, dark_hp (-dmg/3), 4 fall tiers & sparks (0x0042E100)..." << std::endl;
    global_t world{};

    auto attacker_file = std::make_unique<file_t>();
    attacker_file->id = DAVIS_DAT;
    attacker_file->type = TYPE_CHARACTER;

    frame_t& a_frame = attacker_file->frames[60];
    a_frame.state = STATE_ATTACKING;
    a_frame.centerx = 40;
    a_frame.centery = 40;
    static itr_t a_itr;
    std::memset(&a_itr, 0, sizeof(a_itr));
    a_itr.x = 10;
    a_itr.y = 10;
    a_itr.w = 50;
    a_itr.h = 50;
    a_itr.injury = 25;
    a_itr.fall = 20;
    a_itr.arest = 10;
    a_itr.dvx = 4;
    a_itr.dvy = 0;
    a_itr.vrest = 10;
    a_frame.itrs_size = 1;
    a_frame.itrs = &a_itr;

    auto victim_file = std::make_unique<file_t>();
    victim_file->id = DENNIS_DAT;
    victim_file->type = TYPE_CHARACTER;

    frame_t& v_frame = victim_file->frames[0];
    v_frame.state = STATE_STANDING;
    v_frame.centerx = 40;
    v_frame.centery = 40;
    static bdy_t v_bdy;
    std::memset(&v_bdy, 0, sizeof(v_bdy));
    v_bdy.x = 10;
    v_bdy.y = 10;
    v_bdy.w = 50;
    v_bdy.h = 60;
    v_frame.bdys_size = 1;
    v_frame.bdys = &v_bdy;

    victim_file->frames[220].bdys_size = 1;
    victim_file->frames[220].bdys = &v_bdy;
    victim_file->frames[220].centerx = 40;
    victim_file->frames[220].centery = 40;
    victim_file->frames[222].bdys_size = 1;
    victim_file->frames[222].bdys = &v_bdy;
    victim_file->frames[222].centerx = 40;
    victim_file->frames[222].centery = 40;

    object_t attacker, victim;
    object_init(&attacker);
    attacker.file = attacker_file.get();
    attacker.frame_id1 = 60;
    attacker.frame_id4 = 60;
    attacker.x = 100;
    attacker.z = 200;
    attacker.facing = FACING_RIGHT;
    attacker.team = 0;

    object_init(&victim);
    victim.pic_x_gain = 0.0;
    victim.y_accl = 0.0;
    victim.z_accl = 0.0;
    victim.file = victim_file.get();
    victim.frame_id1 = 0;
    victim.frame_id4 = 0;
    victim.x = 130;
    victim.z = 200;
    victim.facing = FACING_LEFT;
    victim.team = 1;

    world.objects[0] = &attacker; world.is_object_exists[0] = 1;
    world.objects[1] = &victim;   world.is_object_exists[1] = 1;

    world.process_all_attacks();

    // Hit 1: fall = 20 -> frame 220, dark_hp = 500 - 25/3 = 492
    assert(victim.hp == 475);
    assert(victim.dark_hp == 492);
    assert(victim.hp_lost == 25);
    assert(attacker.total_attack == 25);
    assert(victim.fall == 20);
    assert(victim.frame_id1 == 220);
    assert(victim.pic_x_gain == 4.0);
    assert(victim.attacks == 1);
    assert(victim.shaking == -3);
    assert(attacker.shaking == 3);
    assert(victim.vrest_of_objects[0] == 10);
    assert(victim.spark_count == 1);

    victim.shaking = 0;
    world_average_velocities(&world);
    assert(victim.x_velocity == 4.0);
    assert(victim.attacks == 0 && victim.pic_x_gain == 0.0);

    // Hit 2: fall = 20 + 20 -> 40 -> frame 222 (front hurt)
    victim.vrest_of_objects[0] = 0;
    attacker.arest = 0;
    world.process_all_attacks();
    assert(victim.fall == 40);
    assert(victim.frame_id1 == 222);

    // Hit 3: fall = 40 + 20 -> 60 -> frame 226 (heavy stagger)
    victim.vrest_of_objects[0] = 0;
    attacker.arest = 0;
    world.process_all_attacks();
    assert(victim.fall == 60);
    assert(victim.frame_id1 == 226);

    std::cout << "    Damage (25 HP), dark_hp (-dmg/3), fall tiers 220/222/226 & impulse averaging verified!" << std::endl;
}

void test_knockdown_fall_state()
{
    std::cout << "[+] Testing knockdown arc & fall=0 reset after 80 (0x0042E100)..." << std::endl;
    global_t world{};

    auto attacker_file = std::make_unique<file_t>();
    frame_t& a_frame = attacker_file->frames[70];
    a_frame.state = STATE_ATTACKING;
    a_frame.centerx = 40;
    a_frame.centery = 40;
    static itr_t a_itr;
    std::memset(&a_itr, 0, sizeof(a_itr));
    a_itr.x = 10;
    a_itr.y = 10;
    a_itr.w = 50;
    a_itr.h = 50;
    a_itr.injury = 60;
    a_itr.fall = 70;
    a_itr.arest = 15;
    a_itr.dvx = 8;
    a_itr.dvy = -9;
    a_frame.itrs_size = 1;
    a_frame.itrs = &a_itr;

    auto victim_file = std::make_unique<file_t>();
    frame_t& v_frame = victim_file->frames[0];
    v_frame.state = STATE_STANDING;
    v_frame.centerx = 40;
    v_frame.centery = 40;
    static bdy_t v_bdy;
    std::memset(&v_bdy, 0, sizeof(v_bdy));
    v_bdy.x = 10;
    v_bdy.y = 10;
    v_bdy.w = 50;
    v_bdy.h = 60;
    v_frame.bdys_size = 1;
    v_frame.bdys = &v_bdy;

    object_t attacker, victim;
    object_init(&attacker);
    attacker.file = attacker_file.get();
    attacker.frame_id1 = 70;
    attacker.frame_id4 = 70;
    attacker.x = 100;
    attacker.z = 200;
    attacker.facing = FACING_RIGHT;
    attacker.team = 0;

    object_init(&victim);
    victim.pic_x_gain = 0.0;
    victim.y_accl = 0.0;
    victim.z_accl = 0.0;
    victim.file = victim_file.get();
    victim.frame_id1 = 0;
    victim.frame_id4 = 0;
    victim.x = 120;
    victim.z = 200;
    victim.facing = FACING_LEFT;
    victim.team = 1;

    world.objects[0] = &attacker; world.is_object_exists[0] = 1;
    world.objects[1] = &victim;   world.is_object_exists[1] = 1;

    world.process_all_attacks();

    // Knockdown resets fall to 0 after queuing 180 and accumulates impulse into pic_x_gain/y_accl
    assert(victim.fall == 0);
    assert(victim.frame_id1 == 180);
    assert(victim.pic_x_gain == 8.0);
    assert(victim.y_accl == -9.0);
    assert(victim.attacks == 1);

    victim.shaking = 0;
    world_average_velocities(&world);
    assert(victim.x_velocity == 8.0);
    assert(victim.y_velocity == -9.0);

    std::cout << "    Knockdown frame 180, fall reset, and velocity averaging verified!" << std::endl;
}

void test_projectile_spawning()
{
    std::cout << "[+] Testing projectile instantiation into world object table..." << std::endl;
    global_t world{};

    auto ball_file = std::make_unique<file_t>();
    ball_file->id = DAVIS_BALL_DAT;
    ball_file->type = TYPE_ATTACK;
    world.files[0] = ball_file.get();

    int32_t slot = world.spawn_projectile(0, DAVIS_BALL_DAT, 150, -20, 200, 10.0, 0.0, FACING_RIGHT);
    assert(slot >= 10);
    assert(world.is_object_exists[slot] == 1);

    object_t* ball = world.objects[slot];
    assert(ball != nullptr);
    assert(ball->file == ball_file.get());
    assert(ball->x == 150 && ball->y == -20 && ball->z == 200);
    assert(ball->x_velocity == 10.0);
    assert(ball->owner == 0);

    delete ball;
    world.objects[slot] = nullptr;

    std::cout << "    Projectile spawned cleanly into slot " << slot << " with correct velocity!" << std::endl;
}

void test_defend_and_armor()
{
    std::cout << "[+] Testing Defend (1/10 dmg, 111/112) & Knight Armor (0x0042E100)..." << std::endl;
    global_t world{};

    auto att_file = std::make_unique<file_t>();
    att_file->id = DAVIS_DAT;
    att_file->type = TYPE_CHARACTER;
    static itr_t phys_itr{};
    phys_itr.kind = ITR_NORMAL_ATTACK;
    phys_itr.x = 0; phys_itr.y = 0; phys_itr.w = 80; phys_itr.h = 80;
    phys_itr.injury = 50; phys_itr.bdefend = 20; phys_itr.dvx = 6; phys_itr.vrest = 5;
    att_file->frames[60].state = STATE_ATTACKING;
    att_file->frames[60].itrs_size = 1;
    att_file->frames[60].itrs = &phys_itr;

    static itr_t fire_itr = phys_itr;
    fire_itr.effect = EFFECT_FIRE;
    att_file->frames[61].state = STATE_ATTACKING;
    att_file->frames[61].itrs_size = 1;
    att_file->frames[61].itrs = &fire_itr;

    auto vic_file = std::make_unique<file_t>();
    vic_file->id = DENNIS_DAT;
    vic_file->type = TYPE_CHARACTER;
    static bdy_t bdy{};
    bdy.x = 0; bdy.y = 0; bdy.w = 80; bdy.h = 80;
    vic_file->frames[110].state = STATE_DEFEND;
    vic_file->frames[110].bdys_size = 1;
    vic_file->frames[110].bdys = &bdy;
    vic_file->frames[111].state = STATE_DEFEND;
    vic_file->frames[111].bdys_size = 1;
    vic_file->frames[111].bdys = &bdy;

    object_t att, vic;
    object_init(&att);
    object_init(&vic);
    vic.pic_x_gain = 0.0;
    vic.y_accl = 0.0;
    vic.z_accl = 0.0;
    att.file = att_file.get(); att.frame_id1 = 60; att.x = 100; att.z = 200; att.facing = FACING_RIGHT; att.team = 0;
    vic.file = vic_file.get(); vic.frame_id1 = 110; vic.x = 110; vic.z = 200; vic.facing = FACING_LEFT;  vic.team = 1;

    world.objects[0] = &att; world.is_object_exists[0] = 1;
    world.objects[1] = &vic; world.is_object_exists[1] = 1;

    world.process_all_attacks();
    assert(vic.hp == 495); // 50 / 10 = 5
    assert(vic.dark_hp == 499);
    assert(vic.bdefend == 20);
    assert(vic.frame_id1 == 111);
    assert(vic.pic_x_gain == 3.0);

    vic.vrest_of_objects[0] = 0;
    att.arest = 0;
    world.process_all_attacks();
    assert(vic.bdefend == 40);
    assert(vic.frame_id1 == 112);

    // Knight armor (id 37): blocks physical at 1/10th, burned by FIRE
    auto knight_file = std::make_unique<file_t>();
    knight_file->id = KNIGHT_DAT;
    knight_file->type = TYPE_CHARACTER;
    knight_file->frames[0].state = STATE_STANDING;
    knight_file->frames[0].bdys_size = 1;
    knight_file->frames[0].bdys = &bdy;

    object_init(&vic);
    vic.file = knight_file.get();
    vic.frame_id1 = 0;
    vic.x = 110; vic.z = 200; vic.facing = FACING_LEFT; vic.team = 1;
    att.arest = 0;
    world.process_all_attacks();
    assert(vic.hp == 495); // Armor blocked physical

    vic.vrest_of_objects[0] = 0;
    att.arest = 0;
    att.frame_id1 = 61; // EFFECT_FIRE bypasses Knight armor
    world.process_all_attacks();
    assert(vic.hp == 445);
    assert(vic.frame_id1 == 203);

    std::cout << "    Defend 1/10th damage, guard break 112, and Knight armor verified!" << std::endl;
}

void test_weapon_strength_pickup_and_catch_itrs()
{
    std::cout << "[+] Testing ITR kinds 2 (pickup), 3 (catch), and 5 (weapon_strength)..." << std::endl;
    global_t world{};

    static bdy_t bdy{};
    bdy.x = 0; bdy.y = 0; bdy.w = 80; bdy.h = 80;

    auto fighter_file = std::make_unique<file_t>();
    fighter_file->id = DAVIS_DAT;
    fighter_file->type = TYPE_CHARACTER;
    fighter_file->frames[0].bdys_size = 1;
    fighter_file->frames[0].bdys = &bdy;
    fighter_file->frames[20].wpoint.attacking = 1;

    static itr_t pickup_itr{};
    pickup_itr.kind = ITR_PICK_UP_WEAPON;
    pickup_itr.x = 0; pickup_itr.y = 0; pickup_itr.w = 80; pickup_itr.h = 80;
    fighter_file->frames[10].state = 1004;
    fighter_file->frames[10].itrs_size = 1;
    fighter_file->frames[10].itrs = &pickup_itr;

    static itr_t catch_itr{};
    catch_itr.kind = ITR_CATCH;
    catch_itr.x = 0; catch_itr.y = 0; catch_itr.w = 80; catch_itr.h = 80;
    catch_itr.catching_act_1 = 120;
    catch_itr.caught_act_1 = 230;
    fighter_file->frames[11].state = STATE_ATTACKING;
    fighter_file->frames[11].itrs_size = 1;
    fighter_file->frames[11].itrs = &catch_itr;

    auto bat_file = std::make_unique<file_t>();
    bat_file->id = STICK_DAT;
    bat_file->type = TYPE_LIGHT_WEAPON;
    bat_file->frames[0].state = 1004;
    bat_file->frames[0].bdys_size = 1;
    bat_file->frames[0].bdys = &bdy;
    static itr_t ws_itr{};
    ws_itr.kind = ITR_WEAPON_STRENGTH;
    ws_itr.x = 0; ws_itr.y = 0; ws_itr.w = 80; ws_itr.h = 80;
    bat_file->frames[5].state = STATE_ATTACKING;
    bat_file->frames[5].itrs_size = 1;
    bat_file->frames[5].itrs = &ws_itr;
    bat_file->attacking_itrs[1].injury = 65;
    bat_file->attacking_itrs[1].dvx = 9;
    bat_file->attacking_itrs[1].fall = 30;
    bat_file->attacking_itrs[1].vrest = 8;

    object_t att, vic, bat;
    object_init(&att);
    object_init(&vic);
    object_init(&bat);

    att.file = fighter_file.get(); att.x = 100; att.z = 200; att.team = 0;
    vic.file = fighter_file.get(); vic.x = 110; vic.z = 200; vic.team = 1;
    bat.file = bat_file.get();     bat.x = 100; bat.z = 200;

    world.objects[0] = &att; world.is_object_exists[0] = 1;
    world.objects[1] = &vic; world.is_object_exists[1] = 1;
    world.objects[2] = &bat; world.is_object_exists[2] = 1;

    // 1. ITR_PICK_UP_WEAPON (kind 2)
    att.frame_id1 = 10;
    att.click_attack = 1;
    att.holding_attack = 0;
    world.process_all_attacks();
    assert(att.frame_id1 == 115);
    assert(att.weapon_type == 1 && bat.weapon_type == -1);
    assert(att.weapon_id == 2 && bat.holder_id == 0);

    // 2. ITR_WEAPON_STRENGTH (kind 5 -> bat->attacking_itrs[1])
    att.frame_id1 = 20; // wpoint.attacking = 1
    bat.frame_id1 = 5;
    att.click_attack = 0;
    world.process_all_attacks();
    assert(vic.hp == 435);
    assert(vic.fall == 40);

    // 3. ITR_CATCH (kind 3)
    att.weapon_type = 0;
    bat.weapon_type = 0;
    att.frame_id1 = 11;
    att.arest = 0;
    vic.frame_id1 = 0;
    vic.vrest_of_objects[0] = 0;
    world.process_all_attacks();
    assert(att.cpoint_catcher == 1);
    assert(vic.cpoint_caught == 0);
    assert(att.cpoint_hold_timer == 300);
    assert(att.frame_id1 == 120 && vic.frame_id1 == 230);

    std::cout << "    ITR kinds 2, 3, and 5 resolved identically to binary!" << std::endl;
}

void test_special_itrs_and_criminal_rescue()
{
    std::cout << "[+] Testing ITR kinds 8, 9, 14, 15, 16 & Criminal Hostage Rescue..." << std::endl;
    global_t world{};

    static bdy_t bdy{};
    bdy.x = 0; bdy.y = 0; bdy.w = 80; bdy.h = 80;

    auto att_file = std::make_unique<file_t>();
    auto vic_file = std::make_unique<file_t>();
    att_file->id = JAN_DAT; att_file->type = TYPE_ATTACK;
    vic_file->id = DENNIS_DAT; vic_file->type = TYPE_CHARACTER;
    vic_file->frames[0].state = STATE_STANDING;
    vic_file->frames[0].bdys_size = 1;
    vic_file->frames[0].bdys = &bdy;

    static itr_t sp_itr{};
    sp_itr.x = 0; sp_itr.y = 0; sp_itr.w = 80; sp_itr.h = 80;

    att_file->frames[0].itrs_size = 1;
    att_file->frames[0].itrs = &sp_itr;

    object_t att, vic;
    object_init(&att);
    object_init(&vic);
    att.file = att_file.get(); att.x = 130; att.z = 200; att.team = 1; att.owner = 0;
    vic.file = vic_file.get(); vic.x = 100; vic.z = 200; vic.team = 2;

    world.objects[0] = &att; world.is_object_exists[0] = 1;
    world.objects[1] = &vic; world.is_object_exists[1] = 1;

    // 1. ITR_HEAL (kind 8)
    sp_itr.kind = ITR_HEAL;
    sp_itr.injury = 150;
    sp_itr.dvx = 12;
    world.process_all_attacks();
    assert(vic.curing_hp == 1150);
    assert(att.frame_id1 == 12);
    att.frame_id1 = 0;

    // 2. ITR_FORCEFIELD (kind 9) reflects enemy projectile
    auto proj_file = std::make_unique<file_t>();
    proj_file->id = DENNIS_BALL_DAT;
    proj_file->type = TYPE_ATTACK;
    proj_file->frames[0].state = 3000;
    proj_file->frames[0].bdys_size = 1;
    proj_file->frames[0].bdys = &bdy;

    object_t proj;
    object_init(&proj);
    proj.file = proj_file.get();
    proj.x = 130; proj.z = 200; proj.team = 2; proj.x_velocity = 8.0;
    world.objects[1] = &proj;
    sp_itr.kind = ITR_FORCEFIELD;
    world.process_all_attacks();
    assert(proj.team == 1 && proj.frame_id1 == 30 && proj.flag_eb == 1 && proj.x_velocity == 0.0);

    // 3. ITR_FREEZE (kind 14) obstacle blocking
    world.objects[1] = &vic;
    att.arest = 0;
    vic.vrest_of_objects[0] = 0;
    vic.x_velocity = 5.0;
    sp_itr.kind = ITR_FREEZE;
    world.process_all_attacks();
    assert(vic.blocked_right == 1);

    // 4. ITR_WHIRLWIND_ICE (kind 15) pull + lift (does NOT force frame_id1 = 182)
    att.arest = 0;
    vic.vrest_of_objects[0] = 0;
    vic.frame_id1 = 0;
    vic.y_velocity = 0.0;
    sp_itr.kind = ITR_WHIRLWIND_ICE;
    world.process_all_attacks();
    assert(vic.frame_id1 == 0 && vic.y_velocity < 0.0 && vic.x_velocity > 5.0);

    // 5. ITR_WHIRLWIND_WIND (kind 16) freeze + damage
    att.arest = 0;
    vic.vrest_of_objects[0] = 0;
    vic.frame_id1 = 0;
    sp_itr.kind = ITR_WHIRLWIND_WIND;
    sp_itr.injury = 40;
    world.process_all_attacks();
    assert(vic.frame_id1 == 200 && vic.hp == 460);

    // 6. Criminal hostage rescue (id 300, bdy.kind 1050)
    auto crim_file = std::make_unique<file_t>();
    crim_file->id = CRIMINAL_DAT;
    crim_file->type = TYPE_CHARACTER;
    static bdy_t hostage_bdy = bdy;
    hostage_bdy.kind = 1050;
    crim_file->frames[0].bdys_size = 1;
    crim_file->frames[0].bdys = &hostage_bdy;

    object_t crim;
    object_init(&crim);
    crim.file = crim_file.get();
    crim.x = 130; crim.z = 200; crim.team = 5;
    att_file->type = TYPE_CHARACTER;
    sp_itr.kind = ITR_NORMAL_ATTACK;
    world.objects[1] = &crim;
    world.process_all_attacks();
    assert(crim.team == 1 && crim.frame_id1 == 50 && crim.hp == 500);

    std::cout << "    ITR kinds 8, 9, 14, 15, 16 & Criminal hostage rescue verified!" << std::endl;
}

void test_master_battle_frame_loop()
{
    std::cout << "[+] Testing Master Battle Frame Loop (0x0041BC90: F-keys, opoint, ice FX, orders & split)..." << std::endl;
    get_audio_system().init();
    get_audio_system().set_master_volume(SDL_MIX_MAXVOLUME);
    uint32_t prev_ice_plays = get_audio_system().get_fixed_play_count(15);

    auto app = std::make_unique<app_t>();
    app->set_selected_mode(MODE_VS);
    global_t& world = app->get_world();

    auto f_davis  = std::make_unique<file_t>(); f_davis->id = DAVIS_DAT; f_davis->type = TYPE_CHARACTER;
    auto f_firen  = std::make_unique<file_t>(); f_firen->id = FIREN_DAT; f_firen->type = TYPE_CHARACTER;
    auto f_freeze = std::make_unique<file_t>(); f_freeze->id = FREEZE_DAT; f_freeze->type = TYPE_CHARACTER;
    auto f_firzen = std::make_unique<file_t>(); f_firzen->id = FIRZEN_DAT; f_firzen->type = TYPE_CHARACTER;
    auto f_ball   = std::make_unique<file_t>(); f_ball->id = JOHN_BALL_DAT; f_ball->type = TYPE_ATTACK;
    auto f_stick  = std::make_unique<file_t>(); f_stick->id = STICK_DAT; f_stick->type = TYPE_LIGHT_WEAPON;
    auto f_bw     = std::make_unique<file_t>(); f_bw->id = BROKEN_WEAPON_DAT; f_bw->type = TYPE_ATTACK;
    auto f_etc    = std::make_unique<file_t>(); f_etc->id = ETC_DAT; f_etc->type = TYPE_ATTACK;

    f_stick->weapon_hp = 100;
    f_stick->weapon_broken_sound_id = 3;
    for (int k = 0; k < 50; ++k) {
        f_davis->frames[k].wait = 5;
        f_ball->frames[k].wait = 5;
        f_bw->frames[k].wait = 5;
        f_etc->frames[k].wait = 5;
    }
    f_davis->frames[14].wait = 1;
    f_davis->frames[14].next = 15;
    f_davis->frames[15].wait = 5;
    f_davis->frames[15].opoint.kind = 1;
    f_davis->frames[15].opoint.oid = JOHN_BALL_DAT;
    f_davis->frames[15].opoint.facing = 30; // spawn 3
    f_davis->frames[15].opoint.dvx = 6;
    f_davis->frames[20].state = STATE_ICE;
    f_davis->frames[20].wait = 1;
    f_davis->frames[20].next = 999;

    world.files[0] = f_davis.get();
    world.files[1] = f_firen.get();
    world.files[2] = f_freeze.get();
    world.files[3] = f_firzen.get();
    world.files[4] = f_ball.get();
    world.files[5] = f_stick.get();
    world.files[6] = f_bw.get();
    world.files[7] = f_etc.get();

    object_t* fighters = app->get_fighters();
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&fighters[i]);
        world.objects[i] = &fighters[i];
    }

    // Slot 0: Team 1 casting 3-ball opoint + Jan heal_timer
    world.is_object_exists[0] = 1;
    fighters[0].file = f_davis.get();
    fighters[0].team = 1;
    fighters[0].x = 200; fighters[0].z = 200;
    fighters[0].x_position = 200.0; fighters[0].z_position = 200.0;
    fighters[0].x_velocity = 0.0; fighters[0].y_velocity = 0.0; fighters[0].z_velocity = 0.0;
    fighters[0].hp = 400; fighters[0].dark_hp = 500; fighters[0].heal_timer = 17;
    fighters[0].frame_id1 = 14; fighters[0].frame_id2 = 14; fighters[0].wait_counter = 1;

    // Slot 1: Team 2 shattering out of STATE_ICE
    world.is_object_exists[1] = 1;
    fighters[1].file = f_davis.get();
    fighters[1].team = 2;
    fighters[1].x = 500; fighters[1].z = 200;
    fighters[1].x_position = 500.0; fighters[1].z_position = 200.0;
    fighters[1].x_velocity = 0.0; fighters[1].y_velocity = 0.0; fighters[1].z_velocity = 0.0;
    fighters[1].frame_id1 = 20; fighters[1].frame_id2 = 20; fighters[1].frame_id3 = 20;
    fighters[1].wait_counter = 1;

    // Slot 50: broken stick
    world.is_object_exists[50] = 1;
    fighters[50].file = f_stick.get();
    fighters[50].weapon_hp = -1;
    fighters[50].x = 300; fighters[50].z = 220;

    // Tick 1 (input_phase -> 1): spawns 3 balls, breaks stick (5 shards), ice shatter (15 shards + 066.wav), Jan +8 HP
    app->step_battle_frame();
    assert(app->get_input_phase() == 1);
    assert(app->get_battle_elapsed() == 1);
    assert(world.is_object_exists[50] == 0);
    int ball_count = 0, shard_count = 0;
    for (uint32_t s = 50; s < MAX_OBJECTS; ++s) {
        if (world.is_object_exists[s] && world.objects[s]->file) {
            if (world.objects[s]->file->id == JOHN_BALL_DAT) ball_count++;
            if (world.objects[s]->file->id == BROKEN_WEAPON_DAT) shard_count++;
        }
    }
    assert(ball_count == 3);
    assert(shard_count == 20);
    assert(get_audio_system().get_fixed_play_count(15) == prev_ice_plays + 1);
    assert(fighters[0].hp >= 408);

    // Tick 2 (input_phase -> 0): test F6 unlimited MP & D-D-D-D team order
    app->set_key_state(VK_LF2_F6, 'd');
    fighters[0].input_history[1] = 9;
    fighters[0].input_history[2] = 9;
    fighters[0].input_history[3] = 9;
    fighters[0].input_history[4] = 9;
    fighters[2].file = f_davis.get(); fighters[2].team = 1; fighters[2].hp = 500;
    fighters[2].x_velocity = 0.0; fighters[2].y_velocity = 0.0; fighters[2].z_velocity = 0.0;
    world.is_object_exists[2] = 1;

    app->step_battle_frame();
    assert(app->get_input_phase() == 0);
    assert(app->is_unlimited_mp() == true);
    assert(app->get_fkey_lock_state() == 1);
    assert(app->get_f6_uses() == 1);
    assert(fighters[2].follow_order == 1);

    // Tick 3-4 (input_phase -> 0): press F3 to lock F-keys, F6 must no longer toggle
    app->step_battle_frame();
    app->set_key_state(VK_LF2_F3, 'd');
    app->set_key_state(VK_LF2_F6, 'd');
    app->step_battle_frame();
    assert(app->get_fkey_lock_state() == 2);
    assert(app->is_unlimited_mp() == true);
    assert(app->get_f6_uses() == 1);

    // Round counter >= 350: Firzen splits back into Firen + Freeze
    std::memset(world.is_object_exists, 0, sizeof(world.is_object_exists));
    object_init(&fighters[0]);
    world.is_object_exists[0] = 1;
    fighters[0].file = f_firzen.get();
    fighters[0].fusion_state = 1;
    fighters[0].fusion_partner = 1;
    fighters[0].fusion_self_id = FIREN_DAT;
    fighters[0].fusion_partner_id = FREEZE_DAT;
    fighters[0].hp = 100; fighters[0].dark_hp = 100;
    app->set_round_counter(350);
    app->step_battle_frame();
    assert(app->get_round_counter() == 0);
    assert(fighters[0].file->id == FIREN_DAT);
    assert(world.is_object_exists[1] == 1 && fighters[1].file->id == FREEZE_DAT);

    std::cout << "    Master Battle Frame Loop F-keys, opoint, shards, team orders & split verified!" << std::endl;
}

void test_app_ctor_poisoned_memory()
{
    std::cout << "[+] Testing app_t construction in poisoned (0xCD) memory..." << std::endl;
    void* raw = ::operator new(sizeof(app_t), std::align_val_t{alignof(app_t)});
    std::memset(raw, 0xCD, sizeof(app_t));
    app_t* app = new (raw) app_t();
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        assert(app->get_world().objects[i] == nullptr);
    }
    app->reset_input();
    app->~app_t();
    ::operator delete(raw, std::align_val_t{alignof(app_t)});
    std::cout << "    app_t constructor and reset_input() safe on non-zero memory!" << std::endl;
}

void test_freeze_frame_bounds_and_dizzy_no_smoke()
{
    std::cout << "[+] Testing EFFECT_FREEZE (< 203) & dizzy state 16 no-smoke parity..." << std::endl;
    global_t world{};

    static itr_t frz_itr{};
    frz_itr.kind = ITR_NORMAL_ATTACK;
    frz_itr.effect = EFFECT_FREEZE;
    frz_itr.x = 0; frz_itr.y = 0; frz_itr.w = 80; frz_itr.h = 80;
    frz_itr.injury = 25; frz_itr.fall = 20; frz_itr.vrest = 5;

    static bdy_t bdy{};
    bdy.x = 0; bdy.y = 0; bdy.w = 80; bdy.h = 80;

    auto att_file = std::make_unique<file_t>();
    att_file->id = FREEZE_DAT; att_file->type = TYPE_CHARACTER;
    att_file->frames[60].state = STATE_ATTACKING;
    att_file->frames[60].itrs_size = 1; att_file->frames[60].itrs = &frz_itr;

    auto vic_file = std::make_unique<file_t>();
    vic_file->id = DENNIS_DAT; vic_file->type = TYPE_CHARACTER;
    for (int fr : { 200, 201, 202, 203 }) {
        vic_file->frames[fr].bdys_size = 1;
        vic_file->frames[fr].bdys = &bdy;
    }

    object_t att, vic;
    object_init(&att); object_init(&vic);
    att.file = att_file.get(); att.frame_id1 = 60; att.frame_id4 = 60; att.x = 100; att.z = 200; att.team = 1;
    vic.file = vic_file.get(); vic.x = 110; vic.z = 200; vic.team = 2;
    world.objects[0] = &att; world.is_object_exists[0] = 1;
    world.objects[1] = &vic; world.is_object_exists[1] = 1;

    // Frames 200..202 are blocked from EFFECT_FREEZE re-hit; frame 203 is NOT blocked (199 < f && f < 0xcb)
    for (uint32_t fr : { 200u, 201u, 202u }) {
        att.arest = 0; att.successful_attacks = 0;
        vic.frame_id1 = fr; vic.frame_id4 = fr; vic.vrest_of_objects[0] = 0; vic.hp = 500;
        world.process_all_attacks();
        assert(vic.hp == 500);
    }
    att.arest = 0; att.successful_attacks = 0;
    vic.frame_id1 = 203; vic.frame_id4 = 203; vic.vrest_of_objects[0] = 0; vic.hp = 500;
    world.process_all_attacks();
    assert(vic.hp == 475);

    // Dizzy state (16 = STATE_FIRE alias) must NOT spawn broken_weapon smoke puffs in step_battle_frame
    auto app = std::make_unique<app_t>();
    app->set_selected_mode(MODE_VS);
    global_t& aw = app->get_world();
    auto f_dizzy = std::make_unique<file_t>(); f_dizzy->id = DAVIS_DAT; f_dizzy->type = TYPE_CHARACTER;
    f_dizzy->frames[10].state = 16; f_dizzy->frames[10].wait = 5; f_dizzy->frames[10].next = 0;
    f_dizzy->frames[0].state = STATE_STANDING; f_dizzy->frames[0].wait = 5;
    auto f_bw = std::make_unique<file_t>(); f_bw->id = BROKEN_WEAPON_DAT; f_bw->type = TYPE_ATTACK;
    aw.files[0] = f_dizzy.get(); aw.files[1] = f_bw.get();
    object_t* objs = app->get_fighters();
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&objs[i]); aw.objects[i] = &objs[i];
    }
    aw.is_object_exists[0] = 1;
    objs[0].file = f_dizzy.get();
    objs[0].x_velocity = 0.0; objs[0].y_velocity = 0.0; objs[0].z_velocity = 0.0;
    objs[0].frame_id1 = 10; objs[0].frame_id2 = 10; objs[0].frame_id3 = 10; objs[0].wait_counter = 5;
    app->step_battle_frame();
    for (uint32_t s = 20; s < MAX_OBJECTS; ++s) {
        assert(aw.is_object_exists[s] == 0);
    }

    std::cout << "    EFFECT_FREEZE (< 203) & dizzy state 16 no-smoke parity verified!" << std::endl;
}

void test_lfr_parity_combat_regressions()
{
    std::cout << "[+] Testing full-length LFR parity combat regressions (0x00417400 / 0x0042E100)..." << std::endl;

    static bdy_t bdy{};
    bdy.x = 0; bdy.y = 0; bdy.w = 80; bdy.h = 80;

    // 1. apply_struck_projectile_reaction: effect == 2 / 20 -> frame 20; other -> frame 30
    {
        global_t world{};
        auto att_file = std::make_unique<file_t>();
        auto proj_file = std::make_unique<file_t>();
        att_file->id = DAVIS_DAT; att_file->type = TYPE_CHARACTER;
        proj_file->id = DAVIS_BALL_DAT; proj_file->type = TYPE_ATTACK;
        proj_file->frames[0].state = 3000;
        proj_file->frames[0].bdys_size = 1; proj_file->frames[0].bdys = &bdy;
        proj_file->frames[20].state = 3002;
        proj_file->frames[30].state = 3003;

        static itr_t hit_itr{};
        hit_itr.kind = ITR_NORMAL_ATTACK; hit_itr.x = 0; hit_itr.y = 0; hit_itr.w = 80; hit_itr.h = 80;
        hit_itr.effect = 2; // EFFECT_FIRE
        att_file->frames[60].state = STATE_ATTACKING;
        att_file->frames[60].itrs_size = 1; att_file->frames[60].itrs = &hit_itr;

        object_t att, proj;
        object_init(&att); object_init(&proj);
        att.file = att_file.get(); att.frame_id1 = 60; att.frame_id4 = 60; att.x = 100; att.z = 200; att.team = 1;
        proj.file = proj_file.get(); proj.frame_id1 = 0; proj.frame_id4 = 0; proj.x = 100; proj.z = 200; proj.team = 2;
        world.objects[0] = &att; world.is_object_exists[0] = 1;
        world.objects[1] = &proj; world.is_object_exists[1] = 1;
        world.process_all_attacks();
        assert(proj.frame_id1 == 20);

        hit_itr.effect = 20;
        att.arest = 0;
        proj.frame_id1 = 0; proj.frame_id4 = 0; proj.team = 2; proj.vrest_of_objects[0] = 0;
        // EFFECT_FIRE_NO_SOUND (20) is filtered from TYPE_ATTACK in does_attack_success; invoke
        // attack_process directly (e.g. post-ITR_FORCEFIELD conversion) to test apply_struck_projectile_reaction.
        att.injured_of_attack[0] = 1;
        att.itr_of_attack[0] = 0;
        att.successful_attacks = 1;
        world.attack_process(0, 0);
        assert(proj.frame_id1 == 20);

        hit_itr.effect = 0;
        att.arest = 0; att.successful_attacks = 0;
        proj.frame_id1 = 0; proj.frame_id4 = 0; proj.team = 2; proj.vrest_of_objects[0] = 0;
        world.process_all_attacks();
        assert(proj.frame_id1 == 30 && proj.move_counter == 0);
    }

    // 2. FREEZE_BALL_DAT converting DAVIS_BALL_DAT sets file, frame 40, AND move_counter == attacker_id (0x0042f834),
    //    and hitting a frame-40 FREEZE_BALL_DAT does NOT reset attacker to frame 10 (0x0042f13b)
    {
        global_t world{};
        auto ice_file = std::make_unique<file_t>();
        auto dball_file = std::make_unique<file_t>();
        ice_file->id = FREEZE_BALL_DAT; ice_file->type = TYPE_ATTACK;
        dball_file->id = DAVIS_BALL_DAT; dball_file->type = TYPE_ATTACK;

        static itr_t ice_itr{};
        ice_itr.kind = ITR_NORMAL_ATTACK; ice_itr.x = 0; ice_itr.y = 0; ice_itr.w = 80; ice_itr.h = 80;
        ice_itr.effect = EFFECT_FREEZE;
        ice_file->frames[0].state = 3000;
        ice_file->frames[0].itrs_size = 1; ice_file->frames[0].itrs = &ice_itr;
        ice_file->frames[10].dvy = 7;
        ice_file->frames[40].state = 3003;
        ice_file->frames[40].bdys_size = 1; ice_file->frames[40].bdys = &bdy;

        dball_file->frames[0].state = 3000;
        dball_file->frames[0].bdys_size = 1; dball_file->frames[0].bdys = &bdy;

        object_t ice, dball;
        object_init(&ice); object_init(&dball);
        ice.file = ice_file.get(); ice.frame_id1 = 0; ice.frame_id4 = 0; ice.x = 100; ice.z = 200; ice.team = 5;
        dball.file = dball_file.get(); dball.frame_id1 = 0; dball.frame_id4 = 0; dball.x = 100; dball.z = 200; dball.team = 1;
        dball.move_counter = 99;
        world.objects[2] = &ice;   world.is_object_exists[2] = 1;
        world.objects[3] = &dball; world.is_object_exists[3] = 1;
        world.process_all_attacks();
        assert(dball.file == ice_file.get());
        assert(dball.frame_id1 == 40);
        assert(dball.move_counter == 2); // Must be attacker slot 2, NOT untouched!
        assert(ice.frame_id1 == 0);      // Must NOT reset to frame 10

        // Re-hit converted frame-40 FREEZE_BALL_DAT: still must NOT reset attacker to frame 10
        ice.arest = 0; ice.successful_attacks = 0;
        dball.team = 1; dball.vrest_of_objects[2] = 0;
        world.process_all_attacks();
        assert(ice.frame_id1 == 0);
    }

    // 3. apply_plain_hit: state == 3000 hitting TYPE_CHARACTER copies frames[10].dvy into z_velocity
    {
        global_t world{};
        auto ball_file = std::make_unique<file_t>();
        auto vic_file = std::make_unique<file_t>();
        ball_file->id = DAVIS_BALL_DAT; ball_file->type = TYPE_ATTACK;
        ball_file->frames[0].state = 3000;
        ball_file->frames[10].dvy = 5;
        static itr_t b_itr{};
        b_itr.kind = ITR_NORMAL_ATTACK; b_itr.x = 0; b_itr.y = 0; b_itr.w = 80; b_itr.h = 80; b_itr.injury = 10;
        ball_file->frames[0].itrs_size = 1; ball_file->frames[0].itrs = &b_itr;
        vic_file->id = DENNIS_DAT; vic_file->type = TYPE_CHARACTER;
        vic_file->frames[0].bdys_size = 1; vic_file->frames[0].bdys = &bdy;

        object_t ball, vic;
        object_init(&ball); object_init(&vic);
        ball.file = ball_file.get(); ball.frame_id1 = 0; ball.frame_id4 = 0; ball.x = 100; ball.z = 200; ball.team = 1;
        vic.file = vic_file.get(); vic.frame_id1 = 0; vic.frame_id4 = 0; vic.x = 100; vic.z = 200; vic.team = 2;
        world.objects[0] = &ball; world.is_object_exists[0] = 1;
        world.objects[1] = &vic;  world.is_object_exists[1] = 1;
        world.process_all_attacks();
        assert(ball.frame_id1 == 10 && ball.x_velocity == 0.0 && ball.z_velocity == 5.0);
    }

    // 4. does_attack_success: ITR_THROWN (kind 4) succeeds when thrown_injury != 0 even if fall == 0;
    //    ITR_WEAPON_STRENGTH (kind 5) on FREEZE_COLUMN_DAT checks a_frame_id1 % 10 != 0
    {
        global_t world{};
        auto col_file = std::make_unique<file_t>();
        auto char_file = std::make_unique<file_t>();
        col_file->id = FREEZE_COLUMN_DAT; col_file->type = TYPE_ATTACK;
        char_file->id = DAVIS_DAT; char_file->type = TYPE_CHARACTER;
        static itr_t thr_itr{};
        thr_itr.kind = ITR_THROWN; thr_itr.x = 0; thr_itr.y = 0; thr_itr.w = 80; thr_itr.h = 80; thr_itr.fall = 0;
        char_file->frames[180].state = STATE_FALLING;
        char_file->frames[180].itrs_size = 1; char_file->frames[180].itrs = &thr_itr;
        char_file->frames[0].bdys_size = 1; char_file->frames[0].bdys = &bdy;

        object_t thr, vic;
        object_init(&thr); object_init(&vic);
        thr.file = char_file.get(); thr.frame_id1 = 180; thr.frame_id4 = 180; thr.x = 100; thr.z = 200; thr.team = 1;
        thr.thrown_injury = 40;
        vic.file = char_file.get(); vic.frame_id1 = 0; vic.frame_id4 = 0; vic.x = 100; vic.z = 200; vic.team = 2;
        world.objects[0] = &thr; world.is_object_exists[0] = 1;
        world.objects[1] = &vic; world.is_object_exists[1] = 1;
        world.does_attack_success(0, 1, 0);
        assert(thr.successful_attacks == 1);

        static itr_t ws_itr{};
        ws_itr.kind = ITR_WEAPON_STRENGTH; ws_itr.x = 0; ws_itr.y = 0; ws_itr.w = 80; ws_itr.h = 80;
        col_file->frames[10].itrs_size = 1; col_file->frames[10].itrs = &ws_itr;
        col_file->frames[11].itrs_size = 1; col_file->frames[11].itrs = &ws_itr;
        col_file->frames[15].bdys_size = 1; col_file->frames[15].bdys = &bdy;
        object_t holder, a_col, i_col;
        object_init(&holder); object_init(&a_col); object_init(&i_col);
        holder.file = char_file.get(); holder.team = 1;
        a_col.file = col_file.get(); a_col.holder_id = 2; a_col.weapon_type = -1; a_col.x = 100; a_col.z = 200; a_col.team = 1;
        i_col.file = col_file.get(); i_col.frame_id1 = 15; i_col.frame_id4 = 15; i_col.x = 100; i_col.z = 200; i_col.team = 1;
        world.objects[2] = &holder; world.is_object_exists[2] = 1;
        world.objects[3] = &a_col;  world.is_object_exists[3] = 1;
        world.objects[4] = &i_col;  world.is_object_exists[4] = 1;
        a_col.frame_id1 = 10; a_col.frame_id4 = 10; // % 10 == 0 -> allowed
        world.does_attack_success(3, 4, 0);
        assert(a_col.successful_attacks == 1);
        a_col.successful_attacks = 0;
        a_col.frame_id1 = 11; a_col.frame_id4 = 11; // % 10 != 0 -> blocked
        world.does_attack_success(3, 4, 0);
        assert(a_col.successful_attacks == 0);
    }

    // 5. apply_catch_grab uses attacker->file->frames[v_act].centerx (0x004312d0)
    {
        global_t world{};
        auto c_file = std::make_unique<file_t>();
        auto v_file = std::make_unique<file_t>();
        c_file->id = DAVIS_DAT; c_file->type = TYPE_CHARACTER;
        v_file->id = DENNIS_DAT; v_file->type = TYPE_CHARACTER;
        static itr_t c_itr{};
        c_itr.kind = ITR_CATCH; c_itr.x = 0; c_itr.y = 0; c_itr.w = 80; c_itr.h = 80;
        c_itr.catching_act_1 = 120; c_itr.caught_act_1 = 130;
        c_file->frames[10].itrs_size = 1; c_file->frames[10].itrs = &c_itr;
        c_file->frames[120].centerx = 40; c_file->frames[120].cpoint.x = 60;
        c_file->frames[130].centerx = 50; // attacker's frames[v_act].centerx
        v_file->frames[0].bdys_size = 1; v_file->frames[0].bdys = &bdy;
        v_file->frames[130].centerx = 10; // different from attacker's
        v_file->frames[130].cpoint.x = 20;

        object_t att, vic;
        object_init(&att); object_init(&vic);
        att.file = c_file.get(); att.frame_id1 = 10; att.frame_id4 = 10; att.x = 100; att.z = 200; att.team = 1;
        vic.file = v_file.get(); vic.frame_id1 = 0; vic.frame_id4 = 0; vic.x = 120; vic.z = 200; vic.team = 2;
        world.objects[0] = &att; world.is_object_exists[0] = 1;
        world.objects[1] = &vic; world.is_object_exists[1] = 1;
        world.process_all_attacks();
        // (100 - 40 - 50) + 20 + 60 = 90; half_shift = (120 - 90) * 0.5 = 15 -> vic=105, att=115
        assert(vic.x == 105 && att.x == 115);
    }

    // 6. apply_defended_hit: state == 2000 heavy weapon slows by / 2.5 when moving toward defender
    {
        global_t world{};
        auto h_file = std::make_unique<file_t>();
        auto v_file = std::make_unique<file_t>();
        h_file->id = STONE_DAT; h_file->type = TYPE_HEAVY_WEAPON;
        static itr_t h_itr{};
        h_itr.kind = ITR_NORMAL_ATTACK; h_itr.x = 0; h_itr.y = 0; h_itr.w = 80; h_itr.h = 80;
        h_itr.injury = 30; h_itr.bdefend = 10; h_itr.dvx = 5;
        h_file->frames[10].state = 2000;
        h_file->frames[10].itrs_size = 1; h_file->frames[10].itrs = &h_itr;
        v_file->id = DENNIS_DAT; v_file->type = TYPE_CHARACTER;
        v_file->frames[110].state = STATE_DEFEND;
        v_file->frames[110].bdys_size = 1; v_file->frames[110].bdys = &bdy;

        object_t hvy, vic;
        object_init(&hvy); object_init(&vic);
        hvy.file = h_file.get(); hvy.frame_id1 = 10; hvy.frame_id4 = 10; hvy.x = 100; hvy.z = 200; hvy.team = 1;
        hvy.x_velocity = 10.0; hvy.z_velocity = 5.0;
        vic.file = v_file.get(); vic.frame_id1 = 110; vic.frame_id4 = 110; vic.x = 120; vic.z = 200; vic.facing = FACING_LEFT; vic.team = 2;
        world.objects[0] = &hvy; world.is_object_exists[0] = 1;
        world.objects[1] = &vic; world.is_object_exists[1] = 1;
        world.process_all_attacks();
        assert(hvy.x_velocity == 4.0 && hvy.z_velocity == 2.0);
    }

    std::cout << "    All full-length LFR parity combat regressions verified!" << std::endl;
}

void test_criminal_rescue_and_opoint_aim_regressions()
{
    std::cout << "[+] Testing 0x00417400 criminal hostage weapon_type & 0x0041bc90 opoint U+D z_velocity..." << std::endl;

    static bdy_t bdy{};
    bdy.kind = 1000; bdy.x = 0; bdy.y = 0; bdy.w = 80; bdy.h = 80;
    static itr_t hit_itr{};
    hit_itr.kind = ITR_NORMAL_ATTACK; hit_itr.x = 0; hit_itr.y = 0; hit_itr.w = 80; hit_itr.h = 80;
    hit_itr.injury = 10; hit_itr.fall = 20;

    // 1. Team-5 enemy holding a weapon (weapon_type > 0) with holder_id == 0 must NOT rescue criminal.dat
    {
        global_t world{};
        auto f_enemy = std::make_unique<file_t>(); f_enemy->id = BANDIT_DAT; f_enemy->type = TYPE_CHARACTER;
        f_enemy->frames[60].state = STATE_ATTACKING;
        f_enemy->frames[60].itrs_size = 1; f_enemy->frames[60].itrs = &hit_itr;
        auto f_player = std::make_unique<file_t>(); f_player->id = DAVIS_DAT; f_player->type = TYPE_CHARACTER;
        auto f_wpn = std::make_unique<file_t>(); f_wpn->id = STICK_DAT; f_wpn->type = TYPE_LIGHT_WEAPON;
        f_wpn->frames[10].itrs_size = 1; f_wpn->frames[10].itrs = &hit_itr;
        auto f_crim = std::make_unique<file_t>(); f_crim->id = CRIMINAL_DAT; f_crim->type = TYPE_CRIMINAL;
        f_crim->frames[0].bdys_size = 1; f_crim->frames[0].bdys = &bdy;

        object_t player0, enemy, wpn, crim;
        object_init(&player0); object_init(&enemy); object_init(&wpn); object_init(&crim);
        player0.file = f_player.get(); player0.team = 1;
        enemy.file = f_enemy.get(); enemy.team = 5; enemy.weapon_type = 1; enemy.holder_id = 0;
        enemy.frame_id1 = 60; enemy.frame_id4 = 60; enemy.x = 100; enemy.z = 200;
        wpn.file = f_wpn.get(); wpn.team = 0; wpn.weapon_type = -1; wpn.holder_id = 0;
        wpn.frame_id1 = 10; wpn.frame_id4 = 10; wpn.x = 100; wpn.z = 200;
        crim.file = f_crim.get(); crim.team = 5;
        crim.frame_id1 = 0; crim.frame_id4 = 0; crim.x = 100; crim.z = 200;

        world.objects[0] = &player0; world.is_object_exists[0] = 1;
        world.objects[1] = &enemy;   world.is_object_exists[1] = 1;
        world.objects[2] = &wpn;     world.is_object_exists[2] = 1;
        world.objects[3] = &crim;    world.is_object_exists[3] = 1;

        // weapon_type > 0 on team-5 character must NOT resolve holder_id=0 (player) as rescuer
        world.does_attack_success(1, 3, 1);
        assert(enemy.successful_attacks == 0);

        // weapon_type < 0 held weapon resolves holder_id=0 (team 1 player) and MAY rescue
        world.does_attack_success(2, 3, 1);
        assert(wpn.successful_attacks == 1);
    }

    // 2. opoint projectile aiming: holding both click_up and click_down keeps z_velocity == 0.0
    {
        auto app = std::make_unique<app_t>();
        app->set_selected_mode(MODE_VS);
        global_t& world = app->get_world();
        object_t* objs = app->get_fighters();
        for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
            object_init(&objs[i]);
            world.objects[i] = &objs[i];
        }
        auto f_hero = std::make_unique<file_t>(); f_hero->id = DAVIS_DAT; f_hero->type = TYPE_CHARACTER;
        f_hero->frames[10].state = STATE_ATTACKING;
        f_hero->frames[10].wait = 5;
        f_hero->frames[10].next = 10;
        f_hero->frames[10].opoint.kind = 1;
        f_hero->frames[10].opoint.oid = DAVIS_BALL_DAT;
        f_hero->frames[10].opoint.action = 0;
        f_hero->frames[10].opoint.dvx = 9;
        auto f_ball = std::make_unique<file_t>(); f_ball->id = DAVIS_BALL_DAT; f_ball->type = TYPE_ATTACK;
        f_ball->frames[0].state = 3000;
        f_ball->frames[0].wait = 5;
        world.files[0] = f_hero.get();
        world.files[1] = f_ball.get();

        world.is_object_exists[0] = 1;
        objs[0].file = f_hero.get();
        objs[0].team = 1;
        objs[0].frame_id1 = 10;
        objs[0].frame_id2 = 10;
        objs[0].wait_counter = 5;
        objs[0].x = 100; objs[0].z = 200;
        objs[0].x_position = 100.0; objs[0].z_position = 200.0;
        objs[0].x_velocity = 0.0; objs[0].y_velocity = 0.0; objs[0].z_velocity = 0.0;
        objs[0].click_up = 1;
        objs[0].click_down = 1;

        app->step_battle_frame();

        bool found_ball = false;
        for (uint32_t s = 20; s < MAX_OBJECTS; ++s) {
            if (world.is_object_exists[s] && world.objects[s]->file == f_ball.get()) {
                assert(world.objects[s]->z_velocity == 0.0);
                found_ball = true;
                break;
            }
        }
        assert(found_ball);
    }

    std::cout << "    0x00417400 criminal rescue & 0x0041bc90 opoint U+D z_velocity verified!" << std::endl;
}

int main(int argc, char* argv[])
{
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Combat Engine & Action Dispatcher Tests ===" << std::endl;
    test_app_ctor_poisoned_memory();
    test_attack_damage_and_flinch();
    test_knockdown_fall_state();
    test_projectile_spawning();
    test_defend_and_armor();
    test_weapon_strength_pickup_and_catch_itrs();
    test_special_itrs_and_criminal_rescue();
    test_master_battle_frame_loop();
    test_freeze_frame_bounds_and_dizzy_no_smoke();
    test_lfr_parity_combat_regressions();
    test_criminal_rescue_and_opoint_aim_regressions();
    std::cout << "[SUCCESS] All Combat Engine & Action Dispatcher tests passed with 100% precision!" << std::endl;
    return 0;
}
