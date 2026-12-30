; Function: input_unpack_net (FUN_004197a0)
; Entry: 0x004197a0
; Size: 324 bytes

FUN_004197a0:
004197a0  53                        PUSH EBX
004197a1  55                        PUSH EBP
004197a2  8b6c2410                  MOV EBP,dword ptr [ESP + Stack[0x8]]
004197a6  56                        PUSH ESI
004197a7  57                        PUSH EDI
004197a8  8b7c2414                  MOV EDI,dword ptr [ESP + Stack[0x4]]
004197ac  33d2                      XOR EDX,EDX
004197ae  33f6                      XOR ESI,ESI
004197b0  8d8194010000              LEA EAX,[ECX + 0x194]
004197b6  eb08                      JMP LAB_004197c0
LAB_004197c0:
004197c0  3bea                      CMP EBP,EDX
004197c2  8b08                      MOV ECX,dword ptr [EAX]
004197c4  0fb699cd000000            MOVZX EBX,byte ptr [ECX + 0xcd]
004197cb  8899c6000000              MOV byte ptr [ECX + 0xc6],BL
004197d1  8b08                      MOV ECX,dword ptr [EAX]
004197d3  0fb699ce000000            MOVZX EBX,byte ptr [ECX + 0xce]
004197da  8899c7000000              MOV byte ptr [ECX + 0xc7],BL
004197e0  8b08                      MOV ECX,dword ptr [EAX]
004197e2  0fb699cf000000            MOVZX EBX,byte ptr [ECX + 0xcf]
004197e9  8899c8000000              MOV byte ptr [ECX + 0xc8],BL
004197ef  8b08                      MOV ECX,dword ptr [EAX]
004197f1  0fb699d0000000            MOVZX EBX,byte ptr [ECX + 0xd0]
004197f8  8899c9000000              MOV byte ptr [ECX + 0xc9],BL
004197fe  8b08                      MOV ECX,dword ptr [EAX]
00419800  0fb699d1000000            MOVZX EBX,byte ptr [ECX + 0xd1]
00419807  8899ca000000              MOV byte ptr [ECX + 0xca],BL
0041980d  8b08                      MOV ECX,dword ptr [EAX]
0041980f  0fb699d2000000            MOVZX EBX,byte ptr [ECX + 0xd2]
00419816  8899cb000000              MOV byte ptr [ECX + 0xcb],BL
0041981c  8b08                      MOV ECX,dword ptr [EAX]
0041981e  0fb699d3000000            MOVZX EBX,byte ptr [ECX + 0xd3]
00419825  8899cc000000              MOV byte ptr [ECX + 0xcc],BL
0041982b  0f85a1000000              JNZ LAB_004198d2
00419831  8b08                      MOV ECX,dword ptr [EAX]
00419833  8891d3000000              MOV byte ptr [ECX + 0xd3],DL
00419839  8b08                      MOV ECX,dword ptr [EAX]
0041983b  8891d2000000              MOV byte ptr [ECX + 0xd2],DL
00419841  8b08                      MOV ECX,dword ptr [EAX]
00419843  8891d1000000              MOV byte ptr [ECX + 0xd1],DL
00419849  8b08                      MOV ECX,dword ptr [EAX]
0041984b  8891d0000000              MOV byte ptr [ECX + 0xd0],DL
00419851  8b08                      MOV ECX,dword ptr [EAX]
00419853  8891cf000000              MOV byte ptr [ECX + 0xcf],DL
00419859  8b08                      MOV ECX,dword ptr [EAX]
0041985b  8891ce000000              MOV byte ptr [ECX + 0xce],DL
00419861  8b08                      MOV ECX,dword ptr [EAX]
00419863  8891cd000000              MOV byte ptr [ECX + 0xcd],DL
00419869  f6043e80                  TEST byte ptr [ESI + EDI*0x1],0x80
0041986d  b901000000                MOV ECX,0x1
00419872  7408                      JZ LAB_0041987c
00419874  8b18                      MOV EBX,dword ptr [EAX]
00419876  888bcd000000              MOV byte ptr [EBX + 0xcd],CL
LAB_0041987c:
0041987c  f6043e40                  TEST byte ptr [ESI + EDI*0x1],0x40
00419880  7408                      JZ LAB_0041988a
00419882  8b18                      MOV EBX,dword ptr [EAX]
00419884  888bce000000              MOV byte ptr [EBX + 0xce],CL
LAB_0041988a:
0041988a  f6043e20                  TEST byte ptr [ESI + EDI*0x1],0x20
0041988e  7408                      JZ LAB_00419898
00419890  8b18                      MOV EBX,dword ptr [EAX]
00419892  888bcf000000              MOV byte ptr [EBX + 0xcf],CL
LAB_00419898:
00419898  f6043e10                  TEST byte ptr [ESI + EDI*0x1],0x10
0041989c  7408                      JZ LAB_004198a6
0041989e  8b18                      MOV EBX,dword ptr [EAX]
004198a0  888bd0000000              MOV byte ptr [EBX + 0xd0],CL
LAB_004198a6:
004198a6  f6043e08                  TEST byte ptr [ESI + EDI*0x1],0x8
004198aa  7408                      JZ LAB_004198b4
004198ac  8b18                      MOV EBX,dword ptr [EAX]
004198ae  888bd1000000              MOV byte ptr [EBX + 0xd1],CL
LAB_004198b4:
004198b4  f6043e04                  TEST byte ptr [ESI + EDI*0x1],0x4
004198b8  7408                      JZ LAB_004198c2
004198ba  8b18                      MOV EBX,dword ptr [EAX]
004198bc  888bd2000000              MOV byte ptr [EBX + 0xd2],CL
LAB_004198c2:
004198c2  f6043e02                  TEST byte ptr [ESI + EDI*0x1],0x2
004198c6  740f                      JZ LAB_004198d7
004198c8  8b18                      MOV EBX,dword ptr [EAX]
004198ca  888bd3000000              MOV byte ptr [EBX + 0xd3],CL
004198d0  eb05                      JMP LAB_004198d7
LAB_004198d2:
004198d2  b901000000                MOV ECX,0x1
LAB_004198d7:
004198d7  03f1                      ADD ESI,ECX
004198d9  83c004                    ADD EAX,0x4
004198dc  83fe08                    CMP ESI,0x8
004198df  0f8cdbfeffff              JL LAB_004197c0
004198e5  5f                        POP EDI
004198e6  5e                        POP ESI
004198e7  5d                        POP EBP
004198e8  5b                        POP EBX
004198e9  c20800                    RET 0x8
