#pragma once

#include <algorithm>
#include <cstdint>
#include <string>
#include <vector>
#include <memory>
#include <SDL.h>
#include "constants.h"
#include "global.h"
#include "renderer.h"
#include "background.h"
#include "entity.h"
#include "dat_loader.h"
#include "data/data_txt.h"
#include "graphics/frame_debugger.h"
#include "menu.h"
#include "audio/audio.h"
#include "app/hud_overlays.h"
#include "app/stage.h"
#include "app/tournament.h"
#include "app/battle.h"
#include "app/survival.h"
#include "core/replay.h"
#include "net/network.h"

namespace lf2 {

// Window and timing parameters authentic to lf2.exe
constexpr int WINDOW_WIDTH = 794;           // DAT_0044d78c in binary
constexpr int WINDOW_HEIGHT = 550;          // DAT_0044d790 in binary
constexpr const char* WINDOW_TITLE = "Little Fighter 2"; // 0x00447620 in binary
constexpr const char* WINDOW_CLASS_NAME = "Marti";       // 0x00447634 in binary

// Authentic timing constants from func_0043cf40 (WinMain)
constexpr uint32_t TICK_STEP_MENU_MS = 3;         // 3 ms tick step in menu / loading (DAT_0044d02c == 0)
constexpr uint32_t TICK_STEP_BATTLE_MS = 33;      // 0x21 (33 ms) fixed step in battle (~30.3 FPS)
constexpr uint32_t MAX_ACCUMULATOR_LAG_MS = 100;  // 100 ms spiral-of-death clamp
constexpr uint32_t MAX_SLEEP_CHUNK_MS = 5;        // 5 ms CPU yield chunking
constexpr uint32_t FRAME_COUNTER_MODULO = 60;     // 0x3C ticks modulo counter (DAT_00458580)

// Virtual Key Code constants matching Win32 legacy LF2 expectations
enum VirtualKey : uint8_t {
    VK_LF2_BACKSPACE   = 0x08,
    VK_LF2_TAB         = 0x09,
    VK_LF2_RETURN      = 0x0D,
    VK_LF2_SHIFT       = 0x10,
    VK_LF2_CONTROL     = 0x11,
    VK_LF2_MENU        = 0x12, // Alt
    VK_LF2_PAUSE       = 0x13,
    VK_LF2_CAPSLOCK    = 0x14,
    VK_LF2_ESCAPE      = 0x1B,
    VK_LF2_SPACE       = 0x20,
    VK_LF2_PAGEUP      = 0x21,
    VK_LF2_PAGEDOWN    = 0x22,
    VK_LF2_END         = 0x23,
    VK_LF2_HOME        = 0x24,
    VK_LF2_LEFT        = 0x25,
    VK_LF2_UP          = 0x26,
    VK_LF2_RIGHT       = 0x27,
    VK_LF2_DOWN        = 0x28,
    VK_LF2_INSERT      = 0x2D,
    VK_LF2_DELETE      = 0x2E,
    VK_LF2_NUMPAD0     = 0x60,
    VK_LF2_NUMPAD1     = 0x61,
    VK_LF2_NUMPAD2     = 0x62,
    VK_LF2_NUMPAD3     = 0x63,
    VK_LF2_NUMPAD4     = 0x64,
    VK_LF2_NUMPAD5     = 0x65,
    VK_LF2_NUMPAD6     = 0x66,
    VK_LF2_NUMPAD7     = 0x67,
    VK_LF2_NUMPAD8     = 0x68,
    VK_LF2_NUMPAD9     = 0x69,
    VK_LF2_MULTIPLY    = 0x6A,
    VK_LF2_ADD         = 0x6B, // Numpad + (Player 1 Defend)
    VK_LF2_SEPARATOR   = 0x6C,
    VK_LF2_SUBTRACT    = 0x6D,
    VK_LF2_DECIMAL     = 0x6E,
    VK_LF2_DIVIDE      = 0x6F,
    VK_LF2_F1          = 0x70,
    VK_LF2_F2          = 0x71,
    VK_LF2_F3          = 0x72,
    VK_LF2_F4          = 0x73,
    VK_LF2_F5          = 0x74,
    VK_LF2_F6          = 0x75,
    VK_LF2_F7          = 0x76,
    VK_LF2_F8          = 0x77,
    VK_LF2_F9          = 0x78,
    VK_LF2_F10         = 0x79,
    VK_LF2_F11         = 0x7A,
    VK_LF2_F12         = 0x7B,
    VK_LF2_OEM_1       = 0xBA, // ;:
    VK_LF2_OEM_PLUS    = 0xBB, // =+
    VK_LF2_OEM_COMMA   = 0xBC, // ,< (Player 4 Down)
    VK_LF2_OEM_MINUS   = 0xBD, // -_
    VK_LF2_OEM_PERIOD  = 0xBE, // .> (Player 4 Defend / '.' cheat key)
    VK_LF2_OEM_2       = 0xBF, // /?
    VK_LF2_OEM_3       = 0xC0, // `~ (Player 2 Defend)
    VK_LF2_OEM_4       = 0xDB, // [{
    VK_LF2_OEM_5       = 0xDC, // \|
    VK_LF2_OEM_6       = 0xDD, // ]}
    VK_LF2_OEM_7       = 0xDE  // '"
};

// Player action keys mapping indices inside control.txt (0x00419a60 & 0x00423480)
enum class ctrl_action_t : int {
    UP      = 1,
    DOWN    = 2,
    LEFT    = 3,
    RIGHT   = 4,
    ATTACK  = 5,
    JUMP    = 6,
    DEFEND  = 7
};

// Authentic UI sound buffer indices (offset to 700+ above item sounds 0..399 & fixed sounds 600..679)
enum ui_sound_id_t : uint32_t {
    SOUND_JOIN   = 700, // data\m_join.wav
    SOUND_OK     = 701, // data\m_ok.wav
    SOUND_CANCEL = 702, // data\m_cancel.wav
    SOUND_PASS   = 703, // data\m_pass.wav
    SOUND_END    = 704  // data\m_end.wav
};

struct player_control_t {
    int device = 0; // 0 = Keyboard, >0 = Joystick
    int keys[11] = {0};
    char name[16] = {0};
};

struct app_control_config_t {
    player_control_t players[4];
    int demo_mode = 0;
    int replay_mode = 0;
    char profile_name[64] = "<No name>";
    char profile_email[64] = "<No email>";
    char profile_info[64] = "<No info>";

