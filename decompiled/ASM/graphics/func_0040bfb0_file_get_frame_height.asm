; Function: file_get_frame_height (FUN_0040bfb0)
; Entry: 0x0040bfb0
; Size: 123 bytes

FUN_0040bfb0:
0040bfb0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040bfb4  69c078010000              IMUL EAX,EAX,0x178
0040bfba  03c1                      ADD EAX,ECX
0040bfbc  80b8a407000000            CMP byte ptr [EAX + 0x7a4],0x0
0040bfc3  7505                      JNZ LAB_0040bfca
0040bfc5  33c0                      XOR EAX,EAX
0040bfc7  c20400                    RET 0x4
LAB_0040bfca:
0040bfca  53                        PUSH EBX
0040bfcb  8b9998040000              MOV EBX,dword ptr [ECX + 0x498]
0040bfd1  55                        PUSH EBP
0040bfd2  56                        PUSH ESI
0040bfd3  8bb0a8070000              MOV ESI,dword ptr [EAX + 0x7a8]
0040bfd9  33d2                      XOR EDX,EDX
0040bfdb  85db                      TEST EBX,EBX
0040bfdd  57                        PUSH EDI
0040bfde  7e26                      JLE LAB_0040c006
0040bfe0  8d812c060000              LEA EAX,[ECX + 0x62c]
LAB_0040bfe6:
0040bfe6  8b38                      MOV EDI,dword ptr [EAX]
0040bfe8  3bf7                      CMP ESI,EDI
0040bfea  7c10                      JL LAB_0040bffc
0040bfec  8ba8a0000000              MOV EBP,dword ptr [EAX + 0xa0]
0040bff2  0faf6878                  IMUL EBP,dword ptr [EAX + 0x78]
0040bff6  03ef                      ADD EBP,EDI
0040bff8  3bf5                      CMP ESI,EBP
0040bffa  7c13                      JL LAB_0040c00f
LAB_0040bffc:
0040bffc  83c201                    ADD EDX,0x1
0040bfff  83c004                    ADD EAX,0x4
0040c002  3bd3                      CMP EDX,EBX
0040c004  7ce0                      JL LAB_0040bfe6
LAB_0040c006:
0040c006  5f                        POP EDI
0040c007  5e                        POP ESI
0040c008  5d                        POP EBP
0040c009  33c0                      XOR EAX,EAX
0040c00b  5b                        POP EBX
0040c00c  c20400                    RET 0x4
LAB_0040c00f:
0040c00f  2bb4912c060000            SUB ESI,dword ptr [ECX + EDX*0x4 + 0x62c]
0040c016  8b8c9154070000            MOV ECX,dword ptr [ECX + EDX*0x4 + 0x754]
0040c01d  8b84b180170000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x1780]
0040c024  5f                        POP EDI
0040c025  5e                        POP ESI
0040c026  5d                        POP EBP
0040c027  5b                        POP EBX
0040c028  c20400                    RET 0x4
