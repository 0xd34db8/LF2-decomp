; Function: calc_frame_coords (FUN_0040be70)
; Entry: 0x0040be70
; Size: 178 bytes

FUN_0040be70:
0040be70  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
0040be74  69c078010000              IMUL EAX,EAX,0x178
0040be7a  03c1                      ADD EAX,ECX
0040be7c  80b8a407000000            CMP byte ptr [EAX + 0x7a4],0x0
0040be83  0f8496000000              JZ LAB_0040bf1f
0040be89  8b80a8070000              MOV EAX,dword ptr [EAX + 0x7a8]
0040be8f  03442418                  ADD EAX,dword ptr [ESP + Stack[0x18]]
0040be93  53                        PUSH EBX
0040be94  8b9998040000              MOV EBX,dword ptr [ECX + 0x498]
0040be9a  33d2                      XOR EDX,EDX
0040be9c  85db                      TEST EBX,EBX
0040be9e  7e7e                      JLE LAB_0040bf1e
0040bea0  56                        PUSH ESI
0040bea1  55                        PUSH EBP
0040bea2  8db12c060000              LEA ESI,[ECX + 0x62c]
0040bea8  57                        PUSH EDI
0040bea9  8da42400000000            LEA ESP,[ESP]
LAB_0040beb0:
0040beb0  8b3e                      MOV EDI,dword ptr [ESI]
0040beb2  3bc7                      CMP EAX,EDI
0040beb4  7c10                      JL LAB_0040bec6
0040beb6  8baea0000000              MOV EBP,dword ptr [ESI + 0xa0]
0040bebc  0faf6e78                  IMUL EBP,dword ptr [ESI + 0x78]
0040bec0  03ef                      ADD EBP,EDI
0040bec2  3bc5                      CMP EAX,EBP
0040bec4  7c11                      JL LAB_0040bed7
LAB_0040bec6:
0040bec6  83c201                    ADD EDX,0x1
0040bec9  83c604                    ADD ESI,0x4
0040becc  3bd3                      CMP EDX,EBX
0040bece  7ce0                      JL LAB_0040beb0
0040bed0  5f                        POP EDI
0040bed1  5d                        POP EBP
0040bed2  5e                        POP ESI
0040bed3  5b                        POP EBX
0040bed4  c21c00                    RET 0x1c
LAB_0040bed7:
0040bed7  8b74242c                  MOV ESI,dword ptr [ESP + Stack[0x1c]]
0040bedb  2b84912c060000            SUB EAX,dword ptr [ECX + EDX*0x4 + 0x62c]
0040bee2  837c242400                CMP dword ptr [ESP + Stack[0x14]],0x0
0040bee7  56                        PUSH ESI
0040bee8  8b742424                  MOV ESI,dword ptr [ESP + Stack[0x10]]
0040beec  6a00                      PUSH 0x0
0040beee  56                        PUSH ESI
0040beef  50                        PUSH EAX
0040bef0  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0040bef4  50                        PUSH EAX
0040bef5  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040bef9  50                        PUSH EAX
0040befa  7413                      JZ LAB_0040bf0f
0040befc  8b8c917c070000            MOV ECX,dword ptr [ECX + EDX*0x4 + 0x77c]
0040bf03  e808310300                CALL FUN_0043f010  ; FUN_0043f010
0040bf08  5f                        POP EDI
0040bf09  5d                        POP EBP
0040bf0a  5e                        POP ESI
0040bf0b  5b                        POP EBX
0040bf0c  c21c00                    RET 0x1c
LAB_0040bf0f:
0040bf0f  8b8c9154070000            MOV ECX,dword ptr [ECX + EDX*0x4 + 0x754]
0040bf16  e8f5300300                CALL FUN_0043f010  ; FUN_0043f010
0040bf1b  5f                        POP EDI
0040bf1c  5d                        POP EBP
0040bf1d  5e                        POP ESI
LAB_0040bf1e:
0040bf1e  5b                        POP EBX
LAB_0040bf1f:
0040bf1f  c21c00                    RET 0x1c
