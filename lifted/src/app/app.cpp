#include "app.h"
#include "app/options.h"
#include "menu.h"
#include "gameplay/ai.h"
#include "gameplay/grapple.h"
#include "gameplay/weapon.h"
#include "core/random.h"
#include "core/joystick.h"
#include "audio/bgm.h"
#include <iostream>
#include <fstream>
#include <cstdio>
#include <cstring>
#include <algorithm>
#include <filesystem>
#include <chrono>

namespace lf2 {

void app_control_config_t::init_defaults() {
    // Authentic default controls from LF2 control.txt (0x00419a60 & 0x00423480)
    // Player 1 (Slot 0): Numpad 8, 2, 4, 6, 5, 0, +
    players[0].device = 0;
    players[0].keys[0] = 0;   // keyboard
    players[0].keys[1] = 104; // VK_NUMPAD8 (Up)
    players[0].keys[2] = 98;  // VK_NUMPAD2 (Down)
    players[0].keys[3] = 100; // VK_NUMPAD4 (Left)
    players[0].keys[4] = 102; // VK_NUMPAD6 (Right)
    players[0].keys[5] = 101; // VK_NUMPAD5 (Attack)
    players[0].keys[6] = 96;  // VK_NUMPAD0 (Jump)
    players[0].keys[7] = 107; // VK_ADD '+' (Defend)

    // Player 2 (Slot 1): W, X, A, D, S, Tab, `
    players[1].device = 0;
    players[1].keys[0] = 0;
    players[1].keys[1] = 87;  // 'W' (Up)
    players[1].keys[2] = 88;  // 'X' (Down)
    players[1].keys[3] = 65;  // 'A' (Left)
    players[1].keys[4] = 68;  // 'D' (Right)
    players[1].keys[5] = 83;  // 'S' (Attack)
    players[1].keys[6] = 9;   // VK_TAB (Jump)
    players[1].keys[7] = 192; // VK_OEM_3 '`' (Defend)

    // Player 3 (Slot 2): Up, Down, Left, Right, Enter, RShift, RCtrl
    players[2].device = 0;
    players[2].keys[0] = 0;
    players[2].keys[1] = 38;  // VK_UP (Up)
    players[2].keys[2] = 40;  // VK_DOWN (Down)
    players[2].keys[3] = 37;  // VK_LEFT (Left)
    players[2].keys[4] = 39;  // VK_RIGHT (Right)
    players[2].keys[5] = 13;  // VK_RETURN (Attack)
    players[2].keys[6] = 16;  // VK_SHIFT (Jump)
    players[2].keys[7] = 17;  // VK_CONTROL (Defend)

    // Player 4 (Slot 3): I, ,, J, L, K, Space, .
    players[3].device = 0;
    players[3].keys[0] = 0;
    players[3].keys[1] = 73;  // 'I' (Up)
    players[3].keys[2] = 188; // VK_OEM_COMMA ',' (Down)
    players[3].keys[3] = 74;  // 'J' (Left)
    players[3].keys[4] = 76;  // 'L' (Right)
    players[3].keys[5] = 75;  // 'K' (Attack)
    players[3].keys[6] = 32;  // VK_SPACE (Jump)
    players[3].keys[7] = 190; // VK_OEM_PERIOD '.' (Defend)

    std::strcpy(players[0].name, "1");
    std::strcpy(players[1].name, "2");
    std::strcpy(players[2].name, "3");
    std::strcpy(players[3].name, "4");
    demo_mode = 1;
    replay_mode = 0;
    std::strcpy(profile_name, "<No name>");
    std::strcpy(profile_email, "<No email>");
    std::strcpy(profile_info, "<No info>");
}

bool app_control_config_t::load_from_file(const std::string& path) {
    FILE* fp = std::fopen(path.c_str(), "r");
    if (!fp) {
        return false;
    }

    for (int p = 0; p < 4; ++p) {
        for (int k = 0; k < 11; ++k) {
            if (std::fscanf(fp, "%d", &players[p].keys[k]) != 1) {
                std::fclose(fp);
                return false;
            }
        }
        players[p].device = players[p].keys[0];
    }

    if (std::fscanf(fp, "%15s %15s %15s %15s",
                    players[0].name, players[1].name,
                    players[2].name, players[3].name) == 4) {
        for (int p = 0; p < 4; ++p) {
            for (int i = 0; players[p].name[i]; ++i) {
                if (players[p].name[i] == '`') {
                    players[p].name[i] = ' ';
                }
            }
        }
    }

    std::fscanf(fp, "%d", &demo_mode);
    std::fscanf(fp, "%d", &replay_mode);

    auto read_profile_line = [](FILE* f, char* dest, size_t max_len) {
        char buf[128] = {0};
        if (std::fgets(buf, sizeof(buf), f)) {
            size_t len = std::strlen(buf);
            while (len > 0 && (buf[len - 1] == '\r' || buf[len - 1] == '\n')) {
                buf[--len] = '\0';
            }
            if (len > 0 && max_len > 0) {
                const size_t copy_len = (len < max_len - 1) ? len : (max_len - 1);
                std::memcpy(dest, buf, copy_len);
                dest[copy_len] = '\0';
            }
        }
    };

    int ch = std::fgetc(fp);
    while (ch == '\r' || ch == '\n') {
        ch = std::fgetc(fp);
    }
    if (ch != EOF) {
        std::ungetc(ch, fp);
        read_profile_line(fp, profile_name, sizeof(profile_name));
        read_profile_line(fp, profile_email, sizeof(profile_email));
        read_profile_line(fp, profile_info, sizeof(profile_info));
    }

    std::fclose(fp);
    return true;
}

bool app_control_config_t::save_to_file(const std::string& path) const {
    FILE* fp = std::fopen(path.c_str(), "w");
    if (!fp) {
        return false;
    }

    for (int p = 0; p < 4; ++p) {
        for (int k = 0; k < 11; ++k) {
            std::fprintf(fp, "%d%s", players[p].keys[k], (k == 10) ? "\n" : " ");
        }
    }

    for (int p = 0; p < 4; ++p) {
        char safe_name[16] = {0};
        std::strncpy(safe_name, players[p].name, 15);
        if (safe_name[0] == '\0') {
            std::snprintf(safe_name, sizeof(safe_name), "%d", p + 1);
        }
        for (int i = 0; safe_name[i]; ++i) {
            if (safe_name[i] == ' ') {
                safe_name[i] = '`';
            }
        }
        std::fprintf(fp, "%s%s", safe_name, (p == 3) ? "\n" : " ");
    }

    std::fprintf(fp, "%d\n", demo_mode);
    std::fprintf(fp, "%d\n", replay_mode);
    std::fprintf(fp, "%s\n", profile_name[0] ? profile_name : "<No name>");
    std::fprintf(fp, "%s\n", profile_email[0] ? profile_email : "<No email>");
    std::fprintf(fp, "%s", profile_info[0] ? profile_info : "<No info>");

    std::fclose(fp);
    return true;
}

app_t::app_t()
    : m_window(nullptr)
    , m_renderer(nullptr)
    , m_width(WINDOW_WIDTH)
    , m_height(WINDOW_HEIGHT)
    , m_fullscreen(false)
    , m_running(false)
    , m_in_battle(false)
    , m_active_state(1)
    , m_mouse_x(0)
    , m_mouse_y(0)
    , m_mouse_lbutton(0)
    , m_mouse_rbutton(0)
    , m_cheat_lf2net('u')
    , m_cheat_herofighter('u')
    , m_cheat_lf2net_idx(0)
    , m_cheat_herofighter_idx(0)
    , m_cheat_abc_idx(0)
    , m_cheat_dev_mode(0)
    , m_frame_counter(0)
    , m_total_ticks(0)
    , m_scene(scene_t::TITLE)
    , m_menu_bg_idx(1 + (std::rand() % 13))
    , m_title_cursor(0)
    , m_mode_cursor(0)
    , m_selected_mode(MODE_VS)
    , m_modal_cpu_open(false)
    , m_cpu_count(1)
    , m_loading_timer(0)
    , m_loading_filename("")
    , m_battle_paused(false)
    , m_stage_loaded(false)
    , m_num_fighters(0)
{
    m_control_cfg.init_defaults();
    init_default_arena_bg();
    std::memset(m_prev_key_states, 0x75, sizeof(m_prev_key_states));
    std::memset(&m_world, 0, sizeof(m_world));
    std::memset(m_fighters, 0, sizeof(m_fighters));
    std::memset(m_loaded_files, 0, sizeof(m_loaded_files));
    reset_input();

    for (int i = 0; i < 8; ++i) {
        m_slots[i].joined = false;
        m_slots[i].is_ready = false;
        m_slots[i].is_human = (i == 0);
        m_slots[i].roster_idx = (i == 0) ? 1 : 0; // P1 default Davis, others Random
        m_slots[i].team = (i == 0) ? 1 : 2;
        m_slots[i].countdown = 5;
        m_slots[i].countdown_timer = 0;
    }
}

app_t::~app_t() {
    shutdown();
}

// VERIFIED: LF2 0x00431c70
void app_t::reset_input() {
    std::memset(m_key_states, 0x75, sizeof(m_key_states));
    std::memset(m_prev_key_states, 0x75, sizeof(m_prev_key_states));
    m_mouse_lbutton = 0;
    m_mouse_rbutton = 0;
    m_prev_mouse_lbutton = 0;
    m_menu_triggers = menu_input_triggers_t{};
    std::memset(m_menu_join_latch, 0, sizeof(m_menu_join_latch));
    for (int p = 0; p < 8; ++p) {
        object_t* obj = m_world.objects[p];
        if (obj) {
            obj->click_up = 0;
            obj->click_down = 0;
            obj->click_left = 0;
            obj->click_right = 0;
            obj->click_attack = 0;
            obj->click_jump = 0;
            obj->click_defend = 0;
        }
    }
}

// VERIFIED: LF2 0x00431b70
menu_input_triggers_t app_t::poll_menu_input() {
    m_menu_triggers = menu_input_triggers_t{};

    for (int p = 0; p < 8; ++p) {
        const object_t* obj = m_world.objects[p];
        bool up     = (obj && obj->click_up != 0);
        bool down   = (obj && obj->click_down != 0);
        bool right  = (obj && obj->click_right != 0);
        bool left   = (obj && obj->click_left != 0);
        bool attack = (obj && obj->click_attack != 0);
        bool jump   = (obj && obj->click_jump != 0);
        bool defend = (obj && obj->click_defend != 0);

        if (p < 4) {
            up     = up     || is_player_key_down(p, ctrl_action_t::UP);
            down   = down   || is_player_key_down(p, ctrl_action_t::DOWN);
            right  = right  || is_player_key_down(p, ctrl_action_t::RIGHT);
            left   = left   || is_player_key_down(p, ctrl_action_t::LEFT);
            attack = attack || is_player_key_down(p, ctrl_action_t::ATTACK);
            jump   = jump   || is_player_key_down(p, ctrl_action_t::JUMP);
            defend = defend || is_player_key_down(p, ctrl_action_t::DEFEND);
        }
        if (p == 0) {
            up     = up     || is_key_down(VK_LF2_UP);
            down   = down   || is_key_down(VK_LF2_DOWN);
            right  = right  || is_key_down(VK_LF2_RIGHT);
            left   = left   || is_key_down(VK_LF2_LEFT);
            attack = attack || is_key_down(VK_LF2_RETURN);
            defend = defend || is_key_down(VK_LF2_ESCAPE);
        }

        if (up) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.up = true;
            m_menu_join_latch[p] = 1;
        } else if (down) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.down = true;
            m_menu_join_latch[p] = 1;
        } else if (right) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.right = true;
            m_menu_join_latch[p] = 1;
        } else if (left) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.left = true;
            m_menu_join_latch[p] = 1;
        } else if (attack) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.attack = true;
            m_menu_join_latch[p] = 1;
        } else if (jump) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.jump = true;
            m_menu_join_latch[p] = 1;
        } else if (defend) {
            if (m_menu_join_latch[p] == 0) m_menu_triggers.defend = true;
            m_menu_join_latch[p] = 1;
        } else {
            m_menu_join_latch[p] = 0;
        }
    }

    return m_menu_triggers;
}

// VERIFIED: LF2 0x0043cf40
bool app_t::init(int width, int height, bool fullscreen, bool test_mode) {
    m_width = width;
    m_height = height;
    m_fullscreen = fullscreen;

    // Check if running from outside build/ directory but data is next to executable
    char* base_path = SDL_GetBasePath();
    if (base_path) {
        std::filesystem::path exe_dir(base_path);
        SDL_free(base_path);
        if (!std::filesystem::exists("data/data.txt") && !std::filesystem::exists("data/control.txt")) {
            if (std::filesystem::exists(exe_dir / "data/data.txt") || std::filesystem::exists(exe_dir / "data/control.txt")) {
                std::error_code ec;
                std::filesystem::current_path(exe_dir, ec);
            }
        }
    }

    if (SDL_Init(SDL_INIT_VIDEO | SDL_INIT_AUDIO | SDL_INIT_TIMER | SDL_INIT_EVENTS) != 0) {
        std::cerr << "[LF2] SDL_Init Error: " << SDL_GetError() << std::endl;
        return false;
    }

    uint32_t window_flags = SDL_WINDOW_SHOWN;
    if (m_fullscreen) {
        window_flags |= SDL_WINDOW_FULLSCREEN;
    }

    m_window = SDL_CreateWindow(
        WINDOW_TITLE,
        SDL_WINDOWPOS_CENTERED,
        SDL_WINDOWPOS_CENTERED,
        m_width,
        m_height,
        window_flags
    );

    if (!m_window) {
        std::cerr << "[LF2] SDL_CreateWindow Error: " << SDL_GetError() << std::endl;
        SDL_Quit();
        return false;
    }

    m_renderer = SDL_CreateRenderer(
        m_window,
        -1,
        SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC
    );

    if (!m_renderer) {
        m_renderer = SDL_CreateRenderer(m_window, -1, SDL_RENDERER_SOFTWARE);
        if (!m_renderer) {
            std::cerr << "[LF2] SDL_CreateRenderer Error: " << SDL_GetError() << std::endl;
            SDL_DestroyWindow(m_window);
            m_window = nullptr;
            SDL_Quit();
            return false;
        }
    }

    SDL_RenderSetLogicalSize(m_renderer, WINDOW_WIDTH, WINDOW_HEIGHT);
    m_graphics.set_sdl_renderer(m_renderer);

    // Verify presence of authentic game data folders ('data', 'bg', 'sprite')
    bool has_game_data = std::filesystem::exists("data/data.txt") ||
                         std::filesystem::exists("data/control.txt");

    if (!has_game_data) {
        char* base = SDL_GetBasePath();
        std::string exe_folder = base ? base : "./";
        if (base) SDL_free(base);

        std::string prompt_msg =
            "Little Fighter 2 game data was not found!\n\n"
            "Please copy or place the original LF2 game data folders into this build directory:\n"
            "  - " + exe_folder + "data\\\n"
            "  - " + exe_folder + "bg\\\n"
            "  - " + exe_folder + "sprite\\\n\n"
            "Then restart the game.";

        std::cerr << "======================================================================\n"
                  << "[LF2 NOTICE] Authentic game data missing!\n"
                  << prompt_msg << "\n"
                  << "======================================================================\n" << std::endl;

        if (!test_mode) {
            SDL_ShowSimpleMessageBox(
                SDL_MESSAGEBOX_WARNING,
                "Little Fighter 2 - Game Data Required",
                prompt_msg.c_str(),
                m_window
            );
            SDL_DestroyRenderer(m_renderer);
            m_renderer = nullptr;
            SDL_DestroyWindow(m_window);
            m_window = nullptr;
            SDL_Quit();
            return false;
        }
    }

    // Initialize Audio System, BGM Manager, and preload authentic UI & battle fixed sounds matching 0x0043cf40 (WinMain)
    if (get_audio_system().init()) {
        get_audio_system().load_sound(SOUND_JOIN, "data/m_join.wav");
        get_audio_system().load_sound(SOUND_OK, "data/m_ok.wav");
        get_audio_system().load_sound(SOUND_CANCEL, "data/m_cancel.wav");
        get_audio_system().load_sound(SOUND_PASS, "data/m_pass.wav");
        get_audio_system().load_sound(SOUND_END, "data/m_end.wav");
        get_audio_system().preload_fixed_battle_sounds();
    }
    get_bgm_manager().init();

    // Load authentic Player Controls from control.txt (0x00423480) and probe joysticks (0x0043bf10)
    m_control_cfg.load_from_file("data/control.txt");
    joystick_init();

    if (m_window && !test_mode) {
        SDL_ShowCursor(SDL_DISABLE);
    }

    change_scene(scene_t::TITLE);
    reset_input();
    m_running = true;
    return true;
}

void app_t::init_default_arena_bg() {
    const auto& info = m_manifest.get_default_arena();
    m_default_arena_bg = background_t{};
    m_default_arena_bg.id = 99;
    m_default_arena_bg.name = info.name;
    m_default_arena_bg.width = info.width;
    m_default_arena_bg.zboundary_min = info.zboundary_min;
    m_default_arena_bg.zboundary_max = info.zboundary_max;
    m_default_arena_bg.shadow_path = info.shadow_name;
    m_default_arena_bg.shadow_w = info.shadow_w;
    m_default_arena_bg.shadow_h = info.shadow_h;
    for (const auto& layer_name : info.back_layers) {
        bg_layer_t layer{};
        layer.path = layer_name;
        layer.width = info.width;
        m_default_arena_bg.layers.push_back(std::move(layer));
    }
}

void app_t::free_loaded_files() {
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        if (m_loaded_files[i]) {
            dat_loader_t::free_file_resources(m_loaded_files[i]);
            delete m_loaded_files[i];
            m_loaded_files[i] = nullptr;
        }
        m_world.files[i] = nullptr;
    }
    m_loaded_file_count = 0;
    m_manifest_loaded = false;
}

const background_t* app_t::find_background(int32_t bg_id) const {
    if (bg_id == 99) {
        return &m_default_arena_bg;
    }
    for (const auto& bg : m_backgrounds) {
        if (bg.id == bg_id) {
            return &bg;
        }
    }
    return nullptr;
}

void app_t::set_slot_config(int idx, bool joined, bool is_human, int roster_idx, uint32_t team) {
    if (idx < 0 || idx >= 8) return;
    m_slots[idx].joined = joined;
    m_slots[idx].is_human = is_human;
    m_slots[idx].is_ready = joined;
    m_slots[idx].roster_idx = roster_idx;
    m_slots[idx].team = team;
}

bool app_t::load_game_manifest(const std::string& manifest_path,
                               const std::string& stage_dat_path,
                               bool drive_progress_ui) {
    free_loaded_files();
    m_backgrounds.clear();
    dat_loader_t::reset_sound_cache();
    init_default_arena_bg();

    if (drive_progress_ui && m_renderer != nullptr) {
        m_loading_state.bg_texture = m_graphics.load_texture("data/ui/MENU_WAIT.bmp", false);
        m_loading_state.cursor_texture = m_graphics.load_texture("LF2_CURSOR2.bmp", true);
    }

    std::vector<file_t*> temp_files;
    auto progress_cb = [&](const char* path) {
        m_loading_filename = path ? path : "";
        m_loading_state.mouse_x = m_mouse_x;
        m_loading_state.mouse_y = m_mouse_y;
        if (drive_progress_ui && m_renderer != nullptr) {
            loading_progress_tick(m_loading_state, &m_graphics,
                                  m_loading_filename.c_str(), SDL_GetTicks(), true);
        }
    };

    if (!m_manifest.load_manifest_assets(manifest_path, temp_files, m_backgrounds,
                                         &m_stage_mgr, stage_dat_path, progress_cb)) {
        m_data_crc = 0;
        m_manifest_loaded = false;
        return false;
    }

    uint32_t count = 0;
    for (file_t* f : temp_files) {
        if (count < MAX_FILES) {
            m_loaded_files[count] = f;
            m_world.files[count] = f;
            count++;
        } else {
            dat_loader_t::free_file_resources(f);
            delete f;
        }
    }

    m_loaded_file_count = count;
    m_data_crc = m_manifest.get_data_crc();
    m_manifest_loaded = true;
    return true;
}

void app_t::shutdown() {
    free_loaded_files();
    m_backgrounds.clear();
    m_graphics.clear_textures();
    m_graphics.set_sdl_renderer(nullptr);
    joystick_shutdown();
    get_audio_system().cleanup();
    get_bgm_manager().cleanup();

    if (m_renderer) {
        SDL_DestroyRenderer(m_renderer);
        m_renderer = nullptr;
    }
    if (m_window) {
        SDL_ShowCursor(SDL_ENABLE);
        SDL_DestroyWindow(m_window);
        m_window = nullptr;
    }
    SDL_Quit();
}

void app_t::toggle_fullscreen() {
    m_fullscreen = !m_fullscreen;
    if (m_window) {
        SDL_SetWindowFullscreen(m_window, m_fullscreen ? SDL_WINDOW_FULLSCREEN_DESKTOP : 0);
    }
}

uint8_t app_t::sdl_key_to_vk(SDL_Keycode key, SDL_Scancode scancode) {
    (void)scancode;
    if (key >= SDLK_a && key <= SDLK_z) {
        return static_cast<uint8_t>('A' + (key - SDLK_a));
    }
    if (key >= SDLK_0 && key <= SDLK_9) {
        return static_cast<uint8_t>('0' + (key - SDLK_0));
    }

    switch (key) {
    case SDLK_BACKSPACE:   return VK_LF2_BACKSPACE;
    case SDLK_TAB:         return VK_LF2_TAB;
    case SDLK_RETURN:
    case SDLK_KP_ENTER:    return VK_LF2_RETURN;
    case SDLK_PAUSE:       return VK_LF2_PAUSE;
    case SDLK_CAPSLOCK:    return VK_LF2_CAPSLOCK;
    case SDLK_ESCAPE:      return VK_LF2_ESCAPE;
    case SDLK_SPACE:       return VK_LF2_SPACE;
    case SDLK_PAGEUP:      return VK_LF2_PAGEUP;
    case SDLK_PAGEDOWN:    return VK_LF2_PAGEDOWN;
    case SDLK_END:         return VK_LF2_END;
    case SDLK_HOME:        return VK_LF2_HOME;
    case SDLK_LEFT:        return VK_LF2_LEFT;
    case SDLK_UP:          return VK_LF2_UP;
    case SDLK_RIGHT:       return VK_LF2_RIGHT;
    case SDLK_DOWN:        return VK_LF2_DOWN;
    case SDLK_INSERT:      return VK_LF2_INSERT;
    case SDLK_DELETE:      return VK_LF2_DELETE;

    case SDLK_LSHIFT:
    case SDLK_RSHIFT:      return VK_LF2_SHIFT;
    case SDLK_LCTRL:
    case SDLK_RCTRL:       return VK_LF2_CONTROL;
    case SDLK_LALT:
    case SDLK_RALT:        return VK_LF2_MENU;

    case SDLK_KP_0:        return VK_LF2_NUMPAD0;   // 0x60 (96) (P1 Jump)
    case SDLK_KP_1:        return VK_LF2_NUMPAD1;   // 0x61 (97)
    case SDLK_KP_2:        return VK_LF2_NUMPAD2;   // 0x62 (98) (P1 Down)
    case SDLK_KP_3:        return VK_LF2_NUMPAD3;   // 0x63 (99)
    case SDLK_KP_4:        return VK_LF2_NUMPAD4;   // 0x64 (100) (P1 Left)
    case SDLK_KP_5:        return VK_LF2_NUMPAD5;   // 0x65 (101) (P1 Attack)
    case SDLK_KP_6:        return VK_LF2_NUMPAD6;   // 0x66 (102) (P1 Right)
    case SDLK_KP_7:        return VK_LF2_NUMPAD7;   // 0x67 (103)
    case SDLK_KP_8:        return VK_LF2_NUMPAD8;   // 0x68 (104) (P1 Up)
    case SDLK_KP_9:        return VK_LF2_NUMPAD9;   // 0x69 (105)
    case SDLK_KP_MULTIPLY: return VK_LF2_MULTIPLY;  // 0x6A (106)
    case SDLK_KP_PLUS:     return VK_LF2_ADD;       // 0x6B (107) (P1 Defend)
    case SDLK_KP_MINUS:    return VK_LF2_SUBTRACT;  // 0x6D (109)
    case SDLK_KP_PERIOD:   return VK_LF2_DECIMAL;   // 0x6E (110)
    case SDLK_KP_DIVIDE:   return VK_LF2_DIVIDE;    // 0x6F (111)

    case SDLK_F1:          return VK_LF2_F1;
    case SDLK_F2:          return VK_LF2_F2;
    case SDLK_F3:          return VK_LF2_F3;
    case SDLK_F4:          return VK_LF2_F4;
    case SDLK_F5:          return VK_LF2_F5;
    case SDLK_F6:          return VK_LF2_F6;
    case SDLK_F7:          return VK_LF2_F7;
    case SDLK_F8:          return VK_LF2_F8;
    case SDLK_F9:          return VK_LF2_F9;
    case SDLK_F10:         return VK_LF2_F10;
    case SDLK_F11:         return VK_LF2_F11;
    case SDLK_F12:         return VK_LF2_F12;

    case SDLK_SEMICOLON:   return VK_LF2_OEM_1;     // 0xBA (186)
    case SDLK_EQUALS:      return VK_LF2_OEM_PLUS;  // 0xBB (187)
    case SDLK_COMMA:       return VK_LF2_OEM_COMMA; // 0xBC (188) (P4 Down)
    case SDLK_MINUS:       return VK_LF2_OEM_MINUS; // 0xBD (189)
    case SDLK_PERIOD:      return VK_LF2_OEM_PERIOD;// 0xBE (190) (P4 Defend)
    case SDLK_SLASH:       return VK_LF2_OEM_2;     // 0xBF (191)
    case SDLK_BACKQUOTE:   return VK_LF2_OEM_3;     // 0xC0 (192) (P2 Defend)
    case SDLK_LEFTBRACKET: return VK_LF2_OEM_4;     // 0xDB (219)
    case SDLK_BACKSLASH:   return VK_LF2_OEM_5;     // 0xDC (220)
    case SDLK_RIGHTBRACKET:return VK_LF2_OEM_6;     // 0xDD (221)
    case SDLK_QUOTE:       return VK_LF2_OEM_7;     // 0xDE (222)

    default:
        if (key < 256) {
            return static_cast<uint8_t>(key);
        }
        return 0;
    }
}

// VERIFIED: LF2 0x0043b3d0
void app_t::on_key_down(uint8_t vk, bool is_repeat) {
    m_key_states[vk] = 'd';

    // Forward keystrokes to IP input widget when active in Net Lobby (0x004031d0)
    if (m_scene == scene_t::NET_LOBBY &&
        m_net_lobby_state == net_lobby_state_t::CLIENT_IP_INPUT &&
        m_net_lobby_input.active != 0) {
        uint32_t lobby_vk = vk;
        if (vk >= VK_LF2_NUMPAD0 && vk <= VK_LF2_NUMPAD9) {
            lobby_vk = static_cast<uint32_t>('0' + (vk - VK_LF2_NUMPAD0));
        } else if (vk == VK_LF2_DECIMAL) {
            lobby_vk = VK_LF2_OEM_PERIOD;
        }
        net_lobby_key_msg(&m_net_lobby_input, lobby_vk);
    }

    if (!is_repeat) {
        // Secret Cheat Code 1: "lf2.net"
        switch (m_cheat_lf2net_idx) {
        case 0: if (vk == 'L') m_cheat_lf2net_idx = 1; break;
        case 1: if (vk == 'F') m_cheat_lf2net_idx = 2; else if (vk != 'L') m_cheat_lf2net_idx = 0; break;
        case 2: if (vk == '2') m_cheat_lf2net_idx = 3; else if (vk == 'L') m_cheat_lf2net_idx = 1; else m_cheat_lf2net_idx = 0; break;
        case 3: if (vk == VK_LF2_OEM_PERIOD || vk == 0xBE || vk == '.') m_cheat_lf2net_idx = 4; else if (vk == 'L') m_cheat_lf2net_idx = 1; else m_cheat_lf2net_idx = 0; break;
        case 4: if (vk == 'N') m_cheat_lf2net_idx = 5; else if (vk == 'L') m_cheat_lf2net_idx = 1; else m_cheat_lf2net_idx = 0; break;
        case 5: if (vk == 'E') m_cheat_lf2net_idx = 6; else if (vk == 'L') m_cheat_lf2net_idx = 1; else m_cheat_lf2net_idx = 0; break;
        case 6:
            if (vk == 'T') m_cheat_lf2net = 'd';
            if (vk == 'L') m_cheat_lf2net_idx = 1; else m_cheat_lf2net_idx = 0;
            break;
        default: m_cheat_lf2net_idx = 0; break;
        }

        // Secret Cheat Code 2: "herofighter.com"
        switch (m_cheat_herofighter_idx) {
        case 0: if (vk == 'H') m_cheat_herofighter_idx = 1; break;
        case 1: if (vk == 'E') m_cheat_herofighter_idx = 2; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 2: if (vk == 'R') m_cheat_herofighter_idx = 3; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 3: if (vk == 'O') m_cheat_herofighter_idx = 4; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 4: if (vk == 'F') m_cheat_herofighter_idx = 5; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 5: if (vk == 'I') m_cheat_herofighter_idx = 6; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 6: if (vk == 'G') m_cheat_herofighter_idx = 7; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 7: if (vk == 'H') m_cheat_herofighter_idx = 8; else m_cheat_herofighter_idx = 0; break;
        case 8: if (vk == 'T') m_cheat_herofighter_idx = 9; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 9: if (vk == 'E') m_cheat_herofighter_idx = 10; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 10: if (vk == 'R') m_cheat_herofighter_idx = 11; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 11: if (vk == VK_LF2_OEM_PERIOD || vk == 0xBE || vk == '.') m_cheat_herofighter_idx = 12; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 12: if (vk == 'C') m_cheat_herofighter_idx = 13; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 13: if (vk == 'O') m_cheat_herofighter_idx = 14; else if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0; break;
        case 14:
            if (vk == 'M') m_cheat_herofighter = 'd';
            if (vk == 'H') m_cheat_herofighter_idx = 1; else m_cheat_herofighter_idx = 0;
            break;
        default: m_cheat_herofighter_idx = 0; break;
        }

        // Secret Dev Mode Cheat: "A-B-C"
        if (m_cheat_abc_idx == 0) {
            if (vk == 'A') m_cheat_abc_idx = 1;
        } else if (m_cheat_abc_idx == 1) {
            if (vk == 'B') m_cheat_abc_idx = 2;
            else if (vk != 'A') m_cheat_abc_idx = 0;
        } else if (m_cheat_abc_idx == 2) {
            if (vk == 'C') {
                m_cheat_abc_idx = 3;
                m_cheat_dev_mode = 1;
            } else if (vk != 'B') {
                m_cheat_abc_idx = 0;
            }
        }

        // Developer Frame Debugger toggle (requires A-B-C dev mode unlocked)
        if (m_cheat_dev_mode == 1 && vk == VK_LF2_F10) {
            m_frame_debugger_active = !m_frame_debugger_active;
        }
    }

    // Authentic F11 / F12 volume control (0x004028A0)
    if (vk == VK_LF2_F11) {
        m_volume_level = std::max(0, m_volume_level - 50);
        m_volume_display_timer = 100;
        m_vol_handled_this_frame = true;
        get_audio_system().set_master_volume((m_volume_level * SDL_MIX_MAXVOLUME) / 1000);
        get_bgm_manager().set_volume(m_volume_level / 10);
        play_ui_sound(SOUND_OK);
    } else if (vk == VK_LF2_F12) {
        m_volume_level = std::min(1000, m_volume_level + 50);
        m_volume_display_timer = 100;
        m_vol_handled_this_frame = true;
        get_audio_system().set_master_volume((m_volume_level * SDL_MIX_MAXVOLUME) / 1000);
        get_bgm_manager().set_volume(m_volume_level / 10);
        play_ui_sound(SOUND_OK);
    }
}

