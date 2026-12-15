#pragma once

#include <string>
#include <vector>
#include <cstdint>
#include <string_view>

namespace lf2 {

class renderer_t;

// The authentic LF2 XOR/additive cipher key from 0x0044892c in lf2.exe
inline constexpr std::string_view CIPHER_KEY = "SiuHungIsAGoodBearBecauseHeIsVeryGood";
inline constexpr size_t CIPHER_HEADER_SIZE = 123; // 0x7B header bytes in .dat files
inline constexpr size_t CIPHER_CLI_KEY_TABLE_SIZE = 300;
inline constexpr size_t CIPHER_CLI_MAX_INPUT_LEN = 50; // DAT_0044f81c <= 0x31 allows up to 50 chars
inline constexpr size_t CIPHER_CLI_HELPME_COUNT = 77;

class cipher_t {
public:
    // In-memory decryption of raw .dat buffer into plaintext string/bytes
    static std::string decrypt(const uint8_t* data, size_t size);
    static std::string decrypt(const std::vector<uint8_t>& data);

    // In-memory encryption of plaintext string into .dat binary format (with authentic 123-byte header)
    static std::vector<uint8_t> encrypt(const std::string_view plaintext);

    // File-based decryption and encryption operations
    static bool decrypt_file(const std::string& dat_path, std::string& out_plaintext);
    static bool decrypt_file_to_file(const std::string& dat_path, const std::string& out_txt_path);
    static bool encrypt_file_to_dat(const std::string& txt_path, const std::string& out_dat_path);
    static bool encrypt_txt_auto_dat(const std::string& txt_path);
};

// 1:1 Lift of 0x00414450: Virtual-key to ASCII character translator for dat_cipher_cli
char cipher_cli_vk_to_char(uint32_t vk_code, bool shift_down, bool caps_lock = false);

// 1:1 Lift of 0x00414B70: Interactive .dat encrypt/decrypt developer CLI state machine
class dat_cipher_cli_t {
public:
    static const char* const HELPME_BATCH_FILES[CIPHER_CLI_HELPME_COUNT];

    void reset();
    void step(uint8_t key_states[CIPHER_CLI_KEY_TABLE_SIZE],
              bool caps_lock = false,
              renderer_t* gfx = nullptr,
              const std::string& temp_decrypt_out = "data/temporary.txt");

    int32_t get_state() const { return m_state; }
    void set_state(int32_t state) { m_state = state; }
    const std::string& get_input() const { return m_input; }
    const std::string& get_prompt_text() const { return m_prompt; }
    uint32_t get_prompt_colorref() const { return m_prompt_color; }
    size_t get_last_batch_count() const { return m_last_batch_count; }

private:
    int32_t poll_line(uint8_t key_states[CIPHER_CLI_KEY_TABLE_SIZE], bool caps_lock);

    int32_t     m_state = 0;            // DAT_0044f820: 0=mode prompt, 1=encrypt, 2=decrypt
    std::string m_input;                // DAT_0044f628 / DAT_0044f81c
    std::string m_prompt;
    uint32_t    m_prompt_color = 0;
    size_t      m_last_batch_count = 0;
};

} // namespace lf2

