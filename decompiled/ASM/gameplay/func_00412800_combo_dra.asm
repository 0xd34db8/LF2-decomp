; Function: combo_dra (FUN_00412800)
; Entry: 0x00412800
; Size: 229 bytes

FUN_00412800:
00412800  56                        PUSH ESI
00412801  8bf1                      MOV ESI,ECX
00412803  33d2                      XOR EDX,EDX
00412805  3896d4000000              CMP byte ptr [ESI + 0xd4],DL
0041280b  7515                      JNZ LAB_00412822
0041280d  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412814  750c                      JNZ LAB_00412822
00412816  c686d400000001            MOV byte ptr [ESI + 0xd4],0x1
0041281d  ba01000000                MOV EDX,0x1
LAB_00412822:
00412822  80bed400000001            CMP byte ptr [ESI + 0xd4],0x1
00412829  752a                      JNZ LAB_00412855
0041282b  80bec200000005            CMP byte ptr [ESI + 0xc2],0x5
00412832  750e                      JNZ LAB_00412842
00412834  c686d400000002            MOV byte ptr [ESI + 0xd4],0x2
0041283b  ba01000000                MOV EDX,0x1
00412840  eb13                      JMP LAB_00412855
LAB_00412842:
00412842  52                        PUSH EDX
00412843  6a64                      PUSH 0x64
00412845  e826b9ffff                CALL FUN_0040e170  ; FUN_0040e170
0041284a  85c0                      TEST EAX,EAX
0041284c  7407                      JZ LAB_00412855
0041284e  c686d400000000            MOV byte ptr [ESI + 0xd4],0x0
LAB_00412855:
00412855  80bed400000002            CMP byte ptr [ESI + 0xd4],0x2
0041285c  752c                      JNZ LAB_0041288a
0041285e  80bebe00000005            CMP byte ptr [ESI + 0xbe],0x5
00412865  750e                      JNZ LAB_00412875
00412867  c686d400000003            MOV byte ptr [ESI + 0xd4],0x3
0041286e  ba01000000                MOV EDX,0x1
00412873  eb15                      JMP LAB_0041288a
LAB_00412875:
00412875  52                        PUSH EDX
00412876  6a52                      PUSH 0x52
00412878  8bce                      MOV ECX,ESI
0041287a  e8f1b8ffff                CALL FUN_0040e170  ; FUN_0040e170
0041287f  85c0                      TEST EAX,EAX
00412881  7407                      JZ LAB_0041288a
00412883  c686d400000000            MOV byte ptr [ESI + 0xd4],0x0
LAB_0041288a:
0041288a  80bed400000003            CMP byte ptr [ESI + 0xd4],0x3
00412891  7550                      JNZ LAB_004128e3
00412893  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412896  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0041289c  69c078010000              IMUL EAX,EAX,0x178
004128a2  8b8408d4070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7d4]
004128a9  85c0                      TEST EAX,EAX
004128ab  7421                      JZ LAB_004128ce
004128ad  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
004128b4  7418                      JZ LAB_004128ce
004128b6  50                        PUSH EAX
004128b7  8bce                      MOV ECX,ESI
004128b9  e812baffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
004128be  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
004128c5  c686d400000000            MOV byte ptr [ESI + 0xd4],0x0
004128cc  5e                        POP ESI
004128cd  c3                        RET
LAB_004128ce:
004128ce  52                        PUSH EDX
004128cf  6a61                      PUSH 0x61
004128d1  8bce                      MOV ECX,ESI
004128d3  e898b8ffff                CALL FUN_0040e170  ; FUN_0040e170
004128d8  85c0                      TEST EAX,EAX
004128da  7407                      JZ LAB_004128e3
004128dc  c686d400000000            MOV byte ptr [ESI + 0xd4],0x0
LAB_004128e3:
004128e3  5e                        POP ESI
004128e4  c3                        RET
