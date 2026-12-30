; Function: combo_drj (FUN_00412ba0)
; Entry: 0x00412ba0
; Size: 229 bytes

FUN_00412ba0:
00412ba0  56                        PUSH ESI
00412ba1  8bf1                      MOV ESI,ECX
00412ba3  33d2                      XOR EDX,EDX
00412ba5  3896d8000000              CMP byte ptr [ESI + 0xd8],DL
00412bab  7515                      JNZ LAB_00412bc2
00412bad  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412bb4  750c                      JNZ LAB_00412bc2
00412bb6  c686d800000001            MOV byte ptr [ESI + 0xd8],0x1
00412bbd  ba01000000                MOV EDX,0x1
LAB_00412bc2:
00412bc2  80bed800000001            CMP byte ptr [ESI + 0xd8],0x1
00412bc9  752a                      JNZ LAB_00412bf5
00412bcb  80bec200000005            CMP byte ptr [ESI + 0xc2],0x5
00412bd2  750e                      JNZ LAB_00412be2
00412bd4  c686d800000002            MOV byte ptr [ESI + 0xd8],0x2
00412bdb  ba01000000                MOV EDX,0x1
00412be0  eb13                      JMP LAB_00412bf5
LAB_00412be2:
00412be2  52                        PUSH EDX
00412be3  6a64                      PUSH 0x64
00412be5  e886b5ffff                CALL FUN_0040e170  ; FUN_0040e170
00412bea  85c0                      TEST EAX,EAX
00412bec  7407                      JZ LAB_00412bf5
00412bee  c686d800000000            MOV byte ptr [ESI + 0xd8],0x0
LAB_00412bf5:
00412bf5  80bed800000002            CMP byte ptr [ESI + 0xd8],0x2
00412bfc  752c                      JNZ LAB_00412c2a
00412bfe  80bebf00000005            CMP byte ptr [ESI + 0xbf],0x5
00412c05  750e                      JNZ LAB_00412c15
00412c07  c686d800000003            MOV byte ptr [ESI + 0xd8],0x3
00412c0e  ba01000000                MOV EDX,0x1
00412c13  eb15                      JMP LAB_00412c2a
LAB_00412c15:
00412c15  52                        PUSH EDX
00412c16  6a52                      PUSH 0x52
00412c18  8bce                      MOV ECX,ESI
00412c1a  e851b5ffff                CALL FUN_0040e170  ; FUN_0040e170
00412c1f  85c0                      TEST EAX,EAX
00412c21  7407                      JZ LAB_00412c2a
00412c23  c686d800000000            MOV byte ptr [ESI + 0xd8],0x0
LAB_00412c2a:
00412c2a  80bed800000003            CMP byte ptr [ESI + 0xd8],0x3
00412c31  7550                      JNZ LAB_00412c83
00412c33  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412c36  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00412c3c  69c078010000              IMUL EAX,EAX,0x178
00412c42  8b8408e0070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7e0]
00412c49  85c0                      TEST EAX,EAX
00412c4b  7421                      JZ LAB_00412c6e
00412c4d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00412c54  7418                      JZ LAB_00412c6e
00412c56  50                        PUSH EAX
00412c57  8bce                      MOV ECX,ESI
00412c59  e872b6ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00412c5e  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
00412c65  c686d800000000            MOV byte ptr [ESI + 0xd8],0x0
00412c6c  5e                        POP ESI
00412c6d  c3                        RET
LAB_00412c6e:
00412c6e  52                        PUSH EDX
00412c6f  6a6a                      PUSH 0x6a
00412c71  8bce                      MOV ECX,ESI
00412c73  e8f8b4ffff                CALL FUN_0040e170  ; FUN_0040e170
00412c78  85c0                      TEST EAX,EAX
00412c7a  7407                      JZ LAB_00412c83
00412c7c  c686d800000000            MOV byte ptr [ESI + 0xd8],0x0
LAB_00412c83:
00412c83  5e                        POP ESI
00412c84  c3                        RET
