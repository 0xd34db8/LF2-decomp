; Function: combo_dua (FUN_004129e0)
; Entry: 0x004129e0
; Size: 222 bytes

FUN_004129e0:
004129e0  56                        PUSH ESI
004129e1  8bf1                      MOV ESI,ECX
004129e3  33d2                      XOR EDX,EDX
004129e5  3896d6000000              CMP byte ptr [ESI + 0xd6],DL
004129eb  7515                      JNZ LAB_00412a02
004129ed  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
004129f4  750c                      JNZ LAB_00412a02
004129f6  c686d600000001            MOV byte ptr [ESI + 0xd6],0x1
004129fd  ba01000000                MOV EDX,0x1
LAB_00412a02:
00412a02  80bed600000001            CMP byte ptr [ESI + 0xd6],0x1
00412a09  752a                      JNZ LAB_00412a35
00412a0b  80bec400000005            CMP byte ptr [ESI + 0xc4],0x5
00412a12  750e                      JNZ LAB_00412a22
00412a14  c686d600000002            MOV byte ptr [ESI + 0xd6],0x2
00412a1b  ba01000000                MOV EDX,0x1
00412a20  eb13                      JMP LAB_00412a35
LAB_00412a22:
00412a22  52                        PUSH EDX
00412a23  6a64                      PUSH 0x64
00412a25  e846b7ffff                CALL FUN_0040e170  ; FUN_0040e170
00412a2a  85c0                      TEST EAX,EAX
00412a2c  7407                      JZ LAB_00412a35
00412a2e  c686d600000000            MOV byte ptr [ESI + 0xd6],0x0
LAB_00412a35:
00412a35  80bed600000002            CMP byte ptr [ESI + 0xd6],0x2
00412a3c  752c                      JNZ LAB_00412a6a
00412a3e  80bebe00000005            CMP byte ptr [ESI + 0xbe],0x5
00412a45  750e                      JNZ LAB_00412a55
00412a47  c686d600000003            MOV byte ptr [ESI + 0xd6],0x3
00412a4e  ba01000000                MOV EDX,0x1
00412a53  eb15                      JMP LAB_00412a6a
LAB_00412a55:
00412a55  52                        PUSH EDX
00412a56  6a55                      PUSH 0x55
00412a58  8bce                      MOV ECX,ESI
00412a5a  e811b7ffff                CALL FUN_0040e170  ; FUN_0040e170
00412a5f  85c0                      TEST EAX,EAX
00412a61  7407                      JZ LAB_00412a6a
00412a63  c686d600000000            MOV byte ptr [ESI + 0xd6],0x0
LAB_00412a6a:
00412a6a  80bed600000003            CMP byte ptr [ESI + 0xd6],0x3
00412a71  7549                      JNZ LAB_00412abc
00412a73  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412a76  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00412a7c  69c078010000              IMUL EAX,EAX,0x178
00412a82  8b8408d8070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7d8]
00412a89  85c0                      TEST EAX,EAX
00412a8b  741a                      JZ LAB_00412aa7
00412a8d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00412a94  7411                      JZ LAB_00412aa7
00412a96  50                        PUSH EAX
00412a97  8bce                      MOV ECX,ESI
00412a99  e832b8ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00412a9e  c686d600000000            MOV byte ptr [ESI + 0xd6],0x0
00412aa5  5e                        POP ESI
00412aa6  c3                        RET
LAB_00412aa7:
00412aa7  52                        PUSH EDX
00412aa8  6a61                      PUSH 0x61
00412aaa  8bce                      MOV ECX,ESI
00412aac  e8bfb6ffff                CALL FUN_0040e170  ; FUN_0040e170
00412ab1  85c0                      TEST EAX,EAX
00412ab3  7407                      JZ LAB_00412abc
00412ab5  c686d600000000            MOV byte ptr [ESI + 0xd6],0x0
LAB_00412abc:
00412abc  5e                        POP ESI
00412abd  c3                        RET
