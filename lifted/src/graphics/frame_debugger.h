#pragma once

#include <cstddef>
#include <cstdint>
#include <functional>
#include <string>
#include "core/file.h"
#include "core/object.h"
#include "graphics/renderer.h"

namespace lf2 {

// Single-shot virtual key press consumer ('d' -> 'u' in 256-entry key table) (0x00415140)
bool lf2_consume_key_press(uint8_t* key_states, int vk_code, size_t table_len = 256);

// Mutable state matching DAT_0044f824..DAT_0044f874 / DAT_0044d01c in FUN_004151d0
struct frame_debugger_state_t {
    uint32_t    blink_toggle{0};      // DAT_0044f874
    bool        initialized{false};   // !DAT_0044d01c
    int32_t     frame_idx{0};         // DAT_0044f86c (0..399)
    int32_t     weapon_type{0};       // DAT_0044f868 (0=heavy, 1=light, 2=throw)
    int32_t     box_mode{0};          // DAT_0044f864 (0=itr, 1=bdy)
    int32_t     point_mode{0};        // DAT_0044f860 (0=center, 1=cpoint, 2=wpoint, 3=opoint, 4=bpoint)
    int32_t     selected_itr{0};      // DAT_0044f85c
    int32_t     selected_bdy{0};      // DAT_0044f858

    int32_t     mouse_x{0};           // DAT_004546f0
    int32_t     mouse_y{0};           // DAT_00453cdc
    int32_t     mouse_lbutton{0};     // DAT_00457580
    int32_t     mouse_rbutton{0};     // DAT_004527e4

    int32_t     prev_lbutton_itr{0};  // DAT_0044f850
    int32_t     prev_rbutton_itr{0};  // DAT_0044f854
    int32_t     prev_lbutton_bdy{0};  // DAT_0044f838
    int32_t     prev_rbutton_bdy{0};  // DAT_0044f83c

    int32_t     itr_drag_x0{0};       // DAT_0044f84c
    int32_t     itr_drag_y0{0};       // DAT_0044f848
    int32_t     bdy_drag_x0{0};       // DAT_0044f834
    int32_t     bdy_drag_y0{0};       // DAT_0044f830

    object_t    preview_obj{};        // DAT_0044f870
    std::string last_status_line;     // "itr mode   no: %d   kind: %d" or "bdy mode..."
    std::string last_point_line;      // "cpoint: ..." / "wpoint: ..." / "opoint: ..." / "bpoint: ..."
};

// Developer frame / hitbox / attachment-point debugger overlay (0x004151d0)
void frame_debugger_step(frame_debugger_state_t& state,
                         renderer_t& renderer,
                         file_t* file,
                         uint8_t key_states[256],
                         file_t* heavy_file = nullptr,
                         file_t* light_file = nullptr,
                         file_t* throw_file = nullptr,
                         std::function<void()> on_save = nullptr);

} // namespace lf2
