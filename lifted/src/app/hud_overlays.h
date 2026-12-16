#pragma once

#include <array>
#include <cstdint>
#include <string>
#include <SDL.h>
#include "core/file.h"
#include "core/global.h"
#include "graphics/renderer.h"

namespace lf2 {

// Replay HUD overlay layout & formatted strings returned by render_replay_hud (0x0041b390)
struct replay_hud_layout_t {
    int32_t     author_y{0x85};
    int32_t     info_y{0x85};
    bool        show_author{false};
    bool        show_info{false};
    std::string author_text;
    std::string info_text;
    std::string timer_text;
};

// State for menu background random resource picker & lifecycle (0x00423840, 0x00423910)
struct menu_bg_state_t {
    int32_t      bg_index{0};
    std::string  resource_name;
    SDL_Texture* texture{nullptr};
};

// State for 30 FPS loading screen pacer & text pulse (0x004242e0)
struct loading_progress_state_t {
    uint32_t     last_tick_ms{0};    // DAT_004511c0
    int32_t      pulse_phase{0};     // DAT_004511bc (% 10)
    int32_t      last_wait_ms{0};
    uint32_t     last_text_color{0xffb4b4};
    int32_t      mouse_x{0};         // DAT_004546f0
    int32_t      mouse_y{0};         // DAT_00453cdc
    int32_t      clamped_cursor_x{0};
    int32_t      clamped_cursor_y{0};
    SDL_Texture* bg_texture{nullptr};
    SDL_Texture* cursor_texture{nullptr};
    int          present_mode{3};
};

// Context & outputs for Battle Mode Army HUD + Reserve Spawner (0x0043a860)
struct battle_hud_context_t {
    int32_t                 slot_count{0};         // DAT_0044d37c (per-team unit slots)
    std::array<int32_t, 11> unit_ids{};            // DAT_0044d350
    std::array<int32_t, 22> reserve_counts{};      // DAT_0044d6a8
    std::array<int32_t, 22> active_caps{};         // DAT_0044d700
    file_t* const*          file_templates{nullptr};
    int32_t                 file_count{0};
    int32_t                 bg_width{1600};
    int32_t                 bg_zmin{320};
    int32_t                 bg_zmax{480};
    int32_t                 team1_kills_or_deaths{0}; // DAT_00451b64
    int32_t                 team2_kills_or_deaths{0}; // DAT_00451b68[0]
    int32_t                 team1_formation{0};    // DAT_0044d380
    int32_t                 team2_formation{0};    // DAT_0044d384
    int32_t                 team1_ratio_mode{0};   // DAT_00451b74
    int32_t                 team2_ratio_mode{0};   // DAT_00451b78
    int32_t                 team1_defense{100};    // DAT_0044d758
    int32_t                 team2_defense{100};    // DAT_0044d75c
    int32_t                 battle_over{0};        // DAT_00451b7c (out)
};

struct battle_hud_result_t {
    int32_t     team1_men{0};
    int32_t     team2_men{0};
    int32_t     team1_hp{0};
    int32_t     team2_hp{0};
    int32_t     team1_reserve_total{0};
    int32_t     team2_reserve_total{0};
    int32_t     spawned_count{0};
    std::string team1_line;
    std::string team2_line;
    std::string team1_formation_line;
    std::string team2_formation_line;
    int32_t     team2_formation_x{0};
};

// 0x0041b390: Replay playback HUD overlay renderer
replay_hud_layout_t render_replay_hud(renderer_t* renderer,
                                      int32_t game_mode,
                                      int32_t total_frames,
                                      int32_t cur_frame,
                                      const std::string& author,
                                      const std::string& info);

// 0x0043a860: Battle mode army formation string helper & HUD + reserve troop spawner
std::string format_battle_formation(int32_t formation, int32_t ratio_mode, int32_t defense);
battle_hud_result_t render_battle_mode_hud(renderer_t* renderer,
                                           global_t* world,
                                           battle_hud_context_t& ctx);

// 0x004389a0 / 0x00438ad0: Selection cursor animated border & outlined border rect
void draw_select_rect(renderer_t& renderer, int32_t x, int32_t y, int32_t w, int32_t h,
                      uint32_t rgb24, uint32_t& anim_counter);
void draw_border_rect(renderer_t& renderer, int32_t x, int32_t y, int32_t w, int32_t h,
                      uint32_t rgb24);

// 0x00423840 / 0x00423910: Menu background random loader & releaser
SDL_Texture* menu_bg_load(renderer_t& renderer, menu_bg_state_t& state, uint32_t tick_ms);
void menu_bg_free(renderer_t& renderer, menu_bg_state_t& state);

// 0x004242e0 / 0x0043d230 / 0x0043e8e0 / 0x0043e940: Loading pacer, event pump, art clear & present
bool loading_progress_tick(loading_progress_state_t& state,
                           renderer_t* renderer,
                           const char* status_text,
                           uint32_t now_ms,
                           bool pump_events = true);
bool lf2_pump_one_event(SDL_Event* out_event = nullptr);
bool load_game_art_clear(renderer_t& renderer, uint32_t* out_pixel_format = nullptr);
int present_backbuffer(renderer_t& renderer, int present_mode);

} // namespace lf2
