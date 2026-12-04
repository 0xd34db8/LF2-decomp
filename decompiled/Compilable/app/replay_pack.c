#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Initial Replay State Packer (mirrors 0x0043dfa0 replay_unpack in replay_cipher.c)
 * Extracted from LF2 v1.9c / v2.0a (0x0043d2c0).
 */

// FUNCTION: LF2 0x0043d2c0
void FUN_0043d2c0(int game_mode, const uint8_t *is_object_exists, object_t *const *objects)
{
    FUN_0043d280(&DAT_004588a8);
    uint8_t *buf = (uint8_t *)calloc(1, 0x630e18);
    DAT_004588a8 = buf;
    if (!buf) return;

    int32_t *u32 = (int32_t *)buf;
    DAT_00450b8c = 0;
    DAT_00450b80 = 1;

    u32[0] = DAT_00450c30;
    u32[1] = DAT_00450b94;
    u32[2] = DAT_00458428;
    u32[3] = DAT_0045842c;
    u32[0x52] = game_mode;

    /* 8 player names (+0x14C = 8 * 11 bytes) */
    for (int offset = 0; offset < 0x58; offset += 0x0b) {
        const char *src = DAT_0044fcc0 + offset;
        char *dst = (char *)(buf + 0x14c + offset);
        int k = 0;
        do {
            dst[k] = src[k];
        } while (src[k++] != '\0' && (offset + k) < 0x58);
    }

    /* Profile Author, Info & Password/Header strings (+0x630BC0, +0x630C24, +0x630DB4) */
    for (int i = 0; i < 100; ++i) {
        buf[0x630bc0 + i] = (uint8_t)DAT_0044fd18[i];
        if (DAT_0044fd18[i] == '\0') break;
    }
    for (int i = 0; i < 400; ++i) {
        buf[0x630c24 + i] = (uint8_t)DAT_0044f900[i];
        if (DAT_0044f900[i] == '\0') break;
    }
    for (int i = 0; i < 100; ++i) {
        buf[0x630db4 + i] = (uint8_t)DAT_0044f890[i];
        if (DAT_0044f890[i] == '\0') break;
    }

    u32[0x69] = DAT_0044d024;

    /* Pack initial 18 entity slots (+0x1A8 .. +0x54F) */
    if (is_object_exists != NULL && objects != NULL) {
        for (int slot = 0; slot < 18; ++slot) {
            size_t base_off = 0x238 + (size_t)slot * 4;
            object_t *obj = objects[slot];
            *(int32_t *)(buf + base_off) = (int32_t)is_object_exists[slot];
            if (obj == NULL) continue;

            *(int32_t *)(buf + base_off - 0x90) = obj->team;
            *(int32_t *)(buf + base_off - 0x48) = obj->file ? (int32_t)obj->file->id : 0;
            *(int32_t *)(buf + base_off + 0x48) = obj->blink_time;
            *(int32_t *)(buf + base_off + 0x90) = obj->x;
            *(int32_t *)(buf + base_off + 0xd8) = obj->y;
            *(int32_t *)(buf + base_off + 0x120) = obj->z;
            *(int32_t *)(buf + base_off + 0x168) = obj->mp;
            *(int32_t *)(buf + base_off + 0x1b0) = obj->owner;
            *(int32_t *)(buf + base_off + 0x1f8) = obj->max_hp;
            *(int32_t *)(buf + base_off + 0x240) = obj->transformed_to_id;
            *(int32_t *)(buf + base_off + 0x288) = obj->player_index;
            *(int32_t *)(buf + base_off + 0x2d0) = obj->armor_multiplier;
        }
    }

    /* Current BGM path (+0x550 = 0x154 * 4) */
    for (int i = 0; i < 260; ++i) {
        buf[0x550 + i] = (uint8_t)DAT_0044eed0[i];
        if (DAT_0044eed0[i] == '\0') break;
    }

    u32[0x1d1] = DAT_0044f620;
    u32[0x1d2] = DAT_0044d03c;

    /* Pack 4x22 battle troop tables (+0x74C..+0x8AB) */
    const int *d5f8 = &DAT_0044d5f8;
    const int *d650 = &DAT_0044d650;
    const int *d6a8 = &DAT_0044d6a8;
    const int *d700 = &DAT_0044d700;
    for (int k = 0; k < 22; ++k) {
        u32[0x1d3 + k] = d5f8[k];
        u32[0x1e9 + k] = d650[k];
        u32[0x1ff + k] = d6a8[k];
        u32[0x215 + k] = d700[k];
    }

    /* PRNG index (+0x8C4 = 0x231*4) & 3001-byte table (+0x8C8) */
    u32[0x231] = DAT_00450bcc;
    memcpy(buf + 0x8c8, DAT_0044ff90, 3001);

    /* Stage random fighters (+0x1488..+0x14B4) */
    const int *d324 = &DAT_0044d324;
    for (int k = 0; k < 10; ++k) {
        u32[0x522 + k] = d324[k];
    }
    u32[0x52c] = DAT_0044d34c;
    u32[0x52d] = DAT_00450b90;

    DAT_00450c34 = 0;
    DAT_00450bd0 = 0;
    DAT_00450bd4 = 0;
    DAT_00450bd8 = 0;
}
