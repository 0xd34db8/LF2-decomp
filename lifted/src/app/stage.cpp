#include "app/stage.h"
#include "data/cipher.h"
#include "gameplay/entity.h"
#include "core/random.h"
#include <fstream>
#include <sstream>
#include <iostream>
#include <algorithm>

namespace lf2 {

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
    m_current_stage_id = stage_id;
    m_current_phase = 0;
    m_cleared = false;
    m_failed = false;
    m_phase_spawned = false;

    const stage_definition_t* stage = get_stage(stage_id);
    if (!stage || stage->phases.empty()) return;

    spawn_phase_enemies(world, stage->phases[0]);
    m_phase_spawned = true;
}

void stage_manager_t::spawn_phase_enemies(global_t* world, const stage_phase_t& phase)
{
    if (!world) return;

    // Enemy spawn slots start after players (slot 10+)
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
        }
    }
}

} // namespace lf2
