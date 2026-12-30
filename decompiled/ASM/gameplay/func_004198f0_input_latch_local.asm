; Function: input_latch_local (FUN_004198f0)
; Entry: 0x004198f0
; Size: 355 bytes

FUN_004198f0:
004198f0  53                        PUSH EBX
004198f1  55                        PUSH EBP
004198f2  8b6c2414                  MOV EBP,dword ptr [ESP + Stack[0xc]]
004198f6  56                        PUSH ESI
004198f7  8b742410                  MOV ESI,dword ptr [ESP + Stack[0x4]]
004198fb  2bee                      SUB EBP,ESI
004198fd  33d2                      XOR EDX,EDX
004198ff  57                        PUSH EDI
00419900  8d8194010000              LEA EAX,[ECX + 0x194]
00419906  bf4c0b4500                MOV EDI,DAT_00450b4c  ; DAT_00450b4c
0041990b  8d4a01                    LEA ECX,[EDX + 0x1]
0041990e  8bff                      MOV EDI,EDI
LAB_00419910:
00419910  833fff                    CMP dword ptr [EDI],-0x1  ; DAT_00450b4c, DAT_00450b50
00419913  0f851f010000              JNZ LAB_00419a38
00419919  39542418                  CMP dword ptr [ESP + Stack[0x8]],EDX
0041991d  8b08                      MOV ECX,dword ptr [EAX]
0041991f  0fb699cd000000            MOVZX EBX,byte ptr [ECX + 0xcd]
00419926  8899c6000000              MOV byte ptr [ECX + 0xc6],BL
0041992c  8b08                      MOV ECX,dword ptr [EAX]
0041992e  0fb699ce000000            MOVZX EBX,byte ptr [ECX + 0xce]
00419935  8899c7000000              MOV byte ptr [ECX + 0xc7],BL
0041993b  8b08                      MOV ECX,dword ptr [EAX]
0041993d  0fb699cf000000            MOVZX EBX,byte ptr [ECX + 0xcf]
00419944  8899c8000000              MOV byte ptr [ECX + 0xc8],BL
0041994a  8b08                      MOV ECX,dword ptr [EAX]
0041994c  0fb699d0000000            MOVZX EBX,byte ptr [ECX + 0xd0]
00419953  8899c9000000              MOV byte ptr [ECX + 0xc9],BL
00419959  8b08                      MOV ECX,dword ptr [EAX]
0041995b  0fb699d1000000            MOVZX EBX,byte ptr [ECX + 0xd1]
00419962  8899ca000000              MOV byte ptr [ECX + 0xca],BL
00419968  8b08                      MOV ECX,dword ptr [EAX]
0041996a  0fb699d2000000            MOVZX EBX,byte ptr [ECX + 0xd2]
00419971  8899cb000000              MOV byte ptr [ECX + 0xcb],BL
00419977  8b08                      MOV ECX,dword ptr [EAX]
00419979  0fb699d3000000            MOVZX EBX,byte ptr [ECX + 0xd3]
00419980  8899cc000000              MOV byte ptr [ECX + 0xcc],BL
00419986  0f85a7000000              JNZ LAB_00419a33
0041998c  8b08                      MOV ECX,dword ptr [EAX]
0041998e  8891d3000000              MOV byte ptr [ECX + 0xd3],DL
00419994  8b08                      MOV ECX,dword ptr [EAX]
00419996  8891d2000000              MOV byte ptr [ECX + 0xd2],DL
0041999c  8b08                      MOV ECX,dword ptr [EAX]
0041999e  8891d1000000              MOV byte ptr [ECX + 0xd1],DL
004199a4  8b08                      MOV ECX,dword ptr [EAX]
004199a6  8891d0000000              MOV byte ptr [ECX + 0xd0],DL
004199ac  8b08                      MOV ECX,dword ptr [EAX]
004199ae  8891cf000000              MOV byte ptr [ECX + 0xcf],DL
004199b4  8b08                      MOV ECX,dword ptr [EAX]
004199b6  8891ce000000              MOV byte ptr [ECX + 0xce],DL
004199bc  8b08                      MOV ECX,dword ptr [EAX]
004199be  8891cd000000              MOV byte ptr [ECX + 0xcd],DL
004199c4  f60680                    TEST byte ptr [ESI],0x80
004199c7  b901000000                MOV ECX,0x1
004199cc  7408                      JZ LAB_004199d6
004199ce  8b18                      MOV EBX,dword ptr [EAX]
004199d0  888bcd000000              MOV byte ptr [EBX + 0xcd],CL
LAB_004199d6:
004199d6  f60640                    TEST byte ptr [ESI],0x40
004199d9  7408                      JZ LAB_004199e3
004199db  8b18                      MOV EBX,dword ptr [EAX]
004199dd  888bce000000              MOV byte ptr [EBX + 0xce],CL
LAB_004199e3:
004199e3  f60620                    TEST byte ptr [ESI],0x20
004199e6  7408                      JZ LAB_004199f0
004199e8  8b18                      MOV EBX,dword ptr [EAX]
004199ea  888bcf000000              MOV byte ptr [EBX + 0xcf],CL
LAB_004199f0:
004199f0  f60610                    TEST byte ptr [ESI],0x10
004199f3  7408                      JZ LAB_004199fd
004199f5  8b18                      MOV EBX,dword ptr [EAX]
004199f7  888bd0000000              MOV byte ptr [EBX + 0xd0],CL
LAB_004199fd:
004199fd  f60608                    TEST byte ptr [ESI],0x8
00419a00  7408                      JZ LAB_00419a0a
00419a02  8b18                      MOV EBX,dword ptr [EAX]
00419a04  888bd1000000              MOV byte ptr [EBX + 0xd1],CL
LAB_00419a0a:
00419a0a  f60604                    TEST byte ptr [ESI],0x4
00419a0d  7408                      JZ LAB_00419a17
00419a0f  8b18                      MOV EBX,dword ptr [EAX]
00419a11  888bd2000000              MOV byte ptr [EBX + 0xd2],CL
LAB_00419a17:
00419a17  f60602                    TEST byte ptr [ESI],0x2
00419a1a  7408                      JZ LAB_00419a24
00419a1c  8b18                      MOV EBX,dword ptr [EAX]
00419a1e  888bd3000000              MOV byte ptr [EBX + 0xd3],CL
LAB_00419a24:
00419a24  3915800b4500              CMP dword ptr [DAT_00450b80],EDX  ; DAT_00450b80
00419a2a  740c                      JZ LAB_00419a38
00419a2c  8a1e                      MOV BL,byte ptr [ESI]
00419a2e  881c2e                    MOV byte ptr [ESI + EBP*0x1],BL
00419a31  eb05                      JMP LAB_00419a38
LAB_00419a33:
00419a33  b901000000                MOV ECX,0x1
LAB_00419a38:
00419a38  83c704                    ADD EDI,0x4
00419a3b  83c004                    ADD EAX,0x4
00419a3e  03f1                      ADD ESI,ECX
00419a40  81ff6c0b4500              CMP EDI,DAT_00450b6c  ; DAT_00450b6c
00419a46  0f8cc4feffff              JL LAB_00419910
00419a4c  5f                        POP EDI
00419a4d  5e                        POP ESI
00419a4e  5d                        POP EBP
00419a4f  5b                        POP EBX
00419a50  c20c00                    RET 0xc
