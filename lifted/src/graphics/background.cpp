#include "background.h"
#include "cipher.h"
#include "constants.h"
#include <fstream>
#include <sstream>
#include <iostream>

namespace lf2 {

namespace {

bool has_dat_extension(const std::string& p) {
    const size_t n = p.size();
    return n >= 3 &&
           (p[n - 3] == 'd' || p[n - 3] == 'D') &&
           (p[n - 2] == 'a' || p[n - 2] == 'A') &&
           (p[n - 1] == 't' || p[n - 1] == 'T');
}

long parse_fscanf_long(std::istringstream& stream) {
    long val = 0;
    stream >> val;
    if (stream.fail()) {
        stream.clear();
    }
    return val;
}

} // namespace

uint32_t background_t::convert_rect16_to_rgb24(uint32_t u) {
    return ((((static_cast<int32_t>(u) >> 11 & 0x1fU) * 0x200U +
              (static_cast<int32_t>(u) >> 5  & 0x3fU)) * 0x80U +
             (u & 0x1fU)) * 8U) + 0x70707U;
}

bool background_t::load_from_file(const std::string& dat_path, int32_t* inout_data_crc) {
    std::string text;
    if (has_dat_extension(dat_path)) {
        if (cipher_t::decrypt_file(dat_path, text)) {
            return parse_content(text, inout_data_crc);
        }
    }

    // Read directly as plaintext (either non-.dat path or unencrypted .dat fallback)
    std::ifstream file(dat_path);
    if (!file.is_open()) {
        return false;
    }

    std::stringstream buffer;
    buffer << file.rdbuf();
    return parse_content(buffer.str(), inout_data_crc);
}

// VERIFIED: LF2 0x0040c160
bool background_t::parse_content(const std::string& content, int32_t* inout_data_crc) {
    std::istringstream stream(content);
    std::string token;

    // 0x0040C1AA..0x0040C1BC: Zero layer count and perspective[0..1]
    layers.clear();
    perspective[0] = 0;
    perspective[1] = 0;

    while (stream >> token) {
        if (!token.empty() && token[0] == '#') {
            std::string dummy;
            std::getline(stream, dummy);
            continue;
        }

        // 0x0040C1DA: Accumulate top-level token checksum into DAT_0044f620
        if (inout_data_crc != nullptr) {
            for (size_t u = 0; u < token.size(); ++u) {
                *inout_data_crc += static_cast<int32_t>(static_cast<int8_t>(token[u])) * static_cast<int32_t>(u);
            }
        }

        if (token == "name:") {
            std::string raw_name;
            if (stream >> raw_name) {
                if (raw_name.size() > 29) {
                    raw_name.resize(29);
                }
                for (char& ch : raw_name) {
                    if (ch == '_') {
                        ch = ' ';
                    }
                }
                name = raw_name;
            }
        } else if (token == "width:") {
            stream >> width;
        } else if (token == "zboundary:") {
            stream >> zboundary_min >> zboundary_max;
        } else if (token == "perspective:") {
            stream >> perspective[0] >> perspective[1];
        } else if (token == "shadow:") {
            // 0x0040C35D: fscanf(fp, "%s %s %d %d", shadow_path, unused_label, &shadow_w, &shadow_h)
            if (stream >> shadow_path) {
                std::streampos pos_after_path = stream.tellg();
                std::string label_tok;
                if (stream >> label_tok) {
                    int32_t w = 0, h = 0;
                    if (stream >> w >> h) {
                        shadow_w = w;
                        shadow_h = h;
                    } else {
                        stream.clear();
                        if (pos_after_path != std::streampos(-1)) {
                            stream.seekg(pos_after_path);
                        }
                    }
                }
            }
        } else if (token == "shadowsize:") {
            stream >> shadow_w >> shadow_h;
        } else if (token == "layer:") {
            bg_layer_t layer{};
            if (stream >> layer.path) {
                if (layer.path == "rect:") {
                    const uint32_t raw16 = static_cast<uint32_t>(parse_fscanf_long(stream));
                    layer.rect_rgb = convert_rect16_to_rgb24(raw16);
                    layer.rect_color = static_cast<int32_t>(layer.rect_rgb);
                    layer.has_rgb24 = true;
                    layer.is_rect = true;
                    layer.has_rect = true;
                } else if (layer.path == "rect32:") {
                    const uint32_t raw32 = static_cast<uint32_t>(parse_fscanf_long(stream));
                    layer.rect_rgb = raw32;
                    layer.rect_color = static_cast<int32_t>(raw32);
                    layer.has_rgb24 = true;
                    layer.is_rect = true;
                    layer.has_rect = true;
                }

                while (stream >> token && token != "layer_end") {
                    if (!token.empty() && token[0] == '#') {
                        std::string dummy;
                        std::getline(stream, dummy);
                        continue;
                    }

                    if (token == "transparency:") {
                        stream >> layer.transparency;
                    } else if (token == "width:") {
                        stream >> layer.width;
                    } else if (token == "height:") {
                        stream >> layer.height;
                    } else if (token == "x:") {
                        stream >> layer.x;
                    } else if (token == "y:") {
                        stream >> layer.y;
                    } else if (token == "loop:") {
                        stream >> layer.loop;
                    } else if (token == "cc:") {
                        stream >> layer.cc;
                    } else if (token == "c1:") {
                        stream >> layer.c1;
                    } else if (token == "c2:") {
                        stream >> layer.c2;
                    } else if (token == "rect:") {
                        const uint32_t raw16 = static_cast<uint32_t>(parse_fscanf_long(stream));
                        layer.rect_rgb = convert_rect16_to_rgb24(raw16);
                        layer.rect_color = static_cast<int32_t>(layer.rect_rgb);
                        layer.has_rgb24 = true;
                        layer.is_rect = true;
                        layer.has_rect = true;
                    } else if (token == "rect32:") {
                        const uint32_t raw32 = static_cast<uint32_t>(parse_fscanf_long(stream));
                        layer.rect_rgb = raw32;
                        layer.rect_color = static_cast<int32_t>(raw32);
                        layer.has_rgb24 = true;
                        layer.is_rect = true;
                        layer.has_rect = true;
                    }
                }
                layers.push_back(layer);
            }
        }
    }

    return true;
}

// VERIFIED: LF2 0x0041a250
int32_t background_t::calculate_layer_x(size_t layer_idx, int32_t camera_x) const {
    if (layer_idx >= layers.size()) return 0;
    const auto& layer = layers[layer_idx];

    // Screen width authentic to LF2 (0x31a = 794)
    constexpr int32_t SCREEN_W = 794;

    if (width <= SCREEN_W) {
        return layer.x;
    }

    // Exact mathematical translation from lf2.exe disassembly (0x0041a302 - 0x0041a320):
    // eax = layer.width - 794;
    // eax = eax * camera_x;
    // ebp = total_width - 794;
    // eax = eax / ebp;
    // eax = -eax;
    // draw_x = layer.x + eax;
    int32_t layer_w_diff = layer.width - SCREEN_W;
    int32_t total_w_diff = width - SCREEN_W;

    if (total_w_diff == 0) {
        return layer.x;
    }

    int64_t numerator = static_cast<int64_t>(layer_w_diff) * camera_x;
    int32_t offset = -static_cast<int32_t>(numerator / total_w_diff);

    return layer.x + offset;
}

} // namespace lf2

