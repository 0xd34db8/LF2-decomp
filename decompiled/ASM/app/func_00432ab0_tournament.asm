; Function: tournament (FUN_00432ab0)
; Entry: 0x00432ab0
; Size: 8140 bytes

FUN_00432ab0:
00432ab0  81ecf4090000              SUB ESP,0x9f4
00432ab6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00432abb  33c4                      XOR EAX,ESP
00432abd  898424f0090000            MOV dword ptr [ESP + local_4],EAX
00432ac4  8b8424f8090000            MOV EAX,dword ptr [ESP + Stack[0x4]]
00432acb  8b9424000a0000            MOV EDX,dword ptr [ESP + Stack[0xc]]
00432ad2  53                        PUSH EBX
00432ad3  55                        PUSH EBP
00432ad4  56                        PUSH ESI
00432ad5  8bb424080a0000            MOV ESI,dword ptr [ESP + Stack[0x8]]
00432adc  57                        PUSH EDI
00432add  894c2414                  MOV dword ptr [ESP + local_9f0],ECX
00432ae1  89442418                  MOV dword ptr [ESP + local_9ec],EAX
00432ae5  89742410                  MOV dword ptr [ESP + local_9f4],ESI
00432ae9  89542428                  MOV dword ptr [ESP + local_9dc],EDX
00432aed  e87ef0ffff                CALL FUN_00431b70  ; FUN_00431b70
00432af2  33c0                      XOR EAX,EAX
00432af4  83caff                    OR EDX,0xffffffff
00432af7  833e14                    CMP dword ptr [ESI],0x14
00432afa  8d4801                    LEA ECX,[EAX + 0x1]
00432afd  0f85df000000              JNZ LAB_00432be2
00432b03  c70615000000              MOV dword ptr [ESI],0x15
00432b09  a3e8134500                MOV [DAT_004513e8],EAX  ; DAT_004513e8
00432b0e  a3e4134500                MOV [DAT_004513e4],EAX  ; DAT_004513e4
00432b13  890d44134500              MOV dword ptr [DAT_00451344],ECX  ; DAT_00451344
00432b19  8915c0d04400              MOV dword ptr [DAT_0044d0c0],EDX  ; DAT_0044d0c0
00432b1f  a364134500                MOV [DAT_00451364],EAX  ; DAT_00451364
00432b24  a3e0d04400                MOV [DAT_0044d0e0],EAX  ; DAT_0044d0e0
00432b29  890d48134500              MOV dword ptr [DAT_00451348],ECX  ; DAT_00451348
00432b2f  8915c4d04400              MOV dword ptr [DAT_0044d0c4],EDX  ; DAT_0044d0c4
00432b35  a368134500                MOV [DAT_00451368],EAX  ; DAT_00451368
00432b3a  890de4d04400              MOV dword ptr [DAT_0044d0e4],ECX  ; DAT_0044d0e4
00432b40  890d4c134500              MOV dword ptr [DAT_0045134c],ECX  ; DAT_0045134c
00432b46  8915c8d04400              MOV dword ptr [DAT_0044d0c8],EDX  ; DAT_0044d0c8
00432b4c  a36c134500                MOV [DAT_0045136c],EAX  ; DAT_0045136c
00432b51  c705e8d0440002000000      MOV dword ptr [DAT_0044d0e8],0x2  ; DAT_0044d0e8
00432b5b  890d50134500              MOV dword ptr [DAT_00451350],ECX  ; DAT_00451350
00432b61  8915ccd04400              MOV dword ptr [DAT_0044d0cc],EDX  ; DAT_0044d0cc
00432b67  a370134500                MOV [DAT_00451370],EAX  ; DAT_00451370
00432b6c  c705ecd0440003000000      MOV dword ptr [DAT_0044d0ec],0x3  ; DAT_0044d0ec
00432b76  890d54134500              MOV dword ptr [DAT_00451354],ECX  ; DAT_00451354
00432b7c  8915d0d04400              MOV dword ptr [DAT_0044d0d0],EDX  ; DAT_0044d0d0
00432b82  a374134500                MOV [DAT_00451374],EAX  ; DAT_00451374
00432b87  c705f0d0440004000000      MOV dword ptr [DAT_0044d0f0],0x4  ; DAT_0044d0f0
00432b91  890d58134500              MOV dword ptr [DAT_00451358],ECX  ; DAT_00451358
00432b97  8915d4d04400              MOV dword ptr [DAT_0044d0d4],EDX  ; DAT_0044d0d4
00432b9d  a378134500                MOV [DAT_00451378],EAX  ; DAT_00451378
00432ba2  c705f4d0440005000000      MOV dword ptr [DAT_0044d0f4],0x5  ; DAT_0044d0f4
00432bac  890d5c134500              MOV dword ptr [DAT_0045135c],ECX  ; DAT_0045135c
00432bb2  8915d8d04400              MOV dword ptr [DAT_0044d0d8],EDX  ; DAT_0044d0d8
00432bb8  a37c134500                MOV [DAT_0045137c],EAX  ; DAT_0045137c
00432bbd  c705f8d0440006000000      MOV dword ptr [DAT_0044d0f8],0x6  ; DAT_0044d0f8
00432bc7  890d60134500              MOV dword ptr [DAT_00451360],ECX  ; DAT_00451360
00432bcd  8915dcd04400              MOV dword ptr [DAT_0044d0dc],EDX  ; DAT_0044d0dc
00432bd3  a380134500                MOV [DAT_00451380],EAX  ; DAT_00451380
00432bd8  c705fcd0440007000000      MOV dword ptr [DAT_0044d0fc],0x7  ; DAT_0044d0fc
LAB_00432be2:
00432be2  8b0e                      MOV ECX,dword ptr [ESI]
00432be4  83f915                    CMP ECX,0x15
00432be7  0f8c24070000              JL LAB_00433311
00432bed  a1e0134500                MOV EAX,[DAT_004513e0]  ; DAT_004513e0
00432bf2  83c001                    ADD EAX,0x1
00432bf5  99                        CDQ
00432bf6  be1e000000                MOV ESI,0x1e
00432bfb  f7fe                      IDIV ESI
00432bfd  33db                      XOR EBX,EBX
00432bff  83f917                    CMP ECX,0x17
00432c02  8915e0134500              MOV dword ptr [DAT_004513e0],EDX  ; DAT_004513e0
00432c08  7f44                      JG LAB_00432c4e
00432c0a  8b442418                  MOV EAX,dword ptr [ESP + local_9ec]
00432c0e  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00432c14  50                        PUSH EAX
00432c15  53                        PUSH EBX
00432c16  53                        PUSH EBX
00432c17  53                        PUSH EBX
00432c18  6a6a                      PUSH 0x6a
00432c1a  6a1b                      PUSH 0x1b
00432c1c  c74424381b000000          MOV dword ptr [ESP + local_9e4],0x1b
00432c24  c744243c6a000000          MOV dword ptr [ESP + local_9e0],0x6a
00432c2c  e8dfc30000                CALL FUN_0043f010  ; FUN_0043f010
00432c31  689a4d3200                PUSH 0x324d9a
00432c36  6a29                      PUSH 0x29
00432c38  6883000000                PUSH 0x83
00432c3d  6880010000                PUSH 0x180
00432c42  6a2f                      PUSH 0x2f
00432c44  e81725feff                CALL FUN_00415160  ; FUN_00415160
00432c49  83c414                    ADD ESP,0x14
00432c4c  eb28                      JMP LAB_00432c76
LAB_00432c4e:
00432c4e  8b4c2418                  MOV ECX,dword ptr [ESP + local_9ec]
00432c52  51                        PUSH ECX
00432c53  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00432c59  53                        PUSH EBX
00432c5a  53                        PUSH EBX
00432c5b  6a09                      PUSH 0x9
00432c5d  6a7e                      PUSH 0x7e
00432c5f  6a77                      PUSH 0x77
00432c61  c7442438cdffffff          MOV dword ptr [ESP + local_9e4],0xffffffcd
00432c69  c744243c7e000000          MOV dword ptr [ESP + local_9e0],0x7e
00432c71  e89ac30000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00432c76:
00432c76  8b35e8134500              MOV ESI,dword ptr [DAT_004513e8]  ; DAT_004513e8
00432c7c  83fe08                    CMP ESI,0x8
00432c7f  0f8d4d040000              JGE LAB_004330d2
00432c85  391de4134500              CMP dword ptr [DAT_004513e4],EBX  ; DAT_004513e4
00432c8b  0f85e3010000              JNZ LAB_00432e74
00432c91  391da4134500              CMP dword ptr [DAT_004513a4],EBX  ; DAT_004513a4
00432c97  7416                      JZ LAB_00432caf
00432c99  c704b5c0d04400ffffffff    MOV dword ptr [ESI*0x4 + DAT_0044d0c0],0xffffffff  ; DAT_0044d0c0
00432ca4  c704b54413450001000000    MOV dword ptr [ESI*0x4 + DAT_00451344],0x1  ; DAT_00451344
LAB_00432caf:
00432caf  391db0134500              CMP dword ptr [DAT_004513b0],EBX  ; DAT_004513b0
00432cb5  8b3d28844500              MOV EDI,dword ptr [DAT_00458428]  ; DAT_00458428
00432cbb  8b6c2414                  MOV EBP,dword ptr [ESP + local_9f0]
00432cbf  0f8491000000              JZ LAB_00432d56
00432cc5  8304b5c0d0440001          ADD dword ptr [ESI*0x4 + DAT_0044d0c0],0x1  ; DAT_0044d0c0
00432ccd  8b0cb5c0d04400            MOV ECX,dword ptr [ESI*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00432cd4  891cb544134500            MOV dword ptr [ESI*0x4 + DAT_00451344],EBX  ; DAT_00451344
00432cdb  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
00432ce1  3b888023d804              CMP ECX,dword ptr [EAX + 0x4d82380]
00432ce7  7d57                      JGE LAB_00432d40
00432ce9  8da42400000000            LEA ESP,[ESP]
LAB_00432cf0:
00432cf0  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
00432cf3  3998f8060000              CMP dword ptr [EAX + 0x6f8],EBX
00432cf9  7526                      JNZ LAB_00432d21
00432cfb  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
00432d01  b867666666                MOV EAX,0x66666667
00432d06  f7ea                      IMUL EDX
00432d08  c1fa02                    SAR EDX,0x2
00432d0b  8bc2                      MOV EAX,EDX
00432d0d  c1e81f                    SHR EAX,0x1f
00432d10  03c2                      ADD EAX,EDX
00432d12  83f805                    CMP EAX,0x5
00432d15  7405                      JZ LAB_00432d1c
00432d17  83f803                    CMP EAX,0x3
00432d1a  753a                      JNZ LAB_00432d56
LAB_00432d1c:
00432d1c  83ff01                    CMP EDI,0x1
00432d1f  7435                      JZ LAB_00432d56
LAB_00432d21:
00432d21  83c101                    ADD ECX,0x1
00432d24  890cb5c0d04400            MOV dword ptr [ESI*0x4 + DAT_0044d0c0],ECX  ; DAT_0044d0c0
00432d2b  891cb544134500            MOV dword ptr [ESI*0x4 + DAT_00451344],EBX  ; DAT_00451344
00432d32  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
00432d38  3b888023d804              CMP ECX,dword ptr [EAX + 0x4d82380]
00432d3e  7cb0                      JL LAB_00432cf0
LAB_00432d40:
00432d40  c704b5c0d04400ffffffff    MOV dword ptr [ESI*0x4 + DAT_0044d0c0],0xffffffff  ; DAT_0044d0c0
00432d4b  c704b54413450001000000    MOV dword ptr [ESI*0x4 + DAT_00451344],0x1  ; DAT_00451344
LAB_00432d56:
00432d56  391dac134500              CMP dword ptr [DAT_004513ac],EBX  ; DAT_004513ac
00432d5c  0f8496000000              JZ LAB_00432df8
00432d62  8304b5c0d04400ff          ADD dword ptr [ESI*0x4 + DAT_0044d0c0],-0x1  ; DAT_0044d0c0
00432d6a  8b04b5c0d04400            MOV EAX,dword ptr [ESI*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00432d71  83f8ff                    CMP EAX,-0x1
00432d74  891cb544134500            MOV dword ptr [ESI*0x4 + DAT_00451344],EBX  ; DAT_00451344
00432d7b  7470                      JZ LAB_00432ded
LAB_00432d7d:
00432d7d  7d16                      JGE LAB_00432d95
00432d7f  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
00432d85  8b828023d804              MOV EAX,dword ptr [EDX + 0x4d82380]
00432d8b  83e801                    SUB EAX,0x1
00432d8e  8904b5c0d04400            MOV dword ptr [ESI*0x4 + DAT_0044d0c0],EAX  ; DAT_0044d0c0
LAB_00432d95:
00432d95  8b3cb5c0d04400            MOV EDI,dword ptr [ESI*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00432d9c  8b8dd4070000              MOV ECX,dword ptr [EBP + 0x7d4]
00432da2  8b04b9                    MOV EAX,dword ptr [ECX + EDI*0x4]
00432da5  3998f8060000              CMP dword ptr [EAX + 0x6f8],EBX
00432dab  752a                      JNZ LAB_00432dd7
00432dad  8b88f4060000              MOV ECX,dword ptr [EAX + 0x6f4]
00432db3  b867666666                MOV EAX,0x66666667
00432db8  f7e9                      IMUL ECX
00432dba  c1fa02                    SAR EDX,0x2
00432dbd  8bc2                      MOV EAX,EDX
00432dbf  c1e81f                    SHR EAX,0x1f
00432dc2  03c2                      ADD EAX,EDX
00432dc4  83f805                    CMP EAX,0x5
00432dc7  7405                      JZ LAB_00432dce
00432dc9  83f803                    CMP EAX,0x3
00432dcc  752a                      JNZ LAB_00432df8
LAB_00432dce:
00432dce  833d2884450001            CMP dword ptr [DAT_00458428],0x1  ; DAT_00458428
00432dd5  7421                      JZ LAB_00432df8
LAB_00432dd7:
00432dd7  8d47ff                    LEA EAX,[EDI + -0x1]
00432dda  83f8ff                    CMP EAX,-0x1
00432ddd  8904b5c0d04400            MOV dword ptr [ESI*0x4 + DAT_0044d0c0],EAX  ; DAT_0044d0c0
00432de4  891cb544134500            MOV dword ptr [ESI*0x4 + DAT_00451344],EBX  ; DAT_00451344
00432deb  7590                      JNZ LAB_00432d7d
LAB_00432ded:
00432ded  c704b54413450001000000    MOV dword ptr [ESI*0x4 + DAT_00451344],0x1  ; DAT_00451344
LAB_00432df8:
00432df8  391db4134500              CMP dword ptr [DAT_004513b4],EBX  ; DAT_004513b4
00432dfe  7423                      JZ LAB_00432e23
00432e00  53                        PUSH EBX
00432e01  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00432e06  891db4134500              MOV dword ptr [DAT_004513b4],EBX  ; DAT_004513b4
00432e0c  e81fecfcff                CALL FUN_00401a30  ; FUN_00401a30
00432e11  8b35e8134500              MOV ESI,dword ptr [DAT_004513e8]  ; DAT_004513e8
00432e17  c705e413450001000000      MOV dword ptr [DAT_004513e4],0x1  ; DAT_004513e4
00432e21  eb55                      JMP LAB_00432e78
LAB_00432e23:
00432e23  391db8134500              CMP dword ptr [DAT_004513b8],EBX  ; DAT_004513b8
00432e29  744d                      JZ LAB_00432e78
00432e2b  53                        PUSH EBX
00432e2c  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00432e31  891db8134500              MOV dword ptr [DAT_004513b8],EBX  ; DAT_004513b8
00432e37  e8f4ebfcff                CALL FUN_00401a30  ; FUN_00401a30
00432e3c  8b35e8134500              MOV ESI,dword ptr [DAT_004513e8]  ; DAT_004513e8
00432e42  3bf3                      CMP ESI,EBX
00432e44  7e15                      JLE LAB_00432e5b
00432e46  83ee01                    SUB ESI,0x1
00432e49  8935e8134500              MOV dword ptr [DAT_004513e8],ESI  ; DAT_004513e8
00432e4f  c705e413450001000000      MOV dword ptr [DAT_004513e4],0x1  ; DAT_004513e4
00432e59  eb1d                      JMP LAB_00432e78
LAB_00432e5b:
00432e5b  8b542410                  MOV EDX,dword ptr [ESP + local_9f4]
00432e5f  8bcd                      MOV ECX,EBP
00432e61  c7020a000000              MOV dword ptr [EDX],0xa
00432e67  e804eeffff                CALL FUN_00431c70  ; FUN_00431c70
00432e6c  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00432e72  eb04                      JMP LAB_00432e78
LAB_00432e74:
00432e74  8b6c2414                  MOV EBP,dword ptr [ESP + local_9f0]
LAB_00432e78:
00432e78  833de413450000            CMP dword ptr [DAT_004513e4],0x0  ; DAT_004513e4
00432e7f  bbff000000                MOV EBX,0xff
00432e84  895c241c                  MOV dword ptr [ESP + local_9e8],EBX
00432e88  752e                      JNZ LAB_00432eb8
00432e8a  8b0de0134500              MOV ECX,dword ptr [DAT_004513e0]  ; DAT_004513e0
00432e90  b8abaaaa2a                MOV EAX,0x2aaaaaab
00432e95  f7e9                      IMUL ECX
00432e97  8bc2                      MOV EAX,EDX
00432e99  c1e81f                    SHR EAX,0x1f
00432e9c  03c2                      ADD EAX,EDX
00432e9e  8d0440                    LEA EAX,[EAX + EAX*0x2]
00432ea1  03c0                      ADD EAX,EAX
00432ea3  2bc8                      SUB ECX,EAX
00432ea5  8bc1                      MOV EAX,ECX
00432ea7  c1e004                    SHL EAX,0x4
00432eaa  2bc1                      SUB EAX,ECX
00432eac  03c0                      ADD EAX,EAX
00432eae  8d5819                    LEA EBX,[EAX + 0x19]
00432eb1  83c046                    ADD EAX,0x46
00432eb4  8944241c                  MOV dword ptr [ESP + local_9e8],EAX
LAB_00432eb8:
00432eb8  8b34b5c0d04400            MOV ESI,dword ptr [ESI*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00432ebf  85f6                      TEST ESI,ESI
00432ec1  8b7c2424                  MOV EDI,dword ptr [ESP + local_9e0]
00432ec5  7d58                      JGE LAB_00432f1f
00432ec7  8b4c2418                  MOV ECX,dword ptr [ESP + local_9ec]
00432ecb  8b742420                  MOV ESI,dword ptr [ESP + local_9e4]
00432ecf  51                        PUSH ECX
00432ed0  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
00432ed6  33ed                      XOR EBP,EBP
00432ed8  55                        PUSH EBP
00432ed9  55                        PUSH EBP
00432eda  6aff                      PUSH -0x1
00432edc  8d5735                    LEA EDX,[EDI + 0x35]
00432edf  52                        PUSH EDX
00432ee0  8d4619                    LEA EAX,[ESI + 0x19]
00432ee3  50                        PUSH EAX
00432ee4  e827c10000                CALL FUN_0043f010  ; FUN_0043f010
00432ee9  0fb654241c                MOVZX EDX,byte ptr [ESP + local_9e8]
00432eee  81ca00ff0000              OR EDX,0xff00
00432ef4  8d8fce000000              LEA ECX,[EDI + 0xce]
00432efa  51                        PUSH ECX
00432efb  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00432f01  0fb6c3                    MOVZX EAX,BL
00432f04  c1e208                    SHL EDX,0x8
00432f07  83c63b                    ADD ESI,0x3b
00432f0a  56                        PUSH ESI
00432f0b  0bd0                      OR EDX,EAX
00432f0d  52                        PUSH EDX
00432f0e  55                        PUSH EBP
00432f0f  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
00432f14  51                        PUSH ECX
00432f15  e876e3fcff                CALL FUN_00401290  ; FUN_00401290
00432f1a  83c418                    ADD ESP,0x18
00432f1d  eb7e                      JMP LAB_00432f9d
LAB_00432f1f:
00432f1f  8b542418                  MOV EDX,dword ptr [ESP + local_9ec]
00432f23  8b4c2420                  MOV ECX,dword ptr [ESP + local_9e4]
00432f27  52                        PUSH EDX
00432f28  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
00432f2e  6a00                      PUSH 0x0
00432f30  6a00                      PUSH 0x0
00432f32  6aff                      PUSH -0x1
00432f34  8d4735                    LEA EAX,[EDI + 0x35]
00432f37  50                        PUSH EAX
00432f38  8b04b2                    MOV EAX,dword ptr [EDX + ESI*0x4]
00432f3b  83c119                    ADD ECX,0x19
00432f3e  51                        PUSH ECX
00432f3f  8b88fc060000              MOV ECX,dword ptr [EAX + 0x6fc]
00432f45  e8c6c00000                CALL FUN_0043f010  ; FUN_0043f010
00432f4a  0fb654241c                MOVZX EDX,byte ptr [ESP + local_9e8]
00432f4f  8b742420                  MOV ESI,dword ptr [ESP + local_9e4]
00432f53  81ca00ff0000              OR EDX,0xff00
00432f59  8d8fce000000              LEA ECX,[EDI + 0xce]
00432f5f  51                        PUSH ECX
00432f60  8b0de8134500              MOV ECX,dword ptr [DAT_004513e8]  ; DAT_004513e8
00432f66  c1e208                    SHL EDX,0x8
00432f69  0fb6c3                    MOVZX EAX,BL
00432f6c  0bd0                      OR EDX,EAX
00432f6e  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
00432f74  83c63b                    ADD ESI,0x3b
00432f77  56                        PUSH ESI
00432f78  52                        PUSH EDX
00432f79  8b148dc0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00432f80  8b0c90                    MOV ECX,dword ptr [EAX + EDX*0x4]
00432f83  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00432f89  6a00                      PUSH 0x0
00432f8b  81c124530200              ADD ECX,0x25324
00432f91  51                        PUSH ECX
00432f92  52                        PUSH EDX
00432f93  e8f8e2fcff                CALL FUN_00401290  ; FUN_00401290
00432f98  83c418                    ADD ESP,0x18
00432f9b  33ed                      XOR EBP,EBP
LAB_00432f9d:
00432f9d  8b15e4134500              MOV EDX,dword ptr [DAT_004513e4]  ; DAT_004513e4
00432fa3  83fa01                    CMP EDX,0x1
00432fa6  0f85a4000000              JNZ LAB_00433050
00432fac  392db0134500              CMP dword ptr [DAT_004513b0],EBP  ; DAT_004513b0
00432fb2  8b1de8134500              MOV EBX,dword ptr [DAT_004513e8]  ; DAT_004513e8
00432fb8  7508                      JNZ LAB_00432fc2
00432fba  392dac134500              CMP dword ptr [DAT_004513ac],EBP  ; DAT_004513ac
00432fc0  7413                      JZ LAB_00432fd5
LAB_00432fc2:
00432fc2  33c0                      XOR EAX,EAX
00432fc4  392c9d64134500            CMP dword ptr [EBX*0x4 + DAT_00451364],EBP  ; DAT_00451364
00432fcb  0f9ec0                    SETLE AL
00432fce  89049d64134500            MOV dword ptr [EBX*0x4 + DAT_00451364],EAX  ; DAT_00451364
LAB_00432fd5:
00432fd5  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00432fdb  7448                      JZ LAB_00433025
00432fdd  55                        PUSH EBP
00432fde  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00432fe3  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00432fe9  e842eafcff                CALL FUN_00401a30  ; FUN_00401a30
00432fee  8b35e8134500              MOV ESI,dword ptr [DAT_004513e8]  ; DAT_004513e8
00432ff4  83c601                    ADD ESI,0x1
00432ff7  83fe08                    CMP ESI,0x8
00432ffa  892de4134500              MOV dword ptr [DAT_004513e4],EBP  ; DAT_004513e4
00433000  8935e8134500              MOV dword ptr [DAT_004513e8],ESI  ; DAT_004513e8
00433006  0f85c6000000              JNZ LAB_004330d2
0043300c  8b4c2410                  MOV ECX,dword ptr [ESP + local_9f4]
00433010  c70116000000              MOV dword ptr [ECX],0x16
00433016  c705dc13450000000000      MOV dword ptr [DAT_004513dc],0x0  ; DAT_004513dc
00433020  e9ad000000                JMP LAB_004330d2
LAB_00433025:
00433025  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
0043302b  742b                      JZ LAB_00433058
0043302d  55                        PUSH EBP
0043302e  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00433033  892db8134500              MOV dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00433039  e8f2e9fcff                CALL FUN_00401a30  ; FUN_00401a30
0043303e  8b15e4134500              MOV EDX,dword ptr [DAT_004513e4]  ; DAT_004513e4
00433044  83ea01                    SUB EDX,0x1
00433047  8915e4134500              MOV dword ptr [DAT_004513e4],EDX  ; DAT_004513e4
0043304d  83fa01                    CMP EDX,0x1
LAB_00433050:
00433050  7c7a                      JL LAB_004330cc
00433052  8b1de8134500              MOV EBX,dword ptr [DAT_004513e8]  ; DAT_004513e8
LAB_00433058:
00433058  83fa01                    CMP EDX,0x1
0043305b  b8ff000000                MOV EAX,0xff
00433060  8bc8                      MOV ECX,EAX
00433062  752a                      JNZ LAB_0043308e
00433064  8b0de0134500              MOV ECX,dword ptr [DAT_004513e0]  ; DAT_004513e0
0043306a  b8abaaaa2a                MOV EAX,0x2aaaaaab
0043306f  f7e9                      IMUL ECX
00433071  8bc2                      MOV EAX,EDX
00433073  c1e81f                    SHR EAX,0x1f
00433076  03c2                      ADD EAX,EDX
00433078  8d1440                    LEA EDX,[EAX + EAX*0x2]
0043307b  03d2                      ADD EDX,EDX
0043307d  2bca                      SUB ECX,EDX
0043307f  8bc1                      MOV EAX,ECX
00433081  c1e004                    SHL EAX,0x4
00433084  2bc1                      SUB EAX,ECX
00433086  03c0                      ADD EAX,EAX
00433088  8d4819                    LEA ECX,[EAX + 0x19]
0043308b  83c046                    ADD EAX,0x46
LAB_0043308e:
0043308e  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00433094  0fb6c0                    MOVZX EAX,AL
00433097  0d00ff0000                OR EAX,0xff00
0043309c  81c7fd000000              ADD EDI,0xfd
004330a2  0fb6c9                    MOVZX ECX,CL
004330a5  57                        PUSH EDI
004330a6  c1e008                    SHL EAX,0x8
004330a9  56                        PUSH ESI
004330aa  0bc1                      OR EAX,ECX
004330ac  392c9d64134500            CMP dword ptr [EBX*0x4 + DAT_00451364],EBP  ; DAT_00451364
004330b3  50                        PUSH EAX
004330b4  55                        PUSH EBP
004330b5  7507                      JNZ LAB_004330be
004330b7  68909a4400                PUSH s_Computer_00449a90  ; s_Computer_00449a90, str="Computer"
004330bc  eb05                      JMP LAB_004330c3
LAB_004330be:
004330be  68149d4400                PUSH s_Human_00449d14  ; s_Human_00449d14, str=" Human"
LAB_004330c3:
004330c3  52                        PUSH EDX
004330c4  e8c7e1fcff                CALL FUN_00401290  ; FUN_00401290
004330c9  83c418                    ADD ESP,0x18
LAB_004330cc:
004330cc  8b35e8134500              MOV ESI,dword ptr [DAT_004513e8]  ; DAT_004513e8
LAB_004330d2:
004330d2  33c9                      XOR ECX,ECX
004330d4  33c0                      XOR EAX,EAX
004330d6  85f6                      TEST ESI,ESI
004330d8  890d40134500              MOV dword ptr [DAT_00451340],ECX  ; DAT_00451340
004330de  7e21                      JLE LAB_00433101
LAB_004330e0:
004330e0  833c856413450000          CMP dword ptr [EAX*0x4 + DAT_00451364],0x0  ; DAT_00451364, DAT_00451368
004330e8  7e0a                      JLE LAB_004330f4
004330ea  83c101                    ADD ECX,0x1
004330ed  890c8564134500            MOV dword ptr [EAX*0x4 + DAT_00451364],ECX  ; DAT_00451364, DAT_00451368
LAB_004330f4:
004330f4  83c001                    ADD EAX,0x1
004330f7  3bc6                      CMP EAX,ESI
004330f9  7ce5                      JL LAB_004330e0
004330fb  890d40134500              MOV dword ptr [DAT_00451340],ECX  ; DAT_00451340
LAB_00433101:
00433101  33ed                      XOR EBP,EBP
00433103  85f6                      TEST ESI,ESI
00433105  0f8e01010000              JLE LAB_0043320c
0043310b  8b7c2420                  MOV EDI,dword ptr [ESP + local_9e4]
0043310f  81c7d8000000              ADD EDI,0xd8
00433115  eb09                      JMP LAB_00433120
LAB_00433120:
00433120  8b34ade0d04400            MOV ESI,dword ptr [EBP*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0, DAT_0044d0e4
00433127  8b04b5c0d04400            MOV EAX,dword ptr [ESI*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0, DAT_0044d0c4
0043312e  85c0                      TEST EAX,EAX
00433130  bb4d000000                MOV EBX,0x4d
00433135  c744241ce6000000          MOV dword ptr [ESP + local_9e8],0xe6
0043313d  7c2d                      JL LAB_0043316c
0043313f  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00433145  8b542414                  MOV EDX,dword ptr [ESP + local_9f0]
00433149  51                        PUSH ECX
0043314a  8b4c2428                  MOV ECX,dword ptr [ESP + local_9e0]
0043314e  6a00                      PUSH 0x0
00433150  6a00                      PUSH 0x0
00433152  81c104010000              ADD ECX,0x104
00433158  6aff                      PUSH -0x1
0043315a  51                        PUSH ECX
0043315b  8b8ad4070000              MOV ECX,dword ptr [EDX + 0x7d4]
00433161  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00433164  8b8a28070000              MOV ECX,dword ptr [EDX + 0x728]
0043316a  eb1c                      JMP LAB_00433188
LAB_0043316c:
0043316c  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00433171  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433177  50                        PUSH EAX
00433178  8b442428                  MOV EAX,dword ptr [ESP + local_9e0]
0043317c  6a00                      PUSH 0x0
0043317e  6a00                      PUSH 0x0
00433180  6a01                      PUSH 0x1
00433182  0504010000                ADD EAX,0x104
00433187  50                        PUSH EAX
LAB_00433188:
00433188  57                        PUSH EDI
00433189  e882be0000                CALL FUN_0043f010  ; FUN_0043f010
0043318e  833cb56413450000          CMP dword ptr [ESI*0x4 + DAT_00451364],0x0  ; DAT_00451364
00433196  8d04b564134500            LEA EAX,[ESI*0x4 + DAT_00451364]  ; DAT_00451364
0043319d  7511                      JNZ LAB_004331b0
0043319f  bbc8000000                MOV EBX,0xc8
004331a4  c6051cd3440043            MOV byte ptr [DAT_0044d31c],0x43  ; DAT_0044d31c
004331ab  8d4bce                    LEA ECX,[EBX + -0x32]
004331ae  eb10                      JMP LAB_004331c0
LAB_004331b0:
004331b0  0fb608                    MOVZX ECX,byte ptr [EAX]  ; DAT_00451364
004331b3  80c130                    ADD CL,0x30
004331b6  880d1cd34400              MOV byte ptr [DAT_0044d31c],CL  ; DAT_0044d31c
004331bc  8a4c241c                  MOV CL,byte ptr [ESP + local_9e8]
LAB_004331c0:
004331c0  8b442424                  MOV EAX,dword ptr [ESP + local_9e0]
004331c4  0533010000                ADD EAX,0x133
004331c9  50                        PUSH EAX
004331ca  0fb6c1                    MOVZX EAX,CL
004331cd  0fb6cb                    MOVZX ECX,BL
004331d0  c1e010                    SHL EAX,0x10
004331d3  8d570d                    LEA EDX,[EDI + 0xd]
004331d6  52                        PUSH EDX
004331d7  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004331dd  0bc1                      OR EAX,ECX
004331df  0d00790000                OR EAX,0x7900
004331e4  50                        PUSH EAX
004331e5  682f478f00                PUSH 0x8f472f
004331ea  681cd34400                PUSH DAT_0044d31c  ; DAT_0044d31c
004331ef  52                        PUSH EDX
004331f0  e89be0fcff                CALL FUN_00401290  ; FUN_00401290
004331f5  8b35e8134500              MOV ESI,dword ptr [DAT_004513e8]  ; DAT_004513e8
004331fb  83c501                    ADD EBP,0x1
004331fe  83c418                    ADD ESP,0x18
00433201  83c73c                    ADD EDI,0x3c
00433204  3bee                      CMP EBP,ESI
00433206  0f8c14ffffff              JL LAB_00433120
LAB_0043320c:
0043320c  83fe08                    CMP ESI,0x8
0043320f  0f8dfc000000              JGE LAB_00433311
00433215  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043321b  8b04b5c0d04400            MOV EAX,dword ptr [ESI*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00433222  85c0                      TEST EAX,EAX
00433224  8b7c2424                  MOV EDI,dword ptr [ESP + local_9e0]
00433228  8b2cb5e0d04400            MOV EBP,dword ptr [ESI*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
0043322f  51                        PUSH ECX
00433230  6a00                      PUSH 0x0
00433232  bb4d000000                MOV EBX,0x4d
00433237  c7442424e6000000          MOV dword ptr [ESP + local_9e8],0xe6
0043323f  8d9704010000              LEA EDX,[EDI + 0x104]
00433245  6a00                      PUSH 0x0
00433247  7c2b                      JL LAB_00433274
00433249  8bce                      MOV ECX,ESI
0043324b  c1e104                    SHL ECX,0x4
0043324e  2bce                      SUB ECX,ESI
00433250  8b74242c                  MOV ESI,dword ptr [ESP + local_9e4]
00433254  6aff                      PUSH -0x1
00433256  52                        PUSH EDX
00433257  8d948ed8000000            LEA EDX,[ESI + ECX*0x4 + 0xd8]
0043325e  8b4c2428                  MOV ECX,dword ptr [ESP + local_9f0]
00433262  52                        PUSH EDX
00433263  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
00433269  8b0482                    MOV EAX,dword ptr [EDX + EAX*0x4]
0043326c  8b8828070000              MOV ECX,dword ptr [EAX + 0x728]
00433272  eb1c                      JMP LAB_00433290
LAB_00433274:
00433274  8bc6                      MOV EAX,ESI
00433276  c1e004                    SHL EAX,0x4
00433279  2bc6                      SUB EAX,ESI
0043327b  8b74242c                  MOV ESI,dword ptr [ESP + local_9e4]
0043327f  6a01                      PUSH 0x1
00433281  8d8c86d8000000            LEA ECX,[ESI + EAX*0x4 + 0xd8]
00433288  52                        PUSH EDX
00433289  51                        PUSH ECX
0043328a  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
LAB_00433290:
00433290  e87bbd0000                CALL FUN_0043f010  ; FUN_0043f010
00433295  833de413450001            CMP dword ptr [DAT_004513e4],0x1  ; DAT_004513e4
0043329c  7c73                      JL LAB_00433311
0043329e  833cad6413450000          CMP dword ptr [EBP*0x4 + DAT_00451364],0x0  ; DAT_00451364
004332a6  7511                      JNZ LAB_004332b9
004332a8  bbc8000000                MOV EBX,0xc8
004332ad  c6051cd3440043            MOV byte ptr [DAT_0044d31c],0x43  ; DAT_0044d31c
004332b4  8d4bce                    LEA ECX,[EBX + -0x32]
004332b7  eb13                      JMP LAB_004332cc
LAB_004332b9:
004332b9  8a1540134500              MOV DL,byte ptr [DAT_00451340]  ; DAT_00451340
004332bf  8a4c241c                  MOV CL,byte ptr [ESP + local_9e8]
004332c3  80c231                    ADD DL,0x31
004332c6  88151cd34400              MOV byte ptr [DAT_0044d31c],DL  ; DAT_0044d31c
LAB_004332cc:
004332cc  a1e8134500                MOV EAX,[DAT_004513e8]  ; DAT_004513e8
004332d1  8bd0                      MOV EDX,EAX
004332d3  c1e204                    SHL EDX,0x4
004332d6  2bd0                      SUB EDX,EAX
004332d8  0fb6c9                    MOVZX ECX,CL
004332db  8d8496e5000000            LEA EAX,[ESI + EDX*0x4 + 0xe5]
004332e2  0fb6d3                    MOVZX EDX,BL
004332e5  c1e110                    SHL ECX,0x10
004332e8  81c733010000              ADD EDI,0x133
004332ee  57                        PUSH EDI
004332ef  50                        PUSH EAX
004332f0  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004332f5  0bca                      OR ECX,EDX
004332f7  81c900790000              OR ECX,0x7900
004332fd  51                        PUSH ECX
004332fe  682f478f00                PUSH 0x8f472f
00433303  681cd34400                PUSH DAT_0044d31c  ; DAT_0044d31c
00433308  50                        PUSH EAX
00433309  e882dffcff                CALL FUN_00401290  ; FUN_00401290
0043330e  83c418                    ADD ESP,0x18
LAB_00433311:
00433311  8b742410                  MOV ESI,dword ptr [ESP + local_9f4]
00433315  8b5c2418                  MOV EBX,dword ptr [ESP + local_9ec]
00433319  33ed                      XOR EBP,EBP
0043331b  833e16                    CMP dword ptr [ESI],0x16
0043331e  0f8573010000              JNZ LAB_00433497
00433324  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0043332a  53                        PUSH EBX
0043332b  55                        PUSH EBP
0043332c  55                        PUSH EBP
0043332d  6a02                      PUSH 0x2
0043332f  68a2000000                PUSH 0xa2
00433334  6816010000                PUSH 0x116
00433339  e8d2bc0000                CALL FUN_0043f010  ; FUN_0043f010
0043333e  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433344  53                        PUSH EBX
00433345  55                        PUSH EBP
00433346  55                        PUSH EBP
00433347  6a03                      PUSH 0x3
00433349  68b3000000                PUSH 0xb3
0043334e  683a010000                PUSH 0x13a
00433353  e8b8bc0000                CALL FUN_0043f010  ; FUN_0043f010
00433358  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0043335e  53                        PUSH EBX
0043335f  55                        PUSH EBP
00433360  55                        PUSH EBP
00433361  6a05                      PUSH 0x5
00433363  68e8000000                PUSH 0xe8
00433368  6842010000                PUSH 0x142
0043336d  e89ebc0000                CALL FUN_0043f010  ; FUN_0043f010
00433372  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433378  53                        PUSH EBX
00433379  55                        PUSH EBP
0043337a  55                        PUSH EBP
0043337b  6a06                      PUSH 0x6
0043337d  68e8000000                PUSH 0xe8
00433382  68aa010000                PUSH 0x1aa
00433387  e884bc0000                CALL FUN_0043f010  ; FUN_0043f010
0043338c  392ddc134500              CMP dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
00433392  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433398  53                        PUSH EBX
00433399  55                        PUSH EBP
0043339a  55                        PUSH EBP
0043339b  750e                      JNZ LAB_004333ab
0043339d  6a07                      PUSH 0x7
0043339f  68e5000000                PUSH 0xe5
004333a4  683f010000                PUSH 0x13f
004333a9  eb0c                      JMP LAB_004333b7
LAB_004333ab:
004333ab  6a08                      PUSH 0x8
004333ad  68e6000000                PUSH 0xe6
004333b2  68a4010000                PUSH 0x1a4
LAB_004333b7:
004333b7  e854bc0000                CALL FUN_0043f010  ; FUN_0043f010
004333bc  392dac134500              CMP dword ptr [DAT_004513ac],EBP  ; DAT_004513ac
004333c2  7508                      JNZ LAB_004333cc
004333c4  392db0134500              CMP dword ptr [DAT_004513b0],EBP  ; DAT_004513b0
004333ca  7411                      JZ LAB_004333dd
LAB_004333cc:
004333cc  b901000000                MOV ECX,0x1
004333d1  2b0ddc134500              SUB ECX,dword ptr [DAT_004513dc]  ; DAT_004513dc
004333d7  890ddc134500              MOV dword ptr [DAT_004513dc],ECX  ; DAT_004513dc
LAB_004333dd:
004333dd  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
004333e3  743b                      JZ LAB_00433420
004333e5  55                        PUSH EBP
004333e6  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
004333eb  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
004333f1  e83ae6fcff                CALL FUN_00401a30  ; FUN_00401a30
004333f6  392ddc134500              CMP dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
004333fc  7511                      JNZ LAB_0043340f
004333fe  c70617000000              MOV dword ptr [ESI],0x17
00433404  892dd8134500              MOV dword ptr [DAT_004513d8],EBP  ; DAT_004513d8
0043340a  e991000000                JMP LAB_004334a0
LAB_0043340f:
0043340f  892ddc134500              MOV dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
00433415  c70618000000              MOV dword ptr [ESI],0x18
0043341b  e930010000                JMP LAB_00433550
LAB_00433420:
00433420  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00433426  746f                      JZ LAB_00433497
00433428  55                        PUSH EBP
00433429  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0043342e  e8fde5fcff                CALL FUN_00401a30  ; FUN_00401a30
00433433  b801000000                MOV EAX,0x1
00433438  b907000000                MOV ECX,0x7
0043343d  892db8134500              MOV dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00433443  c70615000000              MOV dword ptr [ESI],0x15
00433449  a3e4134500                MOV [DAT_004513e4],EAX  ; DAT_004513e4
0043344e  890de8134500              MOV dword ptr [DAT_004513e8],ECX  ; DAT_004513e8
00433454  892de0d04400              MOV dword ptr [DAT_0044d0e0],EBP  ; DAT_0044d0e0
0043345a  a3e4d04400                MOV [DAT_0044d0e4],EAX  ; DAT_0044d0e4
0043345f  c705e8d0440002000000      MOV dword ptr [DAT_0044d0e8],0x2  ; DAT_0044d0e8
00433469  c705ecd0440003000000      MOV dword ptr [DAT_0044d0ec],0x3  ; DAT_0044d0ec
00433473  c705f0d0440004000000      MOV dword ptr [DAT_0044d0f0],0x4  ; DAT_0044d0f0
0043347d  c705f4d0440005000000      MOV dword ptr [DAT_0044d0f4],0x5  ; DAT_0044d0f4
00433487  c705f8d0440006000000      MOV dword ptr [DAT_0044d0f8],0x6  ; DAT_0044d0f8
00433491  890dfcd04400              MOV dword ptr [DAT_0044d0fc],ECX  ; DAT_0044d0fc
LAB_00433497:
00433497  833e17                    CMP dword ptr [ESI],0x17
0043349a  0f85a5000000              JNZ LAB_00433545
LAB_004334a0:
004334a0  bf32000000                MOV EDI,0x32
004334a5  eb09                      JMP LAB_004334b0
LAB_004334b0:
004334b0  6a08                      PUSH 0x8
004334b2  68f7000000                PUSH 0xf7
004334b7  e8b43cfeff                CALL FUN_00417170  ; FUN_00417170
004334bc  6a08                      PUSH 0x8
004334be  68f8000000                PUSH 0xf8
004334c3  8bf0                      MOV ESI,EAX
004334c5  e8a63cfeff                CALL FUN_00417170  ; FUN_00417170
004334ca  8b1485e0d04400            MOV EDX,dword ptr [EAX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
004334d1  8b0cb5e0d04400            MOV ECX,dword ptr [ESI*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
004334d8  83c410                    ADD ESP,0x10
004334db  83ef01                    SUB EDI,0x1
004334de  8914b5e0d04400            MOV dword ptr [ESI*0x4 + DAT_0044d0e0],EDX  ; DAT_0044d0e0
004334e5  890c85e0d04400            MOV dword ptr [EAX*0x4 + DAT_0044d0e0],ECX  ; DAT_0044d0e0
004334ec  75c2                      JNZ LAB_004334b0
004334ee  8b0dd8134500              MOV ECX,dword ptr [DAT_004513d8]  ; DAT_004513d8
004334f4  83c101                    ADD ECX,0x1
004334f7  b867666666                MOV EAX,0x66666667
004334fc  f7e9                      IMUL ECX
004334fe  d1fa                      SAR EDX,0x1
00433500  8bc2                      MOV EAX,EDX
00433502  c1e81f                    SHR EAX,0x1f
00433505  03c2                      ADD EAX,EDX
00433507  8d0480                    LEA EAX,[EAX + EAX*0x4]
0043350a  8bd1                      MOV EDX,ECX
0043350c  2bd0                      SUB EDX,EAX
0043350e  890dd8134500              MOV dword ptr [DAT_004513d8],ECX  ; DAT_004513d8
00433514  7511                      JNZ LAB_00433527
00433516  55                        PUSH EBP
00433517  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043351c  e80fe5fcff                CALL FUN_00401a30  ; FUN_00401a30
00433521  8b0dd8134500              MOV ECX,dword ptr [DAT_004513d8]  ; DAT_004513d8
LAB_00433527:
00433527  83f90a                    CMP ECX,0xa
0043352a  7e15                      JLE LAB_00433541
0043352c  8b442410                  MOV EAX,dword ptr [ESP + local_9f4]
00433530  c70016000000              MOV dword ptr [EAX],0x16
00433536  892ddc134500              MOV dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
0043353c  e951150000                JMP LAB_00434a92
LAB_00433541:
00433541  8b742410                  MOV ESI,dword ptr [ESP + local_9f4]
LAB_00433545:
00433545  8b06                      MOV EAX,dword ptr [ESI]
00433547  83f818                    CMP EAX,0x18
0043354a  0f8507010000              JNZ LAB_00433657
LAB_00433550:
00433550  33ed                      XOR EBP,EBP
LAB_00433552:
00433552  b801000000                MOV EAX,0x1
00433557  398544134500              CMP dword ptr [EBP + DAT_00451344],EAX  ; DAT_00451344, DAT_00451348
0043355d  0f85d0000000              JNZ LAB_00433633
00433563  8b4c2414                  MOV ECX,dword ptr [ESP + local_9f0]
00433567  8b89d4070000              MOV ECX,dword ptr [ECX + 0x7d4]
0043356d  8bb98023d804              MOV EDI,dword ptr [ECX + 0x4d82380]
00433573  33f6                      XOR ESI,ESI
00433575  3bf8                      CMP EDI,EAX
00433577  0f8e9e000000              JLE LAB_0043361b
0043357d  8d5904                    LEA EBX,[ECX + 0x4]
LAB_00433580:
00433580  33c9                      XOR ECX,ECX
00433582  3905c0d04400              CMP dword ptr [DAT_0044d0c0],EAX  ; DAT_0044d0c0
00433588  7505                      JNZ LAB_0043358f
0043358a  b901000000                MOV ECX,0x1
LAB_0043358f:
0043358f  3905c4d04400              CMP dword ptr [DAT_0044d0c4],EAX  ; DAT_0044d0c4
00433595  7505                      JNZ LAB_0043359c
00433597  b901000000                MOV ECX,0x1
LAB_0043359c:
0043359c  3905c8d04400              CMP dword ptr [DAT_0044d0c8],EAX  ; DAT_0044d0c8
004335a2  7505                      JNZ LAB_004335a9
004335a4  b901000000                MOV ECX,0x1
LAB_004335a9:
004335a9  3905ccd04400              CMP dword ptr [DAT_0044d0cc],EAX  ; DAT_0044d0cc
004335af  7505                      JNZ LAB_004335b6
004335b1  b901000000                MOV ECX,0x1
LAB_004335b6:
004335b6  3905d0d04400              CMP dword ptr [DAT_0044d0d0],EAX  ; DAT_0044d0d0
004335bc  7505                      JNZ LAB_004335c3
004335be  b901000000                MOV ECX,0x1
LAB_004335c3:
004335c3  3905d4d04400              CMP dword ptr [DAT_0044d0d4],EAX  ; DAT_0044d0d4
004335c9  7505                      JNZ LAB_004335d0
004335cb  b901000000                MOV ECX,0x1
LAB_004335d0:
004335d0  3905d8d04400              CMP dword ptr [DAT_0044d0d8],EAX  ; DAT_0044d0d8
004335d6  7505                      JNZ LAB_004335dd
004335d8  b901000000                MOV ECX,0x1
LAB_004335dd:
004335dd  3905dcd04400              CMP dword ptr [DAT_0044d0dc],EAX  ; DAT_0044d0dc
004335e3  7505                      JNZ LAB_004335ea
004335e5  b901000000                MOV ECX,0x1
LAB_004335ea:
004335ea  8b13                      MOV EDX,dword ptr [EBX]
004335ec  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
004335f3  7514                      JNZ LAB_00433609
004335f5  85c9                      TEST ECX,ECX
004335f7  7510                      JNZ LAB_00433609
004335f9  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
00433600  7d07                      JGE LAB_00433609
00433602  8944b43c                  MOV dword ptr [ESP + ESI*0x4 + 0x3c],EAX
00433606  83c601                    ADD ESI,0x1
LAB_00433609:
00433609  83c001                    ADD EAX,0x1
0043360c  83c304                    ADD EBX,0x4
0043360f  3bc7                      CMP EAX,EDI
00433611  0f8c69ffffff              JL LAB_00433580
00433617  8b5c2418                  MOV EBX,dword ptr [ESP + local_9ec]
LAB_0043361b:
0043361b  56                        PUSH ESI
0043361c  68f9000000                PUSH 0xf9
00433621  e84a3bfeff                CALL FUN_00417170  ; FUN_00417170
00433626  8b548444                  MOV EDX,dword ptr [ESP + EAX*0x4 + 0x44]
0043362a  83c408                    ADD ESP,0x8
0043362d  8995c0d04400              MOV dword ptr [EBP + DAT_0044d0c0],EDX  ; DAT_0044d0c0
LAB_00433633:
00433633  83c504                    ADD EBP,0x4
00433636  83fd20                    CMP EBP,0x20
00433639  0f8c13ffffff              JL LAB_00433552
0043363f  8b442410                  MOV EAX,dword ptr [ESP + local_9f4]
00433643  c70019000000              MOV dword ptr [EAX],0x19
00433649  c705dc13450002000000      MOV dword ptr [DAT_004513dc],0x2  ; DAT_004513dc
00433653  33ed                      XOR EBP,EBP
00433655  eb09                      JMP LAB_00433660
LAB_00433657:
00433657  83f819                    CMP EAX,0x19
0043365a  0f8587040000              JNZ LAB_00433ae7
LAB_00433660:
00433660  8b0db0134500              MOV ECX,dword ptr [DAT_004513b0]  ; DAT_004513b0
00433666  8b15ac134500              MOV EDX,dword ptr [DAT_004513ac]  ; DAT_004513ac
0043366c  53                        PUSH EBX
0043366d  51                        PUSH ECX
0043366e  52                        PUSH EDX
0043366f  6a02                      PUSH 0x2
00433671  e8baeafcff                CALL FUN_00402130  ; FUN_00402130
00433676  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043367c  83c410                    ADD ESP,0x10
0043367f  53                        PUSH EBX
00433680  55                        PUSH EBP
00433681  55                        PUSH EBP
00433682  6a08                      PUSH 0x8
00433684  6a03                      PUSH 0x3
00433686  6a03                      PUSH 0x3
00433688  e883b90000                CALL FUN_0043f010  ; FUN_0043f010
0043368d  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00433693  53                        PUSH EBX
00433694  55                        PUSH EBP
00433695  be01000000                MOV ESI,0x1
0043369a  56                        PUSH ESI
0043369b  6a0f                      PUSH 0xf
0043369d  689f000000                PUSH 0x9f
004336a2  6a03                      PUSH 0x3
004336a4  e867b90000                CALL FUN_0043f010  ; FUN_0043f010
004336a9  392ddc134500              CMP dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
004336af  7514                      JNZ LAB_004336c5
004336b1  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004336b7  53                        PUSH EBX
004336b8  55                        PUSH EBP
004336b9  55                        PUSH EBP
004336ba  6a09                      PUSH 0x9
004336bc  6a10                      PUSH 0x10
004336be  6a5c                      PUSH 0x5c
004336c0  e84bb90000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004336c5:
004336c5  3935dc134500              CMP dword ptr [DAT_004513dc],ESI  ; DAT_004513dc
004336cb  7514                      JNZ LAB_004336e1
004336cd  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004336d3  53                        PUSH EBX
004336d4  55                        PUSH EBP
004336d5  55                        PUSH EBP
004336d6  6a0a                      PUSH 0xa
004336d8  6a27                      PUSH 0x27
004336da  6a40                      PUSH 0x40
004336dc  e82fb90000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004336e1:
004336e1  833ddc13450002            CMP dword ptr [DAT_004513dc],0x2  ; DAT_004513dc
004336e8  7514                      JNZ LAB_004336fe
004336ea  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004336f0  53                        PUSH EBX
004336f1  55                        PUSH EBP
004336f2  55                        PUSH EBP
004336f3  6a0b                      PUSH 0xb
004336f5  6a40                      PUSH 0x40
004336f7  6a28                      PUSH 0x28
004336f9  e812b90000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004336fe:
004336fe  833ddc13450003            CMP dword ptr [DAT_004513dc],0x3  ; DAT_004513dc
00433705  7514                      JNZ LAB_0043371b
00433707  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043370d  53                        PUSH EBX
0043370e  55                        PUSH EBP
0043370f  55                        PUSH EBP
00433710  6a0c                      PUSH 0xc
00433712  6a57                      PUSH 0x57
00433714  6a0f                      PUSH 0xf
00433716  e8f5b80000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043371b:
0043371b  833ddc13450004            CMP dword ptr [DAT_004513dc],0x4  ; DAT_004513dc
00433722  7514                      JNZ LAB_00433738
00433724  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043372a  53                        PUSH EBX
0043372b  55                        PUSH EBP
0043372c  55                        PUSH EBP
0043372d  6a0d                      PUSH 0xd
0043372f  6a6f                      PUSH 0x6f
00433731  6a25                      PUSH 0x25
00433733  e8d8b80000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00433738:
00433738  833ddc13450005            CMP dword ptr [DAT_004513dc],0x5  ; DAT_004513dc
0043373f  7517                      JNZ LAB_00433758
00433741  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00433747  53                        PUSH EBX
00433748  55                        PUSH EBP
00433749  55                        PUSH EBP
0043374a  6a0e                      PUSH 0xe
0043374c  6889000000                PUSH 0x89
00433751  6a65                      PUSH 0x65
00433753  e8b8b80000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00433758:
00433758  393528d04400              CMP dword ptr [DAT_0044d028],ESI  ; DAT_0044d028
0043375e  750c                      JNZ LAB_0043376c
00433760  b864000000                MOV EAX,0x64
00433765  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0043376a  eb05                      JMP LAB_00433771
LAB_0043376c:
0043376c  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_00433771:
00433771  8b4c2414                  MOV ECX,dword ptr [ESP + local_9f0]
00433775  69c090090000              IMUL EAX,EAX,0x990
0043377b  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
00433781  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00433787  6a5b                      PUSH 0x5b
00433789  68ae000000                PUSH 0xae
0043378e  689b9bff00                PUSH 0xff9b9b
00433793  55                        PUSH EBP
00433794  8d84107c61d404            LEA EAX,[EAX + EDX*0x1 + 0x4d4617c]
0043379b  50                        PUSH EAX
0043379c  51                        PUSH ECX
0043379d  e8eedafcff                CALL FUN_00401290  ; FUN_00401290
004337a2  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
004337a7  83c418                    ADD ESP,0x18
004337aa  83f802                    CMP EAX,0x2
004337ad  7526                      JNZ LAB_004337d5
004337af  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004337b5  6a73                      PUSH 0x73
004337b7  68ae000000                PUSH 0xae
004337bc  689b9bff00                PUSH 0xff9b9b
004337c1  55                        PUSH EBP
004337c2  68309a4400                PUSH DAT_00449a30  ; DAT_00449a30, str="Easy"
004337c7  52                        PUSH EDX
004337c8  e8c3dafcff                CALL FUN_00401290  ; FUN_00401290
004337cd  83c418                    ADD ESP,0x18
004337d0  83ceff                    OR ESI,0xffffffff
004337d3  eb7b                      JMP LAB_00433850
LAB_004337d5:
004337d5  3bc6                      CMP EAX,ESI
004337d7  7525                      JNZ LAB_004337fe
004337d9  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004337de  6a73                      PUSH 0x73
004337e0  68ae000000                PUSH 0xae
004337e5  689b9bff00                PUSH 0xff9b9b
004337ea  55                        PUSH EBP
004337eb  68289a4400                PUSH s_Normal_00449a28  ; s_Normal_00449a28, str="Normal"
004337f0  50                        PUSH EAX
004337f1  e89adafcff                CALL FUN_00401290  ; FUN_00401290
004337f6  83c418                    ADD ESP,0x18
004337f9  83ceff                    OR ESI,0xffffffff
004337fc  eb52                      JMP LAB_00433850
LAB_004337fe:
004337fe  3bc5                      CMP EAX,EBP
00433800  7526                      JNZ LAB_00433828
00433802  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00433808  6a73                      PUSH 0x73
0043380a  68ae000000                PUSH 0xae
0043380f  689b9bff00                PUSH 0xff9b9b
00433814  55                        PUSH EBP
00433815  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
0043381a  51                        PUSH ECX
0043381b  e870dafcff                CALL FUN_00401290  ; FUN_00401290
00433820  83c418                    ADD ESP,0x18
00433823  83ceff                    OR ESI,0xffffffff
00433826  eb28                      JMP LAB_00433850
LAB_00433828:
00433828  83ceff                    OR ESI,0xffffffff
0043382b  3bc6                      CMP EAX,ESI
0043382d  7521                      JNZ LAB_00433850
0043382f  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00433835  6a73                      PUSH 0x73
00433837  68ae000000                PUSH 0xae
0043383c  689b9bff00                PUSH 0xff9b9b
00433841  55                        PUSH EBP
00433842  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
00433847  52                        PUSH EDX
00433848  e843dafcff                CALL FUN_00401290  ; FUN_00401290
0043384d  83c418                    ADD ESP,0x18
LAB_00433850:
00433850  392da4134500              CMP dword ptr [DAT_004513a4],EBP  ; DAT_004513a4
00433856  bf01000000                MOV EDI,0x1
0043385b  741a                      JZ LAB_00433877
0043385d  a1dc134500                MOV EAX,[DAT_004513dc]  ; DAT_004513dc
00433862  2bc7                      SUB EAX,EDI
00433864  3bc6                      CMP EAX,ESI
00433866  a3dc134500                MOV [DAT_004513dc],EAX  ; DAT_004513dc
0043386b  750a                      JNZ LAB_00433877
0043386d  c705dc13450005000000      MOV dword ptr [DAT_004513dc],0x5  ; DAT_004513dc
LAB_00433877:
00433877  392da8134500              CMP dword ptr [DAT_004513a8],EBP  ; DAT_004513a8
0043387d  7416                      JZ LAB_00433895
0043387f  a1dc134500                MOV EAX,[DAT_004513dc]  ; DAT_004513dc
00433884  83c001                    ADD EAX,0x1
00433887  99                        CDQ
00433888  b906000000                MOV ECX,0x6
0043388d  f7f9                      IDIV ECX
0043388f  8915dc134500              MOV dword ptr [DAT_004513dc],EDX  ; DAT_004513dc
LAB_00433895:
00433895  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
0043389b  0f84a9010000              JZ LAB_00433a4a
004338a1  55                        PUSH EBP
004338a2  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004338a7  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
004338ad  e87ee1fcff                CALL FUN_00401a30  ; FUN_00401a30
004338b2  a1dc134500                MOV EAX,[DAT_004513dc]  ; DAT_004513dc
004338b7  3bc5                      CMP EAX,EBP
004338b9  8b5c2410                  MOV EBX,dword ptr [ESP + local_9f4]
004338bd  0f85ad000000              JNZ LAB_00433970
004338c3  c7031a000000              MOV dword ptr [EBX],0x1a
004338c9  b8f4010000                MOV EAX,0x1f4
004338ce  a380d04400                MOV [DAT_0044d080],EAX  ; DAT_0044d080
004338d3  8935a0d04400              MOV dword ptr [DAT_0044d0a0],ESI  ; DAT_0044d0a0
004338d9  892d84134500              MOV dword ptr [DAT_00451384],EBP  ; DAT_00451384
004338df  a384d04400                MOV [DAT_0044d084],EAX  ; DAT_0044d084
004338e4  8935a4d04400              MOV dword ptr [DAT_0044d0a4],ESI  ; DAT_0044d0a4
004338ea  892d88134500              MOV dword ptr [DAT_00451388],EBP  ; DAT_00451388
004338f0  a388d04400                MOV [DAT_0044d088],EAX  ; DAT_0044d088
004338f5  8935a8d04400              MOV dword ptr [DAT_0044d0a8],ESI  ; DAT_0044d0a8
004338fb  892d8c134500              MOV dword ptr [DAT_0045138c],EBP  ; DAT_0045138c
00433901  a38cd04400                MOV [DAT_0044d08c],EAX  ; DAT_0044d08c
00433906  8935acd04400              MOV dword ptr [DAT_0044d0ac],ESI  ; DAT_0044d0ac
0043390c  892d90134500              MOV dword ptr [DAT_00451390],EBP  ; DAT_00451390
00433912  a390d04400                MOV [DAT_0044d090],EAX  ; DAT_0044d090
00433917  8935b0d04400              MOV dword ptr [DAT_0044d0b0],ESI  ; DAT_0044d0b0
0043391d  892d94134500              MOV dword ptr [DAT_00451394],EBP  ; DAT_00451394
00433923  a394d04400                MOV [DAT_0044d094],EAX  ; DAT_0044d094
00433928  8935b4d04400              MOV dword ptr [DAT_0044d0b4],ESI  ; DAT_0044d0b4
0043392e  892d98134500              MOV dword ptr [DAT_00451398],EBP  ; DAT_00451398
00433934  a398d04400                MOV [DAT_0044d098],EAX  ; DAT_0044d098
00433939  8935b8d04400              MOV dword ptr [DAT_0044d0b8],ESI  ; DAT_0044d0b8
0043393f  892d9c134500              MOV dword ptr [DAT_0045139c],EBP  ; DAT_0045139c
00433945  a39cd04400                MOV [DAT_0044d09c],EAX  ; DAT_0044d09c
0043394a  8935bcd04400              MOV dword ptr [DAT_0044d0bc],ESI  ; DAT_0044d0bc
00433950  892da0134500              MOV dword ptr [DAT_004513a0],EBP  ; DAT_004513a0
00433956  c705d813450019000000      MOV dword ptr [DAT_004513d8],0x19  ; DAT_004513d8
00433960  892d18d34400              MOV dword ptr [DAT_0044d318],EBP  ; DAT_0044d318
00433966  e845ecfcff                CALL FUN_004025b0  ; FUN_004025b0
0043396b  a1dc134500                MOV EAX,[DAT_004513dc]  ; DAT_004513dc
LAB_00433970:
00433970  3bc7                      CMP EAX,EDI
00433972  750b                      JNZ LAB_0043397f
00433974  c70314000000              MOV dword ptr [EBX],0x14
0043397a  e913110000                JMP LAB_00434a92
LAB_0043397f:
0043397f  83f802                    CMP EAX,0x2
00433982  750b                      JNZ LAB_0043398f
00433984  c70318000000              MOV dword ptr [EBX],0x18
0043398a  e903110000                JMP LAB_00434a92
LAB_0043398f:
0043398f  83f803                    CMP EAX,0x3
00433992  756c                      JNZ LAB_00433a00
00433994  55                        PUSH EBP
00433995  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043399a  e891e0fcff                CALL FUN_00401a30  ; FUN_00401a30
0043399f  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
004339a4  83f864                    CMP EAX,0x64
004339a7  892d28d04400              MOV dword ptr [DAT_0044d028],EBP  ; DAT_0044d028
004339ad  750f                      JNZ LAB_004339be
004339af  c70524d0440063000000      MOV dword ptr [DAT_0044d024],0x63  ; DAT_0044d024
004339b9  e929010000                JMP LAB_00433ae7
LAB_004339be:
004339be  83f863                    CMP EAX,0x63
004339c1  750b                      JNZ LAB_004339ce
004339c3  892d24d04400              MOV dword ptr [DAT_0044d024],EBP  ; DAT_0044d024
004339c9  e919010000                JMP LAB_00433ae7
LAB_004339ce:
004339ce  8b542414                  MOV EDX,dword ptr [ESP + local_9f0]
004339d2  03c7                      ADD EAX,EDI
004339d4  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
004339d9  8b8ad4070000              MOV ECX,dword ptr [EDX + 0x7d4]
004339df  3b818423d804              CMP EAX,dword ptr [ECX + 0x4d82384]
004339e5  0f85fc000000              JNZ LAB_00433ae7
004339eb  c70524d0440064000000      MOV dword ptr [DAT_0044d024],0x64  ; DAT_0044d024
004339f5  893d28d04400              MOV dword ptr [DAT_0044d028],EDI  ; DAT_0044d028
004339fb  e9e7000000                JMP LAB_00433ae7
LAB_00433a00:
00433a00  83f804                    CMP EAX,0x4
00433a03  7522                      JNZ LAB_00433a27
00433a05  293d300c4500              SUB dword ptr [DAT_00450c30],EDI  ; DAT_00450c30
00433a0b  790a                      JNS LAB_00433a17
00433a0d  c705300c450002000000      MOV dword ptr [DAT_00450c30],0x2  ; DAT_00450c30
LAB_00433a17:
00433a17  55                        PUSH EBP
00433a18  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00433a1d  e80ee0fcff                CALL FUN_00401a30  ; FUN_00401a30
00433a22  e9c0000000                JMP LAB_00433ae7
LAB_00433a27:
00433a27  83f805                    CMP EAX,0x5
00433a2a  0f85b7000000              JNZ LAB_00433ae7
00433a30  8b4c2414                  MOV ECX,dword ptr [ESP + local_9f0]
00433a34  c7030a000000              MOV dword ptr [EBX],0xa
00433a3a  e831e2ffff                CALL FUN_00431c70  ; FUN_00431c70
00433a3f  892d80754500              MOV dword ptr [DAT_00457580],EBP  ; DAT_00457580
00433a45  e99d000000                JMP LAB_00433ae7
LAB_00433a4a:
00433a4a  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00433a50  0f8491000000              JZ LAB_00433ae7
00433a56  55                        PUSH EBP
00433a57  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00433a5c  892db8134500              MOV dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00433a62  e8c9dffcff                CALL FUN_00401a30  ; FUN_00401a30
00433a67  8b542410                  MOV EDX,dword ptr [ESP + local_9f4]
00433a6b  c70216000000              MOV dword ptr [EDX],0x16
00433a71  393d44134500              CMP dword ptr [DAT_00451344],EDI  ; DAT_00451344
00433a77  892ddc134500              MOV dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
00433a7d  7506                      JNZ LAB_00433a85
00433a7f  8935c0d04400              MOV dword ptr [DAT_0044d0c0],ESI  ; DAT_0044d0c0
LAB_00433a85:
00433a85  393d48134500              CMP dword ptr [DAT_00451348],EDI  ; DAT_00451348
00433a8b  7506                      JNZ LAB_00433a93
00433a8d  8935c4d04400              MOV dword ptr [DAT_0044d0c4],ESI  ; DAT_0044d0c4
LAB_00433a93:
00433a93  393d4c134500              CMP dword ptr [DAT_0045134c],EDI  ; DAT_0045134c
00433a99  7506                      JNZ LAB_00433aa1
00433a9b  8935c8d04400              MOV dword ptr [DAT_0044d0c8],ESI  ; DAT_0044d0c8
LAB_00433aa1:
00433aa1  393d50134500              CMP dword ptr [DAT_00451350],EDI  ; DAT_00451350
00433aa7  7506                      JNZ LAB_00433aaf
00433aa9  8935ccd04400              MOV dword ptr [DAT_0044d0cc],ESI  ; DAT_0044d0cc
LAB_00433aaf:
00433aaf  393d54134500              CMP dword ptr [DAT_00451354],EDI  ; DAT_00451354
00433ab5  7506                      JNZ LAB_00433abd
00433ab7  8935d0d04400              MOV dword ptr [DAT_0044d0d0],ESI  ; DAT_0044d0d0
LAB_00433abd:
00433abd  393d58134500              CMP dword ptr [DAT_00451358],EDI  ; DAT_00451358
00433ac3  7506                      JNZ LAB_00433acb
00433ac5  8935d4d04400              MOV dword ptr [DAT_0044d0d4],ESI  ; DAT_0044d0d4
LAB_00433acb:
00433acb  393d5c134500              CMP dword ptr [DAT_0045135c],EDI  ; DAT_0045135c
00433ad1  7506                      JNZ LAB_00433ad9
00433ad3  8935d8d04400              MOV dword ptr [DAT_0044d0d8],ESI  ; DAT_0044d0d8
LAB_00433ad9:
00433ad9  393d60134500              CMP dword ptr [DAT_00451360],EDI  ; DAT_00451360
00433adf  7506                      JNZ LAB_00433ae7
00433ae1  8935dcd04400              MOV dword ptr [DAT_0044d0dc],ESI  ; DAT_0044d0dc
LAB_00433ae7:
00433ae7  8b442410                  MOV EAX,dword ptr [ESP + local_9f4]
00433aeb  83381a                    CMP dword ptr [EAX],0x1a
00433aee  0f8cd5000000              JL LAB_00433bc9
00433af4  c744241c00000000          MOV dword ptr [ESP + local_9e8],0x0
00433afc  c744242058d14400          MOV dword ptr [ESP + local_9e4],DAT_0044d158  ; DAT_0044d158
00433b04  eb0a                      JMP LAB_00433b10
LAB_00433b10:
00433b10  8b4c241c                  MOV ECX,dword ptr [ESP + local_9e8]
00433b14  8b2c8d84134500            MOV EBP,dword ptr [ECX*0x4 + DAT_00451384]  ; DAT_00451384
00433b1b  83fd07                    CMP EBP,0x7
00433b1e  7e07                      JLE LAB_00433b27
00433b20  bd07000000                MOV EBP,0x7
00433b25  eb02                      JMP LAB_00433b29
LAB_00433b27:
00433b27  751f                      JNZ LAB_00433b48
LAB_00433b29:
00433b29  8b442410                  MOV EAX,dword ptr [ESP + local_9f4]
00433b2d  83381d                    CMP dword ptr [EAX],0x1d
00433b30  7d16                      JGE LAB_00433b48
00433b32  c7001d000000              MOV dword ptr [EAX],0x1d
00433b38  890dd4134500              MOV dword ptr [DAT_004513d4],ECX  ; DAT_004513d4
00433b3e  c705d813450000000000      MOV dword ptr [DAT_004513d8],0x0  ; DAT_004513d8
LAB_00433b48:
00433b48  83fd07                    CMP EBP,0x7
00433b4b  bbffffff00                MOV EBX,0xffffff
00433b50  7d19                      JGE LAB_00433b6b
00433b52  8bcd                      MOV ECX,EBP
00433b54  81e101000080              AND ECX,0x80000001
00433b5a  7905                      JNS LAB_00433b61
00433b5c  49                        DEC ECX
00433b5d  83c9fe                    OR ECX,0xfffffffe
00433b60  41                        INC ECX
LAB_00433b61:
00433b61  83f901                    CMP ECX,0x1
00433b64  7505                      JNZ LAB_00433b6b
00433b66  bb60281000                MOV EBX,0x102860
LAB_00433b6b:
00433b6b  33f6                      XOR ESI,ESI
00433b6d  85ed                      TEST EBP,EBP
00433b6f  7e3f                      JLE LAB_00433bb0
00433b71  8b7c2420                  MOV EDI,dword ptr [ESP + local_9e4]
00433b75  eb09                      JMP LAB_00433b80
LAB_00433b80:
00433b80  8b14f524d14400            MOV EDX,dword ptr [ESI*0x8 + DAT_0044d124]  ; DAT_0044d124, DAT_0044d12c
00433b87  8b04f520d14400            MOV EAX,dword ptr [ESI*0x8 + DAT_0044d120]  ; DAT_0044d120, DAT_0044d128
00433b8e  8b4f04                    MOV ECX,dword ptr [EDI + 0x4]  ; DAT_0044d15c, DAT_0044d164
00433b91  53                        PUSH EBX
00433b92  52                        PUSH EDX
00433b93  8b17                      MOV EDX,dword ptr [EDI]  ; DAT_0044d158, DAT_0044d160
00433b95  50                        PUSH EAX
00433b96  83c17e                    ADD ECX,0x7e
00433b99  51                        PUSH ECX
00433b9a  83ea33                    SUB EDX,0x33
00433b9d  52                        PUSH EDX
00433b9e  e8bd15feff                CALL FUN_00415160  ; FUN_00415160
00433ba3  83c601                    ADD ESI,0x1
00433ba6  83c414                    ADD ESP,0x14
00433ba9  83c708                    ADD EDI,0x8
00433bac  3bf5                      CMP ESI,EBP
00433bae  7cd0                      JL LAB_00433b80
LAB_00433bb0:
00433bb0  8b44241c                  MOV EAX,dword ptr [ESP + local_9e8]
00433bb4  8344242038                ADD dword ptr [ESP + local_9e4],offset DAT_0044d190  ; DAT_0044d190, DAT_0044d1c8
00433bb9  83c001                    ADD EAX,0x1
00433bbc  83f808                    CMP EAX,0x8
00433bbf  8944241c                  MOV dword ptr [ESP + local_9e8],EAX
00433bc3  0f8c47ffffff              JL LAB_00433b10
LAB_00433bc9:
00433bc9  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f4]
00433bcd  833f1a                    CMP dword ptr [EDI],0x1a
00433bd0  754c                      JNZ LAB_00433c1e
00433bd2  8b1518d34400              MOV EDX,dword ptr [DAT_0044d318]  ; DAT_0044d318
00433bd8  33c9                      XOR ECX,ECX
00433bda  890dd0134500              MOV dword ptr [DAT_004513d0],ECX  ; DAT_004513d0
00433be0  33c0                      XOR EAX,EAX
LAB_00433be2:
00433be2  39148584134500            CMP dword ptr [EAX*0x4 + DAT_00451384],EDX  ; DAT_00451384, DAT_00451388
00433be9  750f                      JNZ LAB_00433bfa
00433beb  89048dc8134500            MOV dword ptr [ECX*0x4 + DAT_004513c8],EAX  ; DAT_004513c8, DAT_004513cc
00433bf2  83c101                    ADD ECX,0x1
00433bf5  83f902                    CMP ECX,0x2
00433bf8  7408                      JZ LAB_00433c02
LAB_00433bfa:
00433bfa  83c001                    ADD EAX,0x1
00433bfd  83f808                    CMP EAX,0x8
00433c00  7ce0                      JL LAB_00433be2
LAB_00433c02:
00433c02  85c9                      TEST ECX,ECX
00433c04  890dd0134500              MOV dword ptr [DAT_004513d0],ECX  ; DAT_004513d0
00433c0a  0f854b020000              JNZ LAB_00433e5b
00433c10  83fa06                    CMP EDX,0x6
00433c13  7d09                      JGE LAB_00433c1e
00433c15  83c202                    ADD EDX,0x2
00433c18  891518d34400              MOV dword ptr [DAT_0044d318],EDX  ; DAT_0044d318
LAB_00433c1e:
00433c1e  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f0]
LAB_00433c22:
00433c22  833f1b                    CMP dword ptr [EDI],0x1b
00433c25  0f85960b0000              JNZ LAB_004347c1
00433c2b  833dd813450002            CMP dword ptr [DAT_004513d8],0x2  ; DAT_004513d8
00433c32  0f8d82010000              JGE LAB_00433dba
00433c38  8b0de0134500              MOV ECX,dword ptr [DAT_004513e0]  ; DAT_004513e0
00433c3e  b867666666                MOV EAX,0x66666667
00433c43  f7e9                      IMUL ECX
00433c45  c1fa02                    SAR EDX,0x2
00433c48  8bc2                      MOV EAX,EDX
00433c4a  c1e81f                    SHR EAX,0x1f
00433c4d  03c2                      ADD EAX,EDX
00433c4f  8d1480                    LEA EDX,[EAX + EAX*0x4]
00433c52  03d2                      ADD EDX,EDX
00433c54  2bca                      SUB ECX,EDX
00433c56  83f905                    CMP ECX,0x5
00433c59  7d6a                      JGE LAB_00433cc5
00433c5b  a1d8134500                MOV EAX,[DAT_004513d8]  ; DAT_004513d8
00433c60  8b0485c8134500            MOV EAX,dword ptr [EAX*0x4 + DAT_004513c8]  ; DAT_004513c8
00433c67  8b2c8584134500            MOV EBP,dword ptr [EAX*0x4 + DAT_00451384]  ; DAT_00451384
00433c6e  83c501                    ADD EBP,0x1
00433c71  83fd07                    CMP EBP,0x7
00433c74  7e05                      JLE LAB_00433c7b
00433c76  bd07000000                MOV EBP,0x7
LAB_00433c7b:
00433c7b  33f6                      XOR ESI,ESI
00433c7d  85ed                      TEST EBP,EBP
00433c7f  7e44                      JLE LAB_00433cc5
00433c81  8d3cc500000000            LEA EDI,[EAX*0x8 + 0x0]
00433c88  2bf8                      SUB EDI,EAX
00433c8a  8d3cfd58d14400            LEA EDI,[EDI*0x8 + DAT_0044d158]  ; DAT_0044d158
LAB_00433c91:
00433c91  8b0cf524d14400            MOV ECX,dword ptr [ESI*0x8 + DAT_0044d124]  ; DAT_0044d124, DAT_0044d12c
00433c98  8b14f520d14400            MOV EDX,dword ptr [ESI*0x8 + DAT_0044d120]  ; DAT_0044d120, DAT_0044d128
00433c9f  8b4704                    MOV EAX,dword ptr [EDI + 0x4]  ; DAT_0044d15c, DAT_0044d164
00433ca2  68a0a0ff00                PUSH 0xffa0a0
00433ca7  51                        PUSH ECX
00433ca8  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_0044d158, DAT_0044d160
00433caa  52                        PUSH EDX
00433cab  83c07e                    ADD EAX,0x7e
00433cae  50                        PUSH EAX
00433caf  83e933                    SUB ECX,0x33
00433cb2  51                        PUSH ECX
00433cb3  e8a814feff                CALL FUN_00415160  ; FUN_00415160
00433cb8  83c601                    ADD ESI,0x1
00433cbb  83c414                    ADD ESP,0x14
00433cbe  83c708                    ADD EDI,0x8
00433cc1  3bf5                      CMP ESI,EBP
00433cc3  7ccc                      JL LAB_00433c91
LAB_00433cc5:
00433cc5  8b15d8134500              MOV EDX,dword ptr [DAT_004513d8]  ; DAT_004513d8
00433ccb  8b0495c8134500            MOV EAX,dword ptr [EDX*0x4 + DAT_004513c8]  ; DAT_004513c8
00433cd2  8b0c85e0d04400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00433cd9  833c8d6413450000          CMP dword ptr [ECX*0x4 + DAT_00451364],0x0  ; DAT_00451364
00433ce1  8b742418                  MOV ESI,dword ptr [ESP + local_9ec]
00433ce5  0f8e49050000              JLE LAB_00434234
00433ceb  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433cf1  56                        PUSH ESI
00433cf2  6a00                      PUSH 0x0
00433cf4  6a00                      PUSH 0x0
00433cf6  6a0a                      PUSH 0xa
00433cf8  6a0a                      PUSH 0xa
00433cfa  6a0a                      PUSH 0xa
00433cfc  e80fb30000                CALL FUN_0043f010  ; FUN_0043f010
00433d01  8b15d8134500              MOV EDX,dword ptr [DAT_004513d8]  ; DAT_004513d8
00433d07  8b0495c8134500            MOV EAX,dword ptr [EDX*0x4 + DAT_004513c8]  ; DAT_004513c8
00433d0e  8b0c85e0d04400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00433d15  8b148d64134500            MOV EDX,dword ptr [ECX*0x4 + DAT_00451364]  ; DAT_00451364
00433d1c  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433d22  56                        PUSH ESI
00433d23  6a00                      PUSH 0x0
00433d25  6a00                      PUSH 0x0
00433d27  83c20a                    ADD EDX,0xa
00433d2a  52                        PUSH EDX
00433d2b  6a18                      PUSH 0x18
00433d2d  68a9000000                PUSH 0xa9
00433d32  e8d9b20000                CALL FUN_0043f010  ; FUN_0043f010
00433d37  a1d8134500                MOV EAX,[DAT_004513d8]  ; DAT_004513d8
00433d3c  8b0c85c8134500            MOV ECX,dword ptr [EAX*0x4 + DAT_004513c8]  ; DAT_004513c8
00433d43  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00433d4a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00433d50  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00433d57  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00433d5a  8b8afc060000              MOV ECX,dword ptr [EDX + 0x6fc]
00433d60  56                        PUSH ESI
00433d61  6a00                      PUSH 0x0
00433d63  6a00                      PUSH 0x0
00433d65  6aff                      PUSH -0x1
00433d67  6a31                      PUSH 0x31
00433d69  6a5a                      PUSH 0x5a
00433d6b  e8a0b20000                CALL FUN_0043f010  ; FUN_0043f010
00433d70  33f6                      XOR ESI,ESI
00433d72  8dbb94010000              LEA EDI,[EBX + 0x194]
00433d78  eb06                      JMP LAB_00433d80
LAB_00433d80:
00433d80  8b07                      MOV EAX,dword ptr [EDI]
00433d82  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
00433d89  7420                      JZ LAB_00433dab
00433d8b  80b8ca00000000            CMP byte ptr [EAX + 0xca],0x0
00433d92  7517                      JNZ LAB_00433dab
00433d94  807c330401                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x1
00433d99  6a00                      PUSH 0x0
00433d9b  0f8521040000              JNZ LAB_004341c2
00433da1  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00433da6  e885dcfcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00433dab:
00433dab  83c601                    ADD ESI,0x1
00433dae  83c704                    ADD EDI,0x4
00433db1  83fe08                    CMP ESI,0x8
00433db4  7cca                      JL LAB_00433d80
LAB_00433db6:
00433db6  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f4]
LAB_00433dba:
00433dba  8b742418                  MOV ESI,dword ptr [ESP + local_9ec]
LAB_00433dbe:
00433dbe  833dd813450002            CMP dword ptr [DAT_004513d8],0x2  ; DAT_004513d8
00433dc5  0f8571050000              JNZ LAB_0043433c
00433dcb  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433dd1  56                        PUSH ESI
00433dd2  33ed                      XOR EBP,EBP
00433dd4  55                        PUSH EBP
00433dd5  55                        PUSH EBP
00433dd6  6a02                      PUSH 0x2
00433dd8  68a2000000                PUSH 0xa2
00433ddd  6816010000                PUSH 0x116
00433de2  e829b20000                CALL FUN_0043f010  ; FUN_0043f010
00433de7  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433ded  56                        PUSH ESI
00433dee  55                        PUSH EBP
00433def  55                        PUSH EBP
00433df0  6a04                      PUSH 0x4
00433df2  68b3000000                PUSH 0xb3
00433df7  683a010000                PUSH 0x13a
00433dfc  e80fb20000                CALL FUN_0043f010  ; FUN_0043f010
00433e01  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433e07  56                        PUSH ESI
00433e08  55                        PUSH EBP
00433e09  55                        PUSH EBP
00433e0a  6a05                      PUSH 0x5
00433e0c  68e8000000                PUSH 0xe8
00433e11  6842010000                PUSH 0x142
00433e16  e8f5b10000                CALL FUN_0043f010  ; FUN_0043f010
00433e1b  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433e21  56                        PUSH ESI
00433e22  55                        PUSH EBP
00433e23  55                        PUSH EBP
00433e24  6a06                      PUSH 0x6
00433e26  68e8000000                PUSH 0xe8
00433e2b  68aa010000                PUSH 0x1aa
00433e30  e8dbb10000                CALL FUN_0043f010  ; FUN_0043f010
00433e35  392ddc134500              CMP dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
00433e3b  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00433e41  56                        PUSH ESI
00433e42  55                        PUSH EBP
00433e43  55                        PUSH EBP
00433e44  0f8503040000              JNZ LAB_0043424d
00433e4a  6a07                      PUSH 0x7
00433e4c  68e5000000                PUSH 0xe5
00433e51  683f010000                PUSH 0x13f
00433e56  e9fe030000                JMP LAB_00434259
LAB_00433e5b:
00433e5b  83f902                    CMP ECX,0x2
00433e5e  0f85bafdffff              JNZ LAB_00433c1e
00433e64  833dd81345001e            CMP dword ptr [DAT_004513d8],0x1e  ; DAT_004513d8
00433e6b  0f8e97000000              JLE LAB_00433f08
00433e71  8b0de0134500              MOV ECX,dword ptr [DAT_004513e0]  ; DAT_004513e0
00433e77  b867666666                MOV EAX,0x66666667
00433e7c  f7e9                      IMUL ECX
00433e7e  c1fa02                    SAR EDX,0x2
00433e81  8bc2                      MOV EAX,EDX
00433e83  c1e81f                    SHR EAX,0x1f
00433e86  03c2                      ADD EAX,EDX
00433e88  8d0480                    LEA EAX,[EAX + EAX*0x4]
00433e8b  03c0                      ADD EAX,EAX
00433e8d  2bc8                      SUB ECX,EAX
00433e8f  83f905                    CMP ECX,0x5
00433e92  a1c8134500                MOV EAX,[DAT_004513c8]  ; DAT_004513c8
00433e97  7c05                      JL LAB_00433e9e
00433e99  a1cc134500                MOV EAX,[DAT_004513cc]  ; DAT_004513cc
LAB_00433e9e:
00433e9e  8b2c8584134500            MOV EBP,dword ptr [EAX*0x4 + 0x451384]  ; DAT_00451388, DAT_00451384
00433ea5  83c502                    ADD EBP,0x2
00433ea8  83fd07                    CMP EBP,0x7
00433eab  7e05                      JLE LAB_00433eb2
00433ead  bd07000000                MOV EBP,0x7
LAB_00433eb2:
00433eb2  33f6                      XOR ESI,ESI
00433eb4  85ed                      TEST EBP,EBP
00433eb6  7e50                      JLE LAB_00433f08
00433eb8  8d3cc500000000            LEA EDI,[EAX*0x8 + 0x0]
00433ebf  2bf8                      SUB EDI,EAX
00433ec1  8d3cfd58d14400            LEA EDI,[EDI*0x8 + 0x44d158]  ; DAT_0044d190
00433ec8  eb06                      JMP LAB_00433ed0
LAB_00433ed0:
00433ed0  8b0cf524d14400            MOV ECX,dword ptr [ESI*0x8 + DAT_0044d124]  ; DAT_0044d124, DAT_0044d12c
00433ed7  8b14f520d14400            MOV EDX,dword ptr [ESI*0x8 + DAT_0044d120]  ; DAT_0044d120, DAT_0044d128
00433ede  8b4704                    MOV EAX,dword ptr [EDI + 0x4]  ; DAT_0044d194, DAT_0044d19c
00433ee1  68a0a0ff00                PUSH 0xffa0a0
00433ee6  51                        PUSH ECX
00433ee7  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_0044d190, DAT_0044d198
00433ee9  52                        PUSH EDX
00433eea  83c07e                    ADD EAX,0x7e
00433eed  50                        PUSH EAX
00433eee  83e933                    SUB ECX,0x33
00433ef1  51                        PUSH ECX
00433ef2  e86912feff                CALL FUN_00415160  ; FUN_00415160
00433ef7  83c601                    ADD ESI,0x1
00433efa  83c414                    ADD ESP,0x14
00433efd  83c708                    ADD EDI,0x8
00433f00  3bf5                      CMP ESI,EBP
00433f02  7ccc                      JL LAB_00433ed0
00433f04  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f4]
LAB_00433f08:
00433f08  8305d813450001            ADD dword ptr [DAT_004513d8],0x1  ; DAT_004513d8
00433f0f  833db813450000            CMP dword ptr [DAT_004513b8],0x0  ; DAT_004513b8
00433f16  740c                      JZ LAB_00433f24
00433f18  c705d813450050000000      MOV dword ptr [DAT_004513d8],0x50  ; DAT_004513d8
00433f22  eb0d                      JMP LAB_00433f31
LAB_00433f24:
00433f24  833dd813450050            CMP dword ptr [DAT_004513d8],0x50  ; DAT_004513d8
00433f2b  0f85edfcffff              JNZ LAB_00433c1e
LAB_00433f31:
00433f31  8b15c8134500              MOV EDX,dword ptr [DAT_004513c8]  ; DAT_004513c8
00433f37  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00433f3e  833c856413450000          CMP dword ptr [EAX*0x4 + DAT_00451364],0x0  ; DAT_00451364
00433f46  0f85c6010000              JNZ LAB_00434112
00433f4c  8b0dcc134500              MOV ECX,dword ptr [DAT_004513cc]  ; DAT_004513cc
00433f52  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + 0x44d0e0]  ; DAT_0044d0e4
00433f59  833c956413450000          CMP dword ptr [EDX*0x4 + 0x451364],0x0  ; DAT_00451368
00433f61  0f85ab010000              JNZ LAB_00434112
00433f67  6a00                      PUSH 0x0
00433f69  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00433f6e  e8bddafcff                CALL FUN_00401a30  ; FUN_00401a30
00433f73  a1c8134500                MOV EAX,[DAT_004513c8]  ; DAT_004513c8
00433f78  8b0c85e0d04400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00433f7f  8b148dc0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00433f86  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f0]
00433f8a  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
00433f90  8b0496                    MOV EAX,dword ptr [ESI + EDX*0x4]
00433f93  8b88f4060000              MOV ECX,dword ptr [EAX + 0x6f4]
00433f99  8b2dcc134500              MOV EBP,dword ptr [DAT_004513cc]  ; DAT_004513cc
00433f9f  b867666666                MOV EAX,0x66666667
00433fa4  f7e9                      IMUL ECX
00433fa6  c1fa02                    SAR EDX,0x2
00433fa9  8bca                      MOV ECX,EDX
00433fab  c1e91f                    SHR ECX,0x1f
00433fae  03ca                      ADD ECX,EDX
00433fb0  83f905                    CMP ECX,0x5
00433fb3  c705d813450000000000      MOV dword ptr [DAT_004513d8],0x0  ; DAT_004513d8
00433fbd  743b                      JZ LAB_00433ffa
00433fbf  8b14ade0d04400            MOV EDX,dword ptr [EBP*0x4 + 0x44d0e0]  ; DAT_0044d0e4
00433fc6  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c4
00433fcd  8b1486                    MOV EDX,dword ptr [ESI + EAX*0x4]
00433fd0  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
00433fd6  b867666666                MOV EAX,0x66666667
00433fdb  f7ea                      IMUL EDX
00433fdd  c1fa02                    SAR EDX,0x2
00433fe0  8bc2                      MOV EAX,EDX
00433fe2  c1e81f                    SHR EAX,0x1f
00433fe5  03c2                      ADD EAX,EDX
00433fe7  83f805                    CMP EAX,0x5
00433fea  7409                      JZ LAB_00433ff5
00433fec  6a02                      PUSH 0x2
00433fee  68fa000000                PUSH 0xfa
00433ff3  eb74                      JMP LAB_00434069
LAB_00433ff5:
00433ff5  83f905                    CMP ECX,0x5
00433ff8  7536                      JNZ LAB_00434030
LAB_00433ffa:
00433ffa  8b14ade0d04400            MOV EDX,dword ptr [EBP*0x4 + 0x44d0e0]  ; DAT_0044d0e4
00434001  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + 0x44d0c0]  ; DAT_0044d0c4
00434008  8b1486                    MOV EDX,dword ptr [ESI + EAX*0x4]
0043400b  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
00434011  b867666666                MOV EAX,0x66666667
00434016  f7ea                      IMUL EDX
00434018  c1fa02                    SAR EDX,0x2
0043401b  8bc2                      MOV EAX,EDX
0043401d  c1e81f                    SHR EAX,0x1f
00434020  03c2                      ADD EAX,EDX
00434022  83f805                    CMP EAX,0x5
00434025  7404                      JZ LAB_0043402b
00434027  33c0                      XOR EAX,EAX
00434029  eb46                      JMP LAB_00434071
LAB_0043402b:
0043402b  83f905                    CMP ECX,0x5
0043402e  7432                      JZ LAB_00434062
LAB_00434030:
00434030  8b0cade0d04400            MOV ECX,dword ptr [EBP*0x4 + 0x44d0e0]  ; DAT_0044d0e4
00434037  8b148dc0d04400            MOV EDX,dword ptr [ECX*0x4 + 0x44d0c0]  ; DAT_0044d0c4
0043403e  8b0496                    MOV EAX,dword ptr [ESI + EDX*0x4]
00434041  8b88f4060000              MOV ECX,dword ptr [EAX + 0x6f4]
00434047  b867666666                MOV EAX,0x66666667
0043404c  f7e9                      IMUL ECX
0043404e  c1fa02                    SAR EDX,0x2
00434051  8bca                      MOV ECX,EDX
00434053  c1e91f                    SHR ECX,0x1f
00434056  03ca                      ADD ECX,EDX
00434058  83f905                    CMP ECX,0x5
0043405b  7505                      JNZ LAB_00434062
0043405d  8d41fc                    LEA EAX,[ECX + -0x4]
00434060  eb0f                      JMP LAB_00434071
LAB_00434062:
00434062  6a02                      PUSH 0x2
00434064  68fb000000                PUSH 0xfb
LAB_00434069:
00434069  e80231feff                CALL FUN_00417170  ; FUN_00417170
0043406e  83c408                    ADD ESP,0x8
LAB_00434071:
00434071  8d0c8500000000            LEA ECX,[EAX*0x4 + 0x0]
00434078  8b81c8134500              MOV EAX,dword ptr [ECX + DAT_004513c8]  ; DAT_004513c8
0043407e  8304858413450002          ADD dword ptr [EAX*0x4 + DAT_00451384],0x2  ; DAT_00451384
00434086  bacc134500                MOV EDX,DAT_004513cc  ; DAT_004513cc
0043408b  2bd1                      SUB EDX,ECX
0043408d  8b12                      MOV EDX,dword ptr [EDX]  ; DAT_004513cc
0043408f  8304958413450001          ADD dword ptr [EDX*0x4 + DAT_00451384],0x1  ; DAT_00451384, DAT_00451388
00434097  833c858413450006          CMP dword ptr [EAX*0x4 + DAT_00451384],0x6  ; DAT_00451384
0043409f  750b                      JNZ LAB_004340ac
004340a1  c704858413450007000000    MOV dword ptr [EAX*0x4 + DAT_00451384],0x7  ; DAT_00451384
LAB_004340ac:
004340ac  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
004340b1  83f8ff                    CMP EAX,-0x1
004340b4  7d02                      JGE LAB_004340b8
004340b6  33c0                      XOR EAX,EAX
LAB_004340b8:
004340b8  8bb1c8134500              MOV ESI,dword ptr [ECX + DAT_004513c8]  ; DAT_004513c8
004340be  8d0440                    LEA EAX,[EAX + EAX*0x2]
004340c1  8d0c850f000000            LEA ECX,[EAX*0x4 + 0xf]
004340c8  51                        PUSH ECX
004340c9  68fc000000                PUSH 0xfc
004340ce  e89d30feff                CALL FUN_00417170  ; FUN_00417170
004340d3  8bc8                      MOV ECX,EAX
004340d5  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
004340da  8d1440                    LEA EDX,[EAX + EAX*0x2]
004340dd  03d2                      ADD EDX,EDX
004340df  03d2                      ADD EDX,EDX
004340e1  b855000000                MOV EAX,0x55
004340e6  2bc2                      SUB EAX,EDX
004340e8  03c8                      ADD ECX,EAX
004340ea  0faf0cb580d04400          IMUL ECX,dword ptr [ESI*0x4 + DAT_0044d080]  ; DAT_0044d080
004340f2  b81f85eb51                MOV EAX,0x51eb851f
004340f7  f7e9                      IMUL ECX
004340f9  c1fa05                    SAR EDX,0x5
004340fc  8bca                      MOV ECX,EDX
004340fe  c1e91f                    SHR ECX,0x1f
00434101  83c408                    ADD ESP,0x8
00434104  03ca                      ADD ECX,EDX
00434106  890cb580d04400            MOV dword ptr [ESI*0x4 + DAT_0044d080],ECX  ; DAT_0044d080
0043410d  e910fbffff                JMP LAB_00433c22
LAB_00434112:
00434112  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f0]
00434116  6890010000                PUSH 0x190
0043411b  8d4304                    LEA EAX,[EBX + 0x4]
0043411e  6a00                      PUSH 0x0
00434120  50                        PUSH EAX
00434121  c7071b000000              MOV dword ptr [EDI],0x1b
00434127  c705d813450000000000      MOV dword ptr [DAT_004513d8],0x0  ; DAT_004513d8
00434131  e86a0f0100                CALL memset  ; memset
00434136  83c8ff                    OR EAX,0xffffffff
00434139  a3d0124500                MOV [DAT_004512d0],EAX  ; DAT_004512d0
0043413e  a3d4124500                MOV [DAT_004512d4],EAX  ; DAT_004512d4
00434143  a3d8124500                MOV [DAT_004512d8],EAX  ; DAT_004512d8
00434148  a3dc124500                MOV [DAT_004512dc],EAX  ; DAT_004512dc
0043414d  a3e0124500                MOV [DAT_004512e0],EAX  ; DAT_004512e0
00434152  a3e4124500                MOV [DAT_004512e4],EAX  ; DAT_004512e4
00434157  a3e8124500                MOV [DAT_004512e8],EAX  ; DAT_004512e8
0043415c  a3ec124500                MOV [DAT_004512ec],EAX  ; DAT_004512ec
00434161  a3f0124500                MOV [DAT_004512f0],EAX  ; DAT_004512f0
00434166  a3f4124500                MOV [DAT_004512f4],EAX  ; DAT_004512f4
0043416b  a3f8124500                MOV [DAT_004512f8],EAX  ; DAT_004512f8
00434170  a3fc124500                MOV [DAT_004512fc],EAX  ; DAT_004512fc
00434175  a300134500                MOV [DAT_00451300],EAX  ; DAT_00451300
0043417a  a304134500                MOV [DAT_00451304],EAX  ; DAT_00451304
0043417f  a308134500                MOV [DAT_00451308],EAX  ; DAT_00451308
00434184  a30c134500                MOV [DAT_0045130c],EAX  ; DAT_0045130c
00434189  a310134500                MOV [DAT_00451310],EAX  ; DAT_00451310
0043418e  a314134500                MOV [DAT_00451314],EAX  ; DAT_00451314
00434193  a318134500                MOV [DAT_00451318],EAX  ; DAT_00451318
00434198  a31c134500                MOV [DAT_0045131c],EAX  ; DAT_0045131c
0043419d  a1c8134500                MOV EAX,[DAT_004513c8]  ; DAT_004513c8
004341a2  b901000000                MOV ECX,0x1
004341a7  010c8584134500            ADD dword ptr [EAX*0x4 + DAT_00451384],ECX  ; DAT_00451384
004341ae  a1cc134500                MOV EAX,[DAT_004513cc]  ; DAT_004513cc
004341b3  83c40c                    ADD ESP,0xc
004341b6  010c8584134500            ADD dword ptr [EAX*0x4 + 0x451384],ECX  ; DAT_00451388
004341bd  e960faffff                JMP LAB_00433c22
LAB_004341c2:
004341c2  c705b413450000000000      MOV dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
004341cc  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004341d3  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
004341d8  c680ca00000001            MOV byte ptr [EAX + 0xca],0x1
004341df  e84cd8fcff                CALL FUN_00401a30  ; FUN_00401a30
004341e4  a1d8134500                MOV EAX,[DAT_004513d8]  ; DAT_004513d8
004341e9  8b0c85c8134500            MOV ECX,dword ptr [EAX*0x4 + DAT_004513c8]  ; DAT_004513c8
004341f0  890cb5d0124500            MOV dword ptr [ESI*0x4 + 0x4512d0],ECX  ; DAT_004512d4
004341f7  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
004341fc  8b1485c8134500            MOV EDX,dword ptr [EAX*0x4 + DAT_004513c8]  ; DAT_004513c8
00434203  8b0c95e0d04400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
0043420a  8b148dc0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00434211  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00434217  8bb4b394010000            MOV ESI,dword ptr [EBX + ESI*0x4 + 0x194]
0043421e  8b1491                    MOV EDX,dword ptr [ECX + EDX*0x4]
00434221  83c001                    ADD EAX,0x1
00434224  899668030000              MOV dword ptr [ESI + 0x368],EDX
0043422a  a3d8134500                MOV [DAT_004513d8],EAX  ; DAT_004513d8
0043422f  e982fbffff                JMP LAB_00433db6
LAB_00434234:
00434234  8b7c2410                  MOV EDI,dword ptr [ESP + local_9f4]
00434238  b801000000                MOV EAX,0x1
0043423d  0105d8134500              ADD dword ptr [DAT_004513d8],EAX  ; DAT_004513d8
00434243  a3dc134500                MOV [DAT_004513dc],EAX  ; DAT_004513dc
00434248  e971fbffff                JMP LAB_00433dbe
LAB_0043424d:
0043424d  6a08                      PUSH 0x8
0043424f  68e6000000                PUSH 0xe6
00434254  68a4010000                PUSH 0x1a4
LAB_00434259:
00434259  e8b2ad0000                CALL FUN_0043f010  ; FUN_0043f010
0043425e  392dac134500              CMP dword ptr [DAT_004513ac],EBP  ; DAT_004513ac
00434264  7508                      JNZ LAB_0043426e
00434266  392db0134500              CMP dword ptr [DAT_004513b0],EBP  ; DAT_004513b0
0043426c  7410                      JZ LAB_0043427e
LAB_0043426e:
0043426e  b801000000                MOV EAX,0x1
00434273  2b05dc134500              SUB EAX,dword ptr [DAT_004513dc]  ; DAT_004513dc
00434279  a3dc134500                MOV [DAT_004513dc],EAX  ; DAT_004513dc
LAB_0043427e:
0043427e  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00434284  0f84b2000000              JZ LAB_0043433c
0043428a  55                        PUSH EBP
0043428b  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00434290  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00434296  e895d7fcff                CALL FUN_00401a30  ; FUN_00401a30
0043429b  392ddc134500              CMP dword ptr [DAT_004513dc],EBP  ; DAT_004513dc
004342a1  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
004342a7  750f                      JNZ LAB_004342b8
004342a9  c705d813450003000000      MOV dword ptr [DAT_004513d8],0x3  ; DAT_004513d8
004342b3  e991000000                JMP LAB_00434349
LAB_004342b8:
004342b8  6890010000                PUSH 0x190
004342bd  8d4304                    LEA EAX,[EBX + 0x4]
004342c0  55                        PUSH EBP
004342c1  50                        PUSH EAX
004342c2  892dd8134500              MOV dword ptr [DAT_004513d8],EBP  ; DAT_004513d8
004342c8  e8d30d0100                CALL memset  ; memset
004342cd  83c40c                    ADD ESP,0xc
004342d0  83c8ff                    OR EAX,0xffffffff
004342d3  a3d0124500                MOV [DAT_004512d0],EAX  ; DAT_004512d0
004342d8  a3d4124500                MOV [DAT_004512d4],EAX  ; DAT_004512d4
004342dd  a3d8124500                MOV [DAT_004512d8],EAX  ; DAT_004512d8
004342e2  a3dc124500                MOV [DAT_004512dc],EAX  ; DAT_004512dc
004342e7  a3e0124500                MOV [DAT_004512e0],EAX  ; DAT_004512e0
004342ec  a3e4124500                MOV [DAT_004512e4],EAX  ; DAT_004512e4
004342f1  a3e8124500                MOV [DAT_004512e8],EAX  ; DAT_004512e8
004342f6  a3ec124500                MOV [DAT_004512ec],EAX  ; DAT_004512ec
004342fb  a3f0124500                MOV [DAT_004512f0],EAX  ; DAT_004512f0
00434300  a3f4124500                MOV [DAT_004512f4],EAX  ; DAT_004512f4
00434305  a3f8124500                MOV [DAT_004512f8],EAX  ; DAT_004512f8
0043430a  a3fc124500                MOV [DAT_004512fc],EAX  ; DAT_004512fc
0043430f  a300134500                MOV [DAT_00451300],EAX  ; DAT_00451300
00434314  a304134500                MOV [DAT_00451304],EAX  ; DAT_00451304
00434319  a308134500                MOV [DAT_00451308],EAX  ; DAT_00451308
0043431e  a30c134500                MOV [DAT_0045130c],EAX  ; DAT_0045130c
00434323  a310134500                MOV [DAT_00451310],EAX  ; DAT_00451310
00434328  a314134500                MOV [DAT_00451314],EAX  ; DAT_00451314
0043432d  a318134500                MOV [DAT_00451318],EAX  ; DAT_00451318
00434332  a31c134500                MOV [DAT_0045131c],EAX  ; DAT_0045131c
00434337  e989040000                JMP LAB_004347c5
LAB_0043433c:
0043433c  833dd813450003            CMP dword ptr [DAT_004513d8],0x3  ; DAT_004513d8
00434343  0f857c040000              JNZ LAB_004347c5
LAB_00434349:
00434349  bfc8134500                MOV EDI,DAT_004513c8  ; DAT_004513c8
0043434e  bd01000000                MOV EBP,0x1
LAB_00434353:
00434353  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_004513c8, DAT_004513cc
00434355  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
0043435c  833c956413450000          CMP dword ptr [EDX*0x4 + DAT_00451364],0x0  ; DAT_00451364
00434364  7552                      JNZ LAB_004343b8
00434366  33f6                      XOR ESI,ESI
LAB_00434368:
00434368  807c1e0400                CMP byte ptr [ESI + EBX*0x1 + 0x4],0x0
0043436d  7409                      JZ LAB_00434378
0043436f  03f5                      ADD ESI,EBP
00434371  83fe08                    CMP ESI,0x8
00434374  7cf2                      JL LAB_00434368
00434376  eb40                      JMP LAB_004343b8
LAB_00434378:
00434378  6a00                      PUSH 0x0
0043437a  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0043437f  e8acd6fcff                CALL FUN_00401a30  ; FUN_00401a30
00434384  8b07                      MOV EAX,dword ptr [EDI]  ; DAT_004513cc
00434386  8904b5f8124500            MOV dword ptr [ESI*0x4 + DAT_004512f8],EAX  ; DAT_004512f8
0043438d  c644330e01                MOV byte ptr [EBX + ESI*0x1 + 0xe],0x1
00434392  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_004513cc
00434394  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
0043439b  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
004343a2  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004343a8  8b94b3bc010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x1bc]
004343af  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
004343b2  898268030000              MOV dword ptr [EDX + 0x368],EAX
LAB_004343b8:
004343b8  83c704                    ADD EDI,0x4
004343bb  81ffd0134500              CMP EDI,DAT_004513d0  ; DAT_004513d0
004343c1  7c90                      JL LAB_00434353
004343c3  8b4c2410                  MOV ECX,dword ptr [ESP + local_9f4]
004343c7  8d54242c                  LEA EDX,[ESP + 0x2c]
004343cb  52                        PUSH EDX
004343cc  c70100000000              MOV dword ptr [ECX],0x0
004343d2  ff15a4704400              CALL dword ptr [PTR_GetLocalTime_004470a4]  ; PTR_GetLocalTime_004470a4
004343d8  0fb7442438                MOVZX EAX,word ptr [ESP + local_9cc]
004343dd  0fb74c2436                MOVZX ECX,word ptr [ESP + local_9ce]
004343e2  0fb7542434                MOVZX EDX,word ptr [ESP + local_9d0]
004343e7  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004343ed  50                        PUSH EAX
004343ee  0fb7442436                MOVZX EAX,word ptr [ESP + local_9d2]
004343f3  51                        PUSH ECX
004343f4  0fb74c2436                MOVZX ECX,word ptr [ESP + local_9d6]
004343f9  52                        PUSH EDX
004343fa  0fb7542438                MOVZX EDX,word ptr [ESP + local_9d8]
004343ff  50                        PUSH EAX
00434400  51                        PUSH ECX
00434401  52                        PUSH EDX
00434402  8d842424080000            LEA EAX,[ESP + 0x824]
00434409  68f8994400                PUSH s_%4d%02d%02d_%02d%02d%02d_004499f8  ; s_%4d%02d%02d_%02d%02d%02d_004499f8, str="%4d%02d%02d_%02d%02d%02d"
0043440e  50                        PUSH EAX
0043440f  ffd6                      CALL ESI
00434411  8d84242c080000            LEA EAX,[ESP + 0x82c]
00434418  83c420                    ADD ESP,0x20
0043441b  83c0ff                    ADD EAX,-0x1
0043441e  8bff                      MOV EDI,EDI
LAB_00434420:
00434420  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
00434423  83c001                    ADD EAX,0x1
00434426  84c9                      TEST CL,CL
00434428  75f6                      JNZ LAB_00434420
0043442a  8b0d0c9d4400              MOV ECX,dword ptr [DAT_00449d0c]  ; DAT_00449d0c, str="_1on1_"
00434430  668b15109d4400            MOV DX,word ptr [DAT_00449d10]  ; DAT_00449d10, str="1_"
00434437  8908                      MOV dword ptr [EAX],ECX
00434439  8a0d129d4400              MOV CL,byte ptr [DAT_00449d12]  ; DAT_00449d12
0043443f  66895004                  MOV word ptr [EAX + local_1f4],DX
00434443  884806                    MOV byte ptr [EAX + local_1f4+0x2],CL
00434446  a118d34400                MOV EAX,[DAT_0044d318]  ; DAT_0044d318
0043444b  85c0                      TEST EAX,EAX
0043444d  7539                      JNZ LAB_00434488
0043444f  8d84240c080000            LEA EAX,[ESP + 0x80c]
00434456  83c0ff                    ADD EAX,-0x1
00434459  8da42400000000            LEA ESP,[ESP]
LAB_00434460:
00434460  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
00434463  83c001                    ADD EAX,0x1
00434466  84c9                      TEST CL,CL
00434468  75f6                      JNZ LAB_00434460
0043446a  8b15009d4400              MOV EDX,dword ptr [s_Prelminar_00449d00]  ; s_Prelminar_00449d00, str="Prelminar"
00434470  8b0d049d4400              MOV ECX,dword ptr [s_minar_00449d00+4]  ; s_minar_00449d00+4, str="minar"
00434476  8910                      MOV dword ptr [EAX],EDX
00434478  668b15089d4400            MOV DX,word ptr [s_r_00449d00+8]  ; s_r_00449d00+8
0043447f  894804                    MOV dword ptr [EAX + local_1f4+0x1],ECX
00434482  66895008                  MOV word ptr [EAX + local_1ef],DX
00434486  eb65                      JMP LAB_004344ed
LAB_00434488:
00434488  83f802                    CMP EAX,0x2
0043448b  7532                      JNZ LAB_004344bf
0043448d  8d84240c080000            LEA EAX,[ESP + 0x80c]
00434494  83c0ff                    ADD EAX,-0x1
LAB_00434497:
00434497  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
0043449a  83c001                    ADD EAX,0x1
0043449d  84c9                      TEST CL,CL
0043449f  75f6                      JNZ LAB_00434497
004344a1  8b0df49c4400              MOV ECX,dword ptr [s_SemiFinal_00449cf4]  ; s_SemiFinal_00449cf4, str="SemiFinal"
004344a7  8b15f89c4400              MOV EDX,dword ptr [s_Final_00449cf4+4]  ; s_Final_00449cf4+4, str="Final"
004344ad  8908                      MOV dword ptr [EAX],ECX
004344af  668b0dfc9c4400            MOV CX,word ptr [s_l_00449cf4+8]  ; s_l_00449cf4+8
004344b6  895004                    MOV dword ptr [EAX + local_1f4+0x1],EDX
004344b9  66894808                  MOV word ptr [EAX + local_1ef],CX
004344bd  eb2e                      JMP LAB_004344ed
LAB_004344bf:
004344bf  83f804                    CMP EAX,0x4
004344c2  7529                      JNZ LAB_004344ed
004344c4  8d84240c080000            LEA EAX,[ESP + 0x80c]
004344cb  83c0ff                    ADD EAX,-0x1
004344ce  8bff                      MOV EDI,EDI
LAB_004344d0:
004344d0  8a4801                    MOV CL,byte ptr [EAX + local_1f8]
004344d3  83c001                    ADD EAX,0x1
004344d6  84c9                      TEST CL,CL
004344d8  75f6                      JNZ LAB_004344d0
004344da  8b15ec9c4400              MOV EDX,dword ptr [s_Final_00449cec]  ; s_Final_00449cec, str="Final"
004344e0  668b0df09c4400            MOV CX,word ptr [s_l_00449cec+4]  ; s_l_00449cec+4
004344e7  8910                      MOV dword ptr [EAX],EDX
004344e9  66894804                  MOV word ptr [EAX + local_1f4+0x1],CX
LAB_004344ed:
004344ed  8d94240c080000            LEA EDX,[ESP + 0x80c]
004344f4  52                        PUSH EDX
004344f5  68d8994400                PUSH s_%s.lfr_004499d8  ; s_%s.lfr_004499d8, str="%s.lfr"
004344fa  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
004344ff  ffd6                      CALL ESI
00434501  83c40c                    ADD ESP,0xc
00434504  833de40b450000            CMP dword ptr [DAT_00450be4],0x0  ; DAT_00450be4
0043450b  c7056c0b450000000000      MOV dword ptr [DAT_00450b6c],0x0  ; DAT_00450b6c
00434515  7406                      JZ LAB_0043451d
00434517  892d700b4500              MOV dword ptr [DAT_00450b70],EBP  ; DAT_00450b70
LAB_0043451d:
0043451d  392d28d04400              CMP dword ptr [DAT_0044d028],EBP  ; DAT_0044d028
00434523  7541                      JNZ LAB_00434566
00434525  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0043452b  8b888423d804              MOV ECX,dword ptr [EAX + 0x4d82384]
00434531  83e902                    SUB ECX,0x2
00434534  51                        PUSH ECX
00434535  68fd000000                PUSH 0xfd
0043453a  e8312cfeff                CALL FUN_00417170  ; FUN_00417170
0043453f  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
00434544  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043454a  8b8a8423d804              MOV ECX,dword ptr [EDX + 0x4d82384]
00434550  83e903                    SUB ECX,0x3
00434553  83c408                    ADD ESP,0x8
00434556  3bc1                      CMP EAX,ECX
00434558  7511                      JNZ LAB_0043456b
0043455a  b863000000                MOV EAX,0x63
0043455f  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
00434564  eb05                      JMP LAB_0043456b
LAB_00434566:
00434566  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_0043456b:
0043456b  33ff                      XOR EDI,EDI
0043456d  8944241c                  MOV dword ptr [ESP + local_9e8],EAX
00434571  33ed                      XOR EBP,EBP
00434573  8db394010000              LEA ESI,[EBX + 0x194]
00434579  8da42400000000            LEA ESP,[ESP]
LAB_00434580:
00434580  807c2b0400                CMP byte ptr [EBX + EBP*0x1 + 0x4],0x0
00434585  0f8452010000              JZ LAB_004346dd
0043458b  8b3e                      MOV EDI,dword ptr [ESI]
0043458d  8b9f68030000              MOV EBX,dword ptr [EDI + 0x368]
00434593  8bcf                      MOV ECX,EDI
00434595  e8361cfdff                CALL FUN_004061d0  ; FUN_004061d0
0043459a  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
004345a0  899f68030000              MOV dword ptr [EDI + 0x368],EBX
004345a6  8b9390000000              MOV EDX,dword ptr [EBX + 0x90]
004345ac  dd5f58                    FSTP double ptr [EDI + 0x58]
004345af  d9ee                      FLDZ
004345b1  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
004345b7  dd5f60                    FSTP double ptr [EDI + 0x60]
004345ba  8b5c2414                  MOV EBX,dword ptr [ESP + local_9f0]
004345be  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
004345c4  dd5f68                    FSTP double ptr [EDI + 0x68]
004345c7  8b06                      MOV EAX,dword ptr [ESI]
004345c9  c78008030000f4010000      MOV dword ptr [EAX + 0x308],0x1f4
004345d3  8b0cadd0124500            MOV ECX,dword ptr [EBP*0x4 + DAT_004512d0]  ; DAT_004512d0
004345da  8b048d80d04400            MOV EAX,dword ptr [ECX*0x4 + DAT_0044d080]  ; DAT_0044d080
004345e1  8b16                      MOV EDX,dword ptr [ESI]
004345e3  8982fc020000              MOV dword ptr [EDX + 0x2fc],EAX
004345e9  8b06                      MOV EAX,dword ptr [ESI]
004345eb  8b88fc020000              MOV ECX,dword ptr [EAX + 0x2fc]
004345f1  8b7c241c                  MOV EDI,dword ptr [ESP + local_9e8]
004345f5  898800030000              MOV dword ptr [EAX + 0x300],ECX
004345fb  69ff90090000              IMUL EDI,EDI,0x990
00434601  8b06                      MOV EAX,dword ptr [ESI]
00434603  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
00434609  899004030000              MOV dword ptr [EAX + 0x304],EDX
0043460f  8b04add0124500            MOV EAX,dword ptr [EBP*0x4 + DAT_004512d0]  ; DAT_004512d0
00434616  8b1485a0d04400            MOV EDX,dword ptr [EAX*0x4 + DAT_0044d0a0]  ; DAT_0044d0a0
0043461d  8b0e                      MOV ECX,dword ptr [ESI]
0043461f  89913c030000              MOV dword ptr [ECX + 0x33c],EDX
00434625  8b04add0124500            MOV EAX,dword ptr [EBP*0x4 + DAT_004512d0]  ; DAT_004512d0
0043462c  8b0e                      MOV ECX,dword ptr [ESI]
0043462e  83c00a                    ADD EAX,0xa
00434631  898164030000              MOV dword ptr [ECX + 0x364],EAX
00434637  8b16                      MOV EDX,dword ptr [ESI]
00434639  c742084b000000            MOV dword ptr [EDX + 0x8],0x4b
00434640  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00434646  8b8438b05dd404            MOV EAX,dword ptr [EAX + EDI*0x1 + 0x4d45db0]
0043464d  99                        CDQ
0043464e  2bc2                      SUB EAX,EDX
00434650  d1f8                      SAR EAX,0x1
00434652  50                        PUSH EAX
00434653  68fe000000                PUSH 0xfe
00434658  e8132bfeff                CALL FUN_00417170  ; FUN_00417170
0043465d  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00434663  8bc8                      MOV ECX,EAX
00434665  8b843ab05dd404            MOV EAX,dword ptr [EDX + EDI*0x1 + 0x4d45db0]
0043466c  99                        CDQ
0043466d  83e203                    AND EDX,0x3
00434670  03c2                      ADD EAX,EDX
00434672  c1f802                    SAR EAX,0x2
00434675  03c8                      ADD ECX,EAX
00434677  8b06                      MOV EAX,dword ptr [ESI]
00434679  894810                    MOV dword ptr [EAX + 0x10],ECX
0043467c  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00434682  8b9439b85dd404            MOV EDX,dword ptr [ECX + EDI*0x1 + 0x4d45db8]
00434689  2b9439b45dd404            SUB EDX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
00434690  8d0439                    LEA EAX,[ECX + EDI*0x1]
00434693  52                        PUSH EDX
00434694  68ff000000                PUSH 0xff
00434699  e8d22afeff                CALL FUN_00417170  ; FUN_00417170
0043469e  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004346a4  8b16                      MOV EDX,dword ptr [ESI]
004346a6  83c410                    ADD ESP,0x10
004346a9  038439b45dd404            ADD EAX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
004346b0  894218                    MOV dword ptr [EDX + 0x18],EAX
004346b3  8b06                      MOV EAX,dword ptr [ESI]
004346b5  c7401400000000            MOV dword ptr [EAX + 0x14],0x0
004346bc  8b06                      MOV EAX,dword ptr [ESI]
004346be  db4010                    FILD dword ptr [EAX + 0x10]
004346c1  dd5858                    FSTP double ptr [EAX + 0x58]
004346c4  8b06                      MOV EAX,dword ptr [ESI]
004346c6  db4018                    FILD dword ptr [EAX + 0x18]
004346c9  dd5868                    FSTP double ptr [EAX + 0x68]
004346cc  8b0e                      MOV ECX,dword ptr [ESI]
004346ce  d9ee                      FLDZ
004346d0  dd5960                    FSTP double ptr [ECX + 0x60]
004346d3  8b16                      MOV EDX,dword ptr [ESI]
004346d5  89aa54030000              MOV dword ptr [EDX + 0x354],EBP
004346db  33ff                      XOR EDI,EDI
LAB_004346dd:
004346dd  83c501                    ADD EBP,0x1
004346e0  83c604                    ADD ESI,0x4
004346e3  83fd14                    CMP EBP,0x14
004346e6  0f8c94feffff              JL LAB_00434580
004346ec  893d240c4500              MOV dword ptr [DAT_00450c24],EDI  ; DAT_00450c24
004346f2  893d200c4500              MOV dword ptr [DAT_00450c20],EDI  ; DAT_00450c20
004346f8  893d1c0c4500              MOV dword ptr [DAT_00450c1c],EDI  ; DAT_00450c1c
004346fe  893d180c4500              MOV dword ptr [DAT_00450c18],EDI  ; DAT_00450c18
00434704  893d140c4500              MOV dword ptr [DAT_00450c14],EDI  ; DAT_00450c14
0043470a  893d100c4500              MOV dword ptr [DAT_00450c10],EDI  ; DAT_00450c10
00434710  893d0c0c4500              MOV dword ptr [DAT_00450c0c],EDI  ; DAT_00450c0c
00434716  893d080c4500              MOV dword ptr [DAT_00450c08],EDI  ; DAT_00450c08
0043471c  893d040c4500              MOV dword ptr [DAT_00450c04],EDI  ; DAT_00450c04
00434722  893d280c4500              MOV dword ptr [DAT_00450c28],EDI  ; DAT_00450c28
00434728  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043472e  33f6                      XOR ESI,ESI
00434730  39b98423d804              CMP dword ptr [ECX + 0x4d82384],EDI
00434736  7e17                      JLE LAB_0043474f
LAB_00434738:
00434738  56                        PUSH ESI
00434739  e8a279fdff                CALL FUN_0040c0e0  ; FUN_0040c0e0
0043473e  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00434744  83c601                    ADD ESI,0x1
00434747  3bb18423d804              CMP ESI,dword ptr [ECX + 0x4d82384]
0043474d  7ce9                      JL LAB_00434738
LAB_0043474f:
0043474f  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
00434754  83f863                    CMP EAX,0x63
00434757  740c                      JZ LAB_00434765
00434759  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043475f  50                        PUSH EAX
00434760  e8cb78fdff                CALL FUN_0040c030  ; FUN_0040c030
LAB_00434765:
00434765  893dbc0b4500              MOV dword ptr [DAT_00450bbc],EDI  ; DAT_00450bbc
0043476b  c70534d0440001000000      MOV dword ptr [DAT_0044d034],0x1  ; DAT_0044d034
00434775  be14000000                MOV ESI,0x14
0043477a  8dbbe4010000              LEA EDI,[EBX + 0x1e4]
LAB_00434780:
00434780  807c1e0400                CMP byte ptr [ESI + EBX*0x1 + 0x4],0x0
00434785  8d6b04                    LEA EBP,[EBX + 0x4]
00434788  7507                      JNZ LAB_00434791
0043478a  8b0f                      MOV ECX,dword ptr [EDI]
0043478c  e83f1afdff                CALL FUN_004061d0  ; FUN_004061d0
LAB_00434791:
00434791  83c601                    ADD ESI,0x1
00434794  83c704                    ADD EDI,0x4
00434797  81fe90010000              CMP ESI,0x190
0043479d  7ce1                      JL LAB_00434780
0043479f  8bcb                      MOV ECX,EBX
004347a1  e8cad4ffff                CALL FUN_00431c70  ; FUN_00431c70
004347a6  8d8394010000              LEA EAX,[EBX + 0x194]
004347ac  50                        PUSH EAX
004347ad  8b44242c                  MOV EAX,dword ptr [ESP + local_9dc]
004347b1  8b08                      MOV ECX,dword ptr [EAX]
004347b3  55                        PUSH EBP
004347b4  51                        PUSH ECX
004347b5  e8068b0000                CALL FUN_0043d2c0  ; FUN_0043d2c0
004347ba  8b7c241c                  MOV EDI,dword ptr [ESP + local_9f4]
004347be  83c40c                    ADD ESP,0xc
LAB_004347c1:
004347c1  8b742418                  MOV ESI,dword ptr [ESP + local_9ec]
LAB_004347c5:
004347c5  833f1c                    CMP dword ptr [EDI],0x1c
004347c8  0f85c4010000              JNZ LAB_00434992
004347ce  b8d4124500                MOV EAX,DAT_004512d4  ; DAT_004512d4
004347d3  8d8b98010000              LEA ECX,[EBX + 0x198]
004347d9  8da42400000000            LEA ESP,[ESP]
LAB_004347e0:
004347e0  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]  ; DAT_004512d0, DAT_004512e4
004347e3  83faff                    CMP EDX,-0x1
004347e6  7e20                      JLE LAB_00434808
004347e8  8b69fc                    MOV EBP,dword ptr [ECX + -0x4]
004347eb  8bad00030000              MOV EBP,dword ptr [EBP + 0x300]
004347f1  892c9580d04400            MOV dword ptr [EDX*0x4 + DAT_0044d080],EBP  ; DAT_0044d080
004347f8  8b69fc                    MOV EBP,dword ptr [ECX + -0x4]
004347fb  8bad3c030000              MOV EBP,dword ptr [EBP + 0x33c]
00434801  892c95a0d04400            MOV dword ptr [EDX*0x4 + DAT_0044d0a0],EBP  ; DAT_0044d0a0
LAB_00434808:
00434808  8b10                      MOV EDX,dword ptr [EAX]  ; DAT_004512d4, DAT_004512e8
0043480a  83faff                    CMP EDX,-0x1
0043480d  7e1e                      JLE LAB_0043482d
0043480f  8b29                      MOV EBP,dword ptr [ECX]
00434811  8bad00030000              MOV EBP,dword ptr [EBP + 0x300]
00434817  892c9580d04400            MOV dword ptr [EDX*0x4 + DAT_0044d080],EBP  ; DAT_0044d080
0043481e  8b29                      MOV EBP,dword ptr [ECX]
00434820  8bad3c030000              MOV EBP,dword ptr [EBP + 0x33c]
00434826  892c95a0d04400            MOV dword ptr [EDX*0x4 + DAT_0044d0a0],EBP  ; DAT_0044d0a0
LAB_0043482d:
0043482d  8b5004                    MOV EDX,dword ptr [EAX + 0x4]  ; DAT_004512d8, DAT_004512ec
00434830  83faff                    CMP EDX,-0x1
00434833  7e20                      JLE LAB_00434855
00434835  8b6904                    MOV EBP,dword ptr [ECX + 0x4]
00434838  8bad00030000              MOV EBP,dword ptr [EBP + 0x300]
0043483e  892c9580d04400            MOV dword ptr [EDX*0x4 + DAT_0044d080],EBP  ; DAT_0044d080
00434845  8b6904                    MOV EBP,dword ptr [ECX + 0x4]
00434848  8bad3c030000              MOV EBP,dword ptr [EBP + 0x33c]
0043484e  892c95a0d04400            MOV dword ptr [EDX*0x4 + DAT_0044d0a0],EBP  ; DAT_0044d0a0
LAB_00434855:
00434855  8b5008                    MOV EDX,dword ptr [EAX + 0x8]  ; DAT_004512dc, DAT_004512f0
00434858  83faff                    CMP EDX,-0x1
0043485b  7e20                      JLE LAB_0043487d
0043485d  8b6908                    MOV EBP,dword ptr [ECX + 0x8]
00434860  8bad00030000              MOV EBP,dword ptr [EBP + 0x300]
00434866  892c9580d04400            MOV dword ptr [EDX*0x4 + DAT_0044d080],EBP  ; DAT_0044d080
0043486d  8b6908                    MOV EBP,dword ptr [ECX + 0x8]
00434870  8bad3c030000              MOV EBP,dword ptr [EBP + 0x33c]
00434876  892c95a0d04400            MOV dword ptr [EDX*0x4 + DAT_0044d0a0],EBP  ; DAT_0044d0a0
LAB_0043487d:
0043487d  8b500c                    MOV EDX,dword ptr [EAX + 0xc]  ; DAT_004512e0, DAT_004512f4
00434880  83faff                    CMP EDX,-0x1
00434883  7e20                      JLE LAB_004348a5
00434885  8b690c                    MOV EBP,dword ptr [ECX + 0xc]
00434888  8bad00030000              MOV EBP,dword ptr [EBP + 0x300]
0043488e  892c9580d04400            MOV dword ptr [EDX*0x4 + DAT_0044d080],EBP  ; DAT_0044d080
00434895  8b690c                    MOV EBP,dword ptr [ECX + 0xc]
00434898  8bad3c030000              MOV EBP,dword ptr [EBP + 0x33c]
0043489e  892c95a0d04400            MOV dword ptr [EDX*0x4 + DAT_0044d0a0],EBP  ; DAT_0044d0a0
LAB_004348a5:
004348a5  83c014                    ADD EAX,0x14
004348a8  83c114                    ADD ECX,0x14
004348ab  3d24134500                CMP EAX,DAT_00451324  ; DAT_00451324
004348b0  0f8c2affffff              JL LAB_004347e0
004348b6  a1f80b4500                MOV EAX,[DAT_00450bf8]  ; DAT_00450bf8
004348bb  83f80a                    CMP EAX,0xa
004348be  7c1f                      JL LAB_004348df
004348c0  8304855c13450001          ADD dword ptr [EAX*0x4 + DAT_0045135c],0x1  ; DAT_0045135c
004348c8  833c855c13450006          CMP dword ptr [EAX*0x4 + DAT_0045135c],0x6  ; DAT_0045135c
004348d0  7540                      JNZ LAB_00434912
004348d2  c704855c13450007000000    MOV dword ptr [EAX*0x4 + DAT_0045135c],0x7  ; DAT_0045135c
004348dd  eb33                      JMP LAB_00434912
LAB_004348df:
004348df  6a02                      PUSH 0x2
004348e1  6800010000                PUSH 0x100
004348e6  e88528feff                CALL FUN_00417170  ; FUN_00417170
004348eb  8b0485c8134500            MOV EAX,dword ptr [EAX*0x4 + DAT_004513c8]  ; DAT_004513c8
004348f2  8304858413450001          ADD dword ptr [EAX*0x4 + DAT_00451384],0x1  ; DAT_00451384
004348fa  83c408                    ADD ESP,0x8
004348fd  833c858413450006          CMP dword ptr [EAX*0x4 + DAT_00451384],0x6  ; DAT_00451384
00434905  750b                      JNZ LAB_00434912
00434907  c704858413450007000000    MOV dword ptr [EAX*0x4 + DAT_00451384],0x7  ; DAT_00451384
LAB_00434912:
00434912  6890010000                PUSH 0x190
00434917  8d4304                    LEA EAX,[EBX + 0x4]
0043491a  6a00                      PUSH 0x0
0043491c  50                        PUSH EAX
0043491d  c7071a000000              MOV dword ptr [EDI],0x1a
00434923  e878070100                CALL memset  ; memset
00434928  83c40c                    ADD ESP,0xc
0043492b  83c8ff                    OR EAX,0xffffffff
0043492e  a3d0124500                MOV [DAT_004512d0],EAX  ; DAT_004512d0
00434933  a3d4124500                MOV [DAT_004512d4],EAX  ; DAT_004512d4
00434938  a3d8124500                MOV [DAT_004512d8],EAX  ; DAT_004512d8
0043493d  a3dc124500                MOV [DAT_004512dc],EAX  ; DAT_004512dc
00434942  a3e0124500                MOV [DAT_004512e0],EAX  ; DAT_004512e0
00434947  a3e4124500                MOV [DAT_004512e4],EAX  ; DAT_004512e4
0043494c  a3e8124500                MOV [DAT_004512e8],EAX  ; DAT_004512e8
00434951  a3ec124500                MOV [DAT_004512ec],EAX  ; DAT_004512ec
00434956  a3f0124500                MOV [DAT_004512f0],EAX  ; DAT_004512f0
0043495b  a3f4124500                MOV [DAT_004512f4],EAX  ; DAT_004512f4
00434960  a3f8124500                MOV [DAT_004512f8],EAX  ; DAT_004512f8
00434965  a3fc124500                MOV [DAT_004512fc],EAX  ; DAT_004512fc
0043496a  a300134500                MOV [DAT_00451300],EAX  ; DAT_00451300
0043496f  a304134500                MOV [DAT_00451304],EAX  ; DAT_00451304
00434974  a308134500                MOV [DAT_00451308],EAX  ; DAT_00451308
00434979  a30c134500                MOV [DAT_0045130c],EAX  ; DAT_0045130c
0043497e  a310134500                MOV [DAT_00451310],EAX  ; DAT_00451310
00434983  a314134500                MOV [DAT_00451314],EAX  ; DAT_00451314
00434988  a318134500                MOV [DAT_00451318],EAX  ; DAT_00451318
0043498d  a31c134500                MOV [DAT_0045131c],EAX  ; DAT_0045131c
LAB_00434992:
00434992  833f1d                    CMP dword ptr [EDI],0x1d
00434995  0f85f7000000              JNZ LAB_00434a92
0043499b  a1d8134500                MOV EAX,[DAT_004513d8]  ; DAT_004513d8
004349a0  83f832                    CMP EAX,0x32
004349a3  7d08                      JGE LAB_004349ad
004349a5  83c001                    ADD EAX,0x1
004349a8  a3d8134500                MOV [DAT_004513d8],EAX  ; DAT_004513d8
LAB_004349ad:
004349ad  83f814                    CMP EAX,0x14
004349b0  0f8edc000000              JLE LAB_00434a92
004349b6  83f815                    CMP EAX,0x15
004349b9  7511                      JNZ LAB_004349cc
004349bb  e840d7fcff                CALL FUN_00402100  ; FUN_00402100
004349c0  6a00                      PUSH 0x0
004349c2  b918564500                MOV ECX,DAT_00455618  ; DAT_00455618
004349c7  e864d0fcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_004349cc:
004349cc  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004349d2  56                        PUSH ESI
004349d3  6a00                      PUSH 0x0
004349d5  6a00                      PUSH 0x0
004349d7  6a0a                      PUSH 0xa
004349d9  6a0a                      PUSH 0xa
004349db  6a0a                      PUSH 0xa
004349dd  e82ea60000                CALL FUN_0043f010  ; FUN_0043f010
004349e2  8b15d4134500              MOV EDX,dword ptr [DAT_004513d4]  ; DAT_004513d4
004349e8  8b0495e0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
004349ef  8b048564134500            MOV EAX,dword ptr [EAX*0x4 + DAT_00451364]  ; DAT_00451364
004349f6  85c0                      TEST EAX,EAX
004349f8  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004349fe  56                        PUSH ESI
004349ff  6a00                      PUSH 0x0
00434a01  6a00                      PUSH 0x0
00434a03  7508                      JNZ LAB_00434a0d
00434a05  6a14                      PUSH 0x14
00434a07  6a16                      PUSH 0x16
00434a09  6a5d                      PUSH 0x5d
00434a0b  eb0b                      JMP LAB_00434a18
LAB_00434a0d:
00434a0d  83c00a                    ADD EAX,0xa
00434a10  50                        PUSH EAX
00434a11  6a18                      PUSH 0x18
00434a13  68a9000000                PUSH 0xa9
LAB_00434a18:
00434a18  e8f3a50000                CALL FUN_0043f010  ; FUN_0043f010
00434a1d  8b0dd4134500              MOV ECX,dword ptr [DAT_004513d4]  ; DAT_004513d4
00434a23  8b148de0d04400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d0e0]  ; DAT_0044d0e0
00434a2a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00434a30  8b0495c0d04400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d0c0]  ; DAT_0044d0c0
00434a37  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00434a3a  8b8afc060000              MOV ECX,dword ptr [EDX + 0x6fc]
00434a40  56                        PUSH ESI
00434a41  6a00                      PUSH 0x0
00434a43  6a00                      PUSH 0x0
00434a45  6aff                      PUSH -0x1
00434a47  6a31                      PUSH 0x31
00434a49  6a5a                      PUSH 0x5a
00434a4b  e8c0a50000                CALL FUN_0043f010  ; FUN_0043f010
00434a50  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00434a56  56                        PUSH ESI
00434a57  6a00                      PUSH 0x0
00434a59  6a00                      PUSH 0x0
00434a5b  6a13                      PUSH 0x13
00434a5d  68af000000                PUSH 0xaf
00434a62  6a17                      PUSH 0x17
00434a64  e8a7a50000                CALL FUN_0043f010  ; FUN_0043f010
00434a69  833db413450000            CMP dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
00434a70  7420                      JZ LAB_00434a92
00434a72  833dd813450032            CMP dword ptr [DAT_004513d8],0x32  ; DAT_004513d8
00434a79  7517                      JNZ LAB_00434a92
00434a7b  8bcb                      MOV ECX,EBX
00434a7d  c7070a000000              MOV dword ptr [EDI],0xa
00434a83  e8e8d1ffff                CALL FUN_00431c70  ; FUN_00431c70
00434a88  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
LAB_00434a92:
00434a92  8b8c24000a0000            MOV ECX,dword ptr [ESP + local_4]
00434a99  5f                        POP EDI
00434a9a  5e                        POP ESI
00434a9b  5d                        POP EBP
00434a9c  5b                        POP EBX
00434a9d  33cc                      XOR ECX,ESP
00434a9f  e80e060100                CALL __security_check_cookie  ; __security_check_cookie
00434aa4  81c4f4090000              ADD ESP,0x9f4
00434aaa  c20c00                    RET 0xc
