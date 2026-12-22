#include "legacy_types.h"
#include "legacy_globals.h"

// Active class instance pointer (passed via ECX in MSVC __thiscall)
void *in_ECX = NULL;

// Synthetic SEH scope handlers and pointers
undefined1 LAB_004462a8 = 0;
undefined1 LAB_00445d30 = 0;
undefined1 LAB_0044619c = 0;
void *ExceptionList = NULL;

// Global constants and data buffers (.rdata verified from lf2.exe)
// GLOBAL: LF2 0x00447744
const char DAT_00447744[16] = "bgm\\main.wma";
// GLOBAL: LF2 0x0044d02c
int   DAT_0044d02c = 1;
// GLOBAL: LF2 0x0044d788
int   DAT_0044d788 = -99;
// GLOBAL: LF2 0x0044d78c
void *DAT_0044d78c = (void *)(intptr_t)794;
// GLOBAL: LF2 0x0044d790
void *DAT_0044d790 = (void *)(intptr_t)550;
// GLOBAL: LF2 0x0044dce4
int   DAT_0044dce4 = 1;
// GLOBAL: LF2 0x0044eea4
uint  DAT_0044eea4 = 0xbb40e64eu;
// GLOBAL: LF2 0x0044eecc
int   DAT_0044eecc = 0;
int   DAT_0044f620 = 0;
// GLOBAL: LF2 0x0044f628
char  DAT_0044f628[500] = {0};
// GLOBAL: LF2 0x0044f81c
int   DAT_0044f81c = 0;
// GLOBAL: LF2 0x0044f820
int   DAT_0044f820 = 0;
// Zero-initialized .bss in lf2.exe (>= 0x0044f000); populated at runtime by FUN_00422ac0
// GLOBAL: LF2 0x0044ff90
unsigned char DAT_0044ff90[3001] = {0};
int   DAT_00450bcc = 0;
int   DAT_00450bd0 = 0;
int   DAT_00450be4 = 0;
int   DAT_00450bec = 0;
int   DAT_00450bf0 = 0;
int   DAT_00450bf4 = 0;
int   DAT_00450bf8 = 0;
int   DAT_00450c34 = 0;
int   DAT_00451b60_arr[8] = {0};
int   DAT_00451b68_arr[8] = {0};
char  DAT_00451d48[64] = {0};
int   DAT_00451dac = 0;
intptr_t DAT_00452948_arr[400] = {0};
intptr_t DAT_00451db0[80] = {0};
intptr_t DAT_00453e0c = 0;
HWND  DAT_004546f4 = NULL;
char  DAT_00455378[300] = {0};
char  DAT_004553e8 = 0;
char  DAT_004553e9 = 0;
char  DAT_004553ea = 0;
// GLOBAL: LF2 0x004554a4
#ifdef _WIN32
CRITICAL_SECTION DAT_004554a4 = {0};
#else
uint8_t DAT_004554a4[64] = {0};
#endif
int   DAT_004554c0 = 0;
intptr_t DAT_00455608 = 0;
intptr_t DAT_00455634 = 0;
// GLOBAL: LF2 0x00455638
char  DAT_00455638[8000] = {0};
intptr_t DAT_00457578 = 0;
intptr_t DAT_00457584 = 0;
uintptr_t DAT_00458348 = 0;
char  DAT_00458350[64] = {0};
// GLOBAL: LF2 0x00458420
intptr_t DAT_00458420 = 0;
// GLOBAL: LF2 0x00458424
int   DAT_00458424 = 0;
// GLOBAL: LF2 0x0044d778
int   DAT_0044d778 = -99;
// GLOBAL: LF2 0x0044d77c
int   DAT_0044d77c = -99;
void *DAT_00458430 = NULL;
int   DAT_00458438 = 0;
// GLOBAL: LF2 0x00458440
lf2_net_lobby_input_t lf2_net_lobby_input = {0};
void *DAT_00458580 = NULL;
int   DAT_004589b4 = 0;
int   DAT_004589b8 = 0;
int   DAT_004589bc = 0;
int   DAT_004589c0 = 0;
int   DAT_004589c8 = 0;
int   DAT_004593a0 = 0;
int   DAT_004593a4 = 0;

