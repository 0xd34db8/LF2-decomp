#include "graphics/display.h"

namespace lf2 {

display_context_t::~display_context_t() {
    destroy_window();
}

// VERIFIED: LF2 0x00401000
bool display_context_t::startup(int width, int height, bool fullscreen) {
    if (SDL_InitSubSystem(SDL_INIT_VIDEO) != 0) {
        return false;
    }
    m_width = (width > 0) ? width : DISPLAY_DEFAULT_WIDTH;
    m_height = (height > 0) ? height : DISPLAY_DEFAULT_HEIGHT;
    m_fullscreen = fullscreen;
    m_video_initialized = true;
    return true;
}

// VERIFIED: LF2 0x00401090
bool display_context_t::create_flip_renderer(uint32_t back_buffer_count) {
    if (!m_window) {
        return false;
    }
    release_renderer();

    uint32_t flags = SDL_RENDERER_ACCELERATED;
    if (back_buffer_count >= 2) {
        flags |= SDL_RENDERER_PRESENTVSYNC;
    }

    m_renderer = SDL_CreateRenderer(m_window, -1, flags);
    if (!m_renderer) {
        return false;
    }

    SDL_RenderSetLogicalSize(m_renderer, m_width, m_height);
    m_back_buffer_count = back_buffer_count;
    m_using_software = false;
    m_surface_lost = false;
    return true;
}

// VERIFIED: LF2 0x00401110
bool display_context_t::create_software_renderer() {
    if (!m_window) {
        return false;
    }
    release_renderer();

    m_renderer = SDL_CreateRenderer(m_window, -1, SDL_RENDERER_SOFTWARE);
    if (!m_renderer) {
        return false;
    }

    SDL_RenderSetLogicalSize(m_renderer, m_width, m_height);
    m_back_buffer_count = 1;
    m_using_software = true;
    m_surface_lost = false;
    return true;
}

// VERIFIED: LF2 0x004011d0
bool display_context_t::init_windowed_viewport(bool show_window) {
    if (!m_window) {
        return false;
    }
    if (!create_software_renderer()) {
        return false;
    }

    SDL_RenderSetLogicalSize(m_renderer, m_width, m_height);
    SDL_RenderSetClipRect(m_renderer, nullptr);
    if (show_window) {
        SDL_ShowWindow(m_window);
    }
    return true;
}

// VERIFIED: LF2 0x00401300
bool display_context_t::configure_fullscreen_renderer() {
    if (!m_window) {
        return false;
    }
    if (create_flip_renderer(2)) {
        return true;
    }
    if (create_flip_renderer(1)) {
        return true;
    }
    return create_software_renderer();
}

// VERIFIED: LF2 0x00401a80
void display_context_t::release_renderer() {
    if (m_renderer) {
        SDL_DestroyRenderer(m_renderer);
        m_renderer = nullptr;
    }
    m_back_buffer_count = 0;
    m_using_software = false;
}

// VERIFIED: LF2 0x00401ae0
void display_context_t::destroy_window() {
    release_renderer();
    if (m_window) {
        SDL_DestroyWindow(m_window);
        m_window = nullptr;
    }
}

// VERIFIED: LF2 0x00401b00
SDL_Window* display_context_t::create_window_windowed(bool hidden) {
    destroy_window();
    const uint32_t flags = hidden ? SDL_WINDOW_HIDDEN : SDL_WINDOW_SHOWN;
    m_window = SDL_CreateWindow(
        DISPLAY_DEFAULT_TITLE,
        SDL_WINDOWPOS_CENTERED,
        SDL_WINDOWPOS_CENTERED,
        m_width,
        m_height,
        flags
    );
    return m_window;
}

// VERIFIED: LF2 0x00401bf0
SDL_Window* display_context_t::create_window_fullscreen(bool hidden) {
    destroy_window();
    const uint32_t flags = (hidden ? SDL_WINDOW_HIDDEN : SDL_WINDOW_SHOWN) | SDL_WINDOW_FULLSCREEN;
    m_window = SDL_CreateWindow(
        DISPLAY_DEFAULT_TITLE,
        SDL_WINDOWPOS_CENTERED,
        SDL_WINDOWPOS_CENTERED,
        m_width,
        m_height,
        flags
    );
    return m_window;
}

// VERIFIED: LF2 0x0043bdd0
bool display_context_t::create_window_and_device(bool fullscreen, int* out_present_mode, bool hidden) {
    if (!startup(m_width, m_height, fullscreen)) {
        return false;
    }

    SDL_Window* win = fullscreen ? create_window_fullscreen(hidden)
                                 : create_window_windowed(hidden);
    if (!win) {
        destroy_window();
        return false;
    }

    if (!fullscreen) {
        if (!init_windowed_viewport(!hidden)) {
            destroy_window();
            return false;
        }
        if (out_present_mode) {
            *out_present_mode = 3; // Windowed blit presentation
        }
        m_surface_lost = false;
        return true;
    }

    if (!configure_fullscreen_renderer()) {
        destroy_window();
        return false;
    }
    if (out_present_mode) {
        *out_present_mode = 2; // Fullscreen flip presentation
    }
    m_surface_lost = false;
    return true;
}

// VERIFIED: LF2 0x0043bec0
bool display_context_t::init_display(bool fullscreen, bool hidden) {
    return create_window_and_device(fullscreen, nullptr, hidden);
}

// VERIFIED: LF2 0x0043e860
int display_context_t::check_surfaces() const {
    if (!m_window || !m_renderer || m_surface_lost) {
        return -1;
    }
    return 0;
}

// VERIFIED: LF2 0x0043e890
bool display_context_t::restore_surfaces(bool hidden) {
    if (check_surfaces() < 0) {
        m_reinitializing = true;
        destroy_window();
        init_display(m_fullscreen, hidden);
        m_reinitializing = false;
        return (check_surfaces() == 0);
    }
    return true;
}

} // namespace lf2