    void init_defaults();
    bool load_from_file(const std::string& path);
    bool save_to_file(const std::string& path) const;
};

enum class scene_t : uint32_t {
    TITLE          = 0,
    MODE_SELECT    = 1,
    CHAR_SELECT    = 2,
    LOADING        = 3,
    BATTLE         = 4,
    OPTIONS        = 5,
    TOURNAMENT     = 6,
    BATTLE_SETUP   = 7,
    NET_LOBBY      = 8,
    REPLAY_BROWSER = 9
};

enum class net_lobby_state_t : int32_t {
    MENU              = 0,
    HOST_WAITING      = 1,
    CLIENT_IP_INPUT   = 2,
    CLIENT_CONNECTING = 3,
    CONNECTED         = 4,
    ERROR             = 5
};

class options_ui_t;

struct char_slot_ui_t {
    bool     joined = false;
    bool     is_ready = false;
    bool     is_human = true;
    int      roster_idx = 1; // Default Davis
    uint32_t team = 1;       // Team 1..4
    int      countdown = 5;  // 5..1 countdown when ready
    uint32_t countdown_timer = 0; // timer ticks for countdown
};

// Rising-edge menu navigation triggers matching 0x00431b70 (DAT_004513a4..DAT_004513bc)
struct menu_input_triggers_t {
    bool up = false;
    bool down = false;
    bool right = false;
    bool left = false;
    bool attack = false;
    bool jump = false;
    bool defend = false;
};

// Character-select sub-phases (0x00429730)
enum class char_select_phase_t : int32_t {
    PLAYERS       = 0,
    CPU_COUNT     = 1,
    MATCH_OPTIONS = 2
};

// Headless differential replay verification report types (--verify-replay)
struct replay_frame_digest_t {
    uint32_t frame{0};
    uint32_t prng_index{0};
    int32_t  active_hp_sum{0};
    uint32_t active_objects{0};
    uint64_t digest{0};
};

struct replay_verify_options_t {
    uint32_t max_frames{0};            // 0 = use replay total_frames (or 300 fallback)
    bool     record_frame_digests{true};
};

struct replay_verify_report_t {
    bool        ok{false};
    std::string error_reason;
    std::string replay_path;
    int32_t     game_mode{0};
    int32_t     difficulty{0};
    int32_t     bg_id{0};
    uint32_t    total_frames{0};
    uint32_t    frames_executed{0};
    uint32_t    hp_checks_passed{0};
    uint32_t    hp_checks_failed{0};
    int32_t     first_desync_frame{-1};
    int32_t     expected_hp_sum{0};
    int32_t     actual_hp_sum{0};
    uint64_t    final_state_digest{0};
    std::vector<replay_frame_digest_t> frame_digests;
};

bool write_replay_verify_json(const std::string& json_path, const replay_verify_report_t& report);

// Application lifecycle and window/platform wrapper
class app_t {
public:
    app_t();
    ~app_t();