// Menu and Tournament globals (.rdata verified from lf2.exe)
// Encoded with +(i & 3); decodes to "http://www.LittleFighter.com"
// GLOBAL: LF2 0x00449204
const uint8_t DAT_00449204[32] = {
    0x68, 0x75, 0x76, 0x73, 0x3a, 0x30, 0x31, 0x7a,
    0x77, 0x78, 0x30, 0x4f, 0x69, 0x75, 0x76, 0x6f,
    0x65, 0x47, 0x6b, 0x6a, 0x68, 0x75, 0x67, 0x75,
    0x2e, 0x64, 0x71, 0x70, 0x00, 0x00, 0x00, 0x00
};
// Encoded with +(i & 3); decodes to "1999-2008, all rights reserved"
// GLOBAL: LF2 0x004498b8
const uint8_t DAT_004498b8[32] = {
    0x31, 0x3a, 0x3b, 0x3c, 0x2d, 0x33, 0x32, 0x33,
    0x38, 0x2d, 0x22, 0x64, 0x6c, 0x6d, 0x22, 0x75,
    0x69, 0x68, 0x6a, 0x77, 0x73, 0x21, 0x74, 0x68,
    0x73, 0x66, 0x74, 0x79, 0x65, 0x65, 0x00, 0x00
};
// Encoded with +(i & 3); decodes to "by Marti Wong, Starsky Wong"
// GLOBAL: LF2 0x004498d8
const uint8_t DAT_004498d8[28] = {
    0x62, 0x7a, 0x22, 0x50, 0x61, 0x73, 0x76, 0x6c,
    0x20, 0x58, 0x71, 0x71, 0x67, 0x2d, 0x22, 0x56,
    0x74, 0x62, 0x74, 0x76, 0x6b, 0x7a, 0x22, 0x5a,
    0x6f, 0x6f, 0x69, 0x00
};
// GLOBAL: LF2 0x00449a30
const char DAT_00449a30[8] = "Easy";
// GLOBAL: LF2 0x0044d024
int   DAT_0044d024 = 100;
// GLOBAL: LF2 0x0044d028
int   DAT_0044d028 = 1;
// GLOBAL: LF2 0x0044d030
int   DAT_0044d030 = 1;
// GLOBAL: LF2 0x0044d034
int   DAT_0044d034 = 1;
// GLOBAL: LF2 0x0044d03c
int   DAT_0044d03c = 30;
// GLOBAL: LF2 0x0044d080
int   DAT_0044d080 = 500;
// GLOBAL: LF2 0x0044d084
int   DAT_0044d084 = 500;
// GLOBAL: LF2 0x0044d088
int   DAT_0044d088 = 500;
// GLOBAL: LF2 0x0044d08c
int   DAT_0044d08c = 500;
// GLOBAL: LF2 0x0044d090
int   DAT_0044d090 = 500;
// GLOBAL: LF2 0x0044d094
int   DAT_0044d094 = 500;
// GLOBAL: LF2 0x0044d098
int   DAT_0044d098 = 500;
// GLOBAL: LF2 0x0044d09c
int   DAT_0044d09c = 500;
// GLOBAL: LF2 0x0044d0a0
int   DAT_0044d0a0 = -1;
// GLOBAL: LF2 0x0044d0a4
int   DAT_0044d0a4 = -1;
// GLOBAL: LF2 0x0044d0a8
int   DAT_0044d0a8 = -1;
// GLOBAL: LF2 0x0044d0ac
int   DAT_0044d0ac = -1;
// GLOBAL: LF2 0x0044d0b0
int   DAT_0044d0b0 = -1;
// GLOBAL: LF2 0x0044d0b4
int   DAT_0044d0b4 = -1;
// GLOBAL: LF2 0x0044d0b8
int   DAT_0044d0b8 = -1;
// GLOBAL: LF2 0x0044d0bc
int   DAT_0044d0bc = -1;
// GLOBAL: LF2 0x0044d0c0
int   DAT_0044d0c0 = -1;
// GLOBAL: LF2 0x0044d0c4
int   DAT_0044d0c4 = -1;
// GLOBAL: LF2 0x0044d0c8
int   DAT_0044d0c8 = -1;
// GLOBAL: LF2 0x0044d0cc
int   DAT_0044d0cc = -1;
// GLOBAL: LF2 0x0044d0d0
int   DAT_0044d0d0 = -1;
// GLOBAL: LF2 0x0044d0d4
int   DAT_0044d0d4 = -1;
// GLOBAL: LF2 0x0044d0d8
int   DAT_0044d0d8 = -1;
// GLOBAL: LF2 0x0044d0dc
int   DAT_0044d0dc = -1;
// GLOBAL: LF2 0x0044d0e0
int   DAT_0044d0e0 = 0;
// GLOBAL: LF2 0x0044d0e4
int   DAT_0044d0e4 = 1;
// GLOBAL: LF2 0x0044d0e8
int   DAT_0044d0e8 = 2;
// GLOBAL: LF2 0x0044d0ec
int   DAT_0044d0ec = 3;
// GLOBAL: LF2 0x0044d0f0
int   DAT_0044d0f0 = 4;
// GLOBAL: LF2 0x0044d0f4
int   DAT_0044d0f4 = 5;
// GLOBAL: LF2 0x0044d0f8
int   DAT_0044d0f8 = 6;
// GLOBAL: LF2 0x0044d0fc
int   DAT_0044d0fc = 7;
// GLOBAL: LF2 0x0044d120
int   DAT_0044d120_arr[14] = { 4, 34, 34, 4, 4, 35, 64, 4, 4, 38, 124, 4, 4, 34 };
// GLOBAL: LF2 0x0044d158
int   DAT_0044d158_arr[112] = {
    235, 221, 235, 217, 265, 182, 265, 178, 325, 140, 325, 136, 445, 102,
    295, 221, 265, 217, 265, 182, 265, 178, 325, 140, 325, 136, 445, 102,
    355, 221, 355, 217, 385, 182, 325, 178, 325, 140, 325, 136, 445, 102,
    415, 221, 385, 217, 385, 182, 325, 178, 325, 140, 325, 136, 445, 102,
    475, 221, 475, 217, 505, 182, 505, 178, 565, 140, 445, 136, 445, 102,
    535, 221, 505, 217, 505, 182, 505, 178, 565, 140, 445, 136, 445, 102,
    595, 221, 595, 217, 625, 182, 565, 178, 565, 140, 445, 136, 445, 102,
    655, 221, 625, 217, 625, 182, 565, 178, 565, 140, 445, 136, 445, 102
};
// GLOBAL: LF2 0x0044d318
int   DAT_0044d318 = 1;
// GLOBAL: LF2 0x0044d31c
int   DAT_0044d31c = 120;
// GLOBAL: LF2 0x0044d380
int   DAT_0044d380 = 1;
// GLOBAL: LF2 0x0044d384
int   DAT_0044d384 = 1;
// GLOBAL: LF2 0x0044d758
int   DAT_0044d758 = 100;
// GLOBAL: LF2 0x0044d75c
int   DAT_0044d75c = 100;
// GLOBAL: LF2 0x0044d780
int   DAT_0044d780 = -1;
// GLOBAL: LF2 0x0044f1ae
char  DAT_0044f1ae = 0;
char  DAT_0044f1af = 0;
// GLOBAL: LF2 0x0044f1b0
int   DAT_0044f1b0 = 0;
// GLOBAL: LF2 0x0044f208
char  DAT_0044f208[4] = {0};
char  DAT_0044fb74 = 0;
char  DAT_0044fd98[260] = {0};
// GLOBAL: LF2 0x0044d040
uint8_t DAT_0044d040[24] = {
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0
};
int   DAT_0044fb20[100] = {0};
// Zero-initialized .bss in lf2.exe; seeded to -1 for standalone test harness parity
int   DAT_00450b4c[8] = {-1, -1, -1, -1, -1, -1, -1, -1};
int   DAT_00450b80 = 0;
// GLOBAL: LF2 0x00453fd0
uint8_t DAT_00453fd0_raw[4 * sizeof(lf2_joy_slot_t)] = {0};
int   DAT_00450b6c = 0;
int   DAT_00450b70 = 0;
int   DAT_00450b74 = 0;
int   DAT_00450b78 = 0;
int   DAT_00450b7c = 0;
int   DAT_00450c00 = 0;
int   DAT_00450b84 = 0;
int   DAT_00450b88 = 0;
int   DAT_00450bbc = 0;
int   DAT_00450c04 = 0;
int   DAT_00450c08 = 0;
int   DAT_00450c0c = 0;
int   DAT_00450c10 = 0;
int   DAT_00450c14 = 0;
int   DAT_00450c18 = 0;
int   DAT_00450c1c = 0;
int   DAT_00450c20 = 0;
int   DAT_00450c24 = 0;
int   DAT_00450c28 = 0;
int   DAT_00450c2c = 0;
int   DAT_00450c30 = 0;
intptr_t DAT_004511ac = 0;
int   DAT_004512d0 = 0;
int   DAT_004512d4 = 0;
int   DAT_004512d8 = 0;
int   DAT_004512dc = 0;
int   DAT_004512e0 = 0;
int   DAT_004512e4 = 0;
int   DAT_004512e8 = 0;
int   DAT_004512ec = 0;
int   DAT_004512f0 = 0;
int   DAT_004512f4 = 0;
int   DAT_004512f8 = 0;
int   DAT_004512fc = 0;
int   DAT_00451300 = 0;
int   DAT_00451304 = 0;
int   DAT_00451308 = 0;
int   DAT_0045130c = 0;
int   DAT_00451310 = 0;
int   DAT_00451314 = 0;
int   DAT_00451318 = 0;
int   DAT_0045131c = 0;
int   DAT_00451320 = 0;
int   DAT_00451320_buf[7] = {0};
int   DAT_00451340 = 0;
int   DAT_00451344 = 0;
int   DAT_00451348 = 0;
int   DAT_0045134c = 0;
int   DAT_00451350 = 0;
int   DAT_00451354 = 0;
int   DAT_00451358 = 0;
int   DAT_0045135c = 0;
int   DAT_00451360 = 0;
int   DAT_00451364 = 0;
int   DAT_00451368 = 0;
int   DAT_0045136c = 0;
int   DAT_00451370 = 0;
int   DAT_00451374 = 0;
int   DAT_00451378 = 0;
int   DAT_0045137c = 0;
int   DAT_00451380 = 0;
int   DAT_00451384 = 0;
int   DAT_00451388 = 0;
int   DAT_0045138c = 0;
int   DAT_00451390 = 0;
int   DAT_00451394 = 0;
int   DAT_00451398 = 0;
int   DAT_0045139c = 0;
int   DAT_004513a0 = 0;
int   DAT_004513a4 = 0;
int   DAT_004513a8 = 0;
int   DAT_004513ac = 0;
int   DAT_004513b0 = 0;
int   DAT_004513b4 = 0;
int   DAT_004513b8 = 0;
int   DAT_004513bc = 0;
int   DAT_004513c0 = 0;
int   DAT_004513c4 = 0;
int   DAT_004513c8 = 0;
int   DAT_004513cc = 0;
int   DAT_004513d0 = 0;
int   DAT_004513d4 = 0;
int   DAT_004513d8 = 0;
int   DAT_004513dc = 0;
int   DAT_004513e0 = 0;
int   DAT_004513e4 = 0;
int   DAT_004513e8 = 0;
int   DAT_00451b74 = 0;
int   DAT_00451b78 = 0;
int   DAT_00451b7c = 0;
int   DAT_00453cdc = 0;
int   DAT_00453da4 = 0;
int   DAT_004546f0 = 0;
int   DAT_0045757c = 0;
int   DAT_00457580 = 0;
int   DAT_00458428 = 0;
int   DAT_0045842c = 0;
int   DAT_00458434 = 0;
intptr_t DAT_004588ac = 0;

