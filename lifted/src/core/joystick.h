#pragma once

#include <cstddef>
#include <cstdint>

namespace lf2 {

#pragma pack(push, 4)

// 1:1 Joystick Calibration & Button State Slot (0x00453FD0..0x0045408F, 4 slots x 48 bytes)
// Total Size: 0x30 (48 bytes)
struct joystick_slot_t {
    int32_t connected;   // 0x00
    int32_t joy_id;      // 0x04
    int32_t xmin;        // 0x08
    int32_t ymin;        // 0x0C
    int32_t xmax;        // 0x10
    int32_t ymax;        // 0x14
    int32_t xcenter;     // 0x18
    int32_t ycenter;     // 0x1C
    uint8_t up;          // 0x20
    uint8_t down;        // 0x21
    uint8_t right;       // 0x22
    uint8_t left;        // 0x23
    uint8_t buttons[12]; // 0x24 - 0x2F
};

#pragma pack(pop)

static_assert(sizeof(joystick_slot_t) == 0x30, "joystick_slot_t must be 48 bytes");
static_assert(offsetof(joystick_slot_t, connected) == 0x00, "joystick_slot_t::connected offset mismatch");
static_assert(offsetof(joystick_slot_t, joy_id) == 0x04, "joystick_slot_t::joy_id offset mismatch");
static_assert(offsetof(joystick_slot_t, xmin) == 0x08, "joystick_slot_t::xmin offset mismatch");
static_assert(offsetof(joystick_slot_t, ymin) == 0x0C, "joystick_slot_t::ymin offset mismatch");
static_assert(offsetof(joystick_slot_t, xmax) == 0x10, "joystick_slot_t::xmax offset mismatch");
static_assert(offsetof(joystick_slot_t, ymax) == 0x14, "joystick_slot_t::ymax offset mismatch");
static_assert(offsetof(joystick_slot_t, xcenter) == 0x18, "joystick_slot_t::xcenter offset mismatch");
static_assert(offsetof(joystick_slot_t, ycenter) == 0x1C, "joystick_slot_t::ycenter offset mismatch");
static_assert(offsetof(joystick_slot_t, up) == 0x20, "joystick_slot_t::up offset mismatch");
static_assert(offsetof(joystick_slot_t, down) == 0x21, "joystick_slot_t::down offset mismatch");
static_assert(offsetof(joystick_slot_t, right) == 0x22, "joystick_slot_t::right offset mismatch");
static_assert(offsetof(joystick_slot_t, left) == 0x23, "joystick_slot_t::left offset mismatch");
static_assert(offsetof(joystick_slot_t, buttons) == 0x24, "joystick_slot_t::buttons offset mismatch");

struct joystick_device_caps_t {
    bool    attached = false;
    int32_t xmin = 0;
    int32_t xmax = 65535;
    int32_t ymin = 0;
    int32_t ymax = 65535;
};

inline constexpr int32_t JOYSTICK_MAX_SLOTS = 4;
inline constexpr int32_t JOYSTICK_MAX_CAPTURED_DEVS = 2;
inline constexpr int32_t JOYSTICK_THRESHOLD = 100;
inline constexpr int32_t JOYSTICK_AXIS_DEADZONE = 8000;

// Deterministic 1:1 slot initialization & calibration logic from 0x0043BF10
void joystick_init_slots(joystick_slot_t slots[JOYSTICK_MAX_SLOTS],
                         int num_devs,
                         const joystick_device_caps_t* dev_caps);

// Apply axis, hat, and button states to a calibrated joystick slot with deadzone safety
void joystick_apply_state(joystick_slot_t& slot,
                          int32_t axis_x,
                          int32_t axis_y,
                          uint8_t hat,
                          const uint8_t* buttons,
                          int num_buttons);

// Modern SDL2 abstraction of WinMM FUN_0043bf10: resets all 4 slots and probes SDL joysticks 0..1
void joystick_init();
void joystick_poll();
void joystick_handle_device_event(uint32_t sdl_event_type);
void joystick_shutdown();
joystick_slot_t* get_joystick_slots();

} // namespace lf2