    // Application Lifecycle
    bool init(int width = WINDOW_WIDTH, int height = WINDOW_HEIGHT, bool fullscreen = false, bool test_mode = false);
    void run();
    void shutdown();

    // Event & Message Handling (Translates SDL2 events into authentic LF2 state tables)
    void process_events();

    // Game Loop Execution Steps
    void update();
    void render();

    // Scene management
    void change_scene(scene_t next_scene);
    scene_t get_scene() const { return m_scene; }

    // Keyboard & Input Queries
    bool is_key_down(uint8_t vk) const { return m_key_states[vk] == 'd'; }
    bool is_key_up(uint8_t vk) const { return m_key_states[vk] == 'u'; }
    uint8_t get_key_state(uint8_t vk) const { return m_key_states[vk]; }
    bool is_key_just_pressed(uint8_t vk) const {
        return m_key_states[vk] == 'd' && m_prev_key_states[vk] == 'u';
    }

    // Player-Specific Input Queries matching control.txt (0x00419a60 & 0x00423480)
    bool is_player_key_down(int player_idx, ctrl_action_t action) const;
    bool is_player_key_just_pressed(int player_idx, ctrl_action_t action) const;
    bool is_any_player_key_just_pressed(ctrl_action_t action) const;

    // UI Sound Trigger Hook matching 0x0043cf40 & 0x00401a30
    void play_ui_sound(uint32_t sound_id);

    // Control Configuration Access
    const app_control_config_t& get_control_config() const { return m_control_cfg; }
    void set_control_config(const app_control_config_t& cfg) { m_control_cfg = cfg; }
    options_ui_t* get_options_ui();

    // Cheat Code State Queries
    bool is_lf2net_unlocked() const { return m_cheat_lf2net == 'd'; }
    bool is_herofighter_unlocked() const { return m_cheat_herofighter == 'd'; }
    bool is_dev_mode_enabled() const { return m_cheat_dev_mode == 1; }

    // Timing & Mode Controls
    void set_in_battle(bool in_battle) { m_in_battle = in_battle; }
    bool is_in_battle() const { return m_in_battle; }
    void toggle_fullscreen();

    // Access to global game state
    global_t& get_world() { return m_world; }
    const global_t& get_world() const { return m_world; }
    file_t** get_loaded_files() { return m_loaded_files; }
    file_t* find_loaded_file(uint32_t file_id) const;
    object_t* get_fighters() { return m_fighters; }

    // Master data.txt manifest & arena management (0x004122F0)
    bool load_game_manifest(const std::string& manifest_path = "data/data.txt",
                            const std::string& stage_dat_path = "data/stage.dat",
                            bool drive_progress_ui = false);
    bool is_manifest_loaded() const { return m_manifest_loaded; }
    uint32_t get_loaded_file_count() const { return m_loaded_file_count; }
    const std::vector<background_t>& get_backgrounds() const { return m_backgrounds; }
    const background_t* find_background(int32_t bg_id) const;
    const background_t& get_default_arena_bg() const { return m_default_arena_bg; }
    int32_t get_data_crc() const { return m_data_crc; }
    stage_manager_t& get_stage_manager() { return m_stage_mgr; }
    const stage_manager_t& get_stage_manager() const { return m_stage_mgr; }
    void set_selected_bg_id(int32_t bg_id) { m_selected_bg_id = bg_id; }
    int32_t get_selected_bg_id() const { return m_selected_bg_id; }
    void set_slot_config(int idx, bool joined, bool is_human, int roster_idx, uint32_t team);