// Battle Mode, 2on2 Tournament & Army Skirmish Globals (.data verified from lf2.exe)
// GLOBAL: LF2 0x0044d100
int   DAT_0044d100 = 1;
// GLOBAL: LF2 0x0044d104
int   DAT_0044d104 = 1;
// GLOBAL: LF2 0x0044d108
int   DAT_0044d108 = 2;
// GLOBAL: LF2 0x0044d10c
int   DAT_0044d10c = 2;
// GLOBAL: LF2 0x0044d110
int   DAT_0044d110 = 3;
// GLOBAL: LF2 0x0044d114
int   DAT_0044d114 = 3;
// GLOBAL: LF2 0x0044d118
int   DAT_0044d118 = 4;
// GLOBAL: LF2 0x0044d11c
int   DAT_0044d11c = 4;
// GLOBAL: LF2 0x0044d320
dat_0044d320_t DAT_0044d320 = { .val = 120 };
// GLOBAL: LF2 0x0044d324
int   DAT_0044d324_arr[10] = { 1, 2, 4, 5, 6, 11, 9, 10, 8, 7 };
// GLOBAL: LF2 0x0044d34c
int   DAT_0044d34c = -1;
// GLOBAL: LF2 0x0044d350
int   DAT_0044d350_arr[11] = { 30, 31, 33, 34, 39, 32, 35, 36, 37, 122, 123 };
// GLOBAL: LF2 0x0044d37c
int   DAT_0044d37c = 11;
// Battle Mode preset total counts: 5 presets x 11 units plus trailing zero
// GLOBAL: LF2 0x0044d388
int   DAT_0044d388_arr[56] = {
    20, 20,  8,  8,  8, 2, 2, 3, 2, 10, 10,
    42, 42,  2,  8,  0, 0, 0, 3, 0, 10, 10,
     0, 20, 12, 12,  0, 0, 8, 3, 0, 10, 10,
    20,  0,  4,  0, 10, 8, 0, 3, 6, 10, 10,
     0,  0,  0,  0,  0, 9, 8, 3, 8, 10, 10,
     0
};
// Battle Mode preset active counts: 5 presets x 11 units plus trailing zero
// GLOBAL: LF2 0x0044d468
int   DAT_0044d468_arr[56] = {
     7,  7, 4, 4, 4, 1, 1, 1, 1, 3, 3,
    20, 20, 1, 4, 0, 0, 0, 1, 0, 3, 3,
     0, 10, 6, 6, 0, 0, 4, 1, 1, 3, 3,
    10,  0, 2, 0, 5, 4, 0, 1, 3, 3, 3,
     0,  0, 0, 0, 0, 6, 4, 1, 4, 3, 3,
     0
};
// GLOBAL: LF2 0x0044d548
int   DAT_0044d548_arr[22] = {
    30, 30, 10, 10, 10, 7, 7, 3, 3, 15, 15,
    30, 30, 10, 10, 10, 7, 7, 3, 3, 15, 15
};
// GLOBAL: LF2 0x0044d5a0
int   DAT_0044d5a0_arr[22] = {
    10, 10, 5, 5, 5, 3, 3, 1, 1, 3, 3,
    10, 10, 5, 5, 5, 3, 3, 1, 1, 3, 3
};
// GLOBAL: LF2 0x0044d5f8
int   DAT_0044d5f8_arr[22] = {
    30, 30, 10, 10, 10, 7, 7, 3, 3, 15, 15,
    30, 30, 10, 10, 10, 7, 7, 3, 3, 15, 15
};
// GLOBAL: LF2 0x0044d650
int   DAT_0044d650_arr[22] = {
    10, 10, 5, 5, 5, 3, 3, 1, 1, 3, 3,
    10, 10, 5, 5, 5, 3, 3, 1, 1, 3, 3
};
// GLOBAL: LF2 0x0044d6a8
int   DAT_0044d6a8_arr[22] = {
    10, 10, 4, 4, 0, 0, 1, 1, 0, 5, 5,
    10, 10, 4, 4, 0, 0, 1, 1, 0, 5, 5
};
// GLOBAL: LF2 0x0044d700
int   DAT_0044d700_arr[22] = {
    3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1,
    3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1
};
// GLOBAL: LF2 0x0044d754
int   DAT_0044d754 = 1;
// GLOBAL: LF2 0x0044d760
int   DAT_0044d760 = 10;
// GLOBAL: LF2 0x0044d764
int   DAT_0044d764 = 45;
// GLOBAL: LF2 0x0044d768
int   DAT_0044d768 = 33;
// GLOBAL: LF2 0x0044d76c
void *DAT_0044d76c = (void *)(intptr_t)2;
// GLOBAL: LF2 0x0044d770
int   DAT_0044d770 = 6;
// GLOBAL: LF2 0x0044d774
int   DAT_0044d774 = 1;
int   DAT_0044f880 = 0;
uint  DAT_0044fb6c = 0;
int   DAT_00450b94 = 0;
int   DAT_00450b98 = 0;
int   DAT_00450b9c = 0;
int   DAT_00450ba0 = 0;
int   DAT_00450ba4 = 0;
int   DAT_00450ba8 = 0;
int   DAT_00450bac = 0;
int   DAT_00450bb0 = 0;
int   DAT_00450bb4 = 0;
int   DAT_00450bc4 = 0;
int   DAT_00450bc8 = 0;
int   DAT_00450bdc = 0;
uintptr_t DAT_004511a0 = 0;
int   DAT_004513ec = 0;
int   DAT_004513ec_buf[3] = {0};
int   DAT_004513f0 = 0;
int   DAT_004513f0_buf[3] = {0};
int   DAT_004513f4 = 0;
int   DAT_004513f4_buf[3] = {0};
int   DAT_004513f8 = 0;
int   DAT_004513f8_buf[3] = {0};
int   DAT_004513fc = 0;
int   DAT_00451400 = 0;
int   DAT_00451404 = 0;
int   DAT_00451408 = 0;
int   DAT_0045140c = 0;
int   DAT_00451410 = 0;
int   DAT_00451414 = 0;
char  DAT_00451418 = 0;
char  DAT_00451419[255] = {0};
int   DAT_004514e0 = 0;
int   DAT_004514e0_buf[399] = {0};
int   DAT_00451b30 = 0;
int   DAT_00451b34 = 0;
uintptr_t DAT_00451b38 = 0;
uintptr_t DAT_00451b38_buf[9] = {0};
int   DAT_00451b64 = 0;
uintptr_t DAT_00451190 = 0;
int   DAT_00451b20 = 0;
int   DAT_00451b24 = 0;
int   DAT_00451b28 = 0;
int   DAT_00451b2c = 0;
int   DAT_00451b6c = 0;
int   DAT_00451b70 = 0;
int   DAT_00451b80 = 0;
int   DAT_00451b84 = 0;
int   DAT_00451b88 = 0;
int   DAT_00451b8c = 0;
int   DAT_00451b90 = 0;
int   DAT_00451b90_buf[3] = {0};
int   DAT_00451b98 = 0;
int   DAT_00451b98_buf[3] = {0};
int   DAT_00451b9c = 0;
int   DAT_00451b9c_buf[3] = {0};
int   DAT_00451ba0 = 0;
int   DAT_00451ba4 = 0;
int   DAT_00451ba8 = 0;
uintptr_t DAT_00451bac = 0;
uintptr_t DAT_00451bb0 = 0;

