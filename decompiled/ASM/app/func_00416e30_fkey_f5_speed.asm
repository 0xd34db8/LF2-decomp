; Function: fkey_f5_speed (FUN_00416e30)
; Entry: 0x00416e30
; Size: 34 bytes

FUN_00416e30:
00416e30  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00416e34  833800                    CMP dword ptr [EAX],0x0
00416e37  7518                      JNZ LAB_00416e51
00416e39  b901000000                MOV ECX,0x1
00416e3e  2b0d2cd04400              SUB ECX,dword ptr [DAT_0044d02c]  ; DAT_0044d02c
00416e44  c605ec53450075            MOV byte ptr [DAT_004553ec],0x75  ; DAT_004553ec
00416e4b  890d2cd04400              MOV dword ptr [DAT_0044d02c],ECX  ; DAT_0044d02c
LAB_00416e51:
00416e51  c3                        RET
