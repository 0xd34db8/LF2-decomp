#include "renderer.h"
#include "font8x8.h"
#include "embedded_ui.h"
#include "core/global.h"
#include <algorithm>
#include <cstring>
#include <iostream>
#include <filesystem>

namespace lf2 {

// -------------------------------------------------------------
// Authentic Software Clipping from lf2.exe (0x0043ef70)
// -------------------------------------------------------------
// VERIFIED: LF2 0x0043ef70
extern "C" int lf2_clip_rect(int *dst_x1, int *dst_y1, int *dst_x2, int *dst_y2,
                             int *src_x1, int *src_y1, int *src_x2, int *src_y2,
                             int screen_w, int screen_h)
{
    // Completely off-screen rejection
    if (*dst_x1 < 0 && *dst_x2 < 0) return 0;
    if (*dst_x1 > screen_w && *dst_x2 > screen_w) return 0;
    if (*dst_y1 < 0 && *dst_y2 < 0) return 0;
    if (*dst_y1 > screen_h && *dst_y2 > screen_h) return 0;

    // Left clipping
    if (*dst_x1 < 0) {
        int clip = -(*dst_x1);
        *src_x1 += clip;
        *dst_x1 = 0;
    }

    // Top clipping
    if (*dst_y1 < 0) {
        int clip = -(*dst_y1);
        *src_y1 += clip;
        *dst_y1 = 0;
    }

    // Right clipping
    if (*dst_x2 > screen_w) {
        int clip = *dst_x2 - screen_w;
        *src_x2 -= clip;
        *dst_x2 = screen_w;
    }

    // Bottom clipping
    if (*dst_y2 > screen_h) {
        int clip = *dst_y2 - screen_h;
        *src_y2 -= clip;
        *dst_y2 = screen_h;
    }

    return 1;
}

// -------------------------------------------------------------
// Renderer Implementation
// -------------------------------------------------------------
renderer_t::renderer_t(SDL_Renderer* renderer)
    : m_renderer(renderer)
{
}

renderer_t::~renderer_t() {
    clear_textures();
}

void renderer_t::clear_textures() {
    for (auto& pair : m_textures) {
        if (pair.second) {
            SDL_DestroyTexture(pair.second);
        }
    }
    m_textures.clear();
}

std::string renderer_t::normalize_path(const std::string& path) const {
    std::string norm = path;
    for (char& c : norm) {
        if (c == '\\') c = '/';
    }

    // Check if directly exists
    if (std::filesystem::exists(norm)) {
        return norm;
    }

    // Check in data/ui/
    std::string ui_bmp = "data/ui/" + norm + ".bmp";
    if (std::filesystem::exists(ui_bmp)) {
        return ui_bmp;
    }
    std::string ui_direct = "data/ui/" + norm;
    if (std::filesystem::exists(ui_direct)) {
        return ui_direct;
    }

    return norm;
}

// VERIFIED: LF2 0x0043ed10
SDL_Surface* renderer_t::load_bitmap_surface(const std::string& path, int32_t* out_w, int32_t* out_h) const {
    if (path.empty()) return nullptr;

    std::string norm = normalize_path(path);
    SDL_Surface* surface = nullptr;

    // 1. Check embedded UI resources (Authentic PE resource parity: baked into exe)
    const embedded_asset_t* embedded = find_embedded_ui_asset(path);
    if (!embedded) {
        embedded = find_embedded_ui_asset(norm);
    }

    if (embedded && embedded->data && embedded->size > 0) {
        SDL_RWops* rw = SDL_RWFromConstMem(embedded->data, static_cast<int>(embedded->size));
        if (rw) {
            surface = SDL_LoadBMP_RW(rw, 1);
        }
    }

    // 2. Fall back to loading from disk file
    if (!surface) {
        surface = SDL_LoadBMP(norm.c_str());
    }

    if (surface) {
        if (out_w) *out_w = surface->w;
        if (out_h) *out_h = surface->h;
    }
    return surface;
}

// VERIFIED: LF2 0x004013d0
bool renderer_t::copy_bitmap_surface(SDL_Surface* dst, SDL_Surface* src,
                                       int32_t x, int32_t y, int32_t dx, int32_t dy) {
    if (!dst || !src) return false;
    if (dx == 0) dx = src->w;
    if (dy == 0) dy = src->h;

    SDL_Rect src_rect = { x, y, dx, dy };
    SDL_Rect dst_rect = { 0, 0, dst->w, dst->h };
    if (dx == dst->w && dy == dst->h) {
        return (SDL_BlitSurface(src, &src_rect, dst, &dst_rect) == 0);
    }
    return (SDL_BlitScaled(src, &src_rect, dst, &dst_rect) == 0);
}

// VERIFIED: LF2 0x0043ee50
SDL_Texture* renderer_t::load_texture(const std::string& path, bool color_key) {
    if (!m_renderer || path.empty()) return nullptr;

    std::string norm = normalize_path(path);
    auto it = m_textures.find(norm);
    if (it != m_textures.end()) {
        return it->second;
    }

    SDL_Surface* surface = load_bitmap_surface(path);
    if (!surface) {
        return nullptr;
    }

    // Authentic DirectDraw Color Key (0x0043ee50): Pure Black RGB(0,0,0) is keyed out
    if (color_key) {
        SDL_SetColorKey(surface, SDL_TRUE, SDL_MapRGB(surface->format, 0, 0, 0));
    }

    SDL_Texture* texture = SDL_CreateTextureFromSurface(m_renderer, surface);
    SDL_FreeSurface(surface);

    if (texture) {
        m_textures[norm] = texture;
    }

    return texture;
}

SDL_Texture* renderer_t::get_texture(const std::string& path) const {
    std::string norm = normalize_path(path);
    auto it = m_textures.find(norm);
    if (it != m_textures.end()) {
        return it->second;
    }
    return nullptr;
}

// VERIFIED: LF2 0x0043ef50
bool renderer_t::release_texture(const std::string& path) {
    if (path.empty()) return false;
    std::string norm = normalize_path(path);
    auto it = m_textures.find(norm);
    if (it == m_textures.end()) {
        return false;
    }
    if (it->second) {
        SDL_DestroyTexture(it->second);
    }
    m_textures.erase(it);
    return true;
}

// VERIFIED: LF2 0x0040c030
int32_t renderer_t::load_background_surfaces(const background_t* bg, std::vector<SDL_Texture*>* out_textures) {
    if (!bg) return 0;
    int32_t loaded = 0;
    for (const auto& layer : bg->layers) {
        if (layer.is_rect || layer.path.empty()) {
            if (out_textures) out_textures->push_back(nullptr);
            continue;
        }
        SDL_Texture* tex = load_texture(layer.path, layer.transparency != 0);
        if (tex) ++loaded;
        if (out_textures) out_textures->push_back(tex);
    }
    return loaded;
}

// VERIFIED: LF2 0x0040c0e0
void renderer_t::free_background_surfaces(const background_t* bg) {
    if (!bg) return;
    for (const auto& layer : bg->layers) {
        if (layer.is_rect || layer.path.empty()) continue;
        release_texture(layer.path);
    }
}

// VERIFIED: LF2 0x0040bf30
int32_t renderer_t::get_frame_width(const file_t* file, int32_t frame_id) {
    if (!file || frame_id < 0 || static_cast<uint32_t>(frame_id) >= MAX_FRAMES) return 0;
    const frame_t& frame = file->frames[frame_id];
    if (frame.present == 0) return 0;

    const int32_t pic = static_cast<int32_t>(frame.pic);
    for (int i = 0; i < file->bmp_count && i < 10; ++i) {
        const int32_t start = file->sheet_start[i];
        const int32_t total = file->sheet_row[i] * file->sheet_col[i];
        if (pic >= start && pic < start + total) {
            return file->sheet_w[i];
        }
    }
    return 0;
}

// VERIFIED: LF2 0x0040bfb0
int32_t renderer_t::get_frame_height(const file_t* file, int32_t frame_id) {
    if (!file || frame_id < 0 || static_cast<uint32_t>(frame_id) >= MAX_FRAMES) return 0;
    const frame_t& frame = file->frames[frame_id];
    if (frame.present == 0) return 0;

    const int32_t pic = static_cast<int32_t>(frame.pic);
    for (int i = 0; i < file->bmp_count && i < 10; ++i) {
        const int32_t start = file->sheet_start[i];
        const int32_t total = file->sheet_row[i] * file->sheet_col[i];
        if (pic >= start && pic < start + total) {
            return file->sheet_h[i];
        }
    }
    return 0;
}

// VERIFIED: LF2 0x0040be70
bool renderer_t::get_sprite_rect(const file_t* file, uint32_t pic, int& out_sheet_idx, SDL_Rect& out_src_rect) const {
    if (!file) return false;

    // Authentic lookup algorithm decompiled from 0x0040be70
    for (int i = 0; i < file->bmp_count && i < 10; ++i) {
        int frames_per_row = file->sheet_row[i];
        int num_rows = file->sheet_col[i];
        int total_frames = frames_per_row * num_rows;
        if (total_frames <= 0) continue;

        int start = file->sheet_start[i];
        int pic_val = static_cast<int32_t>(pic);
        if (pic_val >= start && pic_val < start + total_frames) {
            int sub_idx = pic_val - start;
            int col_idx = sub_idx % frames_per_row;
            int row_idx = sub_idx / frames_per_row;

            int w = file->sheet_w[i];
            int h = file->sheet_h[i];

            out_sheet_idx = i;
            // Authentic 1-pixel separator gutter math: col_idx * (w + 1), row_idx * (h + 1)
            out_src_rect.x = col_idx * (w + 1);
            out_src_rect.y = row_idx * (h + 1);
            out_src_rect.w = w;
            out_src_rect.h = h;
            return true;
        }
    }
    return false;
}

bool renderer_t::get_spark_subrect(int32_t spark_kind, SDL_Rect& out_src, int32_t& out_off_x, int32_t& out_off_y) {
    if (spark_kind >= 0 && spark_kind < 5) {
        out_src = { spark_kind * 102, 0, 102, 80 };
        out_off_x = -51;
        out_off_y = -40;
        return true;
    }
    if (spark_kind >= 10 && spark_kind <= 14) {
        out_src = { (spark_kind - 10) * 61, 80, 61, 48 };
        out_off_x = -30;
        out_off_y = -24;
        return true;
    }
    if (spark_kind >= 20 && spark_kind <= 28) {
        out_src = { ((spark_kind - 20) / 2) * 102, 128, 102, 80 };
        out_off_x = -51;
        out_off_y = -40;
        return true;
    }
    if (spark_kind >= 30 && spark_kind <= 38) {
        out_src = { ((spark_kind - 30) / 2) * 61, 208, 61, 48 };
        out_off_x = -30;
        out_off_y = -24;
        return true;
    }
    return false;
}

// VERIFIED: LF2 0x0043f010
void renderer_t::draw_sprite(SDL_Texture* tex, const SDL_Rect* src_rect, int32_t dst_x, int32_t dst_y,
                             bool flip_horizontal, uint8_t alpha) {
    if (!m_renderer || !tex) return;

    SDL_Rect full_src;
    if (!src_rect) {
        full_src.x = 0;
        full_src.y = 0;
        SDL_QueryTexture(tex, nullptr, nullptr, &full_src.w, &full_src.h);
        src_rect = &full_src;
    }

    const int orig_sx = src_rect->x;
    const int orig_sw = src_rect->w;

    int dst_x1 = dst_x;
    int dst_y1 = dst_y;
    int dst_x2 = dst_x + src_rect->w;
    int dst_y2 = dst_y + src_rect->h;

    int src_x1 = src_rect->x;
    int src_y1 = src_rect->y;
    int src_x2 = src_rect->x + src_rect->w;
    int src_y2 = src_rect->y + src_rect->h;

    // Authentic software clipping from 0x0043ef70 against 794x550
    if (!lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                       &src_x1, &src_y1, &src_x2, &src_y2,
                       794, 550)) {
        return; // Rejected / culled completely offscreen
    }

