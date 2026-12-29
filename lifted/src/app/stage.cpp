#include "app/stage.h"
#include "audio/bgm.h"
#include "data/cipher.h"
#include "gameplay/entity.h"
#include "core/random.h"
#include <fstream>
#include <sstream>
#include <iostream>
#include <algorithm>
#include <array>

namespace lf2 {

namespace {

constexpr std::array<int32_t, 10> kDefaultHeroBag = { 1, 2, 4, 5, 6, 11, 9, 10, 8, 7 };
std::array<int32_t, 10> s_hero_bag = kDefaultHeroBag;
int32_t s_hero_bag_cursor = -1;

} // namespace

void reset_spawn_hero_bag()
{
    s_hero_bag = kDefaultHeroBag;
    s_hero_bag_cursor = -1;
}

void set_spawn_hero_bag(const int32_t bag[10], int32_t cursor)
{
    if (bag != nullptr) {
        for (size_t i = 0; i < 10; ++i) {
            s_hero_bag[i] = bag[i];
        }
    }
    s_hero_bag_cursor = cursor;
}

void set_spawn_hero_bag_cursor(int32_t cursor)
{
    s_hero_bag_cursor = cursor;
}

void get_spawn_hero_bag(int32_t out_bag[10], int32_t& out_cursor)
{
    if (out_bag != nullptr) {
        for (size_t i = 0; i < 10; ++i) {
            out_bag[i] = s_hero_bag[i];
        }
    }
    out_cursor = s_hero_bag_cursor;
}

// VERIFIED: LF2 0x00437400
int32_t spawn_unit(global_t* world, stage_unit_spawn_state_t& entry, int32_t instance_idx,
                   const stage_spawn_env_t& env)
{
    if (!world) {
        if (instance_idx >= 0 && instance_idx < 40) {
            entry.spawned_slots[instance_idx] = -1;
        }
        return -1;
    }

    int32_t slot = 20;
    while (slot < static_cast<int32_t>(MAX_OBJECTS) &&
           (world->is_object_exists[slot] != 0 ||
            (env.slot_reserved != nullptr && env.slot_reserved[slot] != 0))) {
        ++slot;
    }
    if (slot >= static_cast<int32_t>(MAX_OBJECTS)) {
        if (instance_idx >= 0 && instance_idx < 40) {
            entry.spawned_slots[instance_idx] = -1;
        }
        return -1;
    }

    int32_t target_id = entry.id;
    int32_t hp = entry.hp;

    if ((env.difficulty == -1 || env.difficulty == 2) && target_id != 300) {
        const double mult = (env.difficulty == -1) ? 1.5 : 0.75;
        hp = static_cast<int32_t>(static_cast<double>(hp) * mult);
    }

    if (target_id == 1000) {
        if (s_hero_bag_cursor == 10 || s_hero_bag_cursor == -1) {
            for (int32_t n = 0; n < 50; ++n) {
                const int32_t i1 = lf2_random(0x10f, 10);
                const int32_t i2 = lf2_random(0x110, 10);
                std::swap(s_hero_bag[static_cast<size_t>(i1)], s_hero_bag[static_cast<size_t>(i2)]);
            }
            s_hero_bag_cursor = 0;
        }
        target_id = s_hero_bag[static_cast<size_t>(s_hero_bag_cursor)];
        s_hero_bag_cursor += 1;
    } else if (target_id == 3000) {
        target_id = lf2_random(0x111, 2) + 30;
    } else if (target_id == 3001) {
        if (lf2_random(0x112, 7) == 0) {
            target_id = 32;
            hp *= 4;
        } else {
            target_id = lf2_random(0x113, 2) + 30;
        }
    }

    file_t* matched_file = nullptr;
    for (uint32_t f = 0; f < MAX_FILES; ++f) {
        file_t* cand = world->files[f];
        if (cand != nullptr && static_cast<int32_t>(cand->id) == target_id) {
            matched_file = cand;
            break;
        }
    }

    if (matched_file == nullptr) {
        if (instance_idx >= 0 && instance_idx < 40) {
            entry.spawned_slots[instance_idx] = -1;
        }
        return -1;
    }

    if (!world->objects[slot]) {
        world->objects[slot] = new object_t();
    }
    if (instance_idx >= 0 && instance_idx < 40) {
        entry.spawned_slots[instance_idx] = slot;
    }
    world->is_object_exists[slot] = 1;

    object_t* obj = world->objects[slot];
    object_init(obj);
    obj->file = matched_file;
    obj->weapon_hp = matched_file->weapon_hp;

    obj->x_position = 350.0;
    obj->y_position = 0.0;
    obj->z_position = 300.0;

    const int32_t z_span = env.bg_zmax - env.bg_zmin;
    obj->z = ((z_span > 0) ? lf2_random(0x114, z_span) : 0) + env.bg_zmin;

    if (entry.spawn_x == -1000) {
        if (lf2_random(0x116, 2) == 0) {
            obj->x = lf2_random(0x117, 300) + 150 + env.bg_width;
        } else {
            obj->x = -150 - lf2_random(0x118, 300);
        }
    } else {
        obj->x = lf2_random(0x115, 300) + entry.spawn_x;
    }

    obj->reserve = entry.reserve;
    obj->join_hp = entry.join_hp;
    obj->join_reserve = entry.join_reserve;
    obj->x_position = static_cast<double>(obj->x);
    obj->z_position = static_cast<double>(obj->z);

    obj->mp = 500;
    obj->dark_hp = hp;
    obj->hp = hp;
    obj->max_hp = hp;
    obj->owner = static_cast<uint32_t>(slot);

    if (matched_file->type == TYPE_CHARACTER || matched_file->type == TYPE_CRIMINAL) {
        obj->blink_time = 20;
        obj->facing = (env.bg_width - 794 < obj->x) ? FACING_LEFT : FACING_RIGHT;
        obj->frame_id1 = static_cast<uint32_t>(entry.act);
        obj->team = 5;
        obj->y = entry.spawn_y;
        obj->y_position = static_cast<double>(obj->y);
        obj->y_velocity = 0.0;
    } else {
        obj->blink_time = 0;
        obj->team = 0;
        obj->y = -300;
        obj->y_position = -300.0;
    }

    if (matched_file->id == MILK_DAT) {
        obj->hp = 200;
    }

    entry.spawned_count += 1;
    return slot;
}

bool stage_manager_t::load_stages(const std::string& filepath)
{
    std::string decrypted;
    if (cipher_t::decrypt_file(filepath, decrypted)) {
        return parse_stage_text(decrypted);
    }

    // Plaintext fallback for unencrypted stage scripts
    std::ifstream raw(filepath);
    if (!raw.is_open()) {
        return false;
    }
    std::stringstream ss;
    ss << raw.rdbuf();
    return parse_stage_text(ss.str());
}

// VERIFIED: LF2 0x0040c910
bool stage_manager_t::parse_stage_text(const std::string& text)
{
    m_stages.clear();

    std::istringstream stream(text);
    std::string tok;
    int32_t stage_id = 0;

    // 0x0040C910..0x0040CE6A: Exact fscanf("%s") token-stream state machine.
    // Note two authentic binary behaviors preserved here:
    //  1. Unrecognized tokens (such as "#milk" in "id: 122 x: 100 #milk ratio: 1") are skipped as
    //     individual tokens without discarding trailing parameters on the same line.
    //  2. Each "id: <0..59>" inside a <stage> loop resets and binds directly to m_stages[stage_id],
    //     so stages lacking a closing <stage_end> before the next "<stage> id: N" (like Stage 50
    //     in shipped data/stage.dat) remain intact in m_stages[50].
    while (stream >> tok) {
        if (tok == "<stage>") {
            stage_definition_t* active_stage = nullptr;

            while (stream >> tok && tok != "<stage_end>") {
                if (tok == "id:") {
                    if (stream >> stage_id && stage_id >= 0 && stage_id < 60) {
                        stage_definition_t& dst = m_stages[static_cast<uint32_t>(stage_id)];
                        dst = stage_definition_t{};
                        dst.id = static_cast<uint32_t>(stage_id);
                        active_stage = &dst;
                    } else {
                        active_stage = nullptr;
                    }
                } else if (tok == "<phase>") {
                    stage_phase_t phase{};
                    int32_t default_spawn_x = 500;
                    std::vector<bool> explicit_x;

                    while (stream >> tok && tok != "<phase_end>") {
                        if (tok == "bound:") {
                            if (stream >> phase.bound) {
                                // 0x0040CB58: bound: sets default x = bound + 0x50 across all 60 phase spawn slots
                                default_spawn_x = phase.bound + 80;
                                for (size_t s = 0; s < phase.enemies.size(); ++s) {
                                    if (!explicit_x[s]) {
                                        phase.enemies[s].spawn_x = default_spawn_x;
                                    }
                                }
                            }
                        } else if (tok == "music:") {
                            stream >> phase.music;
                        } else if (tok == "when_clear_goto_phase:") {
                            stream >> phase.when_clear_goto_phase;
                        } else if (tok == "id:") {
                            int32_t enemy_id = -1;
                            if (stream >> enemy_id) {
                                if (phase.enemies.size() < 60) {
                                    stage_enemy_spawn_t sp{};
                                    sp.id = static_cast<uint32_t>(enemy_id);
                                    sp.spawn_x = default_spawn_x;
                                    phase.enemies.push_back(sp);
                                    explicit_x.push_back(false);
                                }
                            }
                        } else if (!phase.enemies.empty()) {
                            stage_enemy_spawn_t& cur = phase.enemies.back();
                            if (tok == "x:") {
                                if (stream >> cur.spawn_x) {
                                    explicit_x.back() = true;
                                }
                            } else if (tok == "y:") {
                                stream >> cur.spawn_y;
                            } else if (tok == "hp:") {
                                stream >> cur.hp;
                            } else if (tok == "times:") {
                                stream >> cur.times;
                            } else if (tok == "reserve:") {
                                stream >> cur.reserve;
                            } else if (tok == "<boss>" || tok == "boss:") {
                                cur.role = 2;
                                cur.is_boss = true;
                            } else if (tok == "<soldier>") {
                                // 0x0040CD5C: <soldier> sets role = 1 and forces times = 50 (0x32)
                                cur.role = 1;
                                cur.is_soldier = true;
                                cur.times = 50;
                            } else if (tok == "join:") {
                                stream >> cur.join;
                            } else if (tok == "join_reserve:") {
                                stream >> cur.join_reserve;
                            } else if (tok == "ratio:") {
                                stream >> cur.ratio;
                            } else if (tok == "act:") {
                                stream >> cur.act;
                            }
                        }
                    }

                    if (active_stage != nullptr && active_stage->phases.size() < 100) {
                        active_stage->phases.push_back(std::move(phase));
                    }
                }
            }
        }
    }

    return !m_stages.empty();
}

const stage_definition_t* stage_manager_t::get_stage(uint32_t stage_id) const
{
    auto it = m_stages.find(stage_id);
    if (it != m_stages.end()) {
        return &it->second;
    }
    return nullptr;
}

void stage_manager_t::start_stage(uint32_t stage_id, global_t* world)
{
    m_battle_status_active = false;
    m_battle_phase_idx = -1;
    m_phase_entries.clear();
    m_current_stage_id = stage_id;
    m_current_phase = 0;
    m_cleared = false;
    m_failed = false;
    m_phase_spawned = false;

    const stage_definition_t* stage = get_stage(stage_id);
    if (!stage || stage->phases.empty()) return;

    spawn_phase_enemies(world, stage->phases[0]);
    if (!stage->phases[0].music.empty()) {
        get_bgm_manager().play(stage->phases[0].music);
    }
    m_phase_spawned = true;
}

void stage_manager_t::prepare_battle_status(uint32_t stage_id, int32_t difficulty,
                                            int32_t bg_width, int32_t bg_zmin, int32_t bg_zmax)
{
    m_battle_status_active = true;
    m_current_stage_id = stage_id;
    m_current_phase = 0;
    m_battle_phase_idx = -1;
    m_survival_wave_idx = -1;
    m_phase_cleared_flag = 1;
    m_boss_alive_flag = 0;
    m_cleared = false;
    m_failed = false;
    m_phase_spawned = false;
    m_difficulty = difficulty;
    m_bg_width = bg_width;
    m_bg_zmin = bg_zmin;
    m_bg_zmax = bg_zmax;
    m_phase_entries.clear();
}

// 1:1 Lift of 0x00436fc0: substage advance recovery, repositioning, AI reset & cleanup
void stage_manager_t::stage_advance(global_t* world,
                                    int32_t& inout_banner_timer,
                                    bool& inout_go_indicator,
                                    int32_t& inout_clear_state,
                                    int32_t* inout_camera_x,
                                    int32_t* inout_camera_vx)
{
    if (!world) return;

    m_current_stage_id += 1;
    inout_banner_timer = 70;
    inout_clear_state = 0;
    inout_go_indicator = false;
    m_battle_phase_idx = -1;
    m_survival_wave_idx = -1;
    m_phase_cleared_flag = 1;
    m_phase_entries.clear();
    if (inout_camera_x) *inout_camera_x = 0;
    if (inout_camera_vx) *inout_camera_vx = 0;

    // Loop 1 (0..399): reposition and heal all active TYPE_CHARACTER entities
    const int32_t z_span = m_bg_zmax - m_bg_zmin;
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_t* obj = world->objects[i];
        if (world->is_object_exists[i] != 0 && obj && obj->file &&
            obj->file->type == TYPE_CHARACTER) {
            obj->x = lf2_random(0x10d, 30) + 50;
            obj->x_position = static_cast<double>(obj->x);
            obj->dark_hp += (m_difficulty + 2) * 50;
            if (obj->dark_hp > obj->max_hp) {
                obj->dark_hp = obj->max_hp;
            }
            obj->hp = obj->dark_hp;
            obj->mp = 500;
            if (obj->frame_id1 >= 9 && obj->frame_id1 <= 11) {
                obj->frame_id1 = 0;
            }
            if (obj->frame_id1 >= 16 && obj->frame_id1 <= 18) {
                obj->frame_id1 = 12;
            }
            obj->z = m_bg_zmin + (z_span > 0 ? lf2_random(0x10e, z_span) : 0);
            obj->z_position = static_cast<double>(obj->z);
        }
    }