void app_t::on_key_up(uint8_t vk) {
    m_key_states[vk] = 'u';
}

// VERIFIED: LF2 0x0043e9a0
void app_t::process_events() {
    SDL_Event event;
    while (SDL_PollEvent(&event)) {
        if (m_scene == scene_t::OPTIONS && m_options_ui) {
            if (m_options_ui->handle_event(event, this)) {
                continue;
            }
        }

        switch (event.type) {
        case SDL_QUIT:
            m_running = false;
            break;

        case SDL_WINDOWEVENT:
            if (event.window.event == SDL_WINDOWEVENT_FOCUS_GAINED) {
                m_active_state = 1;
            } else if (event.window.event == SDL_WINDOWEVENT_FOCUS_LOST) {
                m_active_state = 0;
                reset_input();
            }
            break;

        case SDL_KEYDOWN: {
            if (event.key.keysym.sym == SDLK_RETURN && (SDL_GetModState() & KMOD_ALT)) {
                toggle_fullscreen();
                break;
            }
            uint8_t vk = sdl_key_to_vk(event.key.keysym.sym, event.key.keysym.scancode);
            if (vk != 0) {
                on_key_down(vk, event.key.repeat != 0);
            }
            break;
        }

        case SDL_KEYUP: {
            uint8_t vk = sdl_key_to_vk(event.key.keysym.sym, event.key.keysym.scancode);
            if (vk != 0) {
                on_key_up(vk);
            }
            break;
        }

        case SDL_MOUSEMOTION:
            m_mouse_x = static_cast<int16_t>(event.motion.x);
            m_mouse_y = static_cast<int16_t>(event.motion.y);
            break;

        case SDL_MOUSEBUTTONDOWN:
            m_mouse_x = static_cast<int16_t>(event.button.x);
            m_mouse_y = static_cast<int16_t>(event.button.y);
            if (event.button.button == SDL_BUTTON_LEFT) {
                m_mouse_lbutton = 1;
            } else if (event.button.button == SDL_BUTTON_RIGHT) {
                m_mouse_rbutton = 1;
            }
            break;

        case SDL_MOUSEBUTTONUP:
            m_mouse_x = static_cast<int16_t>(event.button.x);
            m_mouse_y = static_cast<int16_t>(event.button.y);
            if (event.button.button == SDL_BUTTON_LEFT) {
                m_mouse_lbutton = 0;
            } else if (event.button.button == SDL_BUTTON_RIGHT) {
                m_mouse_rbutton = 0;
            }
            break;

        case SDL_JOYDEVICEADDED:
        case SDL_JOYDEVICEREMOVED:
            joystick_handle_device_event(event.type);
            break;

        default:
            break;
        }
    }
}

bool app_t::is_player_key_down(int player_idx, ctrl_action_t action) const {
    if (player_idx < 0 || player_idx >= 4) return false;
    int key_idx = static_cast<int>(action);
    if (key_idx < 1 || key_idx > 7) return false;
    const auto& p = m_control_cfg.players[player_idx];
    if (p.device > 0 && p.device <= JOYSTICK_MAX_SLOTS) {
        const joystick_slot_t* slots = get_joystick_slots();
        if (slots && slots[p.device - 1].connected != 0) {
            const joystick_slot_t& js = slots[p.device - 1];
            switch (action) {
            case ctrl_action_t::UP:     return js.up != 0;
            case ctrl_action_t::DOWN:   return js.down != 0;
            case ctrl_action_t::LEFT:   return js.left != 0;
            case ctrl_action_t::RIGHT:  return js.right != 0;
            case ctrl_action_t::ATTACK: return p.keys[8] >= 0 && p.keys[8] < 12 && js.buttons[p.keys[8]] != 0;
            case ctrl_action_t::JUMP:   return p.keys[9] >= 0 && p.keys[9] < 12 && js.buttons[p.keys[9]] != 0;
            case ctrl_action_t::DEFEND: return p.keys[10] >= 0 && p.keys[10] < 12 && js.buttons[p.keys[10]] != 0;
            }
        }
        return false;
    }
    uint8_t vk = static_cast<uint8_t>(p.keys[key_idx]);
    return is_key_down(vk);
}

bool app_t::is_player_key_just_pressed(int player_idx, ctrl_action_t action) const {
    if (player_idx < 0 || player_idx >= 4) return false;
    int key_idx = static_cast<int>(action);
    if (key_idx < 1 || key_idx > 7) return false;
    uint8_t vk = static_cast<uint8_t>(m_control_cfg.players[player_idx].keys[key_idx]);
    return is_key_just_pressed(vk);
}

bool app_t::is_any_player_key_just_pressed(ctrl_action_t action) const {
    for (int p = 0; p < 4; ++p) {
        if (is_player_key_just_pressed(p, action)) return true;
    }
    return false;
}

void app_t::play_ui_sound(uint32_t sound_id) {
    get_audio_system().play_sound(sound_id, false);
}

void app_t::change_scene(scene_t next_scene) {
    m_scene = next_scene;
    m_in_battle = (m_scene == scene_t::BATTLE);

    if (m_scene == scene_t::TITLE) {
        m_menu_bg_idx = 1 + (std::rand() % 13);
        get_bgm_manager().play_track(BGM_TRACK_MAIN);
    } else if (m_scene == scene_t::MODE_SELECT) {
        if (!get_bgm_manager().is_playing()) {
            get_bgm_manager().play_track(BGM_TRACK_MAIN);
        }
    } else if (m_scene == scene_t::OPTIONS) {
        if (!m_options_ui) {
            m_options_ui = std::make_unique<options_ui_t>();
        }
        m_options_ui->init(this);
    } else if (m_scene == scene_t::CHAR_SELECT) {
        if (!get_bgm_manager().is_playing()) {
            get_bgm_manager().play_track(BGM_TRACK_MAIN);
        }
        for (int i = 0; i < 8; ++i) {
            m_slots[i].joined = false;
            m_slots[i].is_ready = false;
            m_slots[i].is_human = (i < 4);
            m_slots[i].roster_idx = (i == 0) ? 1 : 0; // P1 default Davis, others Random
            m_slots[i].team = (i % 2 == 0) ? 1 : 2;
            m_slots[i].countdown = 5;
            m_slots[i].countdown_timer = 0;
        }
        m_modal_cpu_open = false;
        m_cpu_count = 1;
        m_char_phase = char_select_phase_t::PLAYERS;
        m_match_opt_cursor = 0;
    } else if (m_scene == scene_t::LOADING) {
        m_loading_timer = 0;
        m_loading_state = loading_progress_state_t{};
        m_loading_filename = "data/data.txt";
    }
}

void app_t::update_title() {
    const menu_input_triggers_t trig = poll_menu_input();

    int hovered = -1;
    if (m_mouse_x >= 275 && m_mouse_x <= 545) {
        for (int i = 0; i < 5; ++i) {
            const int y_top = 216 + i * 32;
            if (m_mouse_y >= y_top && m_mouse_y <= y_top + 26) {
                hovered = i;
                m_title_cursor = i;
                break;
            }
        }
    }

    if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
        m_title_cursor = (m_title_cursor + 4) % 5;
        play_ui_sound(SOUND_OK);
    } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
        m_title_cursor = (m_title_cursor + 1) % 5;
        play_ui_sound(SOUND_OK);
    }

    const bool clicked = (hovered >= 0 && is_mouse_lbutton_just_pressed());
    if (clicked || trig.attack || is_any_player_key_just_pressed(ctrl_action_t::ATTACK)) {
        play_ui_sound(SOUND_OK);
        if (m_title_cursor == 0) {
            change_scene(scene_t::MODE_SELECT);
        } else if (m_title_cursor == 1) {
            enter_net_lobby();
        } else if (m_title_cursor == 2) {
            change_scene(scene_t::OPTIONS);
            if (m_options_ui) {
                m_options_ui->set_substate(options_substate_t::CONTROL_SETTINGS);
            }
        } else if (m_title_cursor == 3) {
            change_scene(scene_t::OPTIONS);
            if (m_options_ui) {
                m_options_ui->set_substate(options_substate_t::PROFILE_SETTINGS);
            }
        } else if (m_title_cursor == 4) {
            play_ui_sound(SOUND_CANCEL);
        }
    }

    if (trig.defend || is_any_player_key_just_pressed(ctrl_action_t::DEFEND) || is_key_just_pressed(VK_LF2_ESCAPE)) {
        play_ui_sound(SOUND_CANCEL);
        m_running = false;
    }
}

void app_t::render_title() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 18, 37, 101, 255, true);

    std::string back_path = "data/ui/MENU_BACK" + std::to_string(m_menu_bg_idx) + ".bmp";
    SDL_Texture* back_tex = m_graphics.load_texture(back_path, false);
    if (back_tex) {
        m_graphics.draw_sprite(back_tex, nullptr, 0, 0);
    }

    // Authentic Title Logo from MENU_CLIP.bmp slice 1: (0, 41, 496, 80)
    SDL_Texture* clip_tex = m_graphics.load_texture("data/ui/MENU_CLIP.bmp", true);
    if (clip_tex) {
        SDL_Rect src_logo = { 0, 41, 496, 80 };
        m_graphics.draw_sprite(clip_tex, &src_logo, 200, 70);
    } else {
        SDL_Texture* slogan_tex = m_graphics.load_texture("data/ui/SLOGAN.bmp", true);
        if (slogan_tex) {
            m_graphics.draw_sprite(slogan_tex, nullptr, 160, 40);
        }
    }

    m_graphics.draw_text("Little Fighter 2  ver 2.0a", 480, 158, 200, 220, 255, 1);

    static const char* title_items[] = {
        "Game Start",
        "Network Game",
        "Control Settings",
        "Recording Info",
        "Official Website"
    };

    SDL_Texture* words0_tex = m_graphics.load_texture("data/ui/WORDS0.bmp", true);
    SDL_Texture* words1_tex = m_graphics.load_texture("data/ui/WORDS1.bmp", true);

    for (int i = 0; i < 5; ++i) {
        int y = 220 + i * 32;
        SDL_Rect src_slice = { 0, i * 28, 251, 28 };
        if (i == m_title_cursor) {
            m_graphics.draw_rect(275, y - 4, 270, 26, 45, 75, 165, 180, true);
            m_graphics.draw_rect(275, y - 4, 270, 26, 150, 190, 255, 255, false);
            if (words0_tex) {
                m_graphics.draw_sprite(words0_tex, &src_slice, 285, y - 2);
            } else {
                m_graphics.draw_text(title_items[i], 285, y, 255, 255, 255, 1, false);
            }
        } else {
            if (words1_tex) {
                m_graphics.draw_sprite(words1_tex, &src_slice, 285, y - 2);
            } else {
                m_graphics.draw_text(title_items[i], 285, y, 140, 165, 220, 1);
            }
        }
    }

    m_graphics.draw_text("by Marti Wong, Starsky Wong", 540, 475, 120, 160, 220, 1);
    m_graphics.draw_text("1999-2008, all rights reserved", 540, 492, 120, 160, 220, 1);
    m_graphics.draw_text("http://www.LittleFighter.com", 540, 509, 120, 160, 220, 1);
}

// VERIFIED: LF2 0x00431d10
void app_t::update_mode_select() {
    const menu_input_triggers_t trig = poll_menu_input();

    int hovered = -1;
    if (m_mouse_x >= 250 && m_mouse_x <= 580) {
        for (int i = 0; i < 8; ++i) {
            const int y_top = 202 + i * 28;
            if (m_mouse_y >= y_top && m_mouse_y <= y_top + 24) {
                hovered = i;
                m_mode_cursor = i;
                break;
            }
        }
    }

    if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
        m_mode_cursor = (m_mode_cursor + 7) % 8;
        play_ui_sound(SOUND_OK);
    } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
        m_mode_cursor = (m_mode_cursor + 1) % 8;
        play_ui_sound(SOUND_OK);
    }

    const bool clicked = (hovered >= 0 && is_mouse_lbutton_just_pressed());
    if (clicked || trig.attack || is_any_player_key_just_pressed(ctrl_action_t::ATTACK)) {
        play_ui_sound(SOUND_OK);
        if (m_mode_cursor == MODE_QUIT) {
            change_scene(scene_t::TITLE);
        } else if (m_mode_cursor == MODE_DEMO) {
            start_demo_battle();
        } else if (m_mode_cursor == MODE_1ON1 || m_mode_cursor == MODE_2ON2) {
            enter_tournament_scene(static_cast<game_mode_t>(m_mode_cursor));
        } else if (m_mode_cursor == MODE_PLAYBACK) {
            enter_replay_browser();
        } else {
            m_selected_mode = static_cast<game_mode_t>(m_mode_cursor);
            change_scene(scene_t::CHAR_SELECT);
        }
    }

    if (trig.defend || is_any_player_key_just_pressed(ctrl_action_t::DEFEND) || is_key_just_pressed(VK_LF2_ESCAPE)) {
        play_ui_sound(SOUND_CANCEL);
        change_scene(scene_t::TITLE);
    }
}

void app_t::render_mode_select() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 18, 37, 101, 255, true);

    std::string back_path = "data/ui/MENU_BACK" + std::to_string(m_menu_bg_idx) + ".bmp";
    SDL_Texture* back_tex = m_graphics.load_texture(back_path, false);
    if (back_tex) {
        m_graphics.draw_sprite(back_tex, nullptr, 0, 0);
    }

    // Authentic Title Logo from MENU_CLIP.bmp slice 1: (0, 41, 496, 80)
    SDL_Texture* clip_tex = m_graphics.load_texture("data/ui/MENU_CLIP.bmp", true);
    if (clip_tex) {
        SDL_Rect src_logo = { 0, 41, 496, 80 };
        m_graphics.draw_sprite(clip_tex, &src_logo, 200, 70);
    }

    m_graphics.draw_text("Little Fighter 2  ver 2.0a", 480, 158, 200, 220, 255, 1);

    static const char* mode_items[] = {
        "VS Mode",
        "Stage Mode",
        "1 on 1 Championship",
        "2 on 2 Championship",
        "Battle Mode",
        "Demo",
        "Playback Recording",
        "Quit"
    };

    static const SDL_Rect mc3_mode_rects[] = {
        { 32, 331, 210, 22 }, // 0: VS mode
        { 18, 358, 238, 24 }, // 1: Stage mode
        {  0, 385, 275, 23 }, // 2: 1 on 1 Championship
        {  0, 412, 275, 24 }, // 3: 2 on 2 Championship
        { 33, 438, 206, 24 }, // 4: Battle mode
        { 42, 466, 188, 23 }, // 5: Demo
        {  0, 493, 277, 25 }, // 6: Playback Recording
        { 55, 521, 165, 23 }  // 7: Quit
    };

    SDL_Texture* mc3_tex = m_graphics.load_texture("data/ui/MENU_CLIP3.bmp", true);

    for (int i = 0; i < 8; ++i) {
        int y = 205 + i * 28;
        if (i == m_mode_cursor) {
            m_graphics.draw_rect(250, y - 3, 330, 24, 45, 75, 165, 180, true);
            m_graphics.draw_rect(250, y - 3, 330, 24, 150, 190, 255, 255, false);
            if (mc3_tex) {
                m_graphics.draw_sprite(mc3_tex, &mc3_mode_rects[i], 265, y);
            } else {
                m_graphics.draw_text(mode_items[i], 265, y, 255, 255, 255, 1, false);
            }
        } else {
            if (mc3_tex) {
                m_graphics.draw_sprite(mc3_tex, &mc3_mode_rects[i], 265, y);
            } else {
                m_graphics.draw_text(mode_items[i], 265, y, 140, 165, 220, 1);
            }
        }
    }

    m_graphics.draw_text("by Marti Wong, Starsky Wong", 540, 475, 120, 160, 220, 1);
    m_graphics.draw_text("1999-2008, all rights reserved", 540, 492, 120, 160, 220, 1);
    m_graphics.draw_text("http://www.LittleFighter.com", 540, 509, 120, 160, 220, 1);
}

bool app_t::is_roster_entry_selectable(uint32_t char_id, bool lf2net_unlocked) {
    if (char_id == 0 || lf2net_unlocked) {
        return true;
    }
    const uint32_t band = char_id / 10;
    return (band != 3 && band != 5);
}

const char* app_t::get_difficulty_name(int32_t diff) {
    switch (diff) {
    case 2:  return "Easy";
    case 1:  return "Normal";
    case 0:  return "Difficult";
    case -1: return "CRAZY!";
    default: return "Normal";
    }
}

int app_t::step_roster_index(int current_idx, int delta) const {
    const auto& roster = get_game_roster();
    const int roster_count = static_cast<int>(roster.size());
    if (roster_count <= 0) return 0;

    int idx = ((current_idx % roster_count) + roster_count) % roster_count;
    const int dir = (delta >= 0) ? 1 : -1;
    for (int step = 0; step < roster_count; ++step) {
        idx = (idx + dir + roster_count) % roster_count;
        if (is_roster_entry_selectable(roster[static_cast<size_t>(idx)].id, is_lf2net_unlocked())) {
            return idx;
        }
    }
    return 1;
}

std::vector<int32_t> app_t::get_selectable_bg_ids() const {
    std::vector<int32_t> ids;
    ids.push_back(-1); // Random
    for (const auto& bg : m_backgrounds) {
        if (bg.id != 99) {
            ids.push_back(bg.id);
        }
    }
    ids.push_back(99); // Lee On Road built-in arena
    return ids;
}

void app_t::cycle_difficulty(int32_t delta) {
    static const int32_t kNormalDiffs[3] = { 2, 1, 0 };      // Easy, Normal, Difficult
    static const int32_t kCrazyDiffs[4]  = { 2, 1, 0, -1 };  // + CRAZY! when lf2.net unlocked
    const int32_t* table = is_lf2net_unlocked() ? kCrazyDiffs : kNormalDiffs;
    const int32_t count = is_lf2net_unlocked() ? 4 : 3;

    int32_t cur = 1;
    for (int32_t i = 0; i < count; ++i) {
        if (table[i] == m_difficulty) {
            cur = i;
            break;
        }
    }
    const int32_t next = (cur + (delta >= 0 ? 1 : -1) + count) % count;
    m_difficulty = table[next];
}

void app_t::cycle_arena_or_stage(int32_t delta) {
    const int32_t dir = (delta >= 0) ? 1 : -1;
    if (m_selected_mode == MODE_STAGE) {
        m_selected_stage_choice = (m_selected_stage_choice + dir + 6) % 6;
        return;
    }
    const auto ids = get_selectable_bg_ids();
    if (ids.empty()) return;
    const int32_t count = static_cast<int32_t>(ids.size());
    m_arena_choice_idx = (m_arena_choice_idx + dir + count) % count;
    m_selected_bg_id = ids[static_cast<size_t>(m_arena_choice_idx)];
}

void app_t::start_demo_battle() {
    m_selected_mode = MODE_DEMO;
    m_selected_bg_id = -1; // Random arena

    const auto& roster = get_game_roster();
    std::vector<int> std_heroes;
    for (int i = 1; i < static_cast<int>(roster.size()); ++i) {
        if (roster[static_cast<size_t>(i)].id > 0 && roster[static_cast<size_t>(i)].id < 30) {
            std_heroes.push_back(i);
        }
    }
    if (std_heroes.empty()) {
        std_heroes.push_back(1);
    }

    for (int i = 0; i < 8; ++i) {
        m_slots[i].joined = false;
        m_slots[i].is_ready = false;
        m_slots[i].is_human = false;
        m_slots[i].countdown = 0;
        m_slots[i].countdown_timer = 0;
    }

    // Pick 4 distinct random AI heroes on alternating teams 1 and 2
    std::vector<bool> used(std_heroes.size(), false);
    for (int i = 0; i < 4; ++i) {
        int pick = static_cast<int>(lf2_random(0xe1 + static_cast<uint32_t>(i),
                                               static_cast<int32_t>(std_heroes.size())));
        for (size_t tries = 0; tries < std_heroes.size() && used[static_cast<size_t>(pick)]; ++tries) {
            pick = (pick + 1) % static_cast<int>(std_heroes.size());
        }
        used[static_cast<size_t>(pick)] = true;
        m_slots[i].joined = true;
        m_slots[i].is_ready = true;
        m_slots[i].is_human = false;
        m_slots[i].roster_idx = std_heroes[static_cast<size_t>(pick)];
        m_slots[i].team = (i % 2 == 0) ? 1 : 2;
    }

    change_scene(scene_t::LOADING);
}

void app_t::update_char_select() {
    const auto& roster = get_game_roster();
    const int roster_count = static_cast<int>(roster.size());
    const menu_input_triggers_t trig = poll_menu_input();

    // 1. CPU Modal Dialog
    if (m_char_phase == char_select_phase_t::CPU_COUNT || m_modal_cpu_open) {
        m_char_phase = char_select_phase_t::CPU_COUNT;
        m_modal_cpu_open = true;

        int clicked_cpu = -1;
        for (int n = 0; n <= 7; ++n) {
            const int nx = 280 + n * 30;
            if (m_mouse_x >= nx && m_mouse_x <= nx + 21 && m_mouse_y >= 283 && m_mouse_y <= 304) {
                m_cpu_count = n;
                if (is_mouse_lbutton_just_pressed()) {
                    clicked_cpu = n;
                }
                break;
            }
        }

        if (trig.left || is_any_player_key_just_pressed(ctrl_action_t::LEFT)) {
            m_cpu_count = (m_cpu_count > 0) ? (m_cpu_count - 1) : 0;
            play_ui_sound(SOUND_OK);
        } else if (trig.right || is_any_player_key_just_pressed(ctrl_action_t::RIGHT)) {
            m_cpu_count = (m_cpu_count < 7) ? (m_cpu_count + 1) : 7;
            play_ui_sound(SOUND_OK);
        }

        if (clicked_cpu >= 0 || trig.attack || is_any_player_key_just_pressed(ctrl_action_t::ATTACK)) {
            // Fill CPU slots for remaining unjoined slots
            int cpus_needed = m_cpu_count;
            for (int i = 0; i < 8 && cpus_needed > 0; ++i) {
                if (!m_slots[i].joined) {
                    m_slots[i].joined = true;
                    m_slots[i].is_human = false;
                    m_slots[i].is_ready = true;
                    m_slots[i].roster_idx = step_roster_index(i % std::max(1, roster_count), 1);
                    if (m_slots[i].roster_idx == 0) {
                        m_slots[i].roster_idx = 1;
                    }
                    m_slots[i].team = (i % 2 == 1) ? 2 : 1;
                    cpus_needed--;
                }
            }
            m_modal_cpu_open = false;
            play_ui_sound(SOUND_PASS);
            if (m_selected_mode == MODE_BATTLE) {
                enter_battle_setup();
            } else {
                m_char_phase = char_select_phase_t::MATCH_OPTIONS;
                m_match_opt_cursor = 0;
            }
            return;
        }

        if (trig.defend || is_any_player_key_just_pressed(ctrl_action_t::DEFEND) || is_key_just_pressed(VK_LF2_ESCAPE)) {
            m_modal_cpu_open = false;
            m_char_phase = char_select_phase_t::PLAYERS;
            for (int p = 0; p < 4; ++p) {
                if (m_slots[p].joined && m_slots[p].is_human) {
                    m_slots[p].is_ready = false;
                    m_slots[p].countdown = 5;
                    m_slots[p].countdown_timer = 0;
                }
            }
            play_ui_sound(SOUND_CANCEL);
            return;
        }
        return;
    }

    // 2. Match Options sub-phase (Arena/Stage + Difficulty selector)
    if (m_char_phase == char_select_phase_t::MATCH_OPTIONS) {
        int hovered = -1;
        if (m_mouse_x >= 240 && m_mouse_x <= 554) {
            for (int r = 0; r < 4; ++r) {
                const int ry = 210 + r * 38;
                if (m_mouse_y >= ry && m_mouse_y <= ry + 30) {
                    hovered = r;
                    m_match_opt_cursor = r;
                    break;
                }
            }
        }

        if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
            m_match_opt_cursor = (m_match_opt_cursor + 3) % 4;
            play_ui_sound(SOUND_OK);
        } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
            m_match_opt_cursor = (m_match_opt_cursor + 1) % 4;
            play_ui_sound(SOUND_OK);
        }

        if (trig.left || is_any_player_key_just_pressed(ctrl_action_t::LEFT)) {
            if (m_match_opt_cursor == 1) { cycle_arena_or_stage(-1); play_ui_sound(SOUND_OK); }
            else if (m_match_opt_cursor == 2) { cycle_difficulty(-1); play_ui_sound(SOUND_OK); }
        } else if (trig.right || is_any_player_key_just_pressed(ctrl_action_t::RIGHT)) {
            if (m_match_opt_cursor == 1) { cycle_arena_or_stage(1); play_ui_sound(SOUND_OK); }
            else if (m_match_opt_cursor == 2) { cycle_difficulty(1); play_ui_sound(SOUND_OK); }
        }

        const bool clicked = (hovered >= 0 && is_mouse_lbutton_just_pressed());
        if (clicked || trig.attack || is_any_player_key_just_pressed(ctrl_action_t::ATTACK)) {
            if (m_match_opt_cursor == 0) {
                play_ui_sound(SOUND_PASS);
                change_scene(scene_t::LOADING);
                return;
            } else if (m_match_opt_cursor == 1) {
                cycle_arena_or_stage(1);
                play_ui_sound(SOUND_OK);
            } else if (m_match_opt_cursor == 2) {
                cycle_difficulty(1);
                play_ui_sound(SOUND_OK);
            } else if (m_match_opt_cursor == 3) {
                m_char_phase = char_select_phase_t::PLAYERS;
                for (int p = 0; p < 8; ++p) {
                    if (!m_slots[p].is_human) {
                        m_slots[p].joined = false;
                        m_slots[p].is_ready = false;
                    } else if (m_slots[p].joined) {
                        m_slots[p].is_ready = false;
                        m_slots[p].countdown = 5;
                        m_slots[p].countdown_timer = 0;
                    }
                }
                play_ui_sound(SOUND_CANCEL);
            }
            return;
        }

        if (trig.defend || is_any_player_key_just_pressed(ctrl_action_t::DEFEND) || is_key_just_pressed(VK_LF2_ESCAPE)) {
            m_char_phase = char_select_phase_t::PLAYERS;
            for (int p = 0; p < 8; ++p) {
                if (!m_slots[p].is_human) {
                    m_slots[p].joined = false;
                    m_slots[p].is_ready = false;
                } else if (m_slots[p].joined) {
                    m_slots[p].is_ready = false;
                    m_slots[p].countdown = 5;
                    m_slots[p].countdown_timer = 0;
                }
            }
            play_ui_sound(SOUND_CANCEL);
        }
        return;
    }

    // 3. Poll player slots 0..3 for human input using configured player keys & mouse clicks
    int num_joined = 0;
    int num_ready_done = 0;

    if (is_mouse_lbutton_just_pressed()) {
        for (int p = 0; p < 4; ++p) {
            int32_t cx = 0, cy = 0;
            get_charmenu_card_pos(p, cx, cy);
            if (m_mouse_x >= cx && m_mouse_x <= cx + 120 && m_mouse_y >= cy && m_mouse_y <= cy + 160) {
                if (!m_slots[p].joined) {
                    m_slots[p].joined = true;
                    m_slots[p].is_human = true;
                    m_slots[p].is_ready = false;
                    m_slots[p].countdown = 5;
                    m_slots[p].countdown_timer = 0;
                    play_ui_sound(SOUND_JOIN);
                } else if (!m_slots[p].is_ready) {
                    m_slots[p].is_ready = true;
                    m_slots[p].countdown = 5;
                    m_slots[p].countdown_timer = 0;
                    play_ui_sound(SOUND_OK);
                } else {
                    m_slots[p].countdown = 0;
                }
                break;
            }
        }
    }

    for (int p = 0; p < 4; ++p) {
        if (!m_slots[p].joined) {
            // Authentic Join check: player p presses their own Attack key
            if (is_player_key_just_pressed(p, ctrl_action_t::ATTACK)) {
                m_slots[p].joined = true;
                m_slots[p].is_human = true;
                m_slots[p].is_ready = false;
                m_slots[p].countdown = 5;
                m_slots[p].countdown_timer = 0;
                play_ui_sound(SOUND_JOIN);
            }
        } else {
            num_joined++;
            if (!m_slots[p].is_ready) {
                if (is_player_key_just_pressed(p, ctrl_action_t::LEFT)) {
                    m_slots[p].roster_idx = step_roster_index(m_slots[p].roster_idx, -1);
                    play_ui_sound(SOUND_OK);
                } else if (is_player_key_just_pressed(p, ctrl_action_t::RIGHT)) {
                    m_slots[p].roster_idx = step_roster_index(m_slots[p].roster_idx, 1);
                    play_ui_sound(SOUND_OK);
                }

                if (is_player_key_just_pressed(p, ctrl_action_t::UP)) {
                    m_slots[p].team = (m_slots[p].team % 4) + 1;
                    play_ui_sound(SOUND_OK);
                } else if (is_player_key_just_pressed(p, ctrl_action_t::DOWN)) {
                    m_slots[p].team = (m_slots[p].team == 1) ? 4 : (m_slots[p].team - 1);
                    play_ui_sound(SOUND_OK);
                }

                if (is_player_key_just_pressed(p, ctrl_action_t::ATTACK)) {
                    m_slots[p].is_ready = true;
                    m_slots[p].countdown = 5;
                    m_slots[p].countdown_timer = 0;
                    play_ui_sound(SOUND_OK);
                } else if (is_player_key_just_pressed(p, ctrl_action_t::DEFEND)) {
                    m_slots[p].joined = false;
                    play_ui_sound(SOUND_CANCEL);
                }
            } else {
                // Player is locked in! Authentic mechanic: Jump button skips countdown
                if (is_player_key_just_pressed(p, ctrl_action_t::JUMP)) {
                    m_slots[p].countdown = 0;
                }

                if (is_player_key_just_pressed(p, ctrl_action_t::DEFEND)) {
                    m_slots[p].is_ready = false;
                    m_slots[p].countdown = 5;
                    m_slots[p].countdown_timer = 0;
                    play_ui_sound(SOUND_CANCEL);
                } else {
                    if (m_slots[p].countdown > 0) {
                        m_slots[p].countdown_timer++;
                        if (m_slots[p].countdown_timer >= 30) {
                            m_slots[p].countdown_timer = 0;
                            m_slots[p].countdown--;
                        }
                    } else {
                        num_ready_done++;
                    }
                }
            }
        }
    }

    // 4. If no players are joined, Defend or Escape returns to mode selection.
    //    If players are joined, global Escape unreadies/unjoins cleanly so mouse-only users are never trapped.
    if (num_joined == 0) {
        if (trig.defend || is_any_player_key_just_pressed(ctrl_action_t::DEFEND) || is_key_just_pressed(VK_LF2_ESCAPE)) {
            play_ui_sound(SOUND_CANCEL);
            change_scene(scene_t::MODE_SELECT);
            return;
        }
    } else if (is_key_just_pressed(VK_LF2_ESCAPE)) {
        bool any_still_joined = false;
        for (int p = 0; p < 4; ++p) {
            if (!m_slots[p].joined) continue;
            if (m_slots[p].is_ready) {
                m_slots[p].is_ready = false;
                m_slots[p].countdown = 5;
                m_slots[p].countdown_timer = 0;
                any_still_joined = true;
            } else {
                m_slots[p].joined = false;
            }
        }
        play_ui_sound(SOUND_CANCEL);
        if (!any_still_joined) {
            change_scene(scene_t::MODE_SELECT);
        }
        return;
    }

    // 5. If all joined players are ready and finished countdown
    if (num_joined > 0 && num_ready_done == num_joined) {
        play_ui_sound(SOUND_PASS);
        if (m_selected_mode == MODE_STAGE) {
            m_modal_cpu_open = false;
            m_char_phase = char_select_phase_t::MATCH_OPTIONS;
            m_match_opt_cursor = 0;
        } else {
            m_modal_cpu_open = true;
            m_char_phase = char_select_phase_t::CPU_COUNT;
            m_cpu_count = (m_selected_mode == MODE_VS) ? 1 : 0;
        }
    }
}

