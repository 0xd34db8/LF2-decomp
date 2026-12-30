; Function: combo_dlj (FUN_00412c90)
; Entry: 0x00412c90
; Size: 229 bytes

FUN_00412c90:
00412c90  56                        PUSH ESI
00412c91  8bf1                      MOV ESI,ECX
00412c93  33d2                      XOR EDX,EDX
00412c95  3896d9000000              CMP byte ptr [ESI + 0xd9],DL
00412c9b  7515                      JNZ LAB_00412cb2
00412c9d  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412ca4  750c                      JNZ LAB_00412cb2
00412ca6  c686d900000001            MOV byte ptr [ESI + 0xd9],0x1
00412cad  ba01000000                MOV EDX,0x1
LAB_00412cb2:
00412cb2  80bed900000001            CMP byte ptr [ESI + 0xd9],0x1
00412cb9  752a                      JNZ LAB_00412ce5
00412cbb  80bec300000005            CMP byte ptr [ESI + 0xc3],0x5
00412cc2  750e                      JNZ LAB_00412cd2
00412cc4  c686d900000002            MOV byte ptr [ESI + 0xd9],0x2
00412ccb  ba01000000                MOV EDX,0x1
00412cd0  eb13                      JMP LAB_00412ce5
LAB_00412cd2:
00412cd2  52                        PUSH EDX
00412cd3  6a64                      PUSH 0x64
00412cd5  e896b4ffff                CALL FUN_0040e170  ; FUN_0040e170
00412cda  85c0                      TEST EAX,EAX
00412cdc  7407                      JZ LAB_00412ce5
00412cde  c686d900000000            MOV byte ptr [ESI + 0xd9],0x0
LAB_00412ce5:
00412ce5  80bed900000002            CMP byte ptr [ESI + 0xd9],0x2
00412cec  752c                      JNZ LAB_00412d1a
00412cee  80bebf00000005            CMP byte ptr [ESI + 0xbf],0x5
00412cf5  750e                      JNZ LAB_00412d05
00412cf7  c686d900000003            MOV byte ptr [ESI + 0xd9],0x3
00412cfe  ba01000000                MOV EDX,0x1
00412d03  eb15                      JMP LAB_00412d1a
LAB_00412d05:
00412d05  52                        PUSH EDX
00412d06  6a4c                      PUSH 0x4c
00412d08  8bce                      MOV ECX,ESI
00412d0a  e861b4ffff                CALL FUN_0040e170  ; FUN_0040e170
00412d0f  85c0                      TEST EAX,EAX
00412d11  7407                      JZ LAB_00412d1a
00412d13  c686d900000000            MOV byte ptr [ESI + 0xd9],0x0
LAB_00412d1a:
00412d1a  80bed900000003            CMP byte ptr [ESI + 0xd9],0x3
00412d21  7550                      JNZ LAB_00412d73
00412d23  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412d26  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00412d2c  69c078010000              IMUL EAX,EAX,0x178
00412d32  8b8408e0070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7e0]
00412d39  85c0                      TEST EAX,EAX
00412d3b  7421                      JZ LAB_00412d5e
00412d3d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00412d44  7418                      JZ LAB_00412d5e
00412d46  50                        PUSH EAX
00412d47  8bce                      MOV ECX,ESI
00412d49  e882b5ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00412d4e  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
00412d55  c686d900000000            MOV byte ptr [ESI + 0xd9],0x0
00412d5c  5e                        POP ESI
00412d5d  c3                        RET
LAB_00412d5e:
00412d5e  52                        PUSH EDX
00412d5f  6a6a                      PUSH 0x6a
00412d61  8bce                      MOV ECX,ESI
00412d63  e808b4ffff                CALL FUN_0040e170  ; FUN_0040e170
00412d68  85c0                      TEST EAX,EAX
00412d6a  7407                      JZ LAB_00412d73
00412d6c  c686d900000000            MOV byte ptr [ESI + 0xd9],0x0
LAB_00412d73:
00412d73  5e                        POP ESI
00412d74  c3                        RET
