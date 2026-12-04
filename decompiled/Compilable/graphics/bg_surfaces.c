#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Background Surface Lifecycle, Frame Height Lookup, Input Key Consume,
 * Color Rect Fill & Default Arena Renderer.
 * Extracted from LF2 v1.9c / v2.0a (0x0040bfb0..0x0040c0e0, 0x00415140..0x00415160, 0x0041a050).
 */

// FUNCTION: LF2 0x0040bfb0
int FUN_0040bfb0(int frame_id)
{
    file_t *file = (file_t *)in_ECX;
    if (!file || frame_id < 0 || frame_id >= MAX_FRAMES) return 0;

    frame_t *frame = &file->frames[frame_id];
    if ((char)frame->present == '\0') return 0;

    int pic = (int)frame->pic;
    for (int i = 0; i < file->bmp_count && i < 10; ++i) {
        int start = file->sheet_start[i];
        int total = file->sheet_row[i] * file->sheet_col[i];
        if (pic >= start && pic < start + total) {
            lf2_bmp_surf_t *surf = lf2_surf_resolve((uintptr_t)file->bmp_mgrs[i]);
            if (!surf) return 0;
            int sub_idx = pic - start;
            if (sub_idx < 0 || sub_idx >= 500) return 0;
            return surf->sub_h[sub_idx];
        }
    }
    return 0;
}

// FUNCTION: LF2 0x0040c030
void FUN_0040c030(int bg_slot)
{
    uint8_t *data_mgr = (uint8_t *)in_ECX;
    if (!data_mgr) return;

    uint8_t *bg_base = data_mgr + (size_t)bg_slot * 0x990;
    int32_t layer_count = *(int32_t *)(bg_base + 0x4d45dcc);
    uint32_t *surf_slots = (uint32_t *)(bg_base + 0x4d466c4);
    const char *layer_name = (const char *)(bg_base + 0x4d45dd0);

    void *saved_ecx = in_ECX;
    for (int i = 0; i < layer_count; ++i) {
        void *mem = operator_new(0x1f50);
        uint32_t handle = 0;
        if (mem != NULL) {
            in_ECX = mem;
            handle = (uint32_t)FUN_0043ee50(0x40, layer_name, 0);
        }
        surf_slots[i] = handle;
        layer_name += 0x1e;
    }
    in_ECX = saved_ecx;
}

// FUNCTION: LF2 0x0040c0e0
void FUN_0040c0e0(int bg_slot)
{
    uint8_t *data_mgr = (uint8_t *)in_ECX;
    if (!data_mgr) return;

    uint8_t *bg_base = data_mgr + (size_t)bg_slot * 0x990;
    uint32_t *surf_slots = (uint32_t *)(bg_base + 0x4d466c4);
    if (surf_slots[0] == 0) {
        surf_slots[0] = 0;
        return;
    }

    int32_t layer_count = *(int32_t *)(bg_base + 0x4d45dcc);
    if (layer_count < 1) {
        surf_slots[0] = 0;
        return;
    }

    for (int i = 0; i < layer_count; ++i) {
        lf2_bmp_surf_t *surf = lf2_surf_resolve((uintptr_t)surf_slots[i]);
        if (surf != NULL) {
#ifdef _WIN32
            if (surf->ddraw_handle != 0) {
                lf2_ddsurf_release(surf->ddraw_handle);
                surf->ddraw_handle = 0;
            }
#else
            surf->ddraw_handle = 0;
#endif
            lf2_surf_unregister(surf);
            free(surf);
        }
        surf_slots[i] = 0;
    }
}

// FUNCTION: LF2 0x00415140
int FUN_00415140(int vk_code)
{
    if (vk_code < 0 || vk_code >= (int)sizeof(DAT_00455378)) {
        return 0;
    }
    if (DAT_00455378[vk_code] == 'd') {
        DAT_00455378[vk_code] = 'u';
        return 1;
    }
    return 0;
}

// FUNCTION: LF2 0x00415160
void FUN_00415160(int x, int y, int w, int h, uint32_t color)
{
#ifdef _WIN32
    LPDIRECTDRAWSURFACE back = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455608;
    if (!back) return;

    RECT dst = { x, y, x + w, y + h };
    DDBLTFX bltfx;
    memset(&bltfx, 0, sizeof(bltfx));
    bltfx.dwSize = sizeof(bltfx);
    bltfx.dwFillColor = color;
    IDirectDrawSurface_Blt(back, &dst, NULL, NULL, DDBLT_COLORFILL | DDBLT_WAIT, &bltfx);
#else
    (void)x; (void)y; (void)w; (void)h; (void)color;
#endif
}

// FUNCTION: LF2 0x0041a050
void FUN_0041a050(void *dest_surface)
{
    FUN_0043f010(0xfa - DAT_00450bc4 / 100, 0x78, -1, 0, 0, dest_surface);
    for (int x = 0; x < 4000; x += 500) {
        FUN_0043f010((x - (DAT_00450bc4 * 7) / 10) + 0x1e, 0xaf, -1, 1, 0, dest_surface);
    }

    FUN_00415160(0, 0x146, 0x31a, 0x14, 0x3f3f3f);
    FUN_00415160(0, 0x159, 0x31a, 0x9c, 0x575757);
    FUN_00415160(0, 0x1d7, 0x31a, 0x1e, 0x3f3f3f);
    FUN_00415160(0, 0x148, 0x31a, 2, 0x373737);

    for (int px = (900 - DAT_00450bc4) % 0x46; px < 0x319; px += 0x46) {
        FUN_00415160(px, 0x124, 1, 0x25, 0x577fa7);
        FUN_00415160(px + 1, 0x124, 1, 0x25, 0x2f4357);
    }

    FUN_00415160(0, 0x136, 0x31a, 1, 0x577fa7);
    FUN_00415160(0, 0x137, 0x31a, 1, 0x2f4357);
    FUN_00415160(0, 0x122, 0x31a, 1, 0x577fa7);
    FUN_00415160(0, 0x123, 0x31a, 1, 0x2f4357);

    for (int rx = 0; rx < 0xc80; rx += 0x140) {
        FUN_0043f010((rx - DAT_00450bc4) + 10, 0x186, -1, 0, 0, dest_surface);
    }
}