void app_t::get_charmenu_card_pos(int slot_idx, int32_t& out_x, int32_t& out_y) {
    const int col = slot_idx % 4;
    const int row = slot_idx / 4;
    out_x = 147 + col * 153;
    out_y = 94 + row * 212;
}

std::string app_t::format_charmenu_replay_path(int mode, int stage) {
    return "recording\\" + replay_recorder_t::generate_filename(mode, stage);
}

// VERIFIED: LF2 0x00429730
void app_t::render_char_select() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 0, 0, 16, 255, true);

    // Blit authentic CHARMENU.bmp at (40, 33) matching 0x00429730
    SDL_Texture* charmenu_tex = m_graphics.load_texture("data/ui/CHARMENU.bmp", false);
    if (charmenu_tex) {
        m_graphics.draw_sprite(charmenu_tex, nullptr, 40, 33);
    }

    const auto& roster = get_game_roster();
    // Authentic alternating CMA.bmp and CMA2.bmp for blinking join prompt
    const char* cma_file = ((m_frame_counter / 15) % 2 == 0) ? "data/ui/CMA.bmp" : "data/ui/CMA2.bmp";
    SDL_Texture* cma_tex = m_graphics.load_texture(cma_file, true);
    SDL_Texture* rface_tex = m_graphics.load_texture("data/ui/RFACE.bmp", true);

    // 8 card slots matching 0x00429730 geometry:
    // card_x = 147 + col * 153, card_y = 94 + row * 212
    for (int i = 0; i < 8; ++i) {
        int col = i % 4;
        int row = i / 4;
        int card_x = 147 + col * 153;
        int card_y = 94 + row * 212;

        if (!m_slots[i].joined) {
            if (cma_tex) {
                m_graphics.draw_sprite(cma_tex, nullptr, card_x, card_y + 27);
            }
            m_graphics.draw_text("Join?", card_x + 35, card_y + 125, 90, 150, 255, 1);
        } else {
            int r_idx = m_slots[i].roster_idx;
            if (r_idx == 0) {
                if (rface_tex) {
                    m_graphics.draw_sprite(rface_tex, nullptr, card_x, card_y);
                }
                m_graphics.draw_text("Random", card_x + 28, card_y + 147, 100, 180, 255, 1);
            } else if (r_idx > 0 && r_idx < static_cast<int>(roster.size())) {
                SDL_Texture* head_tex = m_graphics.load_texture(roster[r_idx].head_f, true);
                if (head_tex) {
                    m_graphics.draw_sprite(head_tex, nullptr, card_x, card_y);
                }
                m_graphics.draw_text(roster[r_idx].name, card_x + 28, card_y + 147, 255, 255, 255, 1);
            }

            std::string player_str = "CPU";
            if (m_slots[i].is_human && i < 4) {
                player_str = (m_control_cfg.players[i].name[0] != '\0')
                    ? std::string(m_control_cfg.players[i].name)
                    : ("P" + std::to_string(i + 1));
            }
            m_graphics.draw_text(player_str, card_x + 28, card_y + 125, 255, 255, 255, 1);

            std::string team_str = "Team " + std::to_string(m_slots[i].team);
            m_graphics.draw_text(team_str, card_x + 28, card_y + 169, 100, 200, 255, 1);

            if (m_slots[i].is_ready) {
                // Golden highlight border around locked-in slot
                m_graphics.draw_rect(card_x - 1, card_y - 1, 122, 122, 255, 215, 0, 255, false);

                // Authentic Countdown Numbers (CM5..CM1.bmp) centered over portrait card
                int cd = std::clamp(m_slots[i].countdown, 1, 5);
                std::string cm_file = "data/ui/CM" + std::to_string(cd) + ".bmp";
                SDL_Texture* cm_tex = m_graphics.load_texture(cm_file, true);
                if (cm_tex) {
                    m_graphics.draw_sprite(cm_tex, nullptr, card_x + 34, card_y + 31);
                }
            }
        }
    }

    // Modal popup: "How many Computer Players?"
    if (m_modal_cpu_open) {
        m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 0, 0, 0, 140, true);

        SDL_Texture* cmc_tex = m_graphics.load_texture("data/ui/CMC.bmp", false);
        if (cmc_tex) {
            m_graphics.draw_sprite(cmc_tex, nullptr, 214, 219);
        }

        for (int n = 0; n <= 7; ++n) {
            int num_x = 286 + n * 30;
            int num_y = 286;
            bool selected = (n == m_cpu_count);
            m_graphics.draw_text(std::to_string(n), num_x, num_y, selected ? 255 : 170, selected ? 255 : 170, 255, 1);

            if (selected) {
                m_graphics.draw_rect(280 + n * 30, 283, 21, 21, 255, 255, 255, 255, false);
            }
        }
    }

    // Match Options overlay: Arena/Stage & Difficulty selector (0x00429730)
    if (m_char_phase == char_select_phase_t::MATCH_OPTIONS) {
        m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 0, 0, 0, 150, true);
        m_graphics.draw_rect(214, 175, 366, 210, 18, 37, 101, 240, true);
        m_graphics.draw_rect(214, 175, 366, 210, 150, 190, 255, 255, false);

        std::string arena_or_stage_label;
        if (m_selected_mode == MODE_STAGE) {
            if (m_selected_stage_choice < 5) {
                arena_or_stage_label = "Stage: Stage " + std::to_string(m_selected_stage_choice + 1);
            } else {
                arena_or_stage_label = "Stage: Survival Stage";
            }
        } else {
            if (m_selected_bg_id == -1) {
                arena_or_stage_label = "Background: Random";
            } else if (const background_t* bg = find_background(m_selected_bg_id)) {
                arena_or_stage_label = "Background: " + bg->name;
            } else {
                arena_or_stage_label = "Background: Lee On Road";
            }
        }

        const std::string rows[4] = {
            "Fight!",
            arena_or_stage_label,
            std::string("Difficulty: ") + get_difficulty_name(m_difficulty),
            "Back"
        };

        for (int r = 0; r < 4; ++r) {
            const int ry = 210 + r * 38;
            const bool sel = (r == m_match_opt_cursor);
            if (sel) {
                m_graphics.draw_rect(240, ry, 314, 30, 45, 75, 165, 230, true);
                m_graphics.draw_rect(240, ry, 314, 30, 255, 215, 0, 255, false);
            } else {
                m_graphics.draw_rect(240, ry, 314, 30, 24, 42, 90, 200, true);
            }
            m_graphics.draw_text(rows[r], 254, ry + 10,
                                 sel ? 255 : 200, sel ? 255 : 220, sel ? 180 : 255, 1);
        }
    }
}

void app_t::update_loading() {
    if (m_loading_timer == 0 && !m_manifest_loaded) {
        load_game_manifest("data/data.txt", "data/stage.dat", m_renderer != nullptr);
    }
    m_loading_timer++;

    start_battle();
    change_scene(scene_t::BATTLE);
}

void app_t::render_loading() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 11, 28, 92, 255, true);

    // Authentic full-screen loading background with chibi lineup & Now Loading
    SDL_Texture* wait_tex = m_graphics.load_texture("data/ui/MENU_WAIT.bmp", false);
    if (wait_tex) {
        m_graphics.draw_sprite(wait_tex, nullptr, 0, 0);
    }

    // Dynamic file loading progress indicator (matching authentic 0x004242E0 layout & pulse color)
    if (!m_loading_filename.empty()) {
        const uint32_t col = (m_loading_state.last_text_color != 0) ? m_loading_state.last_text_color : 0xffffffu;
        const uint8_t r = static_cast<uint8_t>((col >> 16) & 0xffu);
        const uint8_t g = static_cast<uint8_t>((col >> 8) & 0xffu);
        const uint8_t b = static_cast<uint8_t>(col & 0xffu);
        m_graphics.draw_text(m_loading_filename, 0x260, 0x3c, r, g, b, 1);
    }

    SDL_Texture* cursor_tex = m_graphics.load_texture("LF2_CURSOR2.bmp", true);
    if (cursor_tex) {
        const int32_t cx = std::min<int32_t>(m_mouse_x, 0x307);
        const int32_t cy = std::min<int32_t>(m_mouse_y + 2, 0x217);
        m_graphics.draw_sprite(cursor_tex, nullptr, cx, cy, false);
    }
}

void app_t::start_battle() {
    if (!m_manifest_loaded) {
        load_game_manifest("data/data.txt", "data/stage.dat", false);
        if (!m_manifest_loaded) {
            free_loaded_files();
        }
    }
    std::memset(&m_world, 0, sizeof(m_world));
    std::memset(m_fighters, 0, sizeof(m_fighters));
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&m_fighters[i]);
        m_world.objects[i] = &m_fighters[i];
    }
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        m_world.files[i] = m_loaded_files[i];
    }
    m_num_fighters = 0;
    m_battle_paused = false;

    // Reset 0x0041BC90 Master Battle Loop state machine
    m_input_phase = 0;
    m_pause_req = 0;
    m_pause_next = 0;
    m_pause_state = 0;
    m_fkey_state = 0;
    m_fast_forward = false;
    m_unlimited_mp = false;
    m_sky_weapon_cmd = 0;
    m_recover_cmd = 0;
    m_f6_uses = 0;
    m_f7_uses = 0;
    m_f8_uses = 0;
    m_f9_uses = 0;
    m_shake = 0;
    m_counter_12 = 0;
    m_counter_3 = 0;
    m_round_counter = 0;
    m_winning_team = -1;
    m_battle_elapsed = 0;
    m_hud_visible = true;
    m_replay_panning = false;
    m_replay_cam_x = -1000;
    m_replay_cam_vx = 0;
    m_net_seq = 0;
    m_last_net_sync = SyncResult::OK;

    // Select arena: Random (-1) -> manifest lookup by selected ID -> first manifest arena -> direct file -> Arena 99 default
    m_stage_loaded = false;
    m_camera_vx = 0;
    m_stage_camera_bound = 0;
    m_stage_player_x_bound = 0;
    m_stage_go_indicator = false;
    m_stage_go_blink = 0;
    m_stage_banner_timer = 0;
    m_stage_clear_timer = 0;
    m_stage_clear_state = 0;
    m_stage_curtain_step = 0;
    m_is_survival_stage = false;
    m_curtain_active = false;

    int32_t chosen_bg_id = m_selected_bg_id;
    if (chosen_bg_id == -1) {
        const int32_t pool_count = static_cast<int32_t>(m_backgrounds.size()) + 1; // +1 for Arena 99
        const int32_t pick = lf2_random(0xda, pool_count);
        if (pick < static_cast<int32_t>(m_backgrounds.size())) {
            chosen_bg_id = m_backgrounds[static_cast<size_t>(pick)].id;
        } else {
            chosen_bg_id = 99;
        }
    }

    if (const background_t* selected_bg = find_background(chosen_bg_id)) {
        m_background = *selected_bg;
        m_stage_loaded = true;
    } else if (!m_backgrounds.empty()) {
        m_background = m_backgrounds[0];
        m_stage_loaded = true;
    } else {
        const std::string bg_candidates[] = {
            "bg/sys/hkc/bg.dat",
            "bg/template/1/bg.dat"
        };
        for (const auto& bg_path : bg_candidates) {
            if (m_background.load_from_file(bg_path)) {
                m_stage_loaded = true;
                break;
            }
        }
        if (!m_stage_loaded) {
            m_background = m_default_arena_bg;
            m_stage_loaded = true;
        }
    }
    m_camera.set_stage_width(m_background.width);

    const auto& roster = get_game_roster();
    std::vector<int> std_heroes;
    for (int r = 1; r < static_cast<int>(roster.size()); ++r) {
        if (roster[static_cast<size_t>(r)].id > 0 && roster[static_cast<size_t>(r)].id < 30) {
            std_heroes.push_back(r);
        }
    }
    int32_t z_mid = m_stage_loaded ? ((m_background.zboundary_min + m_background.zboundary_max) / 2) : 250;

    for (int i = 0; i < 8; ++i) {
        if (!m_slots[i].joined) continue;

        int r_idx = m_slots[i].roster_idx;
        if (r_idx <= 0 || r_idx >= static_cast<int>(roster.size())) {
            // Authentic random pick: select among standard heroes (id < 30)
            r_idx = !std_heroes.empty()
                ? std_heroes[static_cast<size_t>(lf2_random(0xd9 + static_cast<uint32_t>(i),
                                                            static_cast<int32_t>(std_heroes.size())))]
                : 1;
        }

        const auto& entry = roster[r_idx];
        file_t* loaded_file = find_loaded_file(entry.id);
        if (!loaded_file) {
            if (m_loaded_file_count >= MAX_FILES) {
                continue;
            }
            file_t* adhoc_file = new file_t();
            if (!dat_loader_t::load_file(adhoc_file, entry.dat_file, entry.id, TYPE_CHARACTER)) {
                delete adhoc_file;
                continue;
            }
            m_loaded_files[m_loaded_file_count] = adhoc_file;
            m_world.files[m_loaded_file_count] = adhoc_file;
            m_loaded_file_count++;
            loaded_file = adhoc_file;
        }

        object_t* fighter = &m_fighters[m_num_fighters];
        object_init(fighter);
        fighter->file = loaded_file;
        fighter->weapon_hp = loaded_file->weapon_hp;
        fighter->team = m_slots[i].team;
        fighter->owner = static_cast<uint32_t>(i);
        fighter->hp = 500;
        fighter->dark_hp = 500;
        fighter->max_hp = 500;
        fighter->mp = 500;
        fighter->invincible_time = 75;
        if ((m_selected_mode == MODE_1ON1 || m_selected_mode == MODE_2ON2) && m_tournament_has_active_match) {
            const int32_t carried = std::clamp(m_tournament_slot_hp[i], 1, 500);
            fighter->hp = carried;
            fighter->dark_hp = carried;
        }

        if (m_selected_mode == MODE_STAGE) {
            fighter->x = 50 + lf2_random(0xdf + static_cast<uint32_t>(i), 30);
        } else {
            fighter->x = (m_num_fighters == 0) ? 250 : (450 + (m_num_fighters - 1) * 130);
        }
        fighter->y = 0;
        fighter->z = z_mid + ((m_num_fighters % 2 == 0) ? -20 : 20);
        fighter->x_position = fighter->x;
        fighter->y_position = 0.0;
        fighter->z_position = fighter->z;
        fighter->facing = (m_selected_mode == MODE_STAGE || m_num_fighters == 0) ? FACING_RIGHT : FACING_LEFT;
        fighter->frame_id1 = 0;

        m_world.objects[m_num_fighters] = fighter;
        m_world.is_object_exists[m_num_fighters] = 1;
        m_num_fighters++;
    }

    m_camera.x = 0;
    m_camera.y = 0;
    get_audio_system().set_camera_x(m_camera.x);
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        m_world.files[i] = m_loaded_files[i];
    }

    // Mode-specific initialization (0x0041C920 & 0x00438B40) & BGM transition
    if (m_selected_mode == MODE_STAGE) {
        if (m_stage_mgr.get_stage_count() == 0) {
            m_stage_mgr.load_stages("data/stage.dat");
        }

        uint32_t stage_id = static_cast<uint32_t>(std::clamp(m_selected_stage_choice, 0, 5) * 10);
        if (stage_id == 0 && !m_stage_mgr.get_stage(0) && m_stage_mgr.get_stage(1)) {
            stage_id = 1;
        }
        m_is_survival_stage = (stage_id >= 50);

        const int32_t stage_bg_id = std::clamp(m_selected_stage_choice, 0, 5) + 1;
        if (const background_t* st_bg = find_background(stage_bg_id)) {
            m_background = *st_bg;
            m_stage_loaded = true;
            m_camera.set_stage_width(m_background.width);
        }

        m_stage_mgr.set_difficulty(m_difficulty);
        m_stage_mgr.set_bg_bounds(m_background.width, m_background.zboundary_min, m_background.zboundary_max);

        m_survival_mgr.reset();
        const int32_t clamped_surv = std::clamp(m_difficulty, 0, 2);
        m_survival_mgr.set_difficulty(static_cast<survival_difficulty_t>(clamped_surv));
        m_stage_banner_timer = 70;

        if (m_is_survival_stage && !m_stage_mgr.get_stage(50)) {
            const auto wave = m_survival_mgr.generate_wave(1);
            m_stage_mgr.spawn_custom_wave(&m_world, wave.spawns);
            get_bgm_manager().play(wave.bgm);
        } else {
            const stage_definition_t* st = m_stage_mgr.get_stage(stage_id);
            if (st && !st->phases.empty() && !st->phases[0].music.empty()) {
                get_bgm_manager().play(st->phases[0].music);
            } else {
                get_bgm_manager().on_stage_start(static_cast<int>(stage_id / 10 + 1));
            }
            m_stage_mgr.start_stage(stage_id, &m_world);
        }

        if (const stage_phase_t* p0 = m_stage_mgr.get_current_phase()) {
            m_stage_player_x_bound = (p0->bound > 0) ? p0->bound : 0;
            m_stage_camera_bound = (p0->bound > 794) ? (p0->bound - 794) : 0;
        }
    } else {
        if (!get_bgm_manager().get_staged_track_path().empty() &&
            get_bgm_manager().get_current_track_id() != BGM_TRACK_MAIN) {
            get_bgm_manager().play_staged();
        } else {
            get_bgm_manager().play_track(BGM_TRACK_RANDOM);
        }
        if (m_selected_mode == MODE_BATTLE) {
            std::memset(m_battle_troop_death_counted, 0, sizeof(m_battle_troop_death_counted));
            if (m_battle_hud_ctx.slot_count == 0) {
                apply_battle_setup_preset(0, 1, 1, 100);
                apply_battle_setup_preset(1, 1, 1, 100);
            }
            m_battle_hud_ctx.file_templates = m_loaded_files;
            m_battle_hud_ctx.file_count = static_cast<int32_t>(m_loaded_file_count);
            m_battle_hud_ctx.bg_width = m_background.width;
            m_battle_hud_ctx.bg_zmin = m_background.zboundary_min;
            m_battle_hud_ctx.bg_zmax = m_background.zboundary_max;
            m_battle_hud_ctx.team1_kills_or_deaths = 0;
            m_battle_hud_ctx.team2_kills_or_deaths = 0;
            m_battle_hud_ctx.battle_over = 0;
            m_last_battle_hud = battle_hud_result_t{};

            m_battle_mgr.reset();
            battle_army_t army1;
            army1.army_id = 0;
            army1.team_id = 1;
            apply_authentic_battle_preset(army1, std::max(0, m_battle_hud_ctx.team1_formation),
                                          m_battle_hud_ctx.team1_ratio_mode + 1);
            m_battle_mgr.add_army(army1);
            battle_army_t army2;
            army2.army_id = 1;
            army2.team_id = 2;
            apply_authentic_battle_preset(army2, std::max(0, m_battle_hud_ctx.team2_formation),
                                          m_battle_hud_ctx.team2_ratio_mode + 1);
            m_battle_mgr.add_army(army2);
        }
    }

    // Auto-record replay when control.txt replay_mode is enabled (0x0043d2c0)
    if (!m_has_playback_replay && m_control_cfg.replay_mode != 0 && m_selected_mode != MODE_DEMO) {
        replay_initial_state_t init_st{};
        init_st.game_mode = static_cast<int32_t>(m_selected_mode);
        init_st.difficulty = m_difficulty;
        init_st.stage_number = static_cast<int32_t>(m_stage_mgr.get_current_stage_id());
        init_st.unlock_chars = (m_cheat_lf2net == 'd') ? 1 : 0;
        init_st.unlock_fkeys = (m_cheat_herofighter == 'd') ? 1 : 0;
        init_st.bg_id = 99;
        for (size_t bi = 0; bi < m_backgrounds.size(); ++bi) {
            if (m_backgrounds[bi].id == m_background.id) {
                init_st.bg_id = static_cast<int32_t>(bi);
                break;
            }
        }
        init_st.data_crc = m_data_crc;
        init_st.version_code = static_cast<int32_t>(m_net_version);
        for (int p = 0; p < 4; ++p) {
            init_st.player_names[static_cast<size_t>(p)] = m_control_cfg.players[p].name;
        }
        init_st.author_name = m_control_cfg.profile_name;
        init_st.info_text = m_control_cfg.profile_info;
        init_st.password_header = m_control_cfg.profile_email;
        init_st.bgm_path = get_bgm_manager().get_current_track_path();
        init_st.is_object_exists = m_world.is_object_exists;
        init_st.objects = m_world.objects;
        init_st.troop_reserve = m_battle_hud_ctx.reserve_counts;
        init_st.troop_cap = m_battle_hud_ctx.active_caps;
        init_st.prng_index = static_cast<int32_t>(lf2_random_get_index());
        std::string fn;
        if (m_selected_mode == MODE_1ON1 || m_selected_mode == MODE_2ON2) {
            fn = m_tournament_mgr.generate_replay_filename(m_tournament_mgr.get_current_round());
        } else if (m_selected_mode == MODE_BATTLE) {
            fn = format_current_battle_replay_filename();
        } else {
            fn = replay_recorder_t::generate_filename(static_cast<int>(m_selected_mode),
                                                      m_selected_stage_choice);
        }
        std::filesystem::path full_path = std::filesystem::path(m_replay_dir) / fn;
        if (m_replay_recorder.start_authentic_recording_with_state(init_st, full_path.string())) {
            trigger_recording_notify(1, fn);
        }
    }
}

void app_t::restore_replay_backup() {
    if (!m_replay_backup.active) {
        return;
    }
    m_difficulty = m_replay_backup.difficulty;
    m_cheat_lf2net = (m_replay_backup.unlock_chars != 0) ? 'd' : 'u';
    m_cheat_herofighter = (m_replay_backup.unlock_fkeys != 0) ? 'd' : 'u';
    for (int p = 0; p < 4; ++p) {
        std::strncpy(m_control_cfg.players[p].name,
                     m_replay_backup.player_names[static_cast<size_t>(p)].c_str(), 15);
        m_control_cfg.players[p].name[15] = '\0';
    }
    std::strncpy(m_control_cfg.profile_name, m_replay_backup.profile_name.c_str(), 63);
    m_control_cfg.profile_name[63] = '\0';
    std::strncpy(m_control_cfg.profile_info, m_replay_backup.profile_info.c_str(), 63);
    m_control_cfg.profile_info[63] = '\0';
    std::strncpy(m_control_cfg.profile_email, m_replay_backup.profile_email.c_str(), 63);
    m_control_cfg.profile_email[63] = '\0';
    m_replay_backup.active = false;
}

void app_t::return_to_menu() {
    play_ui_sound(SOUND_CANCEL);
    get_audio_system().stop_all();
    if (m_net_mgr == &m_owned_net_mgr && m_owned_net_mgr.is_connected()) {
        m_owned_net_mgr.close_and_exit(&m_net_session);
        m_net_mgr = nullptr;
    }
    if (m_replay_recorder.is_recording()) {
        m_replay_recorder.cancel_recording();
        trigger_recording_notify(3, "");
    }
    if (m_replay_player.is_open()) {
        m_replay_player.close();
    }
    restore_replay_backup();
    m_replay_author.clear();
    m_replay_info.clear();
    m_has_playback_replay = false;
    m_tournament_has_active_match = false;
    m_in_battle = false;
    if (!m_manifest_loaded) {
        free_loaded_files();
    }
    std::memset(&m_world, 0, sizeof(m_world));
    std::memset(m_fighters, 0, sizeof(m_fighters));
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&m_fighters[i]);
        m_world.objects[i] = &m_fighters[i];
    }
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        m_world.files[i] = m_loaded_files[i];
    }
    m_num_fighters = 0;
    m_battle_paused = false;

    // Reset 0x0041BC90 Master Battle Loop state machine
    m_input_phase = 0;
    m_pause_req = 0;
    m_pause_next = 0;
    m_pause_state = 0;
    m_fkey_state = 0;
    m_fast_forward = false;
    m_unlimited_mp = false;
    m_sky_weapon_cmd = 0;
    m_recover_cmd = 0;
    m_f6_uses = 0;
    m_f7_uses = 0;
    m_f8_uses = 0;
    m_f9_uses = 0;
    m_shake = 0;
    m_counter_12 = 0;
    m_counter_3 = 0;
    m_round_counter = 0;
    m_winning_team = -1;
    m_battle_elapsed = 0;
    m_hud_visible = true;
    m_replay_panning = false;
    m_replay_cam_x = -1000;
    m_replay_cam_vx = 0;
    m_net_seq = 0;
    m_last_net_sync = SyncResult::OK;
    m_camera_vx = 0;
    m_stage_camera_bound = 0;
    m_stage_player_x_bound = 0;
    m_stage_go_indicator = false;
    m_stage_go_blink = 0;
    m_stage_banner_timer = 0;
    m_stage_clear_timer = 0;
    m_stage_clear_state = 0;
    m_stage_curtain_step = 0;
    m_is_survival_stage = false;
    m_curtain_active = false;

    if (get_bgm_manager().is_enabled()) {
        get_bgm_manager().play_track(BGM_TRACK_MAIN);
    }
    change_scene(scene_t::MODE_SELECT);
}

file_t* app_t::find_loaded_file(uint32_t file_id) const {
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        if (m_world.files[i] && m_world.files[i]->id == file_id) {
            return m_world.files[i];
        }
    }
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        if (m_loaded_files[i] && m_loaded_files[i]->id == file_id) {
            return m_loaded_files[i];
        }
    }
    return nullptr;
}

int32_t app_t::find_free_dynamic_slot() const {
    for (uint32_t i = 50; i < MAX_OBJECTS; ++i) {
        if (m_world.is_object_exists[i] == 0) {
            if (!m_world.objects[i]) {
                const_cast<app_t*>(this)->m_world.objects[i] = const_cast<object_t*>(&m_fighters[i]);
            }
            return static_cast<int32_t>(i);
        }
    }
    return -1;
}

void app_t::clear_vrest_for_slot(int32_t slot) {
    if (slot < 0 || slot >= static_cast<int32_t>(MAX_OBJECTS)) return;
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (m_world.is_object_exists[i] != 0 && m_world.objects[i]) {
            m_world.objects[i]->vrest_of_objects[slot] = 0;
        }
    }
}

void app_t::dispatch_fkey_action(uint8_t fkey_vk, replay_frame_10_t& rec_out) {
    const bool stage_fkeys_ok = (m_selected_mode == MODE_VS || m_cheat_herofighter == 'd');
    switch (fkey_vk) {
    // VERIFIED: LF2 0x00416c70
    case 0xFE: // Secret lf2.net toggle (0x00416C70)
        rec_out.unlock_flags |= REPLAY_UNLOCK_LF2NET;
        m_cheat_lf2net = (m_cheat_lf2net == 'd') ? 'u' : 'd';
        play_ui_sound(SOUND_OK);
        break;
    // VERIFIED: LF2 0x00416ca0
    case 0xFF: // Secret herofighter.com toggle (0x00416CA0)
        rec_out.unlock_flags |= REPLAY_UNLOCK_HEROFIGHTER;
        m_cheat_herofighter = (m_cheat_herofighter == 'd') ? 'u' : 'd';
        play_ui_sound(SOUND_OK);
        break;
    // VERIFIED: LF2 0x00416dd0
    case VK_LF2_F1: // Pause toggle (0x00416DD0)
        m_pause_req = 1 - m_pause_state;
        m_pause_next = m_pause_req;
        m_battle_paused = (m_pause_req == 1);
        get_bgm_manager().set_paused(m_battle_paused);
        play_ui_sound(SOUND_OK);
        break;
    // VERIFIED: LF2 0x00416df0
    case VK_LF2_F2: // Single-frame step (0x00416DF0)
        m_pause_next = 1;
        m_pause_req = 0;
        m_battle_paused = false;
        break;
    // VERIFIED: LF2 0x00416e10
    case VK_LF2_F3: // Lock F6-F9 keys (0x00416E10)
        rec_out.func_flags |= REPLAY_FKEY_F3;
        m_fkey_state = 2;
        break;
    // VERIFIED: LF2 0x00416cd0
    case VK_LF2_F4: // Match exit / round trigger (0x00416CD0)
        m_pause_state = 0;
        m_pause_req = 0;
        m_pause_next = 0;
        m_battle_paused = false;
        m_fast_forward = false;
        if (m_has_playback_replay) {
            if (m_replay_player.is_open()) {
                m_replay_player.close();
            }
            m_has_playback_replay = false;
            m_selected_mode = MODE_PLAYBACK;
            m_round_counter = 0;
            restore_replay_backup();
            if (m_window) return_to_menu();
        } else if (m_selected_mode != MODE_1ON1 && m_selected_mode != MODE_2ON2) {
            m_round_counter = 350;
        } else {
            if (m_replay_recorder.is_recording() && m_round_counter < 101) {
                m_replay_recorder.cancel_recording();
                trigger_recording_notify(3, "");
            }
            m_round_counter = 0;
            if (m_window) return_to_menu();
        }
        break;
    // VERIFIED: LF2 0x00416e30
    case VK_LF2_F5: // Simulation speed toggle (0x00416E30)
        m_fast_forward = !m_fast_forward;
        m_key_states[VK_LF2_F5] = 'u';
        break;
    // VERIFIED: LF2 0x00416e60
    case VK_LF2_F6: // Unlimited MP toggle (0x00416E60)
        if (m_fkey_state < 2 && stage_fkeys_ok) {
            rec_out.func_flags |= REPLAY_FKEY_F6;
            m_unlimited_mp = !m_unlimited_mp;
            m_f6_uses++;
            m_fkey_state = 1;
        }
        break;
    // VERIFIED: LF2 0x00416eb0
    case VK_LF2_F7: // Recover HP/MP (0x00416EB0)
        if (m_fkey_state < 2 && stage_fkeys_ok) {
            rec_out.func_flags |= REPLAY_FKEY_F7;
            if (m_round_counter == 0) {
                m_recover_cmd = 1 - m_recover_cmd;
                m_f7_uses++;
                m_fkey_state = 1;
            }
        }
        break;
    // VERIFIED: LF2 0x00416f10
    case VK_LF2_F8: // Drop weapons from sky (0x00416F10)
        if (m_fkey_state < 2 && stage_fkeys_ok) {
            rec_out.func_flags |= REPLAY_FKEY_F8;
            if (m_round_counter == 0) {
                m_f8_uses++;
                m_sky_weapon_cmd = 1;
                m_fkey_state = 1;
            }
        }
        break;
    // VERIFIED: LF2 0x00416f60
    case VK_LF2_F9: // Destroy items / stage enemies (0x00416F60)
        if (m_fkey_state < 2 && stage_fkeys_ok) {
            rec_out.func_flags |= REPLAY_FKEY_F9;
            if (m_round_counter == 0) {
                m_f9_uses++;
                m_sky_weapon_cmd = 2;
                m_fkey_state = 1;
            }
        }
        break;
    default:
        break;
    }
}