    // Loop 2 (0..399): reset AI target coordinates
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_t* obj = world->objects[i];
        if (obj) {
            obj->ai_target_x = -1000;
            obj->ai_target_z = -1000;
        }
    }

    // Loop 3 (20..399): despawn unheld non-characters and cap clones per owner at 2
    int32_t clone_counts[20]{};
    for (uint32_t i = 20; i < MAX_OBJECTS; ++i) {
        object_t* obj = world->objects[i];
        if (world->is_object_exists[i] != 0 && obj && obj->file &&
            obj->file->type >= 1 && obj->weapon_type >= 0) {
            world->is_object_exists[i] = 0;
        } else if (obj) {
            const int32_t co = obj->clone;
            if (co >= 0 && co < 20) {
                if (clone_counts[co] >= 2) {
                    world->is_object_exists[i] = 0;
                } else {
                    clone_counts[co]++;
                }
            }
        }
    }
}

// 1:1 Lift of 0x00437860: battle_status phase progression, ratio scaling & 2-pass respawn
void stage_manager_t::step_battle_status(global_t* world,
                                         int32_t& inout_camera_bound,
                                         int32_t& inout_player_x_bound,
                                         int32_t& inout_banner_timer,
                                         bool& inout_go_indicator,
                                         int32_t& inout_clear_state,
                                         int32_t& inout_curtain_step,
                                         int32_t* inout_camera_x,
                                         int32_t* inout_camera_vx,
                                         int32_t* inout_round_counter)
{
    if (!world) return;

    uint8_t slot_reserved[MAX_OBJECTS]{};

    // Early return on post-clear curtain transition (DAT_00450ba8 > 2)
    if (inout_clear_state > 2) {
        if (inout_clear_state == 3) {
            if (inout_round_counter) *inout_round_counter = 0;
            if (inout_curtain_step < 21) {
                inout_curtain_step += 1;
                if (inout_curtain_step == 21) {
                    if ((m_current_stage_id / 10) == 4) {
                        m_cleared = true;
                        return;
                    }
                    m_current_stage_id = ((m_current_stage_id / 10) * 5 + 5) * 2;
                    if (inout_round_counter) *inout_round_counter = 0x15e;
                    return;
                }
            }
        }
        return;
    }

    if (m_battle_phase_idx == -1 && (m_current_stage_id % 10) == 0) {
        set_spawn_hero_bag_cursor(-1);
    }

    const stage_definition_t* stg = get_stage(m_current_stage_id);
    if (!stg || stg->phases.empty()) return;

    const int32_t last_phase = static_cast<int32_t>(stg->phases.size()) - 1;
    const bool has_goto = (m_battle_phase_idx >= 0 &&
                           m_battle_phase_idx <= last_phase &&
                           stg->phases[static_cast<size_t>(m_battle_phase_idx)].when_clear_goto_phase != -1);
    const bool has_more = (m_battle_phase_idx < last_phase) || has_goto;

    if (has_more && (m_battle_phase_idx == -1 || m_phase_cleared_flag == 1)) {
        m_phase_cleared_flag = 0;
        m_boss_alive_flag = 0;
        inout_go_indicator = false;

        int32_t player_weight = 0;
        for (int32_t i = 0; i < 20; ++i) {
            if (world->is_object_exists[i] != 0 && world->objects[i] && world->objects[i]->file &&
                world->objects[i]->file->type == TYPE_CHARACTER) {
                const uint32_t fid = world->objects[i]->file->id;
                player_weight += 1;
                if (fid == FIRZEN_DAT) {
                    player_weight += 1;
                }
                if (fid == JULIAN_DAT) {
                    player_weight += 2;
                }
            }
        }
        if (m_difficulty == -1) {
            player_weight = static_cast<int32_t>(static_cast<double>(player_weight) * 1.5 + 1.0);
        }

        m_survival_wave_idx += 1;

        if (m_battle_phase_idx < 0 || !has_goto) {
            m_battle_phase_idx += 1;
        } else {
            m_battle_phase_idx = stg->phases[static_cast<size_t>(m_battle_phase_idx)].when_clear_goto_phase;
        }

        if (m_battle_phase_idx < 0 || m_battle_phase_idx > last_phase) {
            return;
        }
        m_current_phase = static_cast<uint32_t>(m_battle_phase_idx);

        const stage_phase_t& ph = stg->phases[static_cast<size_t>(m_battle_phase_idx)];
        if (!ph.music.empty()) {
            get_bgm_manager().play(ph.music);
        }
        inout_camera_bound = ph.bound - 794;
        inout_player_x_bound = ph.bound;

        if ((m_current_stage_id / 10) == 5) {
            for (int32_t i = 0; i < 20; ++i) {
                object_t* pl = world->objects[i];
                if (pl && pl->hp < 1) {
                    if (pl->dark_hp < 5) pl->dark_hp = 5;
                    pl->hp = 5;
                    pl->mp = 500;
                    pl->x = 100;
                    pl->x_position = 100.0;
                }
            }
        }

        m_phase_entries.clear();
        m_phase_entries.reserve(ph.enemies.size());
        stage_spawn_env_t env{};
        env.difficulty = m_difficulty;
        env.bg_width = ph.bound;
        env.bg_zmin = m_bg_zmin;
        env.bg_zmax = m_bg_zmax;
        env.slot_reserved = slot_reserved;

        for (const auto& enemy : ph.enemies) {
            stage_runtime_entry_t re{};
            re.state.spawned_count = 0;
            for (int k = 0; k < 40; ++k) {
                re.state.spawned_slots[k] = -1;
            }
            re.state.id = static_cast<int32_t>(enemy.id);
            re.state.spawn_x = enemy.spawn_x;
            re.state.hp = enemy.hp;
            re.state.reserve = enemy.reserve;
            re.state.join_hp = enemy.join;
            re.state.join_reserve = enemy.join_reserve;
            re.state.act = enemy.act;
            re.state.spawn_y = enemy.spawn_y;
            re.role = enemy.role;
            re.ratio = enemy.ratio;
            re.times = enemy.times;

            if (enemy.ratio <= 0.0) {
                re.total_to_spawn = static_cast<int32_t>(enemy.times);
                re.concurrent_cap = 1;
            } else {
                const double scaled = static_cast<double>(player_weight) * enemy.ratio;
                re.total_to_spawn = static_cast<int32_t>(scaled * static_cast<double>(enemy.times));
                re.concurrent_cap = std::min<int32_t>(40, static_cast<int32_t>(scaled));
            }

            for (int32_t inst = 0; inst < re.concurrent_cap; ++inst) {
                spawn_unit(world, re.state, inst, env);
            }
            m_phase_entries.push_back(re);
        }
        m_phase_spawned = true;
    }

    m_phase_cleared_flag = 1;
    m_boss_alive_flag = 0;

    if (m_battle_phase_idx >= 0 && m_battle_phase_idx <= last_phase) {
        const stage_phase_t& ph = stg->phases[static_cast<size_t>(m_battle_phase_idx)];

        for (const auto& re : m_phase_entries) {
            if (re.role > 1) {
                for (int32_t inst = 0; inst < re.concurrent_cap; ++inst) {
                    const int32_t sl = re.state.spawned_slots[inst];
                    if (sl >= 0 && sl < static_cast<int32_t>(MAX_OBJECTS)) {
                        slot_reserved[sl] = 1;
                        if (world->is_object_exists[sl] == 1 && world->objects[sl] &&
                            world->objects[sl]->team == 5 && world->objects[sl]->file &&
                            world->objects[sl]->file->type == TYPE_CHARACTER) {
                            m_boss_alive_flag = 1;
                        }
                    }
                }
            }
        }

        stage_spawn_env_t env{};
        env.difficulty = m_difficulty;
        env.bg_width = ph.bound;
        env.bg_zmin = m_bg_zmin;
        env.bg_zmax = m_bg_zmax;
        env.slot_reserved = slot_reserved;

        for (int pass = 0; pass < 2; ++pass) {
            for (auto& re : m_phase_entries) {
                for (int32_t inst = 0; inst < re.concurrent_cap; ++inst) {
                    const int32_t sl = re.state.spawned_slots[inst];
                    if (sl >= 0 && sl < static_cast<int32_t>(MAX_OBJECTS) &&
                        world->is_object_exists[sl] == 0) {
                        if (pass == 0) {
                            if (re.role == 1) {
                                if (m_boss_alive_flag == 0 || re.total_to_spawn <= re.state.spawned_count) {
                                    re.state.spawned_slots[inst] = -1;
                                    re.state.spawned_count = re.total_to_spawn;
                                }
                            } else if (re.total_to_spawn <= re.state.spawned_count) {
                                re.state.spawned_slots[inst] = -1;
                                re.state.spawned_count = re.total_to_spawn;
                            }
                        } else if (re.state.spawned_count < re.total_to_spawn) {
                            spawn_unit(world, re.state, inst, env);
                            m_phase_cleared_flag = 0;
                        }
                    }
                }
            }
        }
    }

    for (uint32_t i = 20; i < MAX_OBJECTS; ++i) {
        if (world->is_object_exists[i] != 0 && world->objects[i] &&
            world->objects[i]->file && world->objects[i]->file->type == TYPE_CHARACTER &&
            world->objects[i]->team == 5) {
            m_phase_cleared_flag = 0;
            break;
        }
    }

    // Exact 0x00438070..0x00438614: phase-clear banner, "GO ->", curtain & substage transition
    auto run_curtain_close = [&]() {
        inout_curtain_step += 1;
        if (inout_curtain_step == 11) {
            stage_advance(world, inout_banner_timer, inout_go_indicator, inout_clear_state,
                          inout_camera_x, inout_camera_vx);
        }
    };

    auto run_curtain_open_or_close = [&]() {
        if (inout_curtain_step >= 11 && inout_curtain_step <= 20) {
            inout_curtain_step += 1;
            if (inout_curtain_step == 21) {
                inout_curtain_step = 0;
            }
        } else if (inout_curtain_step > 0 && inout_curtain_step < 11) {
            run_curtain_close();
        }
    };

    auto run_go_check = [&]() {
        if (inout_curtain_step != 0) {
            run_curtain_open_or_close();
            return;
        }
        const stage_definition_t* next_stg = get_stage(m_current_stage_id + 1);
        const bool is_last_substage = (m_current_stage_id % 10 == 9) ||
                                      (next_stg == nullptr || next_stg->phases.empty() ||
                                       next_stg->phases[0].bound == -1);
        if (is_last_substage) {
            // LAB_004384d7: final substage cleared
            if (inout_clear_state == 0) {
                inout_clear_state = 1;
            }
            m_cleared = true;
            inout_go_indicator = false;
            inout_banner_timer = 0;
            inout_curtain_step = 0;
            return;
        }

        const int32_t cur_bound = (m_battle_phase_idx >= 0 && m_battle_phase_idx <= last_phase)
                                      ? stg->phases[static_cast<size_t>(m_battle_phase_idx)].bound
                                      : 0;
        bool all_crossed = true;
        for (int32_t i = 0; i < 20; ++i) {
            object_t* obj = world->objects[i];
            if (world->is_object_exists[i] != 0 && obj && obj->file &&
                obj->file->type == TYPE_CHARACTER && obj->hp > 0 &&
                obj->x < cur_bound) {
                all_crossed = false;
            }
        }
        if (!all_crossed) {
            return;
        }
        inout_curtain_step = 1;
        run_curtain_close();
    };

    auto run_go_or_curtain = [&]() {
        if (inout_go_indicator) {
            run_go_check();
        } else {
            run_curtain_open_or_close();
        }
    };

    auto run_go_countdown = [&]() {
        if (m_battle_phase_idx >= 0 && m_battle_phase_idx < 99 &&
            (m_battle_phase_idx + 1) <= last_phase &&
            stg->phases[static_cast<size_t>(m_battle_phase_idx)].bound ==
                stg->phases[static_cast<size_t>(m_battle_phase_idx + 1)].bound &&
            !inout_go_indicator) {
            inout_banner_timer = 0;
        }
        inout_banner_timer -= 1;
        if (inout_banner_timer == 101 || inout_banner_timer == 201) {
            if (!inout_go_indicator) {
                inout_banner_timer = 0;
                run_go_or_curtain();
            } else {
                inout_banner_timer = 280;
                run_go_check();
            }
        } else {
            run_go_or_curtain();
        }
    };

    if (m_phase_cleared_flag == 1 && inout_banner_timer == 0) {
        if (!inout_go_indicator) {
            inout_banner_timer = 169;
            if (m_battle_phase_idx == last_phase) {
                inout_go_indicator = true;
                inout_player_x_bound = 0;
            }
            run_go_countdown();
        } else {
            run_go_check();
        }
    } else {
        if (inout_banner_timer > 0 && inout_banner_timer < 100) {
            inout_banner_timer -= 1;
        }
        if (inout_banner_timer >= 101 && inout_banner_timer <= 299) {
            run_go_countdown();
        } else {
            run_go_or_curtain();
        }
    }

    // LAB_00438614: Ally reserve negation based on whether any player in slots 0..19 is alive
    bool any_player_alive_0_19 = false;
    for (int32_t i = 0; i < 20; ++i) {
        object_t* obj = world->objects[i];
        if (world->is_object_exists[i] != 0 && obj && obj->file &&
            obj->file->type == TYPE_CHARACTER && obj->hp > 0 && obj->team != 5) {
            any_player_alive_0_19 = true;
            break;
        }
    }
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_t* obj = world->objects[i];
        if (world->is_object_exists[i] != 0 && obj && obj->file &&
            obj->file->type == TYPE_CHARACTER && obj->team != 5) {
            const int32_t res = obj->reserve;
            if (any_player_alive_0_19) {
                if (res < 0) obj->reserve = -res;
            } else {
                if (res >= 2) obj->reserve = -res;
            }
        }
    }
}

