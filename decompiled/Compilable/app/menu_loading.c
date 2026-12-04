#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Menu Background Lifecycle, Loading Progress Pacer, Message Pump & Backbuffer Present
 * Extracted from LF2 v1.9c / v2.0a (0x00423840..0x00423910, 0x004242e0, 0x0043d230, 0x0043e8e0..0x0043e940).
 */

// FUNCTION: LF2 0x00423840
void FUN_00423840(void)
{
    char res_name[16];
    strcpy(res_name, "MENU_BACK0000");
#ifdef _WIN32
    DWORD now = timeGetTime();
#else
    uint32_t now = 0;
#endif
    sprintf(res_name, "MENU_BACK%u", (unsigned)(now % 13U + 1U));

    void *mem = operator_new(0x1f50);
    if (mem == NULL) {
        DAT_004511ac = 0;
        return;
    }

    void *saved_ecx = in_ECX;
    in_ECX = mem;
    DAT_004511ac = FUN_0043ee50(0x40, res_name, 0);
    in_ECX = saved_ecx;
}

// FUNCTION: LF2 0x00423910
void FUN_00423910(void)
{
    if (DAT_004511ac != 0) {
        void *saved_ecx = in_ECX;
        in_ECX = (void *)(uintptr_t)DAT_004511ac;
        FUN_0043ef50();
        in_ECX = saved_ecx;
        lf2_surf_unregister((const lf2_bmp_surf_t *)(uintptr_t)DAT_004511ac);
        free((void *)(uintptr_t)DAT_004511ac);
        DAT_004511ac = 0;
    }
}

// FUNCTION: LF2 0x004242e0
void FUN_004242e0(const char *status_text, void *dst_surface)
{
#ifdef _WIN32
    uint32_t now = timeGetTime();
    if (DAT_004511c0 == 0) {
        DAT_004511c0 = now;
    }
    if (now - DAT_004511c0 < 0x22U) {
        int wait_ms = (int)(DAT_004511c0 - now) + 0x21;
        if (wait_ms > 0) {
            if (DAT_00455608 != 0) {
                Sleep((wait_ms > 5) ? 5U : (DWORD)wait_ms);
            }
        }
        return;
    }
    if (now - DAT_004511c0 > 100U) {
        DAT_004511c0 = now - 100U;
    }
#endif
    DAT_004511c0 += 0x21U;

    void *saved_ecx = in_ECX;
    in_ECX = (void *)DAT_004511ac;
    FUN_0043f010(0, 0, -1, 0, 0, dst_surface);

    DAT_004511bc = (DAT_004511bc + 1) % 10;
    uint32_t text_color = 0xffb4b4;
    if (DAT_004511bc < 2) {
        text_color = 0xff6464;
    } else if ((uint32_t)(DAT_004511bc - 5) < 3U) {
        text_color = 0xffffff;
    }
    FUN_00401290((void *)DAT_00455608, status_text, 0x601b0d, text_color, 0x260, 0x3c);

    int min_x = 999;
    int min_y = 999;
    lf2_bmp_surf_t *ad_surf = lf2_surf_resolve((uintptr_t)DAT_00458420);
    if (ad_surf != NULL && ad_surf->ddraw_handle != 0) {
        for (uint32_t i = 0; i < 8; ++i) {
            if (DAT_004546f8_arr[i][0] != '?') {
                int row_y = (int)(i / 4U) * 0xc2;
                int col_x = (int)(i % 4U) * 0xc6;
                int y = row_y + 0x8e;
                int x = col_x + 1;
                DAT_00458418 = i;
                in_ECX = ad_surf;
                FUN_0043f010(x, y, (int)i + 2, 1, 0, dst_surface);
                if (y < min_y) min_y = y;
                if (x < min_x) min_x = x;

                if (x < DAT_004546f0 &&
                    (DAT_004546f0 < col_x + 199 || i % 4U == 3U) &&
                    y < DAT_00453cdc && DAT_00453cdc < row_y + 0x150) {
                    FUN_00415160(x, y, 0xc6, 1, 0xffffff);
                    FUN_00415160(x, row_y + 0x14f, 0xc6, 1, 0xffffff);
                    FUN_00415160(x, y, 1, 0xc2, 0xffffff);
                    FUN_00415160(col_x + 0xc6, y, 1, 0xc2, 0xffffff);
                    if (DAT_00457580 == 1 && DAT_004511b8 == 0) {
                        DAT_00457580 = 0;
                        FUN_00401a30(0);
#ifdef _WIN32
                        Sleep(300);
                        ShellExecuteA(NULL, "open", DAT_004546f8_arr[i], NULL, NULL, SW_SHOWNORMAL);
#endif
                    }
                }
            }
        }
        if (min_x < 999 && min_y < 999) {
            in_ECX = (void *)DAT_00451188;
            FUN_0043f010(min_x, min_y - 10, 0xc, 1, 0, dst_surface);
        }
    }

    in_ECX = (void *)DAT_00451188;
    FUN_0043f010(0, 0x217, 0xe, 1, 0, dst_surface);
    if ((uint32_t)(DAT_004546f0 - 1) < 0x92U && 0x216 < DAT_00453cdc) {
        in_ECX = (void *)DAT_00451188;
        FUN_0043f010(0, 0x217, 0xd, 1, 0, dst_surface);
        if (DAT_00457580 == 1 && DAT_004511b8 == 0) {
            DAT_00457580 = 0;
            FUN_00401a30(0);
#ifdef _WIN32
            Sleep(300);
            ShellExecuteA(NULL, "open", "http://www.littlefighter.com/advertise", NULL, NULL, SW_SHOWNORMAL);
#endif
        }
    }

    DAT_004511b8 = DAT_00457580;
    int cur_y = (DAT_00453cdc + 2 > 0x217) ? 0x217 : (DAT_00453cdc + 2);
    int cur_x = (DAT_004546f0 > 0x307) ? 0x307 : DAT_004546f0;
    in_ECX = (void *)DAT_00451170;
    FUN_0043f010(cur_x, cur_y, -1, 1, 0, dst_surface);
    FUN_004028a0();
    FUN_0043e940(DAT_00458348);
    FUN_0043d230();
    in_ECX = saved_ecx;
}

