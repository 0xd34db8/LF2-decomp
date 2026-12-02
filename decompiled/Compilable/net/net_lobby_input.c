#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Virtual Addresses:
 *   - 0x004031B0: net_lobby_input_ctor (FUN_004031b0)
 *   - 0x004031D0: net_lobby_key_msg (FUN_004031d0)
 * Class / Subsystem: Network / Lobby IP Address Input Handler
 */

// FUNCTION: LF2 0x004031b0
void lf2_net_lobby_input_ctor(lf2_net_lobby_input_t *self)
{
    if (!self) {
        return;
    }
    self->active = 0;
    self->cursor = 0;
    self->key_count = 0;
}

void FUN_004031b0(lf2_net_lobby_input_t *param_1)
{
    lf2_net_lobby_input_t *target = param_1
        ? param_1
        : (in_ECX ? (lf2_net_lobby_input_t *)in_ECX : &lf2_net_lobby_input);
    lf2_net_lobby_input_ctor(target);
}

// FUNCTION: LF2 0x004031d0
void lf2_net_lobby_key_msg(lf2_net_lobby_input_t *self, int vk_code)
{
    if (!self) {
        return;
    }

    if (vk_code == 0x20) {
        self->text[self->cursor] = ' ';
    } else if (vk_code == 0xbe) {
        self->text[self->cursor] = '.';
    } else if ((uint32_t)(vk_code - 0x42) <= 0x17U ||
               (uint32_t)(vk_code - 0x30) <= 9U) {
        self->text[self->cursor] = (char)vk_code;
    } else {
        if (vk_code == 8) {
            int32_t pos = self->cursor;
            if (pos > 0) {
                self->cursor = pos - 1;
                self->text[self->cursor] = '\0';
            }
        } else if (vk_code == 0x0d) {
            self->active = 0;
        }
        return;
    }

    self->key_count += 1;
    self->cursor += 1;
    self->text[self->cursor] = '\0';
}

void FUN_004031d0(int vk_code)
{
    lf2_net_lobby_input_t *target = in_ECX
        ? (lf2_net_lobby_input_t *)in_ECX
        : &lf2_net_lobby_input;
    lf2_net_lobby_key_msg(target, vk_code);
}