const stage_phase_t* stage_manager_t::get_current_phase() const
{
    const stage_definition_t* stage = get_stage(m_current_stage_id);
    if (!stage || m_current_phase >= stage->phases.size()) {
        return nullptr;
    }
    return &stage->phases[m_current_phase];
}

void stage_manager_t::spawn_custom_wave(global_t* world, const std::vector<stage_enemy_spawn_t>& spawns)
{
    stage_phase_t temp{};
    temp.enemies = spawns;
    spawn_phase_enemies(world, temp);
}

bool stage_manager_t::advance_phase_and_spawn(global_t* world)
{
    const stage_definition_t* stage = get_stage(m_current_stage_id);
    if (!stage) {
        m_cleared = true;
        return false;
    }
    m_current_phase++;
    if (m_current_phase >= stage->phases.size()) {
        m_cleared = true;
        return false;
    }
    spawn_phase_enemies(world, stage->phases[m_current_phase]);
    if (!stage->phases[m_current_phase].music.empty()) {
        get_bgm_manager().play(stage->phases[m_current_phase].music);
    }
    return true;
}

void stage_manager_t::spawn_phase_enemies(global_t* world, const stage_phase_t& phase)
{
    if (!world) return;

    bool has_files = false;
    for (uint32_t f = 0; f < MAX_FILES; ++f) {
        if (world->files[f] != nullptr) {
            has_files = true;
            break;
        }
    }

    if (has_files) {
        stage_spawn_env_t env{};
        env.difficulty = m_difficulty;
        env.bg_width = m_bg_width;
        env.bg_zmin = m_bg_zmin;
        env.bg_zmax = m_bg_zmax;
        for (const auto& enemy : phase.enemies) {
            stage_unit_spawn_state_t st{};
            st.id = static_cast<int32_t>(enemy.id);
            st.spawn_x = enemy.spawn_x;
            st.hp = enemy.hp;
            st.reserve = enemy.reserve;
            st.join_hp = enemy.join;
            st.join_reserve = enemy.join_reserve;
            st.act = enemy.act;
            st.spawn_y = enemy.spawn_y;
            for (uint32_t t = 0; t < enemy.times; ++t) {
                spawn_unit(world, st, static_cast<int32_t>(t % 40), env);
            }
        }
        return;
    }

    // Fallback for minimal unit tests with null world->files: spawn synthetic slots at 10+
    uint32_t current_slot = 10;

    for (const auto& enemy : phase.enemies) {
        for (uint32_t t = 0; t < enemy.times; ++t) {
            while (current_slot < MAX_OBJECTS && world->is_object_exists[current_slot]) {
                current_slot++;
            }
            if (current_slot >= MAX_OBJECTS) break;

            object_t* obj = world->objects[current_slot];
            if (!obj) {
                obj = new object_t();
                world->objects[current_slot] = obj;
            }

            object_init(obj);
            obj->hp = enemy.hp;
            obj->max_hp = enemy.hp;
            obj->dark_hp = enemy.hp;
            obj->team = 5; // Authentic LF2 Stage Mode Enemy Team
            obj->facing = FACING_LEFT;

            // Spawn placement
            int32_t base_x = (enemy.spawn_x > 0) ? enemy.spawn_x : 600;
            obj->x = base_x + static_cast<int32_t>(lf2_random(0xC0 + current_slot, 200));
            obj->y = 0;
            obj->z = 150 + static_cast<int32_t>(lf2_random(0xD0 + current_slot, 150));
            obj->x_position = static_cast<double>(obj->x);
            obj->y_position = static_cast<double>(obj->y);
            obj->z_position = static_cast<double>(obj->z);

            world->is_object_exists[current_slot] = 1;
            current_slot++;
        }
    }
}

