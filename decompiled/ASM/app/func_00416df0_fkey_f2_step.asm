; Function: fkey_f2_step (FUN_00416df0)
; Entry: 0x00416df0
; Size: 30 bytes

FUN_00416df0:
00416df0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416df4  833800                    CMP dword ptr [EAX],0x0
00416df7  7514                      JNZ LAB_00416e0d
00416df9  c705b0fc440001000000      MOV dword ptr [DAT_0044fcb0],0x1  ; DAT_0044fcb0
00416e03  c70560fb440000000000      MOV dword ptr [DAT_0044fb60],0x0  ; DAT_0044fb60
LAB_00416e0d:
00416e0d  c3                        RET