// FUNCTION: LF2 0x0043d230
void FUN_0043d230(void)
{
#ifdef _WIN32
    MSG msg;
    if (PeekMessageA(&msg, NULL, 0, 0, PM_NOREMOVE) != 0) {
        if (GetMessageA(&msg, NULL, 0, 0) != 0) {
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        }
    }
#endif
}

// FUNCTION: LF2 0x0043e8e0
int FUN_0043e8e0(void)
{
#ifdef _WIN32
    LPDIRECTDRAWSURFACE primary = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455634;
    if (primary != NULL) {
        DDPIXELFORMAT ddpf;
        memset(&ddpf, 0, sizeof(ddpf));
        ddpf.dwSize = sizeof(ddpf);
        IDirectDrawSurface_GetPixelFormat(primary, &ddpf);
    }
#endif
    int fill_res = FUN_00401250((void *)DAT_00455608, 0);
    if (fill_res < 0) {
#ifdef _WIN32
        OutputDebugStringA("UpdateFrame: Couldn't fill back buffer.\n");
#endif
        return 0;
    }
#ifdef _WIN32
    OutputDebugStringA("LoadGameArt: Art loaded.\n");
#endif
    return 1;
}

// FUNCTION: LF2 0x0043e940
int FUN_0043e940(int present_mode)
{
#ifdef _WIN32
    if (present_mode == 1) {
        LPDIRECTDRAWSURFACE surf = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00453e0c;
        return surf ? (int)IDirectDrawSurface_Flip(surf, NULL, DDFLIP_WAIT) : 0;
    }
    if (present_mode == 2) {
        LPDIRECTDRAWSURFACE primary = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455634;
        return primary ? (int)IDirectDrawSurface_Flip(primary, NULL, DDFLIP_WAIT) : 0;
    }
    if (present_mode == 3) {
        LPDIRECTDRAWSURFACE primary = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455634;
        LPDIRECTDRAWSURFACE back = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455608;
        if (!primary || !back) return 0;
        return (int)IDirectDrawSurface_Blt(primary, &DAT_00453ccc, back, NULL, DDBLT_WAIT, NULL);
    }
#endif
    return present_mode;
}
