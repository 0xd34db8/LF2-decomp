#include "data_txt.h"
#include "dat_loader.h"
#include "graphics/background.h"
#include "app/stage.h"
#include <fstream>
#include <sstream>
#include <iostream>

namespace lf2 {

namespace {

void accumulate_manifest_token_crc(const std::string& tok, int32_t& crc_out, int32_t* ext_crc) {
    for (size_t u = 0; u < tok.size(); ++u) {
        const int32_t delta = static_cast<int32_t>(static_cast<int8_t>(tok[u])) * static_cast<int32_t>(u);
        crc_out += delta;
        if (ext_crc != nullptr) {
            *ext_crc += delta;
        }
    }
}

std::string normalize_fs_path(std::string p) {
    for (char& c : p) {
        if (c == '\\') c = '/';
    }
    return p;
}

} // namespace

data_txt_t::data_txt_t() {
    reset_defaults();
}

void data_txt_t::reset_defaults() {
    m_objects.clear();
    m_backgrounds.clear();
    m_object_index.clear();
    m_background_index.clear();
    m_file_editing.clear();
    m_default_arena = default_arena_info_t{};
    m_data_crc = 0;
}

bool data_txt_t::load_from_file(const std::string& path, int32_t* inout_data_crc) {
    std::ifstream file(normalize_fs_path(path));
    if (!file.is_open()) {
        return false;
    }

    std::stringstream buffer;
    buffer << file.rdbuf();
    const bool ok = load_from_string(buffer.str(), inout_data_crc);
    if (ok) {
        m_manifest_path = path;
    }
    return ok;
}

// VERIFIED: LF2 0x004122f0
bool data_txt_t::load_from_string(const std::string& content, int32_t* inout_data_crc) {
    reset_defaults();

    std::istringstream stream(content);
    std::string token;
    bool saw_section = false;

    while (stream >> token) {
        if (token.empty() || token[0] == '#') {
            std::string dummy;
            std::getline(stream, dummy);
            continue;
        }

        // 0x004124EA: Top-level tokens accumulate into DAT_0044f620 before section dispatch
        accumulate_manifest_token_crc(token, m_data_crc, inout_data_crc);

        if (token == "<object>") {
            saw_section = true;
            while (stream >> token && token != "<object_end>") {
                if (token[0] == '#') {
                    std::string dummy;
                    std::getline(stream, dummy);
                    continue;
                }
                if (token == "id:") {
                    object_entry_t entry{};
                    stream >> entry.id;

                    std::string key;
                    while (stream >> key) {
                        if (key[0] == '#') {
                            std::string dummy;
                            std::getline(stream, dummy);
                            break;
                        }
                        if (key == "type:") {
                            stream >> entry.type;
                        } else if (key == "file:") {
                            stream >> entry.file;
                            break;
                        }
                    }
                    m_object_index[entry.id] = m_objects.size();
                    m_objects.push_back(entry);
                }
            }
        } else if (token == "<background>") {
            saw_section = true;
            while (stream >> token && token != "<background_end>") {
                if (token[0] == '#') {
                    std::string dummy;
                    std::getline(stream, dummy);
                    continue;
                }
                if (token == "id:") {
                    background_entry_t entry{};
                    stream >> entry.id;

                    std::string key;
                    while (stream >> key) {
                        if (key[0] == '#') {
                            std::string dummy;
                            std::getline(stream, dummy);
                            break;
                        }
                        if (key == "file:") {
                            stream >> entry.file;
                            break;
                        }
                    }
                    m_background_index[entry.id] = m_backgrounds.size();
                    m_backgrounds.push_back(entry);
                }
            }
        } else if (token == "<file_editing>") {
            saw_section = true;
            while (stream >> token && token != "<file_editing_end>") {
                if (token[0] == '#') {
                    std::string dummy;
                    std::getline(stream, dummy);
                    continue;
                }
                m_file_editing = token;
            }
        }
    }

    return saw_section || !m_objects.empty() || !m_backgrounds.empty();
}

bool data_txt_t::load_manifest_assets(const std::string& manifest_path,
                                      std::vector<file_t*>& out_files,
                                      std::vector<background_t>& out_backgrounds,
                                      stage_manager_t* out_stage_mgr,
                                      const std::string& stage_dat_path,
                                      std::function<void(const char*)> progress_cb) {
    int32_t total_crc = 0;
    if (!load_from_file(manifest_path, &total_crc)) {
        return false;
    }

    out_files.clear();
    out_backgrounds.clear();

    for (const auto& obj_entry : m_objects) {
        if (progress_cb) {
            progress_cb(obj_entry.file.c_str());
        }
        auto* f = new file_t();
        if (dat_loader_t::load_file(f, normalize_fs_path(obj_entry.file),
                                    static_cast<uint32_t>(obj_entry.id),
                                    static_cast<uint32_t>(obj_entry.type),
                                    &total_crc)) {
            out_files.push_back(f);
        } else {
            dat_loader_t::free_file_resources(f);
            delete f;
        }
    }

    for (const auto& bg_entry : m_backgrounds) {
        background_t bg{};
        if (bg.load_from_file(normalize_fs_path(bg_entry.file), &total_crc)) {
            bg.id = bg_entry.id;
            out_backgrounds.push_back(std::move(bg));
        }
    }

    m_data_crc = total_crc;

    if (out_stage_mgr != nullptr && !stage_dat_path.empty()) {
        out_stage_mgr->load_stages(normalize_fs_path(stage_dat_path));
    }

    return true;
}

const object_entry_t* data_txt_t::find_object(int32_t id) const {
    auto it = m_object_index.find(id);
    if (it != m_object_index.end()) {
        return &m_objects[it->second];
    }
    return nullptr;
}

const background_entry_t* data_txt_t::find_background(int32_t id) const {
    auto it = m_background_index.find(id);
    if (it != m_background_index.end()) {
        return &m_backgrounds[it->second];
    }
    return nullptr;
}

} // namespace lf2

