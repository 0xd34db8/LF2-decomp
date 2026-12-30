; Function: ddraw_restore (FUN_0043e890)
; Entry: 0x0043e890
; Size: 69 bytes

FUN_0043e890:
0043e890  e8cbffffff                CALL FUN_0043e860  ; FUN_0043e860
0043e895  85c0                      TEST EAX,EAX
0043e897  7d3b                      JGE LAB_0043e8d4
0043e899  c7053484450001000000      MOV dword ptr [DAT_00458434],0x1  ; DAT_00458434
0043e8a3  e83832fcff                CALL FUN_00401ae0  ; FUN_00401ae0
0043e8a8  e823d5ffff                CALL FUN_0043bdd0  ; FUN_0043bdd0
0043e8ad  85c0                      TEST EAX,EAX
0043e8af  7d0b                      JGE LAB_0043e8bc
0043e8b1  68c49e4400                PUSH s_Reinitialization_failed._00449ec4  ; s_Reinitialization_failed._00449ec4, str="Reinitialization failed.\n"
0043e8b6  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
LAB_0043e8bc:
0043e8bc  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
0043e8c1  6a05                      PUSH 0x5
0043e8c3  50                        PUSH EAX
0043e8c4  ff150c724400              CALL dword ptr [PTR_ShowWindow_0044720c]  ; PTR_ShowWindow_0044720c
0043e8ca  c7053484450000000000      MOV dword ptr [DAT_00458434],0x0  ; DAT_00458434
LAB_0043e8d4:
0043e8d4  c3                        RET