    // Authentic horizontal mirror subrect math from surface_blit.c (0x0043f010)
    if (flip_horizontal) {
        const int mirrored_x1 = orig_sx + ((orig_sx + orig_sw) - src_x2);
        const int mirrored_x2 = orig_sx + ((orig_sx + orig_sw) - src_x1);
        src_x1 = mirrored_x1;
        src_x2 = mirrored_x2;
    }

    SDL_Rect clipped_dst = { dst_x1, dst_y1, dst_x2 - dst_x1, dst_y2 - dst_y1 };
    SDL_Rect clipped_src = { src_x1, src_y1, src_x2 - src_x1, src_y2 - src_y1 };

    if (alpha != 255) {
        SDL_SetTextureAlphaMod(tex, alpha);
    }

    SDL_RendererFlip flip = flip_horizontal ? SDL_FLIP_HORIZONTAL : SDL_FLIP_NONE;
    SDL_RenderCopyEx(m_renderer, tex, &clipped_src, &clipped_dst, 0.0, nullptr, flip);

    if (alpha != 255) {
        SDL_SetTextureAlphaMod(tex, 255);
    }
}

// VERIFIED: LF2 0x0043f310
void renderer_t::blit_subrect_opaque(SDL_Texture* tex, int32_t sx, int32_t sy, int32_t w, int32_t h,
                                     int32_t dx, int32_t dy) {
    if (!m_renderer || !tex || w <= 0 || h <= 0) return;

    SDL_BlendMode prev_blend = SDL_BLENDMODE_BLEND;
    SDL_GetTextureBlendMode(tex, &prev_blend);
    SDL_SetTextureBlendMode(tex, SDL_BLENDMODE_NONE);

    SDL_Rect src = { sx, sy, w, h };
    SDL_Rect dst = { dx, dy, w, h };
    SDL_RenderCopy(m_renderer, tex, &src, &dst);

    SDL_SetTextureBlendMode(tex, prev_blend);
}

