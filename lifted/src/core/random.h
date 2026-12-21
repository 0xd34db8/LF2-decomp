#pragma once

#include <cstdint>

namespace lf2 {

// 1:1 Lift of 0x004034E0: Fast integer absolute value (x86 two's-complement NEG parity)
int32_t lf2_abs(int32_t val);

// LF2 deterministic pseudo-random generator (func_00417170)
int lf2_random(uint32_t unused, int range);

// 1:1 Lift of 0x00422AC0: Reseeds the 3,000-byte PRNG lookup table into [1..255],
// clears the pending-reseed flag (DAT_00450b48), and returns last_rand / 0xFF.
int32_t lf2_random_reseed();

// Restores the default static 3,000-byte RANDOM_TABLE and zeroes PRNG cursors for deterministic tests
void lf2_random_reset();
const uint8_t* lf2_random_active_table();
void lf2_random_load_table(const uint8_t* table_3000, uint32_t idx_i = 0, uint32_t idx_j = 0);
uint32_t lf2_random_get_index();
int32_t lf2_random_get_reseed_flag();
void lf2_random_set_reseed_flag(int32_t flag);

} // namespace lf2

