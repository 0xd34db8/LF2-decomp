; Function: init_display (FUN_0043bec0)
; Entry: 0x0043bec0
; Size: 67 bytes

FUN_0043bec0:
0043bec0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0043bec4  a3c0544500                MOV [DAT_004554c0],EAX  ; DAT_004554c0
0043bec9  e802ffffff                CALL FUN_0043bdd0  ; FUN_0043bdd0
0043bece  85c0                      TEST EAX,EAX
0043bed0  7d1c                      JGE LAB_0043beee
0043bed2  6a00                      PUSH 0x0
0043bed4  68a0764400                PUSH s_ERROR_004476a0  ; s_ERROR_004476a0, str="ERROR"
0043bed9  68309f4400                PUSH s_DirectDraw_Init_FAILED_00449f30  ; s_DirectDraw_Init_FAILED_00449f30, str="DirectDraw Init FAILED"
0043bede  6a00                      PUSH 0x0
0043bee0  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0043bee6  e8f55bfcff                CALL FUN_00401ae0  ; FUN_00401ae0
0043beeb  33c0                      XOR EAX,EAX
0043beed  c3                        RET
LAB_0043beee:
0043beee  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0043bef4  6a05                      PUSH 0x5
0043bef6  51                        PUSH ECX
0043bef7  ff150c724400              CALL dword ptr [PTR_ShowWindow_0044720c]  ; PTR_ShowWindow_0044720c
0043befd  b801000000                MOV EAX,0x1
0043bf02  c3                        RET
