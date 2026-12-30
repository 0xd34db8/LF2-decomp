; Function: draw_entity (FUN_0040de30)
; Entry: 0x0040de30
; Size: 819 bytes

FUN_0040de30:
0040de30  51                        PUSH ECX
0040de31  53                        PUSH EBX
0040de32  55                        PUSH EBP
0040de33  56                        PUSH ESI
0040de34  33ed                      XOR EBP,EBP
0040de36  8bf1                      MOV ESI,ECX
0040de38  39aeb4000000              CMP dword ptr [ESI + 0xb4],EBP
0040de3e  57                        PUSH EDI
0040de3f  896c2410                  MOV dword ptr [ESP + local_4],EBP
0040de43  7d0f                      JGE LAB_0040de54
0040de45  8b442420                  MOV EAX,dword ptr [ESP + Stack[0xc]]
0040de49  8d2c40                    LEA EBP,[EAX + EAX*0x2]
0040de4c  8d6c2dfd                  LEA EBP,[EBP + EBP*0x1 + -0x3]
0040de50  896c2410                  MOV dword ptr [ESP + local_4],EBP
LAB_0040de54:
0040de54  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040de57  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040de5d  69c078010000              IMUL EAX,EAX,0x178
0040de63  03c8                      ADD ECX,EAX
0040de65  81b9ac0700000d270000      CMP dword ptr [ECX + 0x7ac],0x270d
0040de6f  0f8587010000              JNZ LAB_0040dffc
0040de75  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0040de7c  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x8]]
0040de80  0f859c000000              JNZ LAB_0040df22
0040de86  8b461c                    MOV EAX,dword ptr [ESI + 0x1c]
0040de89  2b81f4070000              SUB EAX,dword ptr [ECX + 0x7f4]
0040de8f  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040de95  034610                    ADD EAX,dword ptr [ESI + 0x10]
0040de98  53                        PUSH EBX
0040de99  2b44241c                  SUB EAX,dword ptr [ESP + Stack[0x4]]
0040de9d  03c5                      ADD EAX,EBP
0040de9f  7927                      JNS LAB_0040dec8
0040dea1  8b9618030000              MOV EDX,dword ptr [ESI + 0x318]
0040dea7  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040deaa  52                        PUSH EDX
0040deab  8b5618                    MOV EDX,dword ptr [ESI + 0x18]
0040deae  6a00                      PUSH 0x0
0040deb0  6a01                      PUSH 0x1
0040deb2  50                        PUSH EAX
0040deb3  69c078010000              IMUL EAX,EAX,0x178
0040deb9  2b9408f8070000            SUB EDX,dword ptr [EAX + ECX*0x1 + 0x7f8]
0040dec0  035614                    ADD EDX,dword ptr [ESI + 0x14]
0040dec3  52                        PUSH EDX
0040dec4  6a00                      PUSH 0x0
0040dec6  eb55                      JMP LAB_0040df1d
LAB_0040dec8:
0040dec8  3dca020000                CMP EAX,0x2ca
0040decd  7e2a                      JLE LAB_0040def9
0040decf  8b9618030000              MOV EDX,dword ptr [ESI + 0x318]
0040ded5  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040ded8  52                        PUSH EDX
0040ded9  8b5618                    MOV EDX,dword ptr [ESI + 0x18]
0040dedc  6a00                      PUSH 0x0
0040dede  6a01                      PUSH 0x1
0040dee0  50                        PUSH EAX
0040dee1  69c078010000              IMUL EAX,EAX,0x178
0040dee7  2b9408f8070000            SUB EDX,dword ptr [EAX + ECX*0x1 + 0x7f8]
0040deee  035614                    ADD EDX,dword ptr [ESI + 0x14]
0040def1  52                        PUSH EDX
0040def2  68ca020000                PUSH 0x2ca
0040def7  eb24                      JMP LAB_0040df1d
LAB_0040def9:
0040def9  8bbe18030000              MOV EDI,dword ptr [ESI + 0x318]
0040deff  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040df02  57                        PUSH EDI
0040df03  8b7e18                    MOV EDI,dword ptr [ESI + 0x18]
0040df06  6a00                      PUSH 0x0
0040df08  6a01                      PUSH 0x1
0040df0a  52                        PUSH EDX
0040df0b  69d278010000              IMUL EDX,EDX,0x178
0040df11  2bbc0af8070000            SUB EDI,dword ptr [EDX + ECX*0x1 + 0x7f8]
0040df18  037e14                    ADD EDI,dword ptr [ESI + 0x14]
0040df1b  57                        PUSH EDI
0040df1c  50                        PUSH EAX
LAB_0040df1d:
0040df1d  e84edfffff                CALL FUN_0040be70  ; FUN_0040be70
LAB_0040df22:
0040df22  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
0040df29  0f852c020000              JNZ LAB_0040e15b
0040df2f  8b7e70                    MOV EDI,dword ptr [ESI + 0x70]
0040df32  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040df38  57                        PUSH EDI
0040df39  e8f2dfffff                CALL FUN_0040bf30  ; FUN_0040bf30
0040df3e  69ff78010000              IMUL EDI,EDI,0x178
0040df44  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040df4a  8b940ff4070000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x7f4]
0040df51  03561c                    ADD EDX,dword ptr [ESI + 0x1c]
0040df54  53                        PUSH EBX
0040df55  035610                    ADD EDX,dword ptr [ESI + 0x10]
0040df58  2b54241c                  SUB EDX,dword ptr [ESP + Stack[0x4]]
0040df5c  03d5                      ADD EDX,EBP
0040df5e  2bd0                      SUB EDX,EAX
0040df60  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040df63  792f                      JNS LAB_0040df94
0040df65  8b9618030000              MOV EDX,dword ptr [ESI + 0x318]
0040df6b  52                        PUSH EDX
0040df6c  8b5618                    MOV EDX,dword ptr [ESI + 0x18]
0040df6f  6a01                      PUSH 0x1
0040df71  6a01                      PUSH 0x1
0040df73  50                        PUSH EAX
0040df74  69c078010000              IMUL EAX,EAX,0x178
0040df7a  2b9408f8070000            SUB EDX,dword ptr [EAX + ECX*0x1 + 0x7f8]
0040df81  035614                    ADD EDX,dword ptr [ESI + 0x14]
0040df84  52                        PUSH EDX
0040df85  6a00                      PUSH 0x0
0040df87  e8e4deffff                CALL FUN_0040be70  ; FUN_0040be70
0040df8c  5f                        POP EDI
0040df8d  5e                        POP ESI
0040df8e  5d                        POP EBP
0040df8f  5b                        POP EBX
0040df90  59                        POP ECX
0040df91  c20c00                    RET 0xc
LAB_0040df94:
0040df94  81faca020000              CMP EDX,0x2ca
0040df9a  7e32                      JLE LAB_0040dfce
0040df9c  8b9618030000              MOV EDX,dword ptr [ESI + 0x318]
0040dfa2  52                        PUSH EDX
0040dfa3  8b5618                    MOV EDX,dword ptr [ESI + 0x18]
0040dfa6  6a01                      PUSH 0x1
0040dfa8  6a01                      PUSH 0x1
0040dfaa  50                        PUSH EAX
0040dfab  69c078010000              IMUL EAX,EAX,0x178
0040dfb1  2b9408f8070000            SUB EDX,dword ptr [EAX + ECX*0x1 + 0x7f8]
0040dfb8  035614                    ADD EDX,dword ptr [ESI + 0x14]
0040dfbb  52                        PUSH EDX
0040dfbc  68ca020000                PUSH 0x2ca
0040dfc1  e8aadeffff                CALL FUN_0040be70  ; FUN_0040be70
0040dfc6  5f                        POP EDI
0040dfc7  5e                        POP ESI
0040dfc8  5d                        POP EBP
0040dfc9  5b                        POP EBX
0040dfca  59                        POP ECX
0040dfcb  c20c00                    RET 0xc
LAB_0040dfce:
0040dfce  8bbe18030000              MOV EDI,dword ptr [ESI + 0x318]
0040dfd4  57                        PUSH EDI
0040dfd5  8b7e18                    MOV EDI,dword ptr [ESI + 0x18]
0040dfd8  6a01                      PUSH 0x1
0040dfda  6a01                      PUSH 0x1
0040dfdc  50                        PUSH EAX
0040dfdd  69c078010000              IMUL EAX,EAX,0x178
0040dfe3  2bbc08f8070000            SUB EDI,dword ptr [EAX + ECX*0x1 + 0x7f8]
0040dfea  037e14                    ADD EDI,dword ptr [ESI + 0x14]
0040dfed  57                        PUSH EDI
0040dfee  52                        PUSH EDX
0040dfef  e87cdeffff                CALL FUN_0040be70  ; FUN_0040be70
0040dff4  5f                        POP EDI
0040dff5  5e                        POP ESI
0040dff6  5d                        POP EBP
0040dff7  5b                        POP EBX
0040dff8  59                        POP ECX
0040dff9  c20c00                    RET 0xc
LAB_0040dffc:
0040dffc  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0040e003  8b7c2418                  MOV EDI,dword ptr [ESP + Stack[0x4]]
0040e007  7548                      JNZ LAB_0040e051
0040e009  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e00c  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x8]]
0040e010  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040e016  8bd0                      MOV EDX,EAX
0040e018  53                        PUSH EBX
0040e019  69d278010000              IMUL EDX,EDX,0x178
0040e01f  8b9e18030000              MOV EBX,dword ptr [ESI + 0x318]
0040e025  53                        PUSH EBX
0040e026  6a00                      PUSH 0x0
0040e028  6a01                      PUSH 0x1
0040e02a  50                        PUSH EAX
0040e02b  8b4618                    MOV EAX,dword ptr [ESI + 0x18]
0040e02e  2b840af8070000            SUB EAX,dword ptr [EDX + ECX*0x1 + 0x7f8]
0040e035  03d1                      ADD EDX,ECX
0040e037  034614                    ADD EAX,dword ptr [ESI + 0x14]
0040e03a  50                        PUSH EAX
0040e03b  8b461c                    MOV EAX,dword ptr [ESI + 0x1c]
0040e03e  2b82f4070000              SUB EAX,dword ptr [EDX + 0x7f4]
0040e044  034610                    ADD EAX,dword ptr [ESI + 0x10]
0040e047  2bc7                      SUB EAX,EDI
0040e049  03c5                      ADD EAX,EBP
0040e04b  50                        PUSH EAX
0040e04c  e81fdeffff                CALL FUN_0040be70  ; FUN_0040be70
LAB_0040e051:
0040e051  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
0040e058  7560                      JNZ LAB_0040e0ba
0040e05a  8b54241c                  MOV EDX,dword ptr [ESP + Stack[0x8]]
0040e05e  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e061  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040e067  8b6e18                    MOV EBP,dword ptr [ESI + 0x18]
0040e06a  52                        PUSH EDX
0040e06b  8b9618030000              MOV EDX,dword ptr [ESI + 0x318]
0040e071  52                        PUSH EDX
0040e072  8bd0                      MOV EDX,EAX
0040e074  69d278010000              IMUL EDX,EDX,0x178
0040e07a  2bac0af8070000            SUB EBP,dword ptr [EDX + ECX*0x1 + 0x7f8]
0040e081  6a01                      PUSH 0x1
0040e083  036e14                    ADD EBP,dword ptr [ESI + 0x14]
0040e086  6a01                      PUSH 0x1
0040e088  50                        PUSH EAX
0040e089  55                        PUSH EBP
0040e08a  50                        PUSH EAX
0040e08b  8bd9                      MOV EBX,ECX
0040e08d  e89edeffff                CALL FUN_0040bf30  ; FUN_0040bf30
0040e092  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
0040e095  8b6c2428                  MOV EBP,dword ptr [ESP + local_4]
0040e099  69c978010000              IMUL ECX,ECX,0x178
0040e09f  8b9419f4070000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x7f4]
0040e0a6  03561c                    ADD EDX,dword ptr [ESI + 0x1c]
0040e0a9  8bcb                      MOV ECX,EBX
0040e0ab  035610                    ADD EDX,dword ptr [ESI + 0x10]
0040e0ae  2bd7                      SUB EDX,EDI
0040e0b0  03d5                      ADD EDX,EBP
0040e0b2  2bd0                      SUB EDX,EAX
0040e0b4  52                        PUSH EDX
0040e0b5  e8b6ddffff                CALL FUN_0040be70  ; FUN_0040be70
LAB_0040e0ba:
0040e0ba  8b8e04030000              MOV ECX,dword ptr [ESI + 0x304]
0040e0c0  b856555555                MOV EAX,0x55555556
0040e0c5  f7e9                      IMUL ECX
0040e0c7  8bc2                      MOV EAX,EDX
0040e0c9  c1e81f                    SHR EAX,0x1f
0040e0cc  03c2                      ADD EAX,EDX
0040e0ce  3986fc020000              CMP dword ptr [ESI + 0x2fc],EAX
0040e0d4  0f8d81000000              JGE LAB_0040e15b
0040e0da  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
0040e0dd  8b9668030000              MOV EDX,dword ptr [ESI + 0x368]
0040e0e3  69c978010000              IMUL ECX,ECX,0x178
0040e0e9  83bc112408000000          CMP dword ptr [ECX + EDX*0x1 + 0x824],0x0
0040e0f1  7e68                      JLE LAB_0040e15b
0040e0f3  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e0f6  69c078010000              IMUL EAX,EAX,0x178
0040e0fc  8bca                      MOV ECX,EDX
0040e0fe  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0040e104  03c1                      ADD EAX,ECX
0040e106  8b8828080000              MOV ECX,dword ptr [EAX + 0x828]
0040e10c  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
0040e112  52                        PUSH EDX
0040e113  034e18                    ADD ECX,dword ptr [ESI + 0x18]
0040e116  034e14                    ADD ECX,dword ptr [ESI + 0x14]
0040e119  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0040e120  51                        PUSH ECX
0040e121  8b0d7cfd4400              MOV ECX,dword ptr [DAT_0044fd7c]  ; DAT_0044fd7c
0040e127  750e                      JNZ LAB_0040e137
0040e129  8b9024080000              MOV EDX,dword ptr [EAX + 0x824]
0040e12f  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
0040e135  eb0c                      JMP LAB_0040e143
LAB_0040e137:
0040e137  8b90f4070000              MOV EDX,dword ptr [EAX + 0x7f4]
0040e13d  2b9024080000              SUB EDX,dword ptr [EAX + 0x824]
LAB_0040e143:
0040e143  03561c                    ADD EDX,dword ptr [ESI + 0x1c]
0040e146  035610                    ADD EDX,dword ptr [ESI + 0x10]
0040e149  2bd7                      SUB EDX,EDI
0040e14b  03d5                      ADD EDX,EBP
0040e14d  52                        PUSH EDX
0040e14e  6a03                      PUSH 0x3
0040e150  6a01                      PUSH 0x1
0040e152  6a14                      PUSH 0x14
0040e154  6a00                      PUSH 0x0
0040e156  e8b5110300                CALL FUN_0043f310  ; FUN_0043f310
LAB_0040e15b:
0040e15b  5f                        POP EDI
0040e15c  5e                        POP ESI
0040e15d  5d                        POP EBP
0040e15e  5b                        POP EBX
0040e15f  59                        POP ECX
0040e160  c20c00                    RET 0xc