// Phase 17: Options & Control Configuration Globals
// GLOBAL: LF2 0x0044d060
int   DAT_0044d060 = 1;
// GLOBAL: LF2 0x0044d064
int   DAT_0044d064 = -2;
// GLOBAL: LF2 0x0044d068
int   DAT_0044d068 = 1;
// GLOBAL: LF2 0x0044d784
int   DAT_0044d784 = -99;
int   DAT_00450b48 = 0;
int   DAT_004511e0 = 0;
int   DAT_004511c8 = 0;
char* DAT_004511c4 = NULL;
int   DAT_0044fb70[80] = {0};
char  DAT_0044fcc0[88] = {0};
char  DAT_0044fd18[100] = {0};
char  DAT_0044f890[100] = {0};
char  DAT_0044f900[400] = {0};
// Zero-initialized .bss in lf2.exe; defaulted to key-up ASCII 'u' for standalone test parity
char  DAT_00455388 = 'u';

// Phase 19: BGM Streaming & Audio Globals
// GLOBAL: LF2 0x0044d010
int   DAT_0044d010 = 1;
// GLOBAL: LF2 0x0044d000
int   DAT_0044d000 = 100;
int   DAT_0044f18c = 0;
int   DAT_0044f190 = 0;
char  DAT_0044ef04[260] = {0};
char  DAT_0044eed0[260] = {0};
// Zero-initialized .bss in lf2.exe; populated at runtime
char  DAT_0044f128[64] = "Random";
char  DAT_0044f060[260] = {0};
void* DAT_0044f040 = NULL;
void* DAT_0044f044 = NULL;
void* DAT_0044f048 = NULL;
void* DAT_0044f04c = NULL;
int   DAT_00450be8 = 0;
int   DAT_00450bfc = 0;
// Zero-initialized .bss in lf2.exe; defaulted to key-up ASCII 'u' for standalone test parity
char  DAT_004553f2 = 'u';
char  DAT_004553f3 = 'u';
int   DAT_00457588[400] = {0};
int   DAT_00457bc8[400] = {0};
int   DAT_00452170[400] = {0};
int   DAT_00453e10[400] = {0};
int   DAT_004527e8[400] = {0};
int   DAT_004554c8[400] = {0};

