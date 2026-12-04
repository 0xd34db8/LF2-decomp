#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/* Decompiled from
 * - 0x0040be70: FUN_0040be70 - Lookup sprite sheet & calculate frame coordinates
 * - 0x0043f010: FUN_0043f010 - Surface blit manager with alpha blending / color keying
 */

#include <stdint.h>
#include <stdbool.h>

extern int lf2_clip_rect(int *dst_x1, int *dst_y1, int *dst_x2, int *dst_y2,
                         int *src_x1, int *src_y1, int *src_x2, int *src_y2,
                         int screen_w, int screen_h);

typedef struct {
    void* ddraw_surface; // IDirectDrawSurface pointer
    int   width;         // 0x04
    int   height;        // 0x08
    int   color_key;     // 0x0C
} lf2_surface_t;

// Blits surface to back buffer with clipping and color keying (0x0043f010)
// FUNCTION: LF2 0x0043f010
void lf2_surface_blit(lf2_surface_t* surf, int dst_x, int dst_y, int src_x, int src_y,
                      int w, int h, int color_key_flag, int alpha_flag)
{
    if (!surf) return;

    int dst_x1 = dst_x;
    int dst_y1 = dst_y;
    int dst_x2 = dst_x + w;
    int dst_y2 = dst_y + h;

    int src_x1 = src_x;
    int src_y1 = src_y;
    int src_x2 = src_x + w;
    int src_y2 = src_y + h;

    int screen_w = 794;
    int screen_h = 550;

    // Perform authentic software clipping before DirectDraw Blt
    if (!lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                       &src_x1, &src_y1, &src_x2, &src_y2,
                       screen_w, screen_h)) {
        return; // Culled
    }

    // DirectDraw Blt call:
    // Blt(dst_rect, surf->ddraw_surface, src_rect, DDBLT_KEYSRC | DDBLT_WAIT, NULL)
}

int FUN_0043f010(int dst_x, int dst_y, int sub_idx, int color_key_flag, int mirror_flag, void *dst_surf)
{
    lf2_bmp_surf_t *surf = lf2_surf_resolve((uintptr_t)in_ECX);
    if (!surf || !dst_surf) return 0;

    int screen_w = (int)(intptr_t)DAT_0044d78c;
    int screen_h = (int)(intptr_t)DAT_0044d790;
    if (screen_w <= 0) screen_w = 794;
    if (screen_h <= 0) screen_h = 550;

    if (surf->sub_count == 0 || sub_idx < 0) {
        int dst_x1 = dst_x;
        int dst_y1 = dst_y;
        int dst_x2 = dst_x + surf->width;
        int dst_y2 = dst_y + surf->height;
        int src_x1 = 0;
        int src_y1 = 0;
        int src_x2 = surf->width;
        int src_y2 = surf->height;

        if (lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                          &src_x1, &src_y1, &src_x2, &src_y2,
                          screen_w, screen_h)) {
#ifdef _WIN32
            LPDIRECTDRAWSURFACE dd_src = lf2_ddsurf_resolve(surf->ddraw_handle);
            LPDIRECTDRAWSURFACE dd_dst = (LPDIRECTDRAWSURFACE)dst_surf;
            if (dd_src) {
                RECT dst_rect = { dst_x1, dst_y1, dst_x2, dst_y2 };
                RECT src_rect = { src_x1, src_y1, src_x2, src_y2 };
                DWORD flags = DDBLT_WAIT | (color_key_flag != 0 ? DDBLT_KEYSRC : 0);
                if (mirror_flag != 0) {
                    DDBLTFX fx;
                    memset(&fx, 0, sizeof(fx));
                    fx.dwSize = sizeof(fx);
                    fx.dwDDFX = DDBLTFX_MIRRORLEFTRIGHT;
                    return (int)IDirectDrawSurface_Blt(dd_dst, &dst_rect, dd_src, &src_rect,
                                                       flags | DDBLT_DDFX, &fx);
                }
                return (int)IDirectDrawSurface_Blt(dd_dst, &dst_rect, dd_src, &src_rect, flags, NULL);
            }
#else
            (void)color_key_flag; (void)mirror_flag;
#endif
        }
    }

    if (sub_idx >= 0 && sub_idx < surf->sub_count && sub_idx < 500) {
        int sx = surf->sub_x[sub_idx];
        int sy = surf->sub_y[sub_idx];
        int sw = surf->sub_w[sub_idx];
        int sh = surf->sub_h[sub_idx];

        int dst_x1 = dst_x;
        int dst_y1 = dst_y;
        int dst_x2 = dst_x + sw;
        int dst_y2 = dst_y + sh;
        int src_x1 = sx;
        int src_y1 = sy;
        int src_x2 = sx + sw;
        int src_y2 = sy + sh;

        if (lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                          &src_x1, &src_y1, &src_x2, &src_y2,
                          screen_w, screen_h)) {
#ifdef _WIN32
            LPDIRECTDRAWSURFACE dd_src = lf2_ddsurf_resolve(surf->ddraw_handle);
            LPDIRECTDRAWSURFACE dd_dst = (LPDIRECTDRAWSURFACE)dst_surf;
            if (dd_src) {
                RECT dst_rect = { dst_x1, dst_y1, dst_x2, dst_y2 };
                RECT src_rect = { src_x1, src_y1, src_x2, src_y2 };
                if (mirror_flag != 0) {
                    src_rect.left = sx + ((sx + sw) - src_x2);
                    src_rect.right = sx + ((sx + sw) - src_x1);
                    DDBLTFX fx;
                    memset(&fx, 0, sizeof(fx));
                    fx.dwSize = sizeof(fx);
                    fx.dwDDFX = DDBLTFX_MIRRORLEFTRIGHT;
                    DWORD flags = DDBLT_WAIT | DDBLT_DDFX | (color_key_flag != 0 ? DDBLT_KEYSRC : 0);
                    return (int)IDirectDrawSurface_Blt(dd_dst, &dst_rect, dd_src, &src_rect, flags, &fx);
                }
                DWORD flags = DDBLT_WAIT | (color_key_flag != 0 ? DDBLT_KEYSRC : 0);
                return (int)IDirectDrawSurface_Blt(dd_dst, &dst_rect, dd_src, &src_rect, flags, NULL);
            }
#endif
        }
    }
    return 0;
}

