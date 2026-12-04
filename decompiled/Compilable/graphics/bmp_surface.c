#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Bitmap Surface Manager, DirectDraw Bitmap Loader, Subrect Blit & UI Surface Setup
 * Extracted from LF2 v1.9c / v2.0a (0x0043c780..0x0043cc60, 0x0043ed10..0x0043ef50, 0x0043f310).
 */

#define LF2_SURF_REGISTRY_CAP 2048

static lf2_bmp_surf_t *s_surf_table[LF2_SURF_REGISTRY_CAP] = {0};

void lf2_surf_register(lf2_bmp_surf_t *surf)
{
    if (!surf) return;
    int free_idx = -1;
    for (int i = 0; i < LF2_SURF_REGISTRY_CAP; ++i) {
        if (s_surf_table[i] == surf) return;
        if (free_idx < 0 && s_surf_table[i] == NULL) free_idx = i;
    }
    if (free_idx >= 0) {
        s_surf_table[free_idx] = surf;
    }
}

void lf2_surf_unregister(const lf2_bmp_surf_t *surf)
{
    if (!surf) return;
    for (int i = 0; i < LF2_SURF_REGISTRY_CAP; ++i) {
        if (s_surf_table[i] == surf) {
            s_surf_table[i] = NULL;
        }
    }
}

lf2_bmp_surf_t *lf2_surf_resolve(uintptr_t val)
{
    if (val == 0) return NULL;
    for (int i = 0; i < LF2_SURF_REGISTRY_CAP; ++i) {
        if ((uintptr_t)s_surf_table[i] == val) {
            return s_surf_table[i];
        }
    }
    if (val <= 0xFFFFFFFFULL) {
        uint32_t low = (uint32_t)val;
        for (int i = 0; i < LF2_SURF_REGISTRY_CAP; ++i) {
            if (s_surf_table[i] != NULL && (uint32_t)(uintptr_t)s_surf_table[i] == low) {
                return s_surf_table[i];
            }
        }
        return NULL;
    }
    return (lf2_bmp_surf_t *)val;
}

#ifdef _WIN32

static LPDIRECTDRAWSURFACE s_ddsurf_table[LF2_SURF_REGISTRY_CAP] = {0};

uint32_t lf2_ddsurf_register(LPDIRECTDRAWSURFACE pdds)
{
    if (!pdds) return 0;
    for (int i = 1; i < LF2_SURF_REGISTRY_CAP; ++i) {
        if (s_ddsurf_table[i] == NULL) {
            s_ddsurf_table[i] = pdds;
            return (uint32_t)i;
        }
    }
    return 0;
}

LPDIRECTDRAWSURFACE lf2_ddsurf_resolve(uint32_t handle)
{
    if (handle == 0 || handle >= LF2_SURF_REGISTRY_CAP) return NULL;
    return s_ddsurf_table[handle];
}

void lf2_ddsurf_release(uint32_t handle)
{
    if (handle == 0 || handle >= LF2_SURF_REGISTRY_CAP) return;
    LPDIRECTDRAWSURFACE pdds = s_ddsurf_table[handle];
    if (pdds != NULL) {
        IDirectDrawSurface_Release(pdds);
        s_ddsurf_table[handle] = NULL;
    }
}

