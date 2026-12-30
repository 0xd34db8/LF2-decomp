; Function: combo_ddj (FUN_00412e60)
; Entry: 0x00412e60
; Size: 222 bytes

FUN_00412e60:
00412e60  56                        PUSH ESI
00412e61  8bf1                      MOV ESI,ECX
00412e63  33d2                      XOR EDX,EDX
00412e65  3896db000000              CMP byte ptr [ESI + 0xdb],DL
00412e6b  7515                      JNZ LAB_00412e82
00412e6d  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412e74  750c                      JNZ LAB_00412e82
00412e76  c686db00000001            MOV byte ptr [ESI + 0xdb],0x1
00412e7d  ba01000000                MOV EDX,0x1
LAB_00412e82:
00412e82  80bedb00000001            CMP byte ptr [ESI + 0xdb],0x1
00412e89  752a                      JNZ LAB_00412eb5
00412e8b  80bec500000005            CMP byte ptr [ESI + 0xc5],0x5
00412e92  750e                      JNZ LAB_00412ea2
00412e94  c686db00000002            MOV byte ptr [ESI + 0xdb],0x2
00412e9b  ba01000000                MOV EDX,0x1
00412ea0  eb13                      JMP LAB_00412eb5
LAB_00412ea2:
00412ea2  52                        PUSH EDX
00412ea3  6a64                      PUSH 0x64
00412ea5  e8c6b2ffff                CALL FUN_0040e170  ; FUN_0040e170
00412eaa  85c0                      TEST EAX,EAX
00412eac  7407                      JZ LAB_00412eb5
00412eae  c686db00000000            MOV byte ptr [ESI + 0xdb],0x0
LAB_00412eb5:
00412eb5  80bedb00000002            CMP byte ptr [ESI + 0xdb],0x2
00412ebc  752c                      JNZ LAB_00412eea
00412ebe  80bebf00000005            CMP byte ptr [ESI + 0xbf],0x5
00412ec5  750e                      JNZ LAB_00412ed5
00412ec7  c686db00000003            MOV byte ptr [ESI + 0xdb],0x3
00412ece  ba01000000                MOV EDX,0x1
00412ed3  eb15                      JMP LAB_00412eea
LAB_00412ed5:
00412ed5  52                        PUSH EDX
00412ed6  6a44                      PUSH 0x44
00412ed8  8bce                      MOV ECX,ESI
00412eda  e891b2ffff                CALL FUN_0040e170  ; FUN_0040e170
00412edf  85c0                      TEST EAX,EAX
00412ee1  7407                      JZ LAB_00412eea
00412ee3  c686db00000000            MOV byte ptr [ESI + 0xdb],0x0
LAB_00412eea:
00412eea  80bedb00000003            CMP byte ptr [ESI + 0xdb],0x3
00412ef1  7549                      JNZ LAB_00412f3c
00412ef3  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412ef6  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00412efc  69c078010000              IMUL EAX,EAX,0x178
00412f02  8b8408e8070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7e8]
00412f09  85c0                      TEST EAX,EAX
00412f0b  741a                      JZ LAB_00412f27
00412f0d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00412f14  7411                      JZ LAB_00412f27
00412f16  50                        PUSH EAX
00412f17  8bce                      MOV ECX,ESI
00412f19  e8b2b3ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00412f1e  c686db00000000            MOV byte ptr [ESI + 0xdb],0x0
00412f25  5e                        POP ESI
00412f26  c3                        RET
LAB_00412f27:
00412f27  52                        PUSH EDX
00412f28  6a6a                      PUSH 0x6a
00412f2a  8bce                      MOV ECX,ESI
00412f2c  e83fb2ffff                CALL FUN_0040e170  ; FUN_0040e170
00412f31  85c0                      TEST EAX,EAX
00412f33  7407                      JZ LAB_00412f3c
00412f35  c686db00000000            MOV byte ptr [ESI + 0xdb],0x0
LAB_00412f3c:
00412f3c  5e                        POP ESI
00412f3d  c3                        RET
