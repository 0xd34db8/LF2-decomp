#pragma once

#include <string>
#include <string_view>
#include <vector>
#include <cstdint>
#include "file.h"

namespace lf2 {

class audio_system_t;

class dat_loader_t {
public:
    static constexpr size_t SOUND_CACHE_MAX_SLOTS = 400;
    static constexpr size_t SOUND_CACHE_PATH_STRIDE = 20; // 0x14 stride in DAT_00455638

    // Load a .dat or .txt file directly into an authentic file_t structure
    static bool load_file(file_t* file, const std::string& path, uint32_t id = 0, uint32_t type = 0,
                          int32_t* inout_data_crc = nullptr);

    // Parse from decrypted in-memory plaintext string
    static bool parse_content(file_t* file, const std::string& content, uint32_t id = 0, uint32_t type = 0,
                              int32_t* inout_data_crc = nullptr);

    // 1:1 Lift of 0x0040D940: Checks whether frame_id [0..399] is present (low byte == 1)
    static bool is_frame_present(const file_t* file, int32_t frame_id);

    // 1:1 Lift of 0x0040BD90: Deduplicated 20-byte-stride WAV sound slot cache loader
    static void load_dat_sound_slot(const char* sound_path, int32_t* out_slot, audio_system_t* audio = nullptr);
    static void reset_sound_cache();
    static int32_t get_sound_cache_count();
    static const char* get_cached_sound_path(int32_t slot);

    // Save a file_t structure to an authentic plaintext LF2 format string
    static std::string serialize_to_string(const file_t* file);

    // Save to an authentic plaintext .txt or encrypted .dat file
    static bool save_file(const file_t* file, const std::string& path, bool encrypt = false);

    // Cleanup dynamically allocated frame itrs and bdys
    static void free_file_resources(file_t* file);

private:
    static void init_file(file_t* file, uint32_t id, uint32_t type);
};

} // namespace lf2

