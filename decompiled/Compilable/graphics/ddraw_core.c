#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * DirectDraw 6 Core Setup, Surface Lifecycle, Blit Fill & GDI Text Bridge
 * Extracted from LF2 v1.9c / v2.0a (0x00401000..0x00401a80, 0x0043e860..0x0043e890).
 */

#ifdef _WIN32

// FUNCTION: LF2 0x00401000
int FUN_00401000(LPDIRECTDRAW *out_dd, GUID *guid, HWND hwnd, int fullscreen)
{
    if (!out_dd) return E_POINTER;

    HRESULT hr = DirectDrawCreate(guid, out_dd, NULL);
    if (SUCCEEDED(hr) && *out_dd != NULL) {
        if (fullscreen == 0) {
            hr = IDirectDraw_SetCooperativeLevel(*out_dd, hwnd, DDSCL_NORMAL);
            OutputDebugStringA("DDStartup: Setting windowed mode...\n");
            return (int)hr;
        }
        hr = IDirectDraw_SetCooperativeLevel(*out_dd, hwnd, DDSCL_EXCLUSIVE | DDSCL_FULLSCREEN);
        if (SUCCEEDED(hr)) {
            OutputDebugStringA("DDStartup: Setting exclusive mode...\n");
            hr = IDirectDraw_SetDisplayMode(*out_dd,
                                            (DWORD)(uintptr_t)DAT_0044d78c,
                                            (DWORD)(uintptr_t)DAT_0044d790,
                                            8);
            return (int)hr;
        }
        OutputDebugStringA("DDStartup: Couldn't set exclusive mode.\n");
    }
    return (int)hr;
}

// FUNCTION: LF2 0x00401090
int FUN_00401090(LPDIRECTDRAW dd, LPDIRECTDRAWSURFACE *out_primary,
                 LPDIRECTDRAWSURFACE *out_back, DWORD back_buffer_count)
{
    if (!dd || !out_primary) return E_POINTER;

    DDSURFACEDESC ddsd;
    memset(&ddsd, 0, sizeof(ddsd));
    ddsd.dwSize = sizeof(ddsd);
    ddsd.dwFlags = DDSD_CAPS | DDSD_BACKBUFFERCOUNT;
    ddsd.dwBackBufferCount = back_buffer_count;
    ddsd.ddsCaps.dwCaps = DDSCAPS_PRIMARYSURFACE | DDSCAPS_FLIP | DDSCAPS_COMPLEX | DDSCAPS_VIDEOMEMORY;

    HRESULT hr = IDirectDraw_CreateSurface(dd, &ddsd, out_primary, NULL);
    if (SUCCEEDED(hr) && *out_primary != NULL && out_back != NULL) {
        DDSCAPS caps;
        memset(&caps, 0, sizeof(caps));
        caps.dwCaps = DDSCAPS_BACKBUFFER;
        IDirectDrawSurface_GetAttachedSurface(*out_primary, &caps, out_back);
    }
    return (int)hr;
}

// FUNCTION: LF2 0x00401110
int FUN_00401110(LPDIRECTDRAW dd, LPDIRECTDRAWSURFACE *out_primary, LPDIRECTDRAWSURFACE *out_back)
{
    if (!dd || !out_primary || !out_back) return E_POINTER;

    DDSURFACEDESC ddsd;
    memset(&ddsd, 0, sizeof(ddsd));
    ddsd.dwSize = sizeof(ddsd);
    ddsd.dwFlags = DDSD_CAPS;
    ddsd.ddsCaps.dwCaps = DDSCAPS_PRIMARYSURFACE;

    HRESULT hr = IDirectDraw_CreateSurface(dd, &ddsd, out_primary, NULL);
    if (FAILED(hr)) {
        OutputDebugStringA("DDCreateFakeFlipper: Couldn't create primary.\n");
        return (int)hr;
    }

    memset(&ddsd, 0, sizeof(ddsd));
    ddsd.dwSize = sizeof(ddsd);
    ddsd.dwFlags = DDSD_CAPS | DDSD_HEIGHT | DDSD_WIDTH;
    ddsd.dwWidth = (DWORD)(uintptr_t)DAT_0044d78c;
    ddsd.dwHeight = (DWORD)(uintptr_t)DAT_0044d790;
    ddsd.ddsCaps.dwCaps = DDSCAPS_OFFSCREENPLAIN;

    hr = IDirectDraw_CreateSurface(dd, &ddsd, out_back, NULL);
    if (FAILED(hr)) {
        OutputDebugStringA("DDCreateFakeFlipper: Couldn't create backbuffer.\n");
        return (int)hr;
    }

    OutputDebugStringA("DDCreateFakeFlipper: Using fake flipper.\n");
    return (int)hr;
}

