; Function: fkey_f7_recover (FUN_00416eb0)
; Entry: 0x00416eb0
; Size: 83 bytes

FUN_00416eb0:
00416eb0  833d280c450002            CMP dword ptr [DAT_00450c28],0x2  ; DAT_00450c28
00416eb7  7d49                      JGE LAB_00416f02
00416eb9  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00416ebd  833800                    CMP dword ptr [EAX],0x0
00416ec0  b901000000                MOV ECX,0x1
00416ec5  7408                      JZ LAB_00416ecf
00416ec7  390d2c844500              CMP dword ptr [DAT_0045842c],ECX  ; DAT_0045842c
00416ecd  7533                      JNZ LAB_00416f02
LAB_00416ecf:
00416ecf  8b542408                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00416ed3  833a00                    CMP dword ptr [EDX],0x0
00416ed6  752a                      JNZ LAB_00416f02
00416ed8  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416edc  80480820                  OR byte ptr [EAX + 0x8],0x20
00416ee0  833ddc0b450000            CMP dword ptr [DAT_00450bdc],0x0  ; DAT_00450bdc
00416ee7  7519                      JNZ LAB_00416f02
00416ee9  8bc1                      MOV EAX,ECX
00416eeb  2b05c00b4500              SUB EAX,dword ptr [DAT_00450bc0]  ; DAT_00450bc0
00416ef1  010d1c0c4500              ADD dword ptr [DAT_00450c1c],ECX  ; DAT_00450c1c
00416ef7  a3c00b4500                MOV [DAT_00450bc0],EAX  ; DAT_00450bc0
00416efc  890d280c4500              MOV dword ptr [DAT_00450c28],ECX  ; DAT_00450c28
LAB_00416f02:
00416f02  c3                        RET