static LPDIRECTDRAWSURFACE lf2_ddraw_load_bitmap_impl(LPDIRECTDRAW pdd, LPCSTR szBitmap,
                                                      DWORD caps, const DDSURFACEDESC *ddpf_opt,
                                                      int32_t *out_w, int32_t *out_h)
{
    if (!szBitmap) return NULL;

    HMODULE hMod = GetModuleHandleA(NULL);
    HANDLE hbm = LoadImageA(hMod, szBitmap, IMAGE_BITMAP, 0, 0, LR_CREATEDIBSECTION | LR_LOADFROMFILE);
    if (hbm == NULL) {
        hMod = GetModuleHandleA(NULL);
        hbm = LoadImageA(hMod, szBitmap, IMAGE_BITMAP, 0, 0, LR_CREATEDIBSECTION);
        if (hbm == NULL) {
            return NULL;
        }
    }

    BITMAP bm;
    memset(&bm, 0, sizeof(bm));
    GetObjectA(hbm, sizeof(bm), &bm);
    if (out_w) *out_w = bm.bmWidth;
    if (out_h) *out_h = bm.bmHeight;

    if (!pdd) {
        DeleteObject(hbm);
        return NULL;
    }

    DDSURFACEDESC ddsd;
    memset(&ddsd, 0, sizeof(ddsd));
    ddsd.dwSize = sizeof(ddsd);
    ddsd.dwFlags = DDSD_CAPS | DDSD_HEIGHT | DDSD_WIDTH;
    ddsd.dwWidth = (DWORD)bm.bmWidth;
    ddsd.dwHeight = (DWORD)bm.bmHeight;
    ddsd.ddsCaps.dwCaps = caps;
    if (ddpf_opt != NULL) {
        ddsd.ddpfPixelFormat = ddpf_opt->ddpfPixelFormat;
        ddsd.dwFlags |= DDSD_PIXELFORMAT;
    }

    LPDIRECTDRAWSURFACE pdds = NULL;
    HRESULT hr = IDirectDraw_CreateSurface(pdd, &ddsd, &pdds, NULL);
    if (hr == DD_OK && pdds != NULL) {
        FUN_004013d0(pdds, (HBITMAP)hbm, 0, 0, 0, 0);
        DeleteObject(hbm);
        return pdds;
    }
    DeleteObject(hbm);
    return NULL;
}

#endif

// FUNCTION: LF2 0x0043ed10
intptr_t FUN_0043ed10(void *pdd, uint32_t caps, const void *ddpf_opt,
                      int32_t *out_w, int32_t *out_h)
{
#ifdef _WIN32
    return (intptr_t)lf2_ddraw_load_bitmap_impl((LPDIRECTDRAW)pdd, NULL, caps,
                                                (const DDSURFACEDESC *)ddpf_opt, out_w, out_h);
#else
    (void)pdd; (void)caps; (void)ddpf_opt; (void)out_w; (void)out_h;
    return 0;
#endif
}

// FUNCTION: LF2 0x0043ee50
intptr_t FUN_0043ee50(uint32_t caps, const char *path, int suppress_error)
{
    lf2_bmp_surf_t *self = (lf2_bmp_surf_t *)in_ECX;
    if (!self) return 0;

    memset(self, 0, sizeof(*self));
    lf2_surf_register(self);

    char path_copy[200];
    if (path != NULL) {
        size_t i = 0;
        for (; i + 1 < sizeof(path_copy) && path[i] != '\0'; ++i) {
            path_copy[i] = path[i];
        }
        path_copy[i] = '\0';
    } else {
        path_copy[0] = '\0';
    }

#ifdef _WIN32
    LPDIRECTDRAW dd = (LPDIRECTDRAW)(uintptr_t)DAT_00457578;
    LPDIRECTDRAWSURFACE pdds = lf2_ddraw_load_bitmap_impl(dd, path_copy, caps, NULL,
                                                          &self->width, &self->height);
    if (pdds == NULL) {
        self->ddraw_handle = 0;
        if (suppress_error == 0 && dd != NULL) {
            MessageBoxA(NULL, "Couldn't create art surface.", path_copy, 0);
            OutputDebugStringA("Couldn't create art surface.\n");
        }
    } else {
        DDCOLORKEY ck;
        ck.dwColorSpaceLowValue = 0;
        ck.dwColorSpaceHighValue = 0;
        HRESULT hr = IDirectDrawSurface_SetColorKey(pdds, DDCKEY_SRCBLT, &ck);
        if (FAILED(hr)) {
            MessageBoxA(NULL, "Couldn't set the color key.", "Error", 0);
            OutputDebugStringA("Couldn't set the color key.\n");
            IDirectDrawSurface_Release(pdds);
            self->ddraw_handle = 0;
        } else {
            self->ddraw_handle = lf2_ddsurf_register(pdds);
        }
    }
#else
    (void)caps; (void)suppress_error;
    self->ddraw_handle = 0;
#endif
    return (intptr_t)self;
}

// FUNCTION: LF2 0x0043ef50
void FUN_0043ef50(void)
{
    lf2_bmp_surf_t *self = lf2_surf_resolve((uintptr_t)in_ECX);
    if (!self) return;

#ifdef _WIN32
    if (self->ddraw_handle != 0) {
        lf2_ddsurf_release(self->ddraw_handle);
        self->ddraw_handle = 0;
    }
#else
    self->ddraw_handle = 0;
#endif
}