// AI Difficulty & Decision Globals
int   DAT_0044f604 = 0;
int   DAT_0044f608 = 0;
int   DAT_0044f60c = 0;
int   DAT_0044f610 = 0;
int   DAT_0044f614 = 0;
int   DAT_0044f618 = 0;
int   DAT_0044f61c = 0;
int   lf2_bg_zmin = 0;
int   lf2_bg_zmax = 400;

// Master Battle Frame Loop, Replay & Sound Tracking Globals
// GLOBAL: LF2 0x0044d020
int   DAT_0044d020 = 10;
// GLOBAL: LF2 0x0044d05c
int   DAT_0044d05c = 1;
uint8_t DAT_0044f198[24] = {0};
uintptr_t DAT_0044f46c = 0;
int   DAT_0044fb60 = 0;
int   DAT_0044fcb0 = 0;
int   DAT_00450b8c = 0;
int   DAT_00450b90 = 0;
int   DAT_00450bb8 = 0;
int   DAT_00450bc0 = 0;
int   DAT_00450bd4 = 0;
int   DAT_00450bd8 = 0;
int   DAT_0045115c = 0;
int   DAT_00451160 = 0;
char  DAT_00455470 = 'u';
char  DAT_00455471 = 'u';
int   DAT_0045877c = 0;
char  DAT_00458850[88] = {0};
char  DAT_004587e8[100] = {0};
char  DAT_00458588[400] = {0};
char  DAT_00458780[100] = {0};
int   lf2_last_item_pan[400] = {0};
int   lf2_last_item_vol[400] = {0};
int   lf2_last_item_played[400] = {0};
int   lf2_last_fixed_pan[80] = {0};
int   lf2_last_fixed_vol[80] = {0};
int   lf2_last_fixed_played[80] = {0};

