; Function: fkey_f8_weapons (FUN_00416f10)
; Entry: 0x00416f10
; Size: 76 bytes

FUN_00416f10:
00416f10  833d280c450002            CMP dword ptr [DAT_00450c28],0x2  ; DAT_00450c28
00416f17  7d42                      JGE LAB_00416f5b
00416f19  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00416f1d  833800                    CMP dword ptr [EAX],0x0
00416f20  b901000000                MOV ECX,0x1
00416f25  7408                      JZ LAB_00416f2f
00416f27  390d2c844500              CMP dword ptr [DAT_0045842c],ECX  ; DAT_0045842c
00416f2d  752c                      JNZ LAB_00416f5b
LAB_00416f2f:
00416f2f  8b542408                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00416f33  833a00                    CMP dword ptr [EDX],0x0
00416f36  7523                      JNZ LAB_00416f5b
00416f38  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416f3c  80480840                  OR byte ptr [EAX + 0x8],0x40
00416f40  833ddc0b450000            CMP dword ptr [DAT_00450bdc],0x0  ; DAT_00450bdc
00416f47  7512                      JNZ LAB_00416f5b
00416f49  010d200c4500              ADD dword ptr [DAT_00450c20],ECX  ; DAT_00450c20
00416f4f  890db80b4500              MOV dword ptr [DAT_00450bb8],ECX  ; DAT_00450bb8
00416f55  890d280c4500              MOV dword ptr [DAT_00450c28],ECX  ; DAT_00450c28
LAB_00416f5b:
00416f5b  c3                        RET