// FUNCTION: LF2 0x0043f310
void FUN_0043f310(int sx, int sy, int w, int h, int dx, int dy, void *dst_surface)
{
    lf2_bmp_surf_t *self = lf2_surf_resolve((uintptr_t)in_ECX);
    if (!self || !dst_surface) return;

#ifdef _WIN32
    LPDIRECTDRAWSURFACE src = lf2_ddsurf_resolve(self->ddraw_handle);
    LPDIRECTDRAWSURFACE dst = (LPDIRECTDRAWSURFACE)dst_surface;
    if (!src) return;

    RECT src_rect = { sx, sy, sx + w, sy + h };
    RECT dst_rect = { dx, dy, dx + w, dy + h };
    IDirectDrawSurface_Blt(dst, &dst_rect, src, &src_rect, DDBLT_WAIT, NULL);
#else
    (void)sx; (void)sy; (void)w; (void)h; (void)dx; (void)dy;
#endif
}

// FUNCTION: LF2 0x0043c780
int FUN_0043c780(void)
{
    sprintf(DAT_00453c68, "data\\ad%d.txt", DAT_0044d784);
    sprintf(DAT_00453d40, "sprite\\sys\\ad%d.bmp", DAT_0044d784);

    FILE *fp = fopen(DAT_00453c68, "r");
    if (fp == NULL) {
        return 0;
    }

    char line[500];
    if (fgets(line, sizeof(line), fp) == NULL) {
        fclose(fp);
        return 0;
    }

    DAT_0044d778 = -99;
    sscanf(line, "%d ", &DAT_0044d778);
    if (DAT_0044d778 == -99) {
        fclose(fp);
        return 0;
    }

    int err = 0;
    char head_tok[52];
    char tail_tok[52];

    for (int i = 0; i < 24; ++i) {
        DAT_00453ce0_arr[i] = -99;
        DAT_00453f70_arr[i] = -99;
        DAT_00453c08_arr[i] = -99;
        DAT_004583b8_arr[i] = -99;
        DAT_00454a18_arr[i][0] = '-';
        DAT_00454a18_arr[i][1] = '\0';
        head_tok[0] = '\0';
        tail_tok[0] = '\0';

        if (fgets(line, sizeof(line), fp) == NULL) {
            DAT_004583b8_arr[i] = -99;
            err = 1;
            fclose(fp);
            return 0;
        }
        sscanf(line, "%51s %d %d %d %d %99s %51s",
               head_tok, &DAT_004583b8_arr[i], &DAT_00453c08_arr[i],
               &DAT_00453f70_arr[i], &DAT_00453ce0_arr[i],
               DAT_00454a18_arr[i], tail_tok);

        char u0 = DAT_00454a18_arr[i][0];
        if (strcmp(head_tok, "ba") != 0 ||
            strcmp(tail_tok, "bae") != 0 ||
            (u0 != '?' && u0 != 'h' && u0 != 'H') ||
            DAT_004583b8_arr[i] == -99 ||
            DAT_00453c08_arr[i] == -99 ||
            DAT_00453f70_arr[i] == -99 ||
            DAT_00453ce0_arr[i] == -99) {
            DAT_004583b8_arr[i] = -99;
            fclose(fp);
            return 0;
        }
    }

    for (int i = 0; i < 8; ++i) {
        DAT_00453f50_arr[i] = -99;
        DAT_004546d0_arr[i] = -99;
        DAT_00452928_arr[i] = -99;
        DAT_004546f8_arr[i][0] = '-';
        DAT_004546f8_arr[i][1] = '\0';
        tail_tok[0] = '\0';
        head_tok[0] = '\0';

        if (fgets(line, sizeof(line), fp) == NULL) {
            DAT_00452928_arr[i] = -99;
            DAT_004546d0_arr[i] = -99;
            DAT_00453f50_arr[i] = -99;
            fclose(fp);
            return 0;
        }
        sscanf(line, "%51s %d %d %d %99s %51s",
               tail_tok, &DAT_00452928_arr[i], &DAT_004546d0_arr[i],
               &DAT_00453f50_arr[i], DAT_004546f8_arr[i], head_tok);

        char u0 = DAT_004546f8_arr[i][0];
        if (strcmp(tail_tok, "ta") != 0 ||
            strcmp(head_tok, "tae") != 0 ||
            (u0 != '?' && u0 != 'h' && u0 != 'H') ||
            DAT_00452928_arr[i] == -99 ||
            DAT_004546d0_arr[i] == -99 ||
            DAT_00453f50_arr[i] == -99) {
            DAT_00452928_arr[i] = -99;
            DAT_004546d0_arr[i] = -99;
            DAT_00453f50_arr[i] = -99;
            fclose(fp);
            return 0;
        }
    }

    DAT_004554bc = -99;
    DAT_00453da8[0] = '-';
    DAT_00453da8[1] = '\0';
    tail_tok[0] = '\0';
    head_tok[0] = '\0';
    if (fgets(line, sizeof(line), fp) != NULL) {
        sscanf(line, "%51s %d %99s %51s", tail_tok, &DAT_004554bc, DAT_00453da8, head_tok);
    }

    if (strcmp(tail_tok, "un") != 0 ||
        strcmp(head_tok, "une") != 0 ||
        (DAT_00453da8[0] != '?' && DAT_00453da8[0] != 'h' && DAT_00453da8[0] != 'H') ||
        DAT_004554bc == -99) {
        DAT_004554bc = -99;
        err = 1;
    } else {
        DAT_0045757c = -99;
        DAT_00453da4 = -99;
        tail_tok[0] = '\0';
        head_tok[0] = '\0';
        if (fgets(line, sizeof(line), fp) != NULL) {
            sscanf(line, "%51s %d %d %51s", tail_tok, &DAT_00453da4, &DAT_0045757c, head_tok);
        }
        if (strcmp(tail_tok, "y") != 0 ||
            strcmp(head_tok, "ye") != 0 ||
            DAT_00453da4 == -99 ||
            DAT_0045757c == -99) {
            DAT_0045757c = 0;
            DAT_00453da4 = 0;
            err = 1;
        } else {
            tail_tok[0] = '\0';
            if (fgets(line, sizeof(line), fp) != NULL) {
                sscanf(line, "%51s", tail_tok);
            }
            if (strcmp(tail_tok, "<end>") != 0) {
                err = 1;
            }
        }
    }

    fclose(fp);
    return (err == 0) ? 1 : 0;
}