void renderer_t::draw_frame(const file_t* file, uint32_t frame_id,
                            int32_t world_x, int32_t world_y, int32_t world_z,
                            uint8_t facing, int32_t camera_x, int32_t camera_y,
                            int32_t pic_offset) {
    if (!file || frame_id >= MAX_FRAMES) return;
    const frame_t& f = file->frames[frame_id];
    if (f.present == 0) return;

    int sheet_idx = -1;
    SDL_Rect src_rect;
    if (!get_sprite_rect(file, f.pic + pic_offset, sheet_idx, src_rect)) {
        return;
    }

    if (sheet_idx < 0 || sheet_idx >= file->bmp_count) return;

    std::string path = file->bmp_paths[sheet_idx];
    SDL_Texture* tex = load_texture(path, true);
    if (!tex) return;

    // Exact mathematical translation from 0x00415d00 / 0x0040be70:
    // Screen X:
    //   Facing right (0): world_x - camera_x - centerx
    //   Facing left  (1): world_x - camera_x - (frame_w - centerx)
    // Screen Y:
    //   world_y + world_z - camera_y - centery
    int32_t screen_x = 0;
    if (facing == FACING_RIGHT) {
        screen_x = world_x - camera_x - f.centerx;
    } else {
        screen_x = world_x - camera_x - (src_rect.w - f.centerx);
    }
    int32_t screen_y = world_y + world_z - camera_y - f.centery;

    draw_sprite(tex, &src_rect, screen_x, screen_y, facing == FACING_LEFT);
}

