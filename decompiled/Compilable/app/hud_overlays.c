#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Replay HUD Time/Author/Info Overlay & Battle Mode HUD / Reserve Reinforcement Spawner
 * Extracted from LF2 v1.9c / v2.0a (0x0041b390, 0x0043a860).
 */

// FUNCTION: LF2 0x0041b390
void FUN_0041b390(int game_mode, int total_frames, int cur_frame)
{
    int y = (game_mode == 4) ? 0x9b : 0x85;

    if (strcmp(DAT_0044fd18, "<No name>") != 0) {
        strcpy(&DAT_00450f60, "Author:");
        FUN_00423a70(&DAT_00450f60, 10, y, 0x40, 1, 0, 0);
        FUN_00423a70(DAT_0044fd18, 0x4b, y, 0x40, 1, 0, 0);
        y += 0x16;
    }

    if (strcmp(DAT_0044f900, "<No info>") != 0) {
        strcpy(&DAT_00450f60, "  Info:");
        FUN_00423a70(&DAT_00450f60, 10, y, 0x40, 4, 0, 0);
        FUN_00423a70(DAT_0044f900, 0x4b, y, 0x40, 4, 0, 0);
    }

    int cur_secs = (cur_frame + 15) / 30;
    if (cur_secs < 3600) {
        sprintf(DAT_00450e98, "%02d:%02d", cur_secs / 60, cur_secs % 60);
    } else {
        sprintf(DAT_00450e98, "%02d:%02d:%02d",
                cur_secs / 3600, (cur_secs % 3600) / 60, (cur_secs % 3600) % 60);
    }

    int total_secs = (total_frames + 15) / 30;
    if (total_secs < 3600) {
        sprintf(DAT_00450e30, " / %02d:%02d", total_secs / 60, total_secs % 60);
    } else {
        sprintf(DAT_00450e30, " / %02d:%02d:%02d",
                total_secs / 3600, (total_secs % 3600) / 60, (total_secs % 3600) % 60);
    }

    strcat(DAT_00450e98, DAT_00450e30);
    FUN_00423a70(DAT_00450e98, 5, 0x1fe, 0x40, 4, 0, 0);
}

static void lf2_format_battle_formation(int formation, int ratio_mode, int defense)
{
    char *dst = &DAT_00451c80;
    dst[0] = '\0';

    if (formation == 0) {
        strcpy(dst, "Zero");
    } else if (formation == 1) {
        strcpy(dst, "Balanced");
    } else if (formation == 2) {
        strcpy(dst, "Inferior");
    } else if (formation == 3) {
        strcpy(dst, "Ranged attack");
    } else if (formation == 4) {
        strcpy(dst, "Melee attack");
    } else if (formation == 5) {
        strcpy(dst, "Giant");
    } else if (formation == 6) {
        strcpy(dst, "Full");
    }

    if (formation >= 1 && formation <= 5) {
        if (ratio_mode == 0) {
            strcat(dst, "(S)");
        } else if (ratio_mode == 1) {
            strcat(dst, "(M)");
        } else if (ratio_mode == 2) {
            strcat(dst, "(L)");
        }
    }

    if (defense != 100) {
        if (formation != -1) {
            strcat(dst, "    ");
        }
        sprintf(&DAT_00451bb8, "Defense: %d.%d", defense / 100, (defense % 100) / 10);
        strcat(dst, &DAT_00451bb8);
    }
}