    // Headless Battle Frame Loop & 0x0041BC90 State Accessors (for tests & simulation)
    void step_battle_frame();
    void set_selected_mode(game_mode_t mode) { m_selected_mode = mode; }
    game_mode_t get_selected_mode() const { return m_selected_mode; }
    void set_key_state(uint8_t vk, uint8_t state) { m_key_states[vk] = state; }
    void set_cheat_flags(bool lf2net, bool herofighter) {
        m_cheat_lf2net = lf2net ? 'd' : 'u';
        m_cheat_herofighter = herofighter ? 'd' : 'u';
    }
    void set_network_manager(network_manager_t* mgr) { m_net_mgr = mgr; }
    replay_recorder_t& get_replay_recorder() { return m_replay_recorder; }
    replay_player_t& get_replay_player() { return m_replay_player; }
    uint64_t compute_world_state_digest() const;
    bool verify_replay_file(const std::string& filepath,
                            const replay_verify_options_t& opts,
                            replay_verify_report_t& out_report);

    bool is_battle_paused() const { return m_battle_paused; }
    bool is_fast_forward() const { return m_fast_forward; }
    bool is_unlimited_mp() const { return m_unlimited_mp; }
    int32_t get_fkey_lock_state() const { return m_fkey_state; }
    int32_t get_input_phase() const { return m_input_phase; }
    int32_t get_round_counter() const { return m_round_counter; }
    void set_round_counter(int32_t val) { m_round_counter = val; }
    uint32_t get_battle_elapsed() const { return m_battle_elapsed; }
    int32_t get_counter_12() const { return m_counter_12; }
    int32_t get_counter_3() const { return m_counter_3; }
    bool is_hud_visible() const { return m_hud_visible; }
    int32_t get_f6_uses() const { return m_f6_uses; }
    int32_t get_f7_uses() const { return m_f7_uses; }
    int32_t get_f8_uses() const { return m_f8_uses; }
    int32_t get_f9_uses() const { return m_f9_uses; }
    SyncResult get_last_net_sync() const { return m_last_net_sync; }

    // Graphics, Camera & Background pipeline access
    renderer_t& get_graphics() { return m_graphics; }
    const renderer_t& get_graphics() const { return m_graphics; }
    camera_t& get_camera() { return m_camera; }
    const camera_t& get_camera() const { return m_camera; }
    background_t& get_background() { return m_background; }
    const background_t& get_background() const { return m_background; }
    void set_stage_loaded(bool loaded) { m_stage_loaded = loaded; }
    bool is_stage_loaded() const { return m_stage_loaded; }

    // Mouse coordinates and buttons
    int16_t get_mouse_x() const { return m_mouse_x; }
    int16_t get_mouse_y() const { return m_mouse_y; }
    bool is_mouse_lbutton() const { return m_mouse_lbutton != 0; }
    bool is_mouse_rbutton() const { return m_mouse_rbutton != 0; }
    bool is_mouse_lbutton_just_pressed() const { return m_mouse_lbutton != 0 && m_prev_mouse_lbutton == 0; }
    void set_mouse_state(int16_t x, int16_t y, bool lbtn, bool rbtn = false) {
        m_mouse_x = x;
        m_mouse_y = y;
        m_mouse_lbutton = lbtn ? 1 : 0;
        m_mouse_rbutton = rbtn ? 1 : 0;
    }

    // Menu input/reset primitives (0x00431b70, 0x00431c70) & cursor/state accessors
    void reset_input();
    menu_input_triggers_t poll_menu_input();
    const menu_input_triggers_t& get_menu_triggers() const { return m_menu_triggers; }
    int32_t get_title_cursor() const { return m_title_cursor; }
    int32_t get_mode_cursor() const { return m_mode_cursor; }