entity_draw_layout_t renderer_t::compute_entity_draw_pos(const file_t* file, const object_t* obj,
                                                          int32_t camera_x, int32_t camera_y,
                                                          int32_t pic_offset, int32_t shake_dir) {
    entity_draw_layout_t out{};
    if (!file || !obj || obj->frame_id1 >= MAX_FRAMES) {
        return out;
    }

    const int32_t frame_id = static_cast<int32_t>(obj->frame_id1);
    const frame_t& frame = file->frames[frame_id];
    const int32_t shake_offset = (obj->shaking < 0) ? (shake_dir * 6 - 3) : 0;
    const int32_t gain_x = static_cast<int32_t>(obj->_unknown2);

    out.valid = true;
    out.pic_offset = obj->pic_no_gain + pic_offset;
    out.screen_y = (obj->z - frame.centery) + obj->y - camera_y;

    if (obj->facing == FACING_RIGHT) {
        out.screen_x = ((gain_x - frame.centerx) + obj->x - camera_x) + shake_offset;
    } else {
        const int32_t w = get_frame_width(file, frame_id);
        out.screen_x = ((frame.centerx + gain_x + obj->x - camera_x) + shake_offset) - w;
    }

    if (frame.state == 9997) {
        out.clamped_9997 = true;
        if (out.screen_x < 0) out.screen_x = 0;
        else if (out.screen_x >= 0x2cb) out.screen_x = 0x2ca;
        return out;
    }

    if (obj->hp < obj->max_hp / 3 && frame.bpoint.x > 0) {
        const int32_t blood_dx = (obj->facing == FACING_RIGHT)
            ? (frame.bpoint.x - frame.centerx)
            : (frame.centerx - frame.bpoint.x);
        out.draw_blood = true;
        out.blood_x = ((blood_dx + gain_x + obj->x) - camera_x) + shake_offset;
        out.blood_y = (frame.bpoint.y - frame.centery) + obj->z + obj->y - camera_y;
    }
    return out;
}

// VERIFIED: LF2 0x0040de30
void renderer_t::draw_character(const file_t* file, const object_t* obj,
                                int32_t camera_x, int32_t camera_y,
                                int32_t pic_offset, int32_t shake_dir,
                                SDL_Texture* bars_texture) {
    if (!m_renderer || !file || !obj) return;

    const entity_draw_layout_t layout = compute_entity_draw_pos(file, obj, camera_x, camera_y, pic_offset, shake_dir);
    if (!layout.valid) return;

    const frame_t& f = file->frames[obj->frame_id1];
    if (f.present != 0) {
        int sheet_idx = -1;
        SDL_Rect src_rect{};
        const int32_t pic_idx = static_cast<int32_t>(f.pic) + layout.pic_offset;
        if (pic_idx >= 0 && get_sprite_rect(file, static_cast<uint32_t>(pic_idx), sheet_idx, src_rect)) {
            if (sheet_idx >= 0 && sheet_idx < file->bmp_count) {
                SDL_Texture* tex = load_texture(file->bmp_paths[sheet_idx], true);
                if (tex) {
                    draw_sprite(tex, &src_rect, layout.screen_x, layout.screen_y, obj->facing == FACING_LEFT);
                }
            }
        }
    }

    if (layout.draw_blood) {
        SDL_Texture* bars_tex = bars_texture ? bars_texture : load_texture("BARS.bmp", false);
        if (bars_tex) {
            blit_subrect_opaque(bars_tex, 0, 0x14, 1, 3, layout.blood_x, layout.blood_y);
        } else {
            draw_rect(layout.blood_x, layout.blood_y, 1, 3, 255, 0, 0, 255, true);
        }
    }
}

void renderer_t::draw_shadow(SDL_Texture* shadow_texture, int32_t world_x, int32_t world_z,
                             int32_t camera_x, int32_t camera_y,
                             int32_t shadow_w, int32_t shadow_h) {
    if (!m_renderer || !shadow_texture) return;

    // Centered at world coordinate (world_x, world_z) on ground plane (y = 0)
    int32_t screen_x = world_x - camera_x - (shadow_w / 2);
    int32_t screen_y = world_z - camera_y - (shadow_h / 2);

    draw_sprite(shadow_texture, nullptr, screen_x, screen_y, false, 180);
}

