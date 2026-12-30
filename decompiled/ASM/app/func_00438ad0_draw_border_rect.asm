; Function: draw_border_rect (FUN_00438ad0)
; Entry: 0x00438ad0
; Size: 108 bytes

FUN_00438ad0:
00438ad0  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00438ad4  53                        PUSH EBX
00438ad5  8b5c2408                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00438ad9  55                        PUSH EBP
00438ada  56                        PUSH ESI
00438adb  8b742420                  MOV ESI,dword ptr [ESP + Stack[0x14]]
00438adf  57                        PUSH EDI
00438ae0  8b7c241c                  MOV EDI,dword ptr [ESP + Stack[0xc]]
00438ae4  56                        PUSH ESI
00438ae5  6a01                      PUSH 0x1
00438ae7  83c7fe                    ADD EDI,-0x2
00438aea  57                        PUSH EDI
00438aeb  50                        PUSH EAX
00438aec  8d6b01                    LEA EBP,[EBX + 0x1]
00438aef  55                        PUSH EBP
00438af0  e86bc6fdff                CALL FUN_00415160  ; FUN_00415160
00438af5  8b4c242c                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00438af9  56                        PUSH ESI
00438afa  6a01                      PUSH 0x1
00438afc  57                        PUSH EDI
00438afd  8b7c2440                  MOV EDI,dword ptr [ESP + Stack[0x10]]
00438b01  8d5439ff                  LEA EDX,[ECX + EDI*0x1 + -0x1]
00438b05  52                        PUSH EDX
00438b06  55                        PUSH EBP
00438b07  e854c6fdff                CALL FUN_00415160  ; FUN_00415160
00438b0c  56                        PUSH ESI
00438b0d  8d6ffe                    LEA EBP,[EDI + -0x2]
00438b10  8b7c2444                  MOV EDI,dword ptr [ESP + Stack[0x8]]
00438b14  55                        PUSH EBP
00438b15  6a01                      PUSH 0x1
00438b17  83c701                    ADD EDI,0x1
00438b1a  57                        PUSH EDI
00438b1b  53                        PUSH EBX
00438b1c  e83fc6fdff                CALL FUN_00415160  ; FUN_00415160
00438b21  8b442458                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00438b25  56                        PUSH ESI
00438b26  55                        PUSH EBP
00438b27  6a01                      PUSH 0x1
00438b29  8d4c03ff                  LEA ECX,[EBX + EAX*0x1 + -0x1]
00438b2d  57                        PUSH EDI
00438b2e  51                        PUSH ECX
00438b2f  e82cc6fdff                CALL FUN_00415160  ; FUN_00415160
00438b34  83c450                    ADD ESP,0x50
00438b37  5f                        POP EDI
00438b38  5e                        POP ESI
00438b39  5d                        POP EBP
00438b3a  5b                        POP EBX
00438b3b  c3                        RET
