; Function: tournament_2on2 (FUN_00434ab0)
; Entry: 0x00434ab0
; Size: 9468 bytes

FUN_00434ab0:
00434ab0  81ecf8090000              SUB ESP,0x9f8
00434ab6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00434abb  33c4                      XOR EAX,ESP
00434abd  898424f4090000            MOV dword ptr [ESP + local_4],EAX
00434ac4  8b8424fc090000            MOV EAX,dword ptr [ESP + Stack[0x4]]
00434acb  8b9424040a0000            MOV EDX,dword ptr [ESP + Stack[0xc]]
00434ad2  53                        PUSH EBX
00434ad3  55                        PUSH EBP
00434ad4  56                        PUSH ESI
00434ad5  8bb4240c0a0000            MOV ESI,dword ptr [ESP + Stack[0x8]]
00434adc  57                        PUSH EDI
00434add  894c2414                  MOV dword ptr [ESP + local_9f4],ECX
00434ae1  89442418                  MOV dword ptr [ESP + local_9f0],EAX
00434ae5  89742410                  MOV dword ptr [ESP + local_9f8],ESI
00434ae9  8954242c                  MOV dword ptr [ESP + local_9dc],EDX
00434aed  e87ed0ffff                CALL FUN_00431b70  ; FUN_00431b70
00434af2  33c0                      XOR EAX,EAX
00434af4  833e78                    CMP dword ptr [ESI],0x78
00434af7  8d4801                    LEA ECX,[EAX + 0x1]
00434afa  8d5002                    LEA EDX,[EAX + 0x2]
00434afd  8d7803                    LEA EDI,[EAX + 0x3]
00434b00  8d5804                    LEA EBX,[EAX + 0x4]
00434b03  0f8516010000              JNZ LAB_00434c1f
00434b09  c70679000000              MOV dword ptr [ESI],0x79
00434b0f  891508d14400              MOV dword ptr [DAT_0044d108],EDX  ; DAT_0044d108
00434b15  8915e8d04400              MOV dword ptr [DAT_0044d0e8],EDX  ; DAT_0044d0e8
00434b1b  89150cd14400              MOV dword ptr [DAT_0044d10c],EDX  ; DAT_0044d10c
00434b21  83caff                    OR EDX,0xffffffff
00434b24  a314144500                MOV [DAT_00451414],EAX  ; DAT_00451414
00434b29  a310144500                MOV [DAT_00451410],EAX  ; DAT_00451410
00434b2e  890d44134500              MOV dword ptr [DAT_00451344],ECX  ; DAT_00451344
00434b34  c705c0d04400ffffffff      MOV dword ptr [DAT_0044d0c0],0xffffffff  ; DAT_0044d0c0
00434b3e  a364134500                MOV [DAT_00451364],EAX  ; DAT_00451364
00434b43  890d00d14400              MOV dword ptr [DAT_0044d100],ECX  ; DAT_0044d100
00434b49  a3e0d04400                MOV [DAT_0044d0e0],EAX  ; DAT_0044d0e0
00434b4e  890d48134500              MOV dword ptr [DAT_00451348],ECX  ; DAT_00451348
00434b54  c705c4d04400ffffffff      MOV dword ptr [DAT_0044d0c4],0xffffffff  ; DAT_0044d0c4
00434b5e  a368134500                MOV [DAT_00451368],EAX  ; DAT_00451368
00434b63  890d04d14400              MOV dword ptr [DAT_0044d104],ECX  ; DAT_0044d104
00434b69  890de4d04400              MOV dword ptr [DAT_0044d0e4],ECX  ; DAT_0044d0e4
00434b6f  890d4c134500              MOV dword ptr [DAT_0045134c],ECX  ; DAT_0045134c
00434b75  c705c8d04400ffffffff      MOV dword ptr [DAT_0044d0c8],0xffffffff  ; DAT_0044d0c8
00434b7f  a36c134500                MOV [DAT_0045136c],EAX  ; DAT_0045136c
00434b84  890d50134500              MOV dword ptr [DAT_00451350],ECX  ; DAT_00451350
00434b8a  c705ccd04400ffffffff      MOV dword ptr [DAT_0044d0cc],0xffffffff  ; DAT_0044d0cc
00434b94  a370134500                MOV [DAT_00451370],EAX  ; DAT_00451370
00434b99  893decd04400              MOV dword ptr [DAT_0044d0ec],EDI  ; DAT_0044d0ec
00434b9f  890d54134500              MOV dword ptr [DAT_00451354],ECX  ; DAT_00451354
00434ba5  8915d0d04400              MOV dword ptr [DAT_0044d0d0],EDX  ; DAT_0044d0d0
00434bab  a374134500                MOV [DAT_00451374],EAX  ; DAT_00451374
00434bb0  893d10d14400              MOV dword ptr [DAT_0044d110],EDI  ; DAT_0044d110
00434bb6  891df0d04400              MOV dword ptr [DAT_0044d0f0],EBX  ; DAT_0044d0f0
00434bbc  890d58134500              MOV dword ptr [DAT_00451358],ECX  ; DAT_00451358
00434bc2  8915d4d04400              MOV dword ptr [DAT_0044d0d4],EDX  ; DAT_0044d0d4
00434bc8  a378134500                MOV [DAT_00451378],EAX  ; DAT_00451378
00434bcd  893d14d14400              MOV dword ptr [DAT_0044d114],EDI  ; DAT_0044d114
00434bd3  c705f4d0440005000000      MOV dword ptr [DAT_0044d0f4],0x5  ; DAT_0044d0f4
00434bdd  890d5c134500              MOV dword ptr [DAT_0045135c],ECX  ; DAT_0045135c
00434be3  8915d8d04400              MOV dword ptr [DAT_0044d0d8],EDX  ; DAT_0044d0d8
00434be9  a37c134500                MOV [DAT_0045137c],EAX  ; DAT_0045137c
00434bee  891d18d14400              MOV dword ptr [DAT_0044d118],EBX  ; DAT_0044d118
00434bf4  c705f8d0440006000000      MOV dword ptr [DAT_0044d0f8],0x6  ; DAT_0044d0f8
00434bfe  890d60134500              MOV dword ptr [DAT_00451360],ECX  ; DAT_00451360
00434c04  8915dcd04400              MOV dword ptr [DAT_0044d0dc],EDX  ; DAT_0044d0dc
00434c0a  a380134500                MOV [DAT_00451380],EAX  ; DAT_00451380
00434c0f  891d1cd14400              MOV dword ptr [DAT_0044d11c],EBX  ; DAT_0044d11c
00434c15  c705fcd0440007000000      MOV dword ptr [DAT_0044d0fc],0x7  ; DAT_0044d0fc
LAB_00434c1f:
00434c1f  8b0e                      MOV ECX,dword ptr [ESI]
00434c21  83f979                    CMP ECX,0x79
00434c24  0f8cee070000              JL LAB_00435418
00434c2a  a10c144500                MOV EAX,[DAT_0045140c]  ; DAT_0045140c
00434c2f  83c001                    ADD EAX,0x1
00434c32  99                        CDQ
00434c33  be1e000000                MOV ESI,0x1e
00434c38  f7fe                      IDIV ESI
00434c3a  83f97b                    CMP ECX,0x7b
00434c3d  89150c144500              MOV dword ptr [DAT_0045140c],EDX  ; DAT_0045140c
00434c43  7f47                      JG LAB_00434c8c
00434c45  8b442418                  MOV EAX,dword ptr [ESP + local_9f0]
00434c49  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00434c4f  50                        PUSH EAX
00434c50  6a00                      PUSH 0x0
00434c52  6a00                      PUSH 0x0
00434c54  6a00                      PUSH 0x0
00434c56  6a6a                      PUSH 0x6a
00434c58  6a1b                      PUSH 0x1b
00434c5a  c74424401b000000          MOV dword ptr [ESP + local_9e0],0x1b
00434c62  c74424386a000000          MOV dword ptr [ESP + local_9e8],0x6a
00434c6a  e8a1a30000                CALL FUN_0043f010  ; FUN_0043f010
00434c6f  689a4d3200                PUSH 0x324d9a
00434c74  6a29                      PUSH 0x29
00434c76  6883000000                PUSH 0x83
00434c7b  6880010000                PUSH 0x180
00434c80  6a2f                      PUSH 0x2f
00434c82  e8d904feff                CALL FUN_00415160  ; FUN_00415160
00434c87  83c414                    ADD ESP,0x14
00434c8a  eb2a                      JMP LAB_00434cb6
LAB_00434c8c:
00434c8c  8b4c2418                  MOV ECX,dword ptr [ESP + local_9f0]
00434c90  51                        PUSH ECX
00434c91  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00434c97  6a00                      PUSH 0x0
00434c99  6a00                      PUSH 0x0
00434c9b  6a09                      PUSH 0x9
00434c9d  6a7e                      PUSH 0x7e
00434c9f  6a77                      PUSH 0x77
00434ca1  c7442440cdffffff          MOV dword ptr [ESP + local_9e0],0xffffffcd
00434ca9  c74424387e000000          MOV dword ptr [ESP + local_9e8],0x7e
00434cb1  e85aa30000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00434cb6:
00434cb6  8b742418                  MOV ESI,dword ptr [ESP + local_9f0]
00434cba  8b6c2420                  MOV EBP,dword ptr [ESP + local_9e8]
00434cbe  8b7c2428                  MOV EDI,dword ptr [ESP + local_9e0]
00434cc2  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00434cc8  56                        PUSH ESI
00434cc9  6a00                      PUSH 0x0
00434ccb  6a00                      PUSH 0x0
00434ccd  6a15                      PUSH 0x15
00434ccf  8d5517                    LEA EDX,[EBP + 0x17]
00434cd2  52                        PUSH EDX
00434cd3  8d8735010000              LEA EAX,[EDI + 0x135]
00434cd9  50                        PUSH EAX
00434cda  e831a30000                CALL FUN_0043f010  ; FUN_0043f010
00434cdf  56                        PUSH ESI
00434ce0  6a00                      PUSH 0x0
00434ce2  6a00                      PUSH 0x0
00434ce4  6a10                      PUSH 0x10
00434ce6  8d8dd7000000              LEA ECX,[EBP + 0xd7]
00434cec  51                        PUSH ECX
00434ced  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00434cf3  8d97e8000000              LEA EDX,[EDI + 0xe8]
00434cf9  52                        PUSH EDX
00434cfa  e811a30000                CALL FUN_0043f010  ; FUN_0043f010
00434cff  8d9ddd000000              LEA EBX,[EBP + 0xdd]
00434d05  81c5df000000              ADD EBP,0xdf
00434d0b  be00d14400                MOV ESI,DAT_0044d100  ; DAT_0044d100
00434d10  81c7ed000000              ADD EDI,0xed
LAB_00434d16:
00434d16  689a4d3200                PUSH 0x324d9a
00434d1b  6a24                      PUSH 0x24
00434d1d  6a49                      PUSH 0x49
00434d1f  8d47fb                    LEA EAX,[EDI + -0x5]
00434d22  53                        PUSH EBX
00434d23  50                        PUSH EAX
00434d24  e83704feff                CALL FUN_00415160  ; FUN_00415160
00434d29  8b4c242c                  MOV ECX,dword ptr [ESP + local_9f0]
00434d2d  8b16                      MOV EDX,dword ptr [ESI]  ; DAT_0044d100
00434d2f  83c414                    ADD ESP,0x14
00434d32  51                        PUSH ECX
00434d33  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00434d39  6a00                      PUSH 0x0
00434d3b  6a00                      PUSH 0x0
00434d3d  83c210                    ADD EDX,0x10
00434d40  52                        PUSH EDX
00434d41  55                        PUSH EBP
00434d42  57                        PUSH EDI
00434d43  e8c8a20000                CALL FUN_0043f010  ; FUN_0043f010
00434d48  83c608                    ADD ESI,0x8
00434d4b  83c778                    ADD EDI,0x78
00434d4e  81fe20d14400              CMP ESI,DAT_0044d120  ; DAT_0044d120
00434d54  7cc0                      JL LAB_00434d16
00434d56  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
00434d5c  83f908                    CMP ECX,0x8
00434d5f  0f8d2a040000              JGE LAB_0043518f
00434d65  33ed                      XOR EBP,EBP
00434d67  392d10144500              CMP dword ptr [DAT_00451410],EBP  ; DAT_00451410
00434d6d  0f85c9010000              JNZ LAB_00434f3c
00434d73  392da4134500              CMP dword ptr [DAT_004513a4],EBP  ; DAT_004513a4
00434d79  8d5d01                    LEA EBX,[EBP + 0x1]
00434d7c  7412                      JZ LAB_00434d90
00434d7e  c7048dc0d04400ffffffff    MOV dword ptr [ECX*0x4 + DAT_0044d0c0],0xffffffff  ; DAT_0044d0c0
00434d89  891c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBX  ; DAT_00451344
LAB_00434d90:
00434d90  392db0134500              CMP dword ptr [DAT_004513b0],EBP  ; DAT_004513b0
00434d96  8b7c2414                  MOV EDI,dword ptr [ESP + local_9f4]
00434d9a  0f8487000000              JZ LAB_00434e27
00434da0  011c8dc0d04400            ADD dword ptr [ECX*0x4 + DAT_0044d0c0],EBX  ; DAT_0044d0c0
00434da7  8b348dc0d04400            MOV ESI,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00434dae  892c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBP  ; DAT_00451344
00434db5  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
00434dbb  3bb08023d804              CMP ESI,dword ptr [EAX + 0x4d82380]
00434dc1  7d52                      JGE LAB_00434e15
LAB_00434dc3:
00434dc3  8b04b0                    MOV EAX,dword ptr [EAX + ESI*0x4]
00434dc6  39a8f8060000              CMP dword ptr [EAX + 0x6f8],EBP
00434dcc  7529                      JNZ LAB_00434df7
00434dce  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
00434dd4  b867666666                MOV EAX,0x66666667
00434dd9  f7ea                      IMUL EDX
00434ddb  c1fa02                    SAR EDX,0x2
00434dde  8bc2                      MOV EAX,EDX
00434de0  c1e81f                    SHR EAX,0x1f
00434de3  03c2                      ADD EAX,EDX
00434de5  83f805                    CMP EAX,0x5
00434de8  7405                      JZ LAB_00434def
00434dea  83f803                    CMP EAX,0x3
00434ded  7538                      JNZ LAB_00434e27
LAB_00434def:
00434def  391d28844500              CMP dword ptr [DAT_00458428],EBX  ; DAT_00458428
00434df5  7430                      JZ LAB_00434e27
LAB_00434df7:
00434df7  03f3                      ADD ESI,EBX
00434df9  89348dc0d04400            MOV dword ptr [ECX*0x4 + DAT_0044d0c0],ESI  ; DAT_0044d0c0
00434e00  892c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBP  ; DAT_00451344
00434e07  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
00434e0d  3bb08023d804              CMP ESI,dword ptr [EAX + 0x4d82380]
00434e13  7cae                      JL LAB_00434dc3
LAB_00434e15:
00434e15  c7048dc0d04400ffffffff    MOV dword ptr [ECX*0x4 + DAT_0044d0c0],0xffffffff  ; DAT_0044d0c0
00434e20  891c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBX  ; DAT_00451344
LAB_00434e27:
00434e27  392dac134500              CMP dword ptr [DAT_004513ac],EBP  ; DAT_004513ac
00434e2d  0f8490000000              JZ LAB_00434ec3
00434e33  83048dc0d04400ff          ADD dword ptr [ECX*0x4 + DAT_0044d0c0],-0x1  ; DAT_0044d0c0
00434e3b  8b048dc0d04400            MOV EAX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00434e42  83f8ff                    CMP EAX,-0x1
00434e45  892c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBP  ; DAT_00451344
00434e4c  746e                      JZ LAB_00434ebc
LAB_00434e4e:
00434e4e  7d15                      JGE LAB_00434e65
00434e50  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
00434e56  8b908023d804              MOV EDX,dword ptr [EAX + 0x4d82380]
00434e5c  2bd3                      SUB EDX,EBX
00434e5e  89148dc0d04400            MOV dword ptr [ECX*0x4 + DAT_0044d0c0],EDX  ; DAT_0044d0c0
LAB_00434e65:
00434e65  8b348dc0d04400            MOV ESI,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00434e6c  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
00434e72  8b04b0                    MOV EAX,dword ptr [EAX + ESI*0x4]
00434e75  39a8f8060000              CMP dword ptr [EAX + 0x6f8],EBP
00434e7b  7529                      JNZ LAB_00434ea6
00434e7d  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
00434e83  b867666666                MOV EAX,0x66666667
00434e88  f7ea                      IMUL EDX
00434e8a  c1fa02                    SAR EDX,0x2
00434e8d  8bc2                      MOV EAX,EDX
00434e8f  c1e81f                    SHR EAX,0x1f
00434e92  03c2                      ADD EAX,EDX
00434e94  83f805                    CMP EAX,0x5
00434e97  7405                      JZ LAB_00434e9e
00434e99  83f803                    CMP EAX,0x3
00434e9c  7525                      JNZ LAB_00434ec3
LAB_00434e9e:
00434e9e  391d28844500              CMP dword ptr [DAT_00458428],EBX  ; DAT_00458428
00434ea4  741d                      JZ LAB_00434ec3
LAB_00434ea6:
00434ea6  8d46ff                    LEA EAX,[ESI + -0x1]
00434ea9  83f8ff                    CMP EAX,-0x1
00434eac  89048dc0d04400            MOV dword ptr [ECX*0x4 + DAT_0044d0c0],EAX  ; DAT_0044d0c0
00434eb3  892c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBP  ; DAT_00451344
00434eba  7592                      JNZ LAB_00434e4e
LAB_00434ebc:
00434ebc  891c8d44134500            MOV dword ptr [ECX*0x4 + DAT_00451344],EBX  ; DAT_00451344
LAB_00434ec3:
00434ec3  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00434ec9  741f                      JZ LAB_00434eea
00434ecb  55                        PUSH EBP
00434ecc  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00434ed1  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00434ed7  e854cbfcff                CALL FUN_00401a30  ; FUN_00401a30
00434edc  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
00434ee2  891d10144500              MOV dword ptr [DAT_00451410],EBX  ; DAT_00451410
00434ee8  eb56                      JMP LAB_00434f40
LAB_00434eea:
00434eea  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00434ef0  744e                      JZ LAB_00434f40
00434ef2  55                        PUSH EBP
00434ef3  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00434ef8  892db8134500              MOV dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00434efe  e82dcbfcff                CALL FUN_00401a30  ; FUN_00401a30
00434f03  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
00434f09  3bcd                      CMP ECX,EBP
00434f0b  7e10                      JLE LAB_00434f1d
00434f0d  2bcb                      SUB ECX,EBX
00434f0f  890d14144500              MOV dword ptr [DAT_00451414],ECX  ; DAT_00451414
00434f15  891d10144500              MOV dword ptr [DAT_00451410],EBX  ; DAT_00451410
00434f1b  eb23                      JMP LAB_00434f40
LAB_00434f1d:
00434f1d  8b4c2410                  MOV ECX,dword ptr [ESP + local_9f8]
00434f21  c7010a000000              MOV dword ptr [ECX],0xa
00434f27  8bcf                      MOV ECX,EDI
00434f29  e842cdffff                CALL FUN_00431c70  ; FUN_00431c70
00434f2e  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
00434f34  892d80754500              MOV dword ptr [DAT_00457580],EBP  ; DAT_00457580
00434f3a  eb04                      JMP LAB_00434f40
LAB_00434f3c:
00434f3c  8b7c2414                  MOV EDI,dword ptr [ESP + local_9f4]
LAB_00434f40:
00434f40  392d10144500              CMP dword ptr [DAT_00451410],EBP  ; DAT_00451410
00434f46  bbff000000                MOV EBX,0xff
00434f4b  895c241c                  MOV dword ptr [ESP + local_9ec],EBX
00434f4f  752e                      JNZ LAB_00434f7f
00434f51  8b350c144500              MOV ESI,dword ptr [DAT_0045140c]  ; DAT_0045140c
00434f57  b8abaaaa2a                MOV EAX,0x2aaaaaab
00434f5c  f7ee                      IMUL ESI
00434f5e  8bc2                      MOV EAX,EDX
00434f60  c1e81f                    SHR EAX,0x1f
00434f63  03c2                      ADD EAX,EDX
00434f65  8d1440                    LEA EDX,[EAX + EAX*0x2]
00434f68  03d2                      ADD EDX,EDX
00434f6a  2bf2                      SUB ESI,EDX
00434f6c  8bc6                      MOV EAX,ESI
00434f6e  c1e004                    SHL EAX,0x4
00434f71  2bc6                      SUB EAX,ESI
00434f73  03c0                      ADD EAX,EAX
00434f75  8d5819                    LEA EBX,[EAX + 0x19]
00434f78  83c046                    ADD EAX,0x46
00434f7b  8944241c                  MOV dword ptr [ESP + local_9ec],EAX
LAB_00434f7f:
00434f7f  8b0c8dc0d04400            MOV ECX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00434f86  8b742428                  MOV ESI,dword ptr [ESP + local_9e0]
00434f8a  3bcd                      CMP ECX,EBP
00434f8c  8b6c2420                  MOV EBP,dword ptr [ESP + local_9e8]
00434f90  7d53                      JGE LAB_00434fe5
00434f92  8b442418                  MOV EAX,dword ptr [ESP + local_9f0]
00434f96  50                        PUSH EAX
00434f97  33ff                      XOR EDI,EDI
00434f99  57                        PUSH EDI
00434f9a  57                        PUSH EDI
00434f9b  6aff                      PUSH -0x1
00434f9d  8d4d35                    LEA ECX,[EBP + 0x35]
00434fa0  51                        PUSH ECX
00434fa1  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
00434fa7  8d5619                    LEA EDX,[ESI + 0x19]
00434faa  52                        PUSH EDX
00434fab  e860a00000                CALL FUN_0043f010  ; FUN_0043f010
00434fb0  0fb64c241c                MOVZX ECX,byte ptr [ESP + local_9ec]
00434fb5  81c900ff0000              OR ECX,0xff00
00434fbb  8d85ce000000              LEA EAX,[EBP + 0xce]
00434fc1  50                        PUSH EAX
00434fc2  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00434fc7  0fb6d3                    MOVZX EDX,BL
00434fca  c1e108                    SHL ECX,0x8
00434fcd  83c63b                    ADD ESI,0x3b
00434fd0  56                        PUSH ESI
00434fd1  0bca                      OR ECX,EDX
00434fd3  51                        PUSH ECX
00434fd4  57                        PUSH EDI
00434fd5  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
00434fda  50                        PUSH EAX
00434fdb  e8b0c2fcff                CALL FUN_00401290  ; FUN_00401290
00434fe0  83c418                    ADD ESP,0x18
00434fe3  eb74                      JMP LAB_00435059
LAB_00434fe5:
00434fe5  8b542418                  MOV EDX,dword ptr [ESP + local_9f0]
00434fe9  52                        PUSH EDX
00434fea  6a00                      PUSH 0x0
00434fec  6a00                      PUSH 0x0
00434fee  6aff                      PUSH -0x1
00434ff0  8d4535                    LEA EAX,[EBP + 0x35]
00434ff3  50                        PUSH EAX
00434ff4  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
00434ffa  8b0c88                    MOV ECX,dword ptr [EAX + ECX*0x4]
00434ffd  8b89fc060000              MOV ECX,dword ptr [ECX + 0x6fc]
00435003  8d5619                    LEA EDX,[ESI + 0x19]
00435006  52                        PUSH EDX
00435007  e804a00000                CALL FUN_0043f010  ; FUN_0043f010
0043500c  0fb644241c                MOVZX EAX,byte ptr [ESP + local_9ec]
00435011  0d00ff0000                OR EAX,0xff00
00435016  8d95ce000000              LEA EDX,[EBP + 0xce]
0043501c  52                        PUSH EDX
0043501d  8b1514144500              MOV EDX,dword ptr [DAT_00451414]  ; DAT_00451414
00435023  c1e008                    SHL EAX,0x8
00435026  0fb6cb                    MOVZX ECX,BL
00435029  0bc1                      OR EAX,ECX
0043502b  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
00435031  83c63b                    ADD ESI,0x3b
00435034  56                        PUSH ESI
00435035  50                        PUSH EAX
00435036  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
0043503d  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00435040  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00435045  6a00                      PUSH 0x0
00435047  81c224530200              ADD EDX,0x25324
0043504d  52                        PUSH EDX
0043504e  50                        PUSH EAX
0043504f  e83cc2fcff                CALL FUN_00401290  ; FUN_00401290
00435054  83c418                    ADD ESP,0x18
00435057  33ff                      XOR EDI,EDI
LAB_00435059:
00435059  8b1510144500              MOV EDX,dword ptr [DAT_00451410]  ; DAT_00451410
0043505f  83fa01                    CMP EDX,0x1
00435062  0f85a4000000              JNZ LAB_0043510c
00435068  393db0134500              CMP dword ptr [DAT_004513b0],EDI  ; DAT_004513b0
0043506e  8b1d14144500              MOV EBX,dword ptr [DAT_00451414]  ; DAT_00451414
00435074  7508                      JNZ LAB_0043507e
00435076  393dac134500              CMP dword ptr [DAT_004513ac],EDI  ; DAT_004513ac
0043507c  7413                      JZ LAB_00435091
LAB_0043507e:
0043507e  33c9                      XOR ECX,ECX
00435080  393c9d64134500            CMP dword ptr [EBX*0x4 + DAT_00451364],EDI  ; DAT_00451364
00435087  0f9ec1                    SETLE CL
0043508a  890c9d64134500            MOV dword ptr [EBX*0x4 + DAT_00451364],ECX  ; DAT_00451364
LAB_00435091:
00435091  393db4134500              CMP dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
00435097  7448                      JZ LAB_004350e1
00435099  57                        PUSH EDI
0043509a  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0043509f  893db4134500              MOV dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
004350a5  e886c9fcff                CALL FUN_00401a30  ; FUN_00401a30
004350aa  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
004350b0  83c101                    ADD ECX,0x1
004350b3  83f908                    CMP ECX,0x8
004350b6  893d10144500              MOV dword ptr [DAT_00451410],EDI  ; DAT_00451410
004350bc  890d14144500              MOV dword ptr [DAT_00451414],ECX  ; DAT_00451414
004350c2  0f85c7000000              JNZ LAB_0043518f
004350c8  8b542410                  MOV EDX,dword ptr [ESP + local_9f8]
004350cc  c7027a000000              MOV dword ptr [EDX],0x7a
004350d2  c7050814450000000000      MOV dword ptr [DAT_00451408],0x0  ; DAT_00451408
004350dc  e9ae000000                JMP LAB_0043518f
LAB_004350e1:
004350e1  393db8134500              CMP dword ptr [DAT_004513b8],EDI  ; DAT_004513b8
004350e7  742b                      JZ LAB_00435114
004350e9  57                        PUSH EDI
004350ea  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
004350ef  893db8134500              MOV dword ptr [DAT_004513b8],EDI  ; DAT_004513b8
004350f5  e836c9fcff                CALL FUN_00401a30  ; FUN_00401a30
004350fa  8b1510144500              MOV EDX,dword ptr [DAT_00451410]  ; DAT_00451410
00435100  83ea01                    SUB EDX,0x1
00435103  891510144500              MOV dword ptr [DAT_00451410],EDX  ; DAT_00451410
00435109  83fa01                    CMP EDX,0x1
LAB_0043510c:
0043510c  7c7b                      JL LAB_00435189
0043510e  8b1d14144500              MOV EBX,dword ptr [DAT_00451414]  ; DAT_00451414
LAB_00435114:
00435114  83fa01                    CMP EDX,0x1
00435117  b8ff000000                MOV EAX,0xff
0043511c  8bc8                      MOV ECX,EAX
0043511e  752a                      JNZ LAB_0043514a
00435120  8b0d0c144500              MOV ECX,dword ptr [DAT_0045140c]  ; DAT_0045140c
00435126  b8abaaaa2a                MOV EAX,0x2aaaaaab
0043512b  f7e9                      IMUL ECX
0043512d  8bc2                      MOV EAX,EDX
0043512f  c1e81f                    SHR EAX,0x1f
00435132  03c2                      ADD EAX,EDX
00435134  8d0440                    LEA EAX,[EAX + EAX*0x2]
00435137  03c0                      ADD EAX,EAX
00435139  2bc8                      SUB ECX,EAX
0043513b  8bc1                      MOV EAX,ECX
0043513d  c1e004                    SHL EAX,0x4
00435140  2bc1                      SUB EAX,ECX
00435142  03c0                      ADD EAX,EAX
00435144  8d4819                    LEA ECX,[EAX + 0x19]
00435147  83c046                    ADD EAX,0x46
LAB_0043514a:
0043514a  0fb6d0                    MOVZX EDX,AL
0043514d  81ca00ff0000              OR EDX,0xff00
00435153  81c5fd000000              ADD EBP,0xfd
00435159  0fb6c1                    MOVZX EAX,CL
0043515c  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00435162  55                        PUSH EBP
00435163  c1e208                    SHL EDX,0x8
00435166  56                        PUSH ESI
00435167  0bd0                      OR EDX,EAX
00435169  393c9d64134500            CMP dword ptr [EBX*0x4 + DAT_00451364],EDI  ; DAT_00451364
00435170  52                        PUSH EDX
00435171  57                        PUSH EDI
00435172  7507                      JNZ LAB_0043517b
00435174  68909a4400                PUSH s_Computer_00449a90  ; s_Computer_00449a90, str="Computer"
00435179  eb05                      JMP LAB_00435180
LAB_0043517b:
0043517b  68149d4400                PUSH s_Human_00449d14  ; s_Human_00449d14, str=" Human"
LAB_00435180:
00435180  51                        PUSH ECX
00435181  e80ac1fcff                CALL FUN_00401290  ; FUN_00401290
00435186  83c418                    ADD ESP,0x18
LAB_00435189:
00435189  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
LAB_0043518f:
0043518f  33d2                      XOR EDX,EDX
00435191  33c0                      XOR EAX,EAX
00435193  85c9                      TEST ECX,ECX
00435195  891540134500              MOV dword ptr [DAT_00451340],EDX  ; DAT_00451340
0043519b  7e24                      JLE LAB_004351c1
0043519d  8d4900                    LEA ECX,[ECX]
LAB_004351a0:
004351a0  833c856413450000          CMP dword ptr [EAX*0x4 + DAT_00451364],0x0  ; DAT_00451364, DAT_00451368
004351a8  7e0a                      JLE LAB_004351b4
004351aa  83c201                    ADD EDX,0x1
004351ad  89148564134500            MOV dword ptr [EAX*0x4 + DAT_00451364],EDX  ; DAT_00451364, DAT_00451368
LAB_004351b4:
004351b4  83c001                    ADD EAX,0x1
004351b7  3bc1                      CMP EAX,ECX
004351b9  7ce5                      JL LAB_004351a0
004351bb  891540134500              MOV dword ptr [DAT_00451340],EDX  ; DAT_00451340
LAB_004351c1:
004351c1  33ff                      XOR EDI,EDI
004351c3  85c9                      TEST ECX,ECX
004351c5  0f8e1f010000              JLE LAB_004352ea
004351cb  33ed                      XOR EBP,EBP
004351cd  8d4900                    LEA ECX,[ECX]
LAB_004351d0:
004351d0  8bc7                      MOV EAX,EDI
004351d2  2501000080                AND EAX,0x80000001
004351d7  bb4d000000                MOV EBX,0x4d
004351dc  c7442424e6000000          MOV dword ptr [ESP + local_9e4],0xe6
004351e4  7905                      JNS LAB_004351eb
004351e6  48                        DEC EAX
004351e7  83c8fe                    OR EAX,0xfffffffe
004351ea  40                        INC EAX
LAB_004351eb:
004351eb  8b0cbde0d04400            MOV ECX,dword ptr [EDI*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0, DAT_0044d0e4
004351f2  f7d8                      NEG EAX
004351f4  1bc0                      SBB EAX,EAX
004351f6  83e0ec                    AND EAX,0xffffffec
004351f9  83c00a                    ADD EAX,0xa
004351fc  8d1428                    LEA EDX,[EAX + EBP*0x1]
004351ff  8b442428                  MOV EAX,dword ptr [ESP + local_9e0]
00435203  8d3402                    LEA ESI,[EDX + EAX*0x1]
00435206  8b442420                  MOV EAX,dword ptr [ESP + local_9e8]
0043520a  894c241c                  MOV dword ptr [ESP + local_9ec],ECX
0043520e  8b0c8dc0d04400            MOV ECX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0, DAT_0044d0c4
00435215  05fc000000                ADD EAX,0xfc
0043521a  85c9                      TEST ECX,ECX
0043521c  7c2a                      JL LAB_00435248
0043521e  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00435224  52                        PUSH EDX
00435225  8b542418                  MOV EDX,dword ptr [ESP + local_9f4]
00435229  6a00                      PUSH 0x0
0043522b  6a00                      PUSH 0x0
0043522d  6aff                      PUSH -0x1
0043522f  50                        PUSH EAX
00435230  8d86d8000000              LEA EAX,[ESI + 0xd8]
00435236  50                        PUSH EAX
00435237  8b82d4070000              MOV EAX,dword ptr [EDX + 0x7d4]
0043523d  8b0c88                    MOV ECX,dword ptr [EAX + ECX*0x4]
00435240  8b8928070000              MOV ECX,dword ptr [ECX + 0x728]
00435246  eb1b                      JMP LAB_00435263
LAB_00435248:
00435248  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043524e  51                        PUSH ECX
0043524f  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00435255  6a00                      PUSH 0x0
00435257  6a00                      PUSH 0x0
00435259  6a01                      PUSH 0x1
0043525b  50                        PUSH EAX
0043525c  8d96d8000000              LEA EDX,[ESI + 0xd8]
00435262  52                        PUSH EDX
LAB_00435263:
00435263  e8a89d0000                CALL FUN_0043f010  ; FUN_0043f010
00435268  8b44241c                  MOV EAX,dword ptr [ESP + local_9ec]
0043526c  833c856413450000          CMP dword ptr [EAX*0x4 + DAT_00451364],0x0  ; DAT_00451364
00435274  8d048564134500            LEA EAX,[EAX*0x4 + DAT_00451364]  ; DAT_00451364
0043527b  7511                      JNZ LAB_0043528e
0043527d  bbc8000000                MOV EBX,0xc8
00435282  c60520d3440043            MOV byte ptr [DAT_0044d320],0x43  ; DAT_0044d320
00435289  8d4bce                    LEA ECX,[EBX + -0x32]
0043528c  eb0d                      JMP LAB_0043529b
LAB_0043528e:
0043528e  8a00                      MOV AL,byte ptr [EAX]  ; DAT_00451364
00435290  8a4c2424                  MOV CL,byte ptr [ESP + local_9e4]
00435294  0430                      ADD AL,0x30
00435296  a220d34400                MOV [DAT_0044d320],AL  ; DAT_0044d320
LAB_0043529b:
0043529b  8b442420                  MOV EAX,dword ptr [ESP + local_9e8]
0043529f  0fb6c9                    MOVZX ECX,CL
004352a2  0fb6d3                    MOVZX EDX,BL
004352a5  052b010000                ADD EAX,0x12b
004352aa  50                        PUSH EAX
004352ab  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004352b0  c1e110                    SHL ECX,0x10
004352b3  0bca                      OR ECX,EDX
004352b5  81c6e5000000              ADD ESI,0xe5
004352bb  56                        PUSH ESI
004352bc  81c900790000              OR ECX,0x7900
004352c2  51                        PUSH ECX
004352c3  682f478f00                PUSH 0x8f472f
004352c8  6820d34400                PUSH DAT_0044d320  ; DAT_0044d320
004352cd  50                        PUSH EAX
004352ce  e8bdbffcff                CALL FUN_00401290  ; FUN_00401290
004352d3  8b0d14144500              MOV ECX,dword ptr [DAT_00451414]  ; DAT_00451414
004352d9  83c701                    ADD EDI,0x1
004352dc  83c418                    ADD ESP,0x18
004352df  83c53c                    ADD EBP,0x3c
004352e2  3bf9                      CMP EDI,ECX
004352e4  0f8ce6feffff              JL LAB_004351d0
LAB_004352ea:
004352ea  83f908                    CMP ECX,0x8
004352ed  0f8d25010000              JGE LAB_00435418
004352f3  8bf1                      MOV ESI,ECX
004352f5  81e601000080              AND ESI,0x80000001
004352fb  bb4d000000                MOV EBX,0x4d
00435300  c7442424e6000000          MOV dword ptr [ESP + local_9e4],0xe6
00435308  7905                      JNS LAB_0043530f
0043530a  4e                        DEC ESI
0043530b  83cefe                    OR ESI,0xfffffffe
0043530e  46                        INC ESI
LAB_0043530f:
0043530f  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00435316  8b048dc0d04400            MOV EAX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
0043531d  8b6c2420                  MOV EBP,dword ptr [ESP + local_9e8]
00435321  8b7c2428                  MOV EDI,dword ptr [ESP + local_9e0]
00435325  f7de                      NEG ESI
00435327  1bf6                      SBB ESI,ESI
00435329  8954241c                  MOV dword ptr [ESP + local_9ec],EDX
0043532d  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00435333  83e6ec                    AND ESI,0xffffffec
00435336  52                        PUSH EDX
00435337  83c60a                    ADD ESI,0xa
0043533a  85c0                      TEST EAX,EAX
0043533c  6a00                      PUSH 0x0
0043533e  6a00                      PUSH 0x0
00435340  7c30                      JL LAB_00435372
00435342  6aff                      PUSH -0x1
00435344  8d95fc000000              LEA EDX,[EBP + 0xfc]
0043534a  52                        PUSH EDX
0043534b  8bd1                      MOV EDX,ECX
0043534d  c1e204                    SHL EDX,0x4
00435350  2bd1                      SUB EDX,ECX
00435352  8d0c96                    LEA ECX,[ESI + EDX*0x4]
00435355  8d9439d8000000            LEA EDX,[ECX + EDI*0x1 + 0xd8]
0043535c  8b4c2428                  MOV ECX,dword ptr [ESP + local_9f4]
00435360  52                        PUSH EDX
00435361  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
00435367  8b0482                    MOV EAX,dword ptr [EDX + EAX*0x4]
0043536a  8b8828070000              MOV ECX,dword ptr [EAX + 0x728]
00435370  eb21                      JMP LAB_00435393
LAB_00435372:
00435372  8bd1                      MOV EDX,ECX
00435374  6a01                      PUSH 0x1
00435376  8d85fc000000              LEA EAX,[EBP + 0xfc]
0043537c  c1e204                    SHL EDX,0x4
0043537f  2bd1                      SUB EDX,ECX
00435381  50                        PUSH EAX
00435382  8d0496                    LEA EAX,[ESI + EDX*0x4]
00435385  8d8c38d8000000            LEA ECX,[EAX + EDI*0x1 + 0xd8]
0043538c  51                        PUSH ECX
0043538d  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
LAB_00435393:
00435393  e8789c0000                CALL FUN_0043f010  ; FUN_0043f010
00435398  833d1014450001            CMP dword ptr [DAT_00451410],0x1  ; DAT_00451410
0043539f  7c77                      JL LAB_00435418
004353a1  8b54241c                  MOV EDX,dword ptr [ESP + local_9ec]
004353a5  833c956413450000          CMP dword ptr [EDX*0x4 + DAT_00451364],0x0  ; DAT_00451364
004353ad  7511                      JNZ LAB_004353c0
004353af  bbc8000000                MOV EBX,0xc8
004353b4  c60520d3440043            MOV byte ptr [DAT_0044d320],0x43  ; DAT_0044d320
004353bb  8d4bce                    LEA ECX,[EBX + -0x32]
004353be  eb10                      JMP LAB_004353d0
LAB_004353c0:
004353c0  a040134500                MOV AL,[DAT_00451340]  ; DAT_00451340
004353c5  8a4c2424                  MOV CL,byte ptr [ESP + local_9e4]
004353c9  0431                      ADD AL,0x31
004353cb  a220d34400                MOV [DAT_0044d320],AL  ; DAT_0044d320
LAB_004353d0:
004353d0  a114144500                MOV EAX,[DAT_00451414]  ; DAT_00451414
004353d5  8bd0                      MOV EDX,EAX
004353d7  c1e204                    SHL EDX,0x4
004353da  2bd0                      SUB EDX,EAX
004353dc  8d0496                    LEA EAX,[ESI + EDX*0x4]
004353df  8d9438e5000000            LEA EDX,[EAX + EDI*0x1 + 0xe5]
004353e6  0fb6c1                    MOVZX EAX,CL
004353e9  0fb6cb                    MOVZX ECX,BL
004353ec  c1e010                    SHL EAX,0x10
004353ef  81c52b010000              ADD EBP,0x12b
004353f5  55                        PUSH EBP
004353f6  52                        PUSH EDX
004353f7  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004353fd  0bc1                      OR EAX,ECX
004353ff  0d00790000                OR EAX,0x7900
00435404  50                        PUSH EAX
00435405  682f478f00                PUSH 0x8f472f
0043540a  6820d34400                PUSH DAT_0044d320  ; DAT_0044d320
0043540f  52                        PUSH EDX
00435410  e87bbefcff                CALL FUN_00401290  ; FUN_00401290
00435415  83c418                    ADD ESP,0x18
LAB_00435418:
00435418  8b742410                  MOV ESI,dword ptr [ESP + local_9f8]
0043541c  8b5c2418                  MOV EBX,dword ptr [ESP + local_9f0]
00435420  33ed                      XOR EBP,EBP
00435422  833e7a                    CMP dword ptr [ESI],0x7a
00435425  0f85a0010000              JNZ LAB_004355cb
0043542b  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00435431  53                        PUSH EBX
00435432  55                        PUSH EBP
00435433  55                        PUSH EBP
00435434  6a02                      PUSH 0x2
00435436  68a2000000                PUSH 0xa2
0043543b  6816010000                PUSH 0x116
00435440  e8cb9b0000                CALL FUN_0043f010  ; FUN_0043f010
00435445  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0043544b  53                        PUSH EBX
0043544c  55                        PUSH EBP
0043544d  55                        PUSH EBP
0043544e  bf03000000                MOV EDI,0x3
00435453  57                        PUSH EDI
00435454  68b3000000                PUSH 0xb3
00435459  683a010000                PUSH 0x13a
0043545e  e8ad9b0000                CALL FUN_0043f010  ; FUN_0043f010
00435463  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00435469  53                        PUSH EBX
0043546a  55                        PUSH EBP
0043546b  55                        PUSH EBP
0043546c  6a05                      PUSH 0x5
0043546e  68e8000000                PUSH 0xe8
00435473  6842010000                PUSH 0x142
00435478  e8939b0000                CALL FUN_0043f010  ; FUN_0043f010
0043547d  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00435483  53                        PUSH EBX
00435484  55                        PUSH EBP
00435485  55                        PUSH EBP
00435486  6a06                      PUSH 0x6
00435488  68e8000000                PUSH 0xe8
0043548d  68aa010000                PUSH 0x1aa
00435492  e8799b0000                CALL FUN_0043f010  ; FUN_0043f010
00435497  392d08144500              CMP dword ptr [DAT_00451408],EBP  ; DAT_00451408
0043549d  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004354a3  53                        PUSH EBX
004354a4  55                        PUSH EBP
004354a5  55                        PUSH EBP
004354a6  750e                      JNZ LAB_004354b6
004354a8  6a07                      PUSH 0x7
004354aa  68e5000000                PUSH 0xe5
004354af  683f010000                PUSH 0x13f
004354b4  eb0c                      JMP LAB_004354c2
LAB_004354b6:
004354b6  6a08                      PUSH 0x8
004354b8  68e6000000                PUSH 0xe6
004354bd  68a4010000                PUSH 0x1a4
LAB_004354c2:
004354c2  e8499b0000                CALL FUN_0043f010  ; FUN_0043f010
004354c7  392dac134500              CMP dword ptr [DAT_004513ac],EBP  ; DAT_004513ac
004354cd  7508                      JNZ LAB_004354d7
004354cf  392db0134500              CMP dword ptr [DAT_004513b0],EBP  ; DAT_004513b0
004354d5  7410                      JZ LAB_004354e7
LAB_004354d7:
004354d7  b801000000                MOV EAX,0x1
004354dc  2b0508144500              SUB EAX,dword ptr [DAT_00451408]  ; DAT_00451408
004354e2  a308144500                MOV [DAT_00451408],EAX  ; DAT_00451408
LAB_004354e7:
004354e7  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
004354ed  743b                      JZ LAB_0043552a
004354ef  55                        PUSH EBP
004354f0  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
004354f5  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
004354fb  e830c5fcff                CALL FUN_00401a30  ; FUN_00401a30
00435500  392d08144500              CMP dword ptr [DAT_00451408],EBP  ; DAT_00451408
00435506  7511                      JNZ LAB_00435519
00435508  c7067b000000              MOV dword ptr [ESI],0x7b
0043550e  892d04144500              MOV dword ptr [DAT_00451404],EBP  ; DAT_00451404
00435514  e9bb000000                JMP LAB_004355d4
LAB_00435519:
00435519  892d08144500              MOV dword ptr [DAT_00451408],EBP  ; DAT_00451408
0043551f  c7067c000000              MOV dword ptr [ESI],0x7c
00435525  e9ae010000                JMP LAB_004356d8
LAB_0043552a:
0043552a  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00435530  0f8495000000              JZ LAB_004355cb
00435536  55                        PUSH EBP
00435537  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0043553c  e8efc4fcff                CALL FUN_00401a30  ; FUN_00401a30
00435541  b801000000                MOV EAX,0x1
00435546  892db8134500              MOV dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
0043554c  c70679000000              MOV dword ptr [ESI],0x79
00435552  a310144500                MOV [DAT_00451410],EAX  ; DAT_00451410
00435557  a300d14400                MOV [DAT_0044d100],EAX  ; DAT_0044d100
0043555c  a3e4d04400                MOV [DAT_0044d0e4],EAX  ; DAT_0044d0e4
00435561  a304d14400                MOV [DAT_0044d104],EAX  ; DAT_0044d104
00435566  b802000000                MOV EAX,0x2
0043556b  b907000000                MOV ECX,0x7
00435570  a3e8d04400                MOV [DAT_0044d0e8],EAX  ; DAT_0044d0e8
00435575  a308d14400                MOV [DAT_0044d108],EAX  ; DAT_0044d108
0043557a  a30cd14400                MOV [DAT_0044d10c],EAX  ; DAT_0044d10c
0043557f  b804000000                MOV EAX,0x4
00435584  890d14144500              MOV dword ptr [DAT_00451414],ECX  ; DAT_00451414
0043558a  892de0d04400              MOV dword ptr [DAT_0044d0e0],EBP  ; DAT_0044d0e0
00435590  893decd04400              MOV dword ptr [DAT_0044d0ec],EDI  ; DAT_0044d0ec
00435596  a3f0d04400                MOV [DAT_0044d0f0],EAX  ; DAT_0044d0f0
0043559b  893d10d14400              MOV dword ptr [DAT_0044d110],EDI  ; DAT_0044d110
004355a1  c705f4d0440005000000      MOV dword ptr [DAT_0044d0f4],0x5  ; DAT_0044d0f4
004355ab  893d14d14400              MOV dword ptr [DAT_0044d114],EDI  ; DAT_0044d114
004355b1  c705f8d0440006000000      MOV dword ptr [DAT_0044d0f8],0x6  ; DAT_0044d0f8
004355bb  a318d14400                MOV [DAT_0044d118],EAX  ; DAT_0044d118
004355c0  890dfcd04400              MOV dword ptr [DAT_0044d0fc],ECX  ; DAT_0044d0fc
004355c6  a31cd14400                MOV [DAT_0044d11c],EAX  ; DAT_0044d11c
LAB_004355cb:
004355cb  833e7b                    CMP dword ptr [ESI],0x7b
004355ce  0f85f5000000              JNZ LAB_004356c9
LAB_004355d4:
004355d4  bf32000000                MOV EDI,0x32
004355d9  8da42400000000            LEA ESP,[ESP]
LAB_004355e0:
004355e0  6a04                      PUSH 0x4
004355e2  6801010000                PUSH 0x101
004355e7  e8841bfeff                CALL FUN_00417170  ; FUN_00417170
004355ec  6a04                      PUSH 0x4
004355ee  6802010000                PUSH 0x102
004355f3  8bf0                      MOV ESI,EAX
004355f5  e8761bfeff                CALL FUN_00417170  ; FUN_00417170
004355fa  8b14c5e0d04400            MOV EDX,dword ptr [EAX*0x8 + DAT_0044d0e0]  ; DAT_0044d0e0
00435601  8b0cf5e0d04400            MOV ECX,dword ptr [ESI*0x8 + DAT_0044d0e0]  ; DAT_0044d0e0
00435608  8914f5e0d04400            MOV dword ptr [ESI*0x8 + DAT_0044d0e0],EDX  ; DAT_0044d0e0
0043560f  8b14c5e4d04400            MOV EDX,dword ptr [EAX*0x8 + DAT_0044d0e4]  ; DAT_0044d0e4
00435616  890cc5e0d04400            MOV dword ptr [EAX*0x8 + DAT_0044d0e0],ECX  ; DAT_0044d0e0
0043561d  8b0cf5e4d04400            MOV ECX,dword ptr [ESI*0x8 + DAT_0044d0e4]  ; DAT_0044d0e4
00435624  8914f5e4d04400            MOV dword ptr [ESI*0x8 + DAT_0044d0e4],EDX  ; DAT_0044d0e4
0043562b  8b14c500d14400            MOV EDX,dword ptr [EAX*0x8 + DAT_0044d100]  ; DAT_0044d100
00435632  890cc5e4d04400            MOV dword ptr [EAX*0x8 + DAT_0044d0e4],ECX  ; DAT_0044d0e4
00435639  8b0cf500d14400            MOV ECX,dword ptr [ESI*0x8 + DAT_0044d100]  ; DAT_0044d100
00435640  8914f500d14400            MOV dword ptr [ESI*0x8 + DAT_0044d100],EDX  ; DAT_0044d100
00435647  890cc500d14400            MOV dword ptr [EAX*0x8 + DAT_0044d100],ECX  ; DAT_0044d100
0043564e  8b14f504d14400            MOV EDX,dword ptr [ESI*0x8 + DAT_0044d104]  ; DAT_0044d104
00435655  8d0cf504d14400            LEA ECX,[ESI*0x8 + DAT_0044d104]  ; DAT_0044d104
0043565c  8b34c504d14400            MOV ESI,dword ptr [EAX*0x8 + DAT_0044d104]  ; DAT_0044d104
00435663  8d04c504d14400            LEA EAX,[EAX*0x8 + DAT_0044d104]  ; DAT_0044d104
0043566a  83c410                    ADD ESP,0x10
0043566d  83ef01                    SUB EDI,0x1
00435670  8931                      MOV dword ptr [ECX],ESI  ; DAT_0044d104
00435672  8910                      MOV dword ptr [EAX],EDX  ; DAT_0044d104
00435674  0f8566ffffff              JNZ LAB_004355e0
0043567a  8b0d04144500              MOV ECX,dword ptr [DAT_00451404]  ; DAT_00451404
00435680  83c101                    ADD ECX,0x1
00435683  b867666666                MOV EAX,0x66666667
00435688  f7e9                      IMUL ECX
0043568a  d1fa                      SAR EDX,0x1
0043568c  8bc2                      MOV EAX,EDX
0043568e  c1e81f                    SHR EAX,0x1f
00435691  03c2                      ADD EAX,EDX
00435693  8d0480                    LEA EAX,[EAX + EAX*0x4]
00435696  890d04144500              MOV dword ptr [DAT_00451404],ECX  ; DAT_00451404
0043569c  2bc8                      SUB ECX,EAX
0043569e  750b                      JNZ LAB_004356ab
004356a0  55                        PUSH EBP
004356a1  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004356a6  e885c3fcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_004356ab:
004356ab  833d041445000a            CMP dword ptr [DAT_00451404],0xa  ; DAT_00451404
004356b2  7e15                      JLE LAB_004356c9
004356b4  8b4c2410                  MOV ECX,dword ptr [ESP + local_9f8]
004356b8  c7017a000000              MOV dword ptr [ECX],0x7a
004356be  892d08144500              MOV dword ptr [DAT_00451408],EBP  ; DAT_00451408
004356c4  e9d4180000                JMP LAB_00436f9d
LAB_004356c9:
004356c9  8b542410                  MOV EDX,dword ptr [ESP + local_9f8]
004356cd  8b02                      MOV EAX,dword ptr [EDX]
004356cf  83f87c                    CMP EAX,0x7c
004356d2  0f850f010000              JNZ LAB_004357e7
LAB_004356d8:
004356d8  33ed                      XOR EBP,EBP
004356da  8d9b00000000              LEA EBX,[EBX]
LAB_004356e0:
004356e0  b801000000                MOV EAX,0x1
004356e5  398544134500              CMP dword ptr [EBP + DAT_00451344],EAX  ; DAT_00451344, DAT_00451348
004356eb  0f85d2000000              JNZ LAB_004357c3
004356f1  8b4c2414                  MOV ECX,dword ptr [ESP + local_9f4]
004356f5  8b89d4070000              MOV ECX,dword ptr [ECX + 0x7d4]
004356fb  8bb98023d804              MOV EDI,dword ptr [ECX + 0x4d82380]
00435701  33f6                      XOR ESI,ESI
00435703  3bf8                      CMP EDI,EAX
00435705  0f8ea0000000              JLE LAB_004357ab
0043570b  8d5904                    LEA EBX,[ECX + 0x4]
0043570e  8bff                      MOV EDI,EDI
LAB_00435710:
00435710  33c9                      XOR ECX,ECX
00435712  3905c0d04400              CMP dword ptr [DAT_0044d0c0],EAX  ; DAT_0044d0c0
00435718  7505                      JNZ LAB_0043571f
0043571a  b901000000                MOV ECX,0x1
LAB_0043571f:
0043571f  3905c4d04400              CMP dword ptr [DAT_0044d0c4],EAX  ; DAT_0044d0c4
00435725  7505                      JNZ LAB_0043572c
00435727  b901000000                MOV ECX,0x1
LAB_0043572c:
0043572c  3905c8d04400              CMP dword ptr [DAT_0044d0c8],EAX  ; DAT_0044d0c8
00435732  7505                      JNZ LAB_00435739
00435734  b901000000                MOV ECX,0x1
LAB_00435739:
00435739  3905ccd04400              CMP dword ptr [DAT_0044d0cc],EAX  ; DAT_0044d0cc
0043573f  7505                      JNZ LAB_00435746
00435741  b901000000                MOV ECX,0x1
LAB_00435746:
00435746  3905d0d04400              CMP dword ptr [DAT_0044d0d0],EAX  ; DAT_0044d0d0
0043574c  7505                      JNZ LAB_00435753
0043574e  b901000000                MOV ECX,0x1
LAB_00435753:
00435753  3905d4d04400              CMP dword ptr [DAT_0044d0d4],EAX  ; DAT_0044d0d4
00435759  7505                      JNZ LAB_00435760
0043575b  b901000000                MOV ECX,0x1
LAB_00435760:
00435760  3905d8d04400              CMP dword ptr [DAT_0044d0d8],EAX  ; DAT_0044d0d8
00435766  7505                      JNZ LAB_0043576d
00435768  b901000000                MOV ECX,0x1
LAB_0043576d:
0043576d  3905dcd04400              CMP dword ptr [DAT_0044d0dc],EAX  ; DAT_0044d0dc
00435773  7505                      JNZ LAB_0043577a
00435775  b901000000                MOV ECX,0x1
LAB_0043577a:
0043577a  8b13                      MOV EDX,dword ptr [EBX]
0043577c  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
00435783  7514                      JNZ LAB_00435799
00435785  85c9                      TEST ECX,ECX
00435787  7510                      JNZ LAB_00435799
00435789  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
00435790  7d07                      JGE LAB_00435799
00435792  8944b440                  MOV dword ptr [ESP + ESI*0x4 + 0x40],EAX
00435796  83c601                    ADD ESI,0x1
LAB_00435799:
00435799  83c001                    ADD EAX,0x1
0043579c  83c304                    ADD EBX,0x4
0043579f  3bc7                      CMP EAX,EDI
004357a1  0f8c69ffffff              JL LAB_00435710
004357a7  8b5c2418                  MOV EBX,dword ptr [ESP + local_9f0]
LAB_004357ab:
004357ab  56                        PUSH ESI
004357ac  6803010000                PUSH 0x103
004357b1  e8ba19feff                CALL FUN_00417170  ; FUN_00417170
004357b6  8b548448                  MOV EDX,dword ptr [ESP + EAX*0x4 + 0x48]
004357ba  83c408                    ADD ESP,0x8
004357bd  8995c0d04400              MOV dword ptr [EBP + DAT_0044d0c0],EDX  ; DAT_0044d0c0
LAB_004357c3:
004357c3  83c504                    ADD EBP,0x4
004357c6  83fd20                    CMP EBP,0x20
004357c9  0f8c11ffffff              JL LAB_004356e0
004357cf  8b442410                  MOV EAX,dword ptr [ESP + local_9f8]
004357d3  c7007d000000              MOV dword ptr [EAX],0x7d
004357d9  c7050814450002000000      MOV dword ptr [DAT_00451408],0x2  ; DAT_00451408
004357e3  33ed                      XOR EBP,EBP
004357e5  eb09                      JMP LAB_004357f0
LAB_004357e7:
004357e7  83f87d                    CMP EAX,0x7d
004357ea  0f858c040000              JNZ LAB_00435c7c
LAB_004357f0:
004357f0  8b0db0134500              MOV ECX,dword ptr [DAT_004513b0]  ; DAT_004513b0
004357f6  8b15ac134500              MOV EDX,dword ptr [DAT_004513ac]  ; DAT_004513ac
004357fc  53                        PUSH EBX
004357fd  51                        PUSH ECX
004357fe  52                        PUSH EDX
004357ff  6a03                      PUSH 0x3
00435801  e82ac9fcff                CALL FUN_00402130  ; FUN_00402130
00435806  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043580c  83c410                    ADD ESP,0x10
0043580f  53                        PUSH EBX
00435810  55                        PUSH EBP
00435811  55                        PUSH EBP
00435812  6a08                      PUSH 0x8
00435814  6a03                      PUSH 0x3
00435816  6a03                      PUSH 0x3
00435818  e8f3970000                CALL FUN_0043f010  ; FUN_0043f010
0043581d  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00435823  53                        PUSH EBX
00435824  55                        PUSH EBP
00435825  be01000000                MOV ESI,0x1
0043582a  56                        PUSH ESI
0043582b  6a0f                      PUSH 0xf
0043582d  689f000000                PUSH 0x9f
00435832  6a03                      PUSH 0x3
00435834  e8d7970000                CALL FUN_0043f010  ; FUN_0043f010
00435839  392d08144500              CMP dword ptr [DAT_00451408],EBP  ; DAT_00451408
0043583f  7514                      JNZ LAB_00435855
00435841  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00435847  53                        PUSH EBX
00435848  55                        PUSH EBP
00435849  55                        PUSH EBP
0043584a  6a09                      PUSH 0x9
0043584c  6a10                      PUSH 0x10
0043584e  6a5c                      PUSH 0x5c
00435850  e8bb970000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00435855:
00435855  393508144500              CMP dword ptr [DAT_00451408],ESI  ; DAT_00451408
0043585b  7514                      JNZ LAB_00435871
0043585d  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00435863  53                        PUSH EBX
00435864  55                        PUSH EBP
00435865  55                        PUSH EBP
00435866  6a0a                      PUSH 0xa
00435868  6a27                      PUSH 0x27
0043586a  6a40                      PUSH 0x40
0043586c  e89f970000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00435871:
00435871  833d0814450002            CMP dword ptr [DAT_00451408],0x2  ; DAT_00451408
00435878  7514                      JNZ LAB_0043588e
0043587a  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00435880  53                        PUSH EBX
00435881  55                        PUSH EBP
00435882  55                        PUSH EBP
00435883  6a0b                      PUSH 0xb
00435885  6a40                      PUSH 0x40
00435887  6a28                      PUSH 0x28
00435889  e882970000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043588e:
0043588e  833d0814450003            CMP dword ptr [DAT_00451408],0x3  ; DAT_00451408
00435895  7514                      JNZ LAB_004358ab
00435897  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043589d  53                        PUSH EBX
0043589e  55                        PUSH EBP
0043589f  55                        PUSH EBP
004358a0  6a0c                      PUSH 0xc
004358a2  6a57                      PUSH 0x57
004358a4  6a0f                      PUSH 0xf
004358a6  e865970000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004358ab:
004358ab  833d0814450004            CMP dword ptr [DAT_00451408],0x4  ; DAT_00451408
004358b2  7514                      JNZ LAB_004358c8
004358b4  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004358ba  53                        PUSH EBX
004358bb  55                        PUSH EBP
004358bc  55                        PUSH EBP
004358bd  6a0d                      PUSH 0xd
004358bf  6a6f                      PUSH 0x6f
004358c1  6a25                      PUSH 0x25
004358c3  e848970000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004358c8:
004358c8  833d0814450005            CMP dword ptr [DAT_00451408],0x5  ; DAT_00451408
004358cf  7517                      JNZ LAB_004358e8
004358d1  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004358d7  53                        PUSH EBX
004358d8  55                        PUSH EBP
004358d9  55                        PUSH EBP
004358da  6a0e                      PUSH 0xe
004358dc  6889000000                PUSH 0x89
004358e1  6a65                      PUSH 0x65
004358e3  e828970000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004358e8:
004358e8  393528d04400              CMP dword ptr [DAT_0044d028],ESI  ; DAT_0044d028
004358ee  750c                      JNZ LAB_004358fc
004358f0  b864000000                MOV EAX,0x64
004358f5  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
004358fa  eb05                      JMP LAB_00435901
LAB_004358fc:
004358fc  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_00435901:
00435901  8b4c2414                  MOV ECX,dword ptr [ESP + local_9f4]
00435905  69c090090000              IMUL EAX,EAX,0x990
0043590b  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
00435911  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00435917  6a5b                      PUSH 0x5b
00435919  68ae000000                PUSH 0xae
0043591e  689b9bff00                PUSH 0xff9b9b
00435923  55                        PUSH EBP
00435924  8d84107c61d404            LEA EAX,[EAX + EDX*0x1 + 0x4d4617c]
0043592b  50                        PUSH EAX
0043592c  51                        PUSH ECX
0043592d  e85eb9fcff                CALL FUN_00401290  ; FUN_00401290
00435932  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
00435937  83c418                    ADD ESP,0x18
0043593a  83f802                    CMP EAX,0x2
0043593d  7526                      JNZ LAB_00435965
0043593f  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00435945  6a73                      PUSH 0x73
00435947  68ae000000                PUSH 0xae
0043594c  689b9bff00                PUSH 0xff9b9b
00435951  55                        PUSH EBP
00435952  68309a4400                PUSH DAT_00449a30  ; DAT_00449a30, str="Easy"
00435957  52                        PUSH EDX
00435958  e833b9fcff                CALL FUN_00401290  ; FUN_00401290
0043595d  83c418                    ADD ESP,0x18
00435960  83ceff                    OR ESI,0xffffffff
00435963  eb7b                      JMP LAB_004359e0
LAB_00435965:
00435965  3bc6                      CMP EAX,ESI
00435967  7525                      JNZ LAB_0043598e
00435969  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043596e  6a73                      PUSH 0x73
00435970  68ae000000                PUSH 0xae
00435975  689b9bff00                PUSH 0xff9b9b
0043597a  55                        PUSH EBP
0043597b  68289a4400                PUSH s_Normal_00449a28  ; s_Normal_00449a28, str="Normal"
00435980  50                        PUSH EAX
00435981  e80ab9fcff                CALL FUN_00401290  ; FUN_00401290
00435986  83c418                    ADD ESP,0x18
00435989  83ceff                    OR ESI,0xffffffff
0043598c  eb52                      JMP LAB_004359e0
LAB_0043598e:
0043598e  3bc5                      CMP EAX,EBP
00435990  7526                      JNZ LAB_004359b8
00435992  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00435998  6a73                      PUSH 0x73
0043599a  68ae000000                PUSH 0xae
0043599f  689b9bff00                PUSH 0xff9b9b
004359a4  55                        PUSH EBP
004359a5  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
004359aa  51                        PUSH ECX
004359ab  e8e0b8fcff                CALL FUN_00401290  ; FUN_00401290
004359b0  83c418                    ADD ESP,0x18
004359b3  83ceff                    OR ESI,0xffffffff
004359b6  eb28                      JMP LAB_004359e0
LAB_004359b8:
004359b8  83ceff                    OR ESI,0xffffffff
004359bb  3bc6                      CMP EAX,ESI
004359bd  7521                      JNZ LAB_004359e0
004359bf  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004359c5  6a73                      PUSH 0x73
004359c7  68ae000000                PUSH 0xae
004359cc  689b9bff00                PUSH 0xff9b9b
004359d1  55                        PUSH EBP
004359d2  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
004359d7  52                        PUSH EDX
004359d8  e8b3b8fcff                CALL FUN_00401290  ; FUN_00401290
004359dd  83c418                    ADD ESP,0x18
LAB_004359e0:
004359e0  392da4134500              CMP dword ptr [DAT_004513a4],EBP  ; DAT_004513a4
004359e6  bf01000000                MOV EDI,0x1
004359eb  741a                      JZ LAB_00435a07
004359ed  a108144500                MOV EAX,[DAT_00451408]  ; DAT_00451408
004359f2  2bc7                      SUB EAX,EDI
004359f4  3bc6                      CMP EAX,ESI
004359f6  a308144500                MOV [DAT_00451408],EAX  ; DAT_00451408
004359fb  750a                      JNZ LAB_00435a07
004359fd  c7050814450005000000      MOV dword ptr [DAT_00451408],0x5  ; DAT_00451408
LAB_00435a07:
00435a07  392da8134500              CMP dword ptr [DAT_004513a8],EBP  ; DAT_004513a8
00435a0d  7416                      JZ LAB_00435a25
00435a0f  a108144500                MOV EAX,[DAT_00451408]  ; DAT_00451408
00435a14  83c001                    ADD EAX,0x1
00435a17  99                        CDQ
00435a18  b906000000                MOV ECX,0x6
00435a1d  f7f9                      IDIV ECX
00435a1f  891508144500              MOV dword ptr [DAT_00451408],EDX  ; DAT_00451408
LAB_00435a25:
00435a25  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00435a2b  0f84ae010000              JZ LAB_00435bdf
00435a31  55                        PUSH EBP
00435a32  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00435a37  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00435a3d  e8eebffcff                CALL FUN_00401a30  ; FUN_00401a30
00435a42  a108144500                MOV EAX,[DAT_00451408]  ; DAT_00451408
00435a47  3bc5                      CMP EAX,EBP
00435a49  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f8]
00435a4d  bb02000000                MOV EBX,0x2
00435a52  0f85ad000000              JNZ LAB_00435b05
00435a58  c7077e000000              MOV dword ptr [EDI],0x7e
00435a5e  b8f4010000                MOV EAX,0x1f4
00435a63  a380d04400                MOV [DAT_0044d080],EAX  ; DAT_0044d080
00435a68  8935a0d04400              MOV dword ptr [DAT_0044d0a0],ESI  ; DAT_0044d0a0
00435a6e  891d84134500              MOV dword ptr [DAT_00451384],EBX  ; DAT_00451384
00435a74  a384d04400                MOV [DAT_0044d084],EAX  ; DAT_0044d084
00435a79  8935a4d04400              MOV dword ptr [DAT_0044d0a4],ESI  ; DAT_0044d0a4
00435a7f  891d88134500              MOV dword ptr [DAT_00451388],EBX  ; DAT_00451388
00435a85  a388d04400                MOV [DAT_0044d088],EAX  ; DAT_0044d088
00435a8a  8935a8d04400              MOV dword ptr [DAT_0044d0a8],ESI  ; DAT_0044d0a8
00435a90  891d8c134500              MOV dword ptr [DAT_0045138c],EBX  ; DAT_0045138c
00435a96  a38cd04400                MOV [DAT_0044d08c],EAX  ; DAT_0044d08c
00435a9b  8935acd04400              MOV dword ptr [DAT_0044d0ac],ESI  ; DAT_0044d0ac
00435aa1  891d90134500              MOV dword ptr [DAT_00451390],EBX  ; DAT_00451390
00435aa7  a390d04400                MOV [DAT_0044d090],EAX  ; DAT_0044d090
00435aac  8935b0d04400              MOV dword ptr [DAT_0044d0b0],ESI  ; DAT_0044d0b0
00435ab2  891d94134500              MOV dword ptr [DAT_00451394],EBX  ; DAT_00451394
00435ab8  a394d04400                MOV [DAT_0044d094],EAX  ; DAT_0044d094
00435abd  8935b4d04400              MOV dword ptr [DAT_0044d0b4],ESI  ; DAT_0044d0b4
00435ac3  891d98134500              MOV dword ptr [DAT_00451398],EBX  ; DAT_00451398
00435ac9  a398d04400                MOV [DAT_0044d098],EAX  ; DAT_0044d098
00435ace  8935b8d04400              MOV dword ptr [DAT_0044d0b8],ESI  ; DAT_0044d0b8
00435ad4  891d9c134500              MOV dword ptr [DAT_0045139c],EBX  ; DAT_0045139c
00435ada  a39cd04400                MOV [DAT_0044d09c],EAX  ; DAT_0044d09c
00435adf  8935bcd04400              MOV dword ptr [DAT_0044d0bc],ESI  ; DAT_0044d0bc
00435ae5  891da0134500              MOV dword ptr [DAT_004513a0],EBX  ; DAT_004513a0
00435aeb  c7050414450019000000      MOV dword ptr [DAT_00451404],0x19  ; DAT_00451404
00435af5  892d18d34400              MOV dword ptr [DAT_0044d318],EBP  ; DAT_0044d318
00435afb  e8b0cafcff                CALL FUN_004025b0  ; FUN_004025b0
00435b00  a108144500                MOV EAX,[DAT_00451408]  ; DAT_00451408
LAB_00435b05:
00435b05  be01000000                MOV ESI,0x1
00435b0a  3bc6                      CMP EAX,ESI
00435b0c  750b                      JNZ LAB_00435b19
00435b0e  c70778000000              MOV dword ptr [EDI],0x78
00435b14  e984140000                JMP LAB_00436f9d
LAB_00435b19:
00435b19  3bc3                      CMP EAX,EBX
00435b1b  750b                      JNZ LAB_00435b28
00435b1d  c7077c000000              MOV dword ptr [EDI],0x7c
00435b23  e975140000                JMP LAB_00436f9d
LAB_00435b28:
00435b28  83f803                    CMP EAX,0x3
00435b2b  756c                      JNZ LAB_00435b99
00435b2d  55                        PUSH EBP
00435b2e  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00435b33  e8f8befcff                CALL FUN_00401a30  ; FUN_00401a30
00435b38  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
00435b3d  83f864                    CMP EAX,0x64
00435b40  892d28d04400              MOV dword ptr [DAT_0044d028],EBP  ; DAT_0044d028
00435b46  750f                      JNZ LAB_00435b57
00435b48  c70524d0440063000000      MOV dword ptr [DAT_0044d024],0x63  ; DAT_0044d024
00435b52  e925010000                JMP LAB_00435c7c
LAB_00435b57:
00435b57  83f863                    CMP EAX,0x63
00435b5a  750b                      JNZ LAB_00435b67
00435b5c  892d24d04400              MOV dword ptr [DAT_0044d024],EBP  ; DAT_0044d024
00435b62  e915010000                JMP LAB_00435c7c
LAB_00435b67:
00435b67  8b542414                  MOV EDX,dword ptr [ESP + local_9f4]
00435b6b  03c6                      ADD EAX,ESI
00435b6d  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
00435b72  8b8ad4070000              MOV ECX,dword ptr [EDX + 0x7d4]
00435b78  3b818423d804              CMP EAX,dword ptr [ECX + 0x4d82384]
00435b7e  0f85f8000000              JNZ LAB_00435c7c
00435b84  c70524d0440064000000      MOV dword ptr [DAT_0044d024],0x64  ; DAT_0044d024
00435b8e  893528d04400              MOV dword ptr [DAT_0044d028],ESI  ; DAT_0044d028
00435b94  e9e3000000                JMP LAB_00435c7c
LAB_00435b99:
00435b99  83f804                    CMP EAX,0x4
00435b9c  751e                      JNZ LAB_00435bbc
00435b9e  2935300c4500              SUB dword ptr [DAT_00450c30],ESI  ; DAT_00450c30
00435ba4  7906                      JNS LAB_00435bac
00435ba6  891d300c4500              MOV dword ptr [DAT_00450c30],EBX  ; DAT_00450c30
LAB_00435bac:
00435bac  55                        PUSH EBP
00435bad  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00435bb2  e879befcff                CALL FUN_00401a30  ; FUN_00401a30
00435bb7  e9c0000000                JMP LAB_00435c7c
LAB_00435bbc:
00435bbc  83f805                    CMP EAX,0x5
00435bbf  0f85b7000000              JNZ LAB_00435c7c
00435bc5  8b4c2414                  MOV ECX,dword ptr [ESP + local_9f4]
00435bc9  c7070a000000              MOV dword ptr [EDI],0xa
00435bcf  e89cc0ffff                CALL FUN_00431c70  ; FUN_00431c70
00435bd4  892d80754500              MOV dword ptr [DAT_00457580],EBP  ; DAT_00457580
00435bda  e99d000000                JMP LAB_00435c7c
LAB_00435bdf:
00435bdf  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00435be5  0f8491000000              JZ LAB_00435c7c
00435beb  55                        PUSH EBP
00435bec  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00435bf1  892db8134500              MOV dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00435bf7  e834befcff                CALL FUN_00401a30  ; FUN_00401a30
00435bfc  8b542410                  MOV EDX,dword ptr [ESP + local_9f8]
00435c00  c7027a000000              MOV dword ptr [EDX],0x7a
00435c06  393d44134500              CMP dword ptr [DAT_00451344],EDI  ; DAT_00451344
00435c0c  892d08144500              MOV dword ptr [DAT_00451408],EBP  ; DAT_00451408
00435c12  7506                      JNZ LAB_00435c1a
00435c14  8935c0d04400              MOV dword ptr [DAT_0044d0c0],ESI  ; DAT_0044d0c0
LAB_00435c1a:
00435c1a  393d48134500              CMP dword ptr [DAT_00451348],EDI  ; DAT_00451348
00435c20  7506                      JNZ LAB_00435c28
00435c22  8935c4d04400              MOV dword ptr [DAT_0044d0c4],ESI  ; DAT_0044d0c4
LAB_00435c28:
00435c28  393d4c134500              CMP dword ptr [DAT_0045134c],EDI  ; DAT_0045134c
00435c2e  7506                      JNZ LAB_00435c36
00435c30  8935c8d04400              MOV dword ptr [DAT_0044d0c8],ESI  ; DAT_0044d0c8
LAB_00435c36:
00435c36  393d50134500              CMP dword ptr [DAT_00451350],EDI  ; DAT_00451350
00435c3c  7506                      JNZ LAB_00435c44
00435c3e  8935ccd04400              MOV dword ptr [DAT_0044d0cc],ESI  ; DAT_0044d0cc
LAB_00435c44:
00435c44  393d54134500              CMP dword ptr [DAT_00451354],EDI  ; DAT_00451354
00435c4a  7506                      JNZ LAB_00435c52
00435c4c  8935d0d04400              MOV dword ptr [DAT_0044d0d0],ESI  ; DAT_0044d0d0
LAB_00435c52:
00435c52  393d58134500              CMP dword ptr [DAT_00451358],EDI  ; DAT_00451358
00435c58  7506                      JNZ LAB_00435c60
00435c5a  8935d4d04400              MOV dword ptr [DAT_0044d0d4],ESI  ; DAT_0044d0d4
LAB_00435c60:
00435c60  393d5c134500              CMP dword ptr [DAT_0045135c],EDI  ; DAT_0045135c
00435c66  7506                      JNZ LAB_00435c6e
00435c68  8935d8d04400              MOV dword ptr [DAT_0044d0d8],ESI  ; DAT_0044d0d8
LAB_00435c6e:
00435c6e  393d60134500              CMP dword ptr [DAT_00451360],EDI  ; DAT_00451360
00435c74  7506                      JNZ LAB_00435c7c
00435c76  8935dcd04400              MOV dword ptr [DAT_0044d0dc],ESI  ; DAT_0044d0dc
LAB_00435c7c:
00435c7c  8b442410                  MOV EAX,dword ptr [ESP + local_9f8]
00435c80  83387e                    CMP dword ptr [EAX],0x7e
00435c83  0f8cd0000000              JL LAB_00435d59
00435c89  c744242400000000          MOV dword ptr [ESP + local_9e4],0x0
00435c91  c744241c68d14400          MOV dword ptr [ESP + local_9ec],DAT_0044d168  ; DAT_0044d168
00435c99  8da42400000000            LEA ESP,[ESP]
LAB_00435ca0:
00435ca0  8b4c2424                  MOV ECX,dword ptr [ESP + local_9e4]
00435ca4  8b2c8d84134500            MOV EBP,dword ptr [ECX*0x4 + DAT_00451384]  ; DAT_00451384
00435cab  83fd07                    CMP EBP,0x7
00435cae  7e07                      JLE LAB_00435cb7
00435cb0  bd07000000                MOV EBP,0x7
00435cb5  eb02                      JMP LAB_00435cb9
LAB_00435cb7:
00435cb7  7522                      JNZ LAB_00435cdb
LAB_00435cb9:
00435cb9  8b442410                  MOV EAX,dword ptr [ESP + local_9f8]
00435cbd  813881000000              CMP dword ptr [EAX],0x81
00435cc3  7d16                      JGE LAB_00435cdb
00435cc5  c70081000000              MOV dword ptr [EAX],0x81
00435ccb  890d00144500              MOV dword ptr [DAT_00451400],ECX  ; DAT_00451400
00435cd1  c7050414450000000000      MOV dword ptr [DAT_00451404],0x0  ; DAT_00451404
LAB_00435cdb:
00435cdb  83fd07                    CMP EBP,0x7
00435cde  bbffffff00                MOV EBX,0xffffff
00435ce3  7d19                      JGE LAB_00435cfe
00435ce5  8bcd                      MOV ECX,EBP
00435ce7  81e101000080              AND ECX,0x80000001
00435ced  7905                      JNS LAB_00435cf4
00435cef  49                        DEC ECX
00435cf0  83c9fe                    OR ECX,0xfffffffe
00435cf3  41                        INC ECX
LAB_00435cf4:
00435cf4  83f901                    CMP ECX,0x1
00435cf7  7505                      JNZ LAB_00435cfe
00435cf9  bb672f1900                MOV EBX,0x192f67
LAB_00435cfe:
00435cfe  be02000000                MOV ESI,0x2
00435d03  3bee                      CMP EBP,ESI
00435d05  7e39                      JLE LAB_00435d40
00435d07  8b7c241c                  MOV EDI,dword ptr [ESP + local_9ec]
00435d0b  eb03                      JMP LAB_00435d10
LAB_00435d10:
00435d10  8b14f524d14400            MOV EDX,dword ptr [ESI*0x8 + 0x44d124]  ; DAT_0044d134, DAT_0044d13c
00435d17  8b04f520d14400            MOV EAX,dword ptr [ESI*0x8 + 0x44d120]  ; DAT_0044d130, DAT_0044d138
00435d1e  8b4f04                    MOV ECX,dword ptr [EDI + 0x4]  ; DAT_0044d16c, DAT_0044d174
00435d21  53                        PUSH EBX
00435d22  52                        PUSH EDX
00435d23  8b17                      MOV EDX,dword ptr [EDI]  ; DAT_0044d168, DAT_0044d170
00435d25  50                        PUSH EAX
00435d26  83c17e                    ADD ECX,0x7e
00435d29  51                        PUSH ECX
00435d2a  83ea33                    SUB EDX,0x33
00435d2d  52                        PUSH EDX
00435d2e  e82df4fdff                CALL FUN_00415160  ; FUN_00415160
00435d33  83c601                    ADD ESI,0x1
00435d36  83c414                    ADD ESP,0x14
00435d39  83c708                    ADD EDI,0x8
00435d3c  3bf5                      CMP ESI,EBP
00435d3e  7cd0                      JL LAB_00435d10
LAB_00435d40:
00435d40  8b442424                  MOV EAX,dword ptr [ESP + local_9e4]
00435d44  8344241c70                ADD dword ptr [ESP + local_9ec],offset DAT_0044d1d8  ; DAT_0044d1d8, DAT_0044d248
00435d49  83c002                    ADD EAX,0x2
00435d4c  83f808                    CMP EAX,0x8
00435d4f  89442424                  MOV dword ptr [ESP + local_9e4],EAX
00435d53  0f8c47ffffff              JL LAB_00435ca0
LAB_00435d59:
00435d59  8b442410                  MOV EAX,dword ptr [ESP + local_9f8]
00435d5d  83387e                    CMP dword ptr [EAX],0x7e
00435d60  7556                      JNZ LAB_00435db8
00435d62  8b1518d34400              MOV EDX,dword ptr [DAT_0044d318]  ; DAT_0044d318
00435d68  33c9                      XOR ECX,ECX
00435d6a  890dfc134500              MOV dword ptr [DAT_004513fc],ECX  ; DAT_004513fc
00435d70  33c0                      XOR EAX,EAX
LAB_00435d72:
00435d72  39148584134500            CMP dword ptr [EAX*0x4 + DAT_00451384],EDX  ; DAT_00451384, DAT_0045138c
00435d79  7519                      JNZ LAB_00435d94
00435d7b  89048dec134500            MOV dword ptr [ECX*0x4 + DAT_004513ec],EAX  ; DAT_004513ec, DAT_004513f4
00435d82  8d7001                    LEA ESI,[EAX + 0x1]
00435d85  89348df0134500            MOV dword ptr [ECX*0x4 + DAT_004513f0],ESI  ; DAT_004513f0, DAT_004513f8
00435d8c  83c102                    ADD ECX,0x2
00435d8f  83f904                    CMP ECX,0x4
00435d92  7408                      JZ LAB_00435d9c
LAB_00435d94:
00435d94  83c002                    ADD EAX,0x2
00435d97  83f808                    CMP EAX,0x8
00435d9a  7cd6                      JL LAB_00435d72
LAB_00435d9c:
00435d9c  85c9                      TEST ECX,ECX
00435d9e  890dfc134500              MOV dword ptr [DAT_004513fc],ECX  ; DAT_004513fc
00435da4  0f85b1010000              JNZ LAB_00435f5b
00435daa  83fa06                    CMP EDX,0x6
00435dad  7d09                      JGE LAB_00435db8
00435daf  83c202                    ADD EDX,0x2
00435db2  891518d34400              MOV dword ptr [DAT_0044d318],EDX  ; DAT_0044d318
LAB_00435db8:
00435db8  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f4]
LAB_00435dbc:
00435dbc  8b442410                  MOV EAX,dword ptr [ESP + local_9f8]
00435dc0  83387f                    CMP dword ptr [EAX],0x7f
00435dc3  0f85340d0000              JNZ LAB_00436afd
00435dc9  8b3504144500              MOV ESI,dword ptr [DAT_00451404]  ; DAT_00451404
00435dcf  83fe04                    CMP ESI,0x4
00435dd2  0f8d57070000              JGE LAB_0043652f
00435dd8  8b0d0c144500              MOV ECX,dword ptr [DAT_0045140c]  ; DAT_0045140c
00435dde  b867666666                MOV EAX,0x66666667
00435de3  f7e9                      IMUL ECX
00435de5  c1fa02                    SAR EDX,0x2
00435de8  8bc2                      MOV EAX,EDX
00435dea  c1e81f                    SHR EAX,0x1f
00435ded  03c2                      ADD EAX,EDX
00435def  8d1480                    LEA EDX,[EAX + EAX*0x4]
00435df2  03d2                      ADD EDX,EDX
00435df4  2bca                      SUB ECX,EDX
00435df6  83f905                    CMP ECX,0x5
00435df9  7d69                      JGE LAB_00435e64
00435dfb  8b04b5ec134500            MOV EAX,dword ptr [ESI*0x4 + DAT_004513ec]  ; DAT_004513ec
00435e02  8b2c8584134500            MOV EBP,dword ptr [EAX*0x4 + DAT_00451384]  ; DAT_00451384
00435e09  83c501                    ADD EBP,0x1
00435e0c  83fd07                    CMP EBP,0x7
00435e0f  7e05                      JLE LAB_00435e16
00435e11  bd07000000                MOV EBP,0x7
LAB_00435e16:
00435e16  be02000000                MOV ESI,0x2
00435e1b  3bee                      CMP EBP,ESI
00435e1d  7e45                      JLE LAB_00435e64
00435e1f  8d3cc500000000            LEA EDI,[EAX*0x8 + 0x0]
00435e26  2bf8                      SUB EDI,EAX
00435e28  8d3cfd68d14400            LEA EDI,[EDI*0x8 + DAT_0044d168]  ; DAT_0044d168
00435e2f  90                        NOP
LAB_00435e30:
00435e30  8b04f524d14400            MOV EAX,dword ptr [ESI*0x8 + 0x44d124]  ; DAT_0044d134, DAT_0044d13c
00435e37  8b0cf520d14400            MOV ECX,dword ptr [ESI*0x8 + 0x44d120]  ; DAT_0044d130, DAT_0044d138
00435e3e  8b5704                    MOV EDX,dword ptr [EDI + 0x4]  ; DAT_0044d16c, DAT_0044d174
00435e41  68a7a7ff00                PUSH 0xffa7a7
00435e46  50                        PUSH EAX
00435e47  8b07                      MOV EAX,dword ptr [EDI]  ; DAT_0044d168, DAT_0044d170
00435e49  51                        PUSH ECX
00435e4a  83c27e                    ADD EDX,0x7e
00435e4d  52                        PUSH EDX
00435e4e  83e833                    SUB EAX,0x33
00435e51  50                        PUSH EAX
00435e52  e809f3fdff                CALL FUN_00415160  ; FUN_00415160
00435e57  83c601                    ADD ESI,0x1
00435e5a  83c414                    ADD ESP,0x14
00435e5d  83c708                    ADD EDI,0x8
00435e60  3bf5                      CMP ESI,EBP
00435e62  7ccc                      JL LAB_00435e30
LAB_00435e64:
00435e64  8b0d04144500              MOV ECX,dword ptr [DAT_00451404]  ; DAT_00451404
00435e6a  8b148dec134500            MOV EDX,dword ptr [ECX*0x4 + DAT_004513ec]  ; DAT_004513ec
00435e71  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00435e78  833c856413450000          CMP dword ptr [EAX*0x4 + DAT_00451364],0x0  ; DAT_00451364
00435e80  0f8e99060000              JLE LAB_0043651f
00435e86  8b742418                  MOV ESI,dword ptr [ESP + local_9f0]
00435e8a  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00435e90  56                        PUSH ESI
00435e91  6a00                      PUSH 0x0
00435e93  6a00                      PUSH 0x0
00435e95  6a0a                      PUSH 0xa
00435e97  6a0a                      PUSH 0xa
00435e99  6a0a                      PUSH 0xa
00435e9b  e870910000                CALL FUN_0043f010  ; FUN_0043f010
00435ea0  8b0d04144500              MOV ECX,dword ptr [DAT_00451404]  ; DAT_00451404
00435ea6  8b148dec134500            MOV EDX,dword ptr [ECX*0x4 + DAT_004513ec]  ; DAT_004513ec
00435ead  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00435eb4  8b0c8564134500            MOV ECX,dword ptr [EAX*0x4 + DAT_00451364]  ; DAT_00451364
00435ebb  56                        PUSH ESI
00435ebc  6a00                      PUSH 0x0
00435ebe  6a00                      PUSH 0x0
00435ec0  83c10a                    ADD ECX,0xa
00435ec3  51                        PUSH ECX
00435ec4  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00435eca  6a18                      PUSH 0x18
00435ecc  68a9000000                PUSH 0xa9
00435ed1  e83a910000                CALL FUN_0043f010  ; FUN_0043f010
00435ed6  8b1504144500              MOV EDX,dword ptr [DAT_00451404]  ; DAT_00451404
00435edc  8b0495ec134500            MOV EAX,dword ptr [EDX*0x4 + DAT_004513ec]  ; DAT_004513ec
00435ee3  8b0c85e0d04400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00435eea  8b148dc0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00435ef1  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00435ef7  8b0c90                    MOV ECX,dword ptr [EAX + EDX*0x4]
00435efa  8b89fc060000              MOV ECX,dword ptr [ECX + 0x6fc]
00435f00  56                        PUSH ESI
00435f01  6a00                      PUSH 0x0
00435f03  6a00                      PUSH 0x0
00435f05  6aff                      PUSH -0x1
00435f07  6a31                      PUSH 0x31
00435f09  6a5a                      PUSH 0x5a
00435f0b  e800910000                CALL FUN_0043f010  ; FUN_0043f010
00435f10  33f6                      XOR ESI,ESI
00435f12  8dbb94010000              LEA EDI,[EBX + 0x194]
00435f18  eb06                      JMP LAB_00435f20
LAB_00435f20:
00435f20  8b07                      MOV EAX,dword ptr [EDI]
00435f22  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
00435f29  7420                      JZ LAB_00435f4b
00435f2b  80b8ca00000000            CMP byte ptr [EAX + 0xca],0x0
00435f32  7517                      JNZ LAB_00435f4b
00435f34  807c330401                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x1
00435f39  6a00                      PUSH 0x0
00435f3b  0f856f050000              JNZ LAB_004364b0
00435f41  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00435f46  e8e5bafcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00435f4b:
00435f4b  83c601                    ADD ESI,0x1
00435f4e  83c704                    ADD EDI,0x4
00435f51  83fe08                    CMP ESI,0x8
00435f54  7cca                      JL LAB_00435f20
00435f56  e9d4050000                JMP LAB_0043652f
LAB_00435f5b:
00435f5b  83f904                    CMP ECX,0x4
00435f5e  0f8554feffff              JNZ LAB_00435db8
00435f64  833d041445001e            CMP dword ptr [DAT_00451404],0x1e  ; DAT_00451404
00435f6b  0f8e93000000              JLE LAB_00436004
00435f71  8b0d0c144500              MOV ECX,dword ptr [DAT_0045140c]  ; DAT_0045140c
00435f77  b867666666                MOV EAX,0x66666667
00435f7c  f7e9                      IMUL ECX
00435f7e  c1fa02                    SAR EDX,0x2
00435f81  8bc2                      MOV EAX,EDX
00435f83  c1e81f                    SHR EAX,0x1f
00435f86  03c2                      ADD EAX,EDX
00435f88  8d1480                    LEA EDX,[EAX + EAX*0x4]
00435f8b  a1ec134500                MOV EAX,[DAT_004513ec]  ; DAT_004513ec
00435f90  03d2                      ADD EDX,EDX
00435f92  2bca                      SUB ECX,EDX
00435f94  83f905                    CMP ECX,0x5
00435f97  7c05                      JL LAB_00435f9e
00435f99  a1f4134500                MOV EAX,[DAT_004513f4]  ; DAT_004513f4
LAB_00435f9e:
00435f9e  8b2c8584134500            MOV EBP,dword ptr [EAX*0x4 + 0x451384]  ; DAT_0045138c, DAT_00451384
00435fa5  83c502                    ADD EBP,0x2
00435fa8  83fd07                    CMP EBP,0x7
00435fab  7e05                      JLE LAB_00435fb2
00435fad  bd07000000                MOV EBP,0x7
LAB_00435fb2:
00435fb2  be02000000                MOV ESI,0x2
00435fb7  3bee                      CMP EBP,ESI
00435fb9  7e49                      JLE LAB_00436004
00435fbb  8d3cc500000000            LEA EDI,[EAX*0x8 + 0x0]
00435fc2  2bf8                      SUB EDI,EAX
00435fc4  8d3cfd68d14400            LEA EDI,[EDI*0x8 + 0x44d168]  ; DAT_0044d1d8
00435fcb  eb03                      JMP LAB_00435fd0
LAB_00435fd0:
00435fd0  8b04f524d14400            MOV EAX,dword ptr [ESI*0x8 + 0x44d124]  ; DAT_0044d134, DAT_0044d13c
00435fd7  8b0cf520d14400            MOV ECX,dword ptr [ESI*0x8 + 0x44d120]  ; DAT_0044d130, DAT_0044d138
00435fde  8b5704                    MOV EDX,dword ptr [EDI + 0x4]  ; DAT_0044d1dc, DAT_0044d1e4
00435fe1  68a7a7ff00                PUSH 0xffa7a7
00435fe6  50                        PUSH EAX
00435fe7  8b07                      MOV EAX,dword ptr [EDI]  ; DAT_0044d1d8, DAT_0044d1e0
00435fe9  51                        PUSH ECX
00435fea  83c27e                    ADD EDX,0x7e
00435fed  52                        PUSH EDX
00435fee  83e833                    SUB EAX,0x33
00435ff1  50                        PUSH EAX
00435ff2  e869f1fdff                CALL FUN_00415160  ; FUN_00415160
00435ff7  83c601                    ADD ESI,0x1
00435ffa  83c414                    ADD ESP,0x14
00435ffd  83c708                    ADD EDI,0x8
00436000  3bf5                      CMP ESI,EBP
00436002  7ccc                      JL LAB_00435fd0
LAB_00436004:
00436004  be01000000                MOV ESI,0x1
00436009  013504144500              ADD dword ptr [DAT_00451404],ESI  ; DAT_00451404
0043600f  833db813450000            CMP dword ptr [DAT_004513b8],0x0  ; DAT_004513b8
00436016  740c                      JZ LAB_00436024
00436018  c7050414450050000000      MOV dword ptr [DAT_00451404],0x50  ; DAT_00451404
00436022  eb0d                      JMP LAB_00436031
LAB_00436024:
00436024  833d0414450050            CMP dword ptr [DAT_00451404],0x50  ; DAT_00451404
0043602b  0f8587fdffff              JNZ LAB_00435db8
LAB_00436031:
00436031  8b0dec134500              MOV ECX,dword ptr [DAT_004513ec]  ; DAT_004513ec
00436037  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
0043603e  833c956413450000          CMP dword ptr [EDX*0x4 + DAT_00451364],0x0  ; DAT_00451364
00436046  0f859d030000              JNZ LAB_004363e9
0043604c  a1f0134500                MOV EAX,[DAT_004513f0]  ; DAT_004513f0
00436051  8b0c85e0d04400            MOV ECX,dword ptr [EAX*0x4 + 0x44d0e0]  ; DAT_0044d0e4
00436058  833c8d6413450000          CMP dword ptr [ECX*0x4 + 0x451364],0x0  ; DAT_00451368
00436060  0f8583030000              JNZ LAB_004363e9
00436066  8b15f4134500              MOV EDX,dword ptr [DAT_004513f4]  ; DAT_004513f4
0043606c  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0e0]  ; DAT_0044d0e8
00436073  833c856413450000          CMP dword ptr [EAX*0x4 + 0x451364],0x0  ; DAT_0045136c
0043607b  0f8568030000              JNZ LAB_004363e9
00436081  8b0df8134500              MOV ECX,dword ptr [DAT_004513f8]  ; DAT_004513f8
00436087  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + 0x44d0e0]  ; DAT_0044d0ec
0043608e  833c956413450000          CMP dword ptr [EDX*0x4 + 0x451364],0x0  ; DAT_00451370
00436096  0f854d030000              JNZ LAB_004363e9
0043609c  6a00                      PUSH 0x0
0043609e  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
004360a3  e888b9fcff                CALL FUN_00401a30  ; FUN_00401a30
004360a8  8b442414                  MOV EAX,dword ptr [ESP + local_9f4]
004360ac  8b88d4070000              MOV ECX,dword ptr [EAX + 0x7d4]
004360b2  8b15ec134500              MOV EDX,dword ptr [DAT_004513ec]  ; DAT_004513ec
004360b8  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
004360bf  8b1485c0d04400            MOV EDX,dword ptr [EAX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
004360c6  8b0491                    MOV EAX,dword ptr [ECX + EDX*0x4]
004360c9  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
004360cf  8b1df8134500              MOV EBX,dword ptr [DAT_004513f8]  ; DAT_004513f8
004360d5  8b2df4134500              MOV EBP,dword ptr [DAT_004513f4]  ; DAT_004513f4
004360db  8b3df0134500              MOV EDI,dword ptr [DAT_004513f0]  ; DAT_004513f0
004360e1  b867666666                MOV EAX,0x66666667
004360e6  f7ea                      IMUL EDX
004360e8  c1fa02                    SAR EDX,0x2
004360eb  8bf2                      MOV ESI,EDX
004360ed  c1ee1f                    SHR ESI,0x1f
004360f0  03f2                      ADD ESI,EDX
004360f2  83fe05                    CMP ESI,0x5
004360f5  c7050414450000000000      MOV dword ptr [DAT_00451404],0x0  ; DAT_00451404
004360ff  0f84c5000000              JZ LAB_004361ca
00436105  8b14bde0d04400            MOV EDX,dword ptr [EDI*0x4 + 0x44d0e0]  ; DAT_0044d0e4
0043610c  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c4
00436113  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436116  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0043611c  b867666666                MOV EAX,0x66666667
00436121  f7ea                      IMUL EDX
00436123  c1fa02                    SAR EDX,0x2
00436126  8bc2                      MOV EAX,EDX
00436128  c1e81f                    SHR EAX,0x1f
0043612b  03c2                      ADD EAX,EDX
0043612d  83f805                    CMP EAX,0x5
00436130  7466                      JZ LAB_00436198
00436132  8b14ade0d04400            MOV EDX,dword ptr [EBP*0x4 + 0x44d0e0]  ; DAT_0044d0e8
00436139  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c8
00436140  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436143  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
00436149  b867666666                MOV EAX,0x66666667
0043614e  f7ea                      IMUL EDX
00436150  c1fa02                    SAR EDX,0x2
00436153  8bc2                      MOV EAX,EDX
00436155  c1e81f                    SHR EAX,0x1f
00436158  03c2                      ADD EAX,EDX
0043615a  83f805                    CMP EAX,0x5
0043615d  7439                      JZ LAB_00436198
0043615f  8b149de0d04400            MOV EDX,dword ptr [EBX*0x4 + 0x44d0e0]  ; DAT_0044d0ec
00436166  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0cc
0043616d  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436170  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
00436176  b867666666                MOV EAX,0x66666667
0043617b  f7ea                      IMUL EDX
0043617d  c1fa02                    SAR EDX,0x2
00436180  8bc2                      MOV EAX,EDX
00436182  c1e81f                    SHR EAX,0x1f
00436185  03c2                      ADD EAX,EDX
00436187  83f805                    CMP EAX,0x5
0043618a  740c                      JZ LAB_00436198
0043618c  6a02                      PUSH 0x2
0043618e  6805010000                PUSH 0x105
00436193  e931010000                JMP LAB_004362c9
LAB_00436198:
00436198  83fe05                    CMP ESI,0x5
0043619b  742d                      JZ LAB_004361ca
0043619d  8b14bde0d04400            MOV EDX,dword ptr [EDI*0x4 + 0x44d0e0]  ; DAT_0044d0e4
004361a4  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c4
004361ab  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
004361ae  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
004361b4  b867666666                MOV EAX,0x66666667
004361b9  f7ea                      IMUL EDX
004361bb  c1fa02                    SAR EDX,0x2
004361be  8bc2                      MOV EAX,EDX
004361c0  c1e81f                    SHR EAX,0x1f
004361c3  03c2                      ADD EAX,EDX
004361c5  83f805                    CMP EAX,0x5
004361c8  7561                      JNZ LAB_0043622b
LAB_004361ca:
004361ca  8b14ade0d04400            MOV EDX,dword ptr [EBP*0x4 + 0x44d0e0]  ; DAT_0044d0e8
004361d1  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c8
004361d8  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
004361db  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
004361e1  b867666666                MOV EAX,0x66666667
004361e6  f7ea                      IMUL EDX
004361e8  c1fa02                    SAR EDX,0x2
004361eb  8bc2                      MOV EAX,EDX
004361ed  c1e81f                    SHR EAX,0x1f
004361f0  03c2                      ADD EAX,EDX
004361f2  83f805                    CMP EAX,0x5
004361f5  7434                      JZ LAB_0043622b
004361f7  8b149de0d04400            MOV EDX,dword ptr [EBX*0x4 + 0x44d0e0]  ; DAT_0044d0ec
004361fe  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0cc
00436205  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436208  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0043620e  b867666666                MOV EAX,0x66666667
00436213  f7ea                      IMUL EDX
00436215  c1fa02                    SAR EDX,0x2
00436218  8bc2                      MOV EAX,EDX
0043621a  c1e81f                    SHR EAX,0x1f
0043621d  03c2                      ADD EAX,EDX
0043621f  83f805                    CMP EAX,0x5
00436222  7407                      JZ LAB_0043622b
00436224  33c0                      XOR EAX,EAX
00436226  e9a8000000                JMP LAB_004362d3
LAB_0043622b:
0043622b  83fe05                    CMP ESI,0x5
0043622e  0f848e000000              JZ LAB_004362c2
00436234  8b14bde0d04400            MOV EDX,dword ptr [EDI*0x4 + 0x44d0e0]  ; DAT_0044d0e4
0043623b  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c4
00436242  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436245  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0043624b  b867666666                MOV EAX,0x66666667
00436250  f7ea                      IMUL EDX
00436252  c1fa02                    SAR EDX,0x2
00436255  8bc2                      MOV EAX,EDX
00436257  c1e81f                    SHR EAX,0x1f
0043625a  03c2                      ADD EAX,EDX
0043625c  83f805                    CMP EAX,0x5
0043625f  7461                      JZ LAB_004362c2
00436261  8b14ade0d04400            MOV EDX,dword ptr [EBP*0x4 + 0x44d0e0]  ; DAT_0044d0e8
00436268  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c8
0043626f  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436272  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
00436278  b867666666                MOV EAX,0x66666667
0043627d  f7ea                      IMUL EDX
0043627f  c1fa02                    SAR EDX,0x2
00436282  8bc2                      MOV EAX,EDX
00436284  c1e81f                    SHR EAX,0x1f
00436287  03c2                      ADD EAX,EDX
00436289  83f805                    CMP EAX,0x5
0043628c  742d                      JZ LAB_004362bb
0043628e  8b149de0d04400            MOV EDX,dword ptr [EBX*0x4 + 0x44d0e0]  ; DAT_0044d0ec
00436295  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0cc
0043629c  8b0c81                    MOV ECX,dword ptr [ECX + EAX*0x4]
0043629f  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
004362a5  b867666666                MOV EAX,0x66666667
004362aa  f7e9                      IMUL ECX
004362ac  c1fa02                    SAR EDX,0x2
004362af  8bc2                      MOV EAX,EDX
004362b1  c1e81f                    SHR EAX,0x1f
004362b4  03c2                      ADD EAX,EDX
004362b6  83f805                    CMP EAX,0x5
004362b9  7507                      JNZ LAB_004362c2
LAB_004362bb:
004362bb  b802000000                MOV EAX,0x2
004362c0  eb11                      JMP LAB_004362d3
LAB_004362c2:
004362c2  6a02                      PUSH 0x2
004362c4  6806010000                PUSH 0x106
LAB_004362c9:
004362c9  e8a20efeff                CALL FUN_00417170  ; FUN_00417170
004362ce  83c408                    ADD ESP,0x8
004362d1  03c0                      ADD EAX,EAX
LAB_004362d3:
004362d3  8d3c8500000000            LEA EDI,[EAX*0x4 + 0x0]
004362da  8b87ec134500              MOV EAX,dword ptr [EDI + DAT_004513ec]  ; DAT_004513ec, DAT_004513f4
004362e0  8b8ff0134500              MOV ECX,dword ptr [EDI + DAT_004513f0]  ; DAT_004513f0, DAT_004513f8
004362e6  ba02000000                MOV EDX,0x2
004362eb  01148584134500            ADD dword ptr [EAX*0x4 + DAT_00451384],EDX  ; DAT_00451384, DAT_0045138c
004362f2  01148d84134500            ADD dword ptr [ECX*0x4 + DAT_00451384],EDX  ; DAT_00451384, DAT_00451388, DAT_00451390
004362f9  baf4134500                MOV EDX,DAT_004513f4  ; DAT_004513f4
004362fe  2bd7                      SUB EDX,EDI
00436300  8b12                      MOV EDX,dword ptr [EDX]  ; DAT_004513f4, DAT_004513ec
00436302  be01000000                MOV ESI,0x1
00436307  01349584134500            ADD dword ptr [EDX*0x4 + DAT_00451384],ESI  ; DAT_0045138c, DAT_00451384
0043630e  baf8134500                MOV EDX,DAT_004513f8  ; DAT_004513f8
00436313  2bd7                      SUB EDX,EDI
00436315  8b12                      MOV EDX,dword ptr [EDX]  ; DAT_004513f8, DAT_004513f0
00436317  01349584134500            ADD dword ptr [EDX*0x4 + DAT_00451384],ESI  ; DAT_00451384, DAT_00451390, DAT_00451388
0043631e  ba06000000                MOV EDX,0x6
00436323  39148584134500            CMP dword ptr [EAX*0x4 + DAT_00451384],EDX  ; DAT_00451384, DAT_0045138c
0043632a  750b                      JNZ LAB_00436337
0043632c  c704858413450007000000    MOV dword ptr [EAX*0x4 + DAT_00451384],0x7  ; DAT_00451384
LAB_00436337:
00436337  39148d84134500            CMP dword ptr [ECX*0x4 + DAT_00451384],EDX  ; DAT_00451384
0043633e  750b                      JNZ LAB_0043634b
00436340  c7048d8413450007000000    MOV dword ptr [ECX*0x4 + DAT_00451384],0x7  ; DAT_00451384
LAB_0043634b:
0043634b  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
00436350  8bafec134500              MOV EBP,dword ptr [EDI + DAT_004513ec]  ; DAT_004513ec
00436356  8d34c0                    LEA ESI,[EAX + EAX*0x8]
00436359  8d04c0                    LEA EAX,[EAX + EAX*0x8]
0043635c  8d4c000f                  LEA ECX,[EAX + EAX*0x1 + 0xf]
00436360  51                        PUSH ECX
00436361  6807010000                PUSH 0x107
00436366  03f6                      ADD ESI,ESI
00436368  e8030efeff                CALL FUN_00417170  ; FUN_00417170
0043636d  8bc8                      MOV ECX,EAX
0043636f  ba55000000                MOV EDX,0x55
00436374  2bd6                      SUB EDX,ESI
00436376  03ca                      ADD ECX,EDX
00436378  0faf0cad80d04400          IMUL ECX,dword ptr [EBP*0x4 + DAT_0044d080]  ; DAT_0044d080
00436380  8bbff0134500              MOV EDI,dword ptr [EDI + DAT_004513f0]  ; DAT_004513f0
00436386  b81f85eb51                MOV EAX,0x51eb851f
0043638b  f7e9                      IMUL ECX
0043638d  c1fa05                    SAR EDX,0x5
00436390  8bc2                      MOV EAX,EDX
00436392  c1e81f                    SHR EAX,0x1f
00436395  83c60f                    ADD ESI,0xf
00436398  03c2                      ADD EAX,EDX
0043639a  56                        PUSH ESI
0043639b  6808010000                PUSH 0x108
004363a0  8904ad80d04400            MOV dword ptr [EBP*0x4 + DAT_0044d080],EAX  ; DAT_0044d080
004363a7  e8c40dfeff                CALL FUN_00417170  ; FUN_00417170
004363ac  8bc8                      MOV ECX,EAX
004363ae  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
004363b3  8d14c0                    LEA EDX,[EAX + EAX*0x8]
004363b6  03d2                      ADD EDX,EDX
004363b8  b855000000                MOV EAX,0x55
004363bd  2bc2                      SUB EAX,EDX
004363bf  03c8                      ADD ECX,EAX
004363c1  0faf0cbd80d04400          IMUL ECX,dword ptr [EDI*0x4 + DAT_0044d080]  ; DAT_0044d080
004363c9  b81f85eb51                MOV EAX,0x51eb851f
004363ce  f7e9                      IMUL ECX
004363d0  c1fa05                    SAR EDX,0x5
004363d3  8bca                      MOV ECX,EDX
004363d5  c1e91f                    SHR ECX,0x1f
004363d8  83c410                    ADD ESP,0x10
004363db  03ca                      ADD ECX,EDX
004363dd  890cbd80d04400            MOV dword ptr [EDI*0x4 + DAT_0044d080],ECX  ; DAT_0044d080
004363e4  e9cff9ffff                JMP LAB_00435db8
LAB_004363e9:
004363e9  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f4]
004363ed  8b542410                  MOV EDX,dword ptr [ESP + local_9f8]
004363f1  6890010000                PUSH 0x190
004363f6  8d4304                    LEA EAX,[EBX + 0x4]
004363f9  6a00                      PUSH 0x0
004363fb  50                        PUSH EAX
004363fc  c7027f000000              MOV dword ptr [EDX],0x7f
00436402  c7050414450000000000      MOV dword ptr [DAT_00451404],0x0  ; DAT_00451404
0043640c  e88fec0000                CALL memset  ; memset
00436411  83c8ff                    OR EAX,0xffffffff
00436414  a3d0124500                MOV [DAT_004512d0],EAX  ; DAT_004512d0
00436419  a3d4124500                MOV [DAT_004512d4],EAX  ; DAT_004512d4
0043641e  a3d8124500                MOV [DAT_004512d8],EAX  ; DAT_004512d8
00436423  a3dc124500                MOV [DAT_004512dc],EAX  ; DAT_004512dc
00436428  a3e0124500                MOV [DAT_004512e0],EAX  ; DAT_004512e0
0043642d  a3e4124500                MOV [DAT_004512e4],EAX  ; DAT_004512e4
00436432  a3e8124500                MOV [DAT_004512e8],EAX  ; DAT_004512e8
00436437  a3ec124500                MOV [DAT_004512ec],EAX  ; DAT_004512ec
0043643c  a3f0124500                MOV [DAT_004512f0],EAX  ; DAT_004512f0
00436441  a3f4124500                MOV [DAT_004512f4],EAX  ; DAT_004512f4
00436446  a3f8124500                MOV [DAT_004512f8],EAX  ; DAT_004512f8
0043644b  a3fc124500                MOV [DAT_004512fc],EAX  ; DAT_004512fc
00436450  a300134500                MOV [DAT_00451300],EAX  ; DAT_00451300
00436455  a304134500                MOV [DAT_00451304],EAX  ; DAT_00451304
0043645a  a308134500                MOV [DAT_00451308],EAX  ; DAT_00451308
0043645f  a30c134500                MOV [DAT_0045130c],EAX  ; DAT_0045130c
00436464  a310134500                MOV [DAT_00451310],EAX  ; DAT_00451310
00436469  a314134500                MOV [DAT_00451314],EAX  ; DAT_00451314
0043646e  a318134500                MOV [DAT_00451318],EAX  ; DAT_00451318
00436473  a31c134500                MOV [DAT_0045131c],EAX  ; DAT_0045131c
00436478  a1ec134500                MOV EAX,[DAT_004513ec]  ; DAT_004513ec
0043647d  01348584134500            ADD dword ptr [EAX*0x4 + DAT_00451384],ESI  ; DAT_00451384
00436484  a1f0134500                MOV EAX,[DAT_004513f0]  ; DAT_004513f0
00436489  01348584134500            ADD dword ptr [EAX*0x4 + 0x451384],ESI  ; DAT_00451388
00436490  a1f4134500                MOV EAX,[DAT_004513f4]  ; DAT_004513f4
00436495  01348584134500            ADD dword ptr [EAX*0x4 + 0x451384],ESI  ; DAT_0045138c
0043649c  a1f8134500                MOV EAX,[DAT_004513f8]  ; DAT_004513f8
004364a1  83c40c                    ADD ESP,0xc
004364a4  01348584134500            ADD dword ptr [EAX*0x4 + 0x451384],ESI  ; DAT_00451390
004364ab  e90cf9ffff                JMP LAB_00435dbc
LAB_004364b0:
004364b0  c705b413450000000000      MOV dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
004364ba  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004364c1  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
004364c6  c682ca00000001            MOV byte ptr [EDX + 0xca],0x1
004364cd  e85eb5fcff                CALL FUN_00401a30  ; FUN_00401a30
004364d2  a104144500                MOV EAX,[DAT_00451404]  ; DAT_00451404
004364d7  8b0c85ec134500            MOV ECX,dword ptr [EAX*0x4 + DAT_004513ec]  ; DAT_004513ec
004364de  890cb5d0124500            MOV dword ptr [ESI*0x4 + 0x4512d0],ECX  ; DAT_004512d4
004364e5  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
004364ea  8b1485ec134500            MOV EDX,dword ptr [EAX*0x4 + DAT_004513ec]  ; DAT_004513ec
004364f1  8b0c95e0d04400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
004364f8  8b148dc0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
004364ff  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436505  8bb4b394010000            MOV ESI,dword ptr [EBX + ESI*0x4 + 0x194]
0043650c  8b1491                    MOV EDX,dword ptr [ECX + EDX*0x4]
0043650f  83c001                    ADD EAX,0x1
00436512  899668030000              MOV dword ptr [ESI + 0x368],EDX
00436518  a304144500                MOV [DAT_00451404],EAX  ; DAT_00451404
0043651d  eb10                      JMP LAB_0043652f
LAB_0043651f:
0043651f  b801000000                MOV EAX,0x1
00436524  010504144500              ADD dword ptr [DAT_00451404],EAX  ; DAT_00451404
0043652a  a308144500                MOV [DAT_00451408],EAX  ; DAT_00451408
LAB_0043652f:
0043652f  833d0414450004            CMP dword ptr [DAT_00451404],0x4  ; DAT_00451404
00436536  0f857c010000              JNZ LAB_004366b8
0043653c  8b742418                  MOV ESI,dword ptr [ESP + local_9f0]
00436540  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436546  56                        PUSH ESI
00436547  33ff                      XOR EDI,EDI
00436549  57                        PUSH EDI
0043654a  57                        PUSH EDI
0043654b  6a02                      PUSH 0x2
0043654d  68a2000000                PUSH 0xa2
00436552  6816010000                PUSH 0x116
00436557  e8b48a0000                CALL FUN_0043f010  ; FUN_0043f010
0043655c  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436562  56                        PUSH ESI
00436563  57                        PUSH EDI
00436564  57                        PUSH EDI
00436565  6a04                      PUSH 0x4
00436567  68b3000000                PUSH 0xb3
0043656c  683a010000                PUSH 0x13a
00436571  e89a8a0000                CALL FUN_0043f010  ; FUN_0043f010
00436576  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0043657c  56                        PUSH ESI
0043657d  57                        PUSH EDI
0043657e  57                        PUSH EDI
0043657f  6a05                      PUSH 0x5
00436581  68e8000000                PUSH 0xe8
00436586  6842010000                PUSH 0x142
0043658b  e8808a0000                CALL FUN_0043f010  ; FUN_0043f010
00436590  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436596  56                        PUSH ESI
00436597  57                        PUSH EDI
00436598  57                        PUSH EDI
00436599  6a06                      PUSH 0x6
0043659b  68e8000000                PUSH 0xe8
004365a0  68aa010000                PUSH 0x1aa
004365a5  e8668a0000                CALL FUN_0043f010  ; FUN_0043f010
004365aa  393d08144500              CMP dword ptr [DAT_00451408],EDI  ; DAT_00451408
004365b0  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004365b6  56                        PUSH ESI
004365b7  57                        PUSH EDI
004365b8  57                        PUSH EDI
004365b9  750e                      JNZ LAB_004365c9
004365bb  6a07                      PUSH 0x7
004365bd  68e5000000                PUSH 0xe5
004365c2  683f010000                PUSH 0x13f
004365c7  eb0c                      JMP LAB_004365d5
LAB_004365c9:
004365c9  6a08                      PUSH 0x8
004365cb  68e6000000                PUSH 0xe6
004365d0  68a4010000                PUSH 0x1a4
LAB_004365d5:
004365d5  e8368a0000                CALL FUN_0043f010  ; FUN_0043f010
004365da  393dac134500              CMP dword ptr [DAT_004513ac],EDI  ; DAT_004513ac
004365e0  7508                      JNZ LAB_004365ea
004365e2  393db0134500              CMP dword ptr [DAT_004513b0],EDI  ; DAT_004513b0
004365e8  7410                      JZ LAB_004365fa
LAB_004365ea:
004365ea  b801000000                MOV EAX,0x1
004365ef  2b0508144500              SUB EAX,dword ptr [DAT_00451408]  ; DAT_00451408
004365f5  a308144500                MOV [DAT_00451408],EAX  ; DAT_00451408
LAB_004365fa:
004365fa  393db4134500              CMP dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
00436600  0f84b2000000              JZ LAB_004366b8
00436606  57                        PUSH EDI
00436607  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0043660c  893db4134500              MOV dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
00436612  e819b4fcff                CALL FUN_00401a30  ; FUN_00401a30
00436617  393d08144500              CMP dword ptr [DAT_00451408],EDI  ; DAT_00451408
0043661d  893db4134500              MOV dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
00436623  750f                      JNZ LAB_00436634
00436625  c7050414450005000000      MOV dword ptr [DAT_00451404],0x5  ; DAT_00451404
0043662f  e991000000                JMP LAB_004366c5
LAB_00436634:
00436634  6890010000                PUSH 0x190
00436639  8d4304                    LEA EAX,[EBX + 0x4]
0043663c  57                        PUSH EDI
0043663d  50                        PUSH EAX
0043663e  893d04144500              MOV dword ptr [DAT_00451404],EDI  ; DAT_00451404
00436644  e857ea0000                CALL memset  ; memset
00436649  83c40c                    ADD ESP,0xc
0043664c  83c8ff                    OR EAX,0xffffffff
0043664f  a3d0124500                MOV [DAT_004512d0],EAX  ; DAT_004512d0
00436654  a3d4124500                MOV [DAT_004512d4],EAX  ; DAT_004512d4
00436659  a3d8124500                MOV [DAT_004512d8],EAX  ; DAT_004512d8
0043665e  a3dc124500                MOV [DAT_004512dc],EAX  ; DAT_004512dc
00436663  a3e0124500                MOV [DAT_004512e0],EAX  ; DAT_004512e0
00436668  a3e4124500                MOV [DAT_004512e4],EAX  ; DAT_004512e4
0043666d  a3e8124500                MOV [DAT_004512e8],EAX  ; DAT_004512e8
00436672  a3ec124500                MOV [DAT_004512ec],EAX  ; DAT_004512ec
00436677  a3f0124500                MOV [DAT_004512f0],EAX  ; DAT_004512f0
0043667c  a3f4124500                MOV [DAT_004512f4],EAX  ; DAT_004512f4
00436681  a3f8124500                MOV [DAT_004512f8],EAX  ; DAT_004512f8
00436686  a3fc124500                MOV [DAT_004512fc],EAX  ; DAT_004512fc
0043668b  a300134500                MOV [DAT_00451300],EAX  ; DAT_00451300
00436690  a304134500                MOV [DAT_00451304],EAX  ; DAT_00451304
00436695  a308134500                MOV [DAT_00451308],EAX  ; DAT_00451308
0043669a  a30c134500                MOV [DAT_0045130c],EAX  ; DAT_0045130c
0043669f  a310134500                MOV [DAT_00451310],EAX  ; DAT_00451310
004366a4  a314134500                MOV [DAT_00451314],EAX  ; DAT_00451314
004366a9  a318134500                MOV [DAT_00451318],EAX  ; DAT_00451318
004366ae  a31c134500                MOV [DAT_0045131c],EAX  ; DAT_0045131c
004366b3  e945040000                JMP LAB_00436afd
LAB_004366b8:
004366b8  833d0414450005            CMP dword ptr [DAT_00451404],0x5  ; DAT_00451404
004366bf  0f8538040000              JNZ LAB_00436afd
LAB_004366c5:
004366c5  bfec134500                MOV EDI,DAT_004513ec  ; DAT_004513ec
004366ca  bd01000000                MOV EBP,0x1
004366cf  90                        NOP
LAB_004366d0:
004366d0  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_004513ec, DAT_004513f0
004366d2  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
004366d9  833c956413450000          CMP dword ptr [EDX*0x4 + DAT_00451364],0x0  ; DAT_00451364
004366e1  7559                      JNZ LAB_0043673c
004366e3  33f6                      XOR ESI,ESI
LAB_004366e5:
004366e5  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
004366ea  7507                      JNZ LAB_004366f3
004366ec  807c330e00                CMP byte ptr [EBX + ESI*0x1 + 0xe],0x0
004366f1  7409                      JZ LAB_004366fc
LAB_004366f3:
004366f3  03f5                      ADD ESI,EBP
004366f5  83fe08                    CMP ESI,0x8
004366f8  7ceb                      JL LAB_004366e5
004366fa  eb40                      JMP LAB_0043673c
LAB_004366fc:
004366fc  6a00                      PUSH 0x0
004366fe  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00436703  e828b3fcff                CALL FUN_00401a30  ; FUN_00401a30
00436708  8b07                      MOV EAX,dword ptr [EDI]  ; DAT_004513f0
0043670a  8904b5f8124500            MOV dword ptr [ESI*0x4 + DAT_004512f8],EAX  ; DAT_004512f8
00436711  c644330e01                MOV byte ptr [EBX + ESI*0x1 + 0xe],0x1
00436716  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_004513f0
00436718  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
0043671f  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00436726  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043672c  8b94b3bc010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x1bc]
00436733  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
00436736  898268030000              MOV dword ptr [EDX + 0x368],EAX
LAB_0043673c:
0043673c  83c704                    ADD EDI,0x4
0043673f  81fffc134500              CMP EDI,DAT_004513fc  ; DAT_004513fc
00436745  7c89                      JL LAB_004366d0
00436747  8b4c2410                  MOV ECX,dword ptr [ESP + local_9f8]
0043674b  8d542430                  LEA EDX,[ESP + 0x30]
0043674f  52                        PUSH EDX
00436750  c70100000000              MOV dword ptr [ECX],0x0
00436756  ff15a4704400              CALL dword ptr [PTR_GetLocalTime_004470a4]  ; PTR_GetLocalTime_004470a4
0043675c  0fb744243c                MOVZX EAX,word ptr [ESP + local_9cc]
00436761  0fb74c243a                MOVZX ECX,word ptr [ESP + local_9ce]
00436766  0fb7542438                MOVZX EDX,word ptr [ESP + local_9d0]
0043676b  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00436771  50                        PUSH EAX
00436772  0fb744243a                MOVZX EAX,word ptr [ESP + local_9d2]
00436777  51                        PUSH ECX
00436778  0fb74c243a                MOVZX ECX,word ptr [ESP + local_9d6]
0043677d  52                        PUSH EDX
0043677e  0fb754243c                MOVZX EDX,word ptr [ESP + local_9d8]
00436783  50                        PUSH EAX
00436784  51                        PUSH ECX
00436785  52                        PUSH EDX
00436786  8d842428080000            LEA EAX,[ESP + 0x828]
0043678d  68f8994400                PUSH s_%4d%02d%02d_%02d%02d%02d_004499f8  ; s_%4d%02d%02d_%02d%02d%02d_004499f8, str="%4d%02d%02d_%02d%02d%02d"
00436792  50                        PUSH EAX
00436793  ffd6                      CALL ESI
00436795  8d842430080000            LEA EAX,[ESP + 0x830]
0043679c  83c420                    ADD ESP,0x20
0043679f  83c0ff                    ADD EAX,-0x1
LAB_004367a2:
004367a2  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
004367a5  83c001                    ADD EAX,0x1
004367a8  84c9                      TEST CL,CL
004367aa  75f6                      JNZ LAB_004367a2
004367ac  8b0d1c9d4400              MOV ECX,dword ptr [DAT_00449d1c]  ; DAT_00449d1c, str="_2on2_"
004367b2  668b15209d4400            MOV DX,word ptr [DAT_00449d20]  ; DAT_00449d20, str="2_"
004367b9  8908                      MOV dword ptr [EAX],ECX
004367bb  8a0d229d4400              MOV CL,byte ptr [DAT_00449d22]  ; DAT_00449d22
004367c1  66895004                  MOV word ptr [EAX + local_1f4],DX
004367c5  884806                    MOV byte ptr [EAX + local_1f4+0x2],CL
004367c8  a118d34400                MOV EAX,[DAT_0044d318]  ; DAT_0044d318
004367cd  83f802                    CMP EAX,0x2
004367d0  7536                      JNZ LAB_00436808
004367d2  8d842410080000            LEA EAX,[ESP + 0x810]
004367d9  83c0ff                    ADD EAX,-0x1
004367dc  8d642400                  LEA ESP,[ESP]
LAB_004367e0:
004367e0  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
004367e3  83c001                    ADD EAX,0x1
004367e6  84c9                      TEST CL,CL
004367e8  75f6                      JNZ LAB_004367e0
004367ea  8b15f49c4400              MOV EDX,dword ptr [s_SemiFinal_00449cf4]  ; s_SemiFinal_00449cf4, str="SemiFinal"
004367f0  8b0df89c4400              MOV ECX,dword ptr [s_Final_00449cf4+4]  ; s_Final_00449cf4+4, str="Final"
004367f6  8910                      MOV dword ptr [EAX],EDX
004367f8  668b15fc9c4400            MOV DX,word ptr [s_l_00449cf4+8]  ; s_l_00449cf4+8
004367ff  894804                    MOV dword ptr [EAX + local_1f4+0x1],ECX
00436802  66895008                  MOV word ptr [EAX + local_1ef],DX
00436806  eb2c                      JMP LAB_00436834
LAB_00436808:
00436808  83f804                    CMP EAX,0x4
0043680b  7527                      JNZ LAB_00436834
0043680d  8d842410080000            LEA EAX,[ESP + 0x810]
00436814  83c0ff                    ADD EAX,-0x1
LAB_00436817:
00436817  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
0043681a  83c001                    ADD EAX,0x1
0043681d  84c9                      TEST CL,CL
0043681f  75f6                      JNZ LAB_00436817
00436821  8b0dec9c4400              MOV ECX,dword ptr [s_Final_00449cec]  ; s_Final_00449cec, str="Final"
00436827  668b15f09c4400            MOV DX,word ptr [s_l_00449cec+4]  ; s_l_00449cec+4
0043682e  8908                      MOV dword ptr [EAX],ECX
00436830  66895004                  MOV word ptr [EAX + local_1f4+0x1],DX
LAB_00436834:
00436834  8d842410080000            LEA EAX,[ESP + 0x810]
0043683b  50                        PUSH EAX
0043683c  68d8994400                PUSH s_%s.lfr_004499d8  ; s_%s.lfr_004499d8, str="%s.lfr"
00436841  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
00436846  ffd6                      CALL ESI
00436848  83c40c                    ADD ESP,0xc
0043684b  833de40b450000            CMP dword ptr [DAT_00450be4],0x0  ; DAT_00450be4
00436852  c7056c0b450000000000      MOV dword ptr [DAT_00450b6c],0x0  ; DAT_00450b6c
0043685c  7406                      JZ LAB_00436864
0043685e  892d700b4500              MOV dword ptr [DAT_00450b70],EBP  ; DAT_00450b70
LAB_00436864:
00436864  392d28d04400              CMP dword ptr [DAT_0044d028],EBP  ; DAT_0044d028
0043686a  7541                      JNZ LAB_004368ad
0043686c  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436872  8b918423d804              MOV EDX,dword ptr [ECX + 0x4d82384]
00436878  83ea02                    SUB EDX,0x2
0043687b  52                        PUSH EDX
0043687c  6809010000                PUSH 0x109
00436881  e8ea08feff                CALL FUN_00417170  ; FUN_00417170
00436886  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0043688b  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436891  8b918423d804              MOV EDX,dword ptr [ECX + 0x4d82384]
00436897  83ea03                    SUB EDX,0x3
0043689a  83c408                    ADD ESP,0x8
0043689d  3bc2                      CMP EAX,EDX
0043689f  7511                      JNZ LAB_004368b2
004368a1  b863000000                MOV EAX,0x63
004368a6  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
004368ab  eb05                      JMP LAB_004368b2
LAB_004368ad:
004368ad  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_004368b2:
004368b2  89442424                  MOV dword ptr [ESP + local_9e4],EAX
004368b6  33c0                      XOR EAX,EAX
004368b8  33ed                      XOR EBP,EBP
004368ba  8db394010000              LEA ESI,[EBX + 0x194]
LAB_004368c0:
004368c0  807c2b0400                CMP byte ptr [EBX + EBP*0x1 + 0x4],0x0
004368c5  0f8456010000              JZ LAB_00436a21
004368cb  8b3e                      MOV EDI,dword ptr [ESI]
004368cd  8b9f68030000              MOV EBX,dword ptr [EDI + 0x368]
004368d3  8bcf                      MOV ECX,EDI
004368d5  e8f6f8fcff                CALL FUN_004061d0  ; FUN_004061d0
004368da  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
004368e0  899f68030000              MOV dword ptr [EDI + 0x368],EBX
004368e6  8b8390000000              MOV EAX,dword ptr [EBX + 0x90]
004368ec  dd5f58                    FSTP double ptr [EDI + 0x58]
004368ef  d9ee                      FLDZ
004368f1  89871c030000              MOV dword ptr [EDI + 0x31c],EAX
004368f7  dd5f60                    FSTP double ptr [EDI + 0x60]
004368fa  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f4]
004368fe  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00436904  dd5f68                    FSTP double ptr [EDI + 0x68]
00436907  8b0e                      MOV ECX,dword ptr [ESI]
00436909  c78108030000f4010000      MOV dword ptr [ECX + 0x308],0x1f4
00436913  8b14add0124500            MOV EDX,dword ptr [EBP*0x4 + DAT_004512d0]  ; DAT_004512d0
0043691a  8b0c9580d04400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d080]  ; DAT_0044d080
00436921  8b06                      MOV EAX,dword ptr [ESI]
00436923  8988fc020000              MOV dword ptr [EAX + 0x2fc],ECX
00436929  8b06                      MOV EAX,dword ptr [ESI]
0043692b  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
00436931  8b7c2424                  MOV EDI,dword ptr [ESP + local_9e4]
00436935  899000030000              MOV dword ptr [EAX + 0x300],EDX
0043693b  69ff90090000              IMUL EDI,EDI,0x990
00436941  8b06                      MOV EAX,dword ptr [ESI]
00436943  8b8800030000              MOV ECX,dword ptr [EAX + 0x300]
00436949  898804030000              MOV dword ptr [EAX + 0x304],ECX
0043694f  8b14add0124500            MOV EDX,dword ptr [EBP*0x4 + DAT_004512d0]  ; DAT_004512d0
00436956  8b0c95a0d04400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d0a0]  ; DAT_0044d0a0
0043695d  8b06                      MOV EAX,dword ptr [ESI]
0043695f  89883c030000              MOV dword ptr [EAX + 0x33c],ECX
00436965  8b14add0124500            MOV EDX,dword ptr [EBP*0x4 + DAT_004512d0]  ; DAT_004512d0
0043696c  8b0c9500d14400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d100]  ; DAT_0044d100
00436973  8b06                      MOV EAX,dword ptr [ESI]
00436975  898864030000              MOV dword ptr [EAX + 0x364],ECX
0043697b  8b16                      MOV EDX,dword ptr [ESI]
0043697d  c742084b000000            MOV dword ptr [EDX + 0x8],0x4b
00436984  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0043698a  8b8407b05dd404            MOV EAX,dword ptr [EDI + EAX*0x1 + 0x4d45db0]
00436991  99                        CDQ
00436992  2bc2                      SUB EAX,EDX
00436994  d1f8                      SAR EAX,0x1
00436996  50                        PUSH EAX
00436997  680a010000                PUSH 0x10a
0043699c  e8cf07feff                CALL FUN_00417170  ; FUN_00417170
004369a1  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
004369a7  8bc8                      MOV ECX,EAX
004369a9  8b8417b05dd404            MOV EAX,dword ptr [EDI + EDX*0x1 + 0x4d45db0]
004369b0  99                        CDQ
004369b1  83e203                    AND EDX,0x3
004369b4  03c2                      ADD EAX,EDX
004369b6  c1f802                    SAR EAX,0x2
004369b9  03c8                      ADD ECX,EAX
004369bb  8b06                      MOV EAX,dword ptr [ESI]
004369bd  894810                    MOV dword ptr [EAX + 0x10],ECX
004369c0  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004369c6  8b940fb85dd404            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x4d45db8]
004369cd  2b940fb45dd404            SUB EDX,dword ptr [EDI + ECX*0x1 + 0x4d45db4]
004369d4  8d040f                    LEA EAX,[EDI + ECX*0x1]
004369d7  52                        PUSH EDX
004369d8  680b010000                PUSH 0x10b
004369dd  e88e07feff                CALL FUN_00417170  ; FUN_00417170
004369e2  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004369e8  8b16                      MOV EDX,dword ptr [ESI]
004369ea  83c410                    ADD ESP,0x10
004369ed  03840fb45dd404            ADD EAX,dword ptr [EDI + ECX*0x1 + 0x4d45db4]
004369f4  894218                    MOV dword ptr [EDX + 0x18],EAX
004369f7  8b06                      MOV EAX,dword ptr [ESI]
004369f9  c7401400000000            MOV dword ptr [EAX + 0x14],0x0
00436a00  8b06                      MOV EAX,dword ptr [ESI]
00436a02  db4010                    FILD dword ptr [EAX + 0x10]
00436a05  dd5858                    FSTP double ptr [EAX + 0x58]
00436a08  8b06                      MOV EAX,dword ptr [ESI]
00436a0a  db4018                    FILD dword ptr [EAX + 0x18]
00436a0d  dd5868                    FSTP double ptr [EAX + 0x68]
00436a10  8b0e                      MOV ECX,dword ptr [ESI]
00436a12  d9ee                      FLDZ
00436a14  dd5960                    FSTP double ptr [ECX + 0x60]
00436a17  8b16                      MOV EDX,dword ptr [ESI]
00436a19  89aa54030000              MOV dword ptr [EDX + 0x354],EBP
00436a1f  33c0                      XOR EAX,EAX
LAB_00436a21:
00436a21  83c501                    ADD EBP,0x1
00436a24  83c604                    ADD ESI,0x4
00436a27  83fd14                    CMP EBP,0x14
00436a2a  0f8c90feffff              JL LAB_004368c0
00436a30  a3240c4500                MOV [DAT_00450c24],EAX  ; DAT_00450c24
00436a35  a3200c4500                MOV [DAT_00450c20],EAX  ; DAT_00450c20
00436a3a  a31c0c4500                MOV [DAT_00450c1c],EAX  ; DAT_00450c1c
00436a3f  a3180c4500                MOV [DAT_00450c18],EAX  ; DAT_00450c18
00436a44  a3140c4500                MOV [DAT_00450c14],EAX  ; DAT_00450c14
00436a49  a3100c4500                MOV [DAT_00450c10],EAX  ; DAT_00450c10
00436a4e  a30c0c4500                MOV [DAT_00450c0c],EAX  ; DAT_00450c0c
00436a53  a3080c4500                MOV [DAT_00450c08],EAX  ; DAT_00450c08
00436a58  a3040c4500                MOV [DAT_00450c04],EAX  ; DAT_00450c04
00436a5d  a3280c4500                MOV [DAT_00450c28],EAX  ; DAT_00450c28
00436a62  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436a68  33f6                      XOR ESI,ESI
00436a6a  39818423d804              CMP dword ptr [ECX + 0x4d82384],EAX
00436a70  7e17                      JLE LAB_00436a89
LAB_00436a72:
00436a72  56                        PUSH ESI
00436a73  e86856fdff                CALL FUN_0040c0e0  ; FUN_0040c0e0
00436a78  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436a7e  83c601                    ADD ESI,0x1
00436a81  3bb18423d804              CMP ESI,dword ptr [ECX + 0x4d82384]
00436a87  7ce9                      JL LAB_00436a72
LAB_00436a89:
00436a89  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
00436a8e  83f863                    CMP EAX,0x63
00436a91  740c                      JZ LAB_00436a9f
00436a93  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436a99  50                        PUSH EAX
00436a9a  e89155fdff                CALL FUN_0040c030  ; FUN_0040c030
LAB_00436a9f:
00436a9f  c70534d0440001000000      MOV dword ptr [DAT_0044d034],0x1  ; DAT_0044d034
00436aa9  c705bc0b450000000000      MOV dword ptr [DAT_00450bbc],0x0  ; DAT_00450bbc
00436ab3  be14000000                MOV ESI,0x14
00436ab8  8dbbe4010000              LEA EDI,[EBX + 0x1e4]
00436abe  8bff                      MOV EDI,EDI
LAB_00436ac0:
00436ac0  807c1e0400                CMP byte ptr [ESI + EBX*0x1 + 0x4],0x0
00436ac5  8d6b04                    LEA EBP,[EBX + 0x4]
00436ac8  7507                      JNZ LAB_00436ad1
00436aca  8b0f                      MOV ECX,dword ptr [EDI]
00436acc  e8fff6fcff                CALL FUN_004061d0  ; FUN_004061d0
LAB_00436ad1:
00436ad1  83c601                    ADD ESI,0x1
00436ad4  83c704                    ADD EDI,0x4
00436ad7  81fe90010000              CMP ESI,0x190
00436add  7ce1                      JL LAB_00436ac0
00436adf  8bcb                      MOV ECX,EBX
00436ae1  e88ab1ffff                CALL FUN_00431c70  ; FUN_00431c70
00436ae6  8d8394010000              LEA EAX,[EBX + 0x194]
00436aec  50                        PUSH EAX
00436aed  8b442430                  MOV EAX,dword ptr [ESP + local_9dc]
00436af1  8b08                      MOV ECX,dword ptr [EAX]
00436af3  55                        PUSH EBP
00436af4  51                        PUSH ECX
00436af5  e8c6670000                CALL FUN_0043d2c0  ; FUN_0043d2c0
00436afa  83c40c                    ADD ESP,0xc
LAB_00436afd:
00436afd  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f8]
00436b01  813f80000000              CMP dword ptr [EDI],0x80
00436b07  0f8551030000              JNZ LAB_00436e5e
00436b0d  bed4124500                MOV ESI,DAT_004512d4  ; DAT_004512d4
00436b12  8d8b98010000              LEA ECX,[EBX + 0x198]
00436b18  bf07000000                MOV EDI,0x7
00436b1d  8d4900                    LEA ECX,[ECX]
LAB_00436b20:
00436b20  837efcff                  CMP dword ptr [ESI + -0x4],-0x1  ; DAT_004512d0, DAT_004512e4
00436b24  7e70                      JLE LAB_00436b96
00436b26  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
00436b29  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00436b30  7f18                      JG LAB_00436b4a
00436b32  8bfa                      MOV EDI,EDX
00436b34  8b8700030000              MOV EAX,dword ptr [EDI + 0x300]
00436b3a  99                        CDQ
00436b3b  2bc2                      SUB EAX,EDX
00436b3d  d1f8                      SAR EAX,0x1
00436b3f  898700030000              MOV dword ptr [EDI + 0x300],EAX
00436b45  bf07000000                MOV EDI,0x7
LAB_00436b4a:
00436b4a  8b46fc                    MOV EAX,dword ptr [ESI + -0x4]  ; DAT_004512d0, DAT_004512e4
00436b4d  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
00436b50  8b9200030000              MOV EDX,dword ptr [EDX + 0x300]
00436b56  03c0                      ADD EAX,EAX
00436b58  03c0                      ADD EAX,EAX
00436b5a  899080d04400              MOV dword ptr [EAX + DAT_0044d080],EDX  ; DAT_0044d080
00436b60  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
00436b63  8b923c030000              MOV EDX,dword ptr [EDX + 0x33c]
00436b69  8990a0d04400              MOV dword ptr [EAX + DAT_0044d0a0],EDX  ; DAT_0044d0a0
00436b6f  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
00436b72  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00436b78  3b15f80b4500              CMP EDX,dword ptr [DAT_00450bf8]  ; DAT_00450bf8
00436b7e  7516                      JNZ LAB_00436b96
00436b80  83808413450001            ADD dword ptr [EAX + DAT_00451384],0x1  ; DAT_00451384
00436b87  83b88413450006            CMP dword ptr [EAX + DAT_00451384],0x6  ; DAT_00451384
00436b8e  7506                      JNZ LAB_00436b96
00436b90  89b884134500              MOV dword ptr [EAX + DAT_00451384],EDI  ; DAT_00451384
LAB_00436b96:
00436b96  833eff                    CMP dword ptr [ESI],-0x1  ; DAT_004512d4, DAT_004512e8
00436b99  7e6b                      JLE LAB_00436c06
00436b9b  8b01                      MOV EAX,dword ptr [ECX]
00436b9d  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00436ba4  7f18                      JG LAB_00436bbe
00436ba6  8bf8                      MOV EDI,EAX
00436ba8  8b8700030000              MOV EAX,dword ptr [EDI + 0x300]
00436bae  99                        CDQ
00436baf  2bc2                      SUB EAX,EDX
00436bb1  d1f8                      SAR EAX,0x1
00436bb3  898700030000              MOV dword ptr [EDI + 0x300],EAX
00436bb9  bf07000000                MOV EDI,0x7
LAB_00436bbe:
00436bbe  8b06                      MOV EAX,dword ptr [ESI]  ; DAT_004512d4, DAT_004512e8
00436bc0  8b11                      MOV EDX,dword ptr [ECX]
00436bc2  8b9200030000              MOV EDX,dword ptr [EDX + 0x300]
00436bc8  03c0                      ADD EAX,EAX
00436bca  03c0                      ADD EAX,EAX
00436bcc  899080d04400              MOV dword ptr [EAX + DAT_0044d080],EDX  ; DAT_0044d080
00436bd2  8b11                      MOV EDX,dword ptr [ECX]
00436bd4  8b923c030000              MOV EDX,dword ptr [EDX + 0x33c]
00436bda  8990a0d04400              MOV dword ptr [EAX + DAT_0044d0a0],EDX  ; DAT_0044d0a0
00436be0  8b11                      MOV EDX,dword ptr [ECX]
00436be2  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00436be8  3b15f80b4500              CMP EDX,dword ptr [DAT_00450bf8]  ; DAT_00450bf8
00436bee  7516                      JNZ LAB_00436c06
00436bf0  83808413450001            ADD dword ptr [EAX + DAT_00451384],0x1  ; DAT_00451384
00436bf7  83b88413450006            CMP dword ptr [EAX + DAT_00451384],0x6  ; DAT_00451384
00436bfe  7506                      JNZ LAB_00436c06
00436c00  89b884134500              MOV dword ptr [EAX + DAT_00451384],EDI  ; DAT_00451384
LAB_00436c06:
00436c06  837e04ff                  CMP dword ptr [ESI + 0x4],-0x1  ; DAT_004512d8, DAT_004512ec
00436c0a  7e70                      JLE LAB_00436c7c
00436c0c  8b4104                    MOV EAX,dword ptr [ECX + 0x4]
00436c0f  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00436c16  7f18                      JG LAB_00436c30
00436c18  8bf8                      MOV EDI,EAX
00436c1a  8b8700030000              MOV EAX,dword ptr [EDI + 0x300]
00436c20  99                        CDQ
00436c21  2bc2                      SUB EAX,EDX
00436c23  d1f8                      SAR EAX,0x1
00436c25  898700030000              MOV dword ptr [EDI + 0x300],EAX
00436c2b  bf07000000                MOV EDI,0x7
LAB_00436c30:
00436c30  8b4604                    MOV EAX,dword ptr [ESI + 0x4]  ; DAT_004512d8
00436c33  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
00436c36  8b9200030000              MOV EDX,dword ptr [EDX + 0x300]
00436c3c  03c0                      ADD EAX,EAX
00436c3e  03c0                      ADD EAX,EAX
00436c40  899080d04400              MOV dword ptr [EAX + DAT_0044d080],EDX  ; DAT_0044d080
00436c46  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
00436c49  8b923c030000              MOV EDX,dword ptr [EDX + 0x33c]
00436c4f  8990a0d04400              MOV dword ptr [EAX + DAT_0044d0a0],EDX  ; DAT_0044d0a0
00436c55  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
00436c58  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00436c5e  3b15f80b4500              CMP EDX,dword ptr [DAT_00450bf8]  ; DAT_00450bf8
00436c64  7516                      JNZ LAB_00436c7c
00436c66  83808413450001            ADD dword ptr [EAX + DAT_00451384],0x1  ; DAT_00451384
00436c6d  83b88413450006            CMP dword ptr [EAX + DAT_00451384],0x6  ; DAT_00451384
00436c74  7506                      JNZ LAB_00436c7c
00436c76  89b884134500              MOV dword ptr [EAX + DAT_00451384],EDI  ; DAT_00451384
LAB_00436c7c:
00436c7c  837e08ff                  CMP dword ptr [ESI + 0x8],-0x1  ; DAT_004512dc, DAT_004512f0
00436c80  7e70                      JLE LAB_00436cf2
00436c82  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
00436c85  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00436c8c  7f18                      JG LAB_00436ca6
00436c8e  8bf8                      MOV EDI,EAX
00436c90  8b8700030000              MOV EAX,dword ptr [EDI + 0x300]
00436c96  99                        CDQ
00436c97  2bc2                      SUB EAX,EDX
00436c99  d1f8                      SAR EAX,0x1
00436c9b  898700030000              MOV dword ptr [EDI + 0x300],EAX
00436ca1  bf07000000                MOV EDI,0x7
LAB_00436ca6:
00436ca6  8b4608                    MOV EAX,dword ptr [ESI + 0x8]  ; DAT_004512dc
00436ca9  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00436cac  8b9200030000              MOV EDX,dword ptr [EDX + 0x300]
00436cb2  03c0                      ADD EAX,EAX
00436cb4  03c0                      ADD EAX,EAX
00436cb6  899080d04400              MOV dword ptr [EAX + DAT_0044d080],EDX  ; DAT_0044d080
00436cbc  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00436cbf  8b923c030000              MOV EDX,dword ptr [EDX + 0x33c]
00436cc5  8990a0d04400              MOV dword ptr [EAX + DAT_0044d0a0],EDX  ; DAT_0044d0a0
00436ccb  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00436cce  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00436cd4  3b15f80b4500              CMP EDX,dword ptr [DAT_00450bf8]  ; DAT_00450bf8
00436cda  7516                      JNZ LAB_00436cf2
00436cdc  83808413450001            ADD dword ptr [EAX + DAT_00451384],0x1  ; DAT_00451384
00436ce3  83b88413450006            CMP dword ptr [EAX + DAT_00451384],0x6  ; DAT_00451384
00436cea  7506                      JNZ LAB_00436cf2
00436cec  89b884134500              MOV dword ptr [EAX + DAT_00451384],EDI  ; DAT_00451384
LAB_00436cf2:
00436cf2  837e0cff                  CMP dword ptr [ESI + 0xc],-0x1  ; DAT_004512e0, DAT_004512f4
00436cf6  7e70                      JLE LAB_00436d68
00436cf8  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
00436cfb  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00436d02  7f18                      JG LAB_00436d1c
00436d04  8bf8                      MOV EDI,EAX
00436d06  8b8700030000              MOV EAX,dword ptr [EDI + 0x300]
00436d0c  99                        CDQ
00436d0d  2bc2                      SUB EAX,EDX
00436d0f  d1f8                      SAR EAX,0x1
00436d11  898700030000              MOV dword ptr [EDI + 0x300],EAX
00436d17  bf07000000                MOV EDI,0x7
LAB_00436d1c:
00436d1c  8b460c                    MOV EAX,dword ptr [ESI + 0xc]  ; DAT_004512e0
00436d1f  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
00436d22  8b9200030000              MOV EDX,dword ptr [EDX + 0x300]
00436d28  03c0                      ADD EAX,EAX
00436d2a  03c0                      ADD EAX,EAX
00436d2c  899080d04400              MOV dword ptr [EAX + DAT_0044d080],EDX  ; DAT_0044d080
00436d32  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
00436d35  8b923c030000              MOV EDX,dword ptr [EDX + 0x33c]
00436d3b  8990a0d04400              MOV dword ptr [EAX + DAT_0044d0a0],EDX  ; DAT_0044d0a0
00436d41  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
00436d44  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00436d4a  3b15f80b4500              CMP EDX,dword ptr [DAT_00450bf8]  ; DAT_00450bf8
00436d50  7516                      JNZ LAB_00436d68
00436d52  83808413450001            ADD dword ptr [EAX + DAT_00451384],0x1  ; DAT_00451384
00436d59  83b88413450006            CMP dword ptr [EAX + DAT_00451384],0x6  ; DAT_00451384
00436d60  7506                      JNZ LAB_00436d68
00436d62  89b884134500              MOV dword ptr [EAX + DAT_00451384],EDI  ; DAT_00451384
LAB_00436d68:
00436d68  83c614                    ADD ESI,0x14
00436d6b  83c114                    ADD ECX,0x14
00436d6e  81fe24134500              CMP ESI,DAT_00451324  ; DAT_00451324
00436d74  0f8ca6fdffff              JL LAB_00436b20
00436d7a  833df80b4500ff            CMP dword ptr [DAT_00450bf8],-0x1  ; DAT_00450bf8
00436d81  7557                      JNZ LAB_00436dda
00436d83  6a02                      PUSH 0x2
00436d85  680c010000                PUSH 0x10c
00436d8a  e8e103feff                CALL FUN_00417170  ; FUN_00417170
00436d8f  03c0                      ADD EAX,EAX
00436d91  8b0c85ec134500            MOV ECX,dword ptr [EAX*0x4 + DAT_004513ec]  ; DAT_004513ec
00436d98  8b0485f0134500            MOV EAX,dword ptr [EAX*0x4 + DAT_004513f0]  ; DAT_004513f0
00436d9f  ba01000000                MOV EDX,0x1
00436da4  01148d84134500            ADD dword ptr [ECX*0x4 + DAT_00451384],EDX  ; DAT_00451384
00436dab  01148584134500            ADD dword ptr [EAX*0x4 + DAT_00451384],EDX  ; DAT_00451384
00436db2  ba06000000                MOV EDX,0x6
00436db7  83c408                    ADD ESP,0x8
00436dba  39148d84134500            CMP dword ptr [ECX*0x4 + DAT_00451384],EDX  ; DAT_00451384
00436dc1  7507                      JNZ LAB_00436dca
00436dc3  893c8d84134500            MOV dword ptr [ECX*0x4 + DAT_00451384],EDI  ; DAT_00451384
LAB_00436dca:
00436dca  39148584134500            CMP dword ptr [EAX*0x4 + DAT_00451384],EDX  ; DAT_00451384
00436dd1  7507                      JNZ LAB_00436dda
00436dd3  893c8584134500            MOV dword ptr [EAX*0x4 + DAT_00451384],EDI  ; DAT_00451384
LAB_00436dda:
00436dda  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f8]
00436dde  6890010000                PUSH 0x190
00436de3  8d4304                    LEA EAX,[EBX + 0x4]
00436de6  6a00                      PUSH 0x0
00436de8  50                        PUSH EAX
00436de9  c7077e000000              MOV dword ptr [EDI],0x7e
00436def  e8ace20000                CALL memset  ; memset
00436df4  83c40c                    ADD ESP,0xc
00436df7  83c8ff                    OR EAX,0xffffffff
00436dfa  a3d0124500                MOV [DAT_004512d0],EAX  ; DAT_004512d0
00436dff  a3d4124500                MOV [DAT_004512d4],EAX  ; DAT_004512d4
00436e04  a3d8124500                MOV [DAT_004512d8],EAX  ; DAT_004512d8
00436e09  a3dc124500                MOV [DAT_004512dc],EAX  ; DAT_004512dc
00436e0e  a3e0124500                MOV [DAT_004512e0],EAX  ; DAT_004512e0
00436e13  a3e4124500                MOV [DAT_004512e4],EAX  ; DAT_004512e4
00436e18  a3e8124500                MOV [DAT_004512e8],EAX  ; DAT_004512e8
00436e1d  a3ec124500                MOV [DAT_004512ec],EAX  ; DAT_004512ec
00436e22  a3f0124500                MOV [DAT_004512f0],EAX  ; DAT_004512f0
00436e27  a3f4124500                MOV [DAT_004512f4],EAX  ; DAT_004512f4
00436e2c  a3f8124500                MOV [DAT_004512f8],EAX  ; DAT_004512f8
00436e31  a3fc124500                MOV [DAT_004512fc],EAX  ; DAT_004512fc
00436e36  a300134500                MOV [DAT_00451300],EAX  ; DAT_00451300
00436e3b  a304134500                MOV [DAT_00451304],EAX  ; DAT_00451304
00436e40  a308134500                MOV [DAT_00451308],EAX  ; DAT_00451308
00436e45  a30c134500                MOV [DAT_0045130c],EAX  ; DAT_0045130c
00436e4a  a310134500                MOV [DAT_00451310],EAX  ; DAT_00451310
00436e4f  a314134500                MOV [DAT_00451314],EAX  ; DAT_00451314
00436e54  a318134500                MOV [DAT_00451318],EAX  ; DAT_00451318
00436e59  a31c134500                MOV [DAT_0045131c],EAX  ; DAT_0045131c
LAB_00436e5e:
00436e5e  813f81000000              CMP dword ptr [EDI],0x81
00436e64  0f8533010000              JNZ LAB_00436f9d
00436e6a  a104144500                MOV EAX,[DAT_00451404]  ; DAT_00451404
00436e6f  83f832                    CMP EAX,0x32
00436e72  7d08                      JGE LAB_00436e7c
00436e74  83c001                    ADD EAX,0x1
00436e77  a304144500                MOV [DAT_00451404],EAX  ; DAT_00451404
LAB_00436e7c:
00436e7c  83f814                    CMP EAX,0x14
00436e7f  0f8e18010000              JLE LAB_00436f9d
00436e85  83f815                    CMP EAX,0x15
00436e88  7511                      JNZ LAB_00436e9b
00436e8a  e871b2fcff                CALL FUN_00402100  ; FUN_00402100
00436e8f  6a00                      PUSH 0x0
00436e91  b918564500                MOV ECX,DAT_00455618  ; DAT_00455618
00436e96  e895abfcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00436e9b:
00436e9b  8b742418                  MOV ESI,dword ptr [ESP + local_9f0]
00436e9f  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436ea5  56                        PUSH ESI
00436ea6  6a00                      PUSH 0x0
00436ea8  6a00                      PUSH 0x0
00436eaa  6a0a                      PUSH 0xa
00436eac  6a0a                      PUSH 0xa
00436eae  6a0a                      PUSH 0xa
00436eb0  e85b810000                CALL FUN_0043f010  ; FUN_0043f010
00436eb5  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436ebb  56                        PUSH ESI
00436ebc  6a00                      PUSH 0x0
00436ebe  6a00                      PUSH 0x0
00436ec0  6a15                      PUSH 0x15
00436ec2  6a16                      PUSH 0x16
00436ec4  6a6d                      PUSH 0x6d
00436ec6  e845810000                CALL FUN_0043f010  ; FUN_0043f010
00436ecb  a100144500                MOV EAX,[DAT_00451400]  ; DAT_00451400
00436ed0  8b0c8500d14400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d100]  ; DAT_0044d100
00436ed7  56                        PUSH ESI
00436ed8  6a00                      PUSH 0x0
00436eda  6a00                      PUSH 0x0
00436edc  83c10a                    ADD ECX,0xa
00436edf  51                        PUSH ECX
00436ee0  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436ee6  6a18                      PUSH 0x18
00436ee8  68a9000000                PUSH 0xa9
00436eed  e81e810000                CALL FUN_0043f010  ; FUN_0043f010
00436ef2  8b1500144500              MOV EDX,dword ptr [DAT_00451400]  ; DAT_00451400
00436ef8  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00436eff  8b0c85c0d04400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00436f06  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00436f0c  8b048a                    MOV EAX,dword ptr [EDX + ECX*0x4]
00436f0f  8b88fc060000              MOV ECX,dword ptr [EAX + 0x6fc]
00436f15  56                        PUSH ESI
00436f16  6a00                      PUSH 0x0
00436f18  6a00                      PUSH 0x0
00436f1a  6aff                      PUSH -0x1
00436f1c  6a31                      PUSH 0x31
00436f1e  6a1e                      PUSH 0x1e
00436f20  e8eb800000                CALL FUN_0043f010  ; FUN_0043f010
00436f25  8b0d00144500              MOV ECX,dword ptr [DAT_00451400]  ; DAT_00451400
00436f2b  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00436f32  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00436f38  8b0495c4d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0c4]  ; DAT_0044d0c4
00436f3f  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00436f42  8b8afc060000              MOV ECX,dword ptr [EDX + 0x6fc]
00436f48  56                        PUSH ESI
00436f49  6a00                      PUSH 0x0
00436f4b  6a00                      PUSH 0x0
00436f4d  6aff                      PUSH -0x1
00436f4f  6a31                      PUSH 0x31
00436f51  6896000000                PUSH 0x96
00436f56  e8b5800000                CALL FUN_0043f010  ; FUN_0043f010
00436f5b  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00436f61  56                        PUSH ESI
00436f62  6a00                      PUSH 0x0
00436f64  6a00                      PUSH 0x0
00436f66  6a13                      PUSH 0x13
00436f68  68af000000                PUSH 0xaf
00436f6d  6a17                      PUSH 0x17
00436f6f  e89c800000                CALL FUN_0043f010  ; FUN_0043f010
00436f74  833db413450000            CMP dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
00436f7b  7420                      JZ LAB_00436f9d
00436f7d  833d0414450032            CMP dword ptr [DAT_00451404],0x32  ; DAT_00451404
00436f84  7517                      JNZ LAB_00436f9d
00436f86  8bcb                      MOV ECX,EBX
00436f88  c7070a000000              MOV dword ptr [EDI],0xa
00436f8e  e8ddacffff                CALL FUN_00431c70  ; FUN_00431c70
00436f93  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
LAB_00436f9d:
00436f9d  8b8c24040a0000            MOV ECX,dword ptr [ESP + local_4]
00436fa4  5f                        POP EDI
00436fa5  5e                        POP ESI
00436fa6  5d                        POP EBP
00436fa7  5b                        POP EBX
00436fa8  33cc                      XOR ECX,ESP
00436faa  e803e10000                CALL __security_check_cookie  ; __security_check_cookie
00436faf  81c4f8090000              ADD ESP,0x9f8
00436fb5  c20c00                    RET 0xc
