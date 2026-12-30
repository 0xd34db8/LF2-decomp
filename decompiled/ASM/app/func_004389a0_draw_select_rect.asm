; Function: draw_select_rect (FUN_004389a0)
; Entry: 0x004389a0
; Size: 294 bytes

FUN_004389a0:
004389a0  51                        PUSH ECX
004389a1  a1801b4500                MOV EAX,[DAT_00451b80]  ; DAT_00451b80
004389a6  53                        PUSH EBX
004389a7  55                        PUSH EBP
004389a8  83c001                    ADD EAX,0x1
004389ab  2503000080                AND EAX,0x80000003
004389b0  56                        PUSH ESI
004389b1  57                        PUSH EDI
004389b2  7905                      JNS LAB_004389b9
004389b4  48                        DEC EAX
004389b5  83c8fc                    OR EAX,0xfffffffc
004389b8  40                        INC EAX
LAB_004389b9:
004389b9  83f802                    CMP EAX,0x2
004389bc  8b742428                  MOV ESI,dword ptr [ESP + Stack[0x14]]
004389c0  8b5c2418                  MOV EBX,dword ptr [ESP + Stack[0x4]]
004389c4  56                        PUSH ESI
004389c5  a3801b4500                MOV [DAT_00451b80],EAX  ; DAT_00451b80
004389ca  6a01                      PUSH 0x1
004389cc  7d5e                      JGE LAB_00438a2c
004389ce  8b7c2428                  MOV EDI,dword ptr [ESP + Stack[0xc]]
004389d2  8b4c2424                  MOV ECX,dword ptr [ESP + Stack[0x8]]
004389d6  83c7fe                    ADD EDI,-0x2
004389d9  57                        PUSH EDI
004389da  51                        PUSH ECX
004389db  8d6b01                    LEA EBP,[EBX + 0x1]
004389de  55                        PUSH EBP
004389df  e87cc7fdff                CALL FUN_00415160  ; FUN_00415160
004389e4  8b542430                  MOV EDX,dword ptr [ESP + Stack[0x8]]
004389e8  56                        PUSH ESI
004389e9  6a01                      PUSH 0x1
004389eb  57                        PUSH EDI
004389ec  8b7c2444                  MOV EDI,dword ptr [ESP + Stack[0x10]]
004389f0  8d443aff                  LEA EAX,[EDX + EDI*0x1 + -0x1]
004389f4  50                        PUSH EAX
004389f5  55                        PUSH EBP
004389f6  e865c7fdff                CALL FUN_00415160  ; FUN_00415160
004389fb  56                        PUSH ESI
004389fc  8d6ffe                    LEA EBP,[EDI + -0x2]
004389ff  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
00438a03  55                        PUSH EBP
00438a04  6a01                      PUSH 0x1
00438a06  83c701                    ADD EDI,0x1
00438a09  57                        PUSH EDI
00438a0a  53                        PUSH EBX
00438a0b  e850c7fdff                CALL FUN_00415160  ; FUN_00415160
00438a10  8b4c245c                  MOV ECX,dword ptr [ESP + Stack[0xc]]
00438a14  56                        PUSH ESI
00438a15  55                        PUSH EBP
00438a16  6a01                      PUSH 0x1
00438a18  8d540bff                  LEA EDX,[EBX + ECX*0x1 + -0x1]
00438a1c  57                        PUSH EDI
00438a1d  52                        PUSH EDX
00438a1e  e83dc7fdff                CALL FUN_00415160  ; FUN_00415160
00438a23  83c450                    ADD ESP,0x50
00438a26  5f                        POP EDI
00438a27  5e                        POP ESI
00438a28  5d                        POP EBP
00438a29  5b                        POP EBX
00438a2a  59                        POP ECX
00438a2b  c3                        RET
LAB_00438a2c:
00438a2c  8b6c2428                  MOV EBP,dword ptr [ESP + Stack[0xc]]
00438a30  8b7c2424                  MOV EDI,dword ptr [ESP + Stack[0x8]]
00438a34  55                        PUSH EBP
00438a35  8d47ff                    LEA EAX,[EDI + -0x1]
00438a38  50                        PUSH EAX
00438a39  53                        PUSH EBX
00438a3a  e821c7fdff                CALL FUN_00415160  ; FUN_00415160
00438a3f  8b4c2438                  MOV ECX,dword ptr [ESP + Stack[0x10]]
00438a43  56                        PUSH ESI
00438a44  6a01                      PUSH 0x1
00438a46  8d040f                    LEA EAX,[EDI + ECX*0x1]
00438a49  55                        PUSH EBP
00438a4a  50                        PUSH EAX
00438a4b  53                        PUSH EBX
00438a4c  e80fc7fdff                CALL FUN_00415160  ; FUN_00415160
00438a51  8b54244c                  MOV EDX,dword ptr [ESP + Stack[0x10]]
00438a55  56                        PUSH ESI
00438a56  52                        PUSH EDX
00438a57  6a01                      PUSH 0x1
00438a59  8d43ff                    LEA EAX,[EBX + -0x1]
00438a5c  57                        PUSH EDI
00438a5d  50                        PUSH EAX
00438a5e  e8fdc6fdff                CALL FUN_00415160  ; FUN_00415160
00438a63  8b4c2460                  MOV ECX,dword ptr [ESP + Stack[0x10]]
00438a67  56                        PUSH ESI
00438a68  51                        PUSH ECX
00438a69  6a01                      PUSH 0x1
00438a6b  8d042b                    LEA EAX,[EBX + EBP*0x1]
00438a6e  57                        PUSH EDI
00438a6f  50                        PUSH EAX
00438a70  89442460                  MOV dword ptr [ESP + local_4],EAX
00438a74  e8e7c6fdff                CALL FUN_00415160  ; FUN_00415160
00438a79  83c450                    ADD ESP,0x50
00438a7c  56                        PUSH ESI
00438a7d  6a01                      PUSH 0x1
00438a7f  55                        PUSH EBP
00438a80  57                        PUSH EDI
00438a81  53                        PUSH EBX
00438a82  e8d9c6fdff                CALL FUN_00415160  ; FUN_00415160
00438a87  8b542438                  MOV EDX,dword ptr [ESP + Stack[0x10]]
00438a8b  56                        PUSH ESI
00438a8c  6a01                      PUSH 0x1
00438a8e  8d0417                    LEA EAX,[EDI + EDX*0x1]
00438a91  55                        PUSH EBP
00438a92  83c0ff                    ADD EAX,-0x1
00438a95  50                        PUSH EAX
00438a96  53                        PUSH EBX
00438a97  e8c4c6fdff                CALL FUN_00415160  ; FUN_00415160
00438a9c  8b6c244c                  MOV EBP,dword ptr [ESP + Stack[0x10]]
00438aa0  56                        PUSH ESI
00438aa1  55                        PUSH EBP
00438aa2  6a01                      PUSH 0x1
00438aa4  57                        PUSH EDI
00438aa5  53                        PUSH EBX
00438aa6  e8b5c6fdff                CALL FUN_00415160  ; FUN_00415160
00438aab  8b44244c                  MOV EAX,dword ptr [ESP + local_4]
00438aaf  56                        PUSH ESI
00438ab0  55                        PUSH EBP
00438ab1  6a01                      PUSH 0x1
00438ab3  83c0ff                    ADD EAX,-0x1
00438ab6  57                        PUSH EDI
00438ab7  50                        PUSH EAX
00438ab8  e8a3c6fdff                CALL FUN_00415160  ; FUN_00415160
00438abd  83c450                    ADD ESP,0x50
00438ac0  5f                        POP EDI
00438ac1  5e                        POP ESI
00438ac2  5d                        POP EBP
00438ac3  5b                        POP EBX
00438ac4  59                        POP ECX
00438ac5  c3                        RET
