#pragma once

#include <cstdint>
#include <string>
#include <unordered_map>
#include <vector>
#include <SDL.h>
#include "constants.h"
#include "file.h"
#include "object.h"
#include "background.h"

namespace lf2 {

struct global_t;

// Computed screen layout & blood-point metadata for draw_character (0x0040de30)
struct entity_draw_layout_t {
    bool    valid{false};
    int32_t screen_x{0};
    int32_t screen_y{0};
    int32_t pic_offset{0};
    bool    clamped_9997{false};
    bool    draw_blood{false};
    int32_t blood_x{0};
    int32_t blood_y{0};
};

// Computed geometry & bar widths for one of the 8 top HUD panels (0x0041ae60)
struct hud_panel_metrics_t {
    int32_t panel_x{0};
    int32_t panel_y{0};
    int32_t obj_idx{-1};
    int32_t dark_hp_w{0};
    int32_t hp_w{0};
    bool    blink_heal{false};
    int32_t mp_w{0};
};

// Authentic software clipping routine decompiled from 0x0043ef70
extern "C" int lf2_clip_rect(int *dst_x1, int *dst_y1, int *dst_x2, int *dst_y2,
                             int *src_x1, int *src_y1, int *src_x2, int *src_y2,
                             int screen_w, int screen_h);

// 2D Camera tracker and stage boundary enforcer
struct camera_t {
    int32_t x{0};
    int32_t y{0};
    int32_t bounds_min_x{0};
    int32_t bounds_max_x{0}; // total_stage_width - 794
    int32_t bounds_min_y{0};
    int32_t bounds_max_y{0};

    void set_stage_width(int32_t stage_width) {
        bounds_min_x = 0;
        bounds_max_x = (stage_width > 794) ? (stage_width - 794) : 0;
    }

    void update_target(int32_t target_world_x, int32_t target_world_y = 0) {
        // Authentic screen center is 397 (794 / 2)
        x = target_world_x - 397;
        if (x < bounds_min_x) x = bounds_min_x;
        if (x > bounds_max_x) x = bounds_max_x;

        y = target_world_y;
        if (y < bounds_min_y) y = bounds_min_y;
        if (y > bounds_max_y) y = bounds_max_y;
    }
};

// Modern SDL2 Hardware-Accelerated Rendering Core with DirectDraw Fidelity
class renderer_t {
public:
    explicit renderer_t(SDL_Renderer* renderer = nullptr);
    ~renderer_t();

    void set_sdl_renderer(SDL_Renderer* renderer) { m_renderer = renderer; }
    SDL_Renderer* get_sdl_renderer() const { return m_renderer; }

    // Texture loading & cache management with pure black (0,0,0) color keying
    SDL_Surface* load_bitmap_surface(const std::string& path, int32_t* out_w = nullptr, int32_t* out_h = nullptr) const;
    static bool copy_bitmap_surface(SDL_Surface* dst, SDL_Surface* src,
                                    int32_t x = 0, int32_t y = 0, int32_t dx = 0, int32_t dy = 0);
    SDL_Texture* load_texture(const std::string& path, bool color_key = true);
    SDL_Texture* get_texture(const std::string& path) const;
    bool release_texture(const std::string& path);
    void clear_textures();

    // Background layer surface batch preload / release (0x0040c030, 0x0040c0e0)
    int32_t load_background_surfaces(const background_t* bg, std::vector<SDL_Texture*>* out_textures = nullptr);
    void free_background_surfaces(const background_t* bg);

    // Sprite sheet geometry & cell lookups (0x0040be70, 0x0040bf30, 0x0040bfb0)
    bool get_sprite_rect(const file_t* file, uint32_t pic, int& out_sheet_idx, SDL_Rect& out_src_rect) const;
    static int32_t get_frame_width(const file_t* file, int32_t frame_id);
    static int32_t get_frame_height(const file_t* file, int32_t frame_id);
    static bool get_spark_subrect(int32_t spark_kind, SDL_Rect& out_src, int32_t& out_off_x, int32_t& out_off_y);