// Graphics, Windowing, Frame Debugger, Ad Banner & HUD Globals
// GLOBAL: LF2 0x0044d014
int   DAT_0044d014 = 800;
// GLOBAL: LF2 0x0044d018
int   DAT_0044d018 = 575;
// GLOBAL: LF2 0x0044d01c
int   DAT_0044d01c = 1;
// GLOBAL: LF2 0x00453ccc
#ifdef _WIN32
RECT  DAT_00453ccc = {0};
#else
int32_t DAT_00453ccc[4] = {0};
#endif
// GLOBAL: LF2 0x0044f824
intptr_t DAT_0044f824 = 0;
// GLOBAL: LF2 0x0044f828
int   DAT_0044f828 = 0;
// GLOBAL: LF2 0x0044f82c
int   DAT_0044f82c = 0;
// GLOBAL: LF2 0x0044f830
int   DAT_0044f830 = 0;
// GLOBAL: LF2 0x0044f834
int   DAT_0044f834 = 0;
// GLOBAL: LF2 0x0044f838
int   DAT_0044f838 = 0;
// GLOBAL: LF2 0x0044f83c
int   DAT_0044f83c = 0;
// GLOBAL: LF2 0x0044f840
int   DAT_0044f840 = 0;
// GLOBAL: LF2 0x0044f844
int   DAT_0044f844 = 0;
// GLOBAL: LF2 0x0044f848
int   DAT_0044f848 = 0;
// GLOBAL: LF2 0x0044f84c
int   DAT_0044f84c = 0;
// GLOBAL: LF2 0x0044f850
int   DAT_0044f850 = 0;
// GLOBAL: LF2 0x0044f854
int   DAT_0044f854 = 0;
// GLOBAL: LF2 0x0044f858
int   DAT_0044f858 = 0;
// GLOBAL: LF2 0x0044f85c
int   DAT_0044f85c = 0;
// GLOBAL: LF2 0x0044f860
int   DAT_0044f860 = 0;
// GLOBAL: LF2 0x0044f864
int   DAT_0044f864 = 0;
// GLOBAL: LF2 0x0044f868
int   DAT_0044f868 = 0;
// GLOBAL: LF2 0x0044f86c
int   DAT_0044f86c = 0;
// GLOBAL: LF2 0x0044f870
void *DAT_0044f870 = NULL;
// GLOBAL: LF2 0x0044f874
uint  DAT_0044f874 = 0;
// GLOBAL: LF2 0x004527e4
int   DAT_004527e4 = 0;