// FUNCTION: LF2 0x004011d0
int FUN_004011d0(LPDIRECTDRAW dd, LPDIRECTDRAWSURFACE *out_primary,
                 LPDIRECTDRAWSURFACE *out_back, LPDIRECTDRAWCLIPPER *out_clipper,
                 LPDIRECTDRAWSURFACE *unused_attached, HWND hwnd)
{
    (void)unused_attached;
    if (!dd || !out_primary || !out_back || !out_clipper) return E_POINTER;

    int res = FUN_00401110(dd, out_primary, out_back);
    if (res >= 0) {
        HRESULT hr = IDirectDraw_CreateClipper(dd, 0, out_clipper, NULL);
        if (SUCCEEDED(hr) && *out_clipper != NULL) {
            hr = IDirectDrawClipper_SetHWnd(*out_clipper, 0, hwnd);
            if (SUCCEEDED(hr)) {
                IDirectDrawSurface_SetClipper(*out_primary, *out_clipper);
                IDirectDrawClipper_Release(*out_clipper);
                *out_clipper = NULL;
                ShowWindow(DAT_004546f4, SW_SHOW);
                return 1;
            }
        }
        res = (int)hr;
    }
    return res;
}

// FUNCTION: LF2 0x00401250
int FUN_00401250(LPDIRECTDRAWSURFACE surface, DWORD color)
{
    if (!surface) return 0;

    DDBLTFX bltfx;
    memset(&bltfx, 0, sizeof(bltfx));
    bltfx.dwSize = sizeof(bltfx);
    bltfx.dwFillColor = color;

    return (int)IDirectDrawSurface_Blt(surface, NULL, NULL, NULL, DDBLT_COLORFILL | DDBLT_WAIT, &bltfx);
}

// FUNCTION: LF2 0x00401290
int FUN_00401290(LPDIRECTDRAWSURFACE surface, LPCSTR text, COLORREF bg_color,
                 COLORREF fg_color, int x, int y)
{
    if (!surface || !text) return 0;

    HDC hdc = NULL;
    HRESULT hr = IDirectDrawSurface_GetDC(surface, &hdc);
    if (SUCCEEDED(hr)) {
        SetBkColor(hdc, bg_color);
        SetTextColor(hdc, fg_color);
        int len = lstrlenA(text);
        TextOutA(hdc, x, y, text, len);
        IDirectDrawSurface_ReleaseDC(surface, hdc);
    }
    return (int)hr;
}

// FUNCTION: LF2 0x00401300
int FUN_00401300(LPDIRECTDRAW dd, LPDIRECTDRAWSURFACE *out_primary, LPDIRECTDRAWSURFACE *out_back)
{
    if (!dd || !out_primary) return 0;

    int hr = FUN_00401090(dd, out_primary, out_back, 2);
    if (hr < 0) {
        hr = FUN_00401090(dd, out_primary, out_back, 1);
        if (hr < 0) {
            hr = FUN_00401110(dd, out_primary, out_back);
            if (hr < 0) {
                OutputDebugStringA("DDFullConfigure: Couldn't create fake flipper.\n");
                return 0;
            }
            OutputDebugStringA("DDFullConfigure: Using fake flipper.\n");
        }
        return FUN_0043e8e0(0, 0);
    }

    int load_ok = FUN_0043e8e0(0x4040, 0);
    if (load_ok >= 0) {
        return 1;
    }

    if (*out_primary) {
        IDirectDrawSurface_Release(*out_primary);
    }
    hr = FUN_00401090(dd, out_primary, out_back, 1);
    if (hr < 0) {
        OutputDebugStringA("DDFullConfigure: Single back buffer failed.\n");
        return 0;
    }
    OutputDebugStringA("DDFullConfigure: Using two back buffers, art in display.\n");
    return FUN_0043e8e0(0x40, 0);
}

// FUNCTION: LF2 0x004013d0
int FUN_004013d0(LPDIRECTDRAWSURFACE pdds, HBITMAP hbm, int x, int y, int dx, int dy)
{
    if (!hbm || !pdds) {
        return (int)E_INVALIDARG;
    }

    IDirectDrawSurface_Restore(pdds);

    HDC hdcImage = CreateCompatibleDC(NULL);
    if (!hdcImage) {
        return (int)E_FAIL;
    }
    SelectObject(hdcImage, hbm);

    BITMAP bm;
    memset(&bm, 0, sizeof(bm));
    GetObjectA(hbm, sizeof(bm), &bm);
    if (dx == 0) dx = bm.bmWidth;
    if (dy == 0) dy = bm.bmHeight;

    DDSURFACEDESC ddsd;
    memset(&ddsd, 0, sizeof(ddsd));
    ddsd.dwSize = sizeof(ddsd);
    ddsd.dwFlags = DDSD_HEIGHT | DDSD_WIDTH;
    IDirectDrawSurface_GetSurfaceDesc(pdds, &ddsd);

    HDC hdc = NULL;
    HRESULT hr = IDirectDrawSurface_GetDC(pdds, &hdc);
    if (hr == DD_OK) {
        StretchBlt(hdc, 0, 0, (int)ddsd.dwWidth, (int)ddsd.dwHeight,
                   hdcImage, x, y, dx, dy, SRCCOPY);
        IDirectDrawSurface_ReleaseDC(pdds, hdc);
    }
    DeleteDC(hdcImage);
    return (int)hr;
}