void renderer_t::draw_background(const background_t* bg, int32_t camera_x, int32_t camera_y) {
    if (!m_renderer || !bg) return;

    static int32_t s_bg_anim_counter = 0;

    for (size_t i = 0; i < bg->layers.size(); ++i) {
        const auto& layer = bg->layers[i];

        // Animated layer cycle check (cc / c1 / c2 in FUN_0041a250)
        if (layer.cc > 0) {
            int32_t phase = s_bg_anim_counter % layer.cc;
            if (phase < layer.c1 || phase > layer.c2) {
                continue;
            }
        }

        int32_t draw_x = bg->calculate_layer_x(i, camera_x);
        int32_t draw_y = layer.y - camera_y;

        // Solid color fill rect layer (rect: / rect32: in FUN_0040c160 / FUN_0041a250)
        if (layer.is_rect) {
            const uint32_t rgb = layer.has_rgb24
                ? layer.rect_rgb
                : background_t::convert_rect16_to_rgb24(static_cast<uint32_t>(layer.rect_color));
            const uint8_t r = static_cast<uint8_t>((rgb >> 16) & 0xFFu);
            const uint8_t g = static_cast<uint8_t>((rgb >> 8)  & 0xFFu);
            const uint8_t b = static_cast<uint8_t>(rgb         & 0xFFu);
            draw_rect(draw_x, draw_y, layer.width, layer.height, r, g, b, 255, true);
            continue;
        }

        SDL_Texture* tex = load_texture(layer.path, layer.transparency != 0);
        if (!tex) continue;

        SDL_Rect src;
        SDL_Rect* p_src = nullptr;
        if (layer.has_rect && !layer.is_rect && layer.rect_w > 0 && layer.rect_h > 0) {
            src.x = layer.rect_x;
            src.y = layer.rect_y;
            src.w = layer.rect_w;
            src.h = layer.rect_h;
            p_src = &src;
        }

        // Horizontal loop tiling (layer.loop > 0 in FUN_0041a250)
        if (layer.loop > 0) {
            for (int32_t tx = draw_x; tx < 794; tx += layer.loop) {
                draw_sprite(tex, p_src, tx, draw_y, false);
            }
        } else {
            draw_sprite(tex, p_src, draw_x, draw_y, false);
        }
    }

    s_bg_anim_counter++;
}

// VERIFIED: LF2 0x0041a050
void renderer_t::draw_default_arena_bg(int32_t camera_x,
                                       SDL_Texture* sky_tex,
                                       SDL_Texture* building_tex,
                                       SDL_Texture* road_tex) {
    if (!m_renderer) return;

    if (sky_tex) {
        draw_sprite(sky_tex, nullptr, 0xfa - camera_x / 100, 0x78, false);
    }
    if (building_tex) {
        for (int32_t x = 0; x < 4000; x += 500) {
            draw_sprite(building_tex, nullptr, (x - (camera_x * 7) / 10) + 0x1e, 0xaf, false);
        }
    }

    fill_color_rect(0, 0x146, 0x31a, 0x14, 0x3f3f3f);
    fill_color_rect(0, 0x159, 0x31a, 0x9c, 0x575757);
    fill_color_rect(0, 0x1d7, 0x31a, 0x1e, 0x3f3f3f);
    fill_color_rect(0, 0x148, 0x31a, 2, 0x373737);

    for (int32_t px = (900 - camera_x) % 0x46; px < 0x319; px += 0x46) {
        fill_color_rect(px, 0x124, 1, 0x25, 0x577fa7);
        fill_color_rect(px + 1, 0x124, 1, 0x25, 0x2f4357);
    }

    fill_color_rect(0, 0x136, 0x31a, 1, 0x577fa7);
    fill_color_rect(0, 0x137, 0x31a, 1, 0x2f4357);
    fill_color_rect(0, 0x122, 0x31a, 1, 0x577fa7);
    fill_color_rect(0, 0x123, 0x31a, 1, 0x2f4357);

    if (road_tex) {
        for (int32_t rx = 0; rx < 0xc80; rx += 0x140) {
            draw_sprite(road_tex, nullptr, (rx - camera_x) + 10, 0x186, false);
        }
    }
}

// VERIFIED: LF2 0x00401250
void renderer_t::fill_surface(uint32_t rgb24) {
    if (!m_renderer) return;
    const uint8_t r = static_cast<uint8_t>((rgb24 >> 16) & 0xFFu);
    const uint8_t g = static_cast<uint8_t>((rgb24 >> 8)  & 0xFFu);
    const uint8_t b = static_cast<uint8_t>(rgb24         & 0xFFu);
    SDL_SetRenderDrawBlendMode(m_renderer, SDL_BLENDMODE_NONE);
    SDL_SetRenderDrawColor(m_renderer, r, g, b, 255);
    SDL_RenderClear(m_renderer);
}

// VERIFIED: LF2 0x00415160
void renderer_t::fill_color_rect(int32_t x, int32_t y, int32_t w, int32_t h, uint32_t rgb24) {
    const uint8_t r = static_cast<uint8_t>((rgb24 >> 16) & 0xFFu);
    const uint8_t g = static_cast<uint8_t>((rgb24 >> 8)  & 0xFFu);
    const uint8_t b = static_cast<uint8_t>(rgb24         & 0xFFu);
    draw_rect(x, y, w, h, r, g, b, 255, true);
}