// GLOBAL: LF2 0x00450c38
char  DAT_00450c38_buf[64] = {0};
// GLOBAL: LF2 0x00450e30
char  DAT_00450e30[104] = {0};
// GLOBAL: LF2 0x00450e98
char  DAT_00450e98[104] = {0};
// GLOBAL: LF2 0x00450f60
char  DAT_00450f60_buf[16] = {0};
// GLOBAL: LF2 0x00451bb8
char  DAT_00451bb8_buf[64] = {0};
// GLOBAL: LF2 0x00451c80
char  DAT_00451c80_buf[64] = {0};

// GLOBAL: LF2 0x004527b0
char  DAT_004527b0[64] = {0};
// GLOBAL: LF2 0x00453c68
char  DAT_00453c68[120] = {0};
// GLOBAL: LF2 0x00453d40
char  DAT_00453d40[100] = {0};
// GLOBAL: LF2 0x00453da8
char  DAT_00453da8[100] = {0};
// GLOBAL: LF2 0x004554bc
int   DAT_004554bc = 0;
// GLOBAL: LF2 0x00458418
uint  DAT_00458418 = 0;
// GLOBAL: LF2 0x0045841c
int   DAT_0045841c = 0;
// GLOBAL: LF2 0x004511b4
int   DAT_004511b4 = 0;
// GLOBAL: LF2 0x004511b8
int   DAT_004511b8 = 0;
// GLOBAL: LF2 0x004511bc
int   DAT_004511bc = 0;
// GLOBAL: LF2 0x004511c0
uint  DAT_004511c0 = 0;
// GLOBAL: LF2 0x00451170
intptr_t DAT_00451170 = 0;
// GLOBAL: LF2 0x0045117c
intptr_t DAT_0045117c = 0;
// GLOBAL: LF2 0x00451188
intptr_t DAT_00451188 = 0;
// GLOBAL: LF2 0x00458578
int   DAT_00458578 = 0;
// GLOBAL: LF2 0x0045857c
int   DAT_0045857c = 0;

// GLOBAL: LF2 0x00454a18
char  DAT_00454a18_arr[24][100] = {{0}};
// GLOBAL: LF2 0x004583b8
int   DAT_004583b8_arr[24] = {0};
// GLOBAL: LF2 0x00453c08
int   DAT_00453c08_arr[24] = {0};
// GLOBAL: LF2 0x00453f70
int   DAT_00453f70_arr[24] = {0};
// GLOBAL: LF2 0x00453ce0
int   DAT_00453ce0_arr[24] = {0};

// GLOBAL: LF2 0x004546f8
char  DAT_004546f8_arr[8][100] = {{0}};
// GLOBAL: LF2 0x00452928
int   DAT_00452928_arr[8] = {0};
// GLOBAL: LF2 0x004546d0
int   DAT_004546d0_arr[8] = {0};
// GLOBAL: LF2 0x00453f50
int   DAT_00453f50_arr[8] = {0};

// COMPAT: LF2 0x004450d0
int FUN_004450d0(void) {
    return 0;
}
