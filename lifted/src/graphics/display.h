#pragma once

#include <cstdint>
#include <SDL.h>
#include "core/constants.h"

namespace lf2 {

constexpr int DISPLAY_DEFAULT_WIDTH = 794;
constexpr int DISPLAY_DEFAULT_HEIGHT = 550;
constexpr const char* DISPLAY_DEFAULT_TITLE = "Little Fighter 2";

// SDL2 platform abstraction for the DirectDraw 6 / Win32 display lifecycle
// (0x00401000..0x00401bf0, 0x0043bec0, 0x0043e860..0x0043e890).
class display_context_t {
public:
    display_context_t() = default;
    ~display_context_t();

    display_context_t(const display_context_t&) = delete;
    display_context_t& operator=(const display_context_t&) = delete;

    // 0x00401000: Initialize SDL video subsystem & display parameters
    bool startup(int width = DISPLAY_DEFAULT_WIDTH, int height = DISPLAY_DEFAULT_HEIGHT, bool fullscreen = false);

    // 0x00401090 / 0x00401110: Accelerated flip-chain vs software offscreen backbuffer creation
    bool create_flip_renderer(uint32_t back_buffer_count = 2);
    bool create_software_renderer();

    // 0x004011d0: Windowed viewport clipper / logical size setup
    bool init_windowed_viewport(bool show_window = true);

    // 0x00401300: 3-tier fullscreen renderer configuration (2x flip -> 1x flip -> software)
    bool configure_fullscreen_renderer();

    // 0x00401a80 / 0x00401ae0: Renderer and window teardown
    void release_renderer();
    void destroy_window();

    // 0x00401b00 / 0x00401bf0: Windowed and fullscreen SDL2 window creation
    SDL_Window* create_window_windowed(bool hidden = false);
    SDL_Window* create_window_fullscreen(bool hidden = false);

    // 0x0043bdd0 / 0x0043bec0: Window & renderer initialization entry points
    bool create_window_and_device(bool fullscreen, int* out_present_mode = nullptr, bool hidden = false);
    bool init_display(bool fullscreen, bool hidden = false);

    // 0x0043e860 / 0x0043e890: Lost-surface check & recovery
    int check_surfaces() const;
    bool restore_surfaces(bool hidden = false);
    void mark_surface_lost(bool lost = true) { m_surface_lost = lost; }

    SDL_Window* get_window() const { return m_window; }
    SDL_Renderer* get_renderer() const { return m_renderer; }
    int get_width() const { return m_width; }
    int get_height() const { return m_height; }
    bool is_fullscreen() const { return m_fullscreen; }
    bool is_video_initialized() const { return m_video_initialized; }
    bool is_reinitializing() const { return m_reinitializing; }
    bool is_using_software() const { return m_using_software; }
    uint32_t get_back_buffer_count() const { return m_back_buffer_count; }

private:
    SDL_Window*   m_window{nullptr};
    SDL_Renderer* m_renderer{nullptr};
    int           m_width{DISPLAY_DEFAULT_WIDTH};
    int           m_height{DISPLAY_DEFAULT_HEIGHT};
    bool          m_fullscreen{false};
    bool          m_video_initialized{false};
    bool          m_surface_lost{false};
    bool          m_reinitializing{false};
    uint32_t      m_back_buffer_count{0};
    bool          m_using_software{false};
};

} // namespace lf2
