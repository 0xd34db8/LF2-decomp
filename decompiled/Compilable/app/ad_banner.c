#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Advertisement Config Parser, Reset/Save Persistence & Interactive Ad Banner Renderer
 * Extracted from LF2 v1.9c / v2.0a (0x00423b00, 0x0043c4a0, 0x0043c690, 0x0043c710).
 */

static void lf2_open_url(const char *url)
{
#ifdef _WIN32
    ShellExecuteA(NULL, "open", url, NULL, NULL, SW_SHOWNORMAL);
#else
    (void)url;
#endif
}

// FUNCTION: LF2 0x0043c4a0
int FUN_0043c4a0(void)
{
    int err = 0;
    char tail_tok[52] = {0};
    char days_tok[52] = {0};
    char id_tok[52] = {0};

    FILE *fp = fopen("data\\adinfo.txt", "r");
    if (fp == NULL) {
        err = 1;
    } else {
        DAT_004527b0[0] = '\0';
        fscanf(fp, "%63s %51s %51s %51s", DAT_004527b0, id_tok, days_tok, tail_tok);
        fclose(fp);
    }

    if (strcmp(tail_tok, "<end>") != 0) {
        return 0;
    }
    if (err != 0) {
        return 0;
    }

    if (strcmp(DAT_004527b0, "now") != 0 && strcmp(DAT_004527b0, "dont_update") != 0) {
        int yr = -99, mo = -99, dy = -99, hr = -99, mn = -99, sc = -99;
        sscanf(DAT_004527b0, "%04d/%02d/%02d/%02d/%02d/%02d", &yr, &mo, &dy, &hr, &mn, &sc);
        if (yr == -99 || mo == -99 || dy == -99 || hr == -99 || mn == -99 || sc == -99) {
            return 0;
        }
    }

    DAT_0044d784 = -99;
    DAT_0044d788 = -99;
    sscanf(id_tok, "%d", &DAT_0044d784);
    sscanf(days_tok, "%d", &DAT_0044d788);
    sprintf(DAT_00453c68, "data\\ad%d.txt", DAT_0044d784);
    sprintf(DAT_00453d40, "sprite\\sys\\ad%d.bmp", DAT_0044d784);
    if (DAT_0044d784 != -99 && DAT_0044d788 != -99) {
        return 1;
    }
    return 0;
}

// FUNCTION: LF2 0x0043c690
void FUN_0043c690(void)
{
    FILE *fp = fopen("data\\adinfo.txt", "w");
    if (fp != NULL) {
        fprintf(fp, "now 0 4 <end>\n");
        fclose(fp);
    }
    strcpy(DAT_004527b0, "now");
    DAT_0044d784 = 0;
    DAT_0044d788 = 4;
    sprintf(DAT_00453c68, "data\\ad%d.txt", 0);
    sprintf(DAT_00453d40, "sprite\\sys\\ad%d.bmp", DAT_0044d784);
}

// FUNCTION: LF2 0x0043c710
void FUN_0043c710(void)
{
    sprintf(DAT_00453c68, "data\\ad%d.txt", DAT_0044d784);
    sprintf(DAT_00453d40, "sprite\\sys\\ad%d.bmp", DAT_0044d784);
    FILE *fp = fopen("data\\adinfo.txt", "w");
    if (fp != NULL) {
        fprintf(fp, "%s %d %d <end>\n", DAT_004527b0, DAT_0044d784, DAT_0044d788);
        fclose(fp);
    }
}