    // Character-select card grid geometry, roster gating, arena/difficulty & stage selectors (0x00429730)
    static void get_charmenu_card_pos(int slot_idx, int32_t& out_x, int32_t& out_y);
    static std::string format_charmenu_replay_path(int mode, int stage);
    static bool is_roster_entry_selectable(uint32_t char_id, bool lf2net_unlocked);
    static const char* get_difficulty_name(int32_t diff);
    int step_roster_index(int current_idx, int delta) const;
    char_select_phase_t get_char_select_phase() const { return m_char_phase; }
    int32_t get_selected_stage_choice() const { return m_selected_stage_choice; }
    void set_selected_stage_choice(int32_t choice) { m_selected_stage_choice = std::clamp(choice, 0, 5); }
    int32_t get_match_opt_cursor() const { return m_match_opt_cursor; }
    std::vector<int32_t> get_selectable_bg_ids() const;
    void cycle_difficulty(int32_t delta);
    void cycle_arena_or_stage(int32_t delta);
    const char_slot_ui_t& get_slot(int idx) const { return m_slots[std::clamp(idx, 0, 7)]; }
    void start_demo_battle();

    // Stage bounds, camera (0x0041b5d0), Survival & curtain (0x00437220) accessors
    void apply_camera_and_stage_bounds();
    int32_t get_stage_camera_bound() const { return m_stage_camera_bound; }
    int32_t get_stage_player_x_bound() const { return m_stage_player_x_bound; }
    bool is_stage_go_indicator_active() const { return m_stage_go_indicator; }
    bool is_survival_stage() const { return m_is_survival_stage; }
    bool is_curtain_active() const { return m_curtain_active; }
    survival_manager_t& get_survival_manager() { return m_survival_mgr; }
    const survival_manager_t& get_survival_manager() const { return m_survival_mgr; }

    // 1on1 / 2on2 Tournament scene flow (0x00432ab0, 0x00434ab0)
    void enter_tournament_scene(game_mode_t mode);
    bool step_tournament_next_match();
    tournament_manager_t& get_tournament_manager() { return m_tournament_mgr; }
    const tournament_manager_t& get_tournament_manager() const { return m_tournament_mgr; }
    const tournament_match_t& get_active_tournament_match() const { return m_tournament_match; }
    bool has_active_tournament_match() const { return m_tournament_has_active_match; }

    // Battle Mode army setup & live reserve spawner (0x00438b40, 0x0043a860)
    void enter_battle_setup();
    void apply_battle_setup_preset(int team_idx, int formation, int ratio_mode, int defense);
    void adjust_battle_unit_count(int team_idx, int unit_slot, int delta);
    battle_hud_context_t& get_battle_hud_context() { return m_battle_hud_ctx; }
    const battle_hud_result_t& get_last_battle_hud() const { return m_last_battle_hud; }

    // Network Host/Connect IP lobby scene (0x00402b60..0x004031d0)
    void enter_net_lobby();
    bool net_lobby_start_host(uint16_t port = LF2_DEFAULT_PORT);
    bool net_lobby_poll_host_accept();
    bool net_lobby_connect_client(const std::string& ip, uint16_t port = LF2_DEFAULT_PORT);
    void net_lobby_cancel_and_exit();
    net_lobby_state_t get_net_lobby_state() const { return m_net_lobby_state; }
    const std::string& get_net_local_ip() const { return m_net_local_ip; }
    net_lobby_input_t& get_net_lobby_input() { return m_net_lobby_input; }
    const net_session_state_t& get_net_session() const { return m_net_session; }
    network_manager_t& get_owned_network_manager() { return m_owned_net_mgr; }
    const std::string& get_net_status_msg() const { return m_net_status_msg; }

    // Replay Browser & full-block auto-recording/playback (0x0043d2c0, 0x0043dfa0, 0x0041b390)
    void enter_replay_browser();
    void refresh_replay_list();
    const std::vector<std::string>& get_replay_files() const { return m_replay_files; }
    void set_replay_dir(const std::string& dir) { m_replay_dir = dir; }
    const std::string& get_replay_dir() const { return m_replay_dir; }
    int32_t get_replay_cursor() const { return m_replay_cursor; }
    int32_t get_replay_scroll() const { return m_replay_scroll; }
    bool start_replay_playback(const std::string& filepath);
    const std::string& get_replay_author() const { return m_replay_author; }
    const std::string& get_replay_info() const { return m_replay_info; }

    // Test/keyboard forwarding helper
    void send_vk_down(uint8_t vk) { on_key_down(vk); }
    void send_vk_up(uint8_t vk) { on_key_up(vk); }

