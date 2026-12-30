; Function: combo_dda (FUN_00412ac0)
; Entry: 0x00412ac0
; Size: 222 bytes

FUN_00412ac0:
00412ac0  56                        PUSH ESI
00412ac1  8bf1                      MOV ESI,ECX
00412ac3  33d2                      XOR EDX,EDX
00412ac5  3896d7000000              CMP byte ptr [ESI + 0xd7],DL
00412acb  7515                      JNZ LAB_00412ae2
00412acd  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412ad4  750c                      JNZ LAB_00412ae2
00412ad6  c686d700000001            MOV byte ptr [ESI + 0xd7],0x1
00412add  ba01000000                MOV EDX,0x1
LAB_00412ae2:
00412ae2  80bed700000001            CMP byte ptr [ESI + 0xd7],0x1
00412ae9  752a                      JNZ LAB_00412b15
00412aeb  80bec500000005            CMP byte ptr [ESI + 0xc5],0x5
00412af2  750e                      JNZ LAB_00412b02
00412af4  c686d700000002            MOV byte ptr [ESI + 0xd7],0x2
00412afb  ba01000000                MOV EDX,0x1
00412b00  eb13                      JMP LAB_00412b15
LAB_00412b02:
00412b02  52                        PUSH EDX
00412b03  6a64                      PUSH 0x64
00412b05  e866b6ffff                CALL FUN_0040e170  ; FUN_0040e170
00412b0a  85c0                      TEST EAX,EAX
00412b0c  7407                      JZ LAB_00412b15
00412b0e  c686d700000000            MOV byte ptr [ESI + 0xd7],0x0
LAB_00412b15:
00412b15  80bed700000002            CMP byte ptr [ESI + 0xd7],0x2
00412b1c  752c                      JNZ LAB_00412b4a
00412b1e  80bebe00000005            CMP byte ptr [ESI + 0xbe],0x5
00412b25  750e                      JNZ LAB_00412b35
00412b27  c686d700000003            MOV byte ptr [ESI + 0xd7],0x3
00412b2e  ba01000000                MOV EDX,0x1
00412b33  eb15                      JMP LAB_00412b4a
LAB_00412b35:
00412b35  52                        PUSH EDX
00412b36  6a44                      PUSH 0x44
00412b38  8bce                      MOV ECX,ESI
00412b3a  e831b6ffff                CALL FUN_0040e170  ; FUN_0040e170
00412b3f  85c0                      TEST EAX,EAX
00412b41  7407                      JZ LAB_00412b4a
00412b43  c686d700000000            MOV byte ptr [ESI + 0xd7],0x0
LAB_00412b4a:
00412b4a  80bed700000003            CMP byte ptr [ESI + 0xd7],0x3
00412b51  7549                      JNZ LAB_00412b9c
00412b53  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00412b56  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00412b5c  69c078010000              IMUL EAX,EAX,0x178
00412b62  8b8408dc070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7dc]
00412b69  85c0                      TEST EAX,EAX
00412b6b  741a                      JZ LAB_00412b87
00412b6d  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00412b74  7411                      JZ LAB_00412b87
00412b76  50                        PUSH EAX
00412b77  8bce                      MOV ECX,ESI
00412b79  e852b7ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00412b7e  c686d700000000            MOV byte ptr [ESI + 0xd7],0x0
00412b85  5e                        POP ESI
00412b86  c3                        RET
LAB_00412b87:
00412b87  52                        PUSH EDX
00412b88  6a61                      PUSH 0x61
00412b8a  8bce                      MOV ECX,ESI
00412b8c  e8dfb5ffff                CALL FUN_0040e170  ; FUN_0040e170
00412b91  85c0                      TEST EAX,EAX
00412b93  7407                      JZ LAB_00412b9c
00412b95  c686d700000000            MOV byte ptr [ESI + 0xd7],0x0
LAB_00412b9c:
00412b9c  5e                        POP ESI
00412b9d  c3                        RET