// FUNCTION: LF2 0x0043a860
void FUN_0043a860(void)
{
    global_t *global = (global_t *)in_ECX;
    if (!global) return;

    int active_counts[22] = {0};
    int reserve_totals[2] = {0, 0};
    int team1_men = 0;
    int team2_men = 0;
    int team1_hp = 0;
    int team2_hp = 0;

    for (int idx = 0; idx < MAX_OBJECTS; ++idx) {
        if (global->is_object_exists[idx] == 0) continue;
        object_t *obj = global->objects[idx];
        if (!obj || !obj->file) continue;

        if (obj->player_index > 0 && obj->player_index < 3 && idx > 19) {
            int team_idx = obj->player_index - 1;
            int fid = (int)obj->file->id;
            if (((uint32_t)(fid - 0x1e) < 10U && fid != 0x26) || fid == 0x7a || fid == 0x7b) {
                for (int slot = 0; slot < DAT_0044d37c; ++slot) {
                    if (DAT_0044d350_arr[slot] == fid) {
                        int cell = team_idx * DAT_0044d37c + slot;
                        if (cell >= 0 && cell < 22) {
                            active_counts[cell] += 1;
                        }
                    }
                }
            }
        }

        if (obj->file->type == TYPE_CHARACTER && obj->hp > 0) {
            if (obj->team == 1) {
                team1_men += 1;
                team1_hp += obj->hp;
            } else {
                team2_men += 1;
                team2_hp += obj->hp;
            }
        }
    }

    uint8_t *data_mgr = (uint8_t *)(uintptr_t)global->files[0];
    file_t **file_table = (file_t **)data_mgr;
    void *saved_ecx = in_ECX;

    if (DAT_0044d37c >= 0 && data_mgr != NULL) {
        int32_t bg_idx = DAT_0044d024;
        size_t bg_off = (size_t)bg_idx * 0x990;
        int32_t bg_width = *(int32_t *)(data_mgr + bg_off + 0x4d45db0);
        int32_t bg_zmin  = *(int32_t *)(data_mgr + bg_off + 0x4d45db4);
        int32_t bg_zmax  = *(int32_t *)(data_mgr + bg_off + 0x4d45db8);
        int32_t file_count = *(int32_t *)(data_mgr + 0x4d82380);

        for (int team_base = 0; team_base <= DAT_0044d37c; team_base += DAT_0044d37c) {
            int team_idx = (DAT_0044d37c > 0) ? (team_base / DAT_0044d37c) : 0;
            for (int slot = 0; slot < DAT_0044d37c; ++slot) {
                int cell = team_base + slot;
                if (cell < 0 || cell >= 22) continue;

                if (DAT_0044d6a8_arr[cell] > 0 && active_counts[cell] < DAT_0044d700_arr[cell]) {
                    int free_slot = -1;
                    for (int cand = 20; cand < MAX_OBJECTS; ++cand) {
                        if (global->is_object_exists[cand] == 0) {
                            free_slot = cand;
                            break;
                        }
                    }
                    if (free_slot >= 0) {
                        int want_id = DAT_0044d350_arr[slot];
                        for (int f = 0; f < file_count; ++f) {
                            file_t *tpl = file_table[f];
                            if (tpl != NULL && (int)tpl->id == want_id) {
                                object_t *obj = global->objects[free_slot];
                                if (!obj) break;

                                global->is_object_exists[free_slot] = 1;
                                in_ECX = obj;
                                FUN_004061d0();
                                obj->file = tpl;
                                obj->x_position = 350.0;
                                obj->weapon_hp = tpl->weapon_hp;
                                obj->y_position = 0.0;
                                obj->z_position = 300.0;

                                int rz = FUN_00417170(0x128, bg_zmax - bg_zmin);
                                obj->z = rz + bg_zmin;
                                if (team_base == 0) {
                                    obj->x = (tpl->type != TYPE_CHARACTER) ? 50 : -100;
                                } else {
                                    obj->x = (tpl->type == TYPE_CHARACTER) ? (bg_width + 100) : (bg_width - 50);
                                }
                                obj->x_position = (double)obj->x;
                                obj->z_position = (double)obj->z;

                                int hp_val = 500;
                                if (team_base == 0 && tpl->type == TYPE_CHARACTER) {
                                    obj->pic_no_gain = (want_id == 0x25) ? 0x72 : 0x8c;
                                    goto assign_troop_hp;
                                } else if (want_id == 0x24) {
                                    hp_val = 0xfa;
                                } else {
                                    if (want_id == 0x25 || want_id == 0x23 || want_id == 0x20) {
assign_troop_hp:
                                        hp_val = 200;
                                    }
                                    if (want_id == 0x27 || want_id == 0x21) hp_val = 0x96;
                                    if (want_id == 0x22) {
                                        hp_val = 100;
                                    } else {
                                        if (want_id == 0x1f || want_id == 0x1e) hp_val = 0x32;
                                        if (want_id == 0x7a) hp_val = 200;
                                    }
                                }

                                obj->mp = 500;
                                obj->dark_hp = hp_val;
                                obj->hp = hp_val;
                                obj->max_hp = hp_val;
                                obj->owner = free_slot;

                                if (tpl->type == TYPE_CHARACTER || tpl->type == TYPE_CRIMINAL) {
                                    obj->blink_time = 0x14;
                                    obj->facing = (bg_width / 2 < obj->x) ? 1 : 0;
                                    obj->team = team_idx + 1;
                                    obj->player_index = team_idx + 1;
                                    obj->y = -300;
                                    obj->y_position = (double)obj->y;
                                    obj->z_velocity = 0.0;
                                } else {
                                    obj->blink_time = 0;
                                    obj->team = 0;
                                    obj->player_index = team_idx + 1;
                                    obj->y = -300;
                                    obj->y_position = (double)obj->y;
                                }
                                DAT_0044d6a8_arr[cell] -= 1;
                                break;
                            }
                        }
                    }
                }
            }
            if (DAT_0044d37c <= 0) break;
        }
    }
    in_ECX = saved_ecx;

    int trooploop = DAT_0044d37c - 2;
    for (int t = 0; t < 2; ++t) {
        if (trooploop > 0) {
            int sum = reserve_totals[t];
            int base = t * DAT_0044d37c;
            for (int i = 0; i < trooploop && (base + i) < 22; ++i) {
                sum += DAT_0044d6a8_arr[base + i];
            }
            reserve_totals[t] = sum;
        }
    }

    DAT_00451b7c = 1;
    if (reserve_totals[0] > 0 && reserve_totals[1] > 0) {
        DAT_00451b7c = 0;
    }
    if (team1_men > 0 && team2_men > 0) {
        DAT_00451b7c = 0;
    }

    char line_buf[120];
    sprintf(line_buf, "Man: %3d     HP: %4d     Reserve: %3d     Die: %3d",
            team1_men, team1_hp, reserve_totals[0], DAT_00451b64);
    FUN_00401290((void *)DAT_00455608, line_buf, 0, 0xffb294, 10, 0x6e);

    sprintf(line_buf, "Man: %3d     HP: %4d     Reserve: %3d     Die: %3d",
            team2_men, team2_hp, reserve_totals[1], DAT_00451b68_arr[0]);
    FUN_00401290((void *)DAT_00455608, line_buf, 0, 0xada6ff, 0x1c2, 0x6e);

    lf2_format_battle_formation(DAT_0044d380, DAT_00451b74, DAT_0044d758);
    FUN_00423a70(&DAT_00451c80, 10, 0x85, 0x40, 4, 1, 0);

    lf2_format_battle_formation(DAT_0044d384, DAT_00451b78, DAT_0044d75c);
    int slen = (int)strlen(&DAT_00451c80);
    FUN_00423a70(&DAT_00451c80, slen * -8 + 0x311, 0x85, 0x40, 4, 2, 0);
}