void app_t::dispatch_replay_fkey_flags(const replay_frame_10_t& rec, replay_frame_10_t& rec_out) {
    if (rec.unlock_flags & REPLAY_UNLOCK_LF2NET) dispatch_fkey_action(0xFE, rec_out);
    if (rec.unlock_flags & REPLAY_UNLOCK_HEROFIGHTER) dispatch_fkey_action(0xFF, rec_out);
    if (rec.func_flags & REPLAY_FKEY_F3) dispatch_fkey_action(VK_LF2_F3, rec_out);
    if (rec.func_flags & REPLAY_FKEY_F6) dispatch_fkey_action(VK_LF2_F6, rec_out);
    if (rec.func_flags & REPLAY_FKEY_F7) dispatch_fkey_action(VK_LF2_F7, rec_out);
    if (rec.func_flags & REPLAY_FKEY_F8) dispatch_fkey_action(VK_LF2_F8, rec_out);
    if (rec.func_flags & REPLAY_FKEY_F9) dispatch_fkey_action(VK_LF2_F9, rec_out);
}

// VERIFIED: LF2 0x0041bc90
void app_t::step_battle_frame() {
    // 1. Two-frame input phase alternation (0 <-> 1) & phase-0 pause latch
    m_input_phase = (m_input_phase + 1) & 1;
    const bool prev_paused = (m_pause_state == 1);
    if (m_input_phase == 0) {
        m_pause_state = m_pause_req;
        m_pause_req = m_pause_next;
    }
    const bool paused = (m_pause_state == 1);
    m_battle_paused = paused;
    if (paused != prev_paused) {
        get_bgm_manager().set_paused(paused);
    }

    // 2. Replay viewer HUD toggle (F6) & manual camera pan (Left/Right/Down)
    if (m_has_playback_replay) {
        if (is_key_down(VK_LF2_F6)) {
            m_hud_visible = !m_hud_visible;
            m_key_states[VK_LF2_F6] = 'u';
        }
        if (is_key_down(VK_LF2_LEFT) || is_key_down(VK_LF2_RIGHT)) {
            if (!m_replay_panning) {
                m_replay_cam_x = m_camera.x;
                m_replay_panning = true;
            }
            if (is_key_down(VK_LF2_LEFT)) m_replay_cam_vx -= 5;
            if (is_key_down(VK_LF2_RIGHT)) m_replay_cam_vx += 5;
        }
        if (is_key_down(VK_LF2_DOWN)) {
            m_replay_panning = false;
            m_replay_cam_vx = 0;
        } else if (m_replay_panning) {
            m_replay_cam_x += m_replay_cam_vx;
            m_replay_cam_vx = (m_replay_cam_vx * 6) / 7;
        } else {
            m_replay_cam_vx = 0;
        }
    }

    replay_frame_10_t local_rec{};
    replay_frame_10_t playback_rec{};
    bool checksum_ok = true;
    if (m_has_playback_replay && m_replay_player.is_open() && !paused) {
        const size_t check_frame = m_replay_player.get_current_frame();
        const int32_t actual_hp = compute_active_hp_sum(m_world);
        if (m_replay_player.read_frame_10(playback_rec, actual_hp, checksum_ok)) {
            if (m_replay_player.get_format() == replay_format_t::AUTHENTIC_V2_RAW &&
                (check_frame % AUTHENTIC_LFR_HP_INTERVAL) == 0) {
                if (checksum_ok) {
                    m_replay_hp_checks_passed++;
                } else {
                    m_replay_hp_checks_failed++;
                    m_replay_checksum_failed = true;
                    m_replay_desync_frame = static_cast<int32_t>(check_frame);
                    m_replay_expected_hp = m_replay_player.get_expected_hp_sum(check_frame);
                    m_replay_actual_hp = actual_hp;
                }
            }
            if (!checksum_ok) {
                m_replay_player.close();
                m_has_playback_replay = false;
                m_selected_mode = MODE_PLAYBACK;
                restore_replay_backup();
                if (m_window) return_to_menu();
                return;
            }
        } else {
            m_replay_player.close();
            m_has_playback_replay = false;
            m_selected_mode = MODE_PLAYBACK;
            restore_replay_backup();
            if (m_window) return_to_menu();
            return;
        }
    }

    const int32_t unlock_chars = (m_cheat_lf2net == 'd') ? 1 : 0;
    const int32_t z_min = m_stage_loaded ? m_background.zboundary_min : 0;
    const int32_t z_max = m_stage_loaded ? m_background.zboundary_max : 400;
    const int32_t stage_w = m_stage_loaded ? m_background.width : 2000;

    ai_world_params_t ai_params;
    ai_params.mode = static_cast<int32_t>(m_selected_mode);
    ai_params.difficulty = m_difficulty;
    ai_params.stage_width = stage_w;
    ai_params.zboundary_min = z_min;
    ai_params.zboundary_max = z_max;
    ai_params.stage_bound = m_stage_player_x_bound;
    ai_params.stage_last_phase = m_stage_go_indicator ? 1 : 0;
    ai_params.random_game = (m_selected_mode == MODE_DEMO);
    ai_params.unlock_chars = unlock_chars;

    const bool net_active = (m_net_mgr != nullptr && m_net_mgr->is_connected());
    net_packet_t local_pkt{};
    net_packet_t remote_pkt{};
    network_manager_t::init_packet(local_pkt);

    bool input_tick_done[MAX_OBJECTS]{};
    player_key_bindings_t dispatch_controls[4]{};
    for (int p = 0; p < 4; ++p) {
        dispatch_controls[p].device = m_control_cfg.players[p].device;
        for (int k = 0; k < 11; ++k) {
            dispatch_controls[p].keys[k] = m_control_cfg.players[p].keys[k];
        }
    }
    int32_t slot_types[8]{};
    uint8_t net_local_inputs[8]{};
    if (!paused) {
        for (uint32_t i = 0; i < 8; ++i) {
            if (!m_world.is_object_exists[i] || !m_world.objects[i]) continue;
            uint32_t slot = m_world.objects[i]->owner;
            const bool is_human_slot = (slot < 4 && m_slots[slot].joined && m_slots[slot].is_human);
            if (!m_has_playback_replay && net_active && m_net_session.connected_flag != 0) {
                if (m_net_session.slot_map[i] > 0) {
                    slot_types[i] = m_net_session.slot_map[i];
                }
            } else if (!m_has_playback_replay && is_human_slot && (net_active || m_selected_mode != MODE_DEMO)) {
                slot_types[i] = static_cast<int32_t>(slot) + 1;
            } else if (!m_has_playback_replay && !net_active && m_world.objects[i]->file &&
                       slot < 8 && m_slots[slot].joined) {
                ai_tick(&m_world, i, ai_params);
                input_tick_done[i] = true;
            }
        }

        input_dispatch_ctx_t dispatch_ctx{};
        dispatch_ctx.slot_types = slot_types;
        dispatch_ctx.controls = dispatch_controls;
        dispatch_ctx.key_states = m_key_states;
        dispatch_ctx.joysticks = get_joystick_slots();
        dispatch_ctx.playback_replay = m_has_playback_replay;
        dispatch_ctx.record_replay = m_replay_recorder.is_recording() || net_active;
        dispatch_ctx.net_active = net_active;
        dispatch_ctx.net_local_inputs = net_local_inputs;
        dispatch_ctx.ai_params = &ai_params;

        slot_dispatch_inputs_and_ai(&m_world, (net_active || m_has_playback_replay) ? m_input_phase : 0,
                                    dispatch_ctx, local_rec.inputs);

        if (net_active) {
            for (uint32_t i = 0; i < 8; ++i) {
                if (slot_types[i] > 0) {
                    local_pkt.player_inputs[i] = static_cast<uint8_t>(NET_KEY_IDLE | net_local_inputs[i]);
                    local_rec.inputs[i] = local_pkt.player_inputs[i];
                }
            }
        }
    }

    // 3. Phase-0 F1-F9 dispatch & lockstep synchronization (0x0041BC90 / 0x0041C5F0)
    if (m_input_phase == 0) {
        if (!net_active) {
            if (m_has_playback_replay) {
                if (is_key_down(VK_LF2_F4)) { m_key_states[VK_LF2_F4] = 'u'; dispatch_fkey_action(VK_LF2_F4, local_rec); }
                if (is_key_down(VK_LF2_F5)) { m_key_states[VK_LF2_F5] = 'u'; dispatch_fkey_action(VK_LF2_F5, local_rec); }
                if (is_key_down(VK_LF2_F1)) { m_key_states[VK_LF2_F1] = 'u'; dispatch_fkey_action(VK_LF2_F1, local_rec); }
                if (is_key_down(VK_LF2_F2)) { m_key_states[VK_LF2_F2] = 'u'; dispatch_fkey_action(VK_LF2_F2, local_rec); }
                dispatch_replay_fkey_flags(playback_rec, local_rec);
            } else {
                const uint8_t fkeys[] = {
                    VK_LF2_F4, VK_LF2_F1, VK_LF2_F2, VK_LF2_F3,
                    VK_LF2_F5, VK_LF2_F6, VK_LF2_F7, VK_LF2_F8, VK_LF2_F9
                };
                for (uint8_t fk : fkeys) {
                    if (is_key_down(fk)) {
                        m_key_states[fk] = 'u';
                        dispatch_fkey_action(fk, local_rec);
                    }
                }
            }
        } else {
            if (is_key_down(VK_LF2_F1)) { local_pkt.func_keys_1 |= NET_FKEY1_F1; m_key_states[VK_LF2_F1] = 'u'; }
            if (is_key_down(VK_LF2_F2)) { local_pkt.func_keys_1 |= NET_FKEY1_F2; m_key_states[VK_LF2_F2] = 'u'; }
            if (is_key_down(VK_LF2_F3)) { local_pkt.func_keys_2 |= NET_FKEY2_F3; m_key_states[VK_LF2_F3] = 'u'; }
            if (is_key_down(VK_LF2_F4)) { local_pkt.func_keys_1 |= NET_FKEY1_F4; m_key_states[VK_LF2_F4] = 'u'; }
            if (is_key_down(VK_LF2_F5)) { local_pkt.func_keys_1 |= NET_FKEY1_F5; m_key_states[VK_LF2_F5] = 'u'; }
            if (is_key_down(VK_LF2_F6)) { local_pkt.func_keys_1 |= NET_FKEY1_F6; m_key_states[VK_LF2_F6] = 'u'; }
            if (is_key_down(VK_LF2_F7)) { local_pkt.func_keys_1 |= NET_FKEY1_F7; m_key_states[VK_LF2_F7] = 'u'; }
            if (is_key_down(VK_LF2_F8)) { local_pkt.func_keys_2 |= NET_FKEY2_F8; m_key_states[VK_LF2_F8] = 'u'; }
            if (is_key_down(VK_LF2_F9)) { local_pkt.func_keys_1 |= NET_FKEY1_F9; m_key_states[VK_LF2_F9] = 'u'; }

            m_net_seq = static_cast<uint8_t>((m_net_seq + 1) % 50);
            local_pkt.seq_counter = m_net_seq;
            local_pkt.version_tag = m_net_version;
            local_pkt.hp_checksum = network_manager_t::compute_hp_checksum(m_world.objects, 20);
            network_manager_t::encode_data_crc(local_pkt, m_data_crc);

            if (!m_net_mgr->exchange_lockstep(local_pkt, remote_pkt)) {
                m_last_net_sync = SyncResult::CONNECTION_LOST;
                m_net_status_msg = network_manager_t::get_sync_error_string(m_last_net_sync);
                if (m_net_mgr == &m_owned_net_mgr) {
                    m_owned_net_mgr.disconnect();
                    m_net_mgr = nullptr;
                    m_net_lobby_state = net_lobby_state_t::ERROR;
                    m_in_battle = false;
                    change_scene(scene_t::NET_LOBBY);
                }
                return;
            }
            m_last_net_sync = network_manager_t::verify_sync(local_pkt, remote_pkt);
            if (m_last_net_sync != SyncResult::OK) {
                m_net_status_msg = network_manager_t::get_sync_error_string(m_last_net_sync);
                if (m_net_mgr == &m_owned_net_mgr) {
                    m_owned_net_mgr.disconnect();
                    m_net_mgr = nullptr;
                    m_net_lobby_state = net_lobby_state_t::ERROR;
                    m_in_battle = false;
                    change_scene(scene_t::NET_LOBBY);
                }
                return;
            }

            if ((remote_pkt.func_keys_1 & NET_FKEY1_F1) || (local_pkt.func_keys_1 & NET_FKEY1_F1)) dispatch_fkey_action(VK_LF2_F1, local_rec);
            if ((remote_pkt.func_keys_1 & NET_FKEY1_F2) || (local_pkt.func_keys_1 & NET_FKEY1_F2)) dispatch_fkey_action(VK_LF2_F2, local_rec);
            if ((remote_pkt.func_keys_1 & NET_FKEY1_F4) || (local_pkt.func_keys_1 & NET_FKEY1_F4)) dispatch_fkey_action(VK_LF2_F4, local_rec);
            if ((remote_pkt.func_keys_1 & NET_FKEY1_F5) || (local_pkt.func_keys_1 & NET_FKEY1_F5)) dispatch_fkey_action(VK_LF2_F5, local_rec);
            if ((remote_pkt.func_keys_2 & NET_FKEY2_F3) || (local_pkt.func_keys_2 & NET_FKEY2_F3)) dispatch_fkey_action(VK_LF2_F3, local_rec);
            if ((remote_pkt.func_keys_2 & NET_FKEY2_F8) || (local_pkt.func_keys_2 & NET_FKEY2_F8)) dispatch_fkey_action(VK_LF2_F8, local_rec);
            if ((remote_pkt.func_keys_1 & NET_FKEY1_F6) || (local_pkt.func_keys_1 & NET_FKEY1_F6)) dispatch_fkey_action(VK_LF2_F6, local_rec);
            if ((remote_pkt.func_keys_1 & NET_FKEY1_F7) || (local_pkt.func_keys_1 & NET_FKEY1_F7)) dispatch_fkey_action(VK_LF2_F7, local_rec);
            if ((remote_pkt.func_keys_1 & NET_FKEY1_F9) || (local_pkt.func_keys_1 & NET_FKEY1_F9)) dispatch_fkey_action(VK_LF2_F9, local_rec);
            if ((remote_pkt.func_keys_2 & NET_FKEY2_LF2NET) || (local_pkt.func_keys_2 & NET_FKEY2_LF2NET)) dispatch_fkey_action(0xFE, local_rec);
            if ((remote_pkt.func_keys_2 & NET_FKEY2_HEROFIGHTER) || (local_pkt.func_keys_2 & NET_FKEY2_HEROFIGHTER)) dispatch_fkey_action(0xFF, local_rec);
        }
    }

    // 4. Remote/playback input unpack & replay recording
    if (!paused) {
        if (net_active) {
            uint8_t merged_inputs[8]{};
            for (int k = 0; k < 8; ++k) {
                merged_inputs[k] = static_cast<uint8_t>(local_pkt.player_inputs[k] | remote_pkt.player_inputs[k]);
                local_rec.inputs[k] = merged_inputs[k];
            }
            slot_unpack_network_inputs(&m_world, merged_inputs, m_input_phase);
        } else if (m_has_playback_replay) {
            slot_unpack_network_inputs(&m_world, playback_rec.inputs, m_input_phase);
        }

        if (m_replay_recorder.is_recording()) {
            const replay_frame_10_t& rec_to_write = m_has_playback_replay ? playback_rec : local_rec;
            m_replay_recorder.record_frame_10(rec_to_write, compute_active_hp_sum(m_world));
        }
    }

    if (paused) {
        m_fast_forward = false;
        return;
    }
    if (m_pause_state == 2) {
        m_pause_state = 1;
        m_battle_paused = true;
    }

    // 5. Modulo frame counters & alive-team round-end state machine (0x0041BC90)
    m_shake = 1 - m_shake;
    m_counter_12 = (m_counter_12 + 1) % 12;
    m_counter_3 = (m_counter_3 + 1) % 3;

    if (m_curtain_active) {
        bool action_pressed = is_key_down(VK_LF2_SPACE) || is_key_down(VK_LF2_RETURN) ||
                              is_any_player_key_just_pressed(ctrl_action_t::ATTACK) ||
                              is_any_player_key_just_pressed(ctrl_action_t::JUMP);
        for (int p = 0; p < 8 && !action_pressed; ++p) {
            if (m_world.objects[p] && m_world.objects[p]->click_attack != 0) {
                action_pressed = true;
            }
        }
        m_survival_mgr.update_curtain_step(action_pressed);
        if (m_survival_mgr.is_curtain_finished()) {
            m_curtain_active = false;
            m_round_counter = 0;
            if (m_window) {
                return_to_menu();
            }
        }
        return;
    }

    if (m_selected_mode == MODE_STAGE) {
        bool any_player_alive = false;
        for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
            if (m_world.is_object_exists[i] && m_world.objects[i] && m_world.objects[i]->file &&
                m_world.objects[i]->hp > 0 && m_world.objects[i]->file->type == TYPE_CHARACTER &&
                m_world.objects[i]->team > 0 && m_world.objects[i]->team < 40 &&
                m_world.objects[i]->team != 5) {
                any_player_alive = true;
                break;
            }
        }

        if (any_player_alive && m_round_counter == 0 && !m_stage_mgr.is_battle_status_active()) {
            if (m_stage_banner_timer > 0) m_stage_banner_timer--;
            if (m_stage_clear_timer > 0) m_stage_clear_timer--;
            m_stage_go_blink = (m_stage_go_blink + 1) % 20;

            bool enemies_alive = false;
            for (uint32_t i = 10; i < MAX_OBJECTS; ++i) {
                if (m_world.is_object_exists[i] && m_world.objects[i] &&
                    m_world.objects[i]->team == 5 && m_world.objects[i]->hp > 0) {
                    enemies_alive = true;
                    break;
                }
            }

            if (!enemies_alive) {
                const uint32_t cur_sid = m_stage_mgr.get_current_stage_id();
                const stage_definition_t* cur_stage = m_stage_mgr.get_stage(cur_sid);
                const uint32_t cur_phase_idx = m_stage_mgr.get_current_phase_index();
                const bool has_next_phase = (cur_stage != nullptr && (cur_phase_idx + 1) < cur_stage->phases.size());

                auto collect_players = [this]() {
                    std::vector<object_t*> players;
                    for (uint32_t i = 0; i < 20; ++i) {
                        if (m_world.is_object_exists[i] && m_world.objects[i] &&
                            m_world.objects[i]->team != 5 && m_world.objects[i]->file &&
                            m_world.objects[i]->file->type == TYPE_CHARACTER) {
                            players.push_back(m_world.objects[i]);
                        }
                    }
                    return players;
                };

                if (m_is_survival_stage) {
                    auto players = collect_players();
                    m_survival_mgr.apply_wave_clear_vitals(players);
                    m_survival_mgr.advance_wave();
                    const uint32_t next_wave = m_survival_mgr.get_current_wave();
                    if (has_next_phase) {
                        m_stage_mgr.advance_phase_and_spawn(&m_world);
                    } else {
                        const auto wave = m_survival_mgr.generate_wave(next_wave);
                        m_stage_mgr.spawn_custom_wave(&m_world, wave.spawns);
                        get_bgm_manager().play(wave.bgm);
                    }
                    get_bgm_manager().play(survival_manager_t::get_milestone_bgm(next_wave));
                    m_stage_banner_timer = 70;
                } else if (has_next_phase) {
                    const stage_phase_t& cur_phase = cur_stage->phases[cur_phase_idx];
                    const stage_phase_t& next_phase = cur_stage->phases[cur_phase_idx + 1];
                    bool player_crossed = (cur_phase.bound <= 0 || next_phase.bound <= cur_phase.bound);
                    if (!player_crossed) {
                        for (uint32_t i = 0; i < 20; ++i) {
                            if (m_world.is_object_exists[i] && m_world.objects[i] &&
                                m_world.objects[i]->team != 5 && m_world.objects[i]->hp > 0 &&
                                m_world.objects[i]->x >= (cur_phase.bound - 120)) {
                                player_crossed = true;
                                break;
                            }
                        }
                    }
                    if (!player_crossed) {
                        m_stage_player_x_bound = 0;
                        m_stage_camera_bound = (next_phase.bound > 794) ? (next_phase.bound - 794) : 0;
                        m_stage_go_indicator = true;
                    } else {
                        m_stage_go_indicator = false;
                        m_stage_mgr.advance_phase_and_spawn(&m_world);
                        m_stage_player_x_bound = (next_phase.bound > 0) ? next_phase.bound : 0;
                        m_stage_camera_bound = (next_phase.bound > 794) ? (next_phase.bound - 794) : 0;
                    }
                } else if (m_stage_mgr.get_stage(cur_sid + 1) != nullptr ||
                           (cur_sid < 40 && m_stage_mgr.get_stage((cur_sid / 10 + 1) * 10) != nullptr)) {
                    const uint32_t next_sid = (m_stage_mgr.get_stage(cur_sid + 1) != nullptr)
                        ? (cur_sid + 1)
                        : ((cur_sid / 10 + 1) * 10);
                    // Advance to next substage or major stage with 0x00436fc0 vitals recovery & cleanup
                    m_stage_clear_timer = 70;
                    m_stage_go_indicator = false;
                    auto players = collect_players();
                    m_survival_mgr.apply_wave_clear_vitals(players);
                    for (object_t* pl : players) {
                        pl->x = 50 + lf2_random(0x10d, 30);
                        pl->x_position = static_cast<double>(pl->x);
                    }
                    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
                        if (m_world.objects[i]) {
                            m_world.objects[i]->ai_target_x = -1000;
                            m_world.objects[i]->ai_target_z = -1000;
                        }
                    }
                    int32_t clone_counts[20]{};
                    for (uint32_t i = 20; i < MAX_OBJECTS; ++i) {
                        if (m_world.is_object_exists[i] == 0 || !m_world.objects[i] || !m_world.objects[i]->file) continue;
                        object_t* obj = m_world.objects[i];
                        if (obj->file->type < 1 || obj->weapon_type < 0) {
                            int32_t co = obj->clone;
                            if (co >= 0 && co < 20) {
                                if (clone_counts[co] >= 2) m_world.is_object_exists[i] = 0;
                                else clone_counts[co]++;
                            }
                        } else {
                            m_world.is_object_exists[i] = 0;
                        }
                    }
                    if ((next_sid / 10) != (cur_sid / 10)) {
                        if (const background_t* next_bg = find_background(static_cast<int32_t>(next_sid / 10 + 1))) {
                            m_background = *next_bg;
                            m_stage_loaded = true;
                            m_camera.set_stage_width(m_background.width);
                            m_stage_mgr.set_bg_bounds(m_background.width, m_background.zboundary_min, m_background.zboundary_max);
                        }
                    }
                    m_camera.x = 0;
                    m_camera_vx = 0;
                    m_stage_mgr.start_stage(next_sid, &m_world);
                    if (const stage_definition_t* next_st = m_stage_mgr.get_stage(next_sid)) {
                        if (!next_st->phases.empty() && !next_st->phases[0].music.empty()) {
                            get_bgm_manager().play(next_st->phases[0].music);
                        } else {
                            get_bgm_manager().on_stage_start(static_cast<int32_t>(next_sid / 10 + 1));
                        }
                    }
                    if (const stage_phase_t* p0 = m_stage_mgr.get_current_phase()) {
                        m_stage_player_x_bound = (p0->bound > 0) ? p0->bound : 0;
                        m_stage_camera_bound = (p0->bound > 794) ? (p0->bound - 794) : 0;
                    }
                    m_stage_banner_timer = 70;
                } else {
                    // Final stage cleared
                    m_stage_mgr.mark_cleared();
                    m_stage_clear_timer = 100;
                    m_round_counter++;
                }
            }
        } else if (!any_player_alive || m_stage_mgr.is_stage_cleared() || m_stage_clear_state > 0) {
            m_round_counter++;
            if (m_stage_mgr.is_battle_status_active()) {
                if (m_stage_clear_state < 1 && m_round_counter == 80) {
                    m_fast_forward = false;
                    get_bgm_manager().pause();
                    play_ui_sound(SOUND_END);
                }
                if (m_round_counter >= 144) {
                    for (uint32_t p = 0; p < 8; ++p) {
                        if (m_world.objects[p] &&
                            (m_world.objects[p]->click_attack == 1 || m_world.objects[p]->click_jump == 1)) {
                            if (m_stage_clear_state == 1) {
                                m_stage_clear_state = 3;
                            }
                            break;
                        }
                    }
                }
            } else {
                if (!m_stage_mgr.is_stage_cleared() && m_round_counter == 80) {
                    m_fast_forward = false;
                    get_bgm_manager().pause();
                    play_ui_sound(SOUND_END);
                }
                if ((m_is_survival_stage || m_stage_mgr.is_stage_cleared()) && m_round_counter >= 100) {
                    m_curtain_active = true;
                    m_survival_mgr.reset();
                    m_survival_mgr.set_difficulty(static_cast<survival_difficulty_t>(std::clamp(m_difficulty, 0, 2)));
                }
            }
        }
    } else {
        int32_t team_counts[40]{};
        for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
            if (m_world.is_object_exists[i] && m_world.objects[i] && m_world.objects[i]->file &&
                m_world.objects[i]->hp > 0 && m_world.objects[i]->file->type == TYPE_CHARACTER) {
                uint32_t t = m_world.objects[i]->team;
                if (t > 0 && t < 40 && t != 5) {
                    team_counts[t]++;
                }
            }
        }
        int32_t alive_teams = 0;
        for (int32_t t = 0; t < 40; ++t) {
            if (team_counts[t] > 0) {
                m_winning_team = t;
                alive_teams++;
            }
        }
        if (alive_teams < 2 && m_selected_mode != MODE_BATTLE) {
            if (alive_teams == 0) m_winning_team = -1;
            m_round_counter++;
            if (m_round_counter == 80) {
                if (m_selected_mode != MODE_VS && m_selected_mode != MODE_1ON1 &&
                    m_selected_mode != MODE_2ON2 && m_selected_mode != MODE_DEMO) {
                    get_bgm_manager().pause();
                }
                if (m_selected_mode != MODE_DEMO) {
                    m_fast_forward = false;
                }
                play_ui_sound(SOUND_END);
            }
        } else if (m_selected_mode == MODE_BATTLE && m_battle_hud_ctx.battle_over != 0) {
            const int32_t t1_tot = m_last_battle_hud.team1_men + m_last_battle_hud.team1_reserve_total;
            const int32_t t2_tot = m_last_battle_hud.team2_men + m_last_battle_hud.team2_reserve_total;
            m_winning_team = (t1_tot > 0 && t2_tot == 0) ? 1 : ((t2_tot > 0 && t1_tot == 0) ? 2 : -1);
            m_round_counter++;
            if (m_round_counter == 80) {
                m_fast_forward = false;
                play_ui_sound(SOUND_END);
            }
        } else if (m_selected_mode != MODE_1ON1 && m_selected_mode != MODE_2ON2) {
            m_winning_team = -1;
        }
    }

    if (m_round_counter == 145) {
        m_round_counter = 144;
    } else if (m_round_counter > 349) {
        // End-of-round transformation reverts (LouisEX, Firzen fusion split, Rudolf uid)
        for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
            if (!m_world.is_object_exists[i] || !m_world.objects[i] || !m_world.objects[i]->file) continue;
            object_t* obj = m_world.objects[i];
            if (obj->uid < 0) {
                if (obj->file->id == LOUISE_EX_DAT && m_cheat_lf2net != 'd') {
                    file_t* lf = find_loaded_file(LOUIS_DAT);
                    if (lf) obj->file = lf;
                } else if (obj->fusion_state >= 0) {
                    int32_t partner_slot = obj->fusion_partner;
                    obj->fusion_state = -1;
                    obj->firen_counter = 900;
                    file_t* sf = find_loaded_file(static_cast<uint32_t>(obj->fusion_self_id));
                    file_t* pf = find_loaded_file(static_cast<uint32_t>(obj->fusion_partner_id));
                    if (sf) obj->file = sf;
                    if (partner_slot >= 0 && partner_slot < static_cast<int32_t>(MAX_OBJECTS) &&
                        m_world.objects[partner_slot]) {
                        object_t* partner = m_world.objects[partner_slot];
                        object_init(partner);
                        if (pf) {
                            partner->file = pf;
                            partner->weapon_hp = pf->weapon_hp;
                        }
                        m_world.is_object_exists[partner_slot] = 1;
                        partner->hp = obj->hp / 2;
                        partner->dark_hp = obj->dark_hp / 2;
                        obj->hp /= 2;
                        obj->dark_hp /= 2;
                        partner->x = obj->x;
                        partner->z = obj->z;
                        partner->y = 0;
                        partner->x_position = static_cast<double>(partner->x);
                        partner->z_position = static_cast<double>(partner->z);
                        partner->y_position = 0.0;
                        obj->x_velocity = 0.0;
                        partner->x_velocity = 0.0;
                        partner->facing = static_cast<uint8_t>(1U - obj->facing);
                        obj->frame_id1 = 112;
                        partner->frame_id1 = 112;
                        obj->mp = 0;
                        partner->mp = 0;
                        partner->team = obj->team;
                    }
                }
            } else {
                file_t* orig = find_loaded_file(static_cast<uint32_t>(obj->uid));
                if (orig) {
                    obj->file = orig;
                    obj->uid = -1;
                }
            }
        }
        m_round_counter = 0;
        if (m_replay_recorder.is_recording()) {
            m_replay_recorder.finish_recording();
            trigger_recording_notify(2, m_rec_notify_filename);
        }
        if (m_has_playback_replay) {
            m_replay_player.close();
            m_has_playback_replay = false;
            m_selected_mode = MODE_PLAYBACK;
        }
        if ((m_selected_mode == MODE_1ON1 || m_selected_mode == MODE_2ON2) && m_tournament_has_active_match) {
            const int32_t winner_team = (m_winning_team == 2) ? 2 : 1;
            const auto& win_slots = (winner_team == 1) ? m_tournament_match.team1_slots : m_tournament_match.team2_slots;
            std::vector<int32_t> survivor_hps;
            for (size_t k = 0; k < win_slots.size(); ++k) {
                int32_t hp_val = 100;
                for (uint32_t o = 0; o < 8; ++o) {
                    if (m_world.is_object_exists[o] && m_world.objects[o] &&
                        m_world.objects[o]->owner == static_cast<int32_t>((winner_team == 1) ? k : (m_tournament_match.team1_slots.size() + k))) {
                        hp_val = std::max<int32_t>(1, m_world.objects[o]->hp);
                        break;
                    }
                }
                survivor_hps.push_back(hp_val);
            }
            m_tournament_mgr.complete_human_match(m_tournament_match, winner_team, survivor_hps);
            m_tournament_has_active_match = false;
            m_tournament_mgr.set_state(m_tournament_mgr.is_tournament_finished()
                ? tournament_state_t::VICTORY
                : tournament_state_t::LADDER);
            m_in_battle = false;
            change_scene(scene_t::TOURNAMENT);
            return;
        }
        if (m_window) {
            return_to_menu();
        }
        return;
    }

    if (m_round_counter >= 144) {
        for (int i = 0; i < 8; ++i) {
            if (m_world.objects[i] && (m_world.objects[i]->click_attack == 1 || m_world.objects[i]->click_jump == 1)) {
                m_round_counter = 350;
                break;
            }
        }
    }

    // Keep spatial audio listener anchored to current camera before per-object loops queue sounds
    get_audio_system().set_camera_x(m_camera.x);

    // 6. Per-object Loop 1: control input tick + Rudolf teleport & transform
    //    (world objects 10..399 AI/hit_Fa already dispatched by slot_dispatch_inputs_and_ai 0x00419A60)
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (!m_world.is_object_exists[i] || !m_world.objects[i] || !m_world.objects[i]->file) continue;
        object_t* obj = m_world.objects[i];

        if (!input_tick_done[i]) {
            object_input_tick(obj, !m_unlimited_mp, unlock_chars);
        }

        if (obj->frame_id1 < MAX_FRAMES) {
            uint32_t state = obj->file->frames[obj->frame_id1].state;
            if (state == 400 && m_shake == 0) {
                m_world.teleport(i, TELEPORT_TO_ENEMY);
            } else if (state == 401 && m_shake == 0) {
                m_world.teleport(i, TELEPORT_TO_TEAM);
            }
            if (state == 500 && (obj->transformed_to_id == -1 || obj->uid > -1)) {
                obj->frame_id1 = 0;
            }
            if (state == 501 && obj->transformed_to_id > -1) {
                file_t* tf = find_loaded_file(static_cast<uint32_t>(obj->transformed_to_id));
                if (tf) {
                    obj->uid = static_cast<int32_t>(obj->file->id);
                    obj->file = tf;
                    obj->frame_id1 = 0;
                    for (uint32_t c = 0; c < MAX_OBJECTS; ++c) {
                        if (m_world.is_object_exists[c] && m_world.objects[c] &&
                            m_world.objects[c]->clone == static_cast<int32_t>(i) &&
                            m_world.objects[c]->hp > 0) {
                            m_world.objects[c]->file = tf;
                            m_world.objects[c]->frame_id1 = (m_world.objects[c]->y < 0) ? 212 : 0;
                        }
                    }
                }
            }
        }
    }

    // 7. Per-object Loop 2: Physics + removal + join_hp/reserve respawn + transform revert
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (!m_world.is_object_exists[i] || !m_world.objects[i] || !m_world.objects[i]->file) continue;
        object_t* obj = m_world.objects[i];

        object_physics_tick(obj, m_counter_12);

        if (obj->frame_id1 < MAX_FRAMES && obj->file->frames[obj->frame_id1].state == 9998) {
            m_world.is_object_exists[i] = 0;
            m_battle_troop_death_counted[i] = false;
            continue;
        }

        if (m_selected_mode == MODE_BATTLE && i >= 20 && obj->file->type == TYPE_CHARACTER) {
            if (obj->hp > 0) {
                m_battle_troop_death_counted[i] = false;
            } else if (!m_battle_troop_death_counted[i]) {
                m_battle_troop_death_counted[i] = true;
                if (obj->player_index == 1) {
                    m_battle_hud_ctx.team1_kills_or_deaths++;
                } else if (obj->player_index == 2) {
                    m_battle_hud_ctx.team2_kills_or_deaths++;
                }
            }
        }

        if (obj->frame_id1 < MAX_FRAMES &&
            obj->file->frames[obj->frame_id1].state == STATE_LYING &&
            obj->hp <= 0 &&
            (obj->clone >= 0 || obj->team == 5 || i >= 20) &&
            obj->blink_time > 0 && obj->blink_time < 5) {
            if (obj->join_hp > 0) {
                obj->team = 1;
                obj->reserve = obj->join_reserve;
                obj->max_hp = obj->join_hp;
                obj->dark_hp = obj->join_hp;
                obj->hp = obj->join_hp;
                obj->join_hp = 0;
                obj->join_reserve = 0;
                obj->mp = 0;
                if (obj->file->id >= 30 && obj->file->id <= 36) {
                    obj->pic_no_gain = 140;
                }
                obj->frame_id1 = 219;
                obj->wait_counter = 0;
                obj->shaking = 10;
                int32_t ms = find_free_dynamic_slot();
                file_t* ef = find_loaded_file(ETC_DAT);
                if (ms != -1 && ef) {
                    object_t* m = m_world.objects[ms];
                    object_init(m);
                    m->file = ef;
                    m->weapon_hp = ef->weapon_hp;
                    m->x = obj->x;
                    m->y = obj->y;
                    m->z = obj->z + 1;
                    m->team = obj->team;
                    m->x_position = static_cast<double>(m->x);
                    m->y_position = static_cast<double>(m->y);
                    m->z_position = static_cast<double>(m->z);
                    m->frame_id1 = 6;
                    m->x_velocity = 0.0;
                    m->y_velocity = 0.0;
                    m->z_velocity = 0.0;
                    m->facing = FACING_RIGHT;
                    m_world.is_object_exists[ms] = 1;
                }
            } else if (obj->reserve < 2) {
                m_world.is_object_exists[i] = 0;
                continue;
            } else {
                obj->reserve--;
                int32_t sum_x = 0, sum_z = 0, count = 0;
                for (uint32_t t = 0; t < MAX_OBJECTS; ++t) {
                    if (t != i && m_world.is_object_exists[t] == 1 && m_world.objects[t] &&
                        m_world.objects[t]->file && m_world.objects[t]->file->type == TYPE_CHARACTER &&
                        m_world.objects[t]->team == obj->team) {
                        sum_x += m_world.objects[t]->x;
                        sum_z += m_world.objects[t]->z;
                        count++;
                    }
                }
                if (count > 0) {
                    const double rx = static_cast<double>(sum_x / count) + static_cast<double>(lf2_random(0x90, 51)) - 26.0;
                    const double rz = static_cast<double>(sum_z / count) + static_cast<double>(lf2_random(0x91, 31)) - 16.0;
                    obj->x_position = rx;
                    obj->z_position = rz;
                }
                obj->y = -300;
                obj->y_position = -300.0;
                obj->mp = 500;
                obj->dark_hp = obj->max_hp;
                obj->hp = obj->max_hp;
                obj->blink_time = 20;
                obj->frame_id1 = 212;
                obj->y_velocity = 0.0;
            }
        }

        if (obj->uid > -1 && obj->click_DJA == 3 && obj->y == 0 && obj->hp > 0) {
            obj->click_DJA = 0;
            file_t* orig = find_loaded_file(static_cast<uint32_t>(obj->uid));
            if (orig) {
                obj->file = orig;
                obj->frame_id1 = 245;
                obj->uid = -1;
                for (uint32_t c = 0; c < MAX_OBJECTS; ++c) {
                    if (m_world.is_object_exists[c] && m_world.objects[c] &&
                        m_world.objects[c]->clone == static_cast<int32_t>(i) &&
                        m_world.objects[c]->hp > 0) {
                        m_world.objects[c]->file = orig;
                        m_world.objects[c]->frame_id1 = (m_world.objects[c]->y < 0) ? 212 : 0;
                    }
                }
            }
        }
    }

    // 8. Mid-frame combat & sky weapon drop (0x00417F80 -> 0x00419380 -> 0x0042E100 -> 0x00418C30 -> 0x004187B0)
    const uint32_t game_mode = static_cast<uint32_t>(m_selected_mode);
    world_process_weapons(&m_world, z_min, z_max);

    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (m_world.is_object_exists[i] && m_world.objects[i]) {
            m_world.objects[i]->successful_attacks = 0;
            m_world.objects[i]->attackable_distance = 1000;
            m_world.objects[i]->vulnerable_distance = 1000;
            m_world.objects[i]->flag_eb = 0;
        }
    }
    world_step_collisions(&m_world, game_mode, unlock_chars);

    int32_t weapon_count = 0;
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (!m_world.is_object_exists[i] || !m_world.objects[i] || !m_world.objects[i]->file) continue;
        uint32_t t = m_world.objects[i]->file->type;
        if (t == TYPE_LIGHT_WEAPON || t == TYPE_HEAVY_WEAPON || t == TYPE_THROW_WEAPON || t == TYPE_DRINK) {
            weapon_count++;
        }
        if (t == TYPE_CHARACTER) {
            m_world.attack_process(i, m_counter_12);
        }
    }

    if (weapon_count < 4 && lf2_random(0x92, 200) == 0) {
        file_t* cands[MAX_FILES]{};
        int32_t cand_count = 0;
        for (uint32_t f = 0; f < MAX_FILES; ++f) {
            file_t* fp = m_world.files[f] ? m_world.files[f] : m_loaded_files[f];
            if (fp && fp->id >= 100 && fp->id < 200) {
                if ((fp->id != MILK_DAT && fp->id != BEER_DAT) ||
                    (lf2_random(0x93, 2) != 0 && m_selected_mode != MODE_STAGE &&
                     m_selected_mode != MODE_1ON1 && m_selected_mode != MODE_2ON2 &&
                     m_selected_mode != MODE_BATTLE)) {
                    cands[cand_count++] = fp;
                }
            }
        }
        int32_t fs = find_free_dynamic_slot();
        if (cand_count > 0 && fs != -1) {
            const int32_t x_span = (m_stage_player_x_bound != 0) ? m_stage_player_x_bound : stage_w;
            const int32_t rx_hi = lf2_random((m_stage_player_x_bound != 0) ? 0x96 : 0x94, 30);
            const int32_t rx_lo = lf2_random((m_stage_player_x_bound != 0) ? 0x97 : 0x95, 30);
            const int32_t sx = rx_lo + 30 + rx_hi * ((x_span - 60) / 30);
            const int32_t zw = z_max - z_min - 60;
            const int32_t rz_hi = lf2_random(0x98, 30);
            const int32_t rz_lo = lf2_random(0x99, 30);
            const int32_t sz = rz_lo + z_min + 30 + rz_hi * (zw / 30);
            file_t* wf = cands[lf2_random(0x9a, cand_count)];
            object_t* w = m_world.objects[fs];
            object_init(w);
            w->file = wf;
            w->weapon_hp = wf->weapon_hp;
            w->x = sx; w->y = -500; w->z = sz;
            w->x_position = static_cast<double>(sx);
            w->y_position = -500.0;
            w->z_position = static_cast<double>(sz);
            w->x_velocity = 0.0; w->y_velocity = 0.0; w->z_velocity = 0.0;
            w->owner = 99;
            if (wf->id == MILK_DAT) w->hp = 200;
            m_world.is_object_exists[fs] = 1;
            clear_vrest_for_slot(fs);
        }
    }

    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (m_world.is_object_exists[i] && m_world.objects[i] && m_world.objects[i]->file &&
            m_world.objects[i]->file->type > TYPE_CHARACTER) {
            m_world.attack_process(i, m_counter_12);
        }
    }

    world_process_cpoint_chain(&m_world);
    world_process_cpoint_sync(&m_world);
    world_validate_weapon_holders(&m_world);
    world_process_weapons(&m_world, z_min, z_max);

    // Mode-specific army spawning dispatch (0x0041bc90 calls 0x00437860 / 0x0043a860 after 0x0041b5d0)
    if (m_selected_mode == MODE_BATTLE) {
        m_battle_mgr.step_simulation();
    }

    apply_camera_and_stage_bounds();

    if (m_selected_mode == MODE_STAGE && m_stage_mgr.is_battle_status_active()) {
        const int32_t prev_clear = m_stage_clear_state;
        m_stage_mgr.step_battle_status(&m_world, m_stage_camera_bound, m_stage_player_x_bound,
                                       m_stage_banner_timer, m_stage_go_indicator,
                                       m_stage_clear_state, m_stage_curtain_step,
                                       &m_camera.x, &m_camera_vx, &m_round_counter);
        if (prev_clear == 0 && m_stage_clear_state == 1 && m_round_counter == 1) {
            m_fast_forward = false;
            get_bgm_manager().pause();
            play_ui_sound(SOUND_END);
        }
    }

    if (m_selected_mode == MODE_BATTLE) {
        m_battle_hud_ctx.file_templates = m_loaded_files;
        m_battle_hud_ctx.file_count = static_cast<int32_t>(m_loaded_file_count);
        m_battle_hud_ctx.bg_width = m_stage_loaded ? m_background.width : 2000;
        m_battle_hud_ctx.bg_zmin = m_stage_loaded ? m_background.zboundary_min : 0;
        m_battle_hud_ctx.bg_zmax = m_stage_loaded ? m_background.zboundary_max : 400;
        m_last_battle_hud = render_battle_mode_hud(nullptr, &m_world, m_battle_hud_ctx);
    }

    world_average_velocities(&m_world);

    // 9. Per-object Loop 3: transforms, regen, frame advance, opoint/weapon break/team orders, ice/fire FX
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (!m_world.is_object_exists[i] || !m_world.objects[i] || !m_world.objects[i]->file) continue;
        object_t* obj = m_world.objects[i];

        if (obj->frame_id1 < MAX_FRAMES) {
            uint32_t pre_state = obj->file->frames[obj->frame_id1].state;
            if (obj->file->type == TYPE_CHARACTER && pre_state == 9995) {
                file_t* lex = find_loaded_file(LOUISE_EX_DAT);
                if (lex) obj->file = lex;
                obj->frame_id1 = 0;
            } else if (pre_state > 7999 && pre_state < 9000) {
                file_t* tf = find_loaded_file(pre_state - 8000);
                if (tf) obj->file = tf;
                obj->frame_id1 = 0;
                obj->pic_no_gain = 140;
            } else if (obj->file->type == TYPE_CHARACTER && pre_state == 9996 && obj->wait_counter == 1) {
                for (int p = 0; p < 5; ++p) {
                    int32_t s = find_free_dynamic_slot();
                    if (s == -1) break;
                    file_t* pf = find_loaded_file((p == 4) ? LOUIS_ARMOUR_DAT : LOUIS_WRISTER_DAT);
                    if (!pf) continue;
                    object_t* sh = m_world.objects[s];
                    object_init(sh);
                    sh->file = pf;
                    sh->weapon_hp = pf->weapon_hp;
                    sh->x = obj->x + lf2_random(0x9b, 7) - 3;
                    sh->y = obj->y + lf2_random(0x9c, 7) - 9;
                    sh->z = obj->z + 1;
                    sh->x_position = static_cast<double>(sh->x);
                    sh->y_position = static_cast<double>(sh->y);
                    sh->z_position = static_cast<double>(sh->z);
                    sh->y_velocity = -static_cast<double>(lf2_random(0x9d, 15) / 2) - 5.0;
                    sh->arest = 6;
                    if (p == 0 || p == 2) sh->z_velocity = static_cast<double>(lf2_random(0x9f, 2)) + 3.0;
                    else if (p == 1 || p == 3) sh->z_velocity = -3.0 - static_cast<double>(lf2_random(0x9e, 2));
                    else sh->z_velocity = 1.0;

                    if (p < 2) sh->x_velocity = -10.0 - static_cast<double>(lf2_random(0xa0, 3));
                    else if (p < 4) sh->x_velocity = static_cast<double>(lf2_random(0xa1, 3)) + 10.0;
                    else sh->x_velocity = static_cast<double>(lf2_random(0xa2, 7)) - 3.0;

                    sh->frame_id1 = static_cast<uint32_t>(lf2_random(0xa4, 4));
                    sh->facing = static_cast<uint8_t>(lf2_random(0xa5, 2));
                    m_world.is_object_exists[s] = 1;
                }
            }
        }

        if (obj->file->type == TYPE_CHARACTER) {
            if (obj->hp > 0 && obj->hp < obj->dark_hp && m_counter_12 == 0) {
                obj->hp++;
            }
            if (static_cast<int32_t>(obj->thrown_injury) < 0 && m_counter_12 == 0) {
                int32_t loss = (obj->armor_multiplier > 0) ? (900 / static_cast<int32_t>(obj->armor_multiplier)) : 9;
                obj->hp -= loss;
                obj->dark_hp -= loss / 3;
                if (obj->hp < 0) obj->hp = 0;
                if (obj->dark_hp < 0) obj->dark_hp = 0;
                obj->hp_lost += 9;
            }
            if ((obj->clone == -1 || obj->mp < 150) && obj->mp < 500 &&
                m_counter_3 == 0 && obj->blink_time >= 0) {
                int32_t eff_hp = (obj->hp > 500) ? 500 : obj->hp;
                if (obj->file->id == FIRZEN_DAT || obj->file->id == JULIAN_DAT) {
                    eff_hp /= 2;
                }
                obj->mp += (500 - eff_hp) / 100 + 1;
            }
            if (m_unlimited_mp && obj->mp < 500) {
                obj->mp = 500;
            }
        }

        object_frame_advance(obj, static_cast<int32_t>(m_selected_mode), static_cast<int32_t>(i),
                             m_difficulty, !m_unlimited_mp);

        int32_t curr_f = static_cast<int32_t>(obj->frame_id1);
        if (curr_f / 100 == 11 || curr_f / 100 == 12) {
            for (uint32_t c = 0; c < MAX_OBJECTS; ++c) {
                if (m_world.is_object_exists[c] && m_world.objects[c] &&
                    m_world.objects[c]->clone == static_cast<int32_t>(i)) {
                    m_world.objects[c]->blink_time = 1100 - curr_f;
                }
            }
            obj->blink_time = 1100 - curr_f;
            obj->frame_id1 = 0;
            continue;
        }

        if (curr_f < 0 || curr_f > 399) {
            obj->frame_id1 = 0;
            m_world.is_object_exists[i] = 0;
            continue;
        }

        if (obj->file->type == TYPE_CHARACTER && obj->hp < 1 &&
            (curr_f < 12 || curr_f == 110 || curr_f == 111)) {
            obj->frame_id1 = 186;
            obj->y_velocity = -3.0;
            obj->y_accl = -3.0;
            obj->y_position = -1.0;
            obj->y = -1;
            curr_f = 186;
        }

        if (obj->file->type == TYPE_CHARACTER && obj->y == 0 &&
            obj->y_position == 0.0 && obj->y_velocity == 0.0 && obj->y_accl == 0.0 &&
            ((curr_f > 179 && curr_f < 190 && curr_f != 184) || (curr_f > 211 && curr_f < 215))) {
            obj->frame_id1 = 186;
            obj->y_velocity = -3.0;
            obj->y_accl = -3.0;
            obj->y_position = -1.0;
            obj->y = -1;
            curr_f = 186;
        }

        const frame_t& cf = obj->file->frames[obj->frame_id1];
        if (cf.opoint.kind > 0 && cf.opoint.oid > 0 && obj->wait_counter == 0 &&
            !(obj->shaking != 0 && obj->file->type == TYPE_CHARACTER)) {
            int count = 1;
            int face_mode = static_cast<int>(cf.opoint.facing);
            if (face_mode > 10) {
                count = face_mode / 10;
                face_mode = face_mode % 10;
            }
            int32_t spawned_slots[16]{};
            int spawned_count = 0;

            for (int k = 0; k < count && spawned_count < 16; ++k) {
                int32_t ns = find_free_dynamic_slot();
                file_t* of = find_loaded_file(cf.opoint.oid);
                if (ns == -1 || !of) break;

                spawned_slots[spawned_count++] = ns;
                object_t* no = m_world.objects[ns];
                object_init(no);
                no->file = of;
                no->weapon_hp = of->weapon_hp;
                no->owner = obj->owner;
                clear_vrest_for_slot(ns);
                m_world.is_object_exists[ns] = 1;

                no->x = (obj->facing == FACING_RIGHT)
                    ? ((obj->x - cf.centerx) + cf.opoint.x)
                    : ((cf.centerx - cf.opoint.x) + obj->x);
                no->y = (obj->y - cf.centery) + cf.opoint.y;
                no->team = obj->team;
                no->z_position = obj->z_position + 1.0;
                no->y_position = static_cast<double>(no->y);
                no->x_position = static_cast<double>(no->x);
                no->z = static_cast<int32_t>(no->z_position);
                no->frame_id1 = cf.opoint.action;
                no->y_velocity = static_cast<double>(cf.opoint.dvy);
                no->z_velocity = 0.0;

                if (no->frame_id1 < MAX_FRAMES) {
                    uint32_t nstate = of->frames[no->frame_id1].state;
                    if ((nstate == 3000 || nstate == 1002 || nstate == 3006) &&
                        of->id != FIRZEN_BALL_DAT && of->id != BAT_BALL_DAT) {
                        if (obj->click_up != 0 && obj->click_down == 0) no->z_velocity = -2.5;
                        else if (obj->click_down != 0 && obj->click_up == 0) no->z_velocity = 2.5;
                        if (of->id == FIREN_FLAME_DAT) no->z_velocity *= 0.25;
                    }
                }

                if (of->type == TYPE_CHARACTER) {
                    no->clone = (obj->clone < 0) ? static_cast<int32_t>(i) : obj->clone;
                    no->blink_time = obj->blink_time;
                }

                if (face_mode == 0) no->facing = obj->facing;
                else if (face_mode == 1) no->facing = static_cast<uint8_t>(1U - obj->facing);
                else no->facing = FACING_RIGHT;

                no->x_velocity = (no->facing == FACING_RIGHT)
                    ? static_cast<double>(cf.opoint.dvx)
                    : -static_cast<double>(cf.opoint.dvx);

                if (count > 1) {
                    double spread = (static_cast<double>(k) * 10.0) / (static_cast<double>(count) - 1.0) - 5.0;
                    no->z_velocity += spread;
                    if (no->x_velocity > 0.0 && spread > 0.0) no->x_velocity -= spread;
                    else if (no->x_velocity < 0.0 && spread < 0.0) no->x_velocity -= spread;
                    else no->x_velocity += spread;
                }

                if (obj->file->type == TYPE_ATTACK && obj->frame_id1 < MAX_FRAMES &&
                    obj->file->frames[obj->frame_id1].state == 3003) {
                    const uint32_t deflector = obj->move_counter;
                    if (deflector < MAX_OBJECTS && m_world.objects[deflector]) {
                        m_world.objects[deflector]->vrest_of_objects[ns] = 10;
                        no->vrest_of_objects[deflector] = 10;
                    }
                }

                if (of->id == RUDOLF_DAT || of->id == JULIAN_DAT) {
                    no->hp = 10;
                    no->max_hp = 10;
                    no->dark_hp = 10;
                    no->mp = 5;
                }

                if (cf.opoint.kind == 2) {
                    obj->weapon_type = 1;
                    no->weapon_type = -1;
                    obj->weapon_id = ns;
                    no->holder_id = static_cast<int32_t>(i);
                    no->team = obj->team;
                }
            }

            if (spawned_count > 1) {
                for (int a = 0; a < spawned_count; ++a) {
                    int32_t sid = spawned_slots[a];
                    if ((spawned_count & 1) == 0) {
                        if (a < spawned_count / 2 - 1) m_world.objects[sid]->arest = (spawned_count / 2 - a) * 2 - 2;
                        else if (a > spawned_count / 2) m_world.objects[sid]->arest = (a - spawned_count / 2) * 2;
                    } else {
                        if (a < spawned_count / 2) m_world.objects[sid]->arest = (spawned_count / 2 - a) * 2;
                        else if (a > spawned_count / 2) m_world.objects[sid]->arest = (a - spawned_count / 2) * 2;
                    }
                    for (int b = 0; b < a; ++b) {
                        int32_t prev_sid = spawned_slots[b];
                        m_world.objects[sid]->vrest_of_objects[prev_sid] = 40;
                        m_world.objects[prev_sid]->vrest_of_objects[sid] = 40;
                    }
                }
            }
        } else if ((obj->file->type == TYPE_LIGHT_WEAPON || obj->file->type == TYPE_HEAVY_WEAPON ||
                    obj->file->type == TYPE_THROW_WEAPON || obj->file->type == TYPE_DRINK) &&
                   obj->weapon_hp < 0) {
            obj->weapon_hp = 0;
            uint32_t wid = obj->file->id;
            int pieces = 0;
            if (wid == HOE_DAT || wid == LOUIS_ARMOUR_DAT) pieces = 7;
            else if (wid == STICK_DAT || wid == ICE_SWORD_DAT || wid == LOUIS_WRISTER_DAT) pieces = 5;
            else if (wid == HENRY_ARROW1_DAT || wid == KNIFE_DAT || wid == BOOMERANG_DAT) pieces = 3;
            else if (wid == STONE_DAT) pieces = 13;
            else if (wid == WOODEN_BOX_DAT) pieces = 15;
            else if (wid == BASEBALL_DAT) pieces = 4;
            else if (wid == MILK_DAT || wid == BEER_DAT) pieces = 9;

            if (obj->file->weapon_broken_sound_id >= 0) {
                get_audio_system().queue_item_sound(obj->x, m_camera.x, obj->file->weapon_broken_sound_id);
            }
            file_t* bw = find_loaded_file(BROKEN_WEAPON_DAT);
            if (bw) {
                for (int p = 0; p < pieces; ++p) {
                    int32_t s = find_free_dynamic_slot();
                    if (s == -1) break;
                    object_t* sh = m_world.objects[s];
                    object_init(sh);
                    sh->file = bw;
                    sh->weapon_hp = bw->weapon_hp;
                    sh->x = obj->x + lf2_random(0, 7) - 3;
                    sh->y = obj->y + lf2_random(0, 7) - 3;
                    sh->z = obj->z;
                    sh->x_position = static_cast<double>(sh->x);
                    sh->y_position = static_cast<double>(sh->y);
                    sh->z_position = static_cast<double>(sh->z);
                    if (wid == STONE_DAT || wid == WOODEN_BOX_DAT || wid == ICE_SWORD_DAT) {
                        sh->y_velocity = -static_cast<double>(lf2_random(0xa8, 20) / 2) - 8.0;
                    } else {
                        sh->y_velocity = -static_cast<double>(lf2_random(0xa9, 8) / 2) - 6.0;
                    }
                    sh->x_velocity = static_cast<double>(lf2_random(0, 11)) - 5.0;
                    if (wid == STONE_DAT) sh->frame_id1 = (p < 5) ? static_cast<uint32_t>(lf2_random(0, 4)) : static_cast<uint32_t>(lf2_random(0, 4) + 4);
                    else if (wid == STICK_DAT) sh->frame_id1 = (p < 2) ? static_cast<uint32_t>(lf2_random(0, 4) + 10) : static_cast<uint32_t>(lf2_random(0, 4) + 14);
                    else if (wid == ICE_SWORD_DAT) sh->frame_id1 = (p < 2) ? static_cast<uint32_t>(lf2_random(0, 4) + 150) : static_cast<uint32_t>(lf2_random(0, 4) + 154);
                    else if (wid == HOE_DAT) {
                        if (p < 5) {
                            const int32_t r1 = lf2_random(0xb1, 2);
                            const int32_t r2 = lf2_random(0xb2, 4);
                            sh->frame_id1 = static_cast<uint32_t>(r1 * 4 + 20 + r2);
                        } else {
                            sh->frame_id1 = static_cast<uint32_t>(lf2_random(0xb3, 4) + 30);
                        }
                    }
                    else if (wid == WOODEN_BOX_DAT) {
                        if (p < 2) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 40);
                        else if (p < 5) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 44);
                        else if (p < 8) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 50);
                        else sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 54);
                    } else if (wid == KNIFE_DAT) {
                        sh->frame_id1 = (p < 2) ? static_cast<uint32_t>(lf2_random(0xb8, 4) + 54) : static_cast<uint32_t>(lf2_random(0xb9, 4) + 30);
                    } else if (wid == BOOMERANG_DAT) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0xba, 4) + 170);
                    else if (wid == BASEBALL_DAT) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 60);
                    else if (wid == MILK_DAT) {
                        if (p < 1) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 70);
                        else if (p < 3) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 80);
                        else { sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 74); sh->y_velocity = -static_cast<double>(lf2_random(0xbf, 18) / 2) - 4.0; }
                    } else if (wid == BEER_DAT) {
                        if (p < 1) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 160);
                        else if (p < 3) sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 164);
                        else { sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 74); sh->y_velocity = -static_cast<double>(lf2_random(0xc3, 18) / 2) - 4.0; }
                    } else if (wid == LOUIS_WRISTER_DAT || wid == LOUIS_ARMOUR_DAT) {
                        sh->frame_id1 = static_cast<uint32_t>(lf2_random(0, 4) + 174);
                    }
                    m_world.is_object_exists[s] = 1;
                }
            }
            m_world.is_object_exists[i] = 0;
        } else if (i < 10 && obj->hp > 0 && obj->file->type == TYPE_CHARACTER) {
            int32_t cmd = 0;
            if (obj->input_history[1] == 9) {
                if (obj->input_history[2] == 0 && obj->input_history[3] == 9 && obj->input_history[4] == 0) cmd = 100;
                else if (obj->input_history[2] == 9 && obj->input_history[3] == 9 && obj->input_history[4] == 9) cmd = 102;
                else if (obj->input_history[2] == 5 && obj->input_history[3] == 9 && obj->input_history[4] == 5) cmd = 104;
            }
            if (cmd != 0) {
                std::memset(obj->input_history, 0, sizeof(obj->input_history));
                int32_t ms = find_free_dynamic_slot();
                file_t* ef = find_loaded_file(ETC_DAT);
                if (ms != -1 && ef) {
                    object_t* m = m_world.objects[ms];
                    object_init(m);
                    m->file = ef;
                    m->weapon_hp = ef->weapon_hp;
                    m->x = obj->x; m->y = 0; m->z = obj->z;
                    m->frame_id1 = static_cast<uint32_t>(cmd - 100);
                    m->x_position = static_cast<double>(m->x);
                    m->y_position = 0.0;
                    m->z_position = static_cast<double>(m->z);
                    m->x_velocity = 0.0; m->y_velocity = 0.0;
                    m_world.is_object_exists[ms] = 1;
                    for (uint32_t t = 0; t < MAX_OBJECTS; ++t) {
                        if (m_world.is_object_exists[t] && m_world.objects[t] &&
                            m_world.objects[t]->hp > 0 && m_world.objects[t]->file &&
                            m_world.objects[t]->file->type == TYPE_CHARACTER &&
                            m_world.objects[t]->team == obj->team) {
                            if (cmd == 100) {
                                m_world.objects[t]->ai_target_x = m->x + lf2_random(0, 81) - 40;
                                m_world.objects[t]->ai_target_z = m->z + lf2_random(0, 81) - 40;
                            } else if (cmd == 102) {
                                m_world.objects[t]->follow_order = 1;
                            } else if (cmd == 104) {
                                m_world.objects[t]->follow_order = 0;
                            }
                        }
                    }
                }
            }
        }

        // Ice shatter (data/066.wav) & fire smoke FX comparing frame_id3 (previous) vs frame_id1 (current)
        uint32_t pf = obj->frame_id3;
        if (pf < MAX_FRAMES) {
            uint32_t pstate = obj->file->frames[pf].state;
            uint32_t cstate = obj->file->frames[obj->frame_id1].state;
            if ((pstate == STATE_ICE || pf == 200) && cstate != STATE_ICE && obj->frame_id1 != 200) {
                get_audio_system().queue_fixed_sound(obj->x, m_camera.x, 15);
                file_t* bw = find_loaded_file(BROKEN_WEAPON_DAT);
                if (bw) {
                    for (int k = 0; k < 15; ++k) {
                        int32_t s = find_free_dynamic_slot();
                        if (s == -1) break;
                        object_t* sh = m_world.objects[s];
                        object_init(sh);
                        sh->file = bw;
                        sh->weapon_hp = bw->weapon_hp;
                        sh->x = obj->x; sh->y = obj->y; sh->z = obj->z;
                        sh->y_position = obj->y_position - static_cast<double>(lf2_random(199, 29));
                        sh->x_position = static_cast<double>(lf2_random(200, 39) - 19) + obj->x_position;
                        sh->z_position = obj->z_position;
                        sh->y_velocity = -static_cast<double>(lf2_random(201, 20) / 2) - 8.0;
                        sh->x_velocity = obj->pic_x_gain * 0.5 + (static_cast<double>(lf2_random(202, 11)) - 5.0);
                        if (k < 2) sh->frame_id1 = 120;
                        else if (k < 5) sh->frame_id1 = 130;
                        else if (k < 9) sh->frame_id1 = 125;
                        else sh->frame_id1 = 135;
                        m_world.is_object_exists[s] = 1;
                    }
                }
            }
            if (pstate == STATE_BURNING || pstate == 19) {
                int puffs = 0;
                if (cstate == STATE_BURNING || cstate == 19) {
                    if (lf2_random(0xcb, 4) == 0) puffs = 1;
                } else {
                    puffs = 7;
                }
                if (puffs > 0) {
                    file_t* bw = find_loaded_file(BROKEN_WEAPON_DAT);
                    if (bw) {
                        for (int k = 0; k < puffs; ++k) {
                            int32_t s = find_free_dynamic_slot();
                            if (s == -1) break;
                            object_t* sm = m_world.objects[s];
                            object_init(sm);
                            sm->file = bw;
                            sm->weapon_hp = bw->weapon_hp;
                            sm->x = obj->x; sm->y = obj->y; sm->z = obj->z;
                            sm->y_position = obj->y_position - static_cast<double>(lf2_random(0xcc, 29));
                            sm->x_position = static_cast<double>(lf2_random(0xcd, 59) - 29) + obj->x_position;
                            sm->z_position = obj->z_position;
                            sm->y_velocity = -1.0;
                            sm->x_velocity = (static_cast<double>(lf2_random(0xce, 11)) - 5.0) + obj->x_velocity;
                            sm->frame_id1 = static_cast<uint32_t>(lf2_random(0xcf, 1) + 140);
                            m_world.is_object_exists[s] = 1;
                        }
                    }
                }
            }
        }
        obj->frame_id3 = obj->frame_id1;
    }

    // 10. F8 sky weapon fill
    if (m_sky_weapon_cmd == 1) {
        for (uint32_t f = 0; f < MAX_FILES; ++f) {
            file_t* wf = m_world.files[f] ? m_world.files[f] : m_loaded_files[f];
            if (!wf) continue;
            if (wf->id >= 100 && wf->id < 200 && (wf->id != MILK_DAT || lf2_random(0, 2) != 0)) {
                int32_t s = find_free_dynamic_slot();
                if (s == -1) break;
                object_t* w = m_world.objects[s];
                const int32_t rx_hi = lf2_random(0xd1, 30);
                const int32_t rx_lo = lf2_random(0xd2, 30);
                const int32_t sx = rx_lo + 30 + rx_hi * ((stage_w - 60) / 30);
                const int32_t zw = (z_max > z_min + 60) ? (z_max - z_min - 60) : 60;
                const int32_t rz_hi = lf2_random(0xd3, 30);
                const int32_t rz_lo = lf2_random(0xd4, 30);
                const int32_t sz = rz_lo + z_min + 30 + rz_hi * (zw / 30);
                object_init(w);
                w->file = wf;
                w->weapon_hp = wf->weapon_hp;
                w->x = sx; w->y = -500; w->z = sz;
                w->x_position = static_cast<double>(sx);
                w->y_position = -500.0;
                w->z_position = static_cast<double>(sz);
                w->x_velocity = 0.0; w->y_velocity = 0.0; w->z_velocity = 0.0;
                if (wf->id == MILK_DAT) w->hp = 200;
                m_world.is_object_exists[s] = 1;
                clear_vrest_for_slot(s);
            }
        }
    }

    // 11. Per-object Loop 4: F9 destroy, F7 recover, state 1700 self-heal, Jan heal & distance reset
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (!m_world.is_object_exists[i] || !m_world.objects[i] || !m_world.objects[i]->file) continue;
        object_t* obj = m_world.objects[i];

        if (m_sky_weapon_cmd == 2) {
            uint32_t t = obj->file->type;
            if (t == TYPE_LIGHT_WEAPON || t == TYPE_HEAVY_WEAPON || t == TYPE_THROW_WEAPON || t == TYPE_DRINK) {
                obj->weapon_hp = -1;
            } else if (m_selected_mode == MODE_STAGE && obj->team == 5 &&
                       t == TYPE_CHARACTER && obj->file->id != CRIMINAL_DAT) {
                obj->hp = 0;
                obj->mp = 0;
            }
        }

        if (m_recover_cmd == 1 && (m_selected_mode != MODE_STAGE || (i < 8 && obj->team == 1))) {
            if (obj->max_hp < 500) obj->max_hp = 500;
            obj->dark_hp = obj->max_hp;
            obj->hp = obj->dark_hp;
            obj->mp = 500;
            get_bgm_manager().stop();
        }

        if (obj->curing_hp / 1000 == 1 && obj->hp > 0) {
            obj->curing_hp--;
            if (obj->curing_hp % 8 == 0) {
                if (obj->hp < obj->dark_hp) {
                    obj->hp = (obj->hp < obj->dark_hp - 8) ? (obj->hp + 8) : obj->dark_hp;
                } else {
                    obj->curing_hp = 0;
                }
            }
            if (obj->curing_hp % 1000 == 0) obj->curing_hp = 0;
        }

        if (obj->heal_timer > 0 && obj->hp > 0) {
            obj->heal_timer--;
            if (obj->heal_timer % 8 == 0 && obj->hp < obj->dark_hp) {
                obj->hp += 8;
                if (obj->hp > obj->dark_hp) {
                    obj->hp = obj->dark_hp;
                    obj->heal_timer = 0;
                }
            }
        }

        if (obj->frame_id1 < MAX_FRAMES && obj->file->frames[obj->frame_id1].state == 1700) {
            obj->curing_hp = 1100;
        }

        obj->attackable_distance = 1000;
        obj->vulnerable_distance = 1000;
        obj->successful_attacks = 0;
        obj->flag_eb = 0;
    }

    m_recover_cmd = 0;
    m_sky_weapon_cmd = 0;

    if (m_round_counter < 100) {
        m_battle_elapsed++;
    }
    if (m_round_counter == 101 && m_replay_recorder.is_recording() && !m_has_playback_replay) {
        m_replay_recorder.finish_recording();
        trigger_recording_notify(2, m_rec_notify_filename);
    }

    // 12. Flush spatialized battle sounds (camera & stage bounds already applied in step 8)
    get_audio_system().set_camera_x(m_camera.x);
    get_audio_system().flush_queued_sounds();
}