void renderer_t::draw_rect(int32_t x, int32_t y, int32_t w, int32_t h,
                           uint8_t r, uint8_t g, uint8_t b, uint8_t a, bool filled) {
    if (!m_renderer || w <= 0 || h <= 0) return;
    SDL_Rect rect = { x, y, w, h };
    SDL_SetRenderDrawBlendMode(m_renderer, a < 255 ? SDL_BLENDMODE_BLEND : SDL_BLENDMODE_NONE);
    SDL_SetRenderDrawColor(m_renderer, r, g, b, a);
    if (filled) {
        SDL_RenderFillRect(m_renderer, &rect);
    } else {
        SDL_RenderDrawRect(m_renderer, &rect);
    }
}

void renderer_t::draw_text(const std::string& text, int32_t x, int32_t y,
                           uint8_t r, uint8_t g, uint8_t b, int32_t scale, bool shadow) {
    if (!m_renderer || text.empty()) return;
    if (scale < 1) scale = 1;

    if (shadow) {
        draw_text(text, x + scale, y + scale, 10, 10, 20, scale, false);
    }

    int32_t cur_x = x;
    int32_t cur_y = y;
    SDL_SetRenderDrawBlendMode(m_renderer, SDL_BLENDMODE_BLEND);
    SDL_SetRenderDrawColor(m_renderer, r, g, b, 255);

    for (char ch : text) {
        if (ch == '\n') {
            cur_x = x;
            cur_y += 10 * scale;
            continue;
        }
        if (ch < 32 || ch > 126) ch = '?';
        uint32_t idx = static_cast<uint32_t>(ch - 32);
        const uint8_t* glyph = FONT_8X8[idx];

        for (int row = 0; row < 8; ++row) {
            uint8_t bits = glyph[row];
            for (int col = 0; col < 8; ++col) {
                if (bits & (0x80 >> col)) {
                    if (scale == 1) {
                        SDL_RenderDrawPoint(m_renderer, cur_x + col, cur_y + row);
                    } else {
                        SDL_Rect pixel = { cur_x + col * scale, cur_y + row * scale, scale, scale };
                        SDL_RenderFillRect(m_renderer, &pixel);
                    }
                }
            }
        }
        cur_x += 8 * scale;
    }
}

// VERIFIED: LF2 0x00423940
size_t renderer_t::draw_text_box(std::string& text, int32_t x, int32_t y,
                                 int32_t max_cols, int32_t max_rows,
                                 int32_t font_style, bool show_cursor) {
    int32_t col = 0;
    int32_t row = 0;
    int32_t cur_x = x;
    int32_t cur_y = y;
    size_t idx = 0;

    uint8_t gr = 255, gg = 255, gb = 255;
    const bool valid_style = (font_style == 0 || font_style == 1 || font_style == 2);
    if (font_style == 0) {
        gr = 0; gg = 0; gb = 0;
    } else if (font_style == 2) {
        gr = 150; gg = 200; gb = 255;
    }

    auto draw_glyph_at = [&](int32_t gx, int32_t gy, char ch) {
        if (!m_renderer || !valid_style) return;
        if (ch < 32 || ch > 126) ch = '?';
        const uint8_t* glyph = FONT_8X8[static_cast<uint32_t>(ch - 32)];
        SDL_SetRenderDrawBlendMode(m_renderer, SDL_BLENDMODE_NONE);
        SDL_SetRenderDrawColor(m_renderer, gr, gg, gb, 255);
        for (int r = 0; r < 8; ++r) {
            const uint8_t bits = glyph[r];
            for (int c = 0; c < 8; ++c) {
                if (bits & (0x80 >> c)) {
                    SDL_RenderDrawPoint(m_renderer, gx + c, gy + r);
                }
            }
        }
    };

    while (idx < text.size()) {
        if (max_rows <= row) break;
        const char ch = text[idx];
        if (ch == '\n') {
            if (max_rows - 1 <= row) break;
            cur_y += 0x10;
            row += 1;
            col = 0;
            cur_x = x;
        } else {
            col += 1;
            draw_glyph_at(cur_x, cur_y, ch);
            cur_x += 8;
            if (max_cols <= col) {
                if (row < max_rows - 1) {
                    cur_y += 0x10;
                    row += 1;
                    col = 0;
                    cur_x = x;
                } else {
                    idx += 1;
                    break;
                }
            }
        }
        idx += 1;
    }

    text.resize(idx);
    if (show_cursor) {
        draw_glyph_at(cur_x, cur_y, '_');
    }
    return idx;
}

// VERIFIED: LF2 0x00423a70
size_t renderer_t::draw_text_shadow(std::string& text, int32_t x, int32_t y,
                                    int32_t max_cols, int32_t max_rows,
                                    int32_t font_style, bool show_cursor) {
    draw_text_box(text, x - 1, y + 1, max_cols, max_rows, 0,          show_cursor);
    draw_text_box(text, x - 1, y,     max_cols, max_rows, 0,          show_cursor);
    draw_text_box(text, x,     y + 1, max_cols, max_rows, 0,          show_cursor);
    return draw_text_box(text, x, y,  max_cols, max_rows, font_style, show_cursor);
}

