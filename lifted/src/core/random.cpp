#include "random.h"
#include "random_table.h"
#include <cstdlib>
#include <cstring>

namespace lf2 {

namespace {

// Active mutable 3,000-byte lookup table (DAT_0044ff90) initialized from RANDOM_TABLE
uint8_t s_active_table[3000];
bool s_table_initialized = false;

// LF2 static random state (original static addresses 0x450C34, 0x450BCC, and 0x450B48)
uint32_t s_random_i = 0;
uint32_t s_random_j = 0;
int32_t s_reseed_flag = 0;

void ensure_table_initialized() {
    if (!s_table_initialized) {
        std::memcpy(s_active_table, RANDOM_TABLE, sizeof(s_active_table));
        s_table_initialized = true;
    }
}

} // namespace

// VERIFIED: LF2 0x004034e0
int32_t lf2_abs(int32_t val) {
    if (val < 0) {
        return static_cast<int32_t>(0u - static_cast<uint32_t>(val));
    }
    return val;
}

// VERIFIED: LF2 0x00417170
int lf2_random([[maybe_unused]] uint32_t unused, int range) {
    ensure_table_initialized();
    if (range < 1) {
        return 0;
    }
    s_random_i = (s_random_i + 1) % 1234;
    s_random_j = (s_random_j + 1) % 3000;
    return static_cast<int>((static_cast<uint32_t>(s_active_table[s_random_j]) + s_random_i) % static_cast<uint32_t>(range));
}

// VERIFIED: LF2 0x00422ac0
int32_t lf2_random_reseed() {
    ensure_table_initialized();
    int last_rand = 0;
    for (int idx = 0; idx < 3000; ++idx) {
        last_rand = std::rand();
        s_active_table[idx] = static_cast<uint8_t>((last_rand % 0xFF) + 1);
    }
    s_reseed_flag = 0;
    return static_cast<int32_t>(last_rand / 0xFF);
}

void lf2_random_reset() {
    std::memcpy(s_active_table, RANDOM_TABLE, sizeof(s_active_table));
    s_table_initialized = true;
    s_random_i = 0;
    s_random_j = 0;
    s_reseed_flag = 0;
}

const uint8_t* lf2_random_active_table() {
    ensure_table_initialized();
    return s_active_table;
}

void lf2_random_load_table(const uint8_t* table_3000, uint32_t idx_i, uint32_t idx_j) {
    if (!table_3000) return;
    std::memcpy(s_active_table, table_3000, sizeof(s_active_table));
    s_table_initialized = true;
    s_random_i = idx_i % 1234;
    s_random_j = idx_j % 3000;
}

uint32_t lf2_random_get_index() {
    return s_random_j;
}

int32_t lf2_random_get_reseed_flag() {
    return s_reseed_flag;
}

void lf2_random_set_reseed_flag(int32_t flag) {
    s_reseed_flag = flag;
}

} // namespace lf2

