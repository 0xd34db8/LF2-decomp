#include "app/hud_overlays.h"
#include "core/random.h"
#include "gameplay/entity.h"
#include <algorithm>
#include <cstdio>

namespace lf2 {

namespace {

std::string format_replay_time_segment(int32_t frames) {
    const int32_t secs = (frames + 15) / 30;
    char buf[32];
    if (secs < 3600) {
        std::snprintf(buf, sizeof(buf), "%02d:%02d", secs / 60, secs % 60);
    } else {
        std::snprintf(buf, sizeof(buf), "%02d:%02d:%02d",
                      secs / 3600, (secs % 3600) / 60, (secs % 3600) % 60);
    }
    return std::string(buf);
}

} // namespace

// VERIFIED: LF2 0x0041b390
replay_hud_layout_t render_replay_hud(renderer_t* renderer,
                                      int32_t game_mode,
                                      int32_t total_frames,
                                      int32_t cur_frame,
                                      const std::string& author,
                                      const std::string& info) {
    replay_hud_layout_t out{};
    int32_t y = (game_mode == 4) ? 0x9b : 0x85;

    if (author != "<No name>") {
        out.show_author = true;
        out.author_y = y;
        out.author_text = author;
        if (renderer && renderer->get_sdl_renderer()) {
            renderer->draw_text("Author:", 10, y, 255, 255, 255, 1, true);
            renderer->draw_text(author, 0x4b, y, 255, 255, 255, 1, true);
        }
        y += 0x16;
    }

    if (info != "<No info>") {
        out.show_info = true;
        out.info_y = y;
        out.info_text = info;
        if (renderer && renderer->get_sdl_renderer()) {
            renderer->draw_text("  Info:", 10, y, 255, 255, 255, 1, true);
            renderer->draw_text(info, 0x4b, y, 255, 255, 255, 1, true);
        }
    }

    out.timer_text = format_replay_time_segment(cur_frame) + " / " + format_replay_time_segment(total_frames);
    if (renderer && renderer->get_sdl_renderer()) {
        renderer->draw_text(out.timer_text, 5, 0x1fe, 255, 255, 255, 1, true);
    }
    return out;
}

std::string format_battle_formation(int32_t formation, int32_t ratio_mode, int32_t defense) {
    std::string out;
    if (formation == 0) out = "Zero";
    else if (formation == 1) out = "Balanced";
    else if (formation == 2) out = "Inferior";
    else if (formation == 3) out = "Ranged attack";
    else if (formation == 4) out = "Melee attack";
    else if (formation == 5) out = "Giant";
    else if (formation == 6) out = "Full";

    if (formation >= 1 && formation <= 5) {
        if (ratio_mode == 0) out += "(S)";
        else if (ratio_mode == 1) out += "(M)";
        else if (ratio_mode == 2) out += "(L)";
    }

    if (defense != 100) {
        if (formation != -1) {
            out += "    ";
        }
        char buf[64];
        std::snprintf(buf, sizeof(buf), "Defense: %d.%d", defense / 100, (defense % 100) / 10);
        out += buf;
    }
    return out;
}

// VERIFIED: LF2 0x0043a860
battle_hud_result_t render_battle_mode_hud(renderer_t* renderer,
                                           global_t* world,
                                           battle_hud_context_t& ctx) {
    battle_hud_result_t res{};
    if (!world) return res;

    int32_t active_counts[22] = {};
    int32_t reserve_totals[2] = { 0, 0 };

    for (uint32_t idx = 0; idx < MAX_OBJECTS; ++idx) {
        if (world->is_object_exists[idx] == 0) continue;
        object_t* obj = world->objects[idx];
        if (!obj || !obj->file) continue;

        if (obj->player_index > 0 && obj->player_index < 3 && idx > 19) {
            const int32_t team_idx = obj->player_index - 1;
            const int32_t fid = static_cast<int32_t>(obj->file->id);
            if ((static_cast<uint32_t>(fid - 0x1e) < 10U && fid != 0x26) || fid == 0x7a || fid == 0x7b) {
                for (int32_t slot = 0; slot < ctx.slot_count && slot < 11; ++slot) {
                    if (ctx.unit_ids[slot] == fid) {
                        const int32_t cell = team_idx * ctx.slot_count + slot;
                        if (cell >= 0 && cell < 22) {
                            active_counts[cell] += 1;
                        }
                    }
                }
            }
        }

        if (obj->file->type == TYPE_CHARACTER && obj->hp > 0) {
            if (obj->team == 1) {
                res.team1_men += 1;
                res.team1_hp += obj->hp;
            } else {
                res.team2_men += 1;
                res.team2_hp += obj->hp;
            }
        }
    }

    if (ctx.slot_count > 0 && ctx.file_templates != nullptr) {
        for (int32_t team_base = 0; team_base <= ctx.slot_count; team_base += ctx.slot_count) {
            const int32_t team_idx = team_base / ctx.slot_count;
            for (int32_t slot = 0; slot < ctx.slot_count && slot < 11; ++slot) {
                const int32_t cell = team_base + slot;
                if (cell < 0 || cell >= 22) continue;

                if (ctx.reserve_counts[cell] > 0 && active_counts[cell] < ctx.active_caps[cell]) {
                    int32_t free_slot = -1;
                    for (int32_t cand = 20; cand < static_cast<int32_t>(MAX_OBJECTS); ++cand) {
                        if (world->is_object_exists[cand] == 0) {
                            free_slot = cand;
                            break;
                        }
                    }
                    if (free_slot >= 0) {
                        const int32_t want_id = ctx.unit_ids[slot];
                        for (int32_t f = 0; f < ctx.file_count; ++f) {
                            file_t* tpl = ctx.file_templates[f];
                            if (tpl != nullptr && static_cast<int32_t>(tpl->id) == want_id) {
                                object_t* obj = world->objects[free_slot];
                                if (!obj) break;

                                world->is_object_exists[free_slot] = 1;
                                object_init(obj);
                                obj->file = tpl;
                                obj->x_position = 350.0;
                                obj->weapon_hp = tpl->weapon_hp;
                                obj->y_position = 0.0;
                                obj->z_position = 300.0;

                                const int32_t z_span = ctx.bg_zmax - ctx.bg_zmin;
                                const int32_t rz = (z_span > 0) ? lf2_random(0x128, z_span) : 0;
                                obj->z = rz + ctx.bg_zmin;
                                if (team_base == 0) {
                                    obj->x = (tpl->type != TYPE_CHARACTER) ? 50 : -100;
                                } else {
                                    obj->x = (tpl->type == TYPE_CHARACTER) ? (ctx.bg_width + 100) : (ctx.bg_width - 50);
                                }
                                obj->x_position = static_cast<double>(obj->x);
                                obj->z_position = static_cast<double>(obj->z);

                                int32_t hp_val = 500;
                                if (team_base == 0 && tpl->type == TYPE_CHARACTER) {
                                    obj->pic_no_gain = (want_id == 0x25) ? 0x72 : 0x8c;
                                    goto assign_troop_hp;
                                } else if (want_id == 0x24) {
                                    hp_val = 0xfa;
                                } else {
                                    if (want_id == 0x25 || want_id == 0x23 || want_id == 0x20) {
assign_troop_hp:
                                        hp_val = 200;
                                    }
                                    if (want_id == 0x27 || want_id == 0x21) hp_val = 0x96;
                                    if (want_id == 0x22) {
                                        hp_val = 100;
                                    } else {
                                        if (want_id == 0x1f || want_id == 0x1e) hp_val = 0x32;
                                        if (want_id == 0x7a) hp_val = 200;
                                    }
                                }

                                obj->mp = 500;
                                obj->dark_hp = hp_val;
                                obj->hp = hp_val;
                                obj->max_hp = hp_val;
                                obj->owner = static_cast<uint32_t>(free_slot);

                                if (tpl->type == TYPE_CHARACTER || tpl->type == TYPE_CRIMINAL) {
                                    obj->blink_time = 0x14;
                                    obj->facing = (ctx.bg_width / 2 < obj->x) ? 1 : 0;
                                    obj->team = team_idx + 1;
                                    obj->player_index = team_idx + 1;
                                    obj->y = -300;
                                    obj->y_position = static_cast<double>(obj->y);
                                    obj->z_velocity = 0.0;
                                } else {
                                    obj->blink_time = 0;
                                    obj->team = 0;
                                    obj->player_index = team_idx + 1;
                                    obj->y = -300;
                                    obj->y_position = static_cast<double>(obj->y);
                                }
                                ctx.reserve_counts[cell] -= 1;
                                res.spawned_count += 1;
                                break;
                            }
                        }
                    }
                }
            }
        }
    }

    const int32_t trooploop = ctx.slot_count - 2;
    for (int32_t t = 0; t < 2; ++t) {
        if (trooploop > 0 && ctx.slot_count > 0) {
            int32_t sum = reserve_totals[t];
            const int32_t base = t * ctx.slot_count;
            for (int32_t i = 0; i < trooploop && (base + i) < 22; ++i) {
                sum += ctx.reserve_counts[base + i];
            }
            reserve_totals[t] = sum;
        }
    }

    res.team1_reserve_total = reserve_totals[0];
    res.team2_reserve_total = reserve_totals[1];

    ctx.battle_over = 1;
    if (reserve_totals[0] > 0 && reserve_totals[1] > 0) {
        ctx.battle_over = 0;
    }
    if (res.team1_men > 0 && res.team2_men > 0) {
        ctx.battle_over = 0;
    }

    char line_buf[128];
    std::snprintf(line_buf, sizeof(line_buf), "Man: %3d     HP: %4d     Reserve: %3d     Die: %3d",
                  res.team1_men, res.team1_hp, reserve_totals[0], ctx.team1_kills_or_deaths);
    res.team1_line = line_buf;

    std::snprintf(line_buf, sizeof(line_buf), "Man: %3d     HP: %4d     Reserve: %3d     Die: %3d",
                  res.team2_men, res.team2_hp, reserve_totals[1], ctx.team2_kills_or_deaths);
    res.team2_line = line_buf;

    res.team1_formation_line = format_battle_formation(ctx.team1_formation, ctx.team1_ratio_mode, ctx.team1_defense);
    res.team2_formation_line = format_battle_formation(ctx.team2_formation, ctx.team2_ratio_mode, ctx.team2_defense);
    res.team2_formation_x = static_cast<int32_t>(res.team2_formation_line.size()) * -8 + 0x311;

    if (renderer && renderer->get_sdl_renderer()) {
        renderer->draw_text_opaque(res.team1_line, 10, 0x6e, 0, 0x00ffb294u, 1);
        renderer->draw_text_opaque(res.team2_line, 0x1c2, 0x6e, 0, 0x00ada6ffu, 1);
        renderer->draw_text(res.team1_formation_line, 10, 0x85, 255, 255, 255, 1, true);
        renderer->draw_text(res.team2_formation_line, res.team2_formation_x, 0x85, 255, 255, 255, 1, true);
    }

    return res;
}

// VERIFIED: LF2 0x00438ad0
void draw_border_rect(renderer_t& renderer, int32_t x, int32_t y, int32_t w, int32_t h, uint32_t rgb24) {
    renderer.fill_color_rect(x + 1, y, w - 2, 1, rgb24);
    renderer.fill_color_rect(x + 1, y - 1 + h, w - 2, 1, rgb24);
    renderer.fill_color_rect(x, y + 1, 1, h - 2, rgb24);
    renderer.fill_color_rect(x - 1 + w, y + 1, 1, h - 2, rgb24);
}

// VERIFIED: LF2 0x004389a0
void draw_select_rect(renderer_t& renderer, int32_t x, int32_t y, int32_t w, int32_t h,
                      uint32_t rgb24, uint32_t& anim_counter) {
    anim_counter = (anim_counter + 1u) & 3u;
    if (anim_counter < 2u) {
        draw_border_rect(renderer, x, y, w, h, rgb24);
        return;
    }
    renderer.fill_color_rect(x, y - 1, w, 1, rgb24);
    renderer.fill_color_rect(x, y + h, w, 1, rgb24);
    renderer.fill_color_rect(x - 1, y, 1, h, rgb24);
    renderer.fill_color_rect(x + w, y, 1, h, rgb24);
    renderer.fill_color_rect(x, y, w, 1, rgb24);
    renderer.fill_color_rect(x, y + h - 1, w, 1, rgb24);
    renderer.fill_color_rect(x, y, 1, h, rgb24);
    renderer.fill_color_rect(x + w - 1, y, 1, h, rgb24);
}

// VERIFIED: LF2 0x00423840
SDL_Texture* menu_bg_load(renderer_t& renderer, menu_bg_state_t& state, uint32_t tick_ms) {
    menu_bg_free(renderer, state);
    const uint32_t slot = (tick_ms % 13u) + 1u;
    state.bg_index = static_cast<int32_t>(slot);
    state.resource_name = "MENU_BACK" + std::to_string(slot);
    state.texture = renderer.load_texture(state.resource_name, false);
    return state.texture;
}

// VERIFIED: LF2 0x00423910
void menu_bg_free(renderer_t& renderer, menu_bg_state_t& state) {
    if (!state.resource_name.empty()) {
        renderer.release_texture(state.resource_name);
    }
    state.resource_name.clear();
    state.texture = nullptr;
    state.bg_index = 0;
}

// VERIFIED: LF2 0x0043d230
bool lf2_pump_one_event(SDL_Event* out_event) {
    SDL_Event ev{};
    if (SDL_PollEvent(&ev) != 0) {
        if (out_event) {
            *out_event = ev;
        }
        return true;
    }
    return false;
}

// VERIFIED: LF2 0x0043e8e0
bool load_game_art_clear(renderer_t& renderer, uint32_t* out_pixel_format) {
    SDL_Renderer* sdl_r = renderer.get_sdl_renderer();
    if (!sdl_r) return false;

    SDL_RendererInfo info{};
    if (SDL_GetRendererInfo(sdl_r, &info) == 0 && out_pixel_format != nullptr && info.num_texture_formats > 0) {
        *out_pixel_format = info.texture_formats[0];
    }
    renderer.fill_surface(0);
    return true;
}

// VERIFIED: LF2 0x0043e940
int present_backbuffer(renderer_t& renderer, int present_mode) {
    if (present_mode >= 1 && present_mode <= 3) {
        if (SDL_Renderer* sdl_r = renderer.get_sdl_renderer()) {
            SDL_RenderPresent(sdl_r);
        }
        return 0;
    }
    return present_mode;
}

// VERIFIED: LF2 0x004242e0
bool loading_progress_tick(loading_progress_state_t& state,
                           renderer_t* renderer,
                           const char* status_text,
                           uint32_t now_ms,
                           bool pump_events) {
    if (state.last_tick_ms == 0) {
        state.last_tick_ms = now_ms;
    }

    const uint32_t elapsed = now_ms - state.last_tick_ms;
    if (elapsed < 0x22u) {
        const int32_t wait_ms = static_cast<int32_t>(state.last_tick_ms - now_ms) + 0x21;
        state.last_wait_ms = (wait_ms > 0) ? ((wait_ms > 5) ? 5 : wait_ms) : 0;
        return false;
    }
    if (elapsed > 100u) {
        state.last_tick_ms = now_ms - 100u;
    }
    state.last_tick_ms += 0x21u;
    state.last_wait_ms = 0;

    state.pulse_phase = (state.pulse_phase + 1) % 10;
    uint32_t text_color = 0xffb4b4u;
    if (state.pulse_phase < 2) {
        text_color = 0xff6464u;
    } else if (static_cast<uint32_t>(state.pulse_phase - 5) < 3u) {
        text_color = 0xffffffu;
    }
    state.last_text_color = text_color;

    state.clamped_cursor_y = (state.mouse_y + 2 > 0x217) ? 0x217 : (state.mouse_y + 2);
    state.clamped_cursor_x = (state.mouse_x > 0x307) ? 0x307 : state.mouse_x;

    if (renderer && renderer->get_sdl_renderer()) {
        if (state.bg_texture) {
            renderer->draw_sprite(state.bg_texture, nullptr, 0, 0, false);
        }
        if (status_text && status_text[0] != '\0') {
            renderer->draw_text_opaque(status_text, 0x260, 0x3c, 0x601b0du, text_color, 1);
        }
        if (state.cursor_texture) {
            renderer->draw_sprite(state.cursor_texture, nullptr, state.clamped_cursor_x, state.clamped_cursor_y, false);
        }
        present_backbuffer(*renderer, state.present_mode);
    }

    if (pump_events) {
        lf2_pump_one_event(nullptr);
    }
    return true;
}

} // namespace lf2