// FUNCTION: LF2 0x0043cc60
int FUN_0043cc60(void)
{
    if (DAT_00458420 != 0) {
        void *saved_ecx = in_ECX;
        in_ECX = (void *)(uintptr_t)DAT_00458420;
        FUN_0043ef50();
        in_ECX = saved_ecx;
        lf2_surf_unregister((const lf2_bmp_surf_t *)(uintptr_t)DAT_00458420);
        free((void *)(uintptr_t)DAT_00458420);
        DAT_00458420 = 0;
    }

    lf2_bmp_surf_t *surf = (lf2_bmp_surf_t *)operator_new(0x1f50);
    if (surf == NULL) {
        DAT_00458420 = 0;
        return 0;
    }

    void *saved_ecx = in_ECX;
    in_ECX = surf;
    DAT_00458420 = FUN_0043ee50(0x40, DAT_00453d40, 0);
    in_ECX = saved_ecx;

    lf2_bmp_surf_t *s = (lf2_bmp_surf_t *)(uintptr_t)DAT_00458420;
    if (s == NULL || s->ddraw_handle == 0) {
        return 0;
    }

    static const int32_t k_ui_rects[11][4] = {
        { 0x000, 0x000, 0x18d, 0x022 },
        { 0x18d, 0x000, 0x18d, 0x022 },
        { 0x000, 0x022, 0x0c6, 0x0c2 },
        { 0x0c6, 0x022, 0x0c6, 0x0c2 },
        { 0x18c, 0x022, 0x0c6, 0x0c2 },
        { 0x252, 0x022, 0x0c6, 0x0c2 },
        { 0x000, 0x0e4, 0x0c6, 0x0c2 },
        { 0x0c6, 0x0e4, 0x0c6, 0x0c2 },
        { 0x18c, 0x0e4, 0x0c6, 0x0c2 },
        { 0x252, 0x0e4, 0x0c6, 0x0c2 },
        { 0x000, 0x1a6, 0x31a, 0x080 },
    };
    for (int i = 0; i < 11; ++i) {
        s->sub_x[i] = k_ui_rects[i][0];
        s->sub_y[i] = k_ui_rects[i][1];
        s->sub_w[i] = k_ui_rects[i][2];
        s->sub_h[i] = k_ui_rects[i][3];
    }
    s->sub_count = 11;
    return 1;
}
