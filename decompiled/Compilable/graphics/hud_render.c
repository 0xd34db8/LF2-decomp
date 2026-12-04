#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Top HUD Panel / HP-MP Bar Renderer & Mode / Difficulty Status Overlay
 * Extracted from LF2 v1.9c / v2.0a (0x0041ae60, 0x0041b130).
 */

// FUNCTION: LF2 0x0041ae60
void FUN_0041ae60(void)
{
    global_t *global = (global_t *)in_ECX;
    if (!global) return;

    for (uint32_t panel = 0; panel < 8; ++panel) {
        int panel_y = (int)(panel >> 2) * 0x36;
        int panel_x = (int)(panel & 3) * 0xc6;
        FUN_0043f010(panel_x, panel_y, -1, 0, 0, (void *)DAT_00455608);

        int obj_idx = -1;
        int bg_sub = (int)panel + 10;
        if (global->is_object_exists[panel] != 0) {
            obj_idx = (int)panel;
            bg_sub = (int)panel;
        } else if (global->is_object_exists[panel + 10] != 0) {
            obj_idx = (int)(panel + 10);
        }

        if (obj_idx >= 0) {
            (void)bg_sub;
            object_t *obj = global->objects[obj_idx];
            FUN_0043f010(panel_x + 9, panel_y + 7, -1, 0, 0, (void *)DAT_00455608);
            if (obj != NULL && obj->hp > 0) {
                int bar_x = panel_x + 0x39;
                FUN_0043f310(0, 0x1e, (obj->dark_hp * 0x1f) / 0x7d, 10,
                             bar_x, panel_y + 0x10, (void *)DAT_00455608);
                FUN_0043f310(0, 0x14, (obj->hp * 0x1f) / 0x7d, 10,
                             bar_x, panel_y + 0x10, (void *)DAT_00455608);
                if (obj->curing_hp / 1000 == 1 || obj->heal_timer > 0) {
                    if ((DAT_00450bd0 & 1) == 0) {
                        FUN_0043f310(0, 0x28, (obj->hp * 0x1f) / 0x7d, 10,
                                     bar_x, panel_y + 0x10, (void *)DAT_00455608);
                    }
                }
                FUN_0043f310(0, 10, 0x7c, 10, bar_x, panel_y + 0x24, (void *)DAT_00455608);
                FUN_0043f310(0, 0, (obj->mp * 0x1f) / 0x7d, 10,
                             bar_x, panel_y + 0x24, (void *)DAT_00455608);
            }
            FUN_0043f010(panel_x + 5, panel_y, 0xfe, 1, 0, (void *)DAT_00455608);
        }
    }
}

// FUNCTION: LF2 0x0041b130
void FUN_0041b130(int game_mode, int show_hint)
{
    if (game_mode == 0) {
        strcpy(&DAT_00450c38, "VS mode ");
    } else if (game_mode == 1) {
        if (DAT_00450b94 / 10 == 5) {
            strcpy(&DAT_00450c38, "Survival Stage ");
        } else {
            strcpy(&DAT_00450c38, "Stage mode ");
        }
    } else if (game_mode == 2) {
        strcpy(&DAT_00450c38, "1 on 1 ");
    } else if (game_mode == 3) {
        strcpy(&DAT_00450c38, "2 on 2 ");
    } else if (game_mode == 4) {
        strcpy(&DAT_00450c38, "Battle mode ");
    }

    if (DAT_00450c30 == 0) {
        strcat(&DAT_00450c38, "(Difficult)");
    } else if (DAT_00450c30 == 1) {
        strcat(&DAT_00450c38, "(Normal)");
    } else if (DAT_00450c30 == 2) {
        strcat(&DAT_00450c38, "(Easy)");
    } else if (DAT_00450c30 == -1) {
        strcat(&DAT_00450c38, "(CRAZY!)");
    }

    int len = (int)strlen(&DAT_00450c38);
    int y = (show_hint == 0) ? 0x213 : 0x1fe;
    FUN_00423a70(&DAT_00450c38, len * -8 + 0x316, y, 0x40, 4, 0, 0);
}
