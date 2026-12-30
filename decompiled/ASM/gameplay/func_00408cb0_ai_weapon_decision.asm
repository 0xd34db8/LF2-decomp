; Function: ai_weapon_decision (FUN_00408cb0)
; Entry: 0x00408cb0
; Size: 2032 bytes

FUN_00408cb0:
00408cb0  83ec0c                    SUB ESP,0xc
00408cb3  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
00408cb8  56                        PUSH ESI
00408cb9  8bf1                      MOV ESI,ECX
00408cbb  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00408cc1  83c101                    ADD ECX,0x1
00408cc4  51                        PUSH ECX
00408cc5  6a28                      PUSH 0x28
00408cc7  89442414                  MOV dword ptr [ESP + local_4],EAX
00408ccb  e8a0e40000                CALL FUN_00417170  ; FUN_00417170
00408cd0  83c408                    ADD ESP,0x8
00408cd3  85c0                      TEST EAX,EAX
00408cd5  7e09                      JLE LAB_00408ce0
00408cd7  33c0                      XOR EAX,EAX
00408cd9  5e                        POP ESI
00408cda  83c40c                    ADD ESP,0xc
00408cdd  c21800                    RET 0x18
LAB_00408ce0:
00408ce0  53                        PUSH EBX
00408ce1  57                        PUSH EDI
00408ce2  8b7c2420                  MOV EDI,dword ptr [ESP + Stack[0x8]]
00408ce6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408ced  8b909c000000              MOV EDX,dword ptr [EAX + 0x9c]
00408cf3  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
00408cfa  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00408d00  8b91f4060000              MOV EDX,dword ptr [ECX + 0x6f4]
00408d06  33db                      XOR EBX,EBX
00408d08  8d8694010000              LEA EAX,[ESI + 0x194]
00408d0e  895c2410                  MOV dword ptr [ESP + local_8],EBX
00408d12  8954240c                  MOV dword ptr [ESP + local_c],EDX
00408d16  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00408d1a  55                        PUSH EBP
00408d1b  eb03                      JMP LAB_00408d20
LAB_00408d20:
00408d20  3bdf                      CMP EBX,EDI
00408d22  0f84b5000000              JZ LAB_00408ddd
00408d28  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
00408d2d  0f84aa000000              JZ LAB_00408ddd
00408d33  8b4c2424                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00408d37  8b09                      MOV ECX,dword ptr [ECX]
00408d39  83b96403000000            CMP dword ptr [ECX + 0x364],0x0
00408d40  0f8497000000              JZ LAB_00408ddd
00408d46  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00408d4a  8bac9694010000            MOV EBP,dword ptr [ESI + EDX*0x4 + 0x194]
00408d51  8b9564030000              MOV EDX,dword ptr [EBP + 0x364]
00408d57  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408d5e  3b9064030000              CMP EDX,dword ptr [EAX + 0x364]
00408d64  7577                      JNZ LAB_00408ddd
00408d66  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00408d6d  7e6e                      JLE LAB_00408ddd
00408d6f  8b442424                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00408d73  8b00                      MOV EAX,dword ptr [EAX]
00408d75  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00408d78  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00408d7e  69d278010000              IMUL EDX,EDX,0x178
00408d84  83bc02ac0700000e          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0xe
00408d8c  744f                      JZ LAB_00408ddd
00408d8e  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00408d91  52                        PUSH EDX
00408d92  e849a7ffff                CALL FUN_004034e0  ; FUN_004034e0
00408d97  83c404                    ADD ESP,0x4
00408d9a  83f802                    CMP EAX,0x2
00408d9d  7f3e                      JG LAB_00408ddd
00408d9f  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408da6  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
00408da9  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
00408dac  99                        CDQ
00408dad  33c2                      XOR EAX,EDX
00408daf  2bc2                      SUB EAX,EDX
00408db1  83f80f                    CMP EAX,0xf
00408db4  7d27                      JGE LAB_00408ddd
00408db6  8b4510                    MOV EAX,dword ptr [EBP + 0x10]
00408db9  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00408dbc  50                        PUSH EAX
00408dbd  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408dc4  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00408dc7  51                        PUSH ECX
00408dc8  52                        PUSH EDX
00408dc9  e8d2d3ffff                CALL FUN_004061a0  ; FUN_004061a0
00408dce  83c40c                    ADD ESP,0xc
00408dd1  85c0                      TEST EAX,EAX
00408dd3  7408                      JZ LAB_00408ddd
00408dd5  c744241401000000          MOV dword ptr [ESP + local_8],0x1
LAB_00408ddd:
00408ddd  8344242404                ADD dword ptr [ESP + Stack[0x8]],0x4
00408de2  83c301                    ADD EBX,0x1
00408de5  83fb14                    CMP EBX,0x14
00408de8  0f8c32ffffff              JL LAB_00408d20
00408dee  837c242802                CMP dword ptr [ESP + Stack[0xc]],0x2
00408df3  753b                      JNZ LAB_00408e30
00408df5  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
00408dfa  83c005                    ADD EAX,0x5
00408dfd  50                        PUSH EAX
00408dfe  6a29                      PUSH 0x29
00408e00  e86be30000                CALL FUN_00417170  ; FUN_00417170
00408e05  83c408                    ADD ESP,0x8
00408e08  85c0                      TEST EAX,EAX
00408e0a  7524                      JNZ LAB_00408e30
00408e0c  39442414                  CMP dword ptr [ESP + local_8],EAX
00408e10  7510                      JNZ LAB_00408e22
00408e12  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408e19  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
00408e20  eb0e                      JMP LAB_00408e30
LAB_00408e22:
00408e22  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408e29  c682d200000001            MOV byte ptr [EDX + 0xd2],0x1
LAB_00408e30:
00408e30  8b442410                  MOV EAX,dword ptr [ESP + local_c]
00408e34  83f864                    CMP EAX,0x64
00408e37  7418                      JZ LAB_00408e51
00408e39  83f865                    CMP EAX,0x65
00408e3c  7413                      JZ LAB_00408e51
00408e3e  83f878                    CMP EAX,0x78
00408e41  740e                      JZ LAB_00408e51
00408e43  83f879                    CMP EAX,0x79
00408e46  7409                      JZ LAB_00408e51
00408e48  83f87c                    CMP EAX,0x7c
00408e4b  0f8599010000              JNZ LAB_00408fea
LAB_00408e51:
00408e51  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00408e58  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00408e5c  dd4540                    FLD double ptr [EBP + 0x40]
00408e5f  8b9c8694010000            MOV EBX,dword ptr [ESI + EAX*0x4 + 0x194]
00408e66  e865c20300                CALL FUN_004450d0  ; FUN_004450d0
00408e6b  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
00408e6e  03c0                      ADD EAX,EAX
00408e70  2bc8                      SUB ECX,EAX
00408e72  2b4d10                    SUB ECX,dword ptr [EBP + 0x10]
00408e75  51                        PUSH ECX
00408e76  e865a6ffff                CALL FUN_004034e0  ; FUN_004034e0
00408e7b  83c404                    ADD ESP,0x4
00408e7e  83f873                    CMP EAX,0x73
00408e81  7d43                      JGE LAB_00408ec6
00408e83  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
00408e86  8bd5                      MOV EDX,EBP
00408e88  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
00408e8b  50                        PUSH EAX
00408e8c  e84fa6ffff                CALL FUN_004034e0  ; FUN_004034e0
00408e91  83c404                    ADD ESP,0x4
00408e94  83f806                    CMP EAX,0x6
00408e97  7d2d                      JGE LAB_00408ec6
00408e99  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00408e9f  83c103                    ADD ECX,0x3
00408ea2  51                        PUSH ECX
00408ea3  6a2a                      PUSH 0x2a
00408ea5  e8c6e20000                CALL FUN_00417170  ; FUN_00417170
00408eaa  83c408                    ADD ESP,0x8
00408ead  85c0                      TEST EAX,EAX
00408eaf  7515                      JNZ LAB_00408ec6
00408eb1  837c242c0e                CMP dword ptr [ESP + Stack[0x10]],0xe
00408eb6  740e                      JZ LAB_00408ec6
00408eb8  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408ebf  c682d100000001            MOV byte ptr [EDX + 0xd1],0x1
LAB_00408ec6:
00408ec6  837c24107c                CMP dword ptr [ESP + local_c],0x7c
00408ecb  7525                      JNZ LAB_00408ef2
00408ecd  a114f64400                MOV EAX,[DAT_0044f614]  ; DAT_0044f614
00408ed2  83c01e                    ADD EAX,0x1e
00408ed5  50                        PUSH EAX
00408ed6  6a2b                      PUSH 0x2b
00408ed8  e893e20000                CALL FUN_00417170  ; FUN_00417170
00408edd  83c408                    ADD ESP,0x8
00408ee0  85c0                      TEST EAX,EAX
00408ee2  750e                      JNZ LAB_00408ef2
00408ee4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408eeb  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
LAB_00408ef2:
00408ef2  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00408ef8  83c205                    ADD EDX,0x5
00408efb  52                        PUSH EDX
00408efc  6a2c                      PUSH 0x2c
00408efe  e86de20000                CALL FUN_00417170  ; FUN_00417170
00408f03  83c408                    ADD ESP,0x8
00408f06  85c0                      TEST EAX,EAX
00408f08  0f85dc000000              JNZ LAB_00408fea
00408f0e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408f15  398104040000              CMP dword ptr [ECX + 0x404],EAX
00408f1b  743f                      JZ LAB_00408f5c
00408f1d  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00408f21  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
00408f28  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
00408f2b  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
00408f2e  50                        PUSH EAX
00408f2f  e8aca5ffff                CALL FUN_004034e0  ; FUN_004034e0
00408f34  83c404                    ADD ESP,0x4
00408f37  3d96000000                CMP EAX,0x96
00408f3c  0f8fa8000000              JG LAB_00408fea
00408f42  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
00408f45  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
00408f48  50                        PUSH EAX
00408f49  e892a5ffff                CALL FUN_004034e0  ; FUN_004034e0
00408f4e  83c404                    ADD ESP,0x4
00408f51  3df0000000                CMP EAX,0xf0
00408f56  0f8f8e000000              JG LAB_00408fea
LAB_00408f5c:
00408f5c  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00408f60  8b949694010000            MOV EDX,dword ptr [ESI + EDX*0x4 + 0x194]
00408f67  8b5a10                    MOV EBX,dword ptr [EDX + 0x10]
00408f6a  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00408f6d  8bc3                      MOV EAX,EBX
00408f6f  2bc5                      SUB EAX,EBP
00408f71  50                        PUSH EAX
00408f72  e869a5ffff                CALL FUN_004034e0  ; FUN_004034e0
00408f77  83c404                    ADD ESP,0x4
00408f7a  3d58020000                CMP EAX,0x258
00408f7f  7d69                      JGE LAB_00408fea
00408f81  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00408f84  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00408f87  52                        PUSH EDX
00408f88  e853a5ffff                CALL FUN_004034e0  ; FUN_004034e0
00408f8d  83c404                    ADD ESP,0x4
00408f90  83f814                    CMP EAX,0x14
00408f93  7d55                      JGE LAB_00408fea
00408f95  3bdd                      CMP EBX,EBP
00408f97  7e20                      JLE LAB_00408fb9
00408f99  833d08f6440000            CMP dword ptr [DAT_0044f608],0x0  ; DAT_0044f608
00408fa0  7517                      JNZ LAB_00408fb9
00408fa2  8bc1                      MOV EAX,ECX
00408fa4  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
00408fab  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408fb2  c681c900000000            MOV byte ptr [ECX + 0xc9],0x0
LAB_00408fb9:
00408fb9  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00408fbd  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
00408fc4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408fcb  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00408fce  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
00408fd1  7d17                      JGE LAB_00408fea
00408fd3  8bc1                      MOV EAX,ECX
00408fd5  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
00408fdc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408fe3  c681c800000000            MOV byte ptr [ECX + 0xc8],0x0
LAB_00408fea:
00408fea  8b442410                  MOV EAX,dword ptr [ESP + local_c]
00408fee  3d96000000                CMP EAX,0x96
00408ff3  7407                      JZ LAB_00408ffc
00408ff5  3d97000000                CMP EAX,0x97
00408ffa  757e                      JNZ LAB_0040907a
LAB_00408ffc:
00408ffc  837c241400                CMP dword ptr [ESP + local_8],0x0
00409001  7577                      JNZ LAB_0040907a
00409003  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040900a  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040900e  dd4540                    FLD double ptr [EBP + 0x40]
00409011  8b9c9694010000            MOV EBX,dword ptr [ESI + EDX*0x4 + 0x194]
00409018  e8b3c00300                CALL FUN_004450d0  ; FUN_004450d0
0040901d  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
00409020  03c0                      ADD EAX,EAX
00409022  2bc8                      SUB ECX,EAX
00409024  2b4d10                    SUB ECX,dword ptr [EBP + 0x10]
00409027  51                        PUSH ECX
00409028  e8b3a4ffff                CALL FUN_004034e0  ; FUN_004034e0
0040902d  83c404                    ADD ESP,0x4
00409030  3d2c010000                CMP EAX,0x12c
00409035  7d43                      JGE LAB_0040907a
00409037  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
0040903a  8bd5                      MOV EDX,EBP
0040903c  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040903f  50                        PUSH EAX
00409040  e89ba4ffff                CALL FUN_004034e0  ; FUN_004034e0
00409045  83c404                    ADD ESP,0x4
00409048  83f806                    CMP EAX,0x6
0040904b  7d2d                      JGE LAB_0040907a
0040904d  8b0d18f64400              MOV ECX,dword ptr [DAT_0044f618]  ; DAT_0044f618
00409053  83c107                    ADD ECX,0x7
00409056  51                        PUSH ECX
00409057  6a2d                      PUSH 0x2d
00409059  e812e10000                CALL FUN_00417170  ; FUN_00417170
0040905e  83c408                    ADD ESP,0x8
00409061  85c0                      TEST EAX,EAX
00409063  7515                      JNZ LAB_0040907a
00409065  837c242c0e                CMP dword ptr [ESP + Stack[0x10]],0xe
0040906a  740e                      JZ LAB_0040907a
0040906c  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00409073  c682d100000001            MOV byte ptr [EDX + 0xd1],0x1
LAB_0040907a:
0040907a  8b442410                  MOV EAX,dword ptr [ESP + local_c]
0040907e  83f87a                    CMP EAX,0x7a
00409081  7409                      JZ LAB_0040908c
00409083  83f87b                    CMP EAX,0x7b
00409086  0f85ee030000              JNZ LAB_0040947a
LAB_0040908c:
0040908c  837c242811                CMP dword ptr [ESP + Stack[0xc]],0x11
00409091  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409098  c680d300000000            MOV byte ptr [EAX + 0xd3],0x0
0040909f  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004090a6  c681d200000000            MOV byte ptr [ECX + 0xd2],0x0
004090ad  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004090b4  c682d100000000            MOV byte ptr [EDX + 0xd1],0x0
004090bb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004090c2  c680ce00000000            MOV byte ptr [EAX + 0xce],0x0
004090c9  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004090d0  c681cd00000000            MOV byte ptr [ECX + 0xcd],0x0
004090d7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004090de  c682cf00000000            MOV byte ptr [EDX + 0xcf],0x0
004090e5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004090ec  c680d000000000            MOV byte ptr [EAX + 0xd0],0x0
004090f3  752e                      JNZ LAB_00409123
004090f5  837c243001                CMP dword ptr [ESP + Stack[0x14]],0x1
004090fa  7527                      JNZ LAB_00409123
004090fc  837c243400                CMP dword ptr [ESP + Stack[0x18]],0x0
00409101  7520                      JNZ LAB_00409123
00409103  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040910a  83780800                  CMP dword ptr [EAX + 0x8],0x0
0040910e  7413                      JZ LAB_00409123
00409110  5d                        POP EBP
00409111  5f                        POP EDI
00409112  5b                        POP EBX
00409113  c680d300000001            MOV byte ptr [EAX + 0xd3],0x1
0040911a  33c0                      XOR EAX,EAX
0040911c  5e                        POP ESI
0040911d  83c40c                    ADD ESP,0xc
00409120  c21800                    RET 0x18
LAB_00409123:
00409123  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040912a  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
00409131  8b6c2420                  MOV EBP,dword ptr [ESP + Stack[0x4]]
00409135  743b                      JZ LAB_00409172
00409137  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040913e  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
00409141  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
00409144  50                        PUSH EAX
00409145  e896a3ffff                CALL FUN_004034e0  ; FUN_004034e0
0040914a  83c404                    ADD ESP,0x4
0040914d  3d96000000                CMP EAX,0x96
00409152  0f8f3f030000              JG LAB_00409497
00409158  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040915b  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040915e  50                        PUSH EAX
0040915f  e87ca3ffff                CALL FUN_004034e0  ; FUN_004034e0
00409164  83c404                    ADD ESP,0x4
00409167  3df0000000                CMP EAX,0xf0
0040916c  0f8f25030000              JG LAB_00409497
LAB_00409172:
00409172  8b542418                  MOV EDX,dword ptr [ESP + local_4]
00409176  8b86d4070000              MOV EAX,dword ptr [ESI + 0x7d4]
0040917c  69d290090000              IMUL EDX,EDX,0x990
00409182  8b9c02b45dd404            MOV EBX,dword ptr [EDX + EAX*0x1 + 0x4d45db4]
00409189  03d0                      ADD EDX,EAX
0040918b  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
00409192  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
00409195  83c31e                    ADD EBX,0x1e
00409198  3bc3                      CMP EAX,EBX
0040919a  7c24                      JL LAB_004091c0
0040919c  8b92b85dd404              MOV EDX,dword ptr [EDX + 0x4d45db8]
004091a2  83ea1e                    SUB EDX,0x1e
004091a5  3bc2                      CMP EAX,EDX
004091a7  7d09                      JGE LAB_004091b2
004091a9  c681cd00000001            MOV byte ptr [ECX + 0xcd],0x1
004091b0  eb15                      JMP LAB_004091c7
LAB_004091b2:
004091b2  3b4118                    CMP EAX,dword ptr [ECX + 0x18]
004091b5  7e09                      JLE LAB_004091c0
004091b7  c681cd00000001            MOV byte ptr [ECX + 0xcd],0x1
004091be  eb07                      JMP LAB_004091c7
LAB_004091c0:
004091c0  c681ce00000001            MOV byte ptr [ECX + 0xce],0x1
LAB_004091c7:
004091c7  8bacae94010000            MOV EBP,dword ptr [ESI + EBP*0x4 + 0x194]
004091ce  8b5510                    MOV EDX,dword ptr [EBP + 0x10]
004091d1  81fa90010000              CMP EDX,0x190
004091d7  7d7c                      JGE LAB_00409255
004091d9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004091e0  817810c8000000            CMP dword ptr [EAX + 0x10],0xc8
004091e7  7d6c                      JGE LAB_00409255
004091e9  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
004091f0  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
004091f5  83c007                    ADD EAX,0x7
004091f8  50                        PUSH EAX
004091f9  6a2e                      PUSH 0x2e
004091fb  e870df0000                CALL FUN_00417170  ; FUN_00417170
00409200  83c408                    ADD ESP,0x8
00409203  85c0                      TEST EAX,EAX
00409205  750d                      JNZ LAB_00409214
00409207  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040920e  8881c9000000              MOV byte ptr [ECX + 0xc9],AL
LAB_00409214:
00409214  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040921a  83c205                    ADD EDX,0x5
0040921d  52                        PUSH EDX
0040921e  6a2f                      PUSH 0x2f
00409220  e84bdf0000                CALL FUN_00417170  ; FUN_00417170
00409225  83c408                    ADD ESP,0x8
00409228  85c0                      TEST EAX,EAX
0040922a  0f8567020000              JNZ LAB_00409497
00409230  837c242802                CMP dword ptr [ESP + Stack[0xc]],0x2
00409235  0f855c020000              JNZ LAB_00409497
0040923b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409242  5d                        POP EBP
00409243  5f                        POP EDI
00409244  5b                        POP EBX
00409245  c680d200000001            MOV byte ptr [EAX + 0xd2],0x1
0040924c  33c0                      XOR EAX,EAX
0040924e  5e                        POP ESI
0040924f  83c40c                    ADD ESP,0xc
00409252  c21800                    RET 0x18
LAB_00409255:
00409255  8b0d04f64400              MOV ECX,dword ptr [DAT_0044f604]  ; DAT_0044f604
0040925b  8d8170feffff              LEA EAX,[ECX + 0xfffffe70]
00409261  3bd0                      CMP EDX,EAX
00409263  7e7c                      JLE LAB_004092e1
00409265  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040926c  81c138ffffff              ADD ECX,0xffffff38
00409272  394810                    CMP dword ptr [EAX + 0x10],ECX
00409275  7e6a                      JLE LAB_004092e1
00409277  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
0040927e  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00409284  83c107                    ADD ECX,0x7
00409287  51                        PUSH ECX
00409288  6a30                      PUSH 0x30
0040928a  e8e1de0000                CALL FUN_00417170  ; FUN_00417170
0040928f  83c408                    ADD ESP,0x8
00409292  85c0                      TEST EAX,EAX
00409294  750d                      JNZ LAB_004092a3
00409296  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040929d  8882c8000000              MOV byte ptr [EDX + 0xc8],AL
LAB_004092a3:
004092a3  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
004092a8  83c005                    ADD EAX,0x5
004092ab  50                        PUSH EAX
004092ac  6a31                      PUSH 0x31
004092ae  e8bdde0000                CALL FUN_00417170  ; FUN_00417170
004092b3  83c408                    ADD ESP,0x8
004092b6  85c0                      TEST EAX,EAX
004092b8  0f85d9010000              JNZ LAB_00409497
004092be  837c242802                CMP dword ptr [ESP + Stack[0xc]],0x2
004092c3  0f85ce010000              JNZ LAB_00409497
004092c9  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004092d0  5d                        POP EBP
004092d1  5f                        POP EDI
004092d2  5b                        POP EBX
004092d3  c681d200000001            MOV byte ptr [ECX + 0xd2],0x1
004092da  5e                        POP ESI
004092db  83c40c                    ADD ESP,0xc
004092de  c21800                    RET 0x18
LAB_004092e1:
004092e1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004092e8  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
004092eb  8bc2                      MOV EAX,EDX
004092ed  2bc3                      SUB EAX,EBX
004092ef  50                        PUSH EAX
004092f0  e8eba1ffff                CALL FUN_004034e0  ; FUN_004034e0
004092f5  83c404                    ADD ESP,0x4
004092f8  3d5e010000                CMP EAX,0x15e
004092fd  0f8da3000000              JGE LAB_004093a6
00409303  8b4518                    MOV EAX,dword ptr [EBP + 0x18]
00409306  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00409309  50                        PUSH EAX
0040930a  e8d1a1ffff                CALL FUN_004034e0  ; FUN_004034e0
0040930f  83c404                    ADD ESP,0x4
00409312  83f846                    CMP EAX,0x46
00409315  0f8d8b000000              JGE LAB_004093a6
0040931b  3bd3                      CMP EDX,EBX
0040931d  7e2c                      JLE LAB_0040934b
0040931f  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
00409326  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040932c  83c104                    ADD ECX,0x4
0040932f  51                        PUSH ECX
00409330  6a32                      PUSH 0x32
00409332  e839de0000                CALL FUN_00417170  ; FUN_00417170
00409337  83c408                    ADD ESP,0x8
0040933a  85c0                      TEST EAX,EAX
0040933c  750d                      JNZ LAB_0040934b
0040933e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00409345  8882c8000000              MOV byte ptr [EDX + 0xc8],AL
LAB_0040934b:
0040934b  8b4c2420                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0040934f  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
00409356  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040935d  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00409360  3b4810                    CMP ECX,dword ptr [EAX + 0x10]
00409363  0f8f2e010000              JG LAB_00409497
00409369  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
00409370  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00409376  83c204                    ADD EDX,0x4
00409379  52                        PUSH EDX
0040937a  6a33                      PUSH 0x33
0040937c  e8efdd0000                CALL FUN_00417170  ; FUN_00417170
00409381  83c408                    ADD ESP,0x8
00409384  85c0                      TEST EAX,EAX
00409386  0f850b010000              JNZ LAB_00409497
0040938c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409393  5d                        POP EBP
00409394  5f                        POP EDI
00409395  5b                        POP EBX
00409396  c680c900000000            MOV byte ptr [EAX + 0xc9],0x0
0040939d  33c0                      XOR EAX,EAX
0040939f  5e                        POP ESI
004093a0  83c40c                    ADD ESP,0xc
004093a3  c21800                    RET 0x18
LAB_004093a6:
004093a6  837c242802                CMP dword ptr [ESP + Stack[0xc]],0x2
004093ab  7537                      JNZ LAB_004093e4
004093ad  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
004093b4  7507                      JNZ LAB_004093bd
004093b6  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
LAB_004093bd:
004093bd  8bb4be94010000            MOV ESI,dword ptr [ESI + EDI*0x4 + 0x194]
004093c4  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
004093cb  0f85c6000000              JNZ LAB_00409497
004093d1  5d                        POP EBP
004093d2  5f                        POP EDI
004093d3  5b                        POP EBX
004093d4  c686d000000001            MOV byte ptr [ESI + 0xd0],0x1
004093db  33c0                      XOR EAX,EAX
004093dd  5e                        POP ESI
004093de  83c40c                    ADD ESP,0xc
004093e1  c21800                    RET 0x18
LAB_004093e4:
004093e4  6a05                      PUSH 0x5
004093e6  6a34                      PUSH 0x34
004093e8  e883dd0000                CALL FUN_00417170  ; FUN_00417170
004093ed  83c408                    ADD ESP,0x8
004093f0  85c0                      TEST EAX,EAX
004093f2  0f859f000000              JNZ LAB_00409497
004093f8  39442434                  CMP dword ptr [ESP + Stack[0x18]],EAX
004093fc  0f8587000000              JNZ LAB_00409489
00409402  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409409  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0040940f  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
00409415  83f902                    CMP ECX,0x2
00409418  7405                      JZ LAB_0040941f
0040941a  83f922                    CMP ECX,0x22
0040941d  756a                      JNZ LAB_00409489
LAB_0040941f:
0040941f  81b80803000096000000      CMP dword ptr [EAX + 0x308],0x96
00409429  7e5e                      JLE LAB_00409489
0040942b  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00409431  83c203                    ADD EDX,0x3
00409434  52                        PUSH EDX
00409435  6a35                      PUSH 0x35
00409437  e834dd0000                CALL FUN_00417170  ; FUN_00417170
0040943c  83c408                    ADD ESP,0x8
0040943f  85c0                      TEST EAX,EAX
00409441  7e46                      JLE LAB_00409489
00409443  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00409447  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0040944e  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
00409455  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
00409458  3b5710                    CMP EDX,dword ptr [EDI + 0x10]
0040945b  7e16                      JLE LAB_00409473
0040945d  5d                        POP EBP
0040945e  c687d800000003            MOV byte ptr [EDI + 0xd8],0x3
00409465  5f                        POP EDI
00409466  5b                        POP EBX
00409467  b801000000                MOV EAX,0x1
0040946c  5e                        POP ESI
0040946d  83c40c                    ADD ESP,0xc
00409470  c21800                    RET 0x18
LAB_00409473:
00409473  c687d900000003            MOV byte ptr [EDI + 0xd9],0x3
LAB_0040947a:
0040947a  5d                        POP EBP
0040947b  5f                        POP EDI
0040947c  5b                        POP EBX
0040947d  b801000000                MOV EAX,0x1
00409482  5e                        POP ESI
00409483  83c40c                    ADD ESP,0xc
00409486  c21800                    RET 0x18
LAB_00409489:
00409489  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409490  c680d100000001            MOV byte ptr [EAX + 0xd1],0x1
LAB_00409497:
00409497  5d                        POP EBP
00409498  5f                        POP EDI
00409499  5b                        POP EBX
0040949a  33c0                      XOR EAX,EAX
0040949c  5e                        POP ESI
0040949d  83c40c                    ADD ESP,0xc
004094a0  c21800                    RET 0x18