// FUNCTION: LF2 0x00401a80
void FUN_00401a80(void)
{
    LPDIRECTDRAW dd = (LPDIRECTDRAW)(uintptr_t)DAT_00457578;
    if (dd != NULL) {
        LPDIRECTDRAWSURFACE back = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455608;
        if (back != NULL) {
            IDirectDrawSurface_Release(back);
            DAT_00455608 = 0;
        }
        LPDIRECTDRAWSURFACE primary = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455634;
        if (primary != NULL) {
            IDirectDrawSurface_Release(primary);
            DAT_00455634 = 0;
        }
        IDirectDraw_Release(dd);
        DAT_00457578 = 0;
    }
}

// FUNCTION: LF2 0x0043e860
int FUN_0043e860(void)
{
    LPDIRECTDRAWSURFACE primary = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455634;
    if (primary != NULL) {
        IDirectDrawSurface_Restore(primary);
    }
    LPDIRECTDRAWSURFACE back = (LPDIRECTDRAWSURFACE)(uintptr_t)DAT_00455608;
    if (!back) {
        return 0;
    }
    HRESULT hr = IDirectDrawSurface_Restore(back);
    if (SUCCEEDED(hr) || hr == DDERR_WRONGMODE) {
        return 0;
    }
    return (int)hr;
}

// FUNCTION: LF2 0x0043e890
void FUN_0043e890(void)
{
    if (FUN_0043e860() < 0) {
        DAT_00458434 = 1;
        FUN_00401ae0();
        if ((int)FUN_0043bdd0() < 0) {
            OutputDebugStringA("Reinitialization failed.\n");
        }
        ShowWindow(DAT_004546f4, SW_SHOW);
        DAT_00458434 = 0;
    }
}

#else

// FUNCTION: LF2 0x00401000
int FUN_00401000(void **out_dd, void *guid, void *hwnd, int fullscreen) { (void)out_dd; (void)guid; (void)hwnd; (void)fullscreen; return 0; }
// FUNCTION: LF2 0x00401090
int FUN_00401090(void *dd, void **out_primary, void **out_back, uint32_t back_buffer_count) { (void)dd; (void)out_primary; (void)out_back; (void)back_buffer_count; return 0; }
// FUNCTION: LF2 0x00401110
int FUN_00401110(void *dd, void **out_primary, void **out_back) { (void)dd; (void)out_primary; (void)out_back; return 0; }
// FUNCTION: LF2 0x004011d0
int FUN_004011d0(void *dd, void **out_primary, void **out_back, void **out_clipper, void **unused_attached, void *hwnd) { (void)dd; (void)out_primary; (void)out_back; (void)out_clipper; (void)unused_attached; (void)hwnd; return 0; }
// FUNCTION: LF2 0x00401250
int FUN_00401250(void *surface, uint32_t color) { (void)surface; (void)color; return 0; }
// FUNCTION: LF2 0x00401290
int FUN_00401290(void *surface, const char *text, uint32_t bg_color, uint32_t fg_color, int x, int y) { (void)surface; (void)text; (void)bg_color; (void)fg_color; (void)x; (void)y; return 0; }
// FUNCTION: LF2 0x00401300
int FUN_00401300(void *dd, void **out_primary, void **out_back) { (void)dd; (void)out_primary; (void)out_back; return 0; }
// FUNCTION: LF2 0x004013d0
int FUN_004013d0(void *pdds, void *hbm, int x, int y, int dx, int dy) { (void)pdds; (void)hbm; (void)x; (void)y; (void)dx; (void)dy; return 0; }
// FUNCTION: LF2 0x00401a80
void FUN_00401a80(void) { DAT_00455608 = 0; DAT_00455634 = 0; DAT_00457578 = 0; }
// FUNCTION: LF2 0x0043e860
int FUN_0043e860(void) { return 0; }
// FUNCTION: LF2 0x0043e890
void FUN_0043e890(void) {}

#endif
