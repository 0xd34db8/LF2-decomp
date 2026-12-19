#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace lf2 {

// Single layer descriptor within a background (0x0040C160)
struct bg_layer_t {
    std::string path;
    int32_t     transparency{0}; // 0 = opaque, 1 = transparent (color key 0,0,0)
    int32_t     width{0};        // Width for parallax factor / rect fill
    int32_t     height{0};
    int32_t     x{0};            // Base horizontal position
    int32_t     y{0};            // Base vertical position
    int32_t     loop{0};
    int32_t     rect_x{0};
    int32_t     rect_y{0};
    int32_t     rect_w{0};
    int32_t     rect_h{0};
    int32_t     rect_color{0};   // Raw or packed color value
    uint32_t    rect_rgb{0};     // Packed 24-bit RGB888 value (+0x4d4664c in FUN_0040c160)
    bool        has_rgb24{false};
    bool        has_rect{false};
    bool        is_rect{false};
    int32_t     cc{0};
    int32_t     c1{0};
    int32_t     c2{0};
};

// Stage background definition loaded from bg.dat (0x0040C160)
struct background_t {
    int32_t                 id{-1};
    std::string             name;
    int32_t                 width{794};
    int32_t                 zboundary_min{370};
    int32_t                 zboundary_max{510};
    int32_t                 perspective[2]{0, 0}; // +0x4d45dbc, +0x4d45dc0
    std::string             shadow_path{"bg\\sys\\hkc\\s.bmp"};
    int32_t                 shadow_w{37};
    int32_t                 shadow_h{9};
    std::vector<bg_layer_t> layers;

    // 1:1 16-bit RGB565 -> 24-bit RGB888 conversion from FUN_0040c160 (0x0040C710)
    static uint32_t convert_rect16_to_rgb24(uint32_t u);

    // Load and decrypt bg.dat from disk (case-insensitive .dat detection + plaintext support)
    bool load_from_file(const std::string& dat_path, int32_t* inout_data_crc = nullptr);

    // Parse decrypted content string with optional DAT_0044f620 token checksum accumulation
    bool parse_content(const std::string& content, int32_t* inout_data_crc = nullptr);

    // Calculate authentic parallax horizontal position for layer (0x0041a302 - 0x0041a320)
    int32_t calculate_layer_x(size_t layer_idx, int32_t camera_x) const;
};

} // namespace lf2

