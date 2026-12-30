; Function: combo_dja (FUN_00412f40)
; Entry: 0x00412f40
; Size: 314 bytes

FUN_00412f40:
00412f40  56                        PUSH ESI
00412f41  8bf1                      MOV ESI,ECX
00412f43  33d2                      XOR EDX,EDX
00412f45  3896dc000000              CMP byte ptr [ESI + 0xdc],DL
00412f4b  7515                      JNZ LAB_00412f62
00412f4d  80bec000000005            CMP byte ptr [ESI + 0xc0],0x5
00412f54  750c                      JNZ LAB_00412f62
00412f56  c686dc00000001            MOV byte ptr [ESI + 0xdc],0x1
00412f5d  ba01000000                MOV EDX,0x1
LAB_00412f62:
00412f62  80bedc00000001            CMP byte ptr [ESI + 0xdc],0x1
00412f69  752a                      JNZ LAB_00412f95
00412f6b  80bebf00000005            CMP byte ptr [ESI + 0xbf],0x5
00412f72  750e                      JNZ LAB_00412f82
00412f74  c686dc00000002            MOV byte ptr [ESI + 0xdc],0x2
00412f7b  ba01000000                MOV EDX,0x1
00412f80  eb13                      JMP LAB_00412f95
LAB_00412f82:
00412f82  52                        PUSH EDX
00412f83  6a64                      PUSH 0x64
00412f85  e8e6b1ffff                CALL FUN_0040e170  ; FUN_0040e170
00412f8a  85c0                      TEST EAX,EAX
00412f8c  7407                      JZ LAB_00412f95
00412f8e  c686dc00000000            MOV byte ptr [ESI + 0xdc],0x0
LAB_00412f95:
00412f95  80bedc00000002            CMP byte ptr [ESI + 0xdc],0x2
00412f9c  752c                      JNZ LAB_00412fca
00412f9e  80bebe00000005            CMP byte ptr [ESI + 0xbe],0x5
00412fa5  750e                      JNZ LAB_00412fb5
00412fa7  c686dc00000003            MOV byte ptr [ESI + 0xdc],0x3
00412fae  ba01000000                MOV EDX,0x1
00412fb3  eb15                      JMP LAB_00412fca
LAB_00412fb5:
00412fb5  52                        PUSH EDX
00412fb6  6a6a                      PUSH 0x6a
00412fb8  8bce                      MOV ECX,ESI
00412fba  e8b1b1ffff                CALL FUN_0040e170  ; FUN_0040e170
00412fbf  85c0                      TEST EAX,EAX
00412fc1  7407                      JZ LAB_00412fca
00412fc3  c686dc00000000            MOV byte ptr [ESI + 0xdc],0x0
LAB_00412fca:
00412fca  80bedc00000003            CMP byte ptr [ESI + 0xdc],0x3
00412fd1  0f859f000000              JNZ LAB_00413076
00412fd7  8b8668030000              MOV EAX,dword ptr [ESI + 0x368]
00412fdd  83b8f406000006            CMP dword ptr [EAX + 0x6f4],0x6
00412fe4  752b                      JNZ LAB_00413011
00412fe6  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
00412fe9  69c978010000              IMUL ECX,ECX,0x178
00412fef  81bc01ec0700002c010000    CMP dword ptr [ECX + EAX*0x1 + 0x7ec],0x12c
00412ffa  7515                      JNZ LAB_00413011
00412ffc  81befc020000b1000000      CMP dword ptr [ESI + 0x2fc],0xb1
00413006  7e09                      JLE LAB_00413011
00413008  833d2884450000            CMP dword ptr [DAT_00458428],0x0  ; DAT_00458428
0041300f  7465                      JZ LAB_00413076
LAB_00413011:
00413011  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
00413014  69c978010000              IMUL ECX,ECX,0x178
0041301a  8b8401ec070000            MOV EAX,dword ptr [ECX + EAX*0x1 + 0x7ec]
00413021  85c0                      TEST EAX,EAX
00413023  7425                      JZ LAB_0041304a
00413025  83be24030000ff            CMP dword ptr [ESI + 0x324],-0x1
0041302c  751c                      JNZ LAB_0041304a
0041302e  83be9800000002            CMP dword ptr [ESI + 0x98],0x2
00413035  7413                      JZ LAB_0041304a
00413037  50                        PUSH EAX
00413038  8bce                      MOV ECX,ESI
0041303a  e891b2ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
0041303f  c686dc00000000            MOV byte ptr [ESI + 0xdc],0x0
00413046  5e                        POP ESI
00413047  c20400                    RET 0x4
LAB_0041304a:
0041304a  83be2803000001            CMP dword ptr [ESI + 0x328],0x1
00413051  750e                      JNZ LAB_00413061
00413053  c7863803000000000000      MOV dword ptr [ESI + 0x338],0x0
0041305d  5e                        POP ESI
0041305e  c20400                    RET 0x4
LAB_00413061:
00413061  52                        PUSH EDX
00413062  6a61                      PUSH 0x61
00413064  8bce                      MOV ECX,ESI
00413066  e805b1ffff                CALL FUN_0040e170  ; FUN_0040e170
0041306b  85c0                      TEST EAX,EAX
0041306d  7407                      JZ LAB_00413076
0041306f  c686dc00000000            MOV byte ptr [ESI + 0xdc],0x0
LAB_00413076:
00413076  5e                        POP ESI
00413077  c20400                    RET 0x4