// 1:1 camera & stage bounds enforcement matching 0x0041b5d0 (annotated in stage.cpp)
void app_t::apply_camera_and_stage_bounds() {
    const int32_t bg_width = m_stage_loaded ? m_background.width : 2000;
    const int32_t bg_zmin  = m_stage_loaded ? m_background.zboundary_min : 0;
    const int32_t bg_zmax  = m_stage_loaded ? m_background.zboundary_max : 400;

    // Pass 1: Enforce Z and X bounds / despawn rules across all 400 entity slots
    for (int32_t idx = 0; idx < static_cast<int32_t>(MAX_OBJECTS); ++idx) {
        if (m_world.is_object_exists[idx] == 0) continue;
        object_t* obj = m_world.objects[idx];
        if (!obj || !obj->file) continue;

        if (obj->file->type == TYPE_CHARACTER) {
            if (obj->z_position < static_cast<double>(bg_zmin)) obj->z_position = static_cast<double>(bg_zmin);
            if (static_cast<double>(bg_zmax) < obj->z_position) obj->z_position = static_cast<double>(bg_zmax);
        } else {
            const double zmin_ext = static_cast<double>(bg_zmin) - 1.0;
            const double zmax_ext = static_cast<double>(bg_zmax) + 1.0;
            if (obj->z_position < zmin_ext) obj->z_position = zmin_ext;
            if (zmax_ext < obj->z_position) obj->z_position = zmax_ext;
        }
        obj->z = static_cast<int32_t>(obj->z_position);

        const uint32_t obj_type = obj->file->type;
        if (obj_type == TYPE_ATTACK) {
            if (obj->x_position < -300.0 || static_cast<double>(bg_width) + 300.0 < obj->x_position) {
                m_world.is_object_exists[idx] = 0;
            }
        } else if (obj_type == TYPE_CHARACTER) {
            if (idx < 20) {
                const double min_x = (obj->team == 5) ? -300.0 : 0.0;
                if (obj->x_position < min_x) obj->x_position = min_x;
                if (static_cast<double>(bg_width) < obj->x_position) obj->x_position = static_cast<double>(bg_width);
            } else {
                if (obj->x_position < -100.0) obj->x_position = -100.0;
                if (static_cast<double>(bg_width) + 100.0 < obj->x_position) obj->x_position = static_cast<double>(bg_width) + 100.0;
            }

            if (m_stage_player_x_bound > 0 &&
                static_cast<double>(m_stage_player_x_bound) < obj->x_position &&
                obj->team != 5 &&
                obj->blink_time == 0) {
                obj->x_position = static_cast<double>(m_stage_player_x_bound);
            }
        } else {
            const uint32_t fid = obj->file->id;
            if ((fid == MILK_DAT || fid == BEER_DAT) &&
                (obj->player_index > 0 || (m_selected_mode == MODE_STAGE && m_is_survival_stage))) {
                if (obj->x_position < 10.0) obj->x_position = 10.0;
                if (static_cast<double>(bg_width) - 10.0 < obj->x_position) obj->x_position = static_cast<double>(bg_width) - 10.0;
            } else {
                if ((obj->x_position < 0.0 || static_cast<double>(bg_width) < obj->x_position) && obj->y == 0) {
                    m_world.is_object_exists[idx] = 0;
                }
            }
        }
        obj->x = static_cast<int32_t>(obj->x_position);
    }

    // Pass 2: Smooth camera focus across active human player slots 0..7 with facing lookahead
    int32_t sum_x = 0;
    int32_t count = 0;
    for (int32_t i = 0; i < 8; ++i) {
        if (m_world.is_object_exists[i] != 0 && m_slots[i].joined && m_slots[i].is_human) {
            const object_t* obj = m_world.objects[i];
            if (obj && obj->hp > 0) {
                if (obj->file && obj->frame_id1 < MAX_FRAMES &&
                    obj->file->frames[obj->frame_id1].state == STATE_LYING) {
                    sum_x += obj->x;
                } else {
                    sum_x += 0x82 + obj->x - static_cast<int32_t>(static_cast<int8_t>(obj->facing)) * 0x104;
                }
                count++;
            }
        }
    }

    if (count == 0) {
        for (int32_t i = 0; i < static_cast<int32_t>(MAX_OBJECTS); ++i) {
            if (m_world.is_object_exists[i] != 0) {
                const object_t* obj = m_world.objects[i];
                if (obj && obj->file && obj->file->type == TYPE_CHARACTER && obj->hp > 0) {
                    sum_x += obj->x;
                    count++;
                }
            }
        }
        if (count == 0) {
            sum_x = 800;
            count = 1;
        }
    }

    int32_t target = (sum_x / count) - 0x18d;
    if (target < 0) target = 0;
    const int32_t max_cam = (bg_width > 0x31a) ? (bg_width - 0x31a) : 0;
    if (target > max_cam) target = max_cam;
    if (m_stage_camera_bound != 0 && target > m_stage_camera_bound) {
        target = m_stage_camera_bound;
    }

    m_camera_vx = ((target - m_camera.x) / 14 + m_camera_vx * 6) / 7;
    if (m_camera_vx == 0) {
        if (m_camera.x < target) m_camera_vx = 1;
        else if (target < m_camera.x) m_camera_vx = -1;
    }

    m_camera.x += m_camera_vx;
    if (m_replay_panning && m_has_playback_replay) {
        m_camera.x = m_replay_cam_x;
    }
    if (m_camera.x < 0) m_camera.x = 0;
    if (m_camera.x > max_cam) m_camera.x = max_cam;
    if (m_replay_panning && m_has_playback_replay) {
        m_replay_cam_x = m_camera.x;
    }
}