// VERIFIED: LF2 0x00401290
void renderer_t::draw_text_opaque(const std::string& text, int32_t x, int32_t y,
                                  uint32_t bg_bgr, uint32_t fg_bgr, int32_t scale) {
    if (!m_renderer || text.empty()) return;
    if (scale < 1) scale = 1;

    const uint8_t bg_r = static_cast<uint8_t>(bg_bgr & 0xFFu);
    const uint8_t bg_g = static_cast<uint8_t>((bg_bgr >> 8)  & 0xFFu);
    const uint8_t bg_b = static_cast<uint8_t>((bg_bgr >> 16) & 0xFFu);

    const uint8_t fg_r = static_cast<uint8_t>(fg_bgr & 0xFFu);
    const uint8_t fg_g = static_cast<uint8_t>((fg_bgr >> 8)  & 0xFFu);
    const uint8_t fg_b = static_cast<uint8_t>((fg_bgr >> 16) & 0xFFu);

    draw_rect(x, y, static_cast<int32_t>(text.size()) * 8 * scale, 8 * scale,
              bg_r, bg_g, bg_b, 255, true);
    draw_text(text, x, y, fg_r, fg_g, fg_b, scale, false);
}

hud_panel_metrics_t renderer_t::compute_hud_panel_metrics(const global_t* world, uint32_t panel, int32_t counter_12) {
    hud_panel_metrics_t m{};
    m.panel_x = static_cast<int32_t>(panel & 3u) * 0xc6;
    m.panel_y = static_cast<int32_t>(panel >> 2u) * 0x36;
    if (!world || panel >= 8) {
        return m;
    }

    if (world->is_object_exists[panel] != 0) {
        m.obj_idx = static_cast<int32_t>(panel);
    } else if (world->is_object_exists[panel + 10] != 0) {
        m.obj_idx = static_cast<int32_t>(panel + 10);
    }

    if (m.obj_idx >= 0) {
        const object_t* obj = world->objects[m.obj_idx];
        if (obj && obj->hp > 0) {
            m.dark_hp_w = std::clamp((obj->dark_hp * 0x1f) / 0x7d, 0, 0x7c);
            m.hp_w = std::clamp((obj->hp * 0x1f) / 0x7d, 0, 0x7c);
            m.blink_heal = ((obj->curing_hp / 1000 == 1 || obj->heal_timer > 0) && ((counter_12 & 1) == 0));
            m.mp_w = std::clamp((obj->mp * 0x1f) / 0x7d, 0, 0x7c);
        }
    }
    return m;
}

// VERIFIED: LF2 0x0041ae60
void renderer_t::draw_hud_panels(const global_t* world, int32_t counter_12) {
    if (!m_renderer || !world) return;

    SDL_Texture* frame_tex = load_texture("FRAME.bmp", false);
    SDL_Texture* bars_tex = load_texture("BARS.bmp", false);

    for (uint32_t panel = 0; panel < 8; ++panel) {
        const hud_panel_metrics_t m = compute_hud_panel_metrics(world, panel, counter_12);
        if (frame_tex) {
            draw_sprite(frame_tex, nullptr, m.panel_x, m.panel_y, false);
        } else {
            draw_rect(m.panel_x, m.panel_y, 198, 54, 18, 28, 72, 255, true);
            draw_rect(m.panel_x, m.panel_y, 198, 54, 100, 130, 190, 255, false);
        }

        if (m.obj_idx < 0) continue;
        const object_t* obj = world->objects[m.obj_idx];
        if (!obj) continue;

        if (obj->file && obj->file->small[0] != '\0' && std::strcmp(obj->file->small, "none") != 0) {
            SDL_Texture* face_tex = load_texture(obj->file->small, false);
            if (face_tex) {
                draw_sprite(face_tex, nullptr, m.panel_x + 9, m.panel_y + 7, false);
            }
        }

        if (obj->hp > 0) {
            const int32_t bar_x = m.panel_x + 0x39;
            if (bars_tex) {
                if (m.dark_hp_w > 0) {
                    blit_subrect_opaque(bars_tex, 0, 0x1e, m.dark_hp_w, 10, bar_x, m.panel_y + 0x10);
                }
                if (m.hp_w > 0) {
                    blit_subrect_opaque(bars_tex, 0, 0x14, m.hp_w, 10, bar_x, m.panel_y + 0x10);
                    if (m.blink_heal) {
                        blit_subrect_opaque(bars_tex, 0, 0x28, m.hp_w, 10, bar_x, m.panel_y + 0x10);
                    }
                }
                blit_subrect_opaque(bars_tex, 0, 10, 0x7c, 10, bar_x, m.panel_y + 0x24);
                if (m.mp_w > 0) {
                    blit_subrect_opaque(bars_tex, 0, 0, m.mp_w, 10, bar_x, m.panel_y + 0x24);
                }
            } else {
                if (m.dark_hp_w > 0) draw_rect(bar_x, m.panel_y + 0x10, m.dark_hp_w, 10, 90, 0, 0, 255, true);
                if (m.hp_w > 0) draw_rect(bar_x, m.panel_y + 0x10, m.hp_w, 10, 255, 40, 40, 255, true);
                draw_rect(bar_x, m.panel_y + 0x24, 0x7c, 10, 10, 20, 60, 255, true);
                if (m.mp_w > 0) draw_rect(bar_x, m.panel_y + 0x24, m.mp_w, 10, 40, 120, 255, 255, true);
            }
        }
    }
}

