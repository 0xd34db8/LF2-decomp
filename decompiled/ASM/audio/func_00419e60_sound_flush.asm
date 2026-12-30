; Function: sound_flush (FUN_00419e60)
; Entry: 0x00419e60
; Size: 476 bytes

FUN_00419e60:
00419e60  83ec08                    SUB ESP,0x8
00419e63  833dccee440000            CMP dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
00419e6a  0f84d0010000              JZ LAB_0041a040
00419e70  53                        PUSH EBX
00419e71  55                        PUSH EBP
00419e72  56                        PUSH ESI
00419e73  57                        PUSH EDI
00419e74  33db                      XOR EBX,EBX
00419e76  eb08                      JMP LAB_00419e80
LAB_00419e80:
00419e80  83bb8875450000            CMP dword ptr [EBX + DAT_00457588],0x0  ; DAT_00457588, DAT_0045758c
00419e87  0f8ec0000000              JLE LAB_00419f4d
00419e8d  8b8370214500              MOV EAX,dword ptr [EBX + DAT_00452170]  ; DAT_00452170, DAT_00452174
00419e93  8b8bc87b4500              MOV ECX,dword ptr [EBX + DAT_00457bc8]  ; DAT_00457bc8, DAT_00457bcc
00419e99  8d1401                    LEA EDX,[ECX + EAX*0x1]
00419e9c  83fa64                    CMP EDX,0x64
00419e9f  c7838875450000000000      MOV dword ptr [EBX + DAT_00457588],0x0  ; DAT_00457588, DAT_0045758c
00419ea9  7e07                      JLE LAB_00419eb2
00419eab  bd64000000                MOV EBP,0x64
00419eb0  eb0a                      JMP LAB_00419ebc
LAB_00419eb2:
00419eb2  8bea                      MOV EBP,EDX
00419eb4  85ed                      TEST EBP,EBP
00419eb6  0f8e91000000              JLE LAB_00419f4d
LAB_00419ebc:
00419ebc  2bc1                      SUB EAX,ECX
00419ebe  69c0dc050000              IMUL EAX,EAX,0x5dc
00419ec4  8bc8                      MOV ECX,EAX
00419ec6  b81f85eb51                MOV EAX,0x51eb851f
00419ecb  f7e9                      IMUL ECX
00419ecd  8b8b48294500              MOV ECX,dword ptr [EBX + DAT_00452948]  ; DAT_00452948, DAT_0045294c
00419ed3  c1fa05                    SAR EDX,0x5
00419ed6  8bc2                      MOV EAX,EDX
00419ed8  c1e81f                    SHR EAX,0x1f
00419edb  03c2                      ADD EAX,EDX
00419edd  8b11                      MOV EDX,dword ptr [ECX]
00419edf  8db348294500              LEA ESI,[EBX + DAT_00452948]  ; DAT_00452948
00419ee5  50                        PUSH EAX
00419ee6  8b4240                    MOV EAX,dword ptr [EDX + 0x40]
00419ee9  51                        PUSH ECX
00419eea  ffd0                      CALL EAX
00419eec  8b0d00d04400              MOV ECX,dword ptr [DAT_0044d000]  ; DAT_0044d000
00419ef2  83c19c                    ADD ECX,-0x64
00419ef5  69c9d80e0000              IMUL ECX,ECX,0xed8
00419efb  b81f85eb51                MOV EAX,0x51eb851f
00419f00  f7e9                      IMUL ECX
00419f02  8b3e                      MOV EDI,dword ptr [ESI]  ; DAT_00452948
00419f04  c1fa05                    SAR EDX,0x5
00419f07  8bc2                      MOV EAX,EDX
00419f09  c1e81f                    SHR EAX,0x1f
00419f0c  03c2                      ADD EAX,EDX
00419f0e  8d4d9c                    LEA ECX,[EBP + -0x64]
00419f11  69c9d0070000              IMUL ECX,ECX,0x7d0
00419f17  89442410                  MOV dword ptr [ESP + 0x10],EAX
00419f1b  b81f85eb51                MOV EAX,0x51eb851f
00419f20  f7e9                      IMUL ECX
00419f22  8b442410                  MOV EAX,dword ptr [ESP + 0x10]
00419f26  c1fa05                    SAR EDX,0x5
00419f29  8bca                      MOV ECX,EDX
00419f2b  03c2                      ADD EAX,EDX
00419f2d  c1e91f                    SHR ECX,0x1f
00419f30  03c8                      ADD ECX,EAX
00419f32  8b07                      MOV EAX,dword ptr [EDI]
00419f34  8b503c                    MOV EDX,dword ptr [EAX + 0x3c]
00419f37  51                        PUSH ECX
00419f38  57                        PUSH EDI
00419f39  ffd2                      CALL EDX
00419f3b  833d00d0440000            CMP dword ptr [DAT_0044d000],0x0  ; DAT_0044d000
00419f42  7e09                      JLE LAB_00419f4d
00419f44  6a00                      PUSH 0x0
00419f46  8bce                      MOV ECX,ESI
00419f48  e8e37afeff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00419f4d:
00419f4d  83c304                    ADD EBX,0x4
00419f50  81fb40060000              CMP EBX,0x640
00419f56  0f8c24ffffff              JL LAB_00419e80
00419f5c  33db                      XOR EBX,EBX
00419f5e  8bff                      MOV EDI,EDI
LAB_00419f60:
00419f60  83bb103e450000            CMP dword ptr [EBX + DAT_00453e10],0x0  ; DAT_00453e10, DAT_00453e14
00419f67  0f8ec0000000              JLE LAB_0041a02d
00419f6d  8b83c8544500              MOV EAX,dword ptr [EBX + DAT_004554c8]  ; DAT_004554c8, DAT_004554cc
00419f73  8b8be8274500              MOV ECX,dword ptr [EBX + DAT_004527e8]  ; DAT_004527e8, DAT_004527ec
00419f79  8d1401                    LEA EDX,[ECX + EAX*0x1]
00419f7c  83fa64                    CMP EDX,0x64
00419f7f  c783103e450000000000      MOV dword ptr [EBX + DAT_00453e10],0x0  ; DAT_00453e10, DAT_00453e14
00419f89  7e07                      JLE LAB_00419f92
00419f8b  bd64000000                MOV EBP,0x64
00419f90  eb0a                      JMP LAB_00419f9c
LAB_00419f92:
00419f92  8bea                      MOV EBP,EDX
00419f94  85ed                      TEST EBP,EBP
00419f96  0f8e91000000              JLE LAB_0041a02d
LAB_00419f9c:
00419f9c  2bc1                      SUB EAX,ECX
00419f9e  69c0dc050000              IMUL EAX,EAX,0x5dc
00419fa4  8bc8                      MOV ECX,EAX
00419fa6  b81f85eb51                MOV EAX,0x51eb851f
00419fab  f7e9                      IMUL ECX
00419fad  8b8bb01d4500              MOV ECX,dword ptr [EBX + DAT_00451db0]  ; DAT_00451db0, DAT_00451db4
00419fb3  c1fa05                    SAR EDX,0x5
00419fb6  8bc2                      MOV EAX,EDX
00419fb8  c1e81f                    SHR EAX,0x1f
00419fbb  03c2                      ADD EAX,EDX
00419fbd  8b11                      MOV EDX,dword ptr [ECX]
00419fbf  8db3b01d4500              LEA ESI,[EBX + DAT_00451db0]  ; DAT_00451db0
00419fc5  50                        PUSH EAX
00419fc6  8b4240                    MOV EAX,dword ptr [EDX + 0x40]
00419fc9  51                        PUSH ECX
00419fca  ffd0                      CALL EAX
00419fcc  8b0d00d04400              MOV ECX,dword ptr [DAT_0044d000]  ; DAT_0044d000
00419fd2  83c19c                    ADD ECX,-0x64
00419fd5  69c9d80e0000              IMUL ECX,ECX,0xed8
00419fdb  b81f85eb51                MOV EAX,0x51eb851f
00419fe0  f7e9                      IMUL ECX
00419fe2  8b3e                      MOV EDI,dword ptr [ESI]  ; DAT_00451db0
00419fe4  c1fa05                    SAR EDX,0x5
00419fe7  8bc2                      MOV EAX,EDX
00419fe9  c1e81f                    SHR EAX,0x1f
00419fec  03c2                      ADD EAX,EDX
00419fee  8d4d9c                    LEA ECX,[EBP + -0x64]
00419ff1  69c9d0070000              IMUL ECX,ECX,0x7d0
00419ff7  89442414                  MOV dword ptr [ESP + 0x14],EAX
00419ffb  b81f85eb51                MOV EAX,0x51eb851f
0041a000  f7e9                      IMUL ECX
0041a002  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041a006  c1fa05                    SAR EDX,0x5
0041a009  8bca                      MOV ECX,EDX
0041a00b  03c2                      ADD EAX,EDX
0041a00d  c1e91f                    SHR ECX,0x1f
0041a010  03c8                      ADD ECX,EAX
0041a012  8b07                      MOV EAX,dword ptr [EDI]
0041a014  8b503c                    MOV EDX,dword ptr [EAX + 0x3c]
0041a017  51                        PUSH ECX
0041a018  57                        PUSH EDI
0041a019  ffd2                      CALL EDX
0041a01b  833d00d0440000            CMP dword ptr [DAT_0044d000],0x0  ; DAT_0044d000
0041a022  7e09                      JLE LAB_0041a02d
0041a024  6a00                      PUSH 0x0
0041a026  8bce                      MOV ECX,ESI
0041a028  e8037afeff                CALL FUN_00401a30  ; FUN_00401a30
LAB_0041a02d:
0041a02d  83c304                    ADD EBX,0x4
0041a030  81fb40010000              CMP EBX,0x140
0041a036  0f8c24ffffff              JL LAB_00419f60
0041a03c  5f                        POP EDI
0041a03d  5e                        POP ESI
0041a03e  5d                        POP EBP
0041a03f  5b                        POP EBX
LAB_0041a040:
0041a040  83c408                    ADD ESP,0x8
0041a043  c3                        RET