    // Frame statistics
    uint32_t get_frame_counter() const { return m_frame_counter; }
    uint64_t get_total_ticks() const { return m_total_ticks; }
    void request_quit() { m_running = false; }

    // Battle scene visibility helpers (0x0041a5a0), notifications (0x004028a0) & dev frame debugger (0x004151d0)
    static bool is_entity_visible(int32_t blink_time);
    static bool is_shadow_visible(const object_t* obj);
    void render_recording_notify();
    void trigger_recording_notify(int32_t state, const std::string& filename = "");
    int32_t get_recording_notify_state() const { return m_rec_notify_state; }
    int32_t get_recording_notify_timer() const { return m_rec_notify_timer; }
    const std::string& get_last_notify_text() const { return m_last_notify_text; }
    uint32_t get_last_notify_bgr() const { return m_last_notify_bgr; }
    int32_t get_volume_level() const { return m_volume_level; }
    int32_t get_volume_display_timer() const { return m_volume_display_timer; }
    void set_frame_debugger_active(bool active) { m_frame_debugger_active = active; }
    bool is_frame_debugger_active() const { return m_frame_debugger_active; }
    frame_debugger_state_t& get_frame_debugger_state() { return m_frame_dbg_state; }
    void set_difficulty(int32_t diff) { m_difficulty = diff; }
    int32_t get_difficulty() const { return m_difficulty; }

private:
    void on_key_down(uint8_t vk, bool is_repeat = false);
    void on_key_up(uint8_t vk);
    void restore_replay_backup();
    uint8_t sdl_key_to_vk(SDL_Keycode key, SDL_Scancode scancode);

    // Scene lifecycle updates and renders
    void update_title();
    void render_title();

    void update_mode_select();
    void render_mode_select();

    void update_char_select();
    void render_char_select();

    void update_loading();
    void render_loading();

    void update_battle();
    void render_battle();

    void update_tournament();
    void render_tournament();

    void update_battle_setup();
    void render_battle_setup();

    void update_net_lobby();
    void render_net_lobby();

    void update_replay_browser();
    void render_replay_browser();

    void start_battle();
    void return_to_menu();

private:
    // SDL2 Windowing & Rendering handles
    SDL_Window*     m_window;
    SDL_Renderer*   m_renderer;

    // Window dimensions and states
    int             m_width;
    int             m_height;
    bool            m_fullscreen;
    bool            m_running;
    bool            m_in_battle;
    int32_t         m_active_state;     // 0x00451dac in binary (1 = active window, 0 = inactive)

    // Authentic LF2 256-byte keyboard state array (0x00455378 in binary)
    uint8_t         m_key_states[256];
    uint8_t         m_prev_key_states[256];

    // Mouse states (0x004546f0, 0x00453cdc, 0x00457580, 0x004527e4)
    int16_t         m_mouse_x;
    int16_t         m_mouse_y;
    int32_t         m_mouse_lbutton;
    int32_t         m_mouse_rbutton;
    int32_t         m_prev_mouse_lbutton{0};
    menu_input_triggers_t m_menu_triggers{};
    int32_t         m_menu_join_latch[8]{};

    // Secret Cheat Code State Trackers
    uint8_t         m_cheat_lf2net;          // 0x00455471: 'd' when unlocked
    uint8_t         m_cheat_herofighter;     // 0x00455470: 'd' when unlocked
    int32_t         m_cheat_lf2net_idx;      // 0x0045857c: progression index in "lf2.net"
    int32_t         m_cheat_herofighter_idx; // 0x00458578: progression index in "herofighter.com"
    int32_t         m_cheat_abc_idx;         // 0x004593a4: dev key sequence 'A' -> 'B' -> 'C'
    int32_t         m_cheat_dev_mode;        // 0x00450bec: dev mode unlocked flag

    // Frame pacing and timing counters (0x00458580 in binary)
    uint32_t        m_frame_counter;
    uint64_t        m_total_ticks;

    // Scene State Machine
    scene_t         m_scene{scene_t::TITLE};
    int             m_menu_bg_idx{1};
    int             m_title_cursor{0};
    int             m_mode_cursor{0};
    game_mode_t     m_selected_mode{MODE_VS};