void renderer_t::draw_hud(int32_t player_idx, int32_t hp, int32_t max_hp, int32_t mp, int32_t max_mp,
                          SDL_Texture* face_texture) {
    if (!m_renderer) return;

    int32_t base_x = 10 + player_idx * 195;
    int32_t base_y = 10;

    // 1. Portrait Frame (36x36)
    SDL_Rect portrait_rect = { base_x, base_y, 36, 36 };
    if (face_texture) {
        SDL_RenderCopy(m_renderer, face_texture, nullptr, &portrait_rect);
    } else {
        SDL_SetRenderDrawColor(m_renderer, 40, 40, 50, 255);
        SDL_RenderFillRect(m_renderer, &portrait_rect);
    }
    SDL_SetRenderDrawColor(m_renderer, 180, 180, 180, 255);
    SDL_RenderDrawRect(m_renderer, &portrait_rect);

    // 2. HP Bar (Red base, Yellow/Orange fill)
    int32_t bar_x = base_x + 42;
    int32_t hp_bar_y = base_y + 4;
    int32_t max_bar_w = 140;
    int32_t hp_bar_h = 11;

    SDL_Rect hp_bg = { bar_x, hp_bar_y, max_bar_w, hp_bar_h };
    SDL_SetRenderDrawColor(m_renderer, 80, 0, 0, 255);
    SDL_RenderFillRect(m_renderer, &hp_bg);

    if (max_hp > 0 && hp > 0) {
        int32_t cur_hp_w = std::min(max_bar_w, (hp * max_bar_w) / max_hp);
        SDL_Rect hp_fill = { bar_x, hp_bar_y, cur_hp_w, hp_bar_h };
        SDL_SetRenderDrawColor(m_renderer, 255, 170, 0, 255);
        SDL_RenderFillRect(m_renderer, &hp_fill);
    }
    SDL_SetRenderDrawColor(m_renderer, 220, 220, 220, 255);
    SDL_RenderDrawRect(m_renderer, &hp_bg);

    // 3. MP Bar (Dark blue base, Cyan/Blue fill)
    int32_t mp_bar_y = base_y + 19;
    int32_t mp_bar_h = 8;

    SDL_Rect mp_bg = { bar_x, mp_bar_y, max_bar_w, mp_bar_h };
    SDL_SetRenderDrawColor(m_renderer, 0, 0, 80, 255);
    SDL_RenderFillRect(m_renderer, &mp_bg);

    if (max_mp > 0 && mp > 0) {
        int32_t cur_mp_w = std::min(max_bar_w, (mp * max_bar_w) / max_mp);
        SDL_Rect mp_fill = { bar_x, mp_bar_y, cur_mp_w, mp_bar_h };
        SDL_SetRenderDrawColor(m_renderer, 0, 180, 255, 255);
        SDL_RenderFillRect(m_renderer, &mp_fill);
    }
    SDL_SetRenderDrawColor(m_renderer, 160, 160, 180, 255);
    SDL_RenderDrawRect(m_renderer, &mp_bg);
}

std::string renderer_t::format_hud_status(int32_t game_mode, int32_t stage_num, int32_t difficulty,
                                            bool show_hint, int32_t* out_x, int32_t* out_y) {
    std::string label;
    if (game_mode == 0) {
        label = "VS mode ";
    } else if (game_mode == 1) {
        label = (stage_num / 10 == 5) ? "Survival Stage " : "Stage mode ";
    } else if (game_mode == 2) {
        label = "1 on 1 ";
    } else if (game_mode == 3) {
        label = "2 on 2 ";
    } else if (game_mode == 4) {
        label = "Battle mode ";
    }

    if (difficulty == 0) {
        label += "(Difficult)";
    } else if (difficulty == 1) {
        label += "(Normal)";
    } else if (difficulty == 2) {
        label += "(Easy)";
    } else if (difficulty == -1) {
        label += "(CRAZY!)";
    }

    if (out_x) *out_x = static_cast<int32_t>(label.size()) * -8 + 0x316;
    if (out_y) *out_y = show_hint ? 0x1fe : 0x213;
    return label;
}

// VERIFIED: LF2 0x0041b130
void renderer_t::draw_hud_status(int32_t game_mode, int32_t stage_num, int32_t difficulty,
                                 bool show_hint, std::string* out_label,
                                 int32_t* out_x, int32_t* out_y) {
    int32_t x = 0;
    int32_t y = 0;
    const std::string label = format_hud_status(game_mode, stage_num, difficulty, show_hint, &x, &y);
    if (out_label) *out_label = label;
    if (out_x) *out_x = x;
    if (out_y) *out_y = y;

    if (m_renderer) {
        std::string draw_copy = label;
        draw_text_shadow(draw_copy, x, y, 0x40, 4, 1, false);
    }
}

} // namespace lf2