void app_t::update_battle() {
    if (is_key_just_pressed(VK_LF2_ESCAPE) ||
        (m_selected_mode == MODE_DEMO &&
         (is_key_just_pressed(VK_LF2_F4) || is_any_player_key_just_pressed(ctrl_action_t::ATTACK)))) {
        return_to_menu();
        return;
    }
    step_battle_frame();
}

bool app_t::is_entity_visible(int32_t blink_time) {
    const int32_t abs_blink = (blink_time < 0) ? -blink_time : blink_time;
    return ((abs_blink % 4) < 2) && (blink_time > -25);
}

bool app_t::is_shadow_visible(const object_t* obj) {
    if (!obj || !obj->file) return false;
    if (obj->weapon_type < 0) return false;
    if (obj->blink_time <= -70) return false;
    if (obj->file->id == 0xdf || obj->file->id == 0xe0) return false;
    if (obj->frame_id1 < MAX_FRAMES) {
        const uint32_t st = obj->file->frames[obj->frame_id1].state;
        if (st == 0xbbd || st == 0x270d) return false;
    }
    const int32_t abs_blink = (obj->blink_time < 0) ? -obj->blink_time : obj->blink_time;
    return (abs_blink % 4) < 2;
}

void app_t::trigger_recording_notify(int32_t state, const std::string& filename) {
    m_rec_notify_state = state;
    m_rec_notify_timer = 0;
    if (!filename.empty()) {
        m_rec_notify_filename = filename;
    }
}

// VERIFIED: LF2 0x0041a5a0
void app_t::render_battle() {
    if (!m_renderer) return;
    m_graphics.fill_surface(0);

    // 1. Arena background pass (custom bg.dat layers or Arena 99 BACK99_1..3 fallback)
    if (m_stage_loaded && m_background.id != 99 && !m_background.layers.empty()) {
        m_graphics.draw_background(&m_background, m_camera.x, m_camera.y);
    } else {
        SDL_Texture* sky_tex  = m_graphics.load_texture("BACK99_1.bmp", true);
        SDL_Texture* bldg_tex = m_graphics.load_texture("BACK99_2.bmp", true);
        SDL_Texture* road_tex = m_graphics.load_texture("BACK99_3.bmp", true);
        m_graphics.draw_default_arena_bg(m_camera.x, sky_tex, bldg_tex, road_tex);
    }

    // 2. Collect ONLY active slots (is_object_exists[i] != 0) to eliminate ghost sprites
    std::vector<uint32_t> active_indices;
    active_indices.reserve(MAX_OBJECTS);
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (m_world.is_object_exists[i] == 0) continue;
        const object_t* obj = m_world.objects[i];
        if (!obj || !obj->file) continue;
        active_indices.push_back(i);
    }

    // Ascending Z painter's sort (deeper entities render behind closer ones)
    std::stable_sort(active_indices.begin(), active_indices.end(), [this](uint32_t a, uint32_t b) {
        return m_world.objects[a]->z < m_world.objects[b]->z;
    });

    SDL_Texture* shadow_tex = nullptr;
    if (m_stage_loaded && !m_background.shadow_path.empty()) {
        shadow_tex = m_graphics.load_texture(m_background.shadow_path, true);
    }
    if (!shadow_tex) {
        shadow_tex = m_graphics.load_texture("SHADOW1.bmp", true);
    }
    SDL_Texture* bars_tex  = m_graphics.load_texture("BARS.bmp", false);
    SDL_Texture* spark_tex = m_graphics.load_texture("SPARK.bmp", true);

    // 3. Per-entity shadow, sprite/blood point, reserve count, player tag & SPARK.bmp pass
    for (uint32_t idx : active_indices) {
        object_t* obj = m_world.objects[idx];
        if (shadow_tex && is_shadow_visible(obj)) {
            const int32_t sh_w = (m_background.shadow_w > 0) ? m_background.shadow_w : 37;
            const int32_t sh_h = (m_background.shadow_h > 0) ? m_background.shadow_h : 9;
            m_graphics.draw_shadow(shadow_tex, obj->x + static_cast<int32_t>(obj->_unknown2), obj->z,
                                   m_camera.x, m_camera.y, sh_w, sh_h);
        }

        if (is_entity_visible(obj->blink_time)) {
            m_graphics.draw_character(obj->file, obj, m_camera.x, m_camera.y, 0, m_shake, bars_tex);
        }

        if (obj->reserve > 1 && obj->frame_id1 < MAX_FRAMES) {
            const std::string res_str = "x" + std::to_string(obj->reserve);
            const int32_t half_w = static_cast<int32_t>(res_str.size() * 9) / 2;
            const int32_t rx = obj->x + static_cast<int32_t>(obj->_unknown2) - m_camera.x - half_w;
            const int32_t ry = obj->z - obj->file->frames[obj->frame_id1].centery - 7 + obj->y;
            m_graphics.draw_text(res_str, rx, ry, 255, 255, 255, 1, true);
        }

        if ((idx < 20 || (obj->team != 5 && obj->file->type == TYPE_CHARACTER)) && obj->blink_time > -25) {
            const bool is_human_tag = (idx < 10 && m_slots[idx < 8 ? idx : 0].is_human);
            const std::string tag = is_human_tag ? (std::to_string(idx + 1) + "P") : "Com";
            const int32_t tag_w = static_cast<int32_t>(tag.size()) * 9;
            int32_t tx = obj->x + static_cast<int32_t>(obj->_unknown2) - m_camera.x - (tag_w / 2);
            tx = std::clamp(tx, 0, 0x31a - tag_w);
            const int32_t ty = obj->z + 3;

            uint8_t tr = 220, tg = 220, tb = 220;
            if (obj->team == 1)      { tr = 150; tg = 200; tb = 255; }
            else if (obj->team == 2) { tr = 255; tg = 130; tb = 130; }
            else if (obj->team == 3) { tr = 140; tg = 255; tb = 140; }
            else if (obj->team == 4) { tr = 255; tg = 240; tb = 120; }
            m_graphics.draw_text(tag, tx, ty, tr, tg, tb, 1, true);
        }

        for (int32_t j = 0; j < obj->spark_count && j < 10; ++j) {
            SDL_Rect srect{};
            int32_t ox = 0, oy = 0;
            if (renderer_t::get_spark_subrect(obj->spark_kind[j], srect, ox, oy)) {
                if (spark_tex) {
                    const int32_t sx = obj->spark_x[j] + static_cast<int32_t>(obj->_unknown2) - m_camera.x + ox;
                    const int32_t sy = obj->spark_y[j] + oy;
                    m_graphics.draw_sprite(spark_tex, &srect, sx, sy, false);
                }
                obj->spark_kind[j] += 1;
            } else if (j == obj->spark_count - 1) {
                obj->spark_count -= 1;
            }
        }
    }

    // 4. Authentic 8-panel top HUD bar (0x0041ae60)
    if (m_hud_visible) {
        m_graphics.draw_hud_panels(&m_world, m_counter_12);
    }

    // 5. Pause & Demo banners (0x0041bc90)
    if (m_battle_paused) {
        SDL_Texture* pause_tex = m_graphics.load_texture("PAUSE.bmp", true);
        if (pause_tex) {
            m_graphics.draw_sprite(pause_tex, nullptr, 0x168, 0x120, false);
        } else {
            m_graphics.draw_text("PAUSED", 360, 240, 255, 255, 0, 3);
        }
    }

    if (m_selected_mode == MODE_DEMO) {
        m_graphics.draw_text_opaque("Press F4 or 'Attack' to exit", 0x262, 0x6e, 0, 0x7d7d7d, 1);
        m_graphics.draw_text_opaque("http://www.LittleFighter.com", 5, 0x6e, 0, 0xc8c8c8, 1);
        SDL_Texture* demo_tex = m_graphics.load_texture("DEMO.bmp", true);
        if (demo_tex) {
            m_graphics.draw_sprite(demo_tex, nullptr, 0x168, 0x120, false);
        }
    } else if (m_fkey_state == 1) {
        char fbuf[160];
        std::snprintf(fbuf, sizeof(fbuf),
                      "Function Keys Used:    F6: %d time(s)    F7: %d time(s)    F8: %d time(s)    F9: %d time(s)",
                      m_f6_uses, m_f7_uses, m_f8_uses, m_f9_uses);
        const int32_t fy = (m_selected_mode == MODE_STAGE) ? 0x81 : 0x6d;
        if (m_selected_mode == MODE_STAGE) {
            m_graphics.fill_color_rect(0, 0x80, 0x31a, 0x15, 0);
        }
        m_graphics.draw_text_opaque(fbuf, 0, fy, 0, 0xffffff, 1);
    } else if (m_fkey_state == 2) {
        m_graphics.draw_text_opaque("Function Keys Locked", 0, 0x6d, 0, 0xffffff, 1);
    }

    // 6. Replay playback HUD overlay (0x0041b390)
    if (m_has_playback_replay && m_hud_visible) {
        const std::string& auth = !m_replay_author.empty() ? m_replay_author : std::string(m_control_cfg.profile_name);
        const std::string& info = !m_replay_info.empty() ? m_replay_info : std::string(m_control_cfg.profile_info);
        render_replay_hud(&m_graphics, static_cast<int32_t>(m_selected_mode),
                          static_cast<int32_t>(m_replay_player.get_total_frames()),
                          static_cast<int32_t>(m_replay_player.get_current_frame()),
                          auth, info);
    }

    // 6b. Live Battle Mode army counts & formation overlays (0x0043a860)
    if (m_selected_mode == MODE_BATTLE) {
        m_graphics.draw_text_opaque(m_last_battle_hud.team1_line, 10, 0x6e, 0, 0x00ffb294u, 1);
        m_graphics.draw_text_opaque(m_last_battle_hud.team2_line, 0x1c2, 0x6e, 0, 0x00ada6ffu, 1);
        m_graphics.draw_text(m_last_battle_hud.team1_formation_line, 10, 0x85, 255, 255, 255, 1, true);
        m_graphics.draw_text(m_last_battle_hud.team2_formation_line, m_last_battle_hud.team2_formation_x, 0x85, 255, 255, 255, 1, true);
    }

    // 7. Post-round scoreboard (SCORE_BOARD1..4.bmp, WIN_ALIVE, WIN_DEAD, LOSE_DEAD)
    if (m_round_counter >= 101 && m_round_counter < 350) {
        int32_t row_count = 0;
        for (int32_t s = 0; s < 8; ++s) {
            if (m_world.is_object_exists[s] != 0 || m_world.is_object_exists[s + 10] != 0) {
                row_count++;
            }
        }
        const int32_t rows_h = row_count * 0x2d;
        const int32_t total_h = (m_selected_mode == MODE_BATTLE) ? (rows_h + 0x8a) : (rows_h + 0x5d);
        const int32_t top_y = (0x212 - total_h) / 2;

        SDL_Texture* sb1 = m_graphics.load_texture("SCORE_BOARD1.bmp", false);
        SDL_Texture* sb2 = m_graphics.load_texture("SCORE_BOARD2.bmp", false);
        SDL_Texture* sb3 = m_graphics.load_texture("SCORE_BOARD3.bmp", false);
        SDL_Texture* sb4 = m_graphics.load_texture("SCORE_BOARD4.bmp", false);
        SDL_Texture* wa  = m_graphics.load_texture("WIN_ALIVE.bmp", false);
        SDL_Texture* wd  = m_graphics.load_texture("WIN_DEAD.bmp", false);
        SDL_Texture* ld  = m_graphics.load_texture("LOSE_DEAD.bmp", false);

        if (sb1) m_graphics.draw_sprite(sb1, nullptr, 0x96, top_y, false);

        int32_t row_y = top_y + 0x10;
        for (int32_t s = 0; s < 8; ++s) {
            int32_t obj_idx = -1;
            if (m_world.is_object_exists[s] != 0) obj_idx = s;
            else if (m_world.is_object_exists[s + 10] != 0) obj_idx = s + 10;
            if (obj_idx < 0 || !m_world.objects[obj_idx]) continue;

            row_y += 0x2d;
            if (sb2) m_graphics.draw_sprite(sb2, nullptr, 0x96, row_y, false);

            const object_t* obj = m_world.objects[obj_idx];
            if (obj->file && obj->file->small[0] != '\0' && std::strcmp(obj->file->small, "none") != 0) {
                SDL_Texture* face = m_graphics.load_texture(obj->file->small, false);
                if (face) m_graphics.draw_sprite(face, nullptr, 0xa5, row_y, false);
            }

            const int32_t text_y = row_y + 0xf;
            const std::string ptag = (obj_idx < 10) ? ("P" + std::to_string(obj_idx + 1)) : "Com";
            m_graphics.draw_text(ptag, 0xce, text_y, 255, 255, 255, 1, true);
            m_graphics.draw_text_opaque(std::to_string(obj->kills),              0x10f, text_y, 0, 0xaaaaff, 1);
            m_graphics.draw_text_opaque(std::to_string(obj->total_attack),       0x146, text_y, 0, 0xaaaaff, 1);
            m_graphics.draw_text_opaque(std::to_string(obj->hp_lost),            0x186, text_y, 0, 0xaaf0f0, 1);
            m_graphics.draw_text_opaque(std::to_string(obj->mp_used),            0x1c6, text_y, 0, 0xaaf0f0, 1);
            m_graphics.draw_text_opaque(std::to_string(obj->get_weapon_counter), 0x206, text_y, 0, 0xaaf5aa, 1);

            if (m_selected_mode == MODE_STAGE || m_winning_team >= 0) {
                const bool won = (m_selected_mode == MODE_STAGE)
                    ? m_stage_mgr.is_stage_cleared()
                    : (static_cast<int32_t>(obj->team) == m_winning_team);
                SDL_Texture* badge = won ? ((obj->hp > 0) ? wa : wd) : ld;
                if (badge) m_graphics.draw_sprite(badge, nullptr, 0x23b, text_y, false);
            }
        }

        const int32_t footer_y = top_y + 0x3d + rows_h;
        if (m_selected_mode == MODE_BATTLE) {
            if (sb4) m_graphics.draw_sprite(sb4, nullptr, 0x96, footer_y, false);
            if (sb3) m_graphics.draw_sprite(sb3, nullptr, 0x96, footer_y + 0x2d, false);
        } else {
            if (sb3) m_graphics.draw_sprite(sb3, nullptr, 0x96, footer_y, false);
        }

        const int32_t secs = (static_cast<int32_t>(m_battle_elapsed) + 15) / 30;
        char tbuf[32];
        if (secs < 3600) {
            std::snprintf(tbuf, sizeof(tbuf), "%02d : %02d", secs / 60, secs % 60);
        } else {
            std::snprintf(tbuf, sizeof(tbuf), "%02d : %02d : %02d", secs / 3600, (secs % 3600) / 60, secs % 60);
        }
        const int32_t time_y = (m_selected_mode == MODE_BATTLE) ? (top_y + 0x70 + rows_h) : (top_y + 0x43 + rows_h);
        m_graphics.draw_text_opaque(tbuf, 0x244, time_y, 0, 0xffffff, 1);
    }

    // 8. ABC developer frame/hitbox debugger overlay (0x004151d0)
    if (m_cheat_dev_mode == 1 && m_frame_debugger_active) {
        file_t* dbg_file = (m_world.is_object_exists[0] && m_world.objects[0] && m_world.objects[0]->file)
            ? m_world.objects[0]->file
            : find_loaded_file(DAVIS_DAT);
        if (dbg_file) {
            m_frame_dbg_state.mouse_x = m_mouse_x;
            m_frame_dbg_state.mouse_y = m_mouse_y;
            m_frame_dbg_state.mouse_lbutton = m_mouse_lbutton;
            m_frame_dbg_state.mouse_rbutton = m_mouse_rbutton;
            frame_debugger_step(m_frame_dbg_state, m_graphics, dbg_file, m_key_states,
                                find_loaded_file(STONE_DAT), find_loaded_file(STICK_DAT),
                                find_loaded_file(BASEBALL_DAT));
        }
    }

    // 9. Stage/Survival overlays (battle_status.c), "Go ->", banners, CLEAR! & curtain (0x00437220)
    if (m_selected_mode == MODE_STAGE) {
        int32_t ally_men = 0, ally_hp = 0, enemy_men = 0, enemy_hp = 0;
        for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
            if (m_world.is_object_exists[i] == 0 || !m_world.objects[i] || !m_world.objects[i]->file) continue;
            const object_t* obj = m_world.objects[i];
            if (obj->file->type != TYPE_CHARACTER || obj->hp <= 0) continue;
            if (obj->team == 5) { enemy_men++; enemy_hp += obj->hp; }
            else { ally_men++; ally_hp += obj->hp; }
        }

        char sbuf[64];
        if (m_is_survival_stage) {
            std::snprintf(sbuf, sizeof(sbuf), "Survival Stage: %u", m_survival_mgr.get_current_wave());
            m_graphics.draw_text_opaque(sbuf, 0x154, 0x6e, 0, 0xc8c8c8, 1);
        } else {
            const uint32_t sid = m_stage_mgr.get_current_stage_id();
            std::snprintf(sbuf, sizeof(sbuf), "STAGE %u-%u", sid / 10 + 1, sid % 10 + 1);
            m_graphics.draw_text_opaque(sbuf, 0x168, 0x6e, 0, 0xc8c8c8, 1);
        }

        char pbuf[64], ebuf[64];
        std::snprintf(pbuf, sizeof(pbuf), "Man: %3d      HP: %4d", ally_men, ally_hp);
        std::snprintf(ebuf, sizeof(ebuf), "Man: %3d      HP: %4d", enemy_men, enemy_hp);
        m_graphics.draw_text_opaque(pbuf, 10, 0x6e, 0, 0xff7878, 1);
        m_graphics.draw_text_opaque(ebuf, 0x285, 0x6e, 0, 0xff00ff, 1);

        if (m_stage_go_indicator && m_stage_go_blink < 10) {
            m_graphics.draw_text_opaque("Go ->", 0x294, 299, 0, 0x00ffff, 2);
        }
        if (m_stage_banner_timer > 0) {
            m_graphics.draw_text_opaque(sbuf, 310, 250, 0, 0xffffff, 2);
        }
        if (m_stage_clear_timer > 0) {
            m_graphics.draw_text_opaque("CLEAR!", 335, 290, 0, 0x00ffff, 2);
        }
    }

    if (m_curtain_active) {
        SDL_Texture* end_tex = m_graphics.load_texture("ENDING.bmp", false);
        int32_t ex = (800 - 419) / 2;
        int32_t ey = (0x208 - 552) / 2;
        if (end_tex) {
            m_graphics.draw_sprite(end_tex, nullptr, ex, ey, false);
        } else {
            m_graphics.fill_color_rect(0, 0, 0x31a, 0x226, 0x101030u);
            m_graphics.draw_text_opaque("THE END", 340, 260, 0, 0xffffff, 2);
        }
        const int32_t wipe = m_survival_mgr.get_curtain_wipe();
        if (wipe < 13) {
            int32_t sy = ey;
            for (int i = 0; i < 13; ++i) {
                m_graphics.fill_color_rect(0, sy, 0x31a, 13 - wipe, 0);
                sy += 13;
            }
        }
    }

    // 10. Mode & difficulty label (0x0041b130)
    m_graphics.draw_hud_status(static_cast<int32_t>(m_selected_mode),
                               static_cast<int32_t>(m_stage_mgr.get_current_stage_id()),
                               m_difficulty, m_has_playback_replay);
}

