; Function: fkey_f6_mp (FUN_00416e60)
; Entry: 0x00416e60
; Size: 74 bytes

FUN_00416e60:
00416e60  833d280c450002            CMP dword ptr [DAT_00450c28],0x2  ; DAT_00450c28
00416e67  7d40                      JGE LAB_00416ea9
00416e69  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00416e6d  833800                    CMP dword ptr [EAX],0x0
00416e70  b901000000                MOV ECX,0x1
00416e75  7408                      JZ LAB_00416e7f
00416e77  390d2c844500              CMP dword ptr [DAT_0045842c],ECX  ; DAT_0045842c
00416e7d  752a                      JNZ LAB_00416ea9
LAB_00416e7f:
00416e7f  8b542408                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00416e83  833a00                    CMP dword ptr [EDX],0x0
00416e86  7521                      JNZ LAB_00416ea9
00416e88  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416e8c  80480810                  OR byte ptr [EAX + 0x8],0x10
00416e90  8bc1                      MOV EAX,ECX
00416e92  2b0534d04400              SUB EAX,dword ptr [DAT_0044d034]  ; DAT_0044d034
00416e98  010d180c4500              ADD dword ptr [DAT_00450c18],ECX  ; DAT_00450c18
00416e9e  a334d04400                MOV [DAT_0044d034],EAX  ; DAT_0044d034
00416ea3  890d280c4500              MOV dword ptr [DAT_00450c28],ECX  ; DAT_00450c28
LAB_00416ea9:
00416ea9  c3                        RET
