; Function: combo_dla (FUN_004128f0)
; Entry: 0x004128f0
; Size: 229 bytes

FUN_004128f0:
004128f0  56                        PUSH ESI
004128f1  8bf1                      MOV ESI,ECX
004128f3  33d2                      XOR EDX,EDX
004128f5  3896d5000000              CMP byte ptr [ESI + 0xd5],DL
004128fb  7515                      JNZ LAB_00412912
004128fd  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412904  750c                      JNZ LAB_00412912
00412906  c686d500000001            MOV byte ptr [ESI + 0xd5],0x1
0041290d  ba01000000                MOV EDX,0x1
LAB_00412912:
00412912  80bed500000001            CMP byte ptr [ESI + 0xd5],0x1
00412919  752a                      JNZ LAB_00412945
0041291b  80bec300000005            CMP byte ptr [ESI + 0xc3],0x5
00412922  750e                      JNZ LAB_00412932
00412924  c686d500000002            MOV byte ptr [ESI + 0xd5],0x2
0041292b  ba01000000                MOV EDX,0x1
00412930  eb13                      JMP LAB_00412945
LAB_00412932:
00412932  52                        PUSH EDX
00412933  6a64                      PUSH 0x64
00412935  e836b8ffff                CALL FUN_0040e170  ; FUN_0040e170
0041293a  85c0                      TEST EAX,EAX
0041293c  7407                      JZ LAB_00412945
0041293e  c686d500000000            MOV byte ptr [ESI + 0xd5],0x0
LAB_00412945:
00412945  80bed500000002            CMP byte ptr [ESI + 0xd5],0x2
0041294c  752c                      JNZ LAB_0041297a
0041294e  80bebe00000005            CMP byte ptr [ESI + 0xbe],0x5
00412955  750e                      JNZ LAB_00412965
00412957  c686d500000003            MOV byte ptr [ESI + 0xd5],0x3
0041295e  ba01000000                MOV EDX,0x1
00412963  eb15                      JMP LAB_0041297a
LAB_00412965:
00412965  52                        PUSH EDX
00412966  6a4c                      PUSH 0x4c
00412968  8bce                      MOV ECX,ESI
0041296a  e801b8ffff                CALL FUN_0040e170  ; FUN_0040e170
0041296f  85c0                      TEST EAX,EAX
00412971  7407                      JZ LAB_0041297a
00412973  c686d500000000            MOV byte ptr [ESI + 0xd5],0x0
LAB_0041297a:
0041297a  80bed500000003            CMP byte ptr [ESI + 0xd5],0x3
00412981  7550                      JNZ LAB_004129d3
00412983  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412986  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0041298c  69c078010000              IMUL EAX,EAX,0x178
00412992  8b8408d4070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7d4]
00412999  85c0                      TEST EAX,EAX
0041299b  7421                      JZ LAB_004129be
0041299d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
004129a4  7418                      JZ LAB_004129be
004129a6  50                        PUSH EAX
004129a7  8bce                      MOV ECX,ESI
004129a9  e822b9ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
004129ae  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
004129b5  c686d500000000            MOV byte ptr [ESI + 0xd5],0x0
004129bc  5e                        POP ESI
004129bd  c3                        RET
LAB_004129be:
004129be  52                        PUSH EDX
004129bf  6a61                      PUSH 0x61
004129c1  8bce                      MOV ECX,ESI
004129c3  e8a8b7ffff                CALL FUN_0040e170  ; FUN_0040e170
004129c8  85c0                      TEST EAX,EAX
004129ca  7407                      JZ LAB_004129d3
004129cc  c686d500000000            MOV byte ptr [ESI + 0xd5],0x0
LAB_004129d3:
004129d3  5e                        POP ESI
004129d4  c3                        RET