void app_t::update() {
    joystick_poll();
    switch (m_scene) {
    case scene_t::TITLE:
        update_title();
        break;
    case scene_t::MODE_SELECT:
        update_mode_select();
        break;
    case scene_t::CHAR_SELECT:
        update_char_select();
        break;
    case scene_t::LOADING:
        update_loading();
        break;
    case scene_t::BATTLE:
        update_battle();
        break;
    case scene_t::OPTIONS:
        if (m_options_ui) {
            m_options_ui->update(this);
        }
        break;
    case scene_t::TOURNAMENT:
        update_tournament();
        break;
    case scene_t::BATTLE_SETUP:
        update_battle_setup();
        break;
    case scene_t::NET_LOBBY:
        update_net_lobby();
        break;
    case scene_t::REPLAY_BROWSER:
        update_replay_browser();
        break;
    }

    std::memcpy(m_prev_key_states, m_key_states, sizeof(m_key_states));
    m_prev_mouse_lbutton = m_mouse_lbutton;
}

// VERIFIED: LF2 0x004028a0
void app_t::render_recording_notify() {
    int32_t vol_delta = 0;
    if (!m_vol_handled_this_frame) {
        if (m_key_states[VK_LF2_F11] == 'd' && m_prev_key_states[VK_LF2_F11] != 'd') {
            vol_delta = -1;
        }
        if (m_key_states[VK_LF2_F12] == 'd' && m_prev_key_states[VK_LF2_F12] != 'd') {
            vol_delta = 1;
        }
    }
    m_vol_handled_this_frame = false;
    if (vol_delta != 0) {
        m_volume_level = std::clamp(m_volume_level + vol_delta * 50, 0, 1000);
        m_volume_display_timer = 100;
        get_audio_system().set_master_volume((m_volume_level * SDL_MIX_MAXVOLUME) / 1000);
        get_bgm_manager().set_volume(m_volume_level / 10);
    }

    if (vol_delta != 0 || m_volume_display_timer >= 1) {
        if (m_rec_notify_state == 0) {
            char vbuf[32];
            std::snprintf(vbuf, sizeof(vbuf), "Volume: %d", m_volume_level / 10);
            m_last_notify_text = vbuf;
            m_last_notify_bgr = 0x00ff00u;
            if (m_renderer) {
                m_graphics.draw_text_opaque(m_last_notify_text, 3, 0x213, 0, 0x00ff00u, 1);
            }
            if (m_volume_display_timer > 0) {
                m_volume_display_timer--;
            }
        }
    }

    if (m_rec_notify_state > 0 && !m_battle_paused) {
        m_rec_notify_timer++;
        if (m_rec_notify_timer > 0xf0) {
            m_rec_notify_timer = 0;
            m_rec_notify_state = 0;
            return;
        }
    }

    if (m_rec_notify_state == 1) {
        char mbuf[512];
        std::snprintf(mbuf, sizeof(mbuf), "Start recording '%s'...", m_rec_notify_filename.c_str());
        m_last_notify_text = mbuf;
        m_last_notify_bgr = 0xff7800u;
        if (m_renderer) {
            m_graphics.draw_text_opaque(m_last_notify_text, 3, 0x213, 0, 0xff7800u, 1);
        }
    } else if (m_rec_notify_state == 2) {
        char mbuf[512];
        std::snprintf(mbuf, sizeof(mbuf), "Recording file '%s' saved!", m_rec_notify_filename.c_str());
        m_last_notify_text = mbuf;
        m_last_notify_bgr = 0x00ff00u;
        if (m_renderer) {
            m_graphics.draw_text_opaque(m_last_notify_text, 3, 0x213, 0, 0x00ff00u, 1);
        }
    } else if (m_rec_notify_state == 3) {
        m_last_notify_text = "Recording canceled!";
        m_last_notify_bgr = 0x0000ffu;
        m_rec_notify_timer++;
        if (m_renderer) {
            m_graphics.draw_text_opaque(m_last_notify_text, 3, 0x213, 0, 0x0000ffu, 1);
        }
    }
}

void app_t::render() {
    if (!m_renderer) return;

    switch (m_scene) {
    case scene_t::TITLE:
        render_title();
        break;
    case scene_t::MODE_SELECT:
        render_mode_select();
        break;
    case scene_t::CHAR_SELECT:
        render_char_select();
        break;
    case scene_t::LOADING:
        render_loading();
        break;
    case scene_t::BATTLE:
        render_battle();
        break;
    case scene_t::OPTIONS:
        if (m_options_ui) {
            m_options_ui->render(m_graphics, this);
        }
        break;
    case scene_t::TOURNAMENT:
        render_tournament();
        break;
    case scene_t::BATTLE_SETUP:
        render_battle_setup();
        break;
    case scene_t::NET_LOBBY:
        render_net_lobby();
        break;
    case scene_t::REPLAY_BROWSER:
        render_replay_browser();
        break;
    }

    render_recording_notify();
    if (m_scene == scene_t::TITLE || m_scene == scene_t::MODE_SELECT ||
        m_scene == scene_t::CHAR_SELECT || m_scene == scene_t::OPTIONS ||
        m_scene == scene_t::TOURNAMENT || m_scene == scene_t::BATTLE_SETUP ||
        m_scene == scene_t::NET_LOBBY || m_scene == scene_t::REPLAY_BROWSER) {
        SDL_Texture* cursor_tex = m_graphics.load_texture("LF2_CURSOR.bmp", true);
        if (cursor_tex) {
            const int32_t cx = std::min<int32_t>(m_mouse_x, 0x307);
            const int32_t cy = std::min<int32_t>(m_mouse_y + 2, 0x217);
            m_graphics.draw_sprite(cursor_tex, nullptr, cx, cy, false);
        }
    }
    SDL_RenderPresent(m_renderer);
}

void app_t::run() {
    uint32_t last_time = SDL_GetTicks();
    m_running = true;

    while (m_running) {
        process_events();
        if (!m_running) break;

        const uint32_t step = (m_in_battle && m_fast_forward) ? TICK_STEP_MENU_MS : TICK_STEP_BATTLE_MS;

        uint32_t now = SDL_GetTicks();
        if (now - last_time > step) {
            now = SDL_GetTicks();
            if (now - last_time > MAX_ACCUMULATOR_LAG_MS) {
                last_time = SDL_GetTicks() - MAX_ACCUMULATOR_LAG_MS;
            }
            last_time += step;

            update();
            render();
        }

        now = SDL_GetTicks();
        int32_t remaining = static_cast<int32_t>((last_time - now) + step);
        if (remaining > 0) {
            if (remaining > static_cast<int32_t>(MAX_SLEEP_CHUNK_MS)) {
                remaining = static_cast<int32_t>(MAX_SLEEP_CHUNK_MS);
            }
            SDL_Delay(static_cast<uint32_t>(remaining));
        }

        m_frame_counter = (m_frame_counter + 1) % FRAME_COUNTER_MODULO;
        m_total_ticks++;
    }
}

options_ui_t* app_t::get_options_ui() {
    if (!m_options_ui) {
        m_options_ui = std::make_unique<options_ui_t>();
        m_options_ui->init(this);
    }
    return m_options_ui.get();
}

// -----------------------------------------------------------------------------
// Deliverable 1: 1on1 / 2on2 Championship Tournament Scene (0x00432ab0, 0x00434ab0)
// -----------------------------------------------------------------------------
void app_t::enter_tournament_scene(game_mode_t mode) {
    m_selected_mode = (mode == MODE_2ON2) ? MODE_2ON2 : MODE_1ON1;
    if (m_selected_mode == MODE_2ON2) {
        m_tournament_mgr.init_2on2(8);
    } else {
        m_tournament_mgr.init(tournament_match_type_t::MATCH_1ON1, 8);
    }
    const auto& roster = get_game_roster();
    m_tournament_mgr.set_contestant(0, 1, tournament_controller_t::HUMAN, false,
                                    m_control_cfg.players[0].name[0] ? m_control_cfg.players[0].name : "P1");
    for (uint32_t i = 1; i < m_tournament_mgr.get_contestant_count(); ++i) {
        const size_t ridx = (i < roster.size()) ? i : 1;
        m_tournament_mgr.set_contestant(i, -1, tournament_controller_t::COMPUTER, false,
                                        roster[ridx].name);
    }
    m_tournament_mgr.set_state(tournament_state_t::SELECT);
    m_tournament_cursor = 0;
    m_tournament_has_active_match = false;
    std::fill_n(m_tournament_slot_hp, 8, 500);
    change_scene(scene_t::TOURNAMENT);
}

bool app_t::step_tournament_next_match() {
    if (m_tournament_mgr.is_tournament_finished()) {
        m_tournament_mgr.set_state(tournament_state_t::VICTORY);
        return false;
    }

    if (!m_tournament_mgr.find_next_match(m_tournament_match)) {
        m_tournament_mgr.set_state(tournament_state_t::VICTORY);
        return false;
    }

    if (m_tournament_match.is_cpu_vs_cpu) {
        m_tournament_mgr.simulate_cpu_match(m_tournament_match);
        m_tournament_has_active_match = false;
        m_tournament_mgr.set_state(m_tournament_mgr.is_tournament_finished()
            ? tournament_state_t::VICTORY
            : tournament_state_t::LADDER);
        return true;
    }

    // Human match handoff -> configure slots and launch BATTLE preserving survivor HP
    for (int i = 0; i < 8; ++i) {
        m_slots[i].joined = false;
        m_slots[i].is_ready = false;
        m_slots[i].is_human = false;
        m_tournament_slot_hp[i] = 500;
    }
    const auto& roster = get_game_roster();
    auto find_roster_idx = [&](int32_t char_id) -> int {
        for (size_t r = 1; r < roster.size(); ++r) {
            if (static_cast<int32_t>(roster[r].id) == char_id) {
                return static_cast<int>(r);
            }
        }
        return 1;
    };

    int slot_out = 0;
    for (int32_t tid : m_tournament_match.team1_slots) {
        if (slot_out >= 8) break;
        const auto& c = m_tournament_mgr.get_contestant(static_cast<uint32_t>(tid));
        m_slots[slot_out].joined = true;
        m_slots[slot_out].is_ready = true;
        m_slots[slot_out].is_human = (c.controller == tournament_controller_t::HUMAN);
        m_slots[slot_out].roster_idx = find_roster_idx(c.char_id);
        m_slots[slot_out].team = 1;
        m_tournament_slot_hp[slot_out] = std::clamp(c.hp, 1, 500);
        slot_out++;
    }
    for (int32_t tid : m_tournament_match.team2_slots) {
        if (slot_out >= 8) break;
        const auto& c = m_tournament_mgr.get_contestant(static_cast<uint32_t>(tid));
        m_slots[slot_out].joined = true;
        m_slots[slot_out].is_ready = true;
        m_slots[slot_out].is_human = (c.controller == tournament_controller_t::HUMAN);
        m_slots[slot_out].roster_idx = find_roster_idx(c.char_id);
        m_slots[slot_out].team = 2;
        m_tournament_slot_hp[slot_out] = std::clamp(c.hp, 1, 500);
        slot_out++;
    }

    m_tournament_has_active_match = true;
    m_difficulty = static_cast<int32_t>(m_tournament_mgr.get_difficulty());
    change_scene(scene_t::LOADING);
    return true;
}

void app_t::update_tournament() {
    const menu_input_triggers_t trig = poll_menu_input();
    const auto st = m_tournament_mgr.get_state();

    if (st == tournament_state_t::VICTORY) {
        if (trig.attack || trig.defend || is_key_just_pressed(VK_LF2_ESCAPE) || is_mouse_lbutton_just_pressed()) {
            play_ui_sound(SOUND_OK);
            change_scene(scene_t::MODE_SELECT);
        }
        return;
    }

    if (st == tournament_state_t::SELECT) {
        const auto& roster = get_game_roster();
        if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
            m_tournament_cursor = (m_tournament_cursor + 8) % 9;
            play_ui_sound(SOUND_OK);
        } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
            m_tournament_cursor = (m_tournament_cursor + 1) % 9;
            play_ui_sound(SOUND_OK);
        }

        if (m_tournament_cursor < 8) {
            auto& c = m_tournament_mgr.get_contestant(static_cast<uint32_t>(m_tournament_cursor));
            if (trig.jump || is_key_just_pressed(VK_LF2_TAB)) {
                c.controller = (c.controller == tournament_controller_t::HUMAN)
                    ? tournament_controller_t::COMPUTER
                    : tournament_controller_t::HUMAN;
                play_ui_sound(SOUND_OK);
            }
            if (trig.left || trig.right) {
                const int dir = trig.right ? 1 : -1;
                int cur_ridx = 0;
                for (size_t r = 1; r < roster.size(); ++r) {
                    if (static_cast<int32_t>(roster[r].id) == c.char_id) {
                        cur_ridx = static_cast<int>(r);
                        break;
                    }
                }
                const int next_ridx = step_roster_index(cur_ridx, dir);
                c.char_id = (next_ridx == 0) ? -1 : static_cast<int32_t>(roster[static_cast<size_t>(next_ridx)].id);
                c.name = (next_ridx == 0) ? "Random" : roster[static_cast<size_t>(next_ridx)].name;
                c.is_boss = (c.char_id >= 50);
                play_ui_sound(SOUND_OK);
            }
        }

        int hovered_row = -1;
        const bool hovered_start = (m_mouse_x >= 260 && m_mouse_x <= 534 &&
                                    m_mouse_y >= 460 && m_mouse_y <= 494);
        if (hovered_start) {
            m_tournament_cursor = 8;
        } else if (m_mouse_x >= 120 && m_mouse_x <= 674) {
            for (int i = 0; i < 8; ++i) {
                const int ry = 76 + i * 44;
                if (m_mouse_y >= ry && m_mouse_y <= ry + 36) {
                    hovered_row = i;
                    break;
                }
            }
        }

        if (is_mouse_lbutton_just_pressed() && hovered_row >= 0) {
            if (m_tournament_cursor != hovered_row) {
                m_tournament_cursor = hovered_row;
            } else {
                auto& c = m_tournament_mgr.get_contestant(static_cast<uint32_t>(hovered_row));
                c.controller = (c.controller == tournament_controller_t::HUMAN)
                    ? tournament_controller_t::COMPUTER
                    : tournament_controller_t::HUMAN;
            }
            play_ui_sound(SOUND_OK);
            return;
        }

        const bool start_triggered = (hovered_start && is_mouse_lbutton_just_pressed()) ||
                                     (trig.attack && m_tournament_cursor == 8);
        if (start_triggered) {
            std::vector<int32_t> std_ids;
            for (const auto& entry : roster) {
                if (entry.id > 0 && entry.id < 30) {
                    std_ids.push_back(static_cast<int32_t>(entry.id));
                }
            }
            m_tournament_mgr.autofill_randoms(std_ids);
            m_tournament_mgr.shuffle_bracket();
            m_tournament_mgr.set_state(tournament_state_t::LADDER);
            play_ui_sound(SOUND_PASS);
            return;
        }

        if (trig.defend || is_key_just_pressed(VK_LF2_ESCAPE)) {
            play_ui_sound(SOUND_CANCEL);
            change_scene(scene_t::MODE_SELECT);
        }
        return;
    }

    // LADDER / MATCH_SELECT / CONTROLLER_ASSIGN
    if (trig.left || trig.right) {
        cycle_difficulty(trig.right ? 1 : -1);
        m_tournament_mgr.set_difficulty(static_cast<tournament_difficulty_t>(std::clamp(m_difficulty, 0, 2)));
        play_ui_sound(SOUND_OK);
    }
    if (trig.attack || is_mouse_lbutton_just_pressed()) {
        play_ui_sound(SOUND_PASS);
        step_tournament_next_match();
        return;
    }
    if (trig.defend || is_key_just_pressed(VK_LF2_ESCAPE)) {
        play_ui_sound(SOUND_CANCEL);
        change_scene(scene_t::MODE_SELECT);
    }
}

void app_t::render_tournament() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 18, 37, 101, 255, true);
    const char* title = (m_selected_mode == MODE_2ON2) ? "2 ON 2 CHAMPIONSHIP" : "1 ON 1 CHAMPIONSHIP";
    m_graphics.draw_text(title, 260, 26, 255, 225, 120, 1);

    const auto st = m_tournament_mgr.get_state();
    if (st == tournament_state_t::VICTORY) {
        const int32_t champ = m_tournament_mgr.get_champion_slot();
        m_graphics.draw_rect(210, 140, 374, 240, 20, 42, 105, 240, true);
        m_graphics.draw_rect(210, 140, 374, 240, 255, 215, 0, 255, false);
        m_graphics.draw_text("CHAMPION!", 330, 165, 255, 215, 0, 2);
        if (champ >= 0) {
            const auto& c = m_tournament_mgr.get_contestant(static_cast<uint32_t>(champ));
            m_graphics.draw_text(c.name, 330, 225, 255, 255, 255, 1);
            m_graphics.draw_text("Remaining HP: " + std::to_string(c.hp), 305, 260, 180, 230, 255, 1);
        }
        m_graphics.draw_text("Press Attack / Click to continue", 255, 340, 200, 220, 255, 1);
        return;
    }

    const auto& roster = get_game_roster();
    for (uint32_t i = 0; i < m_tournament_mgr.get_contestant_count(); ++i) {
        const auto& c = m_tournament_mgr.get_contestant(i);
        const int32_t ry = 76 + static_cast<int32_t>(i) * 44;
        const bool sel = (st == tournament_state_t::SELECT && m_tournament_cursor == static_cast<int32_t>(i));
        m_graphics.draw_rect(120, ry, 554, 36, sel ? 45 : 24, sel ? 75 : 40, sel ? 165 : 90, 220, true);
        m_graphics.draw_rect(120, ry, 554, 36, sel ? 255 : 100, sel ? 215 : 140, sel ? 0 : 210, 255, false);

        std::string cname = (c.char_id < 0) ? "Random" : c.name;
        if (c.char_id >= 0) {
            for (const auto& entry : roster) {
                if (static_cast<int32_t>(entry.id) == c.char_id) {
                    cname = entry.name;
                    break;
                }
            }
        }
        const std::string ctrl = (c.controller == tournament_controller_t::HUMAN) ? "HUMAN" : "CPU";
        m_graphics.draw_text("Slot " + std::to_string(i + 1) + "  " + ctrl + "  " + cname,
                             138, ry + 12, 255, 255, 255, 1);
        m_graphics.draw_text("HP: " + std::to_string(c.hp) + "  P:" + std::to_string(c.progress),
                             500, ry + 12, 180, 220, 255, 1);
    }

    const bool btn_sel = (st != tournament_state_t::SELECT || m_tournament_cursor == 8);
    m_graphics.draw_rect(260, 460, 274, 34, btn_sel ? 45 : 24, btn_sel ? 110 : 60, btn_sel ? 65 : 40, 240, true);
    m_graphics.draw_rect(260, 460, 274, 34, 255, 215, 0, 255, false);
    const char* btn_label = (st == tournament_state_t::SELECT) ? "Start Tournament" : "Next Match";
    m_graphics.draw_text(btn_label, 315, 472, 255, 255, 255, 1);
    m_graphics.draw_text(std::string("Difficulty: ") + get_difficulty_name(m_difficulty), 300, 508, 200, 220, 255, 1);
}

// -----------------------------------------------------------------------------
// Deliverable 2: Battle Mode Army Setup (0x00438b40, 0x0043a860)
// -----------------------------------------------------------------------------
void app_t::enter_battle_setup() {
    m_selected_mode = MODE_BATTLE;
    if (m_battle_hud_ctx.slot_count == 0) {
        apply_battle_setup_preset(0, 1, 1, 100);
        apply_battle_setup_preset(1, 1, 1, 100);
    }
    m_battle_setup_cursor = 0;
    m_battle_setup_team = 0;
    m_battle_setup_unit_cursor = 0;
    change_scene(scene_t::BATTLE_SETUP);
}

void app_t::apply_battle_setup_preset(int team_idx, int formation, int ratio_mode, int defense) {
    // Exact unit ID order from .data (0x0044d350)
    static const std::array<int32_t, 11> kUnitIds = { 30, 31, 33, 34, 39, 32, 35, 36, 37, 122, 123 };
    // Exact Battle Mode preset tables from .data (0x0044d388 totals, 0x0044d468 actives)
    static const int32_t kPresetTotals[5][11] = {
        { 20, 20,  8,  8,  8, 2, 2, 3, 2, 10, 10 }, // 1: Balanced
        { 42, 42,  2,  8,  0, 0, 0, 3, 0, 10, 10 }, // 2: Inferior
        {  0, 20, 12, 12,  0, 0, 8, 3, 0, 10, 10 }, // 3: Ranged attack
        { 20,  0,  4,  0, 10, 8, 0, 3, 6, 10, 10 }, // 4: Melee attack
        {  0,  0,  0,  0,  0, 9, 8, 3, 8, 10, 10 }, // 5: Giant
    };
    static const int32_t kPresetActives[5][11] = {
        {  7,  7, 4, 4, 4, 1, 1, 1, 1, 3, 3 }, // 1: Balanced
        { 20, 20, 1, 4, 0, 0, 0, 1, 0, 3, 3 }, // 2: Inferior
        {  0, 10, 6, 6, 0, 0, 4, 1, 1, 3, 3 }, // 3: Ranged attack
        { 10,  0, 2, 0, 5, 4, 0, 1, 3, 3, 3 }, // 4: Melee attack
        {  0,  0, 0, 0, 0, 6, 4, 1, 4, 3, 3 }, // 5: Giant
    };

    m_battle_hud_ctx.slot_count = 11;
    m_battle_hud_ctx.unit_ids = kUnitIds;

    const int t = std::clamp(team_idx, 0, 1);
    const int f = std::clamp(formation, 0, 6);
    const int r = std::clamp(ratio_mode, 0, 2);
    const int d = std::clamp(defense, 100, 300);
    const int scale = r + 1; // S=1, M=2, L=3

    if (t == 0) {
        m_battle_hud_ctx.team1_formation = f;
        m_battle_hud_ctx.team1_ratio_mode = r;
        m_battle_hud_ctx.team1_defense = d;
    } else {
        m_battle_hud_ctx.team2_formation = f;
        m_battle_hud_ctx.team2_ratio_mode = r;
        m_battle_hud_ctx.team2_defense = d;
    }

    const int base = t * 11;
    for (int i = 0; i < 11; ++i) {
        int32_t active = 0;
        int32_t reserve = 0;
        if (f >= 1 && f <= 5) {
            calculate_squad_quota(kPresetActives[f - 1][i], kPresetTotals[f - 1][i], scale, active, reserve);
        } else if (f == 6) { // Full (0x00438b40 DAT_0044d760 == 4)
            active = (i == 7) ? 1 : ((i == 9 || i == 10) ? 3 : 2);
            reserve = (i == 7) ? 15 : 30;
        }
        // Match 0x00438b40 -> DAT_0044d6a8 (total quota when active > 0) / DAT_0044d700 (active cap)
        m_battle_hud_ctx.reserve_counts[static_cast<size_t>(base + i)] = (active > 0) ? (active + reserve) : 0;
        m_battle_hud_ctx.active_caps[static_cast<size_t>(base + i)] = active;
    }
}

void app_t::adjust_battle_unit_count(int team_idx, int unit_slot, int delta) {
    if (team_idx < 0 || team_idx > 1 || unit_slot < 0 || unit_slot >= 11) return;
    if (m_battle_hud_ctx.slot_count == 0) {
        apply_battle_setup_preset(0, 0, 1, 100);
        apply_battle_setup_preset(1, 0, 1, 100);
    }
    const size_t cell = static_cast<size_t>(team_idx * 11 + unit_slot);
    m_battle_hud_ctx.reserve_counts[cell] = std::clamp(m_battle_hud_ctx.reserve_counts[cell] + delta, 0, 99);
    if (m_battle_hud_ctx.reserve_counts[cell] > 0 && m_battle_hud_ctx.active_caps[cell] == 0) {
        m_battle_hud_ctx.active_caps[cell] = 2;
    }
    if (team_idx == 0) m_battle_hud_ctx.team1_formation = -1;
    else m_battle_hud_ctx.team2_formation = -1;
}

void app_t::update_battle_setup() {
    const menu_input_triggers_t trig = poll_menu_input();

    if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
        m_battle_setup_cursor = (m_battle_setup_cursor + 5) % 6;
        play_ui_sound(SOUND_OK);
    } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
        m_battle_setup_cursor = (m_battle_setup_cursor + 1) % 6;
        play_ui_sound(SOUND_OK);
    }

    const int team = m_battle_setup_team;
    int cur_form = (team == 0) ? m_battle_hud_ctx.team1_formation : m_battle_hud_ctx.team2_formation;
    int cur_ratio = (team == 0) ? m_battle_hud_ctx.team1_ratio_mode : m_battle_hud_ctx.team2_ratio_mode;
    int cur_def = (team == 0) ? m_battle_hud_ctx.team1_defense : m_battle_hud_ctx.team2_defense;

    int hovered_row = -1;
    if (m_mouse_x >= 210 && m_mouse_x <= 584) {
        for (int i = 0; i < 6; ++i) {
            const int ry = 128 + i * 44;
            if (m_mouse_y >= ry && m_mouse_y <= ry + 32) {
                hovered_row = i;
                m_battle_setup_cursor = i;
                break;
            }
        }
    }

    if (trig.left || trig.right) {
        const int dir = trig.right ? 1 : -1;
        if (m_battle_setup_cursor == 0) {
            m_battle_setup_team = 1 - m_battle_setup_team;
        } else if (m_battle_setup_cursor == 1) {
            cur_form = (std::max(0, cur_form) + dir + 7) % 7;
            apply_battle_setup_preset(team, cur_form, cur_ratio, cur_def);
        } else if (m_battle_setup_cursor == 2) {
            cur_ratio = (cur_ratio + dir + 3) % 3;
            apply_battle_setup_preset(team, std::max(0, cur_form), cur_ratio, cur_def);
        } else if (m_battle_setup_cursor == 3) {
            cur_def = (dir > 0) ? cycle_battle_multiplier_next(cur_def) : cycle_battle_multiplier_prev(cur_def);
            if (team == 0) m_battle_hud_ctx.team1_defense = cur_def;
            else m_battle_hud_ctx.team2_defense = cur_def;
        } else if (m_battle_setup_cursor == 4) {
            cycle_arena_or_stage(dir);
        }
        play_ui_sound(SOUND_OK);
    }

    const bool clicked_row = (hovered_row >= 0 && is_mouse_lbutton_just_pressed());
    if (clicked_row || trig.attack) {
        if (m_battle_setup_cursor == 5) {
            play_ui_sound(SOUND_PASS);
            change_scene(scene_t::LOADING);
            return;
        }
        if (clicked_row) {
            if (hovered_row == 0) {
                m_battle_setup_team = 1 - m_battle_setup_team;
            } else if (hovered_row == 1) {
                cur_form = (std::max(0, cur_form) + 1) % 7;
                apply_battle_setup_preset(team, cur_form, cur_ratio, cur_def);
            } else if (hovered_row == 2) {
                cur_ratio = (cur_ratio + 1) % 3;
                apply_battle_setup_preset(team, std::max(0, cur_form), cur_ratio, cur_def);
            } else if (hovered_row == 3) {
                cur_def = cycle_battle_multiplier_next(cur_def);
                if (team == 0) m_battle_hud_ctx.team1_defense = cur_def;
                else m_battle_hud_ctx.team2_defense = cur_def;
            } else if (hovered_row == 4) {
                cycle_arena_or_stage(1);
            }
            play_ui_sound(SOUND_OK);
            return;
        }
    }
    if (trig.defend || is_key_just_pressed(VK_LF2_ESCAPE)) {
        play_ui_sound(SOUND_CANCEL);
        change_scene(scene_t::MODE_SELECT);
    }
}