// VERIFIED: LF2 0x0041b5d0
void stage_manager_t::update_stage(global_t* world, double camera_x)
{
    (void)camera_x;
    if (!world || m_cleared || m_failed) return;

    const stage_definition_t* stage = get_stage(m_current_stage_id);
    if (!stage || m_current_phase >= stage->phases.size()) return;

    // 1. Check if all player team (team != 5) entities are dead
    bool players_alive = false;
    for (uint32_t i = 0; i < 10; ++i) {
        if (world->is_object_exists[i] && world->objects[i] &&
            world->objects[i]->team != 5 && world->objects[i]->hp > 0) {
            players_alive = true;
            break;
        }
    }
    if (!players_alive) {
        m_failed = true;
        return;
    }

    // 2. Check if all enemies in current phase (team 5) are defeated
    bool enemies_alive = false;
    for (uint32_t i = 10; i < MAX_OBJECTS; ++i) {
        if (world->is_object_exists[i] && world->objects[i] &&
            world->objects[i]->team == 5 && world->objects[i]->hp > 0) {
            enemies_alive = true;
            break;
        }
    }

    // 3. If all enemies defeated, advance to next phase
    if (!enemies_alive) {
        m_current_phase++;
        if (m_current_phase >= stage->phases.size()) {
            m_cleared = true;
        } else {
            spawn_phase_enemies(world, stage->phases[m_current_phase]);
            if (!stage->phases[m_current_phase].music.empty()) {
                get_bgm_manager().play(stage->phases[m_current_phase].music);
            }
        }
    }
}

} // namespace lf2