    // Direct blit with authentic clipping, flipping & opaque subrect blit (0x0043f010, 0x0043f310)
    void draw_sprite(SDL_Texture* tex, const SDL_Rect* src_rect, int32_t dst_x, int32_t dst_y,
                     bool flip_horizontal = false, uint8_t alpha = 255);
    void blit_subrect_opaque(SDL_Texture* tex, int32_t sx, int32_t sy, int32_t w, int32_t h,
                             int32_t dx, int32_t dy);

    // Frame blitting using exact screen projection math (0x00415d00 / 0x0040be70)
    void draw_frame(const file_t* file, uint32_t frame_id,
                    int32_t world_x, int32_t world_y, int32_t world_z,
                    uint8_t facing, int32_t camera_x, int32_t camera_y,
                    int32_t pic_offset = 0);

    // Blit an active entity object with shake, state-9997 clamp & blood point (0x0040de30)
    static entity_draw_layout_t compute_entity_draw_pos(const file_t* file, const object_t* obj,
                                                        int32_t camera_x, int32_t camera_y,
                                                        int32_t pic_offset = 0, int32_t shake_dir = 0);
    void draw_character(const file_t* file, const object_t* obj,
                        int32_t camera_x, int32_t camera_y,
                        int32_t pic_offset = 0, int32_t shake_dir = 0,
                        SDL_Texture* bars_texture = nullptr);

    // Ground shadow blitting at y = 0
    void draw_shadow(SDL_Texture* shadow_texture, int32_t world_x, int32_t world_z,
                     int32_t camera_x, int32_t camera_y,
                     int32_t shadow_w = 37, int32_t shadow_h = 9);

    // Multi-layer parallax background & default fallback arena rendering (0x0041a250, 0x0041a050)
    void draw_background(const background_t* bg, int32_t camera_x, int32_t camera_y);
    void draw_default_arena_bg(int32_t camera_x,
                               SDL_Texture* sky_tex = nullptr,
                               SDL_Texture* building_tex = nullptr,
                               SDL_Texture* road_tex = nullptr);

    // Primitives: surface clear, solid/bordered rectangles & bitmap text (0x00401250, 0x00401290, 0x00415160, 0x00423940, 0x00423a70)
    void fill_surface(uint32_t rgb24);
    void fill_color_rect(int32_t x, int32_t y, int32_t w, int32_t h, uint32_t rgb24);
    void draw_rect(int32_t x, int32_t y, int32_t w, int32_t h,
                   uint8_t r, uint8_t g, uint8_t b, uint8_t a = 255, bool filled = true);
    void draw_text(const std::string& text, int32_t x, int32_t y,
                   uint8_t r = 255, uint8_t g = 255, uint8_t b = 255, int32_t scale = 1, bool shadow = true);
    size_t draw_text_box(std::string& text, int32_t x, int32_t y,
                         int32_t max_cols, int32_t max_rows,
                         int32_t font_style = 0, bool show_cursor = false);
    size_t draw_text_shadow(std::string& text, int32_t x, int32_t y,
                            int32_t max_cols, int32_t max_rows,
                            int32_t font_style = 1, bool show_cursor = false);
    void draw_text_opaque(const std::string& text, int32_t x, int32_t y,
                          uint32_t bg_bgr, uint32_t fg_bgr, int32_t scale = 1);

    // Authentic 8-panel top HUD & mode/difficulty label (0x0041ae60, 0x0041b130)
    static hud_panel_metrics_t compute_hud_panel_metrics(const global_t* world, uint32_t panel, int32_t counter_12 = 0);
    void draw_hud_panels(const global_t* world, int32_t counter_12 = 0);
    void draw_hud(int32_t player_idx, int32_t hp, int32_t max_hp, int32_t mp, int32_t max_mp,
                  SDL_Texture* face_texture = nullptr);
    static std::string format_hud_status(int32_t game_mode, int32_t stage_num, int32_t difficulty,
                                         bool show_hint, int32_t* out_x = nullptr, int32_t* out_y = nullptr);
    void draw_hud_status(int32_t game_mode, int32_t stage_num, int32_t difficulty, bool show_hint,
                         std::string* out_label = nullptr, int32_t* out_x = nullptr, int32_t* out_y = nullptr);

private:
    std::string normalize_path(const std::string& path) const;

private:
    SDL_Renderer* m_renderer{nullptr};
    std::unordered_map<std::string, SDL_Texture*> m_textures;
};

} // namespace lf2

