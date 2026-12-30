; Function: load_bg_surfaces (FUN_0040c030)
; Entry: 0x0040c030
; Size: 168 bytes

FUN_0040c030:
0040c030  6aff                      PUSH -0x1
0040c032  685b5c4400                PUSH LAB_00445c5b
0040c037  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0040c03d  50                        PUSH EAX
0040c03e  53                        PUSH EBX
0040c03f  55                        PUSH EBP
0040c040  56                        PUSH ESI
0040c041  57                        PUSH EDI
0040c042  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0040c047  33c4                      XOR EAX,ESP
0040c049  50                        PUSH EAX
0040c04a  8d442414                  LEA EAX,[ESP + 0x14]
0040c04e  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0040c054  8b442424                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040c058  69c090090000              IMUL EAX,EAX,0x990
0040c05e  33ff                      XOR EDI,EDI
0040c060  39bc08cc5dd404            CMP dword ptr [EAX + ECX*0x1 + 0x4d45dcc],EDI
0040c067  8d2c08                    LEA EBP,[EAX + ECX*0x1]
0040c06a  7e5c                      JLE LAB_0040c0c8
0040c06c  8db5c466d404              LEA ESI,[EBP + 0x4d466c4]
0040c072  8d9dd05dd404              LEA EBX,[EBP + 0x4d45dd0]
0040c078  eb06                      JMP LAB_0040c080
LAB_0040c080:
0040c080  68501f0000                PUSH 0x1f50
0040c085  e822900300                CALL operator_new  ; operator_new
0040c08a  83c404                    ADD ESP,0x4
0040c08d  89442424                  MOV dword ptr [ESP + Stack[0x4]],EAX
0040c091  85c0                      TEST EAX,EAX
0040c093  c744241c00000000          MOV dword ptr [ESP + local_4],0x0
0040c09b  740e                      JZ LAB_0040c0ab
0040c09d  6a00                      PUSH 0x0
0040c09f  53                        PUSH EBX
0040c0a0  6a40                      PUSH 0x40
0040c0a2  8bc8                      MOV ECX,EAX
0040c0a4  e8a72d0300                CALL FUN_0043ee50  ; FUN_0043ee50
0040c0a9  eb02                      JMP LAB_0040c0ad
LAB_0040c0ab:
0040c0ab  33c0                      XOR EAX,EAX
LAB_0040c0ad:
0040c0ad  8906                      MOV dword ptr [ESI],EAX
0040c0af  83c701                    ADD EDI,0x1
0040c0b2  83c604                    ADD ESI,0x4
0040c0b5  83c31e                    ADD EBX,0x1e
0040c0b8  3bbdcc5dd404              CMP EDI,dword ptr [EBP + 0x4d45dcc]
0040c0be  c744241cffffffff          MOV dword ptr [ESP + local_4],0xffffffff
0040c0c6  7cb8                      JL LAB_0040c080
LAB_0040c0c8:
0040c0c8  8b4c2414                  MOV ECX,dword ptr [ESP + local_c]
0040c0cc  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0040c0d3  59                        POP ECX
0040c0d4  5f                        POP EDI
0040c0d5  5e                        POP ESI
0040c0d6  5d                        POP EBP
0040c0d7  5b                        POP EBX
0040c0d8  83c40c                    ADD ESP,0xc
0040c0db  c20400                    RET 0x4
