#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Win32 Window Lifecycle (Windowed / Fullscreen) & Display Validation
 * Extracted from LF2 v1.9c / v2.0a (0x00401ae0..0x00401bf0, 0x004236d0..0x004237e0).
 */

#ifdef _WIN32

// FUNCTION: LF2 0x00401ae0
void FUN_00401ae0(void)
{
    FUN_00401a80();
    if (DAT_004546f4 != NULL) {
        DestroyWindow(DAT_004546f4);
    }
}

// FUNCTION: LF2 0x00401b00
HWND FUN_00401b00(HINSTANCE hInstance, WNDPROC lpfnWndProc)
{
    int cxFixedFrame = GetSystemMetrics(SM_CXFIXEDFRAME);
    int cyFixedFrame1 = GetSystemMetrics(SM_CYFIXEDFRAME);
    int cyFixedFrame2 = GetSystemMetrics(SM_CYFIXEDFRAME);
    int cyCaption = GetSystemMetrics(SM_CYCAPTION);

    DAT_0044d014 = (int)(intptr_t)DAT_0044d78c + cxFixedFrame * 2;
    DAT_0044d018 = (int)(intptr_t)DAT_0044d790 + cyCaption + cyFixedFrame1 + cyFixedFrame2;

    WNDCLASSA wc;
    memset(&wc, 0, sizeof(wc));
    wc.style = CS_VREDRAW | CS_HREDRAW;
    wc.lpfnWndProc = lpfnWndProc;
    wc.cbClsExtra = 0;
    wc.cbWndExtra = 0;
    wc.hInstance = hInstance;
    wc.hIcon = LoadIconA(hInstance, (LPCSTR)0x7f00);
    wc.hCursor = LoadCursorA(NULL, (LPCSTR)0x7f00);
    wc.hbrBackground = NULL;
    wc.lpszMenuName = "Marti";
    wc.lpszClassName = "Marti";
    RegisterClassA(&wc);

    HWND hWnd = CreateWindowExA(0, "Marti", "Little Fighter 2", 0x10cb0000,
                                CW_USEDEFAULT, 5, DAT_0044d014, DAT_0044d018,
                                NULL, NULL, hInstance, NULL);
    if (hWnd == NULL) {
        return NULL;
    }
    UpdateWindow(hWnd);
    return hWnd;
}

// FUNCTION: LF2 0x00401bf0
HWND FUN_00401bf0(HINSTANCE hInstance, WNDPROC lpfnWndProc)
{
    WNDCLASSA wc;
    memset(&wc, 0, sizeof(wc));
    wc.style = CS_VREDRAW | CS_HREDRAW;
    wc.lpfnWndProc = lpfnWndProc;
    wc.cbClsExtra = 0;
    wc.cbWndExtra = 0;
    wc.hInstance = hInstance;
    wc.hIcon = LoadIconA(hInstance, (LPCSTR)0x7f00);
    wc.hbrBackground = NULL;
    wc.lpszMenuName = "Marti";
    wc.lpszClassName = "Marti";
    RegisterClassA(&wc);

    int nHeight = GetSystemMetrics(SM_CYSCREEN);
    int nWidth = GetSystemMetrics(SM_CXSCREEN);
    return CreateWindowExA(WS_EX_TOPMOST, "Marti", "Little Fighter 2", WS_POPUP,
                           0, 0, nWidth, nHeight, NULL, NULL, hInstance, NULL);
}

#else

// FUNCTION: LF2 0x00401ae0
void FUN_00401ae0(void) { FUN_00401a80(); }
// FUNCTION: LF2 0x00401b00
HWND FUN_00401b00(void *hInstance, void *lpfnWndProc) { (void)hInstance; (void)lpfnWndProc; return NULL; }
// FUNCTION: LF2 0x00401bf0
HWND FUN_00401bf0(void *hInstance, void *lpfnWndProc) { (void)hInstance; (void)lpfnWndProc; return NULL; }

#endif

static int lf2_toggle_parity_bit(int val)
{
    int flipped = (1 - val) & (int)0x80000001U;
    if (flipped < 0) {
        flipped = ((flipped - 1) | (int)0xfffffffeU) + 1;
    }
    return flipped;
}

// FUNCTION: LF2 0x004236d0
void FUN_004236d0(void)
{
#ifdef _WIN32
    EnterCriticalSection(&DAT_004554a4);
#endif
    if (DAT_00458424 != 2) {
#ifdef _WIN32
        LeaveCriticalSection(&DAT_004554a4);
#endif
        return;
    }

    DAT_00458424 = 0;
    if (DAT_0044d778 < DAT_0044d77c) {
        DAT_0044d784 = lf2_toggle_parity_bit(DAT_0044d784);
        int ok = FUN_0043c780();
        if (ok == 0) {
            DAT_0044d784 = lf2_toggle_parity_bit(DAT_0044d784);
            ok = FUN_0043c780();
        } else {
            if (FUN_0043cc60() != 0) {
                goto copy_timestamp;
            }
            DAT_0044d784 = lf2_toggle_parity_bit(DAT_0044d784);
            ok = FUN_0043c780();
        }
        if (ok == 0 || FUN_0043cc60() == 0) {
            FUN_0043c690();
            FUN_0043c710();
#ifdef _WIN32
            LeaveCriticalSection(&DAT_004554a4);
#endif
            return;
        }
    }

copy_timestamp:
    for (int i = 0;; ++i) {
        char ch = DAT_00458350[i];
        DAT_004527b0[i] = ch;
        if (ch == '\0') break;
    }
    FUN_0043c710();
#ifdef _WIN32
    LeaveCriticalSection(&DAT_004554a4);
#endif
}

// FUNCTION: LF2 0x004237e0
void FUN_004237e0(void)
{
    if (DAT_0044d788 != -99 && strcmp(DAT_004527b0, "now") != 0) {
        if (strcmp(DAT_004527b0, DAT_00451d48) > 0) {
            return;
        }
    }
    FUN_0043c450();
}
