#include "core/joystick.h"
#include <SDL.h>
#include <algorithm>
#include <cstring>

namespace lf2 {

namespace {

joystick_slot_t s_joy_slots[JOYSTICK_MAX_SLOTS] = {
    {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, {0}},
    {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, {0}},
    {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, {0}},
    {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, {0}},
};

SDL_Joystick* s_sdl_joysticks[JOYSTICK_MAX_CAPTURED_DEVS] = {nullptr, nullptr};

void clear_slot_inputs(joystick_slot_t& slot) {
    slot.up = 0;
    slot.down = 0;
    slot.right = 0;
    slot.left = 0;
    std::memset(slot.buttons, 0, sizeof(slot.buttons));
}

} // namespace

void joystick_init_slots(joystick_slot_t slots[JOYSTICK_MAX_SLOTS],
                         int num_devs,
                         const joystick_device_caps_t* dev_caps) {
    if (!slots) return;

    // 0x0043BF10..0x0043BF48: Reset all 4 controller slots (copying slot->left into right/down/up,
    // clearing connected/xcenter/ycenter, and zeroing the first 6 button state bytes)
    for (int i = 0; i < JOYSTICK_MAX_SLOTS; ++i) {
        joystick_slot_t& slot = slots[i];
        const uint8_t left_val = slot.left;
        slot.right = left_val;
        slot.down = left_val;
        slot.up = left_val;
        slot.connected = 0;
        slot.ycenter = 0;
        slot.xcenter = 0;
        std::memset(slot.buttons, 0, 6);
    }

    if (num_devs <= 0 || !dev_caps) {
        return;
    }

    // 0x0043BF6A..0x0043BFE4: Probe at most 2 devices (dev = 0, 1) and calibrate axis midpoints
    for (int dev = 0; dev < JOYSTICK_MAX_CAPTURED_DEVS; ++dev) {
        if (dev < num_devs && dev_caps[dev].attached) {
            joystick_slot_t& slot = slots[dev];
            slot.connected = 1;
            slot.joy_id = dev;
            slot.xmin = dev_caps[dev].xmin;
            slot.xcenter = (dev_caps[dev].xmin + dev_caps[dev].xmax) / 2;
            slot.ycenter = (dev_caps[dev].ymax + dev_caps[dev].ymin) / 2;
            slot.xmax = dev_caps[dev].xmax;
            slot.ymin = dev_caps[dev].ymin;
            slot.ymax = dev_caps[dev].ymax;
        }
    }
}

// SDL2 abstraction replacing WinMM joyGetNumDevs / joyGetPosEx / joySetCapture / joyGetDevCapsA
// VERIFIED: LF2 0x0043bf10
void joystick_init() {
    joystick_shutdown();

    bool joy_ready = (SDL_WasInit(SDL_INIT_JOYSTICK) != 0);
    if (!joy_ready) {
        joy_ready = (SDL_InitSubSystem(SDL_INIT_JOYSTICK) == 0);
    }

    int num_devs = 0;
    joystick_device_caps_t caps[JOYSTICK_MAX_CAPTURED_DEVS]{};

    if (joy_ready) {
        num_devs = SDL_NumJoysticks();
        if (num_devs > 0) {
            for (int dev = 0; dev < JOYSTICK_MAX_CAPTURED_DEVS && dev < num_devs; ++dev) {
                SDL_Joystick* handle = SDL_JoystickOpen(dev);
                if (handle != nullptr) {
                    s_sdl_joysticks[dev] = handle;
                    caps[dev].attached = true;
                    // SDL2 reports signed 16-bit axes [-32768, 32767]
                    caps[dev].xmin = -32768;
                    caps[dev].xmax = 32767;
                    caps[dev].ymin = -32768;
                    caps[dev].ymax = 32767;
                }
            }
        }
    }

    joystick_init_slots(s_joy_slots, num_devs, caps);
}

void joystick_apply_state(joystick_slot_t& slot,
                          int32_t axis_x,
                          int32_t axis_y,
                          uint8_t hat,
                          const uint8_t* buttons,
                          int num_buttons) {
    if (slot.connected == 0) {
        clear_slot_inputs(slot);
        return;
    }

    const int32_t deadzone_x = (slot.xmax > slot.xmin)
        ? std::max<int32_t>(JOYSTICK_AXIS_DEADZONE, (slot.xmax - slot.xmin) / 4)
        : JOYSTICK_AXIS_DEADZONE;
    const int32_t deadzone_y = (slot.ymax > slot.ymin)
        ? std::max<int32_t>(JOYSTICK_AXIS_DEADZONE, (slot.ymax - slot.ymin) / 4)
        : JOYSTICK_AXIS_DEADZONE;

    slot.left  = (axis_x < slot.xcenter - deadzone_x || (hat & SDL_HAT_LEFT) != 0) ? 1 : 0;
    slot.right = (axis_x > slot.xcenter + deadzone_x || (hat & SDL_HAT_RIGHT) != 0) ? 1 : 0;
    slot.up    = (axis_y < slot.ycenter - deadzone_y || (hat & SDL_HAT_UP) != 0) ? 1 : 0;
    slot.down  = (axis_y > slot.ycenter + deadzone_y || (hat & SDL_HAT_DOWN) != 0) ? 1 : 0;

    std::memset(slot.buttons, 0, sizeof(slot.buttons));
    if (buttons && num_buttons > 0) {
        const int count = std::min(num_buttons, static_cast<int>(sizeof(slot.buttons)));
        for (int b = 0; b < count; ++b) {
            slot.buttons[b] = buttons[b] ? 1 : 0;
        }
    }
}

void joystick_poll() {
    if (SDL_WasInit(SDL_INIT_JOYSTICK) == 0) {
        return;
    }
    SDL_JoystickUpdate();

    for (int dev = 0; dev < JOYSTICK_MAX_CAPTURED_DEVS; ++dev) {
        SDL_Joystick* handle = s_sdl_joysticks[dev];
        joystick_slot_t& slot = s_joy_slots[dev];
        if (handle == nullptr || !SDL_JoystickGetAttached(handle)) {
            slot.connected = 0;
            clear_slot_inputs(slot);
            continue;
        }

        const int32_t axis_x = (SDL_JoystickNumAxes(handle) > 0) ? SDL_JoystickGetAxis(handle, 0) : slot.xcenter;
        const int32_t axis_y = (SDL_JoystickNumAxes(handle) > 1) ? SDL_JoystickGetAxis(handle, 1) : slot.ycenter;
        const uint8_t hat = (SDL_JoystickNumHats(handle) > 0) ? SDL_JoystickGetHat(handle, 0) : SDL_HAT_CENTERED;

        const int num_btns = std::min(SDL_JoystickNumButtons(handle), 12);
        uint8_t btns[12] = {};
        for (int b = 0; b < num_btns; ++b) {
            btns[b] = SDL_JoystickGetButton(handle, b);
        }
        joystick_apply_state(slot, axis_x, axis_y, hat, btns, num_btns);
    }
}

void joystick_handle_device_event(uint32_t sdl_event_type) {
    if (sdl_event_type != SDL_JOYDEVICEADDED && sdl_event_type != SDL_JOYDEVICEREMOVED) {
        return;
    }
    joystick_init();
    for (int i = 0; i < JOYSTICK_MAX_SLOTS; ++i) {
        if (s_joy_slots[i].connected == 0) {
            clear_slot_inputs(s_joy_slots[i]);
        }
    }
}

void joystick_shutdown() {
    for (int dev = 0; dev < JOYSTICK_MAX_CAPTURED_DEVS; ++dev) {
        if (s_sdl_joysticks[dev] != nullptr) {
            if (SDL_WasInit(SDL_INIT_JOYSTICK) != 0) {
                SDL_JoystickClose(s_sdl_joysticks[dev]);
            }
            s_sdl_joysticks[dev] = nullptr;
        }
    }
}

joystick_slot_t* get_joystick_slots() {
    return s_joy_slots;
}

} // namespace lf2
