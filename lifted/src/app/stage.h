#pragma once

#include <cstdint>
#include <string>
#include <vector>
#include <unordered_map>
#include "core/global.h"

namespace lf2 {

struct stage_enemy_spawn_t {
    uint32_t id = 0;
    int32_t  hp = 500;           // +0x8c4 default 500 in FUN_0040c910
    uint32_t times = 1;          // +0x8c8 default 1 (50 for <soldier>)
    double   ratio = 0.0;        // +0x8e0 default 0.0 in FUN_0040c910
    bool     is_boss = false;    // +0x8e8 == 2
    bool     is_soldier = false; // +0x8e8 == 1
    int32_t  role = 0;           // +0x8e8: 0=normal, 1=<soldier>, 2=<boss>
    int32_t  spawn_x = 500;      // +0x8c0 default 500 (updated to bound + 80 on bound:)
    int32_t  spawn_y = 0;        // +0x8dc (y:)
    int32_t  act = 9;            // +0x8d8 default 9 in FUN_0040c910
    int32_t  reserve = 0;        // +0x8cc
    int32_t  join = 0;           // +0x8d0
    int32_t  join_reserve = 0;   // +0x8d4
};

struct stage_phase_t {
    int32_t  bound = -1;                 // +0x7d8 default -1 in FUN_0040c910
    int32_t  when_clear_goto_phase = -1; // +0x3c90 default -1
    std::string music;                   // +0x7dc
    std::vector<stage_enemy_spawn_t> enemies;
};

struct stage_definition_t {
    uint32_t id = 0;
    std::string name;
    std::vector<stage_phase_t> phases;
};

struct stage_unit_spawn_state_t {
    int32_t spawned_count = 0;           // param_1[0]
    int32_t spawned_slots[40] = {};      // param_1[3 + instance_idx]
    int32_t id = 0;                      // param_1[0x2b]
    int32_t spawn_x = 500;               // param_1[0x2c] (-1000 = offscreen left/right)
    int32_t hp = 500;                    // param_1[0x2d]
    int32_t reserve = 0;                 // param_1[0x2f]
    int32_t join_hp = 0;                 // param_1[0x30]
    int32_t join_reserve = 0;            // param_1[0x31]
    int32_t act = 9;                     // param_1[0x32]
    int32_t spawn_y = 0;                 // param_1[0x33]
};

struct stage_spawn_env_t {
    int32_t difficulty = 0;              // DAT_00450c30 (-1 = CRAZY! 1.5x, 2 = Easy 0.75x)
    int32_t bg_width = 2400;             // DAT_00450bb4
    int32_t bg_zmin = 350;               // bg zboundary_min
    int32_t bg_zmax = 470;               // bg zboundary_max
    const uint8_t* slot_reserved = nullptr; // optional DAT_004514e0[MAX_OBJECTS]
};

// 1:1 Lift of 0x00437400: Spawns a stage enemy, random pool unit, or item/weapon
void reset_spawn_hero_bag();
void set_spawn_hero_bag(const int32_t bag[10], int32_t cursor);
void set_spawn_hero_bag_cursor(int32_t cursor);
void get_spawn_hero_bag(int32_t out_bag[10], int32_t& out_cursor);
int32_t spawn_unit(global_t* world, stage_unit_spawn_state_t& entry, int32_t instance_idx,
                   const stage_spawn_env_t& env = {});

struct stage_runtime_entry_t {
    stage_unit_spawn_state_t state{};
    int32_t total_to_spawn = 0;   // param_1[1]
    int32_t concurrent_cap = 0;   // param_1[2]
    int32_t role = 0;             // param_1[0x36]: 0=normal, 1=<soldier>, 2=<boss>
    double ratio = 0.0;           // param_1[0x34]
    uint32_t times = 1;           // param_1[0x2e]
};

// Stage mode progression engine: loads authentic stage.dat files and coordinates phase events
class stage_manager_t {
public:
    stage_manager_t() = default;

    bool load_stages(const std::string& filepath);
    bool parse_stage_text(const std::string& text);

    void start_stage(uint32_t stage_id, global_t* world);
    void update_stage(global_t* world, double camera_x);

    // 1:1 Lift of 0x00437860: Authentic battle_status phase/ratio/reinforcement state machine
    void prepare_battle_status(uint32_t stage_id, int32_t difficulty,
                               int32_t bg_width, int32_t bg_zmin, int32_t bg_zmax);
    bool is_battle_status_active() const { return m_battle_status_active; }
    int32_t get_battle_phase_idx() const { return m_battle_phase_idx; }
    void step_battle_status(global_t* world,
                            int32_t& inout_camera_bound,
                            int32_t& inout_player_x_bound,
                            int32_t& inout_banner_timer,
                            bool& inout_go_indicator,
                            int32_t& inout_clear_state,
                            int32_t& inout_curtain_step,
                            int32_t* inout_camera_x = nullptr,
                            int32_t* inout_camera_vx = nullptr,
                            int32_t* inout_round_counter = nullptr);

    // 1:1 Lift of 0x00436fc0: Substage transition recovery, repositioning & object cleanup
    void stage_advance(global_t* world,
                       int32_t& inout_banner_timer,
                       bool& inout_go_indicator,
                       int32_t& inout_clear_state,
                       int32_t* inout_camera_x = nullptr,
                       int32_t* inout_camera_vx = nullptr);

    void set_difficulty(int32_t difficulty) { m_difficulty = difficulty; }
    int32_t get_difficulty() const { return m_difficulty; }
    void set_bg_bounds(int32_t width, int32_t zmin, int32_t zmax) {
        m_bg_width = width;
        m_bg_zmin = zmin;
        m_bg_zmax = zmax;
    }
    const stage_phase_t* get_current_phase() const;
    bool advance_phase_and_spawn(global_t* world);
    void spawn_custom_wave(global_t* world, const std::vector<stage_enemy_spawn_t>& spawns);

    uint32_t get_current_stage_id() const { return m_current_stage_id; }
    uint32_t get_current_phase_index() const { return m_current_phase; }
    bool is_stage_cleared() const { return m_cleared; }
    void mark_cleared() { m_cleared = true; }
    bool is_stage_failed() const { return m_failed; }
    size_t get_stage_count() const { return m_stages.size(); }
    const stage_definition_t* get_stage(uint32_t stage_id) const;

private:
    void spawn_phase_enemies(global_t* world, const stage_phase_t& phase);

    std::unordered_map<uint32_t, stage_definition_t> m_stages;
    uint32_t m_current_stage_id = 0;
    uint32_t m_current_phase = 0;
    bool m_cleared = false;
    bool m_failed = false;
    bool m_phase_spawned = false;
    int32_t m_difficulty = 1;
    int32_t m_bg_width = 2400;
    int32_t m_bg_zmin = 350;
    int32_t m_bg_zmax = 470;

    // 0x00437860 battle_status runtime state
    bool m_battle_status_active = false;
    int32_t m_battle_phase_idx = -1;       // DAT_0044fb6c
    int32_t m_survival_wave_idx = -1;      // DAT_0044f880
    int32_t m_phase_cleared_flag = 0;      // DAT_00451b34
    int32_t m_boss_alive_flag = 0;         // DAT_00451b30
    std::vector<stage_runtime_entry_t> m_phase_entries;
};

} // namespace lf2