    char_slot_ui_t  m_slots[8];
    bool            m_modal_cpu_open{false};
    int             m_cpu_count{1};
    char_select_phase_t m_char_phase{char_select_phase_t::PLAYERS};
    int32_t         m_match_opt_cursor{0};      // 0=Fight, 1=Arena/Stage, 2=Difficulty, 3=Back
    int32_t         m_selected_stage_choice{0}; // 0..4=Stage 1..5, 5=Survival Stage
    int32_t         m_arena_choice_idx{0};      // 0=Random, 1..N=loaded arenas, last=99 Lee On Road

    app_control_config_t m_control_cfg;
    std::unique_ptr<options_ui_t> m_options_ui;

    uint32_t        m_loading_timer{0};
    std::string     m_loading_filename{""};
    loading_progress_state_t m_loading_state{};

    bool            m_battle_paused{false};

    // Master Battle Loop 0x0041BC90 state machine fields
    int32_t         m_input_phase{0};           // DAT_00450b90: alternates 0 <-> 1 every tick
    int32_t         m_pause_req{0};             // DAT_0044fb60: requested pause state latched on phase 0
    int32_t         m_pause_next{0};            // DAT_0044fcb0: next pause state (F2 sets pause_req=0, pause_next=1)
    int32_t         m_pause_state{0};           // DAT_00450bfc: 0=running, 1=paused, 2=step
    int32_t         m_fkey_state{0};            // DAT_00450c28: 0=unused, 1=used, 2=locked (F3)
    bool            m_fast_forward{false};      // 1 - DAT_0044d02c (F5 speed toggle)
    bool            m_unlimited_mp{false};      // 1 - DAT_0044d034 (F6 infinite MP toggle)
    int32_t         m_sky_weapon_cmd{0};        // DAT_00450bb8: 1=F8 drop all weapons, 2=F9 destroy
    int32_t         m_recover_cmd{0};           // DAT_00450bc0: 1=F7 full recover
    int32_t         m_f6_uses{0};               // DAT_00450c18
    int32_t         m_f7_uses{0};               // DAT_00450c1c
    int32_t         m_f8_uses{0};               // DAT_00450c20
    int32_t         m_f9_uses{0};               // DAT_00450c24
    int32_t         m_shake{0};                 // DAT_00450bd8: 1 - shake
    int32_t         m_counter_12{0};            // DAT_00450bd0: (counter_12 + 1) % 12
    int32_t         m_counter_3{0};             // DAT_00450bd4: (counter_3 + 1) % 3
    int32_t         m_round_counter{0};         // DAT_00450bdc: post-round frames (80 jingle, 101 replay, 144 hold, 350 exit)
    int32_t         m_winning_team{-1};         // DAT_00450bf8
    uint32_t        m_battle_elapsed{0};        // DAT_00450bbc
    bool            m_hud_visible{true};        // DAT_0044d030 (replay F6 toggle)
    bool            m_replay_panning{false};    // DAT_00450b74
    int32_t         m_replay_cam_x{-1000};      // DAT_00450b7c
    int32_t         m_replay_cam_vx{0};         // DAT_00450b78
    bool            m_has_playback_replay{false}; // DAT_00450b84
    network_manager_t* m_net_mgr{nullptr};
    replay_recorder_t  m_replay_recorder;
    replay_player_t    m_replay_player;
    uint8_t         m_net_seq{0};               // DAT_00450bf0 (% 50)
    uint8_t         m_net_version{0x1E};        // DAT_0044d03c (v2.0 = 0x1E)
    int32_t         m_data_crc{0};              // DAT_0044f620
    SyncResult      m_last_net_sync{SyncResult::OK};

    void init_default_arena_bg();
    void free_loaded_files();
    int32_t find_free_dynamic_slot() const;
    void clear_vrest_for_slot(int32_t slot);
    void dispatch_fkey_action(uint8_t fkey_vk, replay_frame_10_t& rec_out);
    void dispatch_replay_fkey_flags(const replay_frame_10_t& rec, replay_frame_10_t& rec_out);

    // Game world container
    global_t        m_world{};

    // Graphics abstraction, Camera & Parallax Background pipeline
    renderer_t      m_graphics;
    camera_t        m_camera;
    background_t    m_background;
    bool            m_stage_loaded{false};

