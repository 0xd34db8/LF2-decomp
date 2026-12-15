#include "cipher.h"
#include "graphics/renderer.h"
#include <filesystem>
#include <fstream>
#include <iostream>
#include <cstdlib>

namespace lf2 {

// VERIFIED: LF2 0x004148a0
std::string cipher_t::decrypt(const uint8_t* data, size_t size) {
    if (!data || size <= CIPHER_HEADER_SIZE) {
        return {};
    }

    const size_t key_len = CIPHER_KEY.size();
    // In lf2.exe (0x004148a0 / 0x00414a30):
    // The key index starts at 0 and advances for every byte of the 123-byte header
    size_t key_idx = CIPHER_HEADER_SIZE % key_len; // 123 % 37 = 12

    const size_t payload_len = size - CIPHER_HEADER_SIZE;
    std::string result;
    result.resize(payload_len);

    const uint8_t* payload = data + CIPHER_HEADER_SIZE;
    for (size_t i = 0; i < payload_len; ++i) {
        int ch = static_cast<int>(payload[i]) - static_cast<int>(CIPHER_KEY[key_idx]);
        if (ch < 0) {
            ch += 256;
        }
        result[i] = static_cast<char>(ch);
        key_idx = (key_idx + 1) % key_len;
    }

    return result;
}

std::string cipher_t::decrypt(const std::vector<uint8_t>& data) {
    return decrypt(data.data(), data.size());
}

// VERIFIED: LF2 0x004146b0
std::vector<uint8_t> cipher_t::encrypt(const std::string_view plaintext) {
    const size_t key_len = CIPHER_KEY.size();
    std::vector<uint8_t> result;
    result.reserve(CIPHER_HEADER_SIZE + plaintext.size());

    // Write authentic 123-byte obfuscated header matching FUN_004146b0
    size_t key_idx = 0;
    for (size_t i = 0; i < CIPHER_HEADER_SIZE; ++i) {
        int hdr_byte = ((std::rand() % 0x19) + 'A' + static_cast<uint8_t>(CIPHER_KEY[key_idx])) & 0xFF;
        result.push_back(static_cast<uint8_t>(hdr_byte));
        key_idx = (key_idx + 1) % key_len;
    }

    // key_idx is now 123 % 37 == 12
    for (char c : plaintext) {
        int enc = (static_cast<uint8_t>(c) + static_cast<uint8_t>(CIPHER_KEY[key_idx])) % 256;
        result.push_back(static_cast<uint8_t>(enc));
        key_idx = (key_idx + 1) % key_len;
    }

    return result;
}

bool cipher_t::decrypt_file(const std::string& dat_path, std::string& out_plaintext) {
    std::ifstream file(dat_path, std::ios::binary);
    if (!file.is_open()) {
        return false;
    }

    file.seekg(0, std::ios::end);
    size_t size = static_cast<size_t>(file.tellg());
    file.seekg(0, std::ios::beg);

    if (size <= CIPHER_HEADER_SIZE) {
        return false;
    }

    std::vector<uint8_t> buffer(size);
    if (!file.read(reinterpret_cast<char*>(buffer.data()), size)) {
        return false;
    }

    out_plaintext = decrypt(buffer);
    return true;
}

// VERIFIED: LF2 0x00414a30
bool cipher_t::decrypt_file_to_file(const std::string& dat_path, const std::string& out_txt_path) {
    std::string plaintext;
    if (!decrypt_file(dat_path, plaintext)) {
        return false;
    }

    std::ofstream out(out_txt_path, std::ios::binary);
    if (!out.is_open()) {
        return false;
    }

    out.write(plaintext.data(), plaintext.size());
    return true;
}

bool cipher_t::encrypt_file_to_dat(const std::string& txt_path, const std::string& out_dat_path) {
    std::ifstream in(txt_path, std::ios::binary);
    if (!in.is_open()) {
        return false;
    }

    in.seekg(0, std::ios::end);
    size_t size = static_cast<size_t>(in.tellg());
    in.seekg(0, std::ios::beg);

    std::string plaintext;
    plaintext.resize(size);
    if (!in.read(&plaintext[0], size)) {
        return false;
    }

    std::vector<uint8_t> encrypted = encrypt(plaintext);

    std::ofstream out(out_dat_path, std::ios::binary);
    if (!out.is_open()) {
        return false;
    }

    out.write(reinterpret_cast<const char*>(encrypted.data()), encrypted.size());
    return true;
}

bool cipher_t::encrypt_txt_auto_dat(const std::string& txt_path) {
    std::string norm_in = txt_path;
    for (char& c : norm_in) {
        if (c == '\\') c = '/';
    }
    std::string dat_path = norm_in;
    if (dat_path.size() >= 4) {
        dat_path.replace(dat_path.size() - 4, 4, ".dat");
    }
    return encrypt_file_to_dat(norm_in, dat_path);
}

// VERIFIED: LF2 0x00414450
char cipher_cli_vk_to_char(uint32_t vk_code, bool shift_down, bool caps_lock) {
    const char ch = static_cast<char>(vk_code);
    if (vk_code == 0x20u) {
        return ' ';
    }

    if (vk_code - 0x41u < 0x1au) {
        if ((shift_down && !caps_lock) || (caps_lock && !shift_down)) {
            return ch;
        }
        return static_cast<char>(vk_code + 0x20u);
    }

    if (vk_code - 0x60u < 10u) {
        return static_cast<char>(ch - 0x30);
    }
    if (vk_code == 0x6bu) return '+';
    if (vk_code == 0x6du) return '-';
    if (vk_code == 0x6au) return '*';
    if (vk_code == 0x6fu) return '/';
    if (vk_code == 0x6eu) return '.';

    if (shift_down) {
        switch (vk_code) {
            case 0xbdu: return '_';
            case 0xbbu: return '+';
            case 0xdbu: return '{';
            case 0xddu: return '}';
            case 0xbau: return ':';
            case 0xdeu: return '\"';
            case 0xdcu: return '|';
            case 0xbcu: return '<';
            case 0xbeu: return '>';
            case 0xbfu: return '?';
            case 0xc0u: return '~';
            case 0x31u: return '!';
            case 0x32u: return '@';
            case 0x33u: return '#';
            case 0x34u: return '$';
            case 0x35u: return '%';
            case 0x36u: return '^';
            case 0x37u: return '&';
            case 0x38u: return '*';
            case 0x39u: return '(';
            case 0x30u: return ')';
            default:    return '\0';
        }
    }

    if (vk_code - 0x30u < 10u) {
        return ch;
    }
    switch (vk_code) {
        case 0xbdu: return '-';
        case 0xbbu: return '=';
        case 0xdbu: return '[';
        case 0xddu: return ']';
        case 0xbau: return ';';
        case 0xdeu: return '\'';
        case 0xdcu: return '\\';
        case 0xbcu: return ',';
        case 0xbeu: return '.';
        case 0xbfu: return '/';
        case 0xc0u: return '`';
        default:    return '\0';
    }
}

const char* const dat_cipher_cli_t::HELPME_BATCH_FILES[CIPHER_CLI_HELPME_COUNT] = {
    "data\\template.txt",
    "data\\julian.txt",
    "data\\firzen.txt",
    "data\\louisEX.txt",
    "data\\bat.txt",
    "data\\justin.txt",
    "data\\knight.txt",
    "data\\jan.txt",
    "data\\monk.txt",
    "data\\sorcerer.txt",
    "data\\jack.txt",
    "data\\mark.txt",
    "data\\hunter.txt",
    "data\\bandit.txt",
    "data\\deep.txt",
    "data\\john.txt",
    "data\\henry.txt",
    "data\\rudolf.txt",
    "data\\louis.txt",
    "data\\firen.txt",
    "data\\freeze.txt",
    "data\\dennis.txt",
    "data\\woody.txt",
    "data\\davis.txt",
    "data\\weapon0.txt",
    "data\\weapon2.txt",
    "data\\weapon4.txt",
    "data\\weapon5.txt",
    "data\\weapon6.txt",
    "data\\weapon1.txt",
    "data\\weapon3.txt",
    "data\\weapon8.txt",
    "data\\weapon9.txt",
    "data\\weapon10.txt",
    "data\\weapon11.txt",
    "data\\criminal.txt",
    "data\\john_ball.txt",
    "data\\henry_arrow1.txt",
    "data\\rudolf_weapon.txt",
    "data\\deep_ball.txt",
    "data\\henry_wind.txt",
    "data\\dennis_ball.txt",
    "data\\woody_ball.txt",
    "data\\davis_ball.txt",
    "data\\henry_arrow2.txt",
    "data\\freeze_ball.txt",
    "data\\firen_ball.txt",
    "data\\firen_flame.txt",
    "data\\freeze_column.txt",
    "data\\weapon7.txt",
    "data\\john_biscuit.txt",
    "data\\dennis_chase.txt",
    "data\\jack_ball.txt",
    "data\\jan_chaseh.txt",
    "data\\jan_chase.txt",
    "data\\firzen_chasef.txt",
    "data\\firzen_chasei.txt",
    "data\\firzen_ball.txt",
    "data\\bat_ball.txt",
    "data\\bat_chase.txt",
    "data\\justin_ball.txt",
    "data\\julian_ball.txt",
    "data\\julian_ball2.txt",
    "data\\etc.txt",
    "data\\broken_weapon.txt",
    "bg\\sys\\hkc\\bg.txt",
    "bg\\sys\\sp\\bg.txt",
    "bg\\sys\\lf\\bg.txt",
    "bg\\sys\\gw\\bg.txt",
    "bg\\sys\\qi\\bg.txt",
    "bg\\sys\\ft\\bg.txt",
    "bg\\sys\\cuhk\\bg.txt",
    "bg\\sys\\thv\\bg.txt",
    "bg\\template\\1\\bg.txt",
    "bg\\template\\2\\bg.txt",
    "bg\\template\\3\\bg.txt",
    "data\\data.txt"
};

void dat_cipher_cli_t::reset() {
    m_state = 0;
    m_input.clear();
    m_prompt.clear();
    m_prompt_color = 0;
    m_last_batch_count = 0;
}

int32_t dat_cipher_cli_t::poll_line(uint8_t key_states[CIPHER_CLI_KEY_TABLE_SIZE], bool caps_lock) {
    if (!key_states) return static_cast<int32_t>(m_input.size());
    const bool shift_down = (key_states[0x10] == 'd');

    for (uint32_t vk = 0; vk < CIPHER_CLI_KEY_TABLE_SIZE; ++vk) {
        if (key_states[vk] == 'd') {
            const char ch = cipher_cli_vk_to_char(vk, shift_down, caps_lock);
            if (ch != '\0') {
                if (vk == 0x08u) {
                    if (!m_input.empty()) {
                        m_input.pop_back();
                        key_states[vk] = 'u';
                    }
                } else if (m_input.size() <= 0x31u && vk != 0x0du) {
                    m_input.push_back(ch);
                    key_states[vk] = 'u';
                }
            } else if (vk == 0x08u && !m_input.empty()) {
                m_input.pop_back();
                key_states[vk] = 'u';
            }
        }
    }
    return static_cast<int32_t>(m_input.size());
}

// VERIFIED: LF2 0x00414b70
void dat_cipher_cli_t::step(uint8_t key_states[CIPHER_CLI_KEY_TABLE_SIZE],
                            bool caps_lock,
                            renderer_t* gfx,
                            const std::string& temp_decrypt_out) {
    if (!key_states) return;

    auto draw_colorref_text = [gfx](const std::string& txt, uint32_t colorref, int32_t x, int32_t y) {
        if (!gfx) return;
        // Win32 COLORREF is 0x00BBGGRR
        const uint8_t r = static_cast<uint8_t>(colorref & 0xFFu);
        const uint8_t g = static_cast<uint8_t>((colorref >> 8) & 0xFFu);
        const uint8_t b = static_cast<uint8_t>((colorref >> 16) & 0xFFu);
        gfx->draw_text(txt, x, y, r, g, b, 1);
    };

    if (m_state == 0) {
        m_input.clear();
        m_prompt = "Doing what ('E'=encrp, 'D'=decrp)? ";
        m_prompt_color = 0xffffffu;
        draw_colorref_text(m_prompt, m_prompt_color, 0x46, 0x46);

        if (key_states[0x45] == 'd') { // 'E'
            key_states[0x45] = 'u';
            m_state = 1;
        } else if (key_states[0x44] == 'd') { // 'D'
            key_states[0x44] = 'u';
            m_state = 2;
        }
        return;
    }

    if (m_state == 1) {
        const int32_t len = poll_line(key_states, caps_lock);
        if (key_states[0x0d] == 'd') { // VK_RETURN
            key_states[0x0d] = 'u';
            if (len >= 1) {
                if (m_input == "helpme") {
                    m_last_batch_count = 0;
                    for (size_t i = 0; i < CIPHER_CLI_HELPME_COUNT; ++i) {
                        if (cipher_t::encrypt_txt_auto_dat(HELPME_BATCH_FILES[i])) {
                            ++m_last_batch_count;
                        }
                    }
                } else {
                    cipher_t::encrypt_txt_auto_dat(m_input);
                }
            }
            m_state = 0;
        }
        m_prompt = "Encrp what file? ";
        m_prompt_color = 0x6464ffu;
    } else if (m_state == 2) {
        const int32_t len = poll_line(key_states, caps_lock);
        if (key_states[0x0d] == 'd') { // VK_RETURN
            key_states[0x0d] = 'u';
            if (len >= 1) {
                std::string norm_in = m_input;
                for (char& c : norm_in) {
                    if (c == '\\') c = '/';
                }
                std::string norm_out = temp_decrypt_out;
                for (char& c : norm_out) {
                    if (c == '\\') c = '/';
                }
                std::filesystem::path out_p(norm_out);
                if (out_p.has_parent_path()) {
                    std::error_code ec;
                    std::filesystem::create_directories(out_p.parent_path(), ec);
                }
                cipher_t::decrypt_file_to_file(norm_in, norm_out);
            }
            m_state = 0;
        }
        m_prompt = "Decrp what file? ";
        m_prompt_color = 0xaaff00u;
    } else {
        return;
    }

    draw_colorref_text(m_prompt, m_prompt_color, 0x46, 0x46);
    draw_colorref_text(m_input + "_", 0xffbe96u, 0x50, 0x5a);
}

} // namespace lf2

