; Function: fkey_f1_pause (FUN_00416dd0)
; Entry: 0x00416dd0
; Size: 31 bytes

FUN_00416dd0:
00416dd0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416dd4  833800                    CMP dword ptr [EAX],0x0
00416dd7  7515                      JNZ LAB_00416dee
00416dd9  b801000000                MOV EAX,0x1
00416dde  2b05fc0b4500              SUB EAX,dword ptr [DAT_00450bfc]  ; DAT_00450bfc
00416de4  a360fb4400                MOV [DAT_0044fb60],EAX  ; DAT_0044fb60
00416de9  a3b0fc4400                MOV [DAT_0044fcb0],EAX  ; DAT_0044fcb0
LAB_00416dee:
00416dee  c3                        RET
