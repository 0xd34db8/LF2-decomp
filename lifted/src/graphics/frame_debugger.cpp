#include "graphics/frame_debugger.h"
#include <cstdio>
#include <cstring>

namespace lf2 {

// VERIFIED: LF2 0x00415140
bool lf2_consume_key_press(uint8_t* key_states, int vk_code, size_t table_len) {
    if (!key_states || vk_code < 0 || static_cast<size_t>(vk_code) >= table_len) {
        return false;
    }
    if (key_states[vk_code] == 'd') {
        key_states[vk_code] = 'u';
        return true;
    }
    return false;
}

// VERIFIED: LF2 0x004151d0
void frame_debugger_step(frame_debugger_state_t& state,
                         renderer_t& renderer,
                         file_t* file,
                         uint8_t key_states[256],
                         file_t* heavy_file,
                         file_t* light_file,
                         file_t* throw_file,
                         std::function<void()> on_save) {
    if (!file || !key_states) return;

    state.blink_toggle = (state.blink_toggle + 1u) & 1u;

    if (!state.initialized) {
        state.initialized = true;
        std::memset(&state.preview_obj, 0, sizeof(state.preview_obj));
        state.preview_obj.file = file;
    }

    if (lf2_consume_key_press(key_states, 0x22)) {
        for (int steps = 0; steps < static_cast<int>(MAX_FRAMES); ++steps) {
            state.frame_idx = (state.frame_idx + 1 > 399) ? 0 : (state.frame_idx + 1);
            if (file->frames[state.frame_idx].present != 0) break;
        }
    }

    if (lf2_consume_key_press(key_states, 0x21)) {
        for (int steps = 0; steps < static_cast<int>(MAX_FRAMES); ++steps) {
            state.frame_idx = (state.frame_idx - 1 < 0) ? 399 : (state.frame_idx - 1);
            if (file->frames[state.frame_idx].present != 0) break;
        }
    }

    if (lf2_consume_key_press(key_states, 0x41)) {
        state.weapon_type = (state.weapon_type + 1) % 3;
    }
    if (lf2_consume_key_press(key_states, 0x53) && on_save) {
        on_save();
    }
    if (lf2_consume_key_press(key_states, 0x4D)) {
        state.box_mode = 1 - state.box_mode;
    }
    if (lf2_consume_key_press(key_states, 0x4E)) {
        state.point_mode = (state.point_mode + 1) % 5;
    }

    if (lf2_consume_key_press(key_states, 0x0D)) {
        state.preview_obj.frame_id1 = static_cast<uint32_t>(state.frame_idx);
        state.preview_obj.wait_counter = 0;
    }

    // Advance preview frame counter using file frame wait duration
    {
        uint32_t pfid = state.preview_obj.frame_id1;
        if (pfid < MAX_FRAMES && file->frames[pfid].present != 0) {
            state.preview_obj.wait_counter += 1;
            if (state.preview_obj.wait_counter > static_cast<int32_t>(file->frames[pfid].wait)) {
                state.preview_obj.wait_counter = 0;
                const int32_t nxt = file->frames[pfid].next;
                if (nxt >= 0 && static_cast<uint32_t>(nxt) < MAX_FRAMES) {
                    state.preview_obj.frame_id1 = static_cast<uint32_t>(nxt);
                }
            }
        }
    }

    int32_t fid = state.frame_idx;
    if (fid < 0 || static_cast<uint32_t>(fid) >= MAX_FRAMES) {
        fid = 0;
        state.frame_idx = 0;
    }
    frame_t* cur = &file->frames[fid];

    if (state.point_mode == 0) {
        if (lf2_consume_key_press(key_states, 0x26)) cur->centery += 1;
        if (lf2_consume_key_press(key_states, 0x28)) cur->centery -= 1;
        if (lf2_consume_key_press(key_states, 0x25)) cur->centerx += 1;
        if (lf2_consume_key_press(key_states, 0x27)) cur->centerx -= 1;
    } else if (state.point_mode == 1) {
        if (lf2_consume_key_press(key_states, 0x43)) {
            cur->cpoint.kind = (cur->cpoint.kind + 1) % 3;
        }
        if (key_states[0x26] == 'd') cur->cpoint.y -= 1;
        if (key_states[0x28] == 'd') cur->cpoint.y += 1;
        if (key_states[0x25] == 'd') cur->cpoint.x -= 1;
        if (key_states[0x27] == 'd') cur->cpoint.x += 1;
        if (lf2_consume_key_press(key_states, 0xDB)) {
            cur->cpoint.vaction -= 1;
            if (cur->cpoint.vaction < 0x82) cur->cpoint.vaction = 0x90;
        }
        if (lf2_consume_key_press(key_states, 0xDD)) {
            cur->cpoint.vaction += 1;
            if (cur->cpoint.vaction > 0x90) cur->cpoint.vaction = 0x82;
        }
    } else if (state.point_mode == 2) {
        if (lf2_consume_key_press(key_states, 0x57)) {
            cur->wpoint.kind = (cur->wpoint.kind + 1) % 3;
        }
        if (cur->wpoint.x == 0 && cur->wpoint.y == 0 && fid > 0) {
            const frame_t& prev = file->frames[fid - 1];
            cur->wpoint.x = prev.wpoint.x;
            cur->wpoint.y = prev.wpoint.y;
            cur->wpoint.weaponact = prev.wpoint.weaponact;
        }
        if (key_states[0x26] == 'd') cur->wpoint.y -= 1;
        if (key_states[0x28] == 'd') cur->wpoint.y += 1;
        if (key_states[0x25] == 'd') cur->wpoint.x -= 1;
        if (key_states[0x27] == 'd') cur->wpoint.x += 1;
        if (lf2_consume_key_press(key_states, 0xDB)) {
            cur->wpoint.weaponact -= 1;
            if (state.weapon_type == 1) {
                cur->wpoint.weaponact = 10;
            } else if (state.weapon_type == 0 && static_cast<int32_t>(cur->wpoint.weaponact) < 0x14) {
                cur->wpoint.weaponact = 0x23;
            }
        }
        if (lf2_consume_key_press(key_states, 0xDD)) {
            cur->wpoint.weaponact += 1;
            if (state.weapon_type == 1) {
                cur->wpoint.weaponact = 10;
            } else if (state.weapon_type == 0 && static_cast<int32_t>(cur->wpoint.weaponact) > 0x23) {
                cur->wpoint.weaponact = 0x14;
            }
        }
    } else if (state.point_mode == 3) {
        if (key_states[0x26] == 'd') cur->opoint.y -= 1;
        if (key_states[0x28] == 'd') cur->opoint.y += 1;
        if (key_states[0x25] == 'd') cur->opoint.x -= 1;
        if (key_states[0x27] == 'd') cur->opoint.x += 1;
    } else if (state.point_mode == 4) {
        if (key_states[0x26] == 'd') cur->bpoint._unknown -= 1;
        if (key_states[0x28] == 'd') cur->bpoint._unknown += 1;
        if (key_states[0x25] == 'd') cur->bpoint.y -= 1;
        if (key_states[0x27] == 'd') cur->bpoint.y += 1;
        if (lf2_consume_key_press(key_states, 0x42)) {
            if (cur->bpoint.y == 0) {
                cur->bpoint.y = 1;
                if (fid > 0 && file->frames[fid - 1].bpoint.y > 0) {
                    cur->bpoint.y = file->frames[fid - 1].bpoint.y;
                    cur->bpoint._unknown = file->frames[fid - 1].bpoint._unknown;
                }
            } else {
                cur->bpoint.y = 0;
            }
        }
    }

    if (lf2_consume_key_press(key_states, 0x6B)) cur->wait += 1;
    if (lf2_consume_key_press(key_states, 0x6D) && cur->wait > 0) {
        cur->wait -= 1;
    }

    if (state.box_mode == 0) {
        if (lf2_consume_key_press(key_states, 0x2D)) {
            if (cur->itrs == nullptr) {
                cur->itrs = new itr_t[5]();
            }
            if (cur->itrs_size < 5) {
                itr_t* it = &cur->itrs[cur->itrs_size];
                std::memset(it, 0, sizeof(*it));
                it->w = 10;
                it->h = 10;
                cur->itrs_size += 1;
                state.selected_itr = static_cast<int32_t>(cur->itrs_size) - 1;
            }
        }
        if (lf2_consume_key_press(key_states, 0x2E) && cur->itrs != nullptr && cur->itrs_size > 0) {
            const int32_t n = static_cast<int32_t>(cur->itrs_size);
            if (state.selected_itr < n - 1) {
                for (int32_t k = state.selected_itr; k + 1 < n; ++k) {
                    cur->itrs[k] = cur->itrs[k + 1];
                }
            } else {
                state.selected_itr -= 1;
            }
            cur->itrs_size -= 1;
        }
        if (lf2_consume_key_press(key_states, 0x4B) && cur->itrs != nullptr &&
            cur->itrs_size > 0 && state.selected_itr >= 0 &&
            state.selected_itr < static_cast<int32_t>(cur->itrs_size)) {
            cur->itrs[state.selected_itr].kind = (cur->itrs[state.selected_itr].kind + 1) % 7;
        }
    } else if (state.box_mode == 1) {
        if (lf2_consume_key_press(key_states, 0x2D)) {
            if (cur->bdys == nullptr) {
                cur->bdys = new bdy_t[5]();
            }
            if (cur->bdys_size < 5) {
                bdy_t* bd = &cur->bdys[cur->bdys_size];
                std::memset(bd, 0, sizeof(*bd));
                bd->w = 10;
                bd->h = 10;
                cur->bdys_size += 1;
                state.selected_bdy = static_cast<int32_t>(cur->bdys_size) - 1;
            }
        }
        if (lf2_consume_key_press(key_states, 0x2E) && cur->bdys != nullptr && cur->bdys_size > 0) {
            const int32_t n = static_cast<int32_t>(cur->bdys_size);
            if (state.selected_bdy < n - 1) {
                for (int32_t k = state.selected_bdy; k + 1 < n; ++k) {
                    cur->bdys[k] = cur->bdys[k + 1];
                }
            } else {
                state.selected_bdy -= 1;
            }
            cur->bdys_size -= 1;
        }
        if (lf2_consume_key_press(key_states, 0x4B) && cur->bdys != nullptr &&
            cur->bdys_size > 0 && state.selected_bdy >= 0 &&
            state.selected_bdy < static_cast<int32_t>(cur->bdys_size)) {
            cur->bdys[state.selected_bdy].kind = (cur->bdys[state.selected_bdy].kind + 1) & 3u;
        }
    }

    if (cur->centerx == 0 && cur->centery == 0) {
        cur->centerx = renderer_t::get_frame_width(file, fid) / 2;
        cur->centery = renderer_t::get_frame_height(file, fid);
    }

    renderer.draw_frame(file, static_cast<uint32_t>(fid), 200, 200, 0, FACING_RIGHT, 0, 0, 0);

    char msg[300];
    std::snprintf(msg, sizeof(msg), "%d   %.4s", fid, cur->name);
    renderer.draw_text_opaque(msg, 200 - cur->centerx, 0xa6 - cur->centery, 0, 0xffffff, 1);
    std::snprintf(msg, sizeof(msg), "wait: %u   next: %d", cur->wait, cur->next);
    renderer.draw_text_opaque(msg, 200 - cur->centerx, 0xb7 - cur->centery, 0, 0xffffff, 1);

    if (state.preview_obj.frame_id1 < MAX_FRAMES) {
        renderer.draw_frame(file, state.preview_obj.frame_id1, 400, 200, 0, FACING_RIGHT, 0, 0, 0);
    }

    if (cur->itrs != nullptr && cur->itrs_size > 0 && state.box_mode == 0) {
        if (state.mouse_rbutton == 1 && state.prev_rbutton_itr == 0) {
            state.selected_itr = (state.selected_itr + 1) % static_cast<int32_t>(cur->itrs_size);
        }
        if (state.mouse_lbutton == 1) {
            if (state.prev_lbutton_itr == 0) {
                state.itr_drag_x0 = state.mouse_x;
                state.itr_drag_y0 = state.mouse_y;
            } else if (state.prev_lbutton_itr == 1 &&
                       state.selected_itr >= 0 &&
                       state.selected_itr < static_cast<int32_t>(cur->itrs_size)) {
                const int32_t x0 = (state.mouse_x < state.itr_drag_x0) ? state.mouse_x : state.itr_drag_x0;
                const int32_t w0 = (state.mouse_x < state.itr_drag_x0) ? (state.itr_drag_x0 - state.mouse_x) : (state.mouse_x - state.itr_drag_x0);
                const int32_t y0 = (state.mouse_y < state.itr_drag_y0) ? state.mouse_y : state.itr_drag_y0;
                const int32_t h0 = (state.mouse_y < state.itr_drag_y0) ? (state.itr_drag_y0 - state.mouse_y) : (state.mouse_y - state.itr_drag_y0);
                itr_t* it = &cur->itrs[state.selected_itr];
                it->x = cur->centerx - 200 + x0;
                it->y = cur->centery - 200 + y0;
                it->w = w0 + 1;
                it->h = h0 + 1;
            }
        }
        state.prev_lbutton_itr = state.mouse_lbutton;
        state.prev_rbutton_itr = state.mouse_rbutton;
    }

    if (cur->bdys != nullptr && cur->bdys_size > 0 && state.box_mode == 1) {
        if (state.mouse_rbutton == 1 && state.prev_rbutton_bdy == 0) {
            state.selected_bdy = (state.selected_bdy + 1) % static_cast<int32_t>(cur->bdys_size);
        }
        if (state.mouse_lbutton == 1) {
            if (state.prev_lbutton_bdy == 0) {
                state.bdy_drag_x0 = state.mouse_x;
                state.bdy_drag_y0 = state.mouse_y;
            } else if (state.prev_lbutton_bdy == 1 &&
                       state.selected_bdy >= 0 &&
                       state.selected_bdy < static_cast<int32_t>(cur->bdys_size)) {
                const int32_t x0 = (state.mouse_x < state.bdy_drag_x0) ? state.mouse_x : state.bdy_drag_x0;
                const int32_t w0 = (state.mouse_x < state.bdy_drag_x0) ? (state.bdy_drag_x0 - state.mouse_x) : (state.mouse_x - state.bdy_drag_x0);
                const int32_t y0 = (state.mouse_y < state.bdy_drag_y0) ? state.mouse_y : state.bdy_drag_y0;
                const int32_t h0 = (state.mouse_y < state.bdy_drag_y0) ? (state.bdy_drag_y0 - state.mouse_y) : (state.mouse_y - state.bdy_drag_y0);
                bdy_t* bd = &cur->bdys[state.selected_bdy];
                bd->x = cur->centerx - 200 + x0;
                bd->y = cur->centery - 200 + y0;
                bd->w = w0 + 1;
                bd->h = h0 + 1;
            }
        }
        state.prev_lbutton_bdy = state.mouse_lbutton;
        state.prev_rbutton_bdy = state.mouse_rbutton;
    }

    if (state.point_mode != 2 && state.point_mode != 4 && state.blink_toggle > 0) {
        if (state.box_mode == 0 && cur->bdys != nullptr) {
            for (uint32_t i = 0; i < cur->bdys_size; ++i) {
                const bdy_t& bd = cur->bdys[i];
                renderer.fill_color_rect((bd.x - cur->centerx) + 200, (bd.y - cur->centery) + 200, bd.w, bd.h, 0x0000ff);
                renderer.fill_color_rect((bd.x - cur->centerx) + 0xc9, (bd.y - cur->centery) + 0xc9, bd.w - 2, bd.h - 2, 0x000090);
            }
        }
        if (cur->itrs != nullptr) {
            for (uint32_t i = 0; i < cur->itrs_size; ++i) {
                const itr_t& it = cur->itrs[i];
                renderer.fill_color_rect((it.x - cur->centerx) + 200, (it.y - cur->centery) + 200, it.w, it.h, 0xff0000);
                renderer.fill_color_rect((it.x - cur->centerx) + 0xc9, (it.y - cur->centery) + 0xc9, it.w - 2, it.h - 2, 0x900000);
            }
        }
        if (state.box_mode == 0 && cur->itrs != nullptr && cur->itrs_size > 0 &&
            state.selected_itr >= 0 && state.selected_itr < static_cast<int32_t>(cur->itrs_size)) {
            const itr_t& sel = cur->itrs[state.selected_itr];
            renderer.fill_color_rect((sel.x - cur->centerx) + 200, (sel.y - cur->centery) + 200, sel.w, sel.h, 0xffffff);
            renderer.fill_color_rect((sel.x - cur->centerx) + 0xc9, (sel.y - cur->centery) + 0xc9, sel.w - 2, sel.h - 2, 0xc80000);
        }
        if (state.box_mode == 1 && cur->bdys != nullptr) {
            for (uint32_t i = 0; i < cur->bdys_size; ++i) {
                const bdy_t& bd = cur->bdys[i];
                renderer.fill_color_rect((bd.x - cur->centerx) + 200, (bd.y - cur->centery) + 200, bd.w, bd.h, 0x0000ff);
                renderer.fill_color_rect((bd.x - cur->centerx) + 0xc9, (bd.y - cur->centery) + 0xc9, bd.w - 2, bd.h - 2, 0x000090);
            }
            if (cur->bdys_size > 0 && state.selected_bdy >= 0 && state.selected_bdy < static_cast<int32_t>(cur->bdys_size)) {
                const bdy_t& sel = cur->bdys[state.selected_bdy];
                renderer.fill_color_rect((sel.x - cur->centerx) + 200, (sel.y - cur->centery) + 200, sel.w, sel.h, 0xffffff);
                renderer.fill_color_rect((sel.x - cur->centerx) + 0xc9, (sel.y - cur->centery) + 0xc9, sel.w - 2, sel.h - 2, 200);
            }
        }
    }

    state.last_status_line.clear();
    if (state.box_mode == 0) {
        if (cur->itrs != nullptr && cur->itrs_size > 0 && state.selected_itr >= 0 &&
            state.selected_itr < static_cast<int32_t>(cur->itrs_size)) {
            std::snprintf(msg, sizeof(msg), "itr mode   no: %u   kind: %d", cur->itrs_size, cur->itrs[state.selected_itr].kind);
            state.last_status_line = msg;
        }
    } else if (cur->bdys != nullptr && cur->bdys_size > 0 && state.selected_bdy >= 0 &&
               state.selected_bdy < static_cast<int32_t>(cur->bdys_size)) {
        std::snprintf(msg, sizeof(msg), "bdy mode   no: %u   kind: %u", cur->bdys_size, cur->bdys[state.selected_bdy].kind);
        state.last_status_line = msg;
    }
    if (!state.last_status_line.empty()) {
        renderer.draw_text_opaque(state.last_status_line, 0, 0x32, 0, 0xffffff, 1);
    }

    state.last_point_line.clear();
    if (state.point_mode == 1) {
        std::snprintf(msg, sizeof(msg), "cpoint: %d  ", cur->cpoint.kind);
        state.last_point_line = msg;
    } else if (state.point_mode == 2) {
        std::snprintf(msg, sizeof(msg), "wpoint: %u  %u", cur->wpoint.kind, cur->wpoint.weaponact);
        state.last_point_line = msg;
    } else if (state.point_mode == 3) {
        std::snprintf(msg, sizeof(msg), "opoint: %u    ", cur->opoint.kind);
        state.last_point_line = msg;
    } else if (state.point_mode == 4) {
        std::snprintf(msg, sizeof(msg), "bpoint: %d  %d", cur->bpoint.y, cur->bpoint._unknown);
        state.last_point_line = msg;
    }
    if (!state.last_point_line.empty()) {
        renderer.draw_text_opaque(state.last_point_line, 0, 0x46, 0, 0xffffff, 1);
    }

    // Center crosshair
    renderer.fill_color_rect(0xc2, 200, 0x0d, 1, 0x00a514);
    renderer.fill_color_rect(200, 0xc2, 1, 0x0d, 0x00a514);

    if (cur->opoint.kind != 0) {
        renderer.fill_color_rect((cur->opoint.x - cur->centerx) + 0xc2, (cur->opoint.y - cur->centery) + 200, 0x0d, 1, 0x00f800);
        renderer.fill_color_rect((cur->opoint.x - cur->centerx) + 200, (cur->opoint.y - cur->centery) + 0xc2, 1, 0x0d, 0x00f800);
    }

    if (cur->cpoint.kind != 0) {
        renderer.fill_color_rect((cur->cpoint.x - cur->centerx) + 0xc2, (cur->cpoint.y - cur->centery) + 200, 0x0d, 1, 0x0007e0);
        renderer.fill_color_rect((cur->cpoint.x - cur->centerx) + 200, (cur->cpoint.y - cur->centery) + 0xc2, 1, 0x0d, 0x0007e0);
        const int32_t vac = cur->cpoint.vaction;
        if (vac >= 0 && static_cast<uint32_t>(vac) < MAX_FRAMES && file->frames[vac].cpoint.kind == 2) {
            const bool flip = (cur->cpoint.cover / 10 != 1);
            const int32_t w_caught = renderer_t::get_frame_width(file, vac);
            const frame_t& cf = file->frames[vac];
            const int32_t cx = flip
                ? ((cur->cpoint.x - cur->centerx) + 200 - w_caught + cf.cpoint.x)
                : ((cur->cpoint.x - cur->centerx) + 200 - cf.cpoint.x);
            const int32_t cy = (cur->cpoint.y - cur->centery) + 200 - cf.cpoint.y;
            renderer.draw_frame(file, static_cast<uint32_t>(vac),
                                cx + (flip ? (w_caught - cf.centerx) : cf.centerx),
                                cy + cf.centery, 0,
                                flip ? FACING_LEFT : FACING_RIGHT, 0, 0, 0);
        }
    }

    if (cur->wpoint.kind != 0) {
        if (cur->wpoint.kind == 2) {
            renderer.fill_color_rect((cur->wpoint.x - cur->centerx) + 0xc2, (cur->wpoint.y - cur->centery) + 200, 0x0d, 1, 0x00001f);
            renderer.fill_color_rect((cur->wpoint.x - cur->centerx) + 200, (cur->wpoint.y - cur->centery) + 0xc2, 1, 0x0d, 0x00001f);
        }
        if (cur->wpoint.kind == 1) {
            file_t* wf = (state.weapon_type == 0) ? heavy_file
                       : ((state.weapon_type == 1) ? light_file : throw_file);
            const uint32_t wfid = cur->wpoint.weaponact;
            if (wf != nullptr && wfid < MAX_FRAMES) {
                const int32_t wx = (cur->wpoint.x - wf->frames[wfid].wpoint.x - cur->centerx) + 200;
                const int32_t wy = (cur->wpoint.y - wf->frames[wfid].wpoint.y - cur->centery) + 200;
                renderer.draw_frame(wf, wfid,
                                    wx + wf->frames[wfid].centerx,
                                    wy + wf->frames[wfid].centery, 0,
                                    FACING_RIGHT, 0, 0, 0);
            }
        }
    }

    if (cur->bpoint.y != 0) {
        renderer.fill_color_rect((cur->bpoint.y - cur->centerx) + 200, (cur->bpoint._unknown - cur->centery) + 200, 1, 3, 0x00f800);
    }
}

} // namespace lf2
