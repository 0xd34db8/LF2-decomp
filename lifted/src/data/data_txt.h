#pragma once

#include <array>
#include <cstdint>
#include <functional>
#include <map>
#include <string>
#include <vector>

namespace lf2 {

struct file_t;
struct background_t;
class stage_manager_t;

struct object_entry_t {
    int32_t     id = 0;
    int32_t     type = 0;
    std::string file;
};

struct background_entry_t {
    int32_t     id = 0;
    std::string file;
};

// Built-in Default Arena Slot 99 ("Lee On Road") initialized by FUN_004122f0 (0x00412310..0x00412475)
struct default_arena_info_t {
    std::string                name = "Lee On Road";
    std::string                random_label = "Random";
    int32_t                    width = 2400;        // 0x960 (+0x4d81060)
    int32_t                    zboundary_min = 350; // 0x15e (+0x4d81064)
    int32_t                    zboundary_max = 470; // 0x1d6 (+0x4d81068)
    int32_t                    shadow_w = 37;       // 0x25  (+0x4d81074)
    int32_t                    shadow_h = 9;        // 9     (+0x4d81078)
    std::string                shadow_name = "shadow1";
    std::array<std::string, 3> back_layers = {"back99_1", "back99_2", "back99_3"};
};

class data_txt_t {
public:
    data_txt_t();

    bool load_from_file(const std::string& path, int32_t* inout_data_crc = nullptr);
    bool load_from_string(const std::string& content, int32_t* inout_data_crc = nullptr);

    // End-to-end manifest orchestrator matching FUN_004122f0: parses data.txt, loads object .dat
    // slots, loads background bg.dat definitions (accumulating DAT_0044f620 CRC), and optionally
    // loads stage.dat into out_stage_mgr.
    bool load_manifest_assets(const std::string& manifest_path,
                              std::vector<file_t*>& out_files,
                              std::vector<background_t>& out_backgrounds,
                              stage_manager_t* out_stage_mgr = nullptr,
                              const std::string& stage_dat_path = "data/stage.dat",
                              std::function<void(const char*)> progress_cb = nullptr);

    const std::vector<object_entry_t>& get_objects() const { return m_objects; }
    const std::vector<background_entry_t>& get_backgrounds() const { return m_backgrounds; }
    const std::string& get_file_editing() const { return m_file_editing; }
    const std::string& get_manifest_path() const { return m_manifest_path; }
    const default_arena_info_t& get_default_arena() const { return m_default_arena; }
    int32_t get_data_crc() const { return m_data_crc; }

    const object_entry_t* find_object(int32_t id) const;
    const background_entry_t* find_background(int32_t id) const;

private:
    void reset_defaults();

    std::vector<object_entry_t>     m_objects;
    std::vector<background_entry_t> m_backgrounds;
    std::string                     m_file_editing;
    std::string                     m_manifest_path;
    default_arena_info_t            m_default_arena;
    int32_t                         m_data_crc = 0;
    std::map<int32_t, size_t>       m_object_index;
    std::map<int32_t, size_t>       m_background_index;
};

} // namespace lf2

