#include <iostream>
#include <cassert>
#include <iomanip>
#include "constants.h"
#include "bdy.h"
#include "itr.h"
#include "frame.h"
#include "file.h"
#include "object.h"
#include "global.h"
#include "core/random.h"
#include "core/joystick.h"
#include "core/ad_stubs.h"
#include <climits>
#include <cstdlib>
#include <cstring>

using namespace lf2;

int main() {
    std::cout << "=== Little Fighter 2 Memory Map Verification ===" << std::endl;

    std::cout << "[+] bdy_t size:    0x" << std::hex << sizeof(bdy_t) << " (" << std::dec << sizeof(bdy_t) << " bytes)" << std::endl;
    std::cout << "[+] itr_t size:    0x" << std::hex << sizeof(itr_t) << " (" << std::dec << sizeof(itr_t) << " bytes)" << std::endl;
    std::cout << "[+] opoint_t size: 0x" << std::hex << sizeof(opoint_t) << " (" << std::dec << sizeof(opoint_t) << " bytes)" << std::endl;
    std::cout << "[+] bpoint_t size: 0x" << std::hex << sizeof(bpoint_t) << " (" << std::dec << sizeof(bpoint_t) << " bytes)" << std::endl;
    std::cout << "[+] cpoint_t size: 0x" << std::hex << sizeof(cpoint_t) << " (" << std::dec << sizeof(cpoint_t) << " bytes)" << std::endl;
    std::cout << "[+] wpoint_t size: 0x" << std::hex << sizeof(wpoint_t) << " (" << std::dec << sizeof(wpoint_t) << " bytes)" << std::endl;
    std::cout << "[+] frame_t size:  0x" << std::hex << sizeof(frame_t) << " (" << std::dec << sizeof(frame_t) << " bytes)" << std::endl;
    std::cout << "[+] file_t size:   0x" << std::hex << sizeof(file_t) << " (" << std::dec << sizeof(file_t) << " bytes)" << std::endl;
    std::cout << "[+] object_t size: 0x" << std::hex << sizeof(object_t) << " (" << std::dec << sizeof(object_t) << " bytes)" << std::endl;
    std::cout << "[+] global_t size: 0x" << std::hex << sizeof(global_t) << " (" << std::dec << sizeof(global_t) << " bytes)" << std::endl;

    // Verify sizes
    assert(sizeof(bdy_t) == 0x28);
    assert(sizeof(itr_t) == 0x50);
    assert(sizeof(opoint_t) == 0x20);
    assert(sizeof(bpoint_t) == 0x0C);
    assert(sizeof(cpoint_t) == 0x44);
    assert(sizeof(wpoint_t) == 0x24);
    assert(sizeof(frame_t) == 0x178);
    assert(sizeof(file_t) == 0x25360);
    assert(sizeof(object_t) == 0x420);
    assert(sizeof(joystick_slot_t) == 0x30);
    assert(offsetof(joystick_slot_t, up) == 0x20);
    assert(offsetof(joystick_slot_t, buttons) == 0x24);
#if INTPTR_MAX == INT32_MAX
    assert(sizeof(global_t) == 0x8D8);
    assert(offsetof(global_t, files) == 0x7D4);
#endif

    // Verify critical offsets in global_t
    assert(offsetof(global_t, is_object_exists) == 0x004);
    assert(offsetof(global_t, objects) == 0x194);

    // Verify critical offsets in object_t
    assert(offsetof(object_t, x) == 0x010);
    assert(offsetof(object_t, y) == 0x014);
    assert(offsetof(object_t, z) == 0x018);
    assert(offsetof(object_t, x_velocity) == 0x040);
    assert(offsetof(object_t, y_velocity) == 0x048);
    assert(offsetof(object_t, z_velocity) == 0x050);
    assert(offsetof(object_t, x_position) == 0x058);
    assert(offsetof(object_t, y_position) == 0x060);
    assert(offsetof(object_t, z_position) == 0x068);
    assert(offsetof(object_t, facing) == 0x080);
    assert(offsetof(object_t, wait_counter) == 0x088);
    assert(offsetof(object_t, vrest_of_objects) == 0x0F0);
    assert(offsetof(object_t, injured_of_attack) == 0x280);
    assert(offsetof(object_t, itr_of_attack) == 0x2D0);
    assert(offsetof(object_t, hp) == 0x2FC);
    assert(offsetof(object_t, team) == 0x364);
    assert(offsetof(object_t, file) == 0x368);
    assert(offsetof(object_t, input_history) == 0x408);

    // Verify critical offsets in file_t
    assert(offsetof(file_t, attacking_itrs) == 0x0B0);
    assert(offsetof(file_t, attacking_itrs) + offsetof(itr_t, dvx) == 0x0C4);
    assert(offsetof(file_t, id) == 0x6F4);
    assert(offsetof(file_t, type) == 0x6F8);
    assert(offsetof(file_t, head_bmp_mgr) == 0x6FC);
    assert(offsetof(file_t, head) == 0x700);
    assert(offsetof(file_t, small_bmp_mgr) == 0x728);
    assert(offsetof(file_t, small) == 0x72C);
    assert(offsetof(file_t, bmp_mgrs) == 0x750);
    assert(offsetof(file_t, mirror_bmp_mgrs) == 0x778);
    assert(offsetof(file_t, frames) == 0x7A4);
    assert(offsetof(file_t, name) == 0x25324);

    // Test teleport logic
    std::cout << "\n[+] Testing 1:1 lifted teleport logic..." << std::endl;
    global_t game{};

    file_t char_file{};
    char_file.type = TYPE_CHARACTER;

    object_t rudolf{};
    rudolf.file = &char_file;
    rudolf.team = 1;
    rudolf.hp = 100;
    rudolf.facing = FACING_RIGHT; // Facing right (0)
    rudolf.x = 100;
    rudolf.y = 50;
    rudolf.z = 200;

    object_t enemy{};
    enemy.file = &char_file;
    enemy.team = 2; // Different team
    enemy.hp = 100;
    enemy.x = 500;
    enemy.y = 0;
    enemy.z = 220;

    game.is_object_exists[0] = 1;
    game.objects[0] = &rudolf;

    game.is_object_exists[1] = 1;
    game.objects[1] = &enemy;

    // Teleport Rudolf to enemy
    game.teleport(0, TELEPORT_TO_ENEMY);

    // Rudolf should appear at enemy.z + 1, enemy.x - 120 (since facing right), y = 0
    std::cout << "    Rudolf pos: (" << rudolf.x << ", " << rudolf.y << ", " << rudolf.z << ")" << std::endl;
    assert(rudolf.y == 0);
    assert(rudolf.z == enemy.z + 1); // 221
    assert(rudolf.x == enemy.x - 120); // 380
    assert(rudolf.x_position == 380.0);
    assert(rudolf.y_position == 0.0);
    assert(rudolf.z_position == 221.0);
    assert(rudolf.x_velocity == 0.0);
    assert(rudolf.y_velocity == 0.0);
    assert(rudolf.z_velocity == 0.0);

    // Test does_attack_success collision logic
    std::cout << "\n[+] Testing 1:1 lifted does_attack_success collision logic..." << std::endl;
    itr_t test_itr{};
    test_itr.kind = 0; // normal attack
    test_itr.x = 10;
    test_itr.y = 10;
    test_itr.w = 40;
    test_itr.h = 40;
    test_itr.zwidth = 15;
    test_itr.vrest = 5;

    bdy_t test_bdy{};
    test_bdy.kind = 0;
    test_bdy.x = 10;
    test_bdy.y = 10;
    test_bdy.w = 40;
    test_bdy.h = 40;

    char_file.frames[0].itrs_size = 1;
    char_file.frames[0].itrs = &test_itr;
    char_file.frames[0].bdys_size = 1;
    char_file.frames[0].bdys = &test_bdy;

    rudolf.frame_id4 = 0;
    rudolf.frame_id1 = 0;
    rudolf.frame_id3 = 0;
    rudolf.x = 100;
    rudolf.y = 50;
    rudolf.z = 100;
    rudolf.facing = FACING_RIGHT;
    rudolf.successful_attacks = 0;

    enemy.frame_id4 = 0;
    enemy.frame_id1 = 0;
    enemy.frame_id3 = 0;
    enemy.x = 110;
    enemy.y = 50;
    enemy.z = 102;
    enemy.facing = FACING_RIGHT;

    // Attacker and enemy overlap within zwidth (102 - 100 = 2 < 15) and 2D bounds
    game.does_attack_success(0, 1, 0);
    std::cout << "    Attacks registered: " << rudolf.successful_attacks << std::endl;
    assert(rudolf.successful_attacks == 1);
    assert(rudolf.injured_of_attack[0] == 1);
    assert(rudolf.itr_of_attack[0] == 0);

    // Test non-overlapping Z: enemy moved outside zwidth (z = 150, diff = 50 >= 15)
    rudolf.successful_attacks = 0;
    enemy.z = 150;
    game.does_attack_success(0, 1, 0);
    assert(rudolf.successful_attacks == 0);
    std::cout << "    Z-out-of-bounds correctly ignored: " << rudolf.successful_attacks << std::endl;

    // Test 0x004034E0: lf2_abs fast integer absolute value (including INT32_MIN two's-complement wrap)
    std::cout << "\n[+] Testing 1:1 lifted lf2_abs (0x004034e0)..." << std::endl;
    assert(lf2_abs(0) == 0);
    assert(lf2_abs(1) == 1);
    assert(lf2_abs(-1) == 1);
    assert(lf2_abs(794) == 794);
    assert(lf2_abs(-794) == 794);
    assert(lf2_abs(INT32_MAX) == INT32_MAX);
    assert(lf2_abs(INT32_MIN) == INT32_MIN);

    // Test 0x00422AC0: lf2_random_reseed circular 3,000-byte PRNG table reseed
    std::cout << "[+] Testing 1:1 lifted lf2_random_reseed (0x00422ac0)..." << std::endl;
    lf2_random_reset();
    lf2_random_set_reseed_flag(1);
    std::srand(12345);
    int expected_last = 0;
    uint8_t expected_tbl[3000];
    for (int i = 0; i < 3000; ++i) {
        expected_last = std::rand();
        expected_tbl[i] = static_cast<uint8_t>((expected_last % 0xFF) + 1);
    }
    std::srand(12345);
    int32_t reseed_ret = lf2_random_reseed();
    assert(reseed_ret == static_cast<int32_t>(expected_last / 0xFF));
    assert(lf2_random_get_reseed_flag() == 0);
    const uint8_t* active_tbl = lf2_random_active_table();
    for (int i = 0; i < 3000; ++i) {
        assert(active_tbl[i] >= 1 && active_tbl[i] <= 255);
        assert(active_tbl[i] == expected_tbl[i]);
    }
    // Verify lf2_random consumes the newly reseeded table
    int r_val = lf2_random(0, 1000);
    assert(r_val == static_cast<int>((static_cast<uint32_t>(expected_tbl[1]) + 1u) % 1000u));
    lf2_random_reset();

    // Test 0x0043BF10: joystick_init / joystick_init_slots (48-byte slots, 2-device cap, midpoint math)
    std::cout << "[+] Testing 1:1 lifted joystick_init (0x0043bf10)..." << std::endl;
    joystick_slot_t test_slots[4]{};
    for (int i = 0; i < 4; ++i) {
        test_slots[i].connected = 99;
        test_slots[i].xcenter = 777;
        test_slots[i].ycenter = 888;
        test_slots[i].up = 'd';
        test_slots[i].down = 'd';
        test_slots[i].right = 'd';
        test_slots[i].left = (i == 2) ? 0x55 : 'u';
        std::memset(test_slots[i].buttons, 0xFF, sizeof(test_slots[i].buttons));
    }
    joystick_device_caps_t fake_caps[3] = {
        {true,  0,     65535, 100,   60100},
        {true, -32768, 32767, -1000, 1000},
        {true,  0,     1024,  0,     1024}, // 3rd device must be ignored (dev < 2 cap)
    };
    joystick_init_slots(test_slots, 3, fake_caps);
    // Slot 0: connected, midpoint (0 + 65535)/2 == 32767, (100 + 60100)/2 == 30100
    assert(test_slots[0].connected == 1 && test_slots[0].joy_id == 0);
    assert(test_slots[0].xmin == 0 && test_slots[0].xmax == 65535 && test_slots[0].xcenter == 32767);
    assert(test_slots[0].ymin == 100 && test_slots[0].ymax == 60100 && test_slots[0].ycenter == 30100);
    assert(test_slots[0].up == 'u' && test_slots[0].down == 'u' && test_slots[0].right == 'u' && test_slots[0].left == 'u');
    for (int b = 0; b < 6; ++b) assert(test_slots[0].buttons[b] == 0);
    for (int b = 6; b < 12; ++b) assert(test_slots[0].buttons[b] == 0xFF); // Only first 6 button bytes zeroed per binary
    // Slot 1: connected, signed 16-bit midpoint (-32768 + 32767)/2 == 0, (-1000 + 1000)/2 == 0
    assert(test_slots[1].connected == 1 && test_slots[1].joy_id == 1);
    assert(test_slots[1].xcenter == 0 && test_slots[1].ycenter == 0);
    // Slot 2 & 3: unconnected, directional states copied from slot.left
    assert(test_slots[2].connected == 0 && test_slots[2].xcenter == 0 && test_slots[2].ycenter == 0);
    assert(test_slots[2].up == 0x55 && test_slots[2].down == 0x55 && test_slots[2].right == 0x55);
    assert(test_slots[3].connected == 0);

    // Headless SDL2 joystick_init() smoke verification
    joystick_init();
    assert(get_joystick_slots() != nullptr);
    joystick_shutdown();

    // Disabled remote ad stubs return 0 with zero network/file side effects
    assert(ad_http_download("http://www.littlefighter.com/_ad/ad.php", "http://www.lf2.net/_ad/ad.php", "unused.txt") == 0);
    assert(ad_thread_proc(nullptr) == 0);
    ad_thread_start();

    std::cout << "\n[SUCCESS] All data structures, binary alignments, and lifted logic verified 100%!" << std::endl;
    return 0;
}