// FUNCTION: LF2 0x00423b00
void FUN_00423b00(int *prev_lbutton, void *dst_surface)
{
    lf2_bmp_surf_t *ad_surf = lf2_surf_resolve((uintptr_t)DAT_00458420);
    if (!ad_surf || ad_surf->ddraw_handle == 0 || !prev_lbutton) {
        return;
    }

    int base_y = DAT_00453da4;
    int banner_y = base_y + 199;
    int banner_x = 0x24e;
    void *saved_ecx = in_ECX;

    if (DAT_0044d780 == -1) {
        uint32_t max_end = 0;
        for (int i = 0; i < 8; ++i) {
            if ((int)max_end < DAT_004546d0_arr[i] && DAT_004546f8_arr[i][0] != '?') {
                max_end = (uint32_t)DAT_004546d0_arr[i];
            }
        }
        if (max_end > 0) {
#ifdef _WIN32
            DAT_0044d780 = (int)(timeGetTime() % max_end);
#else
            DAT_0044d780 = 0;
#endif
        } else {
            DAT_0044d780 = 0;
        }
        DAT_00458418 = 0;
        DAT_0045841c = 4;
    } else {
        for (uint32_t i = 0; i < 8; ++i) {
            if (DAT_00452928_arr[i] <= DAT_0044d780 &&
                DAT_0044d780 < DAT_004546d0_arr[i] &&
                DAT_004546f8_arr[i][0] != '?') {
                int dur = DAT_00453f50_arr[i];
                if (DAT_0045841c < dur + 10) {
                    DAT_0045841c += 1;
                }
                if (DAT_0045841c < 4) {
                    banner_x = DAT_0045841c * -0x3c + 0x314;
                } else if (dur - 10 < DAT_0045841c) {
                    if (dur <= DAT_0045841c) {
                        banner_x = 0x348;
                    } else {
                        banner_x = (DAT_0045841c - dur) * 0x14 + 0x314;
                    }
                } else if (dur <= DAT_0045841c) {
                    banner_x = 0x348;
                }

                DAT_00458418 = i;
                in_ECX = ad_surf;
                FUN_0043f010(banner_x, banner_y, (int)i + 2, 1, 0, dst_surface);

                if (DAT_004546f0 > 0x24e && banner_y < DAT_00453cdc && DAT_00453cdc < base_y + 0x189) {
                    if (dur < DAT_0045841c) {
                        DAT_0045841c = 0;
                    } else if (4 < DAT_0045841c && DAT_0045841c < dur - 10) {
                        DAT_0045841c = 5;
                    }
                    if (banner_x + 0xc2 < 0x31a) {
                        FUN_00415160(banner_x, banner_y, 0xc6, 1, 0xffffff);
                        FUN_00415160(banner_x, base_y + 0x188, 0xc6, 1, 0xffffff);
                        FUN_00415160(banner_x, banner_y, 1, 0xc2, 0xffffff);
                        FUN_00415160(banner_x + 0xc5, banner_y, 1, 0xc2, 0xffffff);
                    }
                    if (DAT_00457580 == 1 && *prev_lbutton == 0) {
                        DAT_00457580 = 0;
                        FUN_00401a30(0);
#ifdef _WIN32
                        Sleep(300);
#endif
                        lf2_open_url(DAT_004546f8_arr[i]);
                    }
                }
                break;
            }
        }
    }

    int active_tall = 0;
    for (int i = 0; i < 8; ++i) {
        if (DAT_004546f8_arr[i][0] != '?') {
            active_tall++;
        }
    }

    if (active_tall > 1) {
        int prev_btn_x = banner_x + 0xa0;
        if (prev_btn_x < DAT_004546f0 && base_y + 0xb5 < DAT_00453cdc &&
            DAT_004546f0 < banner_x + 0xb3 && DAT_00453cdc <= banner_y) {
            if (DAT_00453f70_arr[0] < DAT_0045841c) {
                DAT_0045841c = 0;
            } else if (4 < DAT_0045841c && DAT_0045841c < DAT_00453f70_arr[0] - 10) {
                DAT_0045841c = 5;
            }
            in_ECX = (void *)DAT_0045117c;
            FUN_0043f010(prev_btn_x, base_y + 0xb9, 10, 1, 0, dst_surface);
            if (DAT_00457580 == 1 && *prev_lbutton == 0) {
                DAT_00457580 = 0;
                do {
                    if ((int)DAT_00458418 <= 0) {
                        DAT_00458418 = 7;
                    } else {
                        DAT_00458418 -= 1;
                    }
                    DAT_0044d780 = DAT_00452928_arr[DAT_00458418];
                } while (DAT_0044d780 < 0 || DAT_004546f8_arr[DAT_00458418][0] == '?');
            }
        } else {
            in_ECX = (void *)DAT_0045117c;
            FUN_0043f010(prev_btn_x, base_y + 0xb9, 8, 1, 0, dst_surface);
        }

        int next_btn_x = banner_x + 0xb3;
        if (next_btn_x < DAT_004546f0 && base_y + 0xb5 < DAT_00453cdc && DAT_00453cdc <= banner_y) {
            if (DAT_00453f70_arr[0] < DAT_0045841c) {
                DAT_0045841c = 0;
            } else if (4 < DAT_0045841c && DAT_0045841c < DAT_00453f70_arr[0] - 10) {
                DAT_0045841c = 5;
            }
            in_ECX = (void *)DAT_0045117c;
            FUN_0043f010(next_btn_x, base_y + 0xb9, 0xb, 1, 0, dst_surface);
            if (DAT_00457580 == 1 && *prev_lbutton == 0) {
                DAT_00457580 = 0;
                do {
                    DAT_00458418 = (DAT_00458418 + 1 > 7) ? 0 : DAT_00458418 + 1;
                    DAT_0044d780 = DAT_00452928_arr[DAT_00458418];
                } while (DAT_0044d780 < 0 || DAT_004546f8_arr[DAT_00458418][0] == '?');
            }
        } else {
            in_ECX = (void *)DAT_0045117c;
            FUN_0043f010(next_btn_x, base_y + 0xb9, 9, 1, 0, dst_surface);
        }
    }

    int min_bx = 999;
    int min_by = 999;
    FUN_0043f010(0, 0x1a6, 10, 1, 0, dst_surface);

    for (uint32_t i = 0; i < 24; ++i) {
        int bx = DAT_004583b8_arr[i];
        if (bx != -99 && DAT_00454a18_arr[i][0] != '?') {
            if (bx < min_bx) min_bx = bx;
            int by = DAT_00453c08_arr[i];
            if (by < min_by) min_by = by;

            if (bx < DAT_004546f0 && DAT_004546f0 < DAT_00453f70_arr[i] + bx &&
                by < DAT_00453cdc &&
                (DAT_00453cdc < DAT_00453ce0_arr[i] + by || i / 6 == 3)) {
                FUN_00415160(bx, by, DAT_00453f70_arr[i], 1, 0xffffff);
                FUN_00415160(DAT_004583b8_arr[i], DAT_00453c08_arr[i] - 1 + DAT_00453ce0_arr[i],
                             DAT_00453f70_arr[i], 1, 0xffffff);
                FUN_00415160(DAT_004583b8_arr[i], DAT_00453c08_arr[i], 1,
                             DAT_00453ce0_arr[i], 0xffffff);
                FUN_00415160(DAT_00453f70_arr[i] - 1 + DAT_004583b8_arr[i], DAT_00453c08_arr[i], 1,
                             DAT_00453ce0_arr[i], 0xffffff);
                if (DAT_00457580 == 1 && *prev_lbutton == 0) {
                    DAT_00457580 = 0;
                    FUN_00401a30(0);
#ifdef _WIN32
                    Sleep(300);
#endif
                    lf2_open_url(DAT_00454a18_arr[i]);
                }
            }
        }
    }

    if (min_bx < 999 && min_by < 999) {
        in_ECX = (void *)DAT_00451188;
        FUN_0043f010(min_bx, min_by - 10, 0xc, 1, 0, dst_surface);
    }

    if (DAT_0044d03c < DAT_004554bc && DAT_00453da8[0] != '?') {
        DAT_004511b4 += 1;
        int update_sub = 1;
        if (DAT_004511b4 < 0x3c) {
            if (0x1d < DAT_004511b4 && (0x18c < DAT_004546f0 || 0x21 < DAT_00453cdc)) {
                update_sub = 0;
            }
        } else {
            DAT_004511b4 = 0;
        }
        in_ECX = ad_surf;
        FUN_0043f010(0, 0, update_sub, 1, 0, dst_surface);
        if (DAT_004546f0 < 0x18d && DAT_00453cdc < 0x22) {
            in_ECX = ad_surf;
            FUN_0043f010(0, 0, 1, 1, 0, dst_surface);
            if (DAT_00457580 == 1 && *prev_lbutton == 0) {
                DAT_00457580 = 0;
                FUN_00401a30(0);
#ifdef _WIN32
                Sleep(300);
#endif
                lf2_open_url(DAT_00453da8);
            }
        }
    }

    in_ECX = saved_ecx;
}
