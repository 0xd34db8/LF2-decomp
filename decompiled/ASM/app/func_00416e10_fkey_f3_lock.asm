; Function: fkey_f3_lock (FUN_00416e10)
; Entry: 0x00416e10
; Size: 28 bytes

FUN_00416e10:
00416e10  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00416e14  833800                    CMP dword ptr [EAX],0x0
00416e17  7512                      JNZ LAB_00416e2b
00416e19  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416e1d  80480804                  OR byte ptr [EAX + 0x8],0x4
00416e21  c705280c450002000000      MOV dword ptr [DAT_00450c28],0x2  ; DAT_00450c28
LAB_00416e2b:
00416e2b  c3                        RET
