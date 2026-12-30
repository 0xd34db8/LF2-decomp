; Function: combo_duj (FUN_00412d80)
; Entry: 0x00412d80
; Size: 222 bytes

FUN_00412d80:
00412d80  56                        PUSH ESI
00412d81  8bf1                      MOV ESI,ECX
00412d83  33d2                      XOR EDX,EDX
00412d85  3896da000000              CMP byte ptr [ESI + 0xda],DL
00412d8b  7515                      JNZ LAB_00412da2
00412d8d  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412d94  750c                      JNZ LAB_00412da2
00412d96  c686da00000001            MOV byte ptr [ESI + 0xda],0x1
00412d9d  ba01000000                MOV EDX,0x1
LAB_00412da2:
00412da2  80beda00000001            CMP byte ptr [ESI + 0xda],0x1
00412da9  752a                      JNZ LAB_00412dd5
00412dab  80bec400000005            CMP byte ptr [ESI + 0xc4],0x5
00412db2  750e                      JNZ LAB_00412dc2
00412db4  c686da00000002            MOV byte ptr [ESI + 0xda],0x2
00412dbb  ba01000000                MOV EDX,0x1
00412dc0  eb13                      JMP LAB_00412dd5
LAB_00412dc2:
00412dc2  52                        PUSH EDX
00412dc3  6a64                      PUSH 0x64
00412dc5  e8a6b3ffff                CALL FUN_0040e170  ; FUN_0040e170
00412dca  85c0                      TEST EAX,EAX
00412dcc  7407                      JZ LAB_00412dd5
00412dce  c686da00000000            MOV byte ptr [ESI + 0xda],0x0
LAB_00412dd5:
00412dd5  80beda00000002            CMP byte ptr [ESI + 0xda],0x2
00412ddc  752c                      JNZ LAB_00412e0a
00412dde  80bebf00000005            CMP byte ptr [ESI + 0xbf],0x5
00412de5  750e                      JNZ LAB_00412df5
00412de7  c686da00000003            MOV byte ptr [ESI + 0xda],0x3
00412dee  ba01000000                MOV EDX,0x1
00412df3  eb15                      JMP LAB_00412e0a
LAB_00412df5:
00412df5  52                        PUSH EDX
00412df6  6a55                      PUSH 0x55
00412df8  8bce                      MOV ECX,ESI
00412dfa  e871b3ffff                CALL FUN_0040e170  ; FUN_0040e170
00412dff  85c0                      TEST EAX,EAX
00412e01  7407                      JZ LAB_00412e0a
00412e03  c686da00000000            MOV byte ptr [ESI + 0xda],0x0
LAB_00412e0a:
00412e0a  80beda00000003            CMP byte ptr [ESI + 0xda],0x3
00412e11  7549                      JNZ LAB_00412e5c
00412e13  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412e16  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00412e1c  69c078010000              IMUL EAX,EAX,0x178
00412e22  8b8408e4070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7e4]
00412e29  85c0                      TEST EAX,EAX
00412e2b  741a                      JZ LAB_00412e47
00412e2d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00412e34  7411                      JZ LAB_00412e47
00412e36  50                        PUSH EAX
00412e37  8bce                      MOV ECX,ESI
00412e39  e892b4ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00412e3e  c686da00000000            MOV byte ptr [ESI + 0xda],0x0
00412e45  5e                        POP ESI
00412e46  c3                        RET
LAB_00412e47:
00412e47  52                        PUSH EDX
00412e48  6a6a                      PUSH 0x6a
00412e4a  8bce                      MOV ECX,ESI
00412e4c  e81fb3ffff                CALL FUN_0040e170  ; FUN_0040e170
00412e51  85c0                      TEST EAX,EAX
00412e53  7407                      JZ LAB_00412e5c
00412e55  c686da00000000            MOV byte ptr [ESI + 0xda],0x0
LAB_00412e5c:
00412e5c  5e                        POP ESI
00412e5d  c3                        RET
