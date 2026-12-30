; Function: sound_play (FUN_00401a30)
; Entry: 0x00401a30
; Size: 66 bytes

FUN_00401a30:
00401a30  833dccee440000            CMP dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
00401a37  56                        PUSH ESI
00401a38  8bf1                      MOV ESI,ECX
00401a3a  7432                      JZ LAB_00401a6e
00401a3c  8b06                      MOV EAX,dword ptr [ESI]
00401a3e  85c0                      TEST EAX,EAX
00401a40  742c                      JZ LAB_00401a6e
00401a42  8b08                      MOV ECX,dword ptr [EAX]
00401a44  8b5148                    MOV EDX,dword ptr [ECX + 0x48]
00401a47  50                        PUSH EAX
00401a48  ffd2                      CALL EDX
00401a4a  8b06                      MOV EAX,dword ptr [ESI]
00401a4c  8b08                      MOV ECX,dword ptr [EAX]
00401a4e  8b5134                    MOV EDX,dword ptr [ECX + 0x34]
00401a51  6a00                      PUSH 0x0
00401a53  50                        PUSH EAX
00401a54  ffd2                      CALL EDX
00401a56  8b06                      MOV EAX,dword ptr [ESI]
00401a58  8b08                      MOV ECX,dword ptr [EAX]
00401a5a  33d2                      XOR EDX,EDX
00401a5c  39542408                  CMP dword ptr [ESP + 0x8],EDX
00401a60  0f95c2                    SETNZ DL
00401a63  52                        PUSH EDX
00401a64  6a00                      PUSH 0x0
00401a66  6a00                      PUSH 0x0
00401a68  50                        PUSH EAX
00401a69  8b4130                    MOV EAX,dword ptr [ECX + 0x30]
00401a6c  ffd0                      CALL EAX
LAB_00401a6e:
00401a6e  5e                        POP ESI
00401a6f  c20400                    RET 0x4
