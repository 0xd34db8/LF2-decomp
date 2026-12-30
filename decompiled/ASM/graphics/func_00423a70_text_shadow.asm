; Function: text_shadow (FUN_00423a70)
; Entry: 0x00423a70
; Size: 139 bytes

FUN_00423a70:
00423a70  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00423a74  8b4c2408                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00423a78  53                        PUSH EBX
00423a79  8b5c2418                  MOV EBX,dword ptr [ESP + Stack[0x14]]
00423a7d  55                        PUSH EBP
00423a7e  8b6c2418                  MOV EBP,dword ptr [ESP + Stack[0x10]]
00423a82  56                        PUSH ESI
00423a83  8b742428                  MOV ESI,dword ptr [ESP + Stack[0x1c]]
00423a87  57                        PUSH EDI
00423a88  8b7c2428                  MOV EDI,dword ptr [ESP + Stack[0x18]]
00423a8c  56                        PUSH ESI
00423a8d  57                        PUSH EDI
00423a8e  53                        PUSH EBX
00423a8f  83c001                    ADD EAX,0x1
00423a92  55                        PUSH EBP
00423a93  50                        PUSH EAX
00423a94  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00423a98  83c1ff                    ADD ECX,-0x1
00423a9b  51                        PUSH ECX
00423a9c  50                        PUSH EAX
00423a9d  e89efeffff                CALL FUN_00423940  ; FUN_00423940
00423aa2  8b4c2438                  MOV ECX,dword ptr [ESP + Stack[0xc]]
00423aa6  8b442434                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00423aaa  8b542430                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00423aae  56                        PUSH ESI
00423aaf  57                        PUSH EDI
00423ab0  53                        PUSH EBX
00423ab1  55                        PUSH EBP
00423ab2  51                        PUSH ECX
00423ab3  83c0ff                    ADD EAX,-0x1
00423ab6  50                        PUSH EAX
00423ab7  52                        PUSH EDX
00423ab8  e883feffff                CALL FUN_00423940  ; FUN_00423940
00423abd  8b442454                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00423ac1  8b4c244c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00423ac5  56                        PUSH ESI
00423ac6  57                        PUSH EDI
00423ac7  53                        PUSH EBX
00423ac8  55                        PUSH EBP
00423ac9  83c001                    ADD EAX,0x1
00423acc  50                        PUSH EAX
00423acd  8b442464                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00423ad1  50                        PUSH EAX
00423ad2  51                        PUSH ECX
00423ad3  e868feffff                CALL FUN_00423940  ; FUN_00423940
00423ad8  8b542470                  MOV EDX,dword ptr [ESP + Stack[0xc]]
00423adc  8b44246c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00423ae0  8b4c2468                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00423ae4  83c454                    ADD ESP,0x54
00423ae7  56                        PUSH ESI
00423ae8  57                        PUSH EDI
00423ae9  53                        PUSH EBX
00423aea  55                        PUSH EBP
00423aeb  52                        PUSH EDX
00423aec  50                        PUSH EAX
00423aed  51                        PUSH ECX
00423aee  e84dfeffff                CALL FUN_00423940  ; FUN_00423940
00423af3  83c41c                    ADD ESP,0x1c
00423af6  5f                        POP EDI
00423af7  5e                        POP ESI
00423af8  5d                        POP EBP
00423af9  5b                        POP EBX
00423afa  c3                        RET