void app_t::render_battle_setup() {
    SDL_Texture* bg_tex = m_graphics.load_texture("BATTLEMODE.bmp", false);
    if (bg_tex) {
        m_graphics.draw_sprite(bg_tex, nullptr, 0, 0);
    } else {
        m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 18, 37, 101, 255, true);
    }
    SDL_Texture* troops_tex = m_graphics.load_texture("BATTLETROOPS.bmp", true);
    if (troops_tex) {
        m_graphics.draw_sprite(troops_tex, nullptr, 150, 320);
    }

    const int team = m_battle_setup_team;
    const int cur_form = (team == 0) ? m_battle_hud_ctx.team1_formation : m_battle_hud_ctx.team2_formation;
    const int cur_ratio = (team == 0) ? m_battle_hud_ctx.team1_ratio_mode : m_battle_hud_ctx.team2_ratio_mode;
    const int cur_def = (team == 0) ? m_battle_hud_ctx.team1_defense : m_battle_hud_ctx.team2_defense;
    static const char* kRatioNames[3] = { "S", "M", "L" };

    std::string bg_label = (m_selected_bg_id == -1) ? "Random" :
        (find_background(m_selected_bg_id) ? find_background(m_selected_bg_id)->name : "Lee On Road");

    const std::string rows[6] = {
        "Editing Team: " + std::to_string(team + 1),
        "Formation: " + format_battle_formation(cur_form, cur_ratio, 100),
        std::string("Ratio: ") + kRatioNames[std::clamp(cur_ratio, 0, 2)],
        "Defense: " + format_battle_multiplier(cur_def),
        "Arena: " + bg_label,
        "Fight!"
    };

    m_graphics.draw_rect(180, 70, 434, 340, 12, 24, 64, 215, true);
    m_graphics.draw_rect(180, 70, 434, 340, 150, 190, 255, 255, false);
    m_graphics.draw_text("BATTLE MODE SETUP", 300, 88, 255, 220, 120, 1);

    for (int i = 0; i < 6; ++i) {
        const int ry = 128 + i * 44;
        const bool sel = (i == m_battle_setup_cursor);
        m_graphics.draw_rect(210, ry, 374, 32, sel ? 45 : 24, sel ? 75 : 42, sel ? 165 : 90, 220, true);
        if (sel) m_graphics.draw_rect(210, ry, 374, 32, 255, 215, 0, 255, false);
        m_graphics.draw_text(rows[i], 226, ry + 11, sel ? 255 : 200, sel ? 255 : 220, sel ? 180 : 255, 1);
    }
}

// -----------------------------------------------------------------------------
// Deliverable 3: Network Game Host / Connect IP Lobby (0x00402b60..0x004031d0)
// -----------------------------------------------------------------------------
void app_t::enter_net_lobby() {
    network_manager_t::initialize_subsystem();
    m_net_local_ip = network_manager_t::detect_local_ip();
    net_lobby_input_ctor(&m_net_lobby_input);
    m_net_lobby_input.text[0] = '\0';
    m_net_session = net_session_state_t{};
    for (int p = 0; p < 4; ++p) {
        std::strncpy(m_net_session.local_player_names[p], m_control_cfg.players[p].name, 11);
        m_net_session.local_player_names[p][11] = '\0';
    }
    std::strncpy(m_net_session.local_player_tag, m_control_cfg.players[0].name, 4);
    m_net_session.local_player_tag[4] = '\0';
    m_net_lobby_state = net_lobby_state_t::MENU;
    m_net_lobby_cursor = 0;
    m_net_status_msg.clear();
    change_scene(scene_t::NET_LOBBY);
}

bool app_t::net_lobby_start_host(uint16_t port) {
    network_manager_t::initialize_subsystem();
    m_net_session.net_role = 2;
    if (!m_owned_net_mgr.start_host(port)) {
        m_net_lobby_state = net_lobby_state_t::ERROR;
        m_net_status_msg = "Failed to bind host port " + std::to_string(port);
        return false;
    }
    m_net_lobby_state = net_lobby_state_t::HOST_WAITING;
    m_net_status_msg = "Waiting for opponent on " + m_net_local_ip + ":" + std::to_string(port);
    return true;
}

bool app_t::net_lobby_poll_host_accept() {
    if (m_net_lobby_state != net_lobby_state_t::HOST_WAITING) {
        return false;
    }
    if (!m_owned_net_mgr.handle_socket_event(LF2_FD_ACCEPT, m_net_session)) {
        return false;
    }
    m_net_mgr = &m_owned_net_mgr;
    m_net_lobby_state = net_lobby_state_t::CONNECTED;
    m_net_status_msg = "Connected!";
    change_scene(scene_t::MODE_SELECT);
    return true;
}

bool app_t::net_lobby_connect_client(const std::string& ip, uint16_t port) {
    network_manager_t::initialize_subsystem();
    m_net_lobby_state = net_lobby_state_t::CLIENT_CONNECTING;
    if (!m_owned_net_mgr.connect_to_host(ip, port)) {
        m_net_lobby_state = net_lobby_state_t::ERROR;
        m_net_status_msg = "Unable to connect to " + ip;
        return false;
    }

    auto recv_exact = [&](char* dst, int len, int timeout_ms) -> bool {
        int total = 0;
        const auto start = std::chrono::steady_clock::now();
        while (total < len) {
            int r = m_owned_net_mgr.receive_raw(dst + total, len - total);
            if (r > 0) {
                total += r;
            } else {
                const auto elapsed = std::chrono::duration_cast<std::chrono::milliseconds>(
                    std::chrono::steady_clock::now() - start).count();
                if (elapsed > timeout_ms) return false;
                SDL_Delay(2);
            }
        }
        return true;
    };

    char h14[LF2_HANDSHAKE_LEN]{};
    if (!recv_exact(h14, static_cast<int>(LF2_HANDSHAKE_LEN), 3000) ||
        std::memcmp(h14, "u can connect", 13) != 0) {
        m_owned_net_mgr.disconnect();
        m_net_lobby_state = net_lobby_state_t::ERROR;
        m_net_status_msg = "Handshake failed";
        return false;
    }

    net_handshake_77_t client_pkt = network_manager_t::build_host_handshake_77(m_net_session);
    std::memcpy(client_pkt.slot_mask, "00001111", 8);
    if (!m_owned_net_mgr.send_slots_77(client_pkt)) {
        m_owned_net_mgr.disconnect();
        m_net_lobby_state = net_lobby_state_t::ERROR;
        m_net_status_msg = "Failed sending slots";
        return false;
    }

    net_handshake_77_t host_pkt{};
    if (!recv_exact(reinterpret_cast<char*>(&host_pkt), static_cast<int>(LF2_HANDSHAKE_77_LEN), 3000)) {
        m_owned_net_mgr.disconnect();
        m_net_lobby_state = net_lobby_state_t::ERROR;
        m_net_status_msg = "Failed receiving host slots";
        return false;
    }

    net_prng_seed_packet_t seed_pkt{};
    if (!recv_exact(reinterpret_cast<char*>(&seed_pkt), static_cast<int>(LF2_PRNG_SEED_LEN), 3000)) {
        m_owned_net_mgr.disconnect();
        m_net_lobby_state = net_lobby_state_t::ERROR;
        m_net_status_msg = "Failed receiving PRNG table";
        return false;
    }

    lf2_random_load_table(seed_pkt.seed_table, 0, 0);
    m_net_session.net_role = 1;
    network_manager_t::apply_client_handshake_77(m_net_session, host_pkt);
    m_net_mgr = &m_owned_net_mgr;
    m_net_lobby_state = net_lobby_state_t::CONNECTED;
    m_net_status_msg = "Connected!";
    change_scene(scene_t::MODE_SELECT);
    return true;
}

void app_t::net_lobby_cancel_and_exit() {
    m_owned_net_mgr.close_and_exit(&m_net_session);
    m_net_mgr = nullptr;
    m_net_lobby_state = net_lobby_state_t::MENU;
    change_scene(scene_t::TITLE);
}

void app_t::update_net_lobby() {
    if (m_net_lobby_state == net_lobby_state_t::HOST_WAITING) {
        if (net_lobby_poll_host_accept()) {
            return;
        }
        if (is_key_just_pressed(VK_LF2_ESCAPE)) {
            net_lobby_cancel_and_exit();
        }
        return;
    }

    if (m_net_lobby_state == net_lobby_state_t::CLIENT_IP_INPUT) {
        if (m_net_lobby_input.active == 0) {
            net_lobby_connect_client(m_net_lobby_input.text);
            return;
        }
        if (is_key_just_pressed(VK_LF2_ESCAPE)) {
            m_net_lobby_state = net_lobby_state_t::MENU;
            play_ui_sound(SOUND_CANCEL);
        }
        return;
    }

    const menu_input_triggers_t trig = poll_menu_input();
    if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
        m_net_lobby_cursor = (m_net_lobby_cursor + 2) % 3;
        play_ui_sound(SOUND_OK);
    } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
        m_net_lobby_cursor = (m_net_lobby_cursor + 1) % 3;
        play_ui_sound(SOUND_OK);
    }

    int hovered = -1;
    if (m_mouse_x >= 230 && m_mouse_x <= 564) {
        for (int i = 0; i < 3; ++i) {
            const int ry = 210 + i * 48;
            if (m_mouse_y >= ry && m_mouse_y <= ry + 34) {
                hovered = i;
                m_net_lobby_cursor = i;
                break;
            }
        }
    }

    const bool clicked = (hovered >= 0 && is_mouse_lbutton_just_pressed());
    if (clicked || trig.attack) {
        if (m_net_lobby_cursor == 0) {
            net_lobby_start_host();
        } else if (m_net_lobby_cursor == 1) {
            net_lobby_input_ctor(&m_net_lobby_input);
            m_net_lobby_input.text[0] = '\0';
            m_net_lobby_input.active = 1;
            m_net_lobby_state = net_lobby_state_t::CLIENT_IP_INPUT;
        } else {
            net_lobby_cancel_and_exit();
        }
        return;
    }

    if (trig.defend || is_key_just_pressed(VK_LF2_ESCAPE)) {
        net_lobby_cancel_and_exit();
    }
}

void app_t::render_net_lobby() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 18, 37, 101, 255, true);
    m_graphics.draw_rect(170, 90, 454, 340, 12, 24, 64, 235, true);
    m_graphics.draw_rect(170, 90, 454, 340, 150, 190, 255, 255, false);
    m_graphics.draw_text("NETWORK GAME LOBBY", 295, 118, 255, 220, 120, 1);
    m_graphics.draw_text("Your IP: " + m_net_local_ip, 220, 160, 180, 230, 255, 1);

    if (m_net_lobby_state == net_lobby_state_t::CLIENT_IP_INPUT) {
        m_graphics.draw_text("Enter Host IP:", 220, 220, 255, 255, 255, 1);
        m_graphics.draw_rect(220, 248, 354, 32, 30, 50, 110, 255, true);
        m_graphics.draw_rect(220, 248, 354, 32, 255, 215, 0, 255, false);
        std::string txt = m_net_lobby_input.text;
        if (m_net_lobby_input.active) txt += "_";
        m_graphics.draw_text(txt, 232, 259, 255, 255, 255, 1);
    } else if (m_net_lobby_state == net_lobby_state_t::HOST_WAITING) {
        m_graphics.draw_text(m_net_status_msg, 220, 240, 255, 255, 180, 1);
        m_graphics.draw_text("Press ESC to cancel", 300, 300, 180, 200, 235, 1);
    } else {
        static const char* kItems[3] = { "Host Game", "Connect to Opponent", "Back" };
        for (int i = 0; i < 3; ++i) {
            const int ry = 210 + i * 48;
            const bool sel = (i == m_net_lobby_cursor);
            m_graphics.draw_rect(230, ry, 334, 34, sel ? 45 : 24, sel ? 75 : 42, sel ? 165 : 90, 230, true);
            if (sel) m_graphics.draw_rect(230, ry, 334, 34, 255, 215, 0, 255, false);
            m_graphics.draw_text(kItems[i], 255, ry + 12, sel ? 255 : 200, sel ? 255 : 220, sel ? 180 : 255, 1);
        }
        if (!m_net_status_msg.empty()) {
            m_graphics.draw_text(m_net_status_msg, 220, 385, 255, 140, 140, 1);
        }
    }
}

// -----------------------------------------------------------------------------
// Deliverable 4: Replay Browser & Playback State Restoration (0x0043dfa0)
// -----------------------------------------------------------------------------
void app_t::refresh_replay_list() {
    m_replay_files.clear();
    std::error_code ec;
    if (!std::filesystem::exists(m_replay_dir, ec)) {
        return;
    }
    for (const auto& entry : std::filesystem::directory_iterator(m_replay_dir, ec)) {
        if (!entry.is_regular_file(ec)) continue;
        std::string ext = entry.path().extension().string();
        std::transform(ext.begin(), ext.end(), ext.begin(), [](unsigned char c) {
            return static_cast<char>(std::tolower(c));
        });
        if (ext == ".lfr") {
            m_replay_files.push_back(entry.path().filename().string());
        }
    }
    std::sort(m_replay_files.begin(), m_replay_files.end(), std::greater<std::string>());
    if (m_replay_cursor >= static_cast<int32_t>(m_replay_files.size())) {
        m_replay_cursor = 0;
        m_replay_scroll = 0;
    }
}

void app_t::enter_replay_browser() {
    refresh_replay_list();
    m_replay_cursor = 0;
    m_replay_scroll = 0;
    change_scene(scene_t::REPLAY_BROWSER);
}

bool app_t::start_replay_playback(const std::string& filepath) {
    if (!m_manifest_loaded && m_loaded_file_count == 0 && std::filesystem::exists("data/data.txt")) {
        load_game_manifest("data/data.txt", "data/stage.dat", false);
    }
    if (!m_replay_player.open_replay(filepath)) {
        return false;
    }

    // Backup user config before overriding with replay state (0x0043dfa0 / 0x0043df00)
    m_replay_backup = replay_backup_state_t{};
    m_replay_backup.active = true;
    m_replay_backup.difficulty = m_difficulty;
    m_replay_backup.unlock_chars = (m_cheat_lf2net == 'd') ? 1 : 0;
    m_replay_backup.unlock_fkeys = (m_cheat_herofighter == 'd') ? 1 : 0;
    for (int p = 0; p < 4; ++p) {
        m_replay_backup.player_names[static_cast<size_t>(p)] = m_control_cfg.players[p].name;
    }
    m_replay_backup.profile_name = m_control_cfg.profile_name;
    m_replay_backup.profile_info = m_control_cfg.profile_info;
    m_replay_backup.profile_email = m_control_cfg.profile_email;

    std::memset(&m_world, 0, sizeof(m_world));
    std::memset(m_fighters, 0, sizeof(m_fighters));
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        object_init(&m_fighters[i]);
        m_world.objects[i] = &m_fighters[i];
    }
    for (uint32_t i = 0; i < MAX_FILES; ++i) {
        m_world.files[i] = m_loaded_files[i];
    }

    if (m_replay_player.get_format() == replay_format_t::AUTHENTIC_V2_RAW) {
        replay_unpacked_state_t st{};
        if (!replay_unpack_initial_state(m_replay_player.get_raw_block(), st)) {
            m_replay_player.close();
            m_replay_backup.active = false;
            return false;
        }
        m_difficulty = st.difficulty;
        m_selected_mode = static_cast<game_mode_t>(std::clamp(st.game_mode, 0, 5));
        m_cheat_lf2net = (st.unlock_chars != 0) ? 'd' : 'u';
        m_cheat_herofighter = (st.unlock_fkeys != 0) ? 'd' : 'u';
        m_selected_bg_id = st.bg_id;
        if (st.bg_id == 99) {
            m_background = m_default_arena_bg;
            m_stage_loaded = true;
        } else if (st.bg_id >= 0 && st.bg_id < static_cast<int32_t>(m_backgrounds.size())) {
            m_background = m_backgrounds[static_cast<size_t>(st.bg_id)];
            m_stage_loaded = true;
        } else if (const background_t* bg = find_background(st.bg_id)) {
            m_background = *bg;
            m_stage_loaded = true;
        } else {
            m_background = m_default_arena_bg;
            m_stage_loaded = true;
        }
        m_camera.set_stage_width(m_background.width);

        for (int p = 0; p < 4; ++p) {
            std::strncpy(m_control_cfg.players[p].name, st.player_names[static_cast<size_t>(p)].c_str(), 15);
            m_control_cfg.players[p].name[15] = '\0';
        }
        m_replay_author = st.author_name;
        m_replay_info = st.info_text;
        static const std::array<int32_t, 11> kUnitIds = { 30, 31, 33, 34, 39, 32, 35, 36, 37, 122, 123 };
        m_battle_hud_ctx.slot_count = 11;
        m_battle_hud_ctx.unit_ids = kUnitIds;
        m_battle_hud_ctx.team1_kills_or_deaths = 0;
        m_battle_hud_ctx.team2_kills_or_deaths = 0;
        m_battle_hud_ctx.battle_over = 0;
        m_battle_hud_ctx.reserve_counts = st.troop_reserve;
        m_battle_hud_ctx.active_caps = st.troop_cap;
        lf2_random_load_table(st.prng_table_3001,
                              0,
                              static_cast<uint32_t>(std::max(0, st.prng_index)));
        set_spawn_hero_bag(st.stage_random_fighters.data(), st.stage_random_extra);
        m_input_phase = st.stage_seed;

        for (int slot = 0; slot < 18; ++slot) {
            const auto& rs = st.slots[slot];
            if (rs.exists == 0) continue;
            object_t* obj = m_world.objects[slot];
            object_init(obj);
            obj->file = find_loaded_file(static_cast<uint32_t>(rs.char_id));
            if (obj->file) obj->weapon_hp = obj->file->weapon_hp;
            obj->team = static_cast<uint32_t>(rs.team);
            obj->blink_time = rs.blink_time;
            obj->x = rs.x; obj->y = rs.y; obj->z = rs.z;
            obj->x_position = static_cast<double>(rs.x);
            obj->y_position = static_cast<double>(rs.y);
            obj->z_position = static_cast<double>(rs.z);
            obj->mp = rs.mp;
            obj->owner = static_cast<uint32_t>(rs.owner);
            obj->max_hp = rs.max_hp;
            obj->dark_hp = rs.max_hp;
            obj->hp = rs.max_hp;
            obj->transformed_to_id = rs.transformed_to_id;
            obj->player_index = rs.player_index;
            obj->armor_multiplier = rs.armor_multiplier;
            m_world.is_object_exists[slot] = 1;
        }
    }

    m_has_playback_replay = true;
    m_replay_checksum_failed = false;
    m_replay_desync_frame = -1;
    m_replay_expected_hp = 0;
    m_replay_actual_hp = 0;
    m_replay_hp_checks_passed = 0;
    m_replay_hp_checks_failed = 0;
    m_battle_elapsed = 0;
    m_round_counter = 0;
    m_counter_12 = 0;
    m_counter_3 = 0;
    m_shake = 0;
    m_unlimited_mp = false;
    m_fast_forward = false;
    m_fkey_state = 0;
    m_f6_uses = 0;
    m_f7_uses = 0;
    m_f8_uses = 0;
    m_f9_uses = 0;
    m_camera.x = 0;
    m_camera_vx = 0;
    m_stage_camera_bound = 0;
    m_stage_player_x_bound = 0;
    m_stage_go_indicator = false;
    m_stage_banner_timer = 0;
    m_stage_clear_timer = 0;
    m_stage_clear_state = 0;
    m_stage_curtain_step = 0;
    m_curtain_active = false;
    if (m_replay_player.get_format() == replay_format_t::AUTHENTIC_V2_RAW &&
        m_selected_mode == MODE_STAGE) {
        replay_unpacked_state_t st_stage{};
        if (replay_unpack_initial_state(m_replay_player.get_raw_block(), st_stage)) {
            m_is_survival_stage = (st_stage.stage_number / 10 == 5);
            m_stage_banner_timer = 70;
            m_stage_mgr.prepare_battle_status(
                static_cast<uint32_t>(std::max(0, st_stage.stage_number)),
                m_difficulty,
                m_background.width,
                m_background.zboundary_min,
                m_background.zboundary_max);
        }
    }
    m_battle_paused = false;
    m_pause_state = 0;
    m_pause_req = 0;
    m_pause_next = 0;
    m_hud_visible = true;
    m_in_battle = true;
    change_scene(scene_t::BATTLE);
    return true;
}

void app_t::update_replay_browser() {
    const menu_input_triggers_t trig = poll_menu_input();
    const int count = static_cast<int>(m_replay_files.size());
    constexpr int kVisibleRows = 10;

    if (count > 0) {
        if (trig.up || is_any_player_key_just_pressed(ctrl_action_t::UP)) {
            m_replay_cursor = (m_replay_cursor + count - 1) % count;
            if (m_replay_cursor < m_replay_scroll) {
                m_replay_scroll = m_replay_cursor;
            } else if (m_replay_cursor >= m_replay_scroll + kVisibleRows) {
                m_replay_scroll = std::max(0, m_replay_cursor - kVisibleRows + 1);
            }
            play_ui_sound(SOUND_OK);
        } else if (trig.down || is_any_player_key_just_pressed(ctrl_action_t::DOWN)) {
            m_replay_cursor = (m_replay_cursor + 1) % count;
            if (m_replay_cursor < m_replay_scroll) {
                m_replay_scroll = m_replay_cursor;
            } else if (m_replay_cursor >= m_replay_scroll + kVisibleRows) {
                m_replay_scroll = std::max(0, m_replay_cursor - kVisibleRows + 1);
            }
            play_ui_sound(SOUND_OK);
        }

        int hovered_idx = -1;
        if (m_mouse_x >= 140 && m_mouse_x <= 654) {
            const int visible = std::min(count - m_replay_scroll, kVisibleRows);
            for (int row = 0; row < visible; ++row) {
                const int ry = 120 + row * 34;
                if (m_mouse_y >= ry && m_mouse_y <= ry + 28) {
                    hovered_idx = m_replay_scroll + row;
                    m_replay_cursor = hovered_idx;
                    break;
                }
            }
        }
        const bool clicked = (hovered_idx >= 0 && is_mouse_lbutton_just_pressed());
        if (clicked || trig.attack) {
            const std::filesystem::path full_path = std::filesystem::path(m_replay_dir) / m_replay_files[static_cast<size_t>(m_replay_cursor)];
            if (start_replay_playback(full_path.string())) {
                play_ui_sound(SOUND_PASS);
            }
            return;
        }
    }

    if (trig.defend || is_key_just_pressed(VK_LF2_ESCAPE)) {
        play_ui_sound(SOUND_CANCEL);
        change_scene(scene_t::MODE_SELECT);
    }
}

void app_t::render_replay_browser() {
    m_graphics.draw_rect(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, 18, 37, 101, 255, true);
    m_graphics.draw_rect(120, 60, 554, 420, 12, 24, 64, 235, true);
    m_graphics.draw_rect(120, 60, 554, 420, 150, 190, 255, 255, false);
    m_graphics.draw_text("PLAYBACK RECORDING BROWSER", 265, 82, 255, 220, 120, 1);

    constexpr int kVisibleRows = 10;
    if (m_replay_files.empty()) {
        m_graphics.draw_text("No .lfr recordings found in " + m_replay_dir, 205, 240, 200, 220, 255, 1);
    } else {
        const int count = static_cast<int>(m_replay_files.size());
        const int visible = std::min(count - m_replay_scroll, kVisibleRows);
        for (int row = 0; row < visible; ++row) {
            const int idx = m_replay_scroll + row;
            const int ry = 120 + row * 34;
            const bool sel = (idx == m_replay_cursor);
            m_graphics.draw_rect(140, ry, 514, 28, sel ? 45 : 24, sel ? 75 : 42, sel ? 165 : 90, 220, true);
            if (sel) m_graphics.draw_rect(140, ry, 514, 28, 255, 215, 0, 255, false);
            m_graphics.draw_text(m_replay_files[static_cast<size_t>(idx)], 154, ry + 10, sel ? 255 : 200, sel ? 255 : 220, sel ? 180 : 255, 1);
        }
        if (count > kVisibleRows) {
            const std::string page = std::to_string(m_replay_cursor + 1) + "/" + std::to_string(count);
            m_graphics.draw_text(page, 600, 82, 180, 210, 240, 1);
        }
    }
    m_graphics.draw_text("Enter / Click to play   ESC to go back", 230, 452, 180, 210, 240, 1);
}

// -----------------------------------------------------------------------------
// Headless Differential .lfr Replay Verifier (--verify-replay)
// -----------------------------------------------------------------------------
static void fnv1a_mix_bytes(uint64_t& h, const void* data, size_t n) {
    const auto* bytes = static_cast<const uint8_t*>(data);
    for (size_t i = 0; i < n; ++i) {
        h ^= static_cast<uint64_t>(bytes[i]);
        h *= 1099511628211ULL;
    }
}

static std::string json_escape_string(const std::string& s) {
    std::string out;
    out.reserve(s.size() + 8);
    for (char c : s) {
        switch (c) {
        case '\\': out += "\\\\"; break;
        case '"':  out += "\\\""; break;
        case '\n': out += "\\n";  break;
        case '\r': out += "\\r";  break;
        case '\t': out += "\\t";  break;
        default:   out.push_back(c); break;
        }
    }
    return out;
}

uint64_t app_t::compute_world_state_digest() const {
    uint64_t h = 14695981039346656037ULL;
    const uint32_t prng_idx = lf2_random_get_index();
    fnv1a_mix_bytes(h, &prng_idx, sizeof(prng_idx));
    for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
        if (!m_world.is_object_exists[i] || !m_world.objects[i]) continue;
        const object_t* o = m_world.objects[i];
        fnv1a_mix_bytes(h, &i, sizeof(i));
        fnv1a_mix_bytes(h, &o->x, sizeof(o->x));
        fnv1a_mix_bytes(h, &o->y, sizeof(o->y));
        fnv1a_mix_bytes(h, &o->z, sizeof(o->z));
        fnv1a_mix_bytes(h, &o->x_velocity, sizeof(o->x_velocity));
        fnv1a_mix_bytes(h, &o->y_velocity, sizeof(o->y_velocity));
        fnv1a_mix_bytes(h, &o->z_velocity, sizeof(o->z_velocity));
        fnv1a_mix_bytes(h, &o->hp, sizeof(o->hp));
        fnv1a_mix_bytes(h, &o->dark_hp, sizeof(o->dark_hp));
        fnv1a_mix_bytes(h, &o->mp, sizeof(o->mp));
        fnv1a_mix_bytes(h, &o->frame_id1, sizeof(o->frame_id1));
    }
    return h;
}

bool app_t::verify_replay_file(const std::string& filepath,
                               const replay_verify_options_t& opts,
                               replay_verify_report_t& out_report) {
    out_report = replay_verify_report_t{};
    out_report.replay_path = filepath;

    if (!start_replay_playback(filepath)) {
        out_report.error_reason = "Failed to open or unpack replay file";
        return false;
    }

    const uint32_t total_frames = static_cast<uint32_t>(m_replay_player.get_header().total_frames);
    out_report.game_mode = static_cast<int32_t>(m_selected_mode);
    out_report.difficulty = m_difficulty;
    out_report.bg_id = m_selected_bg_id;
    out_report.total_frames = total_frames;

    uint32_t target_frames = 300;
    if (opts.max_frames > 0) {
        target_frames = (total_frames > 0) ? std::min(opts.max_frames, total_frames) : opts.max_frames;
    } else if (total_frames > 0) {
        target_frames = total_frames;
    }

    uint64_t rolling_digest = 14695981039346656037ULL;
    for (uint32_t f = 0; f < target_frames; ++f) {
        if (!m_has_playback_replay || !m_replay_player.is_open()) {
            break;
        }
        step_battle_frame();

        const uint64_t frame_digest = compute_world_state_digest();
        uint32_t active_objs = 0;
        for (uint32_t i = 0; i < MAX_OBJECTS; ++i) {
            if (m_world.is_object_exists[i] && m_world.objects[i]) {
                active_objs++;
            }
        }
        fnv1a_mix_bytes(rolling_digest, &frame_digest, sizeof(frame_digest));

        if (opts.record_frame_digests) {
            replay_frame_digest_t fd{};
            fd.frame = f;
            fd.prng_index = lf2_random_get_index();
            fd.active_hp_sum = compute_active_hp_sum(m_world);
            fd.active_objects = active_objs;
            fd.digest = frame_digest;
            out_report.frame_digests.push_back(fd);
        }

        out_report.frames_executed = f + 1;
        out_report.hp_checks_passed = m_replay_hp_checks_passed;
        out_report.hp_checks_failed = m_replay_hp_checks_failed;

        if (m_replay_checksum_failed) {
            out_report.ok = false;
            out_report.first_desync_frame = m_replay_desync_frame;
            out_report.expected_hp_sum = m_replay_expected_hp;
            out_report.actual_hp_sum = m_replay_actual_hp;
            out_report.error_reason = "HP checksum mismatch at 150-frame interval";
            out_report.final_state_digest = rolling_digest;
            return false;
        }
    }

    out_report.final_state_digest = rolling_digest;
    out_report.hp_checks_passed = m_replay_hp_checks_passed;
    out_report.hp_checks_failed = m_replay_hp_checks_failed;

    if (m_replay_player.is_open()) {
        m_replay_player.close();
    }
    m_has_playback_replay = false;
    m_in_battle = false;
    out_report.ok = true;
    return true;
}

bool write_replay_verify_json(const std::string& json_path, const replay_verify_report_t& report) {
    std::filesystem::path jp(json_path);
    if (jp.has_parent_path()) {
        std::error_code ec;
        std::filesystem::create_directories(jp.parent_path(), ec);
    }
    std::ofstream out(json_path, std::ios::binary);
    if (!out.is_open()) {
        return false;
    }

    char digest_buf[32];
    std::snprintf(digest_buf, sizeof(digest_buf), "0x%016llx",
                  static_cast<unsigned long long>(report.final_state_digest));

    out << "{\n"
        << "  \"ok\": " << (report.ok ? "true" : "false") << ",\n"
        << "  \"replay_path\": \"" << json_escape_string(report.replay_path) << "\",\n"
        << "  \"error_reason\": \"" << json_escape_string(report.error_reason) << "\",\n"
        << "  \"game_mode\": " << report.game_mode << ",\n"
        << "  \"difficulty\": " << report.difficulty << ",\n"
        << "  \"bg_id\": " << report.bg_id << ",\n"
        << "  \"total_frames\": " << report.total_frames << ",\n"
        << "  \"frames_executed\": " << report.frames_executed << ",\n"
        << "  \"hp_checks_passed\": " << report.hp_checks_passed << ",\n"
        << "  \"hp_checks_failed\": " << report.hp_checks_failed << ",\n"
        << "  \"first_desync_frame\": " << report.first_desync_frame << ",\n"
        << "  \"expected_hp_sum\": " << report.expected_hp_sum << ",\n"
        << "  \"actual_hp_sum\": " << report.actual_hp_sum << ",\n"
        << "  \"final_state_digest\": \"" << digest_buf << "\",\n"
        << "  \"frame_digests_total\": " << report.frame_digests.size() << ",\n"
        << "  \"frame_digests\": [\n";

    const size_t n = report.frame_digests.size();
    const bool sample = (n > 512);
    bool first = true;
    for (size_t i = 0; i < n; ++i) {
        const auto& fd = report.frame_digests[i];
        const bool keep = !sample || (i == 0) || (i + 1 == n) ||
                          ((fd.frame % AUTHENTIC_LFR_HP_INTERVAL) == 0) ||
                          (static_cast<int32_t>(fd.frame) == report.first_desync_frame);
        if (!keep) continue;
        char fbuf[32];
        std::snprintf(fbuf, sizeof(fbuf), "0x%016llx",
                      static_cast<unsigned long long>(fd.digest));
        if (!first) out << ",\n";
        first = false;
        out << "    {\"frame\": " << fd.frame
            << ", \"prng_index\": " << fd.prng_index
            << ", \"active_hp_sum\": " << fd.active_hp_sum
            << ", \"active_objects\": " << fd.active_objects
            << ", \"digest\": \"" << fbuf << "\"}";
    }
    out << "\n  ]\n}\n";
    return out.good();
}

} // namespace lf2
