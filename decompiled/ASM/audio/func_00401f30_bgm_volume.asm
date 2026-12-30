; Function: bgm_volume (FUN_00401f30)
; Entry: 0x00401f30
; Size: 208 bytes

FUN_00401f30:
00401f30  83ec08                    SUB ESP,0x8
00401f33  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401f38  85c0                      TEST EAX,EAX
00401f3a  c7042400000000            MOV dword ptr [ESP],0x0
00401f41  7506                      JNZ LAB_00401f49
LAB_00401f43:
00401f43  33c0                      XOR EAX,EAX
00401f45  83c408                    ADD ESP,0x8
00401f48  c3                        RET
LAB_00401f49:
00401f49  8b08                      MOV ECX,dword ptr [EAX]
00401f4b  8d1424                    LEA EDX,[ESP]
00401f4e  52                        PUSH EDX
00401f4f  6864a24400                PUSH DAT_0044a264  ; DAT_0044a264
00401f54  50                        PUSH EAX
00401f55  8b01                      MOV EAX,dword ptr [ECX]
00401f57  ffd0                      CALL EAX
00401f59  85c0                      TEST EAX,EAX
00401f5b  7ce6                      JL LAB_00401f43
00401f5d  8b0424                    MOV EAX,dword ptr [ESP]
00401f60  8b08                      MOV ECX,dword ptr [EAX]
00401f62  56                        PUSH ESI
00401f63  8d542408                  LEA EDX,[ESP + 0x8]
00401f67  52                        PUSH EDX
00401f68  50                        PUSH EAX
00401f69  8b4120                    MOV EAX,dword ptr [ECX + 0x20]
00401f6c  ffd0                      CALL EAX
00401f6e  8bf0                      MOV ESI,EAX
00401f70  81fe01400080              CMP ESI,0x80004001
00401f76  7513                      JNZ LAB_00401f8b
00401f78  8b442404                  MOV EAX,dword ptr [ESP + 0x4]
00401f7c  8b08                      MOV ECX,dword ptr [EAX]
00401f7e  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401f81  50                        PUSH EAX
00401f82  ffd2                      CALL EDX
00401f84  8bc6                      MOV EAX,ESI
00401f86  5e                        POP ESI
00401f87  83c408                    ADD ESP,0x8
00401f8a  c3                        RET
LAB_00401f8b:
00401f8b  85f6                      TEST ESI,ESI
00401f8d  7d13                      JGE LAB_00401fa2
00401f8f  8b442404                  MOV EAX,dword ptr [ESP + 0x4]
00401f93  8b08                      MOV ECX,dword ptr [EAX]
00401f95  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401f98  50                        PUSH EAX
00401f99  ffd2                      CALL EDX
00401f9b  8bc6                      MOV EAX,ESI
00401f9d  5e                        POP ESI
00401f9e  83c408                    ADD ESP,0x8
00401fa1  c3                        RET
LAB_00401fa2:
00401fa2  8b442410                  MOV EAX,dword ptr [ESP + 0x10]
00401fa6  85c0                      TEST EAX,EAX
00401fa8  7526                      JNZ LAB_00401fd0
00401faa  8b442404                  MOV EAX,dword ptr [ESP + 0x4]
00401fae  8b08                      MOV ECX,dword ptr [EAX]
00401fb0  8b511c                    MOV EDX,dword ptr [ECX + 0x1c]
00401fb3  68f0d8ffff                PUSH 0xffffd8f0
00401fb8  50                        PUSH EAX
00401fb9  ffd2                      CALL EDX
00401fbb  8bf0                      MOV ESI,EAX
00401fbd  8b442404                  MOV EAX,dword ptr [ESP + 0x4]
00401fc1  8b10                      MOV EDX,dword ptr [EAX]
00401fc3  50                        PUSH EAX
00401fc4  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
00401fc7  ffd0                      CALL EAX
00401fc9  8bc6                      MOV EAX,ESI
00401fcb  5e                        POP ESI
00401fcc  83c408                    ADD ESP,0x8
00401fcf  c3                        RET
LAB_00401fd0:
00401fd0  8b4c2404                  MOV ECX,dword ptr [ESP + 0x4]
00401fd4  8b11                      MOV EDX,dword ptr [ECX]
00401fd6  8bf0                      MOV ESI,EAX
00401fd8  c1e604                    SHL ESI,0x4
00401fdb  03f0                      ADD ESI,EAX
00401fdd  8d8436c4f0ffff            LEA EAX,[ESI + ESI*0x1 + 0xfffff0c4]
00401fe4  50                        PUSH EAX
00401fe5  51                        PUSH ECX
00401fe6  8b4a1c                    MOV ECX,dword ptr [EDX + 0x1c]
00401fe9  ffd1                      CALL ECX
00401feb  8bf0                      MOV ESI,EAX
00401fed  8b442404                  MOV EAX,dword ptr [ESP + 0x4]
00401ff1  8b10                      MOV EDX,dword ptr [EAX]
00401ff3  50                        PUSH EAX
00401ff4  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
00401ff7  ffd0                      CALL EAX
00401ff9  8bc6                      MOV EAX,ESI
00401ffb  5e                        POP ESI
00401ffc  83c408                    ADD ESP,0x8
00401fff  c3                        RET