    // Battle objects and loaded character files
    object_t        m_fighters[MAX_OBJECTS]{};
    file_t*         m_loaded_files[MAX_FILES]{};
    uint32_t        m_num_fighters{0};
    data_txt_t      m_manifest;
    bool            m_manifest_loaded{false};
    uint32_t        m_loaded_file_count{0};
    std::vector<background_t> m_backgrounds;
    background_t    m_default_arena_bg;
    int32_t         m_selected_bg_id{4}; // Default HK Coliseum (ID 4)

    // Volume level (0..1000, step 50), HUD display timer & recording notifications (0x004028A0)
    int32_t         m_volume_level{1000};
    int32_t         m_volume_display_timer{0};
    bool            m_vol_handled_this_frame{false};
    int32_t         m_rec_notify_state{0};
    int32_t         m_rec_notify_timer{0};
    std::string     m_rec_notify_filename;
    std::string     m_last_notify_text;
    uint32_t        m_last_notify_bgr{0};
    int32_t         m_difficulty{1}; // DAT_00450c30: 1=Normal, 0=Difficult, 2=Easy, -1=CRAZY!
    bool            m_frame_debugger_active{false};
    frame_debugger_state_t m_frame_dbg_state{};

    // Stage/Survival sub-phase bounds (0x0041b5d0), overlays & curtain (0x00437220)
    int32_t         m_camera_vx{0};             // DAT_00450bc8
    int32_t         m_stage_camera_bound{0};    // DAT_00450bb0
    int32_t         m_stage_player_x_bound{0};  // DAT_00450bb4
    bool            m_stage_go_indicator{false};
    int32_t         m_stage_go_blink{0};
    int32_t         m_stage_banner_timer{0};    // DAT_00450b9c
    int32_t         m_stage_clear_timer{0};
    int32_t         m_stage_clear_state{0};     // DAT_00450ba8
    int32_t         m_stage_curtain_step{0};    // DAT_00450ba4
    bool            m_is_survival_stage{false};
    bool            m_curtain_active{false};

    // Game mode managers (0x0041C920)
    stage_manager_t             m_stage_mgr;
    battle_skirmish_simulator_t m_battle_mgr;
    survival_manager_t          m_survival_mgr;
    tournament_manager_t        m_tournament_mgr;

    // Tournament scene state (0x00432ab0, 0x00434ab0)
    int32_t                     m_tournament_cursor{0};
    tournament_match_t          m_tournament_match{};
    bool                        m_tournament_has_active_match{false};
    int32_t                     m_tournament_slot_hp[8]{500,500,500,500,500,500,500,500};

    // Battle Mode army setup & live HUD/spawner state (0x00438b40, 0x0043a860)
    battle_hud_context_t        m_battle_hud_ctx{};
    battle_hud_result_t         m_last_battle_hud{};
    bool                        m_battle_troop_death_counted[MAX_OBJECTS]{};
    int32_t                     m_battle_setup_cursor{0};
    int32_t                     m_battle_setup_team{0};
    int32_t                     m_battle_setup_unit_cursor{0};

    // Network lobby state (0x00402b60..0x004031d0)
    network_manager_t           m_owned_net_mgr;
    net_session_state_t         m_net_session{};
    net_lobby_input_t           m_net_lobby_input{};
    net_lobby_state_t           m_net_lobby_state{net_lobby_state_t::MENU};
    int32_t                     m_net_lobby_cursor{0};
    std::string                 m_net_local_ip{"127.0.0.1"};
    std::string                 m_net_status_msg;

    // Replay Browser & playback metadata (0x0043d2c0, 0x0043dfa0, 0x0041b390)
    std::string                 m_replay_dir{"recording"};
    std::vector<std::string>    m_replay_files;
    int32_t                     m_replay_cursor{0};
    int32_t                     m_replay_scroll{0};
    replay_backup_state_t       m_replay_backup{};
    std::string                 m_replay_author;
    std::string                 m_replay_info;
    bool                        m_replay_checksum_failed{false};
    int32_t                     m_replay_desync_frame{-1};
    int32_t                     m_replay_expected_hp{0};
    int32_t                     m_replay_actual_hp{0};
    uint32_t                    m_replay_hp_checks_passed{0};
    uint32_t                    m_replay_hp_checks_failed{0};
};

} // namespace lf2
