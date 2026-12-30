; Function: file_get_frame_width (FUN_0040bf30)
; Entry: 0x0040bf30
; Size: 123 bytes

FUN_0040bf30:
0040bf30  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040bf34  69c078010000              IMUL EAX,EAX,0x178
0040bf3a  03c1                      ADD EAX,ECX
0040bf3c  80b8a407000000            CMP byte ptr [EAX + 0x7a4],0x0
0040bf43  7505                      JNZ LAB_0040bf4a
0040bf45  33c0                      XOR EAX,EAX
0040bf47  c20400                    RET 0x4
LAB_0040bf4a:
0040bf4a  53                        PUSH EBX
0040bf4b  8b9998040000              MOV EBX,dword ptr [ECX + 0x498]
0040bf51  55                        PUSH EBP
0040bf52  56                        PUSH ESI
0040bf53  8bb0a8070000              MOV ESI,dword ptr [EAX + 0x7a8]
0040bf59  33d2                      XOR EDX,EDX
0040bf5b  85db                      TEST EBX,EBX
0040bf5d  57                        PUSH EDI
0040bf5e  7e26                      JLE LAB_0040bf86
0040bf60  8d812c060000              LEA EAX,[ECX + 0x62c]
LAB_0040bf66:
0040bf66  8b38                      MOV EDI,dword ptr [EAX]
0040bf68  3bf7                      CMP ESI,EDI
0040bf6a  7c10                      JL LAB_0040bf7c
0040bf6c  8ba8a0000000              MOV EBP,dword ptr [EAX + 0xa0]
0040bf72  0faf6878                  IMUL EBP,dword ptr [EAX + 0x78]
0040bf76  03ef                      ADD EBP,EDI
0040bf78  3bf5                      CMP ESI,EBP
0040bf7a  7c13                      JL LAB_0040bf8f
LAB_0040bf7c:
0040bf7c  83c201                    ADD EDX,0x1
0040bf7f  83c004                    ADD EAX,0x4
0040bf82  3bd3                      CMP EDX,EBX
0040bf84  7ce0                      JL LAB_0040bf66
LAB_0040bf86:
0040bf86  5f                        POP EDI
0040bf87  5e                        POP ESI
0040bf88  5d                        POP EBP
0040bf89  33c0                      XOR EAX,EAX
0040bf8b  5b                        POP EBX
0040bf8c  c20400                    RET 0x4
LAB_0040bf8f:
0040bf8f  2bb4912c060000            SUB ESI,dword ptr [ECX + EDX*0x4 + 0x62c]
0040bf96  8b8c9154070000            MOV ECX,dword ptr [ECX + EDX*0x4 + 0x754]
0040bf9d  8b84b1b00f0000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0xfb0]
0040bfa4  5f                        POP EDI
0040bfa5  5e                        POP ESI
0040bfa6  5d                        POP EBP
0040bfa7  5b                        POP EBX
0040bfa8  c20400                    RET 0x4
