; Function: free_bg_surfaces (FUN_0040c0e0)
; Entry: 0x0040c0e0
; Size: 122 bytes

FUN_0040c0e0:
0040c0e0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040c0e4  69c090090000              IMUL EAX,EAX,0x990
0040c0ea  53                        PUSH EBX
0040c0eb  8d1c08                    LEA EBX,[EAX + ECX*0x1]
0040c0ee  83bbc466d40400            CMP dword ptr [EBX + 0x4d466c4],0x0
0040c0f5  56                        PUSH ESI
0040c0f6  8db3c466d404              LEA ESI,[EBX + 0x4d466c4]
0040c0fc  8974240c                  MOV dword ptr [ESP + Stack[0x4]],ESI
0040c100  744d                      JZ LAB_0040c14f
0040c102  57                        PUSH EDI
0040c103  33ff                      XOR EDI,EDI
0040c105  39bbcc5dd404              CMP dword ptr [EBX + 0x4d45dcc],EDI
0040c10b  7e3a                      JLE LAB_0040c147
0040c10d  55                        PUSH EBP
0040c10e  8b2d7c714400              MOV EBP,dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
LAB_0040c114:
0040c114  8b0e                      MOV ECX,dword ptr [ESI]
0040c116  8b01                      MOV EAX,dword ptr [ECX]
0040c118  8b10                      MOV EDX,dword ptr [EAX]
0040c11a  50                        PUSH EAX
0040c11b  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
0040c11e  ffd0                      CALL EAX
0040c120  8b0e                      MOV ECX,dword ptr [ESI]
0040c122  51                        PUSH ECX
0040c123  ffd5                      CALL EBP
0040c125  83c701                    ADD EDI,0x1
0040c128  83c404                    ADD ESP,0x4
0040c12b  83c604                    ADD ESI,0x4
0040c12e  3bbbcc5dd404              CMP EDI,dword ptr [EBX + 0x4d45dcc]
0040c134  7cde                      JL LAB_0040c114
0040c136  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0040c13a  5d                        POP EBP
0040c13b  5f                        POP EDI
0040c13c  5e                        POP ESI
0040c13d  c70200000000              MOV dword ptr [EDX],0x0
0040c143  5b                        POP EBX
0040c144  c20400                    RET 0x4
LAB_0040c147:
0040c147  893e                      MOV dword ptr [ESI],EDI
0040c149  5f                        POP EDI
0040c14a  5e                        POP ESI
0040c14b  5b                        POP EBX
0040c14c  c20400                    RET 0x4
LAB_0040c14f:
0040c14f  c70600000000              MOV dword ptr [ESI],0x0
0040c155  5e                        POP ESI
0040c156  5b                        POP EBX
0040c157  c20400                    RET 0x4
