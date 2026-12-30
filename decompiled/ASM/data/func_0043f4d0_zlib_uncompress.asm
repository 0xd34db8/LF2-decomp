; Function: zlib_uncompress (FUN_0043f4d0)
; Entry: 0x0043f4d0
; Size: 148 bytes

FUN_0043f4d0:
0043f4d0  83ec38                    SUB ESP,0x38
0043f4d3  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x10]]
0043f4d7  8b442444                  MOV EAX,dword ptr [ESP + Stack[0xc]]
0043f4db  8b54243c                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0043f4df  57                        PUSH EDI
0043f4e0  8b7c2444                  MOV EDI,dword ptr [ESP + Stack[0x8]]
0043f4e4  6a38                      PUSH 0x38
0043f4e6  894c240c                  MOV dword ptr [ESP + local_34],ECX
0043f4ea  89442408                  MOV dword ptr [ESP + local_38],EAX
0043f4ee  8b07                      MOV EAX,dword ptr [EDI]
0043f4f0  68b4a24400                PUSH s_1.1.4_0044a2b4  ; s_1.1.4_0044a2b4, str="1.1.4"
0043f4f5  8d4c240c                  LEA ECX,[ESP + 0xc]
0043f4f9  51                        PUSH ECX
0043f4fa  8954241c                  MOV dword ptr [ESP + local_2c],EDX
0043f4fe  89442420                  MOV dword ptr [ESP + local_28],EAX
0043f502  c744243000000000          MOV dword ptr [ESP + local_18],0x0
0043f50a  c744243400000000          MOV dword ptr [ESP + local_14],0x0
0043f512  e8f9120000                CALL FUN_00440810  ; FUN_00440810
0043f517  85c0                      TEST EAX,EAX
0043f519  7542                      JNZ LAB_0043f55d
0043f51b  56                        PUSH ESI
0043f51c  6a04                      PUSH 0x4
0043f51e  8d54240c                  LEA EDX,[ESP + 0xc]
0043f522  52                        PUSH EDX
0043f523  e808130000                CALL FUN_00440830  ; FUN_00440830
0043f528  8bf0                      MOV ESI,EAX
0043f52a  83fe01                    CMP ESI,0x1
0043f52d  741d                      JZ LAB_0043f54c
0043f52f  8d442408                  LEA EAX,[ESP + 0x8]
0043f533  50                        PUSH EAX
0043f534  e887110000                CALL FUN_004406c0  ; FUN_004406c0
0043f539  85f6                      TEST ESI,ESI
0043f53b  b8fbffffff                MOV EAX,0xfffffffb
0043f540  741a                      JZ LAB_0043f55c
0043f542  8bc6                      MOV EAX,ESI
0043f544  5e                        POP ESI
0043f545  5f                        POP EDI
0043f546  83c438                    ADD ESP,0x38
0043f549  c21000                    RET 0x10
LAB_0043f54c:
0043f54c  8b4c241c                  MOV ECX,dword ptr [ESP + local_24]
0043f550  8d542408                  LEA EDX,[ESP + 0x8]
0043f554  52                        PUSH EDX
0043f555  890f                      MOV dword ptr [EDI],ECX
0043f557  e864110000                CALL FUN_004406c0  ; FUN_004406c0
LAB_0043f55c:
0043f55c  5e                        POP ESI
LAB_0043f55d:
0043f55d  5f                        POP EDI
0043f55e  83c438                    ADD ESP,0x38
0043f561  c21000                    RET 0x10
