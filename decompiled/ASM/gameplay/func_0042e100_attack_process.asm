; Function: attack_process (FUN_0042e100)
; Entry: 0x0042e100
; Size: 14951 bytes

FUN_0042e100:
0042e100  55                        PUSH EBP
0042e101  8bec                      MOV EBP,ESP
0042e103  83e4f8                    AND ESP,0xfffffff8
0042e106  83ec6c                    SUB ESP,0x6c
0042e109  53                        PUSH EBX
0042e10a  8b5d08                    MOV EBX,dword ptr [EBP + Stack[0x4]]
0042e10d  56                        PUSH ESI
0042e10e  8bf1                      MOV ESI,ECX
0042e110  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e117  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
0042e11a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e120  69c978010000              IMUL ECX,ECX,0x178
0042e126  8d8c11a4070000            LEA ECX,[ECX + EDX*0x1 + 0x7a4]
0042e12d  33d2                      XOR EDX,EDX
0042e12f  3990e4020000              CMP dword ptr [EAX + 0x2e4],EDX
0042e135  57                        PUSH EDI
0042e136  894c2420                  MOV dword ptr [ESP + local_60],ECX
0042e13a  89542424                  MOV dword ptr [ESP + local_5c],EDX
0042e13e  0f8e77390000              JLE LAB_00431abb
0042e144  d9ee                      FLDZ
LAB_0042e146:
0042e146  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e14d  8b7c2420                  MOV EDI,dword ptr [ESP + local_60]
0042e151  0fbe8c10d0020000          MOVSX ECX,byte ptr [EAX + EDX*0x1 + 0x2d0]
0042e159  8bbf28010000              MOV EDI,dword ptr [EDI + 0x128]
0042e15f  83ef01                    SUB EDI,0x1
0042e162  3bcf                      CMP ECX,EDI
0042e164  894c241c                  MOV dword ptr [ESP + local_64],ECX
0042e168  0f8f4b390000              JG LAB_00431ab9
0042e16e  8bbc9080020000            MOV EDI,dword ptr [EAX + EDX*0x4 + 0x280]
0042e175  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e17c  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
0042e17f  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042e185  69d278010000              IMUL EDX,EDX,0x178
0042e18b  80bc18f000000000          CMP byte ptr [EAX + EBX*0x1 + 0xf0],0x0
0042e193  8d940aa4070000            LEA EDX,[EDX + ECX*0x1 + 0x7a4]
0042e19a  89542418                  MOV dword ptr [ESP + local_68],EDX
0042e19e  0f8ff7380000              JG LAB_00431a9b
0042e1a4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e1ab  80b8eb00000000            CMP byte ptr [EAX + 0xeb],0x0
0042e1b2  741a                      JZ LAB_0042e1ce
0042e1b4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e1bb  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042e1c1  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0042e1c8  0f84eb380000              JZ LAB_00431ab9
LAB_0042e1ce:
0042e1ce  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e1d5  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
0042e1d8  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e1de  69d278010000              IMUL EDX,EDX,0x178
0042e1e4  83bc022c08000002          CMP dword ptr [EDX + EAX*0x1 + 0x82c],0x2
0042e1ec  7546                      JNZ LAB_0042e234
0042e1ee  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e1f5  8b9190000000              MOV EDX,dword ptr [ECX + 0x90]
0042e1fb  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0042e202  39b88c000000              CMP dword ptr [EAX + 0x8c],EDI
0042e208  752a                      JNZ LAB_0042e234
0042e20a  8b9190000000              MOV EDX,dword ptr [ECX + 0x90]
0042e210  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0042e217  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
0042e21a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e220  69c978010000              IMUL ECX,ECX,0x178
0042e226  83bc115808000000          CMP dword ptr [ECX + EDX*0x1 + 0x858],0x0
0042e22e  0f8467380000              JZ LAB_00431a9b
LAB_0042e234:
0042e234  8b54241c                  MOV EDX,dword ptr [ESP + local_64]
0042e238  8b442420                  MOV EAX,dword ptr [ESP + local_60]
0042e23c  8d1492                    LEA EDX,[EDX + EDX*0x4]
0042e23f  c1e204                    SHL EDX,0x4
0042e242  039030010000              ADD EDX,dword ptr [EAX + 0x130]
0042e248  833a00                    CMP dword ptr [EDX],0x0
0042e24b  8954240c                  MOV dword ptr [ESP + local_74],EDX
0042e24f  754e                      JNZ LAB_0042e29f
0042e251  837a2c15                  CMP dword ptr [EDX + 0x2c],0x15
0042e255  7548                      JNZ LAB_0042e29f
0042e257  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e25e  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e261  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e267  69c978010000              IMUL ECX,ECX,0x178
0042e26d  83bc01ac07000012          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x12
0042e275  0f843e380000              JZ LAB_00431ab9
0042e27b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e282  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e285  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e28b  69c978010000              IMUL ECX,ECX,0x178
0042e291  83bc01ac07000013          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x13
0042e299  0f841a380000              JZ LAB_00431ab9
LAB_0042e29f:
0042e29f  833a05                    CMP dword ptr [EDX],0x5
0042e2a2  0f85d6000000              JNZ LAB_0042e37e
0042e2a8  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e2af  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042e2b6  0f8dc2000000              JGE LAB_0042e37e
0042e2bc  8b80a0000000              MOV EAX,dword ptr [EAX + 0xa0]
0042e2c2  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0042e2c9  39999c000000              CMP dword ptr [ECX + 0x9c],EBX
0042e2cf  8944241c                  MOV dword ptr [ESP + local_64],EAX
0042e2d3  0f85a5000000              JNZ LAB_0042e37e
0042e2d9  8bc1                      MOV EAX,ECX
0042e2db  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
0042e2de  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e2e4  69c978010000              IMUL ECX,ECX,0x178
0042e2ea  8b8c018c080000            MOV ECX,dword ptr [ECX + EAX*0x1 + 0x88c]
0042e2f1  85c9                      TEST ECX,ECX
0042e2f3  0f8e18010000              JLE LAB_0042e411
0042e2f9  397c241c                  CMP dword ptr [ESP + local_64],EDI
0042e2fd  0f840e010000              JZ LAB_0042e411
0042e303  8b02                      MOV EAX,dword ptr [EDX]
0042e305  89442428                  MOV dword ptr [ESP + local_58],EAX
0042e309  8b4204                    MOV EAX,dword ptr [EDX + 0x4]
0042e30c  8944242c                  MOV dword ptr [ESP + local_54],EAX
0042e310  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
0042e313  89442430                  MOV dword ptr [ESP + local_50],EAX
0042e317  8b420c                    MOV EAX,dword ptr [EDX + 0xc]
0042e31a  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0042e31d  89542438                  MOV dword ptr [ESP + local_48],EDX
0042e321  8d1489                    LEA EDX,[ECX + ECX*0x4]
0042e324  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e32b  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0042e331  c1e204                    SHL EDX,0x4
0042e334  89442434                  MOV dword ptr [ESP + local_4c],EAX
0042e338  b805000000                MOV EAX,0x5
0042e33d  8d8c11c8000000            LEA ECX,[ECX + EDX*0x1 + 0xc8]
LAB_0042e344:
0042e344  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
0042e347  89548428                  MOV dword ptr [ESP + EAX*0x4 + 0x28],EDX
0042e34b  8b11                      MOV EDX,dword ptr [ECX]
0042e34d  8954842c                  MOV dword ptr [ESP + EAX*0x4 + 0x2c],EDX
0042e351  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0042e354  89548430                  MOV dword ptr [ESP + EAX*0x4 + 0x30],EDX
0042e358  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0042e35b  89548434                  MOV dword ptr [ESP + EAX*0x4 + 0x34],EDX
0042e35f  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
0042e362  89548438                  MOV dword ptr [ESP + EAX*0x4 + 0x38],EDX
0042e366  83c005                    ADD EAX,0x5
0042e369  83c114                    ADD ECX,0x14
0042e36c  83f814                    CMP EAX,0x14
0042e36f  7cd3                      JL LAB_0042e344
0042e371  c744242800000000          MOV dword ptr [ESP + local_58],0x0
0042e379  e98b000000                JMP LAB_0042e409
LAB_0042e37e:
0042e37e  8b02                      MOV EAX,dword ptr [EDX]
0042e380  8b4a04                    MOV ECX,dword ptr [EDX + 0x4]
0042e383  89442428                  MOV dword ptr [ESP + local_58],EAX
0042e387  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
0042e38a  894c242c                  MOV dword ptr [ESP + local_54],ECX
0042e38e  8b4a0c                    MOV ECX,dword ptr [EDX + 0xc]
0042e391  89442430                  MOV dword ptr [ESP + local_50],EAX
0042e395  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0042e398  894c2434                  MOV dword ptr [ESP + local_4c],ECX
0042e39c  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
0042e39f  89442438                  MOV dword ptr [ESP + local_48],EAX
0042e3a3  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
0042e3a6  894c243c                  MOV dword ptr [ESP + local_44],ECX
0042e3aa  8b4a1c                    MOV ECX,dword ptr [EDX + 0x1c]
0042e3ad  89442440                  MOV dword ptr [ESP + local_40],EAX
0042e3b1  8b4220                    MOV EAX,dword ptr [EDX + 0x20]
0042e3b4  894c2444                  MOV dword ptr [ESP + local_3c],ECX
0042e3b8  8b4a24                    MOV ECX,dword ptr [EDX + 0x24]
0042e3bb  89442448                  MOV dword ptr [ESP + local_38],EAX
0042e3bf  8b4228                    MOV EAX,dword ptr [EDX + 0x28]
0042e3c2  894c244c                  MOV dword ptr [ESP + local_34],ECX
0042e3c6  8b4a2c                    MOV ECX,dword ptr [EDX + 0x2c]
0042e3c9  89442450                  MOV dword ptr [ESP + local_30],EAX
0042e3cd  8b4230                    MOV EAX,dword ptr [EDX + 0x30]
0042e3d0  894c2454                  MOV dword ptr [ESP + local_2c],ECX
0042e3d4  8b4a34                    MOV ECX,dword ptr [EDX + 0x34]
0042e3d7  89442458                  MOV dword ptr [ESP + local_28],EAX
0042e3db  8b4238                    MOV EAX,dword ptr [EDX + 0x38]
0042e3de  894c245c                  MOV dword ptr [ESP + local_24],ECX
0042e3e2  8b4a3c                    MOV ECX,dword ptr [EDX + 0x3c]
0042e3e5  89442460                  MOV dword ptr [ESP + local_20],EAX
0042e3e9  8b4240                    MOV EAX,dword ptr [EDX + 0x40]
0042e3ec  894c2464                  MOV dword ptr [ESP + local_1c],ECX
0042e3f0  8b4a44                    MOV ECX,dword ptr [EDX + 0x44]
0042e3f3  89442468                  MOV dword ptr [ESP + local_18],EAX
0042e3f7  8b4248                    MOV EAX,dword ptr [EDX + 0x48]
0042e3fa  894c246c                  MOV dword ptr [ESP + local_14],ECX
0042e3fe  8b4a4c                    MOV ECX,dword ptr [EDX + 0x4c]
0042e401  89442470                  MOV dword ptr [ESP + local_10],EAX
0042e405  894c2474                  MOV dword ptr [ESP + local_c],ECX
LAB_0042e409:
0042e409  8d542428                  LEA EDX,[ESP + 0x28]
0042e40d  8954240c                  MOV dword ptr [ESP + local_74],EDX
LAB_0042e411:
0042e411  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e418  83b82003000000            CMP dword ptr [EAX + 0x320],0x0
0042e41f  7e40                      JLE LAB_0042e461
0042e421  833a04                    CMP dword ptr [EDX],0x4
0042e424  753b                      JNZ LAB_0042e461
0042e426  c70200000000              MOV dword ptr [EDX],0x0
0042e42c  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e433  dc5140                    FCOM double ptr [ECX + 0x40]
0042e436  dfe0                      FNSTSW AX
0042e438  f6c405                    TEST AH,0x5
0042e43b  7a09                      JP LAB_0042e446
0042e43d  80b98000000001            CMP byte ptr [ECX + 0x80],0x1
0042e444  7413                      JZ LAB_0042e459
LAB_0042e446:
0042e446  dc5140                    FCOM double ptr [ECX + 0x40]
0042e449  dfe0                      FNSTSW AX
0042e44b  f6c441                    TEST AH,0x41
0042e44e  7511                      JNZ LAB_0042e461
0042e450  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
0042e457  7508                      JNZ LAB_0042e461
LAB_0042e459:
0042e459  8b4214                    MOV EAX,dword ptr [EDX + local_44]
0042e45c  f7d8                      NEG EAX
0042e45e  894214                    MOV dword ptr [EDX + local_44],EAX
LAB_0042e461:
0042e461  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e468  83b89800000002            CMP dword ptr [EAX + 0x98],0x2
0042e46f  0f85d4000000              JNZ LAB_0042e549
0042e475  833a00                    CMP dword ptr [EDX],0x0
0042e478  0f85cb000000              JNZ LAB_0042e549
0042e47e  8b889c000000              MOV ECX,dword ptr [EAX + 0x9c]
0042e484  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
0042e48b  39b8a0000000              CMP dword ptr [EAX + 0xa0],EDI
0042e491  0f85b2000000              JNZ LAB_0042e549
0042e497  83b898000000fe            CMP dword ptr [EAX + 0x98],-0x2
0042e49e  0f85a5000000              JNZ LAB_0042e549
0042e4a4  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e4ab  ddd8                      FSTP ST0
0042e4ad  8b829c000000              MOV EAX,dword ptr [EDX + 0x9c]
0042e4b3  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e4ba  c68408f00000002d          MOV byte ptr [EAX + ECX*0x1 + 0xf0],0x2d
0042e4c2  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e4c9  33c0                      XOR EAX,EAX
0042e4cb  898298000000              MOV dword ptr [EDX + 0x98],EAX
0042e4d1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e4d8  8b919c000000              MOV EDX,dword ptr [ECX + 0x9c]
0042e4de  c6840af00000001e          MOV byte ptr [EDX + ECX*0x1 + 0xf0],0x1e
0042e4e6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e4ed  8b919c000000              MOV EDX,dword ptr [ECX + 0x9c]
0042e4f3  8b8c9694010000            MOV ECX,dword ptr [ESI + EDX*0x4 + 0x194]
0042e4fa  6a06                      PUSH 0x6
0042e4fc  68ec000000                PUSH 0xec
0042e501  898198000000              MOV dword ptr [ECX + 0x98],EAX
0042e507  e8648cfeff                CALL FUN_00417170  ; FUN_00417170
0042e50c  dd0510894400              FLD double ptr [DAT_00448910]  ; DAT_00448910
0042e512  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e519  8b8a9c000000              MOV ECX,dword ptr [EDX + 0x9c]
0042e51f  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0042e526  894270                    MOV dword ptr [EDX + 0x70],EAX
0042e529  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e530  8b889c000000              MOV ECX,dword ptr [EAX + 0x9c]
0042e536  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0042e53d  dd5a48                    FSTP double ptr [EDX + 0x48]
0042e540  8b542414                  MOV EDX,dword ptr [ESP + local_74]
0042e544  d9ee                      FLDZ
0042e546  83c408                    ADD ESP,0x8
LAB_0042e549:
0042e549  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e550  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042e556  83b9f806000002            CMP dword ptr [ECX + 0x6f8],0x2
0042e55d  751c                      JNZ LAB_0042e57b
0042e55f  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042e563  8b4114                    MOV EAX,dword ptr [ECX + local_44]
0042e566  99                        CDQ
0042e567  2bc2                      SUB EAX,EDX
0042e569  d1f8                      SAR EAX,0x1
0042e56b  894114                    MOV dword ptr [ECX + local_44],EAX
0042e56e  8b4118                    MOV EAX,dword ptr [ECX + local_40]
0042e571  99                        CDQ
0042e572  2bc2                      SUB EAX,EDX
0042e574  d1f8                      SAR EAX,0x1
0042e576  894118                    MOV dword ptr [ECX + local_40],EAX
0042e579  8bd1                      MOV EDX,ECX
LAB_0042e57b:
0042e57b  833a09                    CMP dword ptr [EDX],0x9
0042e57e  c744241c00000000          MOV dword ptr [ESP + local_64],0x0
0042e586  0f8582000000              JNZ LAB_0042e60e
0042e58c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e593  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042e599  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0042e5a0  743f                      JZ LAB_0042e5e1
0042e5a2  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e5a5  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e5ab  69c978010000              IMUL ECX,ECX,0x178
0042e5b1  81bc01ac070000ea030000    CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x3ea
0042e5bc  7423                      JZ LAB_0042e5e1
0042e5be  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e5c5  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e5c8  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e5ce  69c978010000              IMUL ECX,ECX,0x178
0042e5d4  81bc01ac070000d0070000    CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x7d0
0042e5df  752d                      JNZ LAB_0042e60e
LAB_0042e5e1:
0042e5e1  c70200000000              MOV dword ptr [EDX],0x0
0042e5e7  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e5ee  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0042e5f4  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042e5fb  751f                      JNZ LAB_0042e61c
0042e5fd  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e604  c781fc02000000000000      MOV dword ptr [ECX + 0x2fc],0x0
LAB_0042e60e:
0042e60e  8b12                      MOV EDX,dword ptr [EDX]
0042e610  85d2                      TEST EDX,EDX
0042e612  0f85561f0000              JNZ LAB_0043056e
0042e618  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
LAB_0042e61c:
0042e61c  8b4a40                    MOV ECX,dword ptr [EDX + local_18]
0042e61f  83f964                    CMP ECX,0x64
0042e622  894c2410                  MOV dword ptr [ESP + local_70],ECX
0042e626  0f84e6010000              JZ LAB_0042e812
0042e62c  8b442418                  MOV EAX,dword ptr [ESP + local_68]
0042e630  8b4008                    MOV EAX,dword ptr [EAX + 0x8]
0042e633  83f808                    CMP EAX,0x8
0042e636  0f84d6010000              JZ LAB_0042e812
0042e63c  83f80b                    CMP EAX,0xb
0042e63f  0f84cd010000              JZ LAB_0042e812
0042e645  83f80c                    CMP EAX,0xc
0042e648  0f84c4010000              JZ LAB_0042e812
0042e64e  83f80d                    CMP EAX,0xd
0042e651  0f84bb010000              JZ LAB_0042e812
0042e657  83f80e                    CMP EAX,0xe
0042e65a  0f84b2010000              JZ LAB_0042e812
0042e660  83f810                    CMP EAX,0x10
0042e663  0f84a9010000              JZ LAB_0042e812
0042e669  83f812                    CMP EAX,0x12
0042e66c  0f84a0010000              JZ LAB_0042e812
0042e672  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e679  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042e67f  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
0042e685  83f925                    CMP ECX,0x25
0042e688  894c2414                  MOV dword ptr [ESP + local_6c],ECX
0042e68c  755e                      JNZ LAB_0042e6ec
0042e68e  83b8b80000000f            CMP dword ptr [EAX + 0xb8],0xf
0042e695  7f55                      JG LAB_0042e6ec
0042e697  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042e69b  8b4a2c                    MOV ECX,dword ptr [EDX + local_2c]
0042e69e  b867666666                MOV EAX,0x66666667
0042e6a3  f7e9                      IMUL ECX
0042e6a5  c1fa02                    SAR EDX,0x2
0042e6a8  8bc2                      MOV EAX,EDX
0042e6aa  c1e81f                    SHR EAX,0x1f
0042e6ad  03c2                      ADD EAX,EDX
0042e6af  83f802                    CMP EAX,0x2
0042e6b2  7434                      JZ LAB_0042e6e8
0042e6b4  83f803                    CMP EAX,0x3
0042e6b7  742f                      JZ LAB_0042e6e8
0042e6b9  83f902                    CMP ECX,0x2
0042e6bc  742a                      JZ LAB_0042e6e8
0042e6be  83f903                    CMP ECX,0x3
0042e6c1  7425                      JZ LAB_0042e6e8
0042e6c3  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e6ca  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e6d0  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0042e6d6  3dd6000000                CMP EAX,0xd6
0042e6db  740b                      JZ LAB_0042e6e8
0042e6dd  3dd0000000                CMP EAX,0xd0
0042e6e2  0f850a170000              JNZ LAB_0042fdf2
LAB_0042e6e8:
0042e6e8  8b4c2414                  MOV ECX,dword ptr [ESP + local_6c]
LAB_0042e6ec:
0042e6ec  83f906                    CMP ECX,0x6
0042e6ef  0f85d9000000              JNZ LAB_0042e7ce
0042e6f5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e6fc  83b8b800000001            CMP dword ptr [EAX + 0xb8],0x1
0042e703  0f8fc5000000              JG LAB_0042e7ce
0042e709  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042e70d  8b492c                    MOV ECX,dword ptr [ECX + local_2c]
0042e710  b867666666                MOV EAX,0x66666667
0042e715  f7e9                      IMUL ECX
0042e717  c1fa02                    SAR EDX,0x2
0042e71a  8bc2                      MOV EAX,EDX
0042e71c  c1e81f                    SHR EAX,0x1f
0042e71f  03c2                      ADD EAX,EDX
0042e721  83f802                    CMP EAX,0x2
0042e724  0f84a4000000              JZ LAB_0042e7ce
0042e72a  83f803                    CMP EAX,0x3
0042e72d  0f849b000000              JZ LAB_0042e7ce
0042e733  83f902                    CMP ECX,0x2
0042e736  0f8492000000              JZ LAB_0042e7ce
0042e73c  83f903                    CMP ECX,0x3
0042e73f  0f8489000000              JZ LAB_0042e7ce
0042e745  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e74c  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e752  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0042e758  3dd6000000                CMP EAX,0xd6
0042e75d  746f                      JZ LAB_0042e7ce
0042e75f  3dd0000000                CMP EAX,0xd0
0042e764  7468                      JZ LAB_0042e7ce
0042e766  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e76d  83787014                  CMP dword ptr [EAX + 0x70],0x14
0042e771  0f8c7b160000              JL LAB_0042fdf2
0042e777  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e77a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e780  69c978010000              IMUL ECX,ECX,0x178
0042e786  83bc11ac07000005          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x5
0042e78e  0f845e160000              JZ LAB_0042fdf2
0042e794  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e797  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e79d  69c978010000              IMUL ECX,ECX,0x178
0042e7a3  83bc11ac07000004          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x4
0042e7ab  0f8441160000              JZ LAB_0042fdf2
0042e7b1  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042e7b4  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e7ba  69c978010000              IMUL ECX,ECX,0x178
0042e7c0  83bc11ac07000007          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x7
0042e7c8  0f8424160000              JZ LAB_0042fdf2
LAB_0042e7ce:
0042e7ce  837c241434                CMP dword ptr [ESP + local_6c],0x34
0042e7d3  7535                      JNZ LAB_0042e80a
0042e7d5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e7dc  83b8b80000000f            CMP dword ptr [EAX + 0xb8],0xf
0042e7e3  7f25                      JG LAB_0042e80a
0042e7e5  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e7ec  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042e7f2  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0042e7f8  3dd6000000                CMP EAX,0xd6
0042e7fd  740b                      JZ LAB_0042e80a
0042e7ff  3dd0000000                CMP EAX,0xd0
0042e804  0f85e8150000              JNZ LAB_0042fdf2
LAB_0042e80a:
0042e80a  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042e80e  8b4c2410                  MOV ECX,dword ptr [ESP + local_70]
LAB_0042e812:
0042e812  8b442418                  MOV EAX,dword ptr [ESP + local_68]
0042e816  83780807                  CMP dword ptr [EAX + 0x8],0x7
0042e81a  7561                      JNZ LAB_0042e87d
0042e81c  83f93c                    CMP ECX,0x3c
0042e81f  7f5c                      JG LAB_0042e87d
0042e821  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e828  8a8080000000              MOV AL,byte ptr [EAX + 0x80]
0042e82e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e835  3a8180000000              CMP AL,byte ptr [ECX + 0x80]
0042e83b  7533                      JNZ LAB_0042e870
0042e83d  837a1400                  CMP dword ptr [EDX + local_44],0x0
0042e841  7c2d                      JL LAB_0042e870
0042e843  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e84a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042e850  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0042e856  83f87c                    CMP EAX,0x7c
0042e859  7415                      JZ LAB_0042e870
0042e85b  3ddc000000                CMP EAX,0xdc
0042e860  740e                      JZ LAB_0042e870
0042e862  3ddd000000                CMP EAX,0xdd
0042e867  7407                      JZ LAB_0042e870
0042e869  3dde000000                CMP EAX,0xde
0042e86e  750d                      JNZ LAB_0042e87d
LAB_0042e870:
0042e870  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0042e877  0f8f75150000              JG LAB_0042fdf2
LAB_0042e87d:
0042e87d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e884  c780b80000002d000000      MOV dword ptr [EAX + 0xb8],0x2d
0042e88e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e895  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042e89b  81baf40600002c010000      CMP dword ptr [EDX + 0x6f4],0x12c
0042e8a5  8bc1                      MOV EAX,ECX
0042e8a7  0f8417320000              JZ LAB_00431ac4
0042e8ad  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042e8b3  8b89f8060000              MOV ECX,dword ptr [ECX + 0x6f8]
0042e8b9  83f906                    CMP ECX,0x6
0042e8bc  894c2410                  MOV dword ptr [ESP + local_70],ECX
0042e8c0  0f842d010000              JZ LAB_0042e9f3
0042e8c6  8b8040030000              MOV EAX,dword ptr [EAX + 0x340]
0042e8cc  85c0                      TEST EAX,EAX
0042e8ce  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042e8d2  8b4a44                    MOV ECX,dword ptr [EDX + local_14]
0042e8d5  89442414                  MOV dword ptr [ESP + local_6c],EAX
0042e8d9  7e0c                      JLE LAB_0042e8e7
0042e8db  8bc1                      MOV EAX,ECX
0042e8dd  6bc064                    IMUL EAX,EAX,0x64
0042e8e0  99                        CDQ
0042e8e1  f77c2414                  IDIV dword ptr [ESP + local_6c]
0042e8e5  8bc8                      MOV ECX,EAX
LAB_0042e8e7:
0042e8e7  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e8ee  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
0042e8f4  85d2                      TEST EDX,EDX
0042e8f6  7e5d                      JLE LAB_0042e955
0042e8f8  3bca                      CMP ECX,EDX
0042e8fa  7c59                      JL LAB_0042e955
0042e8fc  837c241000                CMP dword ptr [ESP + local_70],0x0
0042e901  7552                      JNZ LAB_0042e955
0042e903  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
0042e90a  7549                      JNZ LAB_0042e955
0042e90c  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e913  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
0042e919  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0042e920  ba01000000                MOV EDX,0x1
0042e925  019058030000              ADD dword ptr [EAX + 0x358],EDX
0042e92b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e932  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0042e938  85c0                      TEST EAX,EAX
0042e93a  7e19                      JLE LAB_0042e955
0042e93c  83f803                    CMP EAX,0x3
0042e93f  7d14                      JGE LAB_0042e955
0042e941  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e948  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0042e94e  011485601b4500            ADD dword ptr [EAX*0x4 + DAT_00451b60],EDX  ; DAT_00451b60
LAB_0042e955:
0042e955  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e95c  2988fc020000              SUB dword ptr [EAX + 0x2fc],ECX
0042e962  b855555555                MOV EAX,0x55555555
0042e967  f7e9                      IMUL ECX
0042e969  2bd1                      SUB EDX,ECX
0042e96b  d1fa                      SAR EDX,0x1
0042e96d  8bc2                      MOV EAX,EDX
0042e96f  c1e81f                    SHR EAX,0x1f
0042e972  03c2                      ADD EAX,EDX
0042e974  8bd0                      MOV EDX,EAX
0042e976  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e97d  019000030000              ADD dword ptr [EAX + 0x300],EDX
0042e983  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e98a  01884c030000              ADD dword ptr [EAX + 0x34c],ECX
0042e990  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e997  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042e99d  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042e9a4  7523                      JNZ LAB_0042e9c9
0042e9a6  83baf4020000ff            CMP dword ptr [EDX + 0x2f4],-0x1
0042e9ad  751a                      JNZ LAB_0042e9c9
0042e9af  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042e9b6  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
0042e9bc  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0042e9c3  018848030000              ADD dword ptr [EAX + 0x348],ECX
LAB_0042e9c9:
0042e9c9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e9d0  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0042e9d6  85c0                      TEST EAX,EAX
0042e9d8  7e19                      JLE LAB_0042e9f3
0042e9da  83f803                    CMP EAX,0x3
0042e9dd  7d14                      JGE LAB_0042e9f3
0042e9df  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e9e6  8b8244030000              MOV EAX,dword ptr [EDX + 0x344]
0042e9ec  010c85681b4500            ADD dword ptr [EAX*0x4 + DAT_00451b68],ECX  ; DAT_00451b68
LAB_0042e9f3:
0042e9f3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042e9fa  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0042ea01  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042ea05  7e06                      JLE LAB_0042ea0d
0042ea07  83792c04                  CMP dword ptr [ECX + local_2c],0x4
0042ea0b  750a                      JNZ LAB_0042ea17
LAB_0042ea0d:
0042ea0d  c780b000000050000000      MOV dword ptr [EAX + 0xb0],0x50
LAB_0042ea17:
0042ea17  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ea1e  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042ea24  8b82f8060000              MOV EAX,dword ptr [EDX + 0x6f8]
0042ea2a  83f801                    CMP EAX,0x1
0042ea2d  740f                      JZ LAB_0042ea3e
0042ea2f  83f802                    CMP EAX,0x2
0042ea32  740a                      JZ LAB_0042ea3e
0042ea34  83f804                    CMP EAX,0x4
0042ea37  7405                      JZ LAB_0042ea3e
0042ea39  83f806                    CMP EAX,0x6
0042ea3c  7527                      JNZ LAB_0042ea65
LAB_0042ea3e:
0042ea3e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ea45  8b5144                    MOV EDX,dword ptr [ECX + local_14]
0042ea48  29901c030000              SUB dword ptr [EAX + 0x31c],EDX
0042ea4e  83794064                  CMP dword ptr [ECX + local_18],0x64
0042ea52  7511                      JNZ LAB_0042ea65
0042ea54  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ea5b  c7801c030000ffffffff      MOV dword ptr [EAX + 0x31c],0xffffffff
LAB_0042ea65:
0042ea65  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ea6c  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042ea72  83b8f806000002            CMP dword ptr [EAX + 0x6f8],0x2
0042ea79  7506                      JNZ LAB_0042ea81
0042ea7b  83791c28                  CMP dword ptr [ECX + local_3c],0x28
0042ea7f  7e0b                      JLE LAB_0042ea8c
LAB_0042ea81:
0042ea81  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ea88  83402001                  ADD dword ptr [EAX + 0x20],0x1
LAB_0042ea8c:
0042ea8c  8b491c                    MOV ECX,dword ptr [ECX + local_3c]
0042ea8f  85c9                      TEST ECX,ECX
0042ea91  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ea98  7509                      JNZ LAB_0042eaa3
0042ea9a  8380b000000014            ADD dword ptr [EAX + 0xb0],0x14
0042eaa1  eb06                      JMP LAB_0042eaa9
LAB_0042eaa3:
0042eaa3  0188b0000000              ADD dword ptr [EAX + 0xb0],ECX
LAB_0042eaa9:
0042eaa9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eab0  8b4878                    MOV ECX,dword ptr [EAX + 0x78]
0042eab3  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042eab9  69c978010000              IMUL ECX,ECX,0x178
0042eabf  83bc11ac0700000d          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xd
0042eac7  7439                      JZ LAB_0042eb02
0042eac9  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
0042eacc  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042ead2  69c978010000              IMUL ECX,ECX,0x178
0042ead8  83bc11ac0700000c          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xc
0042eae0  7420                      JZ LAB_0042eb02
0042eae2  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042eae8  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
0042eaee  83f801                    CMP EAX,0x1
0042eaf1  740f                      JZ LAB_0042eb02
0042eaf3  83f804                    CMP EAX,0x4
0042eaf6  740a                      JZ LAB_0042eb02
0042eaf8  83f806                    CMP EAX,0x6
0042eafb  7405                      JZ LAB_0042eb02
0042eafd  83f802                    CMP EAX,0x2
0042eb00  7511                      JNZ LAB_0042eb13
LAB_0042eb02:
0042eb02  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eb09  c782b000000050000000      MOV dword ptr [EDX + 0xb0],0x50
LAB_0042eb13:
0042eb13  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eb1a  8b88b0000000              MOV ECX,dword ptr [EAX + 0xb0]
0042eb20  83f93c                    CMP ECX,0x3c
0042eb23  7e1e                      JLE LAB_0042eb43
0042eb25  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042eb2b  83baf806000003            CMP dword ptr [EDX + 0x6f8],0x3
0042eb32  740f                      JZ LAB_0042eb43
0042eb34  c780b000000050000000      MOV dword ptr [EAX + 0xb0],0x50
0042eb3e  e92a010000                JMP LAB_0042ec6d
LAB_0042eb43:
0042eb43  83f928                    CMP ECX,0x28
0042eb46  7e50                      JLE LAB_0042eb98
0042eb48  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042eb4e  83baf806000003            CMP dword ptr [EDX + 0x6f8],0x3
0042eb55  7441                      JZ LAB_0042eb98
0042eb57  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eb5e  c74070e2000000            MOV dword ptr [EAX + 0x70],0xe2
0042eb65  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eb6c  c781b00000003c000000      MOV dword ptr [ECX + 0xb0],0x3c
0042eb76  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eb7d  837a1400                  CMP dword ptr [EDX + 0x14],0x0
0042eb81  0f8de6000000              JGE LAB_0042ec6d
0042eb87  8bc2                      MOV EAX,EDX
0042eb89  c780b000000050000000      MOV dword ptr [EAX + 0xb0],0x50
0042eb93  e9d5000000                JMP LAB_0042ec6d
LAB_0042eb98:
0042eb98  83f914                    CMP ECX,0x14
0042eb9b  7e64                      JLE LAB_0042ec01
0042eb9d  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042eba3  83baf806000003            CMP dword ptr [EDX + 0x6f8],0x3
0042ebaa  7455                      JZ LAB_0042ec01
0042ebac  8a9080000000              MOV DL,byte ptr [EAX + 0x80]
0042ebb2  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042ebb9  33c0                      XOR EAX,EAX
0042ebbb  3a9180000000              CMP DL,byte ptr [ECX + 0x80]
0042ebc1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ebc8  0f94c0                    SETZ AL
0042ebcb  8d8400de000000            LEA EAX,[EAX + EAX*0x1 + 0xde]
0042ebd2  894170                    MOV dword ptr [ECX + 0x70],EAX
0042ebd5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ebdc  c782b000000028000000      MOV dword ptr [EDX + 0xb0],0x28
0042ebe6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ebed  83781400                  CMP dword ptr [EAX + 0x14],0x0
0042ebf1  7d7a                      JGE LAB_0042ec6d
0042ebf3  8bc8                      MOV ECX,EAX
0042ebf5  c781b000000050000000      MOV dword ptr [ECX + 0xb0],0x50
0042ebff  eb6c                      JMP LAB_0042ec6d
LAB_0042ec01:
0042ec01  85c9                      TEST ECX,ECX
0042ec03  7e68                      JLE LAB_0042ec6d
0042ec05  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042ec0b  83baf806000003            CMP dword ptr [EDX + 0x6f8],0x3
0042ec12  7459                      JZ LAB_0042ec6d
0042ec14  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ec1b  c74070dc000000            MOV dword ptr [EAX + 0x70],0xdc
0042ec22  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ec29  c781b000000014000000      MOV dword ptr [ECX + 0xb0],0x14
0042ec33  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ec3a  837a1400                  CMP dword ptr [EDX + 0x14],0x0
0042ec3e  7d2d                      JGE LAB_0042ec6d
0042ec40  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042ec47  8bc2                      MOV EAX,EDX
0042ec49  8a9080000000              MOV DL,byte ptr [EAX + 0x80]
0042ec4f  33c0                      XOR EAX,EAX
0042ec51  3a9180000000              CMP DL,byte ptr [ECX + 0x80]
0042ec57  0f94c0                    SETZ AL
0042ec5a  8d8400de000000            LEA EAX,[EAX + EAX*0x1 + 0xde]
0042ec61  8bc8                      MOV ECX,EAX
0042ec63  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ec6a  894870                    MOV dword ptr [EAX + 0x70],ECX
LAB_0042ec6d:
0042ec6d  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042ec74  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0042ec7a  83b8f806000003            CMP dword ptr [EAX + 0x6f8],0x3
0042ec81  751c                      JNZ LAB_0042ec9f
0042ec83  8b80ac000000              MOV EAX,dword ptr [EAX + 0xac]
0042ec89  83f8ff                    CMP EAX,-0x1
0042ec8c  7e11                      JLE LAB_0042ec9f
0042ec8e  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0042ec91  ddd8                      FSTP ST0
0042ec93  50                        PUSH EAX
0042ec94  52                        PUSH EDX
0042ec95  e81683feff                CALL FUN_00416fb0  ; FUN_00416fb0
0042ec9a  d9ee                      FLDZ
0042ec9c  83c408                    ADD ESP,0x8
LAB_0042ec9f:
0042ec9f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eca6  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042ecac  8b8af8060000              MOV ECX,dword ptr [EDX + 0x6f8]
0042ecb2  85c9                      TEST ECX,ECX
0042ecb4  0f858e000000              JNZ LAB_0042ed48
0042ecba  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042ecbe  83792c00                  CMP dword ptr [ECX + local_2c],0x0
0042ecc2  7530                      JNZ LAB_0042ecf4
0042ecc4  8b88b0000000              MOV ECX,dword ptr [EAX + 0xb0]
0042ecca  ddd8                      FSTP ST0
0042eccc  83f950                    CMP ECX,0x50
0042eccf  7508                      JNZ LAB_0042ecd9
0042ecd1  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0042ecd4  6a02                      PUSH 0x2
0042ecd6  52                        PUSH EDX
0042ecd7  eb11                      JMP LAB_0042ecea
LAB_0042ecd9:
0042ecd9  83f93c                    CMP ECX,0x3c
0042ecdc  6a00                      PUSH 0x0
0042ecde  7506                      JNZ LAB_0042ece6
0042ece0  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0042ece3  50                        PUSH EAX
0042ece4  eb04                      JMP LAB_0042ecea
LAB_0042ece6:
0042ece6  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0042ece9  51                        PUSH ECX
LAB_0042ecea:
0042ecea  e8a183feff                CALL FUN_00417090  ; FUN_00417090
0042ecef  d9ee                      FLDZ
0042ecf1  83c408                    ADD ESP,0x8
LAB_0042ecf4:
0042ecf4  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042ecf8  837a2c01                  CMP dword ptr [EDX + local_2c],0x1
0042ecfc  7579                      JNZ LAB_0042ed77
0042ecfe  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ed05  ddd8                      FSTP ST0
0042ed07  8b88b0000000              MOV ECX,dword ptr [EAX + 0xb0]
0042ed0d  83f950                    CMP ECX,0x50
0042ed10  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0042ed13  c744241c01000000          MOV dword ptr [ESP + local_64],0x1
0042ed1b  751f                      JNZ LAB_0042ed3c
0042ed1d  6a0c                      PUSH 0xc
0042ed1f  50                        PUSH EAX
0042ed20  e86b83feff                CALL FUN_00417090  ; FUN_00417090
0042ed25  6a02                      PUSH 0x2
LAB_0042ed27:
0042ed27  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ed2e  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0042ed31  52                        PUSH EDX
0042ed32  e85983feff                CALL FUN_00417090  ; FUN_00417090
0042ed37  83c410                    ADD ESP,0x10
0042ed3a  eb39                      JMP LAB_0042ed75
LAB_0042ed3c:
0042ed3c  6a0b                      PUSH 0xb
0042ed3e  50                        PUSH EAX
0042ed3f  e84c83feff                CALL FUN_00417090  ; FUN_00417090
0042ed44  6a00                      PUSH 0x0
0042ed46  ebdf                      JMP LAB_0042ed27
LAB_0042ed48:
0042ed48  7e2d                      JLE LAB_0042ed77
0042ed4a  83baa4000000ff            CMP dword ptr [EDX + 0xa4],-0x1
0042ed51  7e24                      JLE LAB_0042ed77
0042ed53  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ed5a  ddd8                      FSTP ST0
0042ed5c  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042ed62  8b91a4000000              MOV EDX,dword ptr [ECX + 0xa4]
0042ed68  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0042ed6b  52                        PUSH EDX
0042ed6c  50                        PUSH EAX
0042ed6d  e83e82feff                CALL FUN_00416fb0  ; FUN_00416fb0
0042ed72  83c408                    ADD ESP,0x8
LAB_0042ed75:
0042ed75  d9ee                      FLDZ
LAB_0042ed77:
0042ed77  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ed7e  83b9b000000050            CMP dword ptr [ECX + 0xb0],0x50
0042ed85  0f8597000000              JNZ LAB_0042ee22
0042ed8b  dd0548904400              FLD double ptr [DAT_00449048]  ; DAT_00449048
0042ed91  dc5140                    FCOM double ptr [ECX + 0x40]
0042ed94  dfe0                      FNSTSW AX
0042ed96  f6c441                    TEST AH,0x41
0042ed99  0f8581000000              JNZ LAB_0042ee20
0042ed9f  dd0508834400              FLD double ptr [DAT_00448308]  ; DAT_00448308
0042eda5  dc5940                    FCOMP double ptr [ECX + 0x40]
0042eda8  dfe0                      FNSTSW AX
0042edaa  f6c405                    TEST AH,0x5
0042edad  7a71                      JP LAB_0042ee20
0042edaf  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042edb3  83791400                  CMP dword ptr [ECX + local_44],0x0
0042edb7  7567                      JNZ LAB_0042ee20
0042edb9  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042edc0  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042edc3  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042edc9  69d278010000              IMUL EDX,EDX,0x178
0042edcf  81bc0aac070000d0070000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x7d0
0042edda  7518                      JNZ LAB_0042edf4
0042eddc  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0042eddf  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ede6  dc4028                    FADD double ptr [EAX + 0x28]
0042ede9  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
0042edec  dd5828                    FSTP double ptr [EAX + 0x28]
0042edef  e9b5020000                JMP LAB_0042f0a9
LAB_0042edf4:
0042edf4  0fbe8080000000            MOVSX EAX,byte ptr [EAX + 0x80]
0042edfb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ee02  03c0                      ADD EAX,EAX
0042ee04  ba01000000                MOV EDX,0x1
0042ee09  2bd0                      SUB EDX,EAX
0042ee0b  89542418                  MOV dword ptr [ESP + local_68],EDX
0042ee0f  db442418                  FILD dword ptr [ESP + local_68]
0042ee13  dec9                      FMULP
0042ee15  dc4128                    FADD double ptr [ECX + 0x28]
0042ee18  dd5928                    FSTP double ptr [ECX + 0x28]
0042ee1b  e989020000                JMP LAB_0042f0a9
LAB_0042ee20:
0042ee20  ddd8                      FSTP ST0
LAB_0042ee22:
0042ee22  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042ee29  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
0042ee2c  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042ee32  69c078010000              IMUL EAX,EAX,0x178
0042ee38  81bc10ac070000d0070000    CMP dword ptr [EAX + EDX*0x1 + 0x7ac],0x7d0
0042ee43  7533                      JNZ LAB_0042ee78
0042ee45  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0042ee48  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ee4f  3b4810                    CMP ECX,dword ptr [EAX + 0x10]
0042ee52  7d12                      JGE LAB_0042ee66
0042ee54  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042ee58  db4214                    FILD dword ptr [EDX + local_44]
LAB_0042ee5b:
0042ee5b  dc4028                    FADD double ptr [EAX + 0x28]
0042ee5e  dd5828                    FSTP double ptr [EAX + 0x28]
0042ee61  e943020000                JMP LAB_0042f0a9
LAB_0042ee66:
0042ee66  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042ee6a  db4114                    FILD dword ptr [ECX + local_44]
0042ee6d  dc6828                    FSUBR double ptr [EAX + 0x28]
0042ee70  dd5828                    FSTP double ptr [EAX + 0x28]
0042ee73  e931020000                JMP LAB_0042f0a9
LAB_0042ee78:
0042ee78  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ee7f  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042ee85  8b80f8060000              MOV EAX,dword ptr [EAX + 0x6f8]
0042ee8b  83f804                    CMP EAX,0x4
0042ee8e  0f8484000000              JZ LAB_0042ef18
0042ee94  83f806                    CMP EAX,0x6
0042ee97  747f                      JZ LAB_0042ef18
0042ee99  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042ee9d  8b422c                    MOV EAX,dword ptr [EDX + local_2c]
0042eea0  83f816                    CMP EAX,0x16
0042eea3  744b                      JZ LAB_0042eef0
0042eea5  83f817                    CMP EAX,0x17
0042eea8  7446                      JZ LAB_0042eef0
0042eeaa  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
0042eeb1  7510                      JNZ LAB_0042eec3
0042eeb3  db4214                    FILD dword ptr [EDX + local_44]
0042eeb6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eebd  dc4028                    FADD double ptr [EAX + 0x28]
0042eec0  dd5828                    FSTP double ptr [EAX + 0x28]
LAB_0042eec3:
0042eec3  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042eeca  80b98000000001            CMP byte ptr [ECX + 0x80],0x1
0042eed1  0f85d2010000              JNZ LAB_0042f0a9
0042eed7  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042eedb  db4214                    FILD dword ptr [EDX + local_44]
0042eede  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eee5  dc6828                    FSUBR double ptr [EAX + 0x28]
0042eee8  dd5828                    FSTP double ptr [EAX + 0x28]
0042eeeb  e9b9010000                JMP LAB_0042f0a9
LAB_0042eef0:
0042eef0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042eef7  db4214                    FILD dword ptr [EDX + local_44]
0042eefa  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0042eefd  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
0042ef00  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ef07  0f8e4effffff              JLE LAB_0042ee5b
0042ef0d  dc6828                    FSUBR double ptr [EAX + 0x28]
0042ef10  dd5828                    FSTP double ptr [EAX + 0x28]
0042ef13  e991010000                JMP LAB_0042f0a9
LAB_0042ef18:
0042ef18  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ef1f  dd4040                    FLD double ptr [EAX + 0x40]
0042ef22  dd05f89a4400              FLD double ptr [DAT_00449af8]  ; DAT_00449af8
0042ef28  dcc9                      FMUL ST1
0042ef2a  d9ca                      FXCH ST2
0042ef2c  dc5040                    FCOM double ptr [EAX + 0x40]
0042ef2f  dfe0                      FNSTSW AX
0042ef31  f6c441                    TEST AH,0x41
0042ef34  750b                      JNZ LAB_0042ef41
0042ef36  ddd9                      FSTP ST1
0042ef38  dd4240                    FLD double ptr [EDX + 0x40]
0042ef3b  d8ca                      FMUL ST2
0042ef3d  d9e0                      FCHS
0042ef3f  d9c9                      FXCH
LAB_0042ef41:
0042ef41  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042ef45  db4214                    FILD dword ptr [EDX + local_44]
0042ef48  d8d2                      FCOM ST2
0042ef4a  dfe0                      FNSTSW AX
0042ef4c  ddda                      FSTP ST2
0042ef4e  f6c441                    TEST AH,0x41
0042ef51  7473                      JZ LAB_0042efc6
0042ef53  8a9180000000              MOV DL,byte ptr [ECX + 0x80]
0042ef59  84d2                      TEST DL,DL
0042ef5b  7511                      JNZ LAB_0042ef6e
0042ef5d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ef64  dc5028                    FCOM double ptr [EAX + 0x28]
0042ef67  dfe0                      FNSTSW AX
0042ef69  f6c405                    TEST AH,0x5
0042ef6c  7b58                      JNP LAB_0042efc6
LAB_0042ef6e:
0042ef6e  80fa01                    CMP DL,0x1
0042ef71  7511                      JNZ LAB_0042ef84
0042ef73  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ef7a  dc5028                    FCOM double ptr [EAX + 0x28]
0042ef7d  dfe0                      FNSTSW AX
0042ef7f  f6c441                    TEST AH,0x41
0042ef82  7442                      JZ LAB_0042efc6
LAB_0042ef84:
0042ef84  80fa01                    CMP DL,0x1
0042ef87  ddd9                      FSTP ST1
0042ef89  7511                      JNZ LAB_0042ef9c
0042ef8b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ef92  dc5040                    FCOM double ptr [EAX + 0x40]
0042ef95  dfe0                      FNSTSW AX
0042ef97  f6c405                    TEST AH,0x5
0042ef9a  7b15                      JNP LAB_0042efb1
LAB_0042ef9c:
0042ef9c  84d2                      TEST DL,DL
0042ef9e  7568                      JNZ LAB_0042f008
0042efa0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042efa7  dc5040                    FCOM double ptr [EAX + 0x40]
0042efaa  dfe0                      FNSTSW AX
0042efac  f6c441                    TEST AH,0x41
0042efaf  7557                      JNZ LAB_0042f008
LAB_0042efb1:
0042efb1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042efb8  dd4040                    FLD double ptr [EAX + 0x40]
0042efbb  deca                      FMULP ST2
0042efbd  d9c9                      FXCH
0042efbf  d9e0                      FCHS
0042efc1  dd5828                    FSTP double ptr [EAX + 0x28]
0042efc4  eb44                      JMP LAB_0042f00a
LAB_0042efc6:
0042efc6  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
0042efcd  ddda                      FSTP ST2
0042efcf  750f                      JNZ LAB_0042efe0
0042efd1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042efd8  dc4028                    FADD double ptr [EAX + 0x28]
0042efdb  dd5828                    FSTP double ptr [EAX + 0x28]
0042efde  eb02                      JMP LAB_0042efe2
LAB_0042efe0:
0042efe0  ddd8                      FSTP ST0
LAB_0042efe2:
0042efe2  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042efe9  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0042eff0  7518                      JNZ LAB_0042f00a
0042eff2  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042eff6  db4114                    FILD dword ptr [ECX + local_44]
0042eff9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f000  dc6828                    FSUBR double ptr [EAX + 0x28]
0042f003  dd5828                    FSTP double ptr [EAX + 0x28]
0042f006  eb02                      JMP LAB_0042f00a
LAB_0042f008:
0042f008  ddd9                      FSTP ST1
LAB_0042f00a:
0042f00a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f011  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f017  83baf406000064            CMP dword ptr [EDX + 0x6f4],0x64
0042f01e  0f8585000000              JNZ LAB_0042f0a9
0042f024  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042f02b  7d7c                      JGE LAB_0042f0a9
0042f02d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f034  ddd8                      FSTP ST0
0042f036  dd4028                    FLD double ptr [EAX + 0x28]
0042f039  6a0d                      PUSH 0xd
0042f03b  dc0d78924400              FMUL double ptr [DAT_00449278]  ; DAT_00449278
0042f041  dd5828                    FSTP double ptr [EAX + 0x28]
0042f044  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f04b  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0042f04e  51                        PUSH ECX
0042f04f  e83c80feff                CALL FUN_00417090  ; FUN_00417090
0042f054  d9ee                      FLDZ
0042f056  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f05d  dc5128                    FCOM double ptr [ECX + 0x28]
0042f060  83c408                    ADD ESP,0x8
0042f063  dfe0                      FNSTSW AX
0042f065  f6c405                    TEST AH,0x5
0042f068  7a17                      JP LAB_0042f081
0042f06a  dd05007a4400              FLD double ptr [DAT_00447a00]  ; DAT_00447a00
0042f070  dc5128                    FCOM double ptr [ECX + 0x28]
0042f073  dfe0                      FNSTSW AX
0042f075  f6c441                    TEST AH,0x41
0042f078  7505                      JNZ LAB_0042f07f
0042f07a  dd5928                    FSTP double ptr [ECX + 0x28]
0042f07d  eb02                      JMP LAB_0042f081
LAB_0042f07f:
0042f07f  ddd8                      FSTP ST0
LAB_0042f081:
0042f081  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f088  dc5128                    FCOM double ptr [ECX + 0x28]
0042f08b  dfe0                      FNSTSW AX
0042f08d  f6c441                    TEST AH,0x41
0042f090  7517                      JNZ LAB_0042f0a9
0042f092  dd05f8824400              FLD double ptr [DAT_004482f8]  ; DAT_004482f8
0042f098  dc5128                    FCOM double ptr [ECX + 0x28]
0042f09b  dfe0                      FNSTSW AX
0042f09d  f6c405                    TEST AH,0x5
0042f0a0  7a05                      JP LAB_0042f0a7
0042f0a2  dd5928                    FSTP double ptr [ECX + 0x28]
0042f0a5  eb02                      JMP LAB_0042f0a9
LAB_0042f0a7:
0042f0a7  ddd8                      FSTP ST0
LAB_0042f0a9:
0042f0a9  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f0b0  8b4270                    MOV EAX,dword ptr [EDX + 0x70]
0042f0b3  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
0042f0b9  69c078010000              IMUL EAX,EAX,0x178
0042f0bf  81bc08ac070000b80b0000    CMP dword ptr [EAX + ECX*0x1 + 0x7ac],0xbb8
0042f0ca  0f85b3000000              JNZ LAB_0042f183
0042f0d0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f0d7  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f0dd  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042f0e4  745b                      JZ LAB_0042f141
0042f0e6  81b9f4060000d1000000      CMP dword ptr [ECX + 0x6f4],0xd1
0042f0f0  754f                      JNZ LAB_0042f141
0042f0f2  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0042f0f8  3dc8000000                CMP EAX,0xc8
0042f0fd  0f8480000000              JZ LAB_0042f183
0042f103  3dcb000000                CMP EAX,0xcb
0042f108  7479                      JZ LAB_0042f183
0042f10a  3dcd000000                CMP EAX,0xcd
0042f10f  7472                      JZ LAB_0042f183
0042f111  3dce000000                CMP EAX,0xce
0042f116  746b                      JZ LAB_0042f183
0042f118  3dcf000000                CMP EAX,0xcf
0042f11d  7464                      JZ LAB_0042f183
0042f11f  3dd7000000                CMP EAX,0xd7
0042f124  745d                      JZ LAB_0042f183
0042f126  3dd8000000                CMP EAX,0xd8
0042f12b  7456                      JZ LAB_0042f183
0042f12d  3dd1000000                CMP EAX,0xd1
0042f132  750d                      JNZ LAB_0042f141
0042f134  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f13b  83787028                  CMP dword ptr [EAX + 0x70],0x28
0042f13f  7442                      JZ LAB_0042f183
LAB_0042f141:
0042f141  c742700a000000            MOV dword ptr [EDX + 0x70],0xa
0042f148  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f14f  c7818800000000000000      MOV dword ptr [ECX + 0x88],0x0
0042f159  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f160  dd5240                    FST double ptr [EDX + 0x40]
0042f163  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f16a  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042f16d  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f173  69c978010000              IMUL ECX,ECX,0x178
0042f179  db8411bc070000            FILD dword ptr [ECX + EDX*0x1 + 0x7bc]
0042f180  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_0042f183:
0042f183  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f18a  83b8b000000050            CMP dword ptr [EAX + 0xb0],0x50
0042f191  0f8510010000              JNZ LAB_0042f2a7
0042f197  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042f19b  8b4a18                    MOV ECX,dword ptr [EDX + local_40]
0042f19e  85c9                      TEST ECX,ECX
0042f1a0  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f1a6  8b80f8060000              MOV EAX,dword ptr [EAX + 0x6f8]
0042f1ac  894c2418                  MOV dword ptr [ESP + local_68],ECX
0042f1b0  7449                      JZ LAB_0042f1fb
0042f1b2  83f802                    CMP EAX,0x2
0042f1b5  7405                      JZ LAB_0042f1bc
0042f1b7  83f803                    CMP EAX,0x3
0042f1ba  7506                      JNZ LAB_0042f1c2
LAB_0042f1bc:
0042f1bc  837a1c28                  CMP dword ptr [EDX + local_3c],0x28
0042f1c0  7e11                      JLE LAB_0042f1d3
LAB_0042f1c2:
0042f1c2  db442418                  FILD dword ptr [ESP + local_68]
0042f1c6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f1cd  dc4030                    FADD double ptr [EAX + 0x30]
0042f1d0  dd5830                    FSTP double ptr [EAX + 0x30]
LAB_0042f1d3:
0042f1d3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f1da  db4014                    FILD dword ptr [EAX + 0x14]
0042f1dd  dc4030                    FADD double ptr [EAX + 0x30]
0042f1e0  e8eb5e0100                CALL FUN_004450d0  ; FUN_004450d0
0042f1e5  85c0                      TEST EAX,EAX
0042f1e7  7e35                      JLE LAB_0042f21e
0042f1e9  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f1f0  dd0538834400              FLD double ptr [DAT_00448338]  ; DAT_00448338
0042f1f6  dd5930                    FSTP double ptr [ECX + 0x30]
0042f1f9  eb23                      JMP LAB_0042f21e
LAB_0042f1fb:
0042f1fb  83f802                    CMP EAX,0x2
0042f1fe  7405                      JZ LAB_0042f205
0042f200  83f803                    CMP EAX,0x3
0042f203  7506                      JNZ LAB_0042f20b
LAB_0042f205:
0042f205  837a1c28                  CMP dword ptr [EDX + local_3c],0x28
0042f209  7e13                      JLE LAB_0042f21e
LAB_0042f20b:
0042f20b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f212  dd4030                    FLD double ptr [EAX + 0x30]
0042f215  dc25507a4400              FSUB double ptr [DAT_00447a50]  ; DAT_00447a50
0042f21b  dd5830                    FSTP double ptr [EAX + 0x30]
LAB_0042f21e:
0042f21e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f225  8a9180000000              MOV DL,byte ptr [ECX + 0x80]
0042f22b  84d2                      TEST DL,DL
0042f22d  750a                      JNZ LAB_0042f239
0042f22f  dc5128                    FCOM double ptr [ECX + 0x28]
0042f232  dfe0                      FNSTSW AX
0042f234  f6c401                    TEST AH,0x1
0042f237  740f                      JZ LAB_0042f248
LAB_0042f239:
0042f239  80fa01                    CMP DL,0x1
0042f23c  7513                      JNZ LAB_0042f251
0042f23e  dc5128                    FCOM double ptr [ECX + 0x28]
0042f241  dfe0                      FNSTSW AX
0042f243  f6c441                    TEST AH,0x41
0042f246  7a09                      JP LAB_0042f251
LAB_0042f248:
0042f248  c74170b4000000            MOV dword ptr [ECX + 0x70],0xb4
0042f24f  eb07                      JMP LAB_0042f258
LAB_0042f251:
0042f251  c74170ba000000            MOV dword ptr [ECX + 0x70],0xba
LAB_0042f258:
0042f258  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f25f  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042f266  7e3f                      JLE LAB_0042f2a7
0042f268  8b889c000000              MOV ECX,dword ptr [EAX + 0x9c]
0042f26e  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0042f275  3bbaa0000000              CMP EDI,dword ptr [EDX + 0xa0]
0042f27b  752a                      JNZ LAB_0042f2a7
0042f27d  8b889c000000              MOV ECX,dword ptr [EAX + 0x9c]
0042f283  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f28a  c68411f00000002d          MOV byte ptr [ECX + EDX*0x1 + 0xf0],0x2d
0042f292  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f299  8b889c000000              MOV ECX,dword ptr [EAX + 0x9c]
0042f29f  c68401f00000001e          MOV byte ptr [ECX + EAX*0x1 + 0xf0],0x1e
LAB_0042f2a7:
0042f2a7  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f2ae  83b8b400000000            CMP dword ptr [EAX + 0xb4],0x0
0042f2b5  7c0a                      JL LAB_0042f2c1
0042f2b7  c780b400000003000000      MOV dword ptr [EAX + 0xb4],0x3
LAB_0042f2c1:
0042f2c1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f2c8  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042f2cc  c782b4000000fdffffff      MOV dword ptr [EDX + 0xb4],0xfffffffd
0042f2d6  8b4120                    MOV EAX,dword ptr [ECX + local_38]
0042f2d9  83f804                    CMP EAX,0x4
0042f2dc  7d19                      JGE LAB_0042f2f7
0042f2de  83792400                  CMP dword ptr [ECX + local_34],0x0
0042f2e2  7513                      JNZ LAB_0042f2f7
0042f2e4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f2eb  c780ec00000004000000      MOV dword ptr [EAX + 0xec],0x4
0042f2f5  eb0d                      JMP LAB_0042f304
LAB_0042f2f7:
0042f2f7  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f2fe  8982ec000000              MOV dword ptr [EDX + 0xec],EAX
LAB_0042f304:
0042f304  83792400                  CMP dword ptr [ECX + local_34],0x0
0042f308  7e11                      JLE LAB_0042f31b
0042f30a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f311  8a4924                    MOV CL,byte ptr [ECX + local_34]
0042f314  888c18f0000000            MOV byte ptr [EAX + EBX*0x1 + 0xf0],CL
LAB_0042f31b:
0042f31b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f322  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
0042f325  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f32b  69d278010000              IMUL EDX,EDX,0x178
0042f331  83bc022c08000002          CMP dword ptr [EDX + EAX*0x1 + 0x82c],0x2
0042f339  0f858b000000              JNZ LAB_0042f3ca
0042f33f  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f346  8b9190000000              MOV EDX,dword ptr [ECX + 0x90]
0042f34c  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0042f353  39b88c000000              CMP dword ptr [EAX + 0x8c],EDI
0042f359  756f                      JNZ LAB_0042f3ca
0042f35b  83b9b000000050            CMP dword ptr [ECX + 0xb0],0x50
0042f362  7466                      JZ LAB_0042f3ca
0042f364  8bc1                      MOV EAX,ECX
0042f366  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
0042f369  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f36f  69d278010000              IMUL EDX,EDX,0x178
0042f375  83bc023808000000          CMP dword ptr [EDX + EAX*0x1 + 0x838],0x0
0042f37d  744b                      JZ LAB_0042f3ca
0042f37f  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
0042f385  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f38c  3a8280000000              CMP AL,byte ptr [EDX + 0x80]
0042f392  8bc1                      MOV EAX,ECX
0042f394  741b                      JZ LAB_0042f3b1
0042f396  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
0042f399  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f39f  69c978010000              IMUL ECX,ECX,0x178
0042f3a5  8b8c1138080000            MOV ECX,dword ptr [ECX + EDX*0x1 + 0x838]
0042f3ac  894870                    MOV dword ptr [EAX + 0x70],ECX
0042f3af  eb19                      JMP LAB_0042f3ca
LAB_0042f3b1:
0042f3b1  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
0042f3b4  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042f3ba  69d278010000              IMUL EDX,EDX,0x178
0042f3c0  8b940a3c080000            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x83c]
0042f3c7  895070                    MOV dword ptr [EAX + 0x70],EDX
LAB_0042f3ca:
0042f3ca  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f3d1  83b8b000000050            CMP dword ptr [EAX + 0xb0],0x50
0042f3d8  750a                      JNZ LAB_0042f3e4
0042f3da  c780b000000000000000      MOV dword ptr [EAX + 0xb0],0x0
LAB_0042f3e4:
0042f3e4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f3eb  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042f3f2  7d19                      JGE LAB_0042f40d
0042f3f4  8b88a0000000              MOV ECX,dword ptr [EAX + 0xa0]
0042f3fa  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0042f401  8b80b4000000              MOV EAX,dword ptr [EAX + 0xb4]
0042f407  8982b4000000              MOV dword ptr [EDX + 0xb4],EAX
LAB_0042f40d:
0042f40d  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f414  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042f417  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f41d  69c978010000              IMUL ECX,ECX,0x178
0042f423  81bc11ac070000ea030000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x3ea
0042f42e  757d                      JNZ LAB_0042f4ad
0042f430  6a10                      PUSH 0x10
0042f432  ddd8                      FSTP ST0
0042f434  68ee000000                PUSH 0xee
0042f439  e8327dfeff                CALL FUN_00417170  ; FUN_00417170
0042f43e  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f445  894170                    MOV dword ptr [ECX + 0x70],EAX
0042f448  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f44f  dd4228                    FLD double ptr [EDX + 0x28]
0042f452  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f459  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
0042f45f  83c408                    ADD ESP,0x8
0042f462  d9e0                      FCHS
0042f464  dd5840                    FSTP double ptr [EAX + 0x40]
0042f467  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f46e  dd0558904400              FLD double ptr [DAT_00449058]  ; DAT_00449058
0042f474  dd5948                    FSTP double ptr [ECX + 0x48]
0042f477  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f47e  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f484  83baf806000004            CMP dword ptr [EDX + 0x6f8],0x4
0042f48b  751e                      JNZ LAB_0042f4ab
0042f48d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f494  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042f49a  83baf806000004            CMP dword ptr [EDX + 0x6f8],0x4
0042f4a1  7508                      JNZ LAB_0042f4ab
0042f4a3  dd4128                    FLD double ptr [ECX + 0x28]
0042f4a6  d9e0                      FCHS
0042f4a8  dd5828                    FSTP double ptr [EAX + 0x28]
LAB_0042f4ab:
0042f4ab  d9ee                      FLDZ
LAB_0042f4ad:
0042f4ad  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f4b4  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042f4ba  83b9f806000001            CMP dword ptr [ECX + 0x6f8],0x1
0042f4c1  753e                      JNZ LAB_0042f501
0042f4c3  6a10                      PUSH 0x10
0042f4c5  ddd8                      FSTP ST0
0042f4c7  68ef000000                PUSH 0xef
0042f4cc  c680eb00000001            MOV byte ptr [EAX + 0xeb],0x1
0042f4d3  e8987cfeff                CALL FUN_00417170  ; FUN_00417170
0042f4d8  d9ee                      FLDZ
0042f4da  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f4e1  894270                    MOV dword ptr [EDX + 0x70],EAX
0042f4e4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f4eb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f4f2  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0042f4f8  83c408                    ADD ESP,0x8
0042f4fb  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0042f501:
0042f501  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f508  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042f50e  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
0042f514  83f804                    CMP EAX,0x4
0042f517  7405                      JZ LAB_0042f51e
0042f519  83f806                    CMP EAX,0x6
0042f51c  7554                      JNZ LAB_0042f572
LAB_0042f51e:
0042f51e  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f525  ddd8                      FSTP ST0
0042f527  c6843af00000001e          MOV byte ptr [EDX + EDI*0x1 + 0xf0],0x1e
0042f52f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f536  6a10                      PUSH 0x10
0042f538  68f0000000                PUSH 0xf0
0042f53d  c680eb00000001            MOV byte ptr [EAX + 0xeb],0x1
0042f544  e8277cfeff                CALL FUN_00417170  ; FUN_00417170
0042f549  d9ee                      FLDZ
0042f54b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f552  894170                    MOV dword ptr [ECX + 0x70],EAX
0042f555  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f55c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f563  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042f569  83c408                    ADD ESP,0x8
0042f56c  898864030000              MOV dword ptr [EAX + 0x364],ECX
LAB_0042f572:
0042f572  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f579  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f57f  b902000000                MOV ECX,0x2
0042f584  398af8060000              CMP dword ptr [EDX + 0x6f8],ECX
0042f58a  0f85f8000000              JNZ LAB_0042f688
0042f590  c680eb00000001            MOV byte ptr [EAX + 0xeb],0x1
0042f597  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f59e  83b898000000fe            CMP dword ptr [EAX + 0x98],-0x2
0042f5a5  753e                      JNZ LAB_0042f5e5
0042f5a7  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042f5ab  83791c28                  CMP dword ptr [ECX + local_3c],0x28
0042f5af  7f1d                      JG LAB_0042f5ce
0042f5b1  83792c04                  CMP dword ptr [ECX + local_2c],0x4
0042f5b5  7417                      JZ LAB_0042f5ce
0042f5b7  8b80a0000000              MOV EAX,dword ptr [EAX + 0xa0]
0042f5bd  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
0042f5c4  c6843af000000003          MOV byte ptr [EDX + EDI*0x1 + 0xf0],0x3
0042f5cc  eb47                      JMP LAB_0042f615
LAB_0042f5ce:
0042f5ce  8b80a0000000              MOV EAX,dword ptr [EAX + 0xa0]
0042f5d4  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
0042f5db  c6843af000000013          MOV byte ptr [EDX + EDI*0x1 + 0xf0],0x13
0042f5e3  eb30                      JMP LAB_0042f615
LAB_0042f5e5:
0042f5e5  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042f5eb  398af8060000              CMP dword ptr [EDX + 0x6f8],ECX
0042f5f1  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042f5f5  741e                      JZ LAB_0042f615
0042f5f7  83791c28                  CMP dword ptr [ECX + local_3c],0x28
0042f5fb  7f10                      JG LAB_0042f60d
0042f5fd  83792c04                  CMP dword ptr [ECX + local_2c],0x4
0042f601  740a                      JZ LAB_0042f60d
0042f603  c68438f000000003          MOV byte ptr [EAX + EDI*0x1 + 0xf0],0x3
0042f60b  eb08                      JMP LAB_0042f615
LAB_0042f60d:
0042f60d  c68438f000000013          MOV byte ptr [EAX + EDI*0x1 + 0xf0],0x13
LAB_0042f615:
0042f615  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f61c  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f623  8a8080000000              MOV AL,byte ptr [EAX + 0x80]
0042f629  888280000000              MOV byte ptr [EDX + 0x80],AL
0042f62f  83791c28                  CMP dword ptr [ECX + local_3c],0x28
0042f633  7f1c                      JG LAB_0042f651
0042f635  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f63c  83781400                  CMP dword ptr [EAX + 0x14],0x0
0042f640  7c0f                      JL LAB_0042f651
0042f642  83792c04                  CMP dword ptr [ECX + local_2c],0x4
0042f646  7409                      JZ LAB_0042f651
0042f648  c7407014000000            MOV dword ptr [EAX + 0x70],0x14
0042f64f  eb1d                      JMP LAB_0042f66e
LAB_0042f651:
0042f651  6a06                      PUSH 0x6
0042f653  ddd8                      FSTP ST0
0042f655  68f1000000                PUSH 0xf1
0042f65a  e8117bfeff                CALL FUN_00417170  ; FUN_00417170
0042f65f  d9ee                      FLDZ
0042f661  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f668  83c408                    ADD ESP,0x8
0042f66b  894170                    MOV dword ptr [ECX + 0x70],EAX
LAB_0042f66e:
0042f66e  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f675  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f67c  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042f682  898864030000              MOV dword ptr [EAX + 0x364],ECX
LAB_0042f688:
0042f688  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f68f  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042f695  81b8f4060000c9000000      CMP dword ptr [EAX + 0x6f4],0xc9
0042f69f  751b                      JNZ LAB_0042f6bc
0042f6a1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f6a8  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042f6ae  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042f6b5  7505                      JNZ LAB_0042f6bc
0042f6b7  c644330400                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x0
LAB_0042f6bc:
0042f6bc  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f6c3  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042f6c9  81b9f4060000d6000000      CMP dword ptr [ECX + 0x6f4],0xd6
0042f6d3  7520                      JNZ LAB_0042f6f5
0042f6d5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f6dc  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
0042f6e2  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0042f6e9  750a                      JNZ LAB_0042f6f5
0042f6eb  c780fc02000000000000      MOV dword ptr [EAX + 0x2fc],0x0
LAB_0042f6f5:
0042f6f5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f6fc  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042f702  83b8f806000003            CMP dword ptr [EAX + 0x6f8],0x3
0042f709  0f859b050000              JNZ LAB_0042fcaa
0042f70f  8bc2                      MOV EAX,EDX
0042f711  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042f714  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f71a  69d278010000              IMUL EDX,EDX,0x178
0042f720  b9bd0b0000                MOV ECX,0xbbd
0042f725  398c02ac070000            CMP dword ptr [EDX + EAX*0x1 + 0x7ac],ECX
0042f72c  0f842e040000              JZ LAB_0042fb60
0042f732  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f739  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042f73c  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f742  69d278010000              IMUL EDX,EDX,0x178
0042f748  81bc02ac070000be0b0000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0xbbe
0042f753  7523                      JNZ LAB_0042f778
0042f755  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f75c  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042f75f  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f765  69d278010000              IMUL EDX,EDX,0x178
0042f76b  398c02ac070000            CMP dword ptr [EDX + EAX*0x1 + 0x7ac],ECX
0042f772  0f85e8030000              JNZ LAB_0042fb60
LAB_0042f778:
0042f778  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f77f  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042f786  7d49                      JGE LAB_0042f7d1
0042f788  8b88a0000000              MOV ECX,dword ptr [EAX + 0xa0]
0042f78e  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0042f795  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042f79b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f7a2  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042f7a8  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f7af  8b82a0000000              MOV EAX,dword ptr [EDX + 0xa0]
0042f7b5  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0042f7bc  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f7c3  8b8154030000              MOV EAX,dword ptr [ECX + 0x354]
0042f7c9  898254030000              MOV dword ptr [EDX + 0x354],EAX
0042f7cf  eb2d                      JMP LAB_0042f7fe
LAB_0042f7d1:
0042f7d1  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0042f7d7  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f7de  899164030000              MOV dword ptr [ECX + 0x364],EDX
0042f7e4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f7eb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f7f2  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
0042f7f8  899154030000              MOV dword ptr [ECX + 0x354],EDX
LAB_0042f7fe:
0042f7fe  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f805  c680eb00000001            MOV byte ptr [EAX + 0xeb],0x1
0042f80c  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f813  c7818800000000000000      MOV dword ptr [ECX + 0x88],0x0
0042f81d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f824  dd5230                    FST double ptr [EDX + 0x30]
0042f827  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f82e  dd5028                    FST double ptr [EAX + 0x28]
0042f831  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f838  dd5138                    FST double ptr [ECX + 0x38]
0042f83b  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f842  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042f848  81baf4060000d1000000      CMP dword ptr [EDX + 0x6f4],0xd1
0042f852  0f85b3000000              JNZ LAB_0042f90b
0042f858  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f85f  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042f865  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0042f86b  3dc8000000                CMP EAX,0xc8
0042f870  742a                      JZ LAB_0042f89c
0042f872  3dcb000000                CMP EAX,0xcb
0042f877  7423                      JZ LAB_0042f89c
0042f879  3dcd000000                CMP EAX,0xcd
0042f87e  741c                      JZ LAB_0042f89c
0042f880  3dce000000                CMP EAX,0xce
0042f885  7415                      JZ LAB_0042f89c
0042f887  3dcf000000                CMP EAX,0xcf
0042f88c  740e                      JZ LAB_0042f89c
0042f88e  3dd7000000                CMP EAX,0xd7
0042f893  7407                      JZ LAB_0042f89c
0042f895  3dd8000000                CMP EAX,0xd8
0042f89a  756f                      JNZ LAB_0042f90b
LAB_0042f89c:
0042f89c  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042f8a2  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f8a9  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042f8af  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f8b6  8b8154030000              MOV EAX,dword ptr [ECX + 0x354]
0042f8bc  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f8c3  898254030000              MOV dword ptr [EDX + 0x354],EAX
0042f8c9  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f8d0  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0042f8d6  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f8dd  898268030000              MOV dword ptr [EDX + 0x368],EAX
0042f8e3  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f8ea  b828000000                MOV EAX,0x28
0042f8ef  894170                    MOV dword ptr [ECX + 0x70],EAX
0042f8f2  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f8f9  894274                    MOV dword ptr [EDX + 0x74],EAX
0042f8fc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f903  894178                    MOV dword ptr [ECX + 0x78],EAX
0042f906  e913010000                JMP LAB_0042fa1e
LAB_0042f90b:
0042f90b  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042f912  740d                      JZ LAB_0042f921
0042f914  83b99800000000            CMP dword ptr [ECX + 0x98],0x0
0042f91b  0f8def000000              JGE LAB_0042fa10
LAB_0042f921:
0042f921  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
0042f925  8b422c                    MOV EAX,dword ptr [EDX + local_2c]
0042f928  83f802                    CMP EAX,0x2
0042f92b  0f84df000000              JZ LAB_0042fa10
0042f931  83f814                    CMP EAX,0x14
0042f934  0f84d6000000              JZ LAB_0042fa10
0042f93a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f941  c740701e000000            MOV dword ptr [EAX + 0x70],0x1e
0042f948  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042f94f  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042f955  83baf406000008            CMP dword ptr [EDX + 0x6f4],0x8
0042f95c  0f85bc000000              JNZ LAB_0042fa1e
0042f962  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f969  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042f96f  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0042f975  3dc8000000                CMP EAX,0xc8
0042f97a  742a                      JZ LAB_0042f9a6
0042f97c  3dcb000000                CMP EAX,0xcb
0042f981  7423                      JZ LAB_0042f9a6
0042f983  3dcd000000                CMP EAX,0xcd
0042f988  741c                      JZ LAB_0042f9a6
0042f98a  3dce000000                CMP EAX,0xce
0042f98f  7415                      JZ LAB_0042f9a6
0042f991  3dcf000000                CMP EAX,0xcf
0042f996  740e                      JZ LAB_0042f9a6
0042f998  3dd7000000                CMP EAX,0xd7
0042f99d  7407                      JZ LAB_0042f9a6
0042f99f  3dd8000000                CMP EAX,0xd8
0042f9a4  7578                      JNZ LAB_0042fa1e
LAB_0042f9a6:
0042f9a6  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0042f9ac  8b8a8023d804              MOV ECX,dword ptr [EDX + 0x4d82380]
0042f9b2  33c0                      XOR EAX,EAX
0042f9b4  85c9                      TEST ECX,ECX
0042f9b6  7e66                      JLE LAB_0042fa1e
0042f9b8  89542418                  MOV dword ptr [ESP + local_68],EDX
LAB_0042f9bc:
0042f9bc  8b12                      MOV EDX,dword ptr [EDX]
0042f9be  81baf4060000d1000000      CMP dword ptr [EDX + 0x6f4],0xd1
0042f9c8  7414                      JZ LAB_0042f9de
0042f9ca  8b542418                  MOV EDX,dword ptr [ESP + local_68]
0042f9ce  83c001                    ADD EAX,0x1
0042f9d1  83c204                    ADD EDX,0x4
0042f9d4  3bc1                      CMP EAX,ECX
0042f9d6  89542418                  MOV dword ptr [ESP + local_68],EDX
0042f9da  7ce0                      JL LAB_0042f9bc
0042f9dc  eb40                      JMP LAB_0042fa1e
LAB_0042f9de:
0042f9de  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042f9e4  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0042f9e7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f9ee  898268030000              MOV dword ptr [EDX + 0x368],EAX
0042f9f4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042f9fb  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042f9fe  894874                    MOV dword ptr [EAX + 0x74],ECX
0042fa01  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fa08  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042fa0b  895078                    MOV dword ptr [EAX + 0x78],EDX
0042fa0e  eb0e                      JMP LAB_0042fa1e
LAB_0042fa10:
0042fa10  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fa17  c7407014000000            MOV dword ptr [EAX + 0x70],0x14
LAB_0042fa1e:
0042fa1e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fa25  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042fa2c  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fa33  0f8d25010000              JGE LAB_0042fb5e
0042fa39  8b90a0000000              MOV EDX,dword ptr [EAX + 0xa0]
0042fa3f  8911                      MOV dword ptr [ECX],EDX
0042fa41  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fa48  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042fa4e  81b9f4060000d5000000      CMP dword ptr [ECX + 0x6f4],0xd5
0042fa58  0f8502010000              JNZ LAB_0042fb60
0042fa5e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fa65  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042fa6b  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0042fa71  3dc8000000                CMP EAX,0xc8
0042fa76  742e                      JZ LAB_0042faa6
0042fa78  3dcb000000                CMP EAX,0xcb
0042fa7d  7427                      JZ LAB_0042faa6
0042fa7f  3dcd000000                CMP EAX,0xcd
0042fa84  7420                      JZ LAB_0042faa6
0042fa86  3dce000000                CMP EAX,0xce
0042fa8b  7419                      JZ LAB_0042faa6
0042fa8d  3dcf000000                CMP EAX,0xcf
0042fa92  7412                      JZ LAB_0042faa6
0042fa94  3dd7000000                CMP EAX,0xd7
0042fa99  740b                      JZ LAB_0042faa6
0042fa9b  3dd8000000                CMP EAX,0xd8
0042faa0  0f85ba000000              JNZ LAB_0042fb60
LAB_0042faa6:
0042faa6  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0042faac  8b8a8023d804              MOV ECX,dword ptr [EDX + 0x4d82380]
0042fab2  33c0                      XOR EAX,EAX
0042fab4  85c9                      TEST ECX,ECX
0042fab6  7e56                      JLE LAB_0042fb0e
0042fab8  89542418                  MOV dword ptr [ESP + local_68],EDX
LAB_0042fabc:
0042fabc  8b12                      MOV EDX,dword ptr [EDX]
0042fabe  81baf4060000d1000000      CMP dword ptr [EDX + 0x6f4],0xd1
0042fac8  7414                      JZ LAB_0042fade
0042faca  8b542418                  MOV EDX,dword ptr [ESP + local_68]
0042face  83c001                    ADD EAX,0x1
0042fad1  83c204                    ADD EDX,0x4
0042fad4  3bc1                      CMP EAX,ECX
0042fad6  89542418                  MOV dword ptr [ESP + local_68],EDX
0042fada  7ce0                      JL LAB_0042fabc
0042fadc  eb30                      JMP LAB_0042fb0e
LAB_0042fade:
0042fade  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042fae4  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0042fae7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042faee  898268030000              MOV dword ptr [EDX + 0x368],EAX
0042faf4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fafb  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0042fafe  894874                    MOV dword ptr [EAX + 0x74],ECX
0042fb01  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fb08  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042fb0b  895078                    MOV dword ptr [EAX + 0x78],EDX
LAB_0042fb0e:
0042fb0e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fb15  8b88a0000000              MOV ECX,dword ptr [EAX + 0xa0]
0042fb1b  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0042fb22  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042fb28  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fb2f  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042fb35  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fb3c  8b82a0000000              MOV EAX,dword ptr [EDX + 0xa0]
0042fb42  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0042fb49  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fb50  8b8154030000              MOV EAX,dword ptr [ECX + 0x354]
0042fb56  898254030000              MOV dword ptr [EDX + 0x354],EAX
0042fb5c  eb02                      JMP LAB_0042fb60
LAB_0042fb5e:
0042fb5e  8919                      MOV dword ptr [ECX],EBX
LAB_0042fb60:
0042fb60  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fb67  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042fb6a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042fb70  69d278010000              IMUL EDX,EDX,0x178
0042fb76  b9bd0b0000                MOV ECX,0xbbd
0042fb7b  398c02ac070000            CMP dword ptr [EDX + EAX*0x1 + 0x7ac],ECX
0042fb82  751f                      JNZ LAB_0042fba3
0042fb84  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fb8b  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042fb8e  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042fb94  69d278010000              IMUL EDX,EDX,0x178
0042fb9a  398c02ac070000            CMP dword ptr [EDX + EAX*0x1 + 0x7ac],ECX
0042fba1  7447                      JZ LAB_0042fbea
LAB_0042fba3:
0042fba3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fbaa  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042fbad  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042fbb3  69d278010000              IMUL EDX,EDX,0x178
0042fbb9  b9be0b0000                MOV ECX,0xbbe
0042fbbe  398c02ac070000            CMP dword ptr [EDX + EAX*0x1 + 0x7ac],ECX
0042fbc5  0f8590000000              JNZ LAB_0042fc5b
0042fbcb  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fbd2  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0042fbd5  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042fbdb  69d278010000              IMUL EDX,EDX,0x178
0042fbe1  398c02ac070000            CMP dword ptr [EDX + EAX*0x1 + 0x7ac],ECX
0042fbe8  7571                      JNZ LAB_0042fc5b
LAB_0042fbea:
0042fbea  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fbf1  b914000000                MOV ECX,0x14
0042fbf6  894a70                    MOV dword ptr [EDX + 0x70],ECX
0042fbf9  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fc00  33c0                      XOR EAX,EAX
0042fc02  898288000000              MOV dword ptr [EDX + 0x88],EAX
0042fc08  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fc0f  dd5230                    FST double ptr [EDX + 0x30]
0042fc12  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fc19  dd5228                    FST double ptr [EDX + 0x28]
0042fc1c  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fc23  dd5238                    FST double ptr [EDX + 0x38]
0042fc26  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fc2d  894a70                    MOV dword ptr [EDX + 0x70],ECX
0042fc30  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fc37  898188000000              MOV dword ptr [ECX + 0x88],EAX
0042fc3d  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fc44  dd5230                    FST double ptr [EDX + 0x30]
0042fc47  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fc4e  dd5028                    FST double ptr [EAX + 0x28]
0042fc51  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fc58  dd5138                    FST double ptr [ECX + 0x38]
LAB_0042fc5b:
0042fc5b  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fc62  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0042fc69  7d28                      JGE LAB_0042fc93
0042fc6b  8b80a0000000              MOV EAX,dword ptr [EAX + 0xa0]
0042fc71  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
0042fc78  83bab400000000            CMP dword ptr [EDX + 0xb4],0x0
0042fc7f  7e29                      JLE LAB_0042fcaa
0042fc81  8bc2                      MOV EAX,EDX
0042fc83  8b88b4000000              MOV ECX,dword ptr [EAX + 0xb4]
0042fc89  f7d9                      NEG ECX
0042fc8b  8988b4000000              MOV dword ptr [EAX + 0xb4],ECX
0042fc91  eb17                      JMP LAB_0042fcaa
LAB_0042fc93:
0042fc93  83b8b400000000            CMP dword ptr [EAX + 0xb4],0x0
0042fc9a  7e0e                      JLE LAB_0042fcaa
0042fc9c  8b90b4000000              MOV EDX,dword ptr [EAX + 0xb4]
0042fca2  f7da                      NEG EDX
0042fca4  8990b4000000              MOV dword ptr [EAX + 0xb4],EDX
LAB_0042fcaa:
0042fcaa  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
0042fcae  8b402c                    MOV EAX,dword ptr [EAX + local_2c]
0042fcb1  83f803                    CMP EAX,0x3
0042fcb4  7405                      JZ LAB_0042fcbb
0042fcb6  83f81e                    CMP EAX,0x1e
0042fcb9  7562                      JNZ LAB_0042fd1d
LAB_0042fcbb:
0042fcbb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fcc2  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042fcc8  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042fccf  754c                      JNZ LAB_0042fd1d
0042fcd1  8bc1                      MOV EAX,ECX
0042fcd3  8b4878                    MOV ECX,dword ptr [EAX + 0x78]
0042fcd6  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042fcdc  69c978010000              IMUL ECX,ECX,0x178
0042fce2  83bc11ac0700000d          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xd
0042fcea  7431                      JZ LAB_0042fd1d
0042fcec  c74070c8000000            MOV dword ptr [EAX + 0x70],0xc8
0042fcf3  ddd8                      FSTP ST0
0042fcf5  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fcfc  c7818800000000000000      MOV dword ptr [ECX + 0x88],0x0
0042fd06  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fd0d  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0042fd10  6a0e                      PUSH 0xe
0042fd12  50                        PUSH EAX
0042fd13  e87873feff                CALL FUN_00417090  ; FUN_00417090
0042fd18  d9ee                      FLDZ
0042fd1a  83c408                    ADD ESP,0x8
LAB_0042fd1d:
0042fd1d  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042fd21  8b412c                    MOV EAX,dword ptr [ECX + local_2c]
0042fd24  83f802                    CMP EAX,0x2
0042fd27  7433                      JZ LAB_0042fd5c
0042fd29  83f815                    CMP EAX,0x15
0042fd2c  742e                      JZ LAB_0042fd5c
0042fd2e  83f816                    CMP EAX,0x16
0042fd31  7429                      JZ LAB_0042fd5c
0042fd33  83f814                    CMP EAX,0x14
0042fd36  0f858a000000              JNZ LAB_0042fdc6
0042fd3c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fd43  8b5078                    MOV EDX,dword ptr [EAX + 0x78]
0042fd46  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0042fd4c  69d278010000              IMUL EDX,EDX,0x178
0042fd52  83bc02ac07000012          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x12
0042fd5a  746a                      JZ LAB_0042fdc6
LAB_0042fd5c:
0042fd5c  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fd63  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042fd69  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042fd70  7554                      JNZ LAB_0042fdc6
0042fd72  8bc1                      MOV EAX,ECX
0042fd74  ddd8                      FSTP ST0
0042fd76  c74070cb000000            MOV dword ptr [EAX + 0x70],0xcb
0042fd7d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fd84  c7818800000000000000      MOV dword ptr [ECX + 0x88],0x0
0042fd8e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fd95  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0042fd98  6a10                      PUSH 0x10
0042fd9a  50                        PUSH EAX
0042fd9b  e8f072feff                CALL FUN_00417090  ; FUN_00417090
0042fda0  d9ee                      FLDZ
0042fda2  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fda9  dc5128                    FCOM double ptr [ECX + 0x28]
0042fdac  83c408                    ADD ESP,0x8
0042fdaf  dfe0                      FNSTSW AX
0042fdb1  f6c441                    TEST AH,0x41
0042fdb4  7a09                      JP LAB_0042fdbf
0042fdb6  c6818000000001            MOV byte ptr [ECX + 0x80],0x1
0042fdbd  eb07                      JMP LAB_0042fdc6
LAB_0042fdbf:
0042fdbf  c6818000000000            MOV byte ptr [ECX + 0x80],0x0
LAB_0042fdc6:
0042fdc6  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042fdca  83792c17                  CMP dword ptr [ECX + local_2c],0x17
0042fdce  0f85a61a0000              JNZ LAB_0043187a
0042fdd4  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fddb  ddd8                      FSTP ST0
0042fddd  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0042fde0  6a10                      PUSH 0x10
0042fde2  50                        PUSH EAX
0042fde3  e8a872feff                CALL FUN_00417090  ; FUN_00417090
0042fde8  d9ee                      FLDZ
0042fdea  83c408                    ADD ESP,0x8
0042fded  e9881a0000                JMP LAB_0043187a
LAB_0042fdf2:
0042fdf2  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042fdf6  8b11                      MOV EDX,dword ptr [ECX]
0042fdf8  85d2                      TEST EDX,EDX
0042fdfa  0f856e070000              JNZ LAB_0043056e
0042fe00  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fe07  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042fe0d  3991f8060000              CMP dword ptr [ECX + 0x6f8],EDX
0042fe13  0f8555070000              JNZ LAB_0043056e
0042fe19  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042fe20  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042fe26  83baf806000003            CMP dword ptr [EDX + 0x6f8],0x3
0042fe2d  743a                      JZ LAB_0042fe69
0042fe2f  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0042fe35  ddd8                      FSTP ST0
0042fe37  83f825                    CMP EAX,0x25
0042fe3a  7419                      JZ LAB_0042fe55
0042fe3c  83f806                    CMP EAX,0x6
0042fe3f  7414                      JZ LAB_0042fe55
0042fe41  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fe48  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0042fe4b  6a01                      PUSH 0x1
0042fe4d  52                        PUSH EDX
0042fe4e  e83d72feff                CALL FUN_00417090  ; FUN_00417090
0042fe53  eb2b                      JMP LAB_0042fe80
LAB_0042fe55:
0042fe55  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fe5c  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0042fe5f  6a11                      PUSH 0x11
0042fe61  50                        PUSH EAX
0042fe62  e82972feff                CALL FUN_00417090  ; FUN_00417090
0042fe67  eb17                      JMP LAB_0042fe80
LAB_0042fe69:
0042fe69  8b92ac000000              MOV EDX,dword ptr [EDX + 0xac]
0042fe6f  83faff                    CMP EDX,-0x1
0042fe72  7e11                      JLE LAB_0042fe85
0042fe74  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0042fe77  ddd8                      FSTP ST0
0042fe79  52                        PUSH EDX
0042fe7a  51                        PUSH ECX
0042fe7b  e83071feff                CALL FUN_00416fb0  ; FUN_00416fb0
LAB_0042fe80:
0042fe80  d9ee                      FLDZ
0042fe82  83c408                    ADD ESP,0x8
LAB_0042fe85:
0042fe85  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fe8c  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042fe92  8b8af8060000              MOV ECX,dword ptr [EDX + 0x6f8]
0042fe98  83f906                    CMP ECX,0x6
0042fe9b  894c2410                  MOV dword ptr [ESP + local_70],ECX
0042fe9f  0f845c010000              JZ LAB_00430001
0042fea5  8b8040030000              MOV EAX,dword ptr [EAX + 0x340]
0042feab  85c0                      TEST EAX,EAX
0042fead  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0042feb1  8b4944                    MOV ECX,dword ptr [ECX + local_14]
0042feb4  89442414                  MOV dword ptr [ESP + local_6c],EAX
0042feb8  7e0c                      JLE LAB_0042fec6
0042feba  8bc1                      MOV EAX,ECX
0042febc  6bc064                    IMUL EAX,EAX,0x64
0042febf  99                        CDQ
0042fec0  f77c2414                  IDIV dword ptr [ESP + local_6c]
0042fec4  8bc8                      MOV ECX,EAX
LAB_0042fec6:
0042fec6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fecd  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
0042fed3  85c0                      TEST EAX,EAX
0042fed5  89442414                  MOV dword ptr [ESP + local_6c],EAX
0042fed9  7e77                      JLE LAB_0042ff52
0042fedb  b867666666                MOV EAX,0x66666667
0042fee0  f7e9                      IMUL ECX
0042fee2  c1fa02                    SAR EDX,0x2
0042fee5  8bc2                      MOV EAX,EDX
0042fee7  c1e81f                    SHR EAX,0x1f
0042feea  03c2                      ADD EAX,EDX
0042feec  3b442414                  CMP EAX,dword ptr [ESP + local_6c]
0042fef0  7c60                      JL LAB_0042ff52
0042fef2  837c241000                CMP dword ptr [ESP + local_70],0x0
0042fef7  7559                      JNZ LAB_0042ff52
0042fef9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ff00  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
0042ff07  7549                      JNZ LAB_0042ff52
0042ff09  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0042ff10  8b8254030000              MOV EAX,dword ptr [EDX + 0x354]
0042ff16  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
0042ff1d  ba01000000                MOV EDX,0x1
0042ff22  019058030000              ADD dword ptr [EAX + 0x358],EDX
0042ff28  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ff2f  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0042ff35  85c0                      TEST EAX,EAX
0042ff37  7e19                      JLE LAB_0042ff52
0042ff39  83f803                    CMP EAX,0x3
0042ff3c  7d14                      JGE LAB_0042ff52
0042ff3e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ff45  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0042ff4b  011485601b4500            ADD dword ptr [EAX*0x4 + DAT_00451b60],EDX  ; DAT_00451b60
LAB_0042ff52:
0042ff52  b867666666                MOV EAX,0x66666667
0042ff57  f7e9                      IMUL ECX
0042ff59  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ff60  c1fa02                    SAR EDX,0x2
0042ff63  8bca                      MOV ECX,EDX
0042ff65  c1e91f                    SHR ECX,0x1f
0042ff68  03ca                      ADD ECX,EDX
0042ff6a  2988fc020000              SUB dword ptr [EAX + 0x2fc],ECX
0042ff70  b855555555                MOV EAX,0x55555555
0042ff75  f7e9                      IMUL ECX
0042ff77  2bd1                      SUB EDX,ECX
0042ff79  d1fa                      SAR EDX,0x1
0042ff7b  8bc2                      MOV EAX,EDX
0042ff7d  c1e81f                    SHR EAX,0x1f
0042ff80  03c2                      ADD EAX,EDX
0042ff82  8bd0                      MOV EDX,EAX
0042ff84  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ff8b  019000030000              ADD dword ptr [EAX + 0x300],EDX
0042ff91  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ff98  01884c030000              ADD dword ptr [EAX + 0x34c],ECX
0042ff9e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ffa5  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042ffab  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042ffb2  7523                      JNZ LAB_0042ffd7
0042ffb4  83baf4020000ff            CMP dword ptr [EDX + 0x2f4],-0x1
0042ffbb  751a                      JNZ LAB_0042ffd7
0042ffbd  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0042ffc4  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
0042ffca  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0042ffd1  018848030000              ADD dword ptr [EAX + 0x348],ECX
LAB_0042ffd7:
0042ffd7  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0042ffde  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0042ffe4  85c0                      TEST EAX,EAX
0042ffe6  7e19                      JLE LAB_00430001
0042ffe8  83f803                    CMP EAX,0x3
0042ffeb  7d14                      JGE LAB_00430001
0042ffed  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0042fff4  8b8244030000              MOV EAX,dword ptr [EDX + 0x344]
0042fffa  010c85681b4500            ADD dword ptr [EAX*0x4 + DAT_00451b68],ECX  ; DAT_00451b68
LAB_00430001:
00430001  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430008  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043000e  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
00430014  83f801                    CMP EAX,0x1
00430017  740f                      JZ LAB_00430028
00430019  83f802                    CMP EAX,0x2
0043001c  740a                      JZ LAB_00430028
0043001e  83f804                    CMP EAX,0x4
00430021  7405                      JZ LAB_00430028
00430023  83f806                    CMP EAX,0x6
00430026  752d                      JNZ LAB_00430055
LAB_00430028:
00430028  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0043002c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430033  8b5144                    MOV EDX,dword ptr [ECX + local_14]
00430036  29901c030000              SUB dword ptr [EAX + 0x31c],EDX
0043003c  83794064                  CMP dword ptr [ECX + local_18],0x64
00430040  7517                      JNZ LAB_00430059
00430042  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430049  c7801c030000ffffffff      MOV dword ptr [EAX + 0x31c],0xffffffff
00430053  eb04                      JMP LAB_00430059
LAB_00430055:
00430055  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
LAB_00430059:
00430059  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430060  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00430067  7f0a                      JG LAB_00430073
00430069  c780b000000050000000      MOV dword ptr [EAX + 0xb0],0x50
LAB_00430073:
00430073  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043007a  c7828800000000000000      MOV dword ptr [EDX + 0x88],0x0
00430084  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043008b  8b5140                    MOV EDX,dword ptr [ECX + local_18]
0043008e  0190b8000000              ADD dword ptr [EAX + 0xb8],EDX
00430094  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043009b  83402001                  ADD dword ptr [EAX + 0x20],0x1
0043009f  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004300a6  c780b400000003000000      MOV dword ptr [EAX + 0xb4],0x3
004300b0  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004300b7  c782b4000000fbffffff      MOV dword ptr [EDX + 0xb4],0xfffffffb
004300c1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004300c8  83781400                  CMP dword ptr [EAX + 0x14],0x0
004300cc  0f85dc010000              JNZ LAB_004302ae
004300d2  83b8b80000001e            CMP dword ptr [EAX + 0xb8],0x1e
004300d9  7e13                      JLE LAB_004300ee
004300db  8b542418                  MOV EDX,dword ptr [ESP + local_68]
004300df  837a0807                  CMP dword ptr [EDX + 0x8],0x7
004300e3  7509                      JNZ LAB_004300ee
004300e5  c7407070000000            MOV dword ptr [EAX + 0x70],0x70
004300ec  eb0d                      JMP LAB_004300fb
LAB_004300ee:
004300ee  8378706e                  CMP dword ptr [EAX + 0x70],0x6e
004300f2  7507                      JNZ LAB_004300fb
004300f4  c740706f000000            MOV dword ptr [EAX + 0x70],0x6f
LAB_004300fb:
004300fb  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430102  83bab000000050            CMP dword ptr [EDX + 0xb0],0x50
00430109  0f85ba000000              JNZ LAB_004301c9
0043010f  dd05407a4400              FLD double ptr [DAT_00447a40]  ; DAT_00447a40
00430115  dc5240                    FCOM double ptr [EDX + 0x40]
00430118  dfe0                      FNSTSW AX
0043011a  f6c441                    TEST AH,0x41
0043011d  0f85a4000000              JNZ LAB_004301c7
00430123  dd0550904400              FLD double ptr [DAT_00449050]  ; DAT_00449050
00430129  dc5a40                    FCOMP double ptr [EDX + 0x40]
0043012c  dfe0                      FNSTSW AX
0043012e  f6c405                    TEST AH,0x5
00430131  0f8a90000000              JP LAB_004301c7
00430137  83791400                  CMP dword ptr [ECX + local_44],0x0
0043013b  0f8586000000              JNZ LAB_004301c7
00430141  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430148  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0043014b  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00430151  69d278010000              IMUL EDX,EDX,0x178
00430157  81bc02ac070000d0070000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x7d0
00430162  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430169  7530                      JNZ LAB_0043019b
0043016b  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0043016e  ddd8                      FSTP ST0
00430170  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430177  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
0043017a  dd4028                    FLD double ptr [EAX + 0x28]
0043017d  7d0e                      JGE LAB_0043018d
0043017f  dc0540794400              FADD double ptr [DAT_00447940]  ; DAT_00447940
00430185  dd5828                    FSTP double ptr [EAX + 0x28]
00430188  e982010000                JMP LAB_0043030f
LAB_0043018d:
0043018d  dc2540794400              FSUB double ptr [DAT_00447940]  ; DAT_00447940
00430193  dd5828                    FSTP double ptr [EAX + 0x28]
00430196  e974010000                JMP LAB_0043030f
LAB_0043019b:
0043019b  0fbe8080000000            MOVSX EAX,byte ptr [EAX + 0x80]
004301a2  03c0                      ADD EAX,EAX
004301a4  ba01000000                MOV EDX,0x1
004301a9  2bd0                      SUB EDX,EAX
004301ab  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004301b2  89542418                  MOV dword ptr [ESP + local_68],EDX
004301b6  db442418                  FILD dword ptr [ESP + local_68]
004301ba  dec9                      FMULP
004301bc  dc4028                    FADD double ptr [EAX + 0x28]
004301bf  dd5828                    FSTP double ptr [EAX + 0x28]
004301c2  e948010000                JMP LAB_0043030f
LAB_004301c7:
004301c7  ddd8                      FSTP ST0
LAB_004301c9:
004301c9  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004301d0  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004301d3  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004301d9  69d278010000              IMUL EDX,EDX,0x178
004301df  81bc02ac070000d0070000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x7d0
004301ea  7528                      JNZ LAB_00430214
004301ec  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004301f3  db4114                    FILD dword ptr [ECX + local_44]
004301f6  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
004301f9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430200  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
00430203  0f8d74010000              JGE LAB_0043037d
00430209  dc4028                    FADD double ptr [EAX + 0x28]
0043020c  dd5828                    FSTP double ptr [EAX + 0x28]
0043020f  e9fb000000                JMP LAB_0043030f
LAB_00430214:
00430214  8b412c                    MOV EAX,dword ptr [ECX + local_2c]
00430217  83f816                    CMP EAX,0x16
0043021a  746a                      JZ LAB_00430286
0043021c  83f817                    CMP EAX,0x17
0043021f  7465                      JZ LAB_00430286
00430221  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430228  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0043022f  751d                      JNZ LAB_0043024e
00430231  8b4114                    MOV EAX,dword ptr [ECX + local_44]
00430234  99                        CDQ
00430235  2bc2                      SUB EAX,EDX
00430237  d1f8                      SAR EAX,0x1
00430239  89442418                  MOV dword ptr [ESP + local_68],EAX
0043023d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430244  db442418                  FILD dword ptr [ESP + local_68]
00430248  dc4028                    FADD double ptr [EAX + 0x28]
0043024b  dd5828                    FSTP double ptr [EAX + 0x28]
LAB_0043024e:
0043024e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430255  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0043025c  0f85ad000000              JNZ LAB_0043030f
00430262  8b4114                    MOV EAX,dword ptr [ECX + local_44]
00430265  99                        CDQ
00430266  2bc2                      SUB EAX,EDX
00430268  d1f8                      SAR EAX,0x1
0043026a  f7d8                      NEG EAX
0043026c  89442418                  MOV dword ptr [ESP + local_68],EAX
00430270  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430277  db442418                  FILD dword ptr [ESP + local_68]
LAB_0043027b:
0043027b  dc4028                    FADD double ptr [EAX + 0x28]
0043027e  dd5828                    FSTP double ptr [EAX + 0x28]
00430281  e989000000                JMP LAB_0043030f
LAB_00430286:
00430286  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043028d  db4114                    FILD dword ptr [ECX + local_44]
00430290  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00430293  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043029a  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
0043029d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004302a4  7ed5                      JLE LAB_0043027b
004302a6  dc6828                    FSUBR double ptr [EAX + 0x28]
004302a9  dd5828                    FSTP double ptr [EAX + 0x28]
004302ac  eb61                      JMP LAB_0043030f
LAB_004302ae:
004302ae  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004302b5  83bab000000050            CMP dword ptr [EDX + 0xb0],0x50
004302bc  757f                      JNZ LAB_0043033d
004302be  dd0540794400              FLD double ptr [DAT_00447940]  ; DAT_00447940
004302c4  dc5240                    FCOM double ptr [EDX + 0x40]
004302c7  dfe0                      FNSTSW AX
004302c9  f6c441                    TEST AH,0x41
004302cc  756d                      JNZ LAB_0043033b
004302ce  dd05f09a4400              FLD double ptr [DAT_00449af0]  ; DAT_00449af0
004302d4  dc5a40                    FCOMP double ptr [EDX + 0x40]
004302d7  dfe0                      FNSTSW AX
004302d9  f6c405                    TEST AH,0x5
004302dc  7a5d                      JP LAB_0043033b
004302de  83791406                  CMP dword ptr [ECX + local_44],0x6
004302e2  7d57                      JGE LAB_0043033b
004302e4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004302eb  0fbe8880000000            MOVSX ECX,byte ptr [EAX + 0x80]
004302f2  03c9                      ADD ECX,ECX
004302f4  b801000000                MOV EAX,0x1
004302f9  2bc1                      SUB EAX,ECX
004302fb  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
004302ff  89442418                  MOV dword ptr [ESP + local_68],EAX
00430303  db442418                  FILD dword ptr [ESP + local_68]
00430307  dec9                      FMULP
LAB_00430309:
00430309  dc4228                    FADD double ptr [EDX + 0x28]
LAB_0043030c:
0043030c  dd5a28                    FSTP double ptr [EDX + 0x28]
LAB_0043030f:
0043030f  8b4120                    MOV EAX,dword ptr [ECX + local_38]
00430312  83f804                    CMP EAX,0x4
00430315  0f8d8c000000              JGE LAB_004303a7
0043031b  83792400                  CMP dword ptr [ECX + local_34],0x0
0043031f  0f8582000000              JNZ LAB_004303a7
00430325  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0043032c  c782ec00000004000000      MOV dword ptr [EDX + 0xec],0x4
00430336  e993000000                JMP LAB_004303ce
LAB_0043033b:
0043033b  ddd8                      FSTP ST0
LAB_0043033d:
0043033d  8b412c                    MOV EAX,dword ptr [ECX + local_2c]
00430340  83f816                    CMP EAX,0x16
00430343  7440                      JZ LAB_00430385
00430345  83f817                    CMP EAX,0x17
00430348  743b                      JZ LAB_00430385
0043034a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430351  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
00430358  7509                      JNZ LAB_00430363
0043035a  db4114                    FILD dword ptr [ECX + local_44]
0043035d  dc4228                    FADD double ptr [EDX + 0x28]
00430360  dd5a28                    FSTP double ptr [EDX + 0x28]
LAB_00430363:
00430363  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0043036a  80ba8000000001            CMP byte ptr [EDX + 0x80],0x1
00430371  759c                      JNZ LAB_0043030f
00430373  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043037a  db4114                    FILD dword ptr [ECX + local_44]
LAB_0043037d:
0043037d  dc6828                    FSUBR double ptr [EAX + 0x28]
00430380  dd5828                    FSTP double ptr [EAX + 0x28]
00430383  eb8a                      JMP LAB_0043030f
LAB_00430385:
00430385  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00430388  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043038f  3b4810                    CMP ECX,dword ptr [EAX + 0x10]
00430392  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
00430396  db4114                    FILD dword ptr [ECX + local_44]
00430399  0f8e6affffff              JLE LAB_00430309
0043039f  dc6a28                    FSUBR double ptr [EDX + 0x28]
004303a2  e965ffffff                JMP LAB_0043030c
LAB_004303a7:
004303a7  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004303ae  8982ec000000              MOV dword ptr [EDX + 0xec],EAX
004303b4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004303bb  ba0c000000                MOV EDX,0xc
004303c0  3990ec000000              CMP dword ptr [EAX + 0xec],EDX
004303c6  7e06                      JLE LAB_004303ce
004303c8  8990ec000000              MOV dword ptr [EAX + 0xec],EDX
LAB_004303ce:
004303ce  8b4124                    MOV EAX,dword ptr [ECX + local_34]
004303d1  85c0                      TEST EAX,EAX
004303d3  7e3b                      JLE LAB_00430410
004303d5  83f804                    CMP EAX,0x4
004303d8  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004303df  7e27                      JLE LAB_00430408
004303e1  8a4924                    MOV CL,byte ptr [ECX + local_34]
004303e4  888c18f0000000            MOV byte ptr [EAX + EBX*0x1 + 0xf0],CL
004303eb  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004303f2  80bc1af00000000c          CMP byte ptr [EDX + EBX*0x1 + 0xf0],0xc
004303fa  8d841af0000000            LEA EAX,[EDX + EBX*0x1 + 0xf0]
00430401  7e0d                      JLE LAB_00430410
00430403  c6000c                    MOV byte ptr [EAX],0xc
00430406  eb08                      JMP LAB_00430410
LAB_00430408:
00430408  c68418f000000004          MOV byte ptr [EAX + EBX*0x1 + 0xf0],0x4
LAB_00430410:
00430410  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430417  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0043041e  7d19                      JGE LAB_00430439
00430420  8b88a0000000              MOV ECX,dword ptr [EAX + 0xa0]
00430426  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0043042d  8b80b4000000              MOV EAX,dword ptr [EAX + 0xb4]
00430433  8982b4000000              MOV dword ptr [EDX + 0xb4],EAX
LAB_00430439:
00430439  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430440  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00430443  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00430449  69c978010000              IMUL ECX,ECX,0x178
0043044f  81bc11ac070000ea030000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x3ea
0043045a  755c                      JNZ LAB_004304b8
0043045c  6a10                      PUSH 0x10
0043045e  ddd8                      FSTP ST0
00430460  68f3000000                PUSH 0xf3
00430465  e8066dfeff                CALL FUN_00417170  ; FUN_00417170
0043046a  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430471  894170                    MOV dword ptr [ECX + 0x70],EAX
00430474  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043047b  dd4228                    FLD double ptr [EDX + 0x28]
0043047e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430485  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
0043048b  83c408                    ADD ESP,0x8
0043048e  d9e0                      FCHS
00430490  dd5840                    FSTP double ptr [EAX + 0x40]
00430493  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0043049a  dd0558904400              FLD double ptr [DAT_00449058]  ; DAT_00449058
004304a0  dd5948                    FSTP double ptr [ECX + 0x48]
004304a3  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004304aa  dd4050                    FLD double ptr [EAX + 0x50]
004304ad  dc3598794400              FDIV double ptr [DAT_00447998]  ; DAT_00447998
004304b3  dd5850                    FSTP double ptr [EAX + 0x50]
004304b6  d9ee                      FLDZ
LAB_004304b8:
004304b8  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004304bf  8b5170                    MOV EDX,dword ptr [ECX + 0x70]
004304c2  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
004304c8  69d278010000              IMUL EDX,EDX,0x178
004304ce  81bc02ac070000d0070000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x7d0
004304d9  7545                      JNZ LAB_00430520
004304db  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004304e2  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
004304e5  395110                    CMP dword ptr [ECX + 0x10],EDX
004304e8  7e0d                      JLE LAB_004304f7
004304ea  dc5140                    FCOM double ptr [ECX + 0x40]
004304ed  dfe0                      FNSTSW AX
004304ef  f6c441                    TEST AH,0x41
004304f2  740f                      JZ LAB_00430503
004304f4  395110                    CMP dword ptr [ECX + 0x10],EDX
LAB_004304f7:
004304f7  7d27                      JGE LAB_00430520
004304f9  dc5140                    FCOM double ptr [ECX + 0x40]
004304fc  dfe0                      FNSTSW AX
004304fe  f6c405                    TEST AH,0x5
00430501  7a1d                      JP LAB_00430520
LAB_00430503:
00430503  dd4140                    FLD double ptr [ECX + 0x40]
00430506  dd0578924400              FLD double ptr [DAT_00449278]  ; DAT_00449278
0043050c  dcf9                      FDIV ST1,ST0
0043050e  d9c9                      FXCH
00430510  dd5940                    FSTP double ptr [ECX + 0x40]
00430513  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043051a  dc7850                    FDIVR double ptr [EAX + 0x50]
0043051d  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00430520:
00430520  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430527  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0043052a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00430530  69c978010000              IMUL ECX,ECX,0x178
00430536  81bc0aac070000b80b0000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0xbb8
00430541  0f8533130000              JNZ LAB_0043187a
00430547  c740700a000000            MOV dword ptr [EAX + 0x70],0xa
0043054e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430555  c7808800000000000000      MOV dword ptr [EAX + 0x88],0x0
0043055f  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430566  dd5140                    FST double ptr [ECX + 0x40]
00430569  e90c130000                JMP LAB_0043187a
LAB_0043056e:
0043056e  83fa06                    CMP EDX,0x6
00430571  7513                      JNZ LAB_00430586
00430573  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043057a  c682ea00000003            MOV byte ptr [EDX + 0xea],0x3
00430581  e9f4120000                JMP LAB_0043187a
LAB_00430586:
00430586  b901000000                MOV ECX,0x1
0043058b  3bd1                      CMP EDX,ECX
0043058d  0f85bc020000              JNZ LAB_0043084f
00430593  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043059a  dd5040                    FST double ptr [EAX + 0x40]
0043059d  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004305a4  dd5140                    FST double ptr [ECX + 0x40]
004305a7  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004305ae  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
004305b1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004305b8  3b4a10                    CMP ECX,dword ptr [EDX + 0x10]
004305bb  b101                      MOV CL,0x1
004305bd  0f9fc2                    SETG DL
004305c0  889080000000              MOV byte ptr [EAX + 0x80],DL
004305c6  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004305cd  2a8880000000              SUB CL,byte ptr [EAX + 0x80]
004305d3  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004305da  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
004305de  888a80000000              MOV byte ptr [EDX + 0x80],CL
004305e4  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004305eb  8b5030                    MOV EDX,dword ptr [EAX + local_28]
004305ee  895170                    MOV dword ptr [ECX + 0x70],EDX
004305f1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004305f8  8b5038                    MOV EDX,dword ptr [EAX + local_20]
004305fb  895170                    MOV dword ptr [ECX + 0x70],EDX
004305fe  8b5030                    MOV EDX,dword ptr [EAX + local_28]
00430601  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430608  69d278010000              IMUL EDX,EDX,0x178
0043060e  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00430614  8b941130080000            MOV EDX,dword ptr [ECX + EDX*0x1 + 0x830]
0043061b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430622  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00430628  89542410                  MOV dword ptr [ESP + local_70],EDX
0043062c  8b5038                    MOV EDX,dword ptr [EAX + local_20]
0043062f  69d278010000              IMUL EDX,EDX,0x178
00430635  8b941130080000            MOV EDX,dword ptr [ECX + EDX*0x1 + 0x830]
0043063c  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430643  89542414                  MOV dword ptr [ESP + local_6c],EDX
00430647  db4110                    FILD dword ptr [ECX + 0x10]
0043064a  dd5958                    FSTP double ptr [ECX + 0x58]
0043064d  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430654  db4114                    FILD dword ptr [ECX + 0x14]
00430657  dd5960                    FSTP double ptr [ECX + 0x60]
0043065a  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430661  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
00430668  0f859f000000              JNZ LAB_0043070d
0043066e  8b4030                    MOV EAX,dword ptr [EAX + local_28]
00430671  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00430677  69c078010000              IMUL EAX,EAX,0x178
0043067d  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00430680  2b8c10f4070000            SUB ECX,dword ptr [EAX + EDX*0x1 + 0x7f4]
00430687  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
0043068b  8b4038                    MOV EAX,dword ptr [EAX + local_20]
0043068e  69c078010000              IMUL EAX,EAX,0x178
00430694  2b8c10f4070000            SUB ECX,dword ptr [EAX + EDX*0x1 + 0x7f4]
0043069b  034c2414                  ADD ECX,dword ptr [ESP + local_6c]
0043069f  034c2410                  ADD ECX,dword ptr [ESP + local_70]
004306a3  894c2418                  MOV dword ptr [ESP + local_68],ECX
004306a7  db442418                  FILD dword ptr [ESP + local_68]
004306ab  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004306b2  dd5958                    FSTP double ptr [ECX + 0x58]
004306b5  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
004306b9  8b5138                    MOV EDX,dword ptr [ECX + local_20]
004306bc  8b4930                    MOV ECX,dword ptr [ECX + local_28]
004306bf  69d278010000              IMUL EDX,EDX,0x178
004306c5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004306cc  69c978010000              IMUL ECX,ECX,0x178
004306d2  8b9c9e94010000            MOV EBX,dword ptr [ESI + EBX*0x4 + 0x194]
004306d9  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004306df  8b9410f8070000            MOV EDX,dword ptr [EAX + EDX*0x1 + 0x7f8]
004306e6  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
004306ec  2b940bf8070000            SUB EDX,dword ptr [EBX + ECX*0x1 + 0x7f8]
004306f3  8b5d08                    MOV EBX,dword ptr [EBP + Stack[0x4]]
004306f6  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004306fd  035014                    ADD EDX,dword ptr [EAX + 0x14]
00430700  89542418                  MOV dword ptr [ESP + local_68],EDX
00430704  db442418                  FILD dword ptr [ESP + local_68]
00430708  e99d000000                JMP LAB_004307aa
LAB_0043070d:
0043070d  8b5030                    MOV EDX,dword ptr [EAX + local_28]
00430710  8b4038                    MOV EAX,dword ptr [EAX + local_20]
00430713  69d278010000              IMUL EDX,EDX,0x178
00430719  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0043071f  69c078010000              IMUL EAX,EAX,0x178
00430725  8b940af4070000            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x7f4]
0043072c  039408f4070000            ADD EDX,dword ptr [EAX + ECX*0x1 + 0x7f4]
00430733  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043073a  035010                    ADD EDX,dword ptr [EAX + 0x10]
0043073d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430744  2b542414                  SUB EDX,dword ptr [ESP + local_6c]
00430748  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0043074c  2b542410                  SUB EDX,dword ptr [ESP + local_70]
00430750  89542418                  MOV dword ptr [ESP + local_68],EDX
00430754  db442418                  FILD dword ptr [ESP + local_68]
00430758  dd5858                    FSTP double ptr [EAX + 0x58]
0043075b  8b5138                    MOV EDX,dword ptr [ECX + local_20]
0043075e  8b4930                    MOV ECX,dword ptr [ECX + local_28]
00430761  69d278010000              IMUL EDX,EDX,0x178
00430767  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043076e  69c978010000              IMUL ECX,ECX,0x178
00430774  8b9c9e94010000            MOV EBX,dword ptr [ESI + EBX*0x4 + 0x194]
0043077b  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00430781  8b9410f8070000            MOV EDX,dword ptr [EAX + EDX*0x1 + 0x7f8]
00430788  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
0043078e  2b940bf8070000            SUB EDX,dword ptr [EBX + ECX*0x1 + 0x7f8]
00430795  8b5d08                    MOV EBX,dword ptr [EBP + Stack[0x4]]
00430798  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043079f  035014                    ADD EDX,dword ptr [EAX + 0x14]
004307a2  89542418                  MOV dword ptr [ESP + local_68],EDX
004307a6  db442418                  FILD dword ptr [ESP + local_68]
LAB_004307aa:
004307aa  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004307b1  dd5860                    FSTP double ptr [EAX + 0x60]
004307b4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004307bb  db4010                    FILD dword ptr [EAX + 0x10]
004307be  dc6058                    FSUB double ptr [EAX + 0x58]
004307c1  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
004307c7  dd4058                    FLD double ptr [EAX + 0x58]
004307ca  d8c1                      FADD ST0,ST1
004307cc  dd5858                    FSTP double ptr [EAX + 0x58]
004307cf  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004307d6  dc4058                    FADD double ptr [EAX + 0x58]
004307d9  dd5858                    FSTP double ptr [EAX + 0x58]
004307dc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004307e3  dd4058                    FLD double ptr [EAX + 0x58]
004307e6  e8e5480100                CALL FUN_004450d0  ; FUN_004450d0
004307eb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004307f2  894110                    MOV dword ptr [ECX + 0x10],EAX
004307f5  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004307fc  dd4058                    FLD double ptr [EAX + 0x58]
004307ff  e8cc480100                CALL FUN_004450d0  ; FUN_004450d0
00430804  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0043080b  894110                    MOV dword ptr [ECX + 0x10],EAX
0043080e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430815  89b88c000000              MOV dword ptr [EAX + 0x8c],EDI
0043081b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430822  899990000000              MOV dword ptr [ECX + 0x90],EBX
00430828  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0043082f  c782940000002c010000      MOV dword ptr [EDX + 0x94],0x12c
00430839  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430840  c780b000000000000000      MOV dword ptr [EAX + 0xb0],0x0
0043084a  e92b100000                JMP LAB_0043187a
LAB_0043084f:
0043084f  83fa07                    CMP EDX,0x7
00430852  0f8554010000              JNZ LAB_004309ac
00430858  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043085f  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
00430866  0f8540010000              JNZ LAB_004309ac
0043086c  898898000000              MOV dword ptr [EAX + 0x98],ECX
00430872  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430879  c78298000000ffffffff      MOV dword ptr [EDX + 0x98],0xffffffff
00430883  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043088a  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
00430890  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430897  898264030000              MOV dword ptr [EDX + 0x364],EAX
0043089d  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004308a4  89ba9c000000              MOV dword ptr [EDX + 0x9c],EDI
004308aa  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004308b1  8998a0000000              MOV dword ptr [EAX + 0xa0],EBX
004308b7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004308be  899a54030000              MOV dword ptr [EDX + 0x354],EBX
004308c4  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004308cb  01885c030000              ADD dword ptr [EAX + 0x35c],ECX
004308d1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004308d8  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004308de  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
004308e4  83f878                    CMP EAX,0x78
004308e7  7405                      JZ LAB_004308ee
004308e9  83f87c                    CMP EAX,0x7c
004308ec  7511                      JNZ LAB_004308ff
LAB_004308ee:
004308ee  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004308f5  c7829800000065000000      MOV dword ptr [EDX + 0x98],0x65
LAB_004308ff:
004308ff  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430906  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0043090c  b904000000                MOV ECX,0x4
00430911  398af8060000              CMP dword ptr [EDX + 0x6f8],ECX
00430917  751e                      JNZ LAB_00430937
00430919  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430920  898898000000              MOV dword ptr [EAX + 0x98],ECX
00430926  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043092d  c78298000000fcffffff      MOV dword ptr [EDX + 0x98],0xfffffffc
LAB_00430937:
00430937  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043093e  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00430944  83baf806000006            CMP dword ptr [EDX + 0x6f8],0x6
0043094b  0f85290f0000              JNZ LAB_0043187a
00430951  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00430958  7e13                      JLE LAB_0043096d
0043095a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430961  c7809800000006000000      MOV dword ptr [EAX + 0x98],0x6
0043096b  eb1e                      JMP LAB_0043098b
LAB_0043096d:
0043096d  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430974  898a98000000              MOV dword ptr [EDX + 0x98],ECX
0043097a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430981  c7801c03000000000000      MOV dword ptr [EAX + 0x31c],0x0
LAB_0043098b:
0043098b  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430992  8b9198000000              MOV EDX,dword ptr [ECX + 0x98]
00430998  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043099f  f7da                      NEG EDX
004309a1  899098000000              MOV dword ptr [EAX + 0x98],EDX
004309a7  e9ce0e0000                JMP LAB_0043187a
LAB_004309ac:
004309ac  83fa02                    CMP EDX,0x2
004309af  0f85d7020000              JNZ LAB_00430c8c
004309b5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004309bc  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
004309c2  3988f8060000              CMP dword ptr [EAX + 0x6f8],ECX
004309c8  0f85a8000000              JNZ LAB_00430a76
004309ce  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004309d5  c7427073000000            MOV dword ptr [EDX + 0x70],0x73
004309dc  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004309e3  898898000000              MOV dword ptr [EAX + 0x98],ECX
004309e9  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004309f0  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
004309f6  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
004309fc  83f878                    CMP EAX,0x78
004309ff  7405                      JZ LAB_00430a06
00430a01  83f87c                    CMP EAX,0x7c
00430a04  7511                      JNZ LAB_00430a17
LAB_00430a06:
00430a06  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430a0d  c7829800000065000000      MOV dword ptr [EDX + 0x98],0x65
LAB_00430a17:
00430a17  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430a1e  c78098000000ffffffff      MOV dword ptr [EAX + 0x98],0xffffffff
00430a28  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430a2f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430a36  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00430a3c  899064030000              MOV dword ptr [EAX + 0x364],EDX
00430a42  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430a49  89b89c000000              MOV dword ptr [EAX + 0x9c],EDI
00430a4f  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430a56  899aa0000000              MOV dword ptr [EDX + 0xa0],EBX
00430a5c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430a63  899854030000              MOV dword ptr [EAX + 0x354],EBX
00430a69  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430a70  01885c030000              ADD dword ptr [EAX + 0x35c],ECX
LAB_00430a76:
00430a76  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430a7d  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
00430a83  b804000000                MOV EAX,0x4
00430a88  3982f8060000              CMP dword ptr [EDX + 0x6f8],EAX
00430a8e  757f                      JNZ LAB_00430b0f
00430a90  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430a97  c7427073000000            MOV dword ptr [EDX + 0x70],0x73
00430a9e  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430aa5  898298000000              MOV dword ptr [EDX + 0x98],EAX
00430aab  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430ab2  c78098000000fcffffff      MOV dword ptr [EAX + 0x98],0xfffffffc
00430abc  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430ac3  89ba9c000000              MOV dword ptr [EDX + 0x9c],EDI
00430ac9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430ad0  8998a0000000              MOV dword ptr [EAX + 0xa0],EBX
00430ad6  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430add  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430ae4  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00430aea  899064030000              MOV dword ptr [EAX + 0x364],EDX
00430af0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430af7  899854030000              MOV dword ptr [EAX + 0x354],EBX
00430afd  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430b04  01885c030000              ADD dword ptr [EAX + 0x35c],ECX
00430b0a  b804000000                MOV EAX,0x4
LAB_00430b0f:
00430b0f  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430b16  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
00430b1c  83baf806000006            CMP dword ptr [EDX + 0x6f8],0x6
00430b23  0f85b9000000              JNZ LAB_00430be2
00430b29  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430b30  c7427073000000            MOV dword ptr [EDX + 0x70],0x73
00430b37  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430b3e  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00430b45  7e13                      JLE LAB_00430b5a
00430b47  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430b4e  c7809800000006000000      MOV dword ptr [EAX + 0x98],0x6
00430b58  eb1e                      JMP LAB_00430b78
LAB_00430b5a:
00430b5a  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430b61  898298000000              MOV dword ptr [EDX + 0x98],EAX
00430b67  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430b6e  c7801c03000000000000      MOV dword ptr [EAX + 0x31c],0x0
LAB_00430b78:
00430b78  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430b7f  8b8298000000              MOV EAX,dword ptr [EDX + 0x98]
00430b85  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430b8c  f7d8                      NEG EAX
00430b8e  898298000000              MOV dword ptr [EDX + 0x98],EAX
00430b94  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430b9b  89b89c000000              MOV dword ptr [EAX + 0x9c],EDI
00430ba1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430ba8  899aa0000000              MOV dword ptr [EDX + 0xa0],EBX
00430bae  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430bb5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430bbc  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
00430bc2  898264030000              MOV dword ptr [EDX + 0x364],EAX
00430bc8  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430bcf  899a54030000              MOV dword ptr [EDX + 0x354],EBX
00430bd5  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430bdc  01885c030000              ADD dword ptr [EAX + 0x35c],ECX
LAB_00430be2:
00430be2  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430be9  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00430bef  83baf806000002            CMP dword ptr [EDX + 0x6f8],0x2
00430bf6  757e                      JNZ LAB_00430c76
00430bf8  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430bff  c7407074000000            MOV dword ptr [EAX + 0x70],0x74
00430c06  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430c0d  c7829800000002000000      MOV dword ptr [EDX + 0x98],0x2
00430c17  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430c1e  c78098000000feffffff      MOV dword ptr [EAX + 0x98],0xfffffffe
00430c28  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430c2f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430c36  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00430c3c  899064030000              MOV dword ptr [EAX + 0x364],EDX
00430c42  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430c49  89b89c000000              MOV dword ptr [EAX + 0x9c],EDI
00430c4f  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430c56  899aa0000000              MOV dword ptr [EDX + 0xa0],EBX
00430c5c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430c63  899854030000              MOV dword ptr [EAX + 0x354],EBX
00430c69  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430c70  01885c030000              ADD dword ptr [EAX + 0x35c],ECX
LAB_00430c76:
00430c76  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430c7d  c7818800000000000000      MOV dword ptr [ECX + 0x88],0x0
00430c87  e9ee0b0000                JMP LAB_0043187a
LAB_00430c8c:
00430c8c  83fa08                    CMP EDX,0x8
00430c8f  755a                      JNZ LAB_00430ceb
00430c91  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
00430c95  8b5044                    MOV EDX,dword ptr [EAX + local_14]
00430c98  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430c9f  81c2e8030000              ADD EDX,0x3e8
00430ca5  8991e0000000              MOV dword ptr [ECX + 0xe0],EDX
00430cab  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430cb2  8b4014                    MOV EAX,dword ptr [EAX + local_44]
00430cb5  894270                    MOV dword ptr [EDX + 0x70],EAX
00430cb8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430cbf  dd4158                    FLD double ptr [ECX + 0x58]
00430cc2  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430cc9  dd5a58                    FSTP double ptr [EDX + 0x58]
00430ccc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430cd3  dd4068                    FLD double ptr [EAX + 0x68]
00430cd6  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430cdd  dc05087a4400              FADD double ptr [DAT_00447a08]  ; DAT_00447a08
00430ce3  dd5968                    FSTP double ptr [ECX + 0x68]
00430ce6  e98f0b0000                JMP LAB_0043187a
LAB_00430ceb:
00430ceb  83fa09                    CMP EDX,0x9
00430cee  0f8585010000              JNZ LAB_00430e79
00430cf4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430cfb  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
00430d01  8b90f8060000              MOV EDX,dword ptr [EAX + 0x6f8]
00430d07  83fa03                    CMP EDX,0x3
00430d0a  0f854b010000              JNZ LAB_00430e5b
00430d10  8b80ac000000              MOV EAX,dword ptr [EAX + 0xac]
00430d16  83f8ff                    CMP EAX,-0x1
00430d19  7e11                      JLE LAB_00430d2c
00430d1b  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
00430d1e  ddd8                      FSTP ST0
00430d20  50                        PUSH EAX
00430d21  52                        PUSH EDX
00430d22  e88962feff                CALL FUN_00416fb0  ; FUN_00416fb0
00430d27  d9ee                      FLDZ
00430d29  83c408                    ADD ESP,0x8
LAB_00430d2c:
00430d2c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430d33  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00430d36  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00430d3c  69c978010000              IMUL ECX,ECX,0x178
00430d42  81bc11ac070000bd0b0000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xbbd
00430d4d  0f84d6000000              JZ LAB_00430e29
00430d53  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430d5a  c780b4000000fdffffff      MOV dword ptr [EAX + 0xb4],0xfffffffd
00430d64  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430d6b  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
00430d71  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430d78  898264030000              MOV dword ptr [EDX + 0x364],EAX
00430d7e  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430d85  8b8154030000              MOV EAX,dword ptr [ECX + 0x354]
00430d8b  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430d92  898254030000              MOV dword ptr [EDX + 0x354],EAX
00430d98  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430d9f  c681eb00000001            MOV byte ptr [ECX + 0xeb],0x1
00430da6  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430dad  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
00430db3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430dba  898854030000              MOV dword ptr [EAX + 0x354],ECX
00430dc0  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430dc7  c742701e000000            MOV dword ptr [EDX + 0x70],0x1e
00430dce  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430dd5  c7808800000000000000      MOV dword ptr [EAX + 0x88],0x0
00430ddf  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430de6  dd5130                    FST double ptr [ECX + 0x30]
00430de9  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430df0  dd5248                    FST double ptr [EDX + 0x48]
00430df3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430dfa  dd5028                    FST double ptr [EAX + 0x28]
00430dfd  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e04  dd5140                    FST double ptr [ECX + 0x40]
00430e07  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e0e  dd5238                    FST double ptr [EDX + 0x38]
00430e11  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e18  dd5050                    FST double ptr [EAX + 0x50]
00430e1b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e22  8919                      MOV dword ptr [ECX],EBX
00430e24  e9510a0000                JMP LAB_0043187a
LAB_00430e29:
00430e29  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430e30  c782b4000000fdffffff      MOV dword ptr [EDX + 0xb4],0xfffffffd
00430e3a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e41  c680eb00000001            MOV byte ptr [EAX + 0xeb],0x1
00430e48  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e4f  c7417028000000            MOV dword ptr [ECX + 0x70],0x28
00430e56  e91f0a0000                JMP LAB_0043187a
LAB_00430e5b:
00430e5b  85d2                      TEST EDX,EDX
00430e5d  0f85170a0000              JNZ LAB_0043187a
00430e63  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430e6a  c782fc02000000000000      MOV dword ptr [EDX + 0x2fc],0x0
00430e74  e9010a0000                JMP LAB_0043187a
LAB_00430e79:
00430e79  83fa0a                    CMP EDX,0xa
00430e7c  0f84ea070000              JZ LAB_0043166c
00430e82  83fa0b                    CMP EDX,0xb
00430e85  7514                      JNZ LAB_00430e9b
00430e87  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430e8e  83b82003000000            CMP dword ptr [EAX + 0x320],0x0
00430e95  0f8cd1070000              JL LAB_0043166c
LAB_00430e9b:
00430e9b  83fa03                    CMP EDX,0x3
00430e9e  0f85bc020000              JNZ LAB_00431160
00430ea4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430eab  dd5140                    FST double ptr [ECX + 0x40]
00430eae  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430eb5  dd5240                    FST double ptr [EDX + 0x40]
00430eb8  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00430ebf  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00430ec2  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430ec9  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
00430ecc  0f9fc1                    SETG CL
00430ecf  888880000000              MOV byte ptr [EAX + 0x80],CL
00430ed5  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430edc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430ee3  b001                      MOV AL,0x1
00430ee5  2a8280000000              SUB AL,byte ptr [EDX + 0x80]
00430eeb  888180000000              MOV byte ptr [ECX + 0x80],AL
00430ef1  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
00430ef5  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00430efc  8b4830                    MOV ECX,dword ptr [EAX + local_28]
00430eff  894a70                    MOV dword ptr [EDX + 0x70],ECX
00430f02  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00430f09  8b4838                    MOV ECX,dword ptr [EAX + local_20]
00430f0c  894a70                    MOV dword ptr [EDX + 0x70],ECX
00430f0f  8b5030                    MOV EDX,dword ptr [EAX + local_28]
00430f12  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430f19  69d278010000              IMUL EDX,EDX,0x178
00430f1f  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00430f25  8b941130080000            MOV EDX,dword ptr [ECX + EDX*0x1 + 0x830]
00430f2c  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430f33  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00430f39  89542410                  MOV dword ptr [ESP + local_70],EDX
00430f3d  8b5038                    MOV EDX,dword ptr [EAX + local_20]
00430f40  69d278010000              IMUL EDX,EDX,0x178
00430f46  8b941130080000            MOV EDX,dword ptr [ECX + EDX*0x1 + 0x830]
00430f4d  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430f54  89542414                  MOV dword ptr [ESP + local_6c],EDX
00430f58  db4110                    FILD dword ptr [ECX + 0x10]
00430f5b  dd5958                    FSTP double ptr [ECX + 0x58]
00430f5e  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430f65  db4114                    FILD dword ptr [ECX + 0x14]
00430f68  dd5960                    FSTP double ptr [ECX + 0x60]
00430f6b  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00430f72  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
00430f79  0f859f000000              JNZ LAB_0043101e
00430f7f  8b4030                    MOV EAX,dword ptr [EAX + local_28]
00430f82  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00430f88  69c078010000              IMUL EAX,EAX,0x178
00430f8e  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00430f91  2b8c10f4070000            SUB ECX,dword ptr [EAX + EDX*0x1 + 0x7f4]
00430f98  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
00430f9c  8b4038                    MOV EAX,dword ptr [EAX + local_20]
00430f9f  69c078010000              IMUL EAX,EAX,0x178
00430fa5  2b8c10f4070000            SUB ECX,dword ptr [EAX + EDX*0x1 + 0x7f4]
00430fac  034c2414                  ADD ECX,dword ptr [ESP + local_6c]
00430fb0  034c2410                  ADD ECX,dword ptr [ESP + local_70]
00430fb4  894c2418                  MOV dword ptr [ESP + local_68],ECX
00430fb8  db442418                  FILD dword ptr [ESP + local_68]
00430fbc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00430fc3  dd5958                    FSTP double ptr [ECX + 0x58]
00430fc6  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
00430fca  8b5138                    MOV EDX,dword ptr [ECX + local_20]
00430fcd  8b4930                    MOV ECX,dword ptr [ECX + local_28]
00430fd0  69d278010000              IMUL EDX,EDX,0x178
00430fd6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00430fdd  69c978010000              IMUL ECX,ECX,0x178
00430fe3  8b9c9e94010000            MOV EBX,dword ptr [ESI + EBX*0x4 + 0x194]
00430fea  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00430ff0  8b9410f8070000            MOV EDX,dword ptr [EAX + EDX*0x1 + 0x7f8]
00430ff7  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00430ffd  2b940bf8070000            SUB EDX,dword ptr [EBX + ECX*0x1 + 0x7f8]
00431004  8b5d08                    MOV EBX,dword ptr [EBP + Stack[0x4]]
00431007  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043100e  035014                    ADD EDX,dword ptr [EAX + 0x14]
00431011  89542418                  MOV dword ptr [ESP + local_68],EDX
00431015  db442418                  FILD dword ptr [ESP + local_68]
00431019  e99d000000                JMP LAB_004310bb
LAB_0043101e:
0043101e  8b5030                    MOV EDX,dword ptr [EAX + local_28]
00431021  8b4038                    MOV EAX,dword ptr [EAX + local_20]
00431024  69d278010000              IMUL EDX,EDX,0x178
0043102a  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00431030  69c078010000              IMUL EAX,EAX,0x178
00431036  8b940af4070000            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x7f4]
0043103d  039408f4070000            ADD EDX,dword ptr [EAX + ECX*0x1 + 0x7f4]
00431044  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043104b  035010                    ADD EDX,dword ptr [EAX + 0x10]
0043104e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431055  2b542414                  SUB EDX,dword ptr [ESP + local_6c]
00431059  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0043105d  2b542410                  SUB EDX,dword ptr [ESP + local_70]
00431061  89542418                  MOV dword ptr [ESP + local_68],EDX
00431065  db442418                  FILD dword ptr [ESP + local_68]
00431069  dd5858                    FSTP double ptr [EAX + 0x58]
0043106c  8b5138                    MOV EDX,dword ptr [ECX + local_20]
0043106f  8b4930                    MOV ECX,dword ptr [ECX + local_28]
00431072  69d278010000              IMUL EDX,EDX,0x178
00431078  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043107f  69c978010000              IMUL ECX,ECX,0x178
00431085  8b9c9e94010000            MOV EBX,dword ptr [ESI + EBX*0x4 + 0x194]
0043108c  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00431092  8b9410f8070000            MOV EDX,dword ptr [EAX + EDX*0x1 + 0x7f8]
00431099  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
0043109f  2b940bf8070000            SUB EDX,dword ptr [EBX + ECX*0x1 + 0x7f8]
004310a6  8b5d08                    MOV EBX,dword ptr [EBP + Stack[0x4]]
004310a9  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004310b0  035014                    ADD EDX,dword ptr [EAX + 0x14]
004310b3  89542418                  MOV dword ptr [ESP + local_68],EDX
004310b7  db442418                  FILD dword ptr [ESP + local_68]
LAB_004310bb:
004310bb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004310c2  dd5860                    FSTP double ptr [EAX + 0x60]
004310c5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004310cc  db4010                    FILD dword ptr [EAX + 0x10]
004310cf  dc6058                    FSUB double ptr [EAX + 0x58]
004310d2  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
004310d8  dd4058                    FLD double ptr [EAX + 0x58]
004310db  d8c1                      FADD ST0,ST1
004310dd  dd5858                    FSTP double ptr [EAX + 0x58]
004310e0  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004310e7  dc4058                    FADD double ptr [EAX + 0x58]
004310ea  dd5858                    FSTP double ptr [EAX + 0x58]
004310ed  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004310f4  dd4058                    FLD double ptr [EAX + 0x58]
004310f7  e8d43f0100                CALL FUN_004450d0  ; FUN_004450d0
004310fc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431103  894110                    MOV dword ptr [ECX + 0x10],EAX
00431106  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043110d  dd4058                    FLD double ptr [EAX + 0x58]
00431110  e8bb3f0100                CALL FUN_004450d0  ; FUN_004450d0
00431115  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0043111c  894110                    MOV dword ptr [ECX + 0x10],EAX
0043111f  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00431126  89b88c000000              MOV dword ptr [EAX + 0x8c],EDI
0043112c  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431133  899990000000              MOV dword ptr [ECX + 0x90],EBX
00431139  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00431140  c782940000002c010000      MOV dword ptr [EDX + 0x94],0x12c
0043114a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431151  c780b000000000000000      MOV dword ptr [EAX + 0xb0],0x0
0043115b  e91a070000                JMP LAB_0043187a
LAB_00431160:
00431160  83fa0e                    CMP EDX,0xe
00431163  0f85d6000000              JNZ LAB_0043123f
00431169  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00431170  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00431173  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0043117a  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0043117d  83c005                    ADD EAX,0x5
00431180  3bc8                      CMP ECX,EAX
00431182  7e20                      JLE LAB_004311a4
00431184  dc5240                    FCOM double ptr [EDX + 0x40]
00431187  dfe0                      FNSTSW AX
00431189  f6c405                    TEST AH,0x5
0043118c  7b0a                      JNP LAB_00431198
0043118e  dc5228                    FCOM double ptr [EDX + 0x28]
00431191  dfe0                      FNSTSW AX
00431193  f6c405                    TEST AH,0x5
00431196  7a0c                      JP LAB_004311a4
LAB_00431198:
00431198  c782f403000001000000      MOV dword ptr [EDX + 0x3f4],0x1
004311a2  eb28                      JMP LAB_004311cc
LAB_004311a4:
004311a4  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
004311a7  83c0fb                    ADD EAX,-0x5
004311aa  3bc8                      CMP ECX,EAX
004311ac  7d1e                      JGE LAB_004311cc
004311ae  dc5240                    FCOM double ptr [EDX + 0x40]
004311b1  dfe0                      FNSTSW AX
004311b3  f6c441                    TEST AH,0x41
004311b6  740a                      JZ LAB_004311c2
004311b8  dc5228                    FCOM double ptr [EDX + 0x28]
004311bb  dfe0                      FNSTSW AX
004311bd  f6c441                    TEST AH,0x41
004311c0  750a                      JNZ LAB_004311cc
LAB_004311c2:
004311c2  c782f003000001000000      MOV dword ptr [EDX + 0x3f0],0x1
LAB_004311cc:
004311cc  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004311d3  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
004311d6  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004311dd  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
004311e0  83c002                    ADD EAX,0x2
004311e3  3bc8                      CMP ECX,EAX
004311e5  7e23                      JLE LAB_0043120a
004311e7  dc5250                    FCOM double ptr [EDX + 0x50]
004311ea  dfe0                      FNSTSW AX
004311ec  f6c405                    TEST AH,0x5
004311ef  7b0a                      JNP LAB_004311fb
004311f1  dc5238                    FCOM double ptr [EDX + 0x38]
004311f4  dfe0                      FNSTSW AX
004311f6  f6c405                    TEST AH,0x5
004311f9  7a0f                      JP LAB_0043120a
LAB_004311fb:
004311fb  c782ec03000001000000      MOV dword ptr [EDX + 0x3ec],0x1
00431205  e970060000                JMP LAB_0043187a
LAB_0043120a:
0043120a  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
0043120d  83c0fe                    ADD EAX,-0x2
00431210  3bc8                      CMP ECX,EAX
00431212  0f8d62060000              JGE LAB_0043187a
00431218  dc5250                    FCOM double ptr [EDX + 0x50]
0043121b  dfe0                      FNSTSW AX
0043121d  f6c441                    TEST AH,0x41
00431220  740e                      JZ LAB_00431230
00431222  dc5238                    FCOM double ptr [EDX + 0x38]
00431225  dfe0                      FNSTSW AX
00431227  f6c441                    TEST AH,0x41
0043122a  0f854a060000              JNZ LAB_0043187a
LAB_00431230:
00431230  c782e803000001000000      MOV dword ptr [EDX + 0x3e8],0x1
0043123a  e93b060000                JMP LAB_0043187a
LAB_0043123f:
0043123f  83fa0f                    CMP EDX,0xf
00431242  7409                      JZ LAB_0043124d
00431244  83fa10                    CMP EDX,0x10
00431247  0f852d060000              JNZ LAB_0043187a
LAB_0043124d:
0043124d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431254  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043125a  8b89f8060000              MOV ECX,dword ptr [ECX + 0x6f8]
00431260  85c9                      TEST ECX,ECX
00431262  0f85fc020000              JNZ LAB_00431564
00431268  83fa10                    CMP EDX,0x10
0043126b  0f852b020000              JNZ LAB_0043149c
00431271  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
00431275  ddd8                      FSTP ST0
00431277  8b4a44                    MOV ECX,dword ptr [EDX + local_14]
0043127a  8b9040030000              MOV EDX,dword ptr [EAX + 0x340]
00431280  85d2                      TEST EDX,EDX
00431282  89542414                  MOV dword ptr [ESP + local_6c],EDX
00431286  7e13                      JLE LAB_0043129b
00431288  8bc1                      MOV EAX,ECX
0043128a  6bc064                    IMUL EAX,EAX,0x64
0043128d  99                        CDQ
0043128e  f77c2414                  IDIV dword ptr [ESP + local_6c]
00431292  8bc8                      MOV ECX,EAX
00431294  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
LAB_0043129b:
0043129b  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
004312a1  85d2                      TEST EDX,EDX
004312a3  7e49                      JLE LAB_004312ee
004312a5  3bca                      CMP ECX,EDX
004312a7  7c45                      JL LAB_004312ee
004312a9  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
004312b0  753c                      JNZ LAB_004312ee
004312b2  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004312b9  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
004312bf  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
004312c6  ba01000000                MOV EDX,0x1
004312cb  019058030000              ADD dword ptr [EAX + 0x358],EDX
004312d1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004312d8  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
004312de  85c0                      TEST EAX,EAX
004312e0  7e0c                      JLE LAB_004312ee
004312e2  83f803                    CMP EAX,0x3
004312e5  7d07                      JGE LAB_004312ee
004312e7  011485601b4500            ADD dword ptr [EAX*0x4 + DAT_00451b60],EDX  ; DAT_00451b60
LAB_004312ee:
004312ee  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004312f5  2988fc020000              SUB dword ptr [EAX + 0x2fc],ECX
004312fb  b855555555                MOV EAX,0x55555555
00431300  f7e9                      IMUL ECX
00431302  2bd1                      SUB EDX,ECX
00431304  d1fa                      SAR EDX,0x1
00431306  8bc2                      MOV EAX,EDX
00431308  c1e81f                    SHR EAX,0x1f
0043130b  03c2                      ADD EAX,EDX
0043130d  8bd0                      MOV EDX,EAX
0043130f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431316  019000030000              ADD dword ptr [EAX + 0x300],EDX
0043131c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431323  01884c030000              ADD dword ptr [EAX + 0x34c],ECX
00431329  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431330  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00431336  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0043133d  7523                      JNZ LAB_00431362
0043133f  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
00431346  751a                      JNZ LAB_00431362
00431348  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0043134f  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
00431355  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0043135c  018848030000              ADD dword ptr [EAX + 0x348],ECX
LAB_00431362:
00431362  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431369  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0043136f  85c0                      TEST EAX,EAX
00431371  7e0c                      JLE LAB_0043137f
00431373  83f803                    CMP EAX,0x3
00431376  7d07                      JGE LAB_0043137f
00431378  010c85681b4500            ADD dword ptr [EAX*0x4 + DAT_00451b68],ECX  ; DAT_00451b68
LAB_0043137f:
0043137f  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431386  c74170c8000000            MOV dword ptr [ECX + 0x70],0xc8
0043138d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00431394  c7828800000000000000      MOV dword ptr [EDX + 0x88],0x0
0043139e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004313a5  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
004313a8  6a0e                      PUSH 0xe
004313aa  51                        PUSH ECX
004313ab  e8e05cfeff                CALL FUN_00417090  ; FUN_00417090
004313b0  8b542414                  MOV EDX,dword ptr [ESP + local_74]
004313b4  83c408                    ADD ESP,0x8
004313b7  837a2400                  CMP dword ptr [EDX + local_34],0x0
004313bb  7e13                      JLE LAB_004313d0
004313bd  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004313c4  8bca                      MOV ECX,EDX
004313c6  8a5124                    MOV DL,byte ptr [ECX + local_34]
004313c9  889418f0000000            MOV byte ptr [EAX + EBX*0x1 + 0xf0],DL
LAB_004313d0:
004313d0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004313d7  83b89800000002            CMP dword ptr [EAX + 0x98],0x2
004313de  0f85b6000000              JNZ LAB_0043149a
004313e4  8b809c000000              MOV EAX,dword ptr [EAX + 0x9c]
004313ea  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004313f1  39b9a0000000              CMP dword ptr [ECX + 0xa0],EDI
004313f7  0f859d000000              JNZ LAB_0043149a
004313fd  83b998000000fe            CMP dword ptr [ECX + 0x98],-0x2
00431404  0f8590000000              JNZ LAB_0043149a
0043140a  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00431411  c68401f00000002d          MOV byte ptr [ECX + EAX*0x1 + 0xf0],0x2d
00431419  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00431420  33c9                      XOR ECX,ECX
00431422  898a98000000              MOV dword ptr [EDX + 0x98],ECX
00431428  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043142f  8b909c000000              MOV EDX,dword ptr [EAX + 0x9c]
00431435  c68402f00000001e          MOV byte ptr [EDX + EAX*0x1 + 0xf0],0x1e
0043143d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431444  8b909c000000              MOV EDX,dword ptr [EAX + 0x9c]
0043144a  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
00431451  6a06                      PUSH 0x6
00431453  68f4000000                PUSH 0xf4
00431458  898898000000              MOV dword ptr [EAX + 0x98],ECX
0043145e  e80d5dfeff                CALL FUN_00417170  ; FUN_00417170
00431463  dd0510894400              FLD double ptr [DAT_00448910]  ; DAT_00448910
00431469  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431470  8b919c000000              MOV EDX,dword ptr [ECX + 0x9c]
00431476  8b8c9694010000            MOV ECX,dword ptr [ESI + EDX*0x4 + 0x194]
0043147d  894170                    MOV dword ptr [ECX + 0x70],EAX
00431480  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00431487  8b829c000000              MOV EAX,dword ptr [EDX + 0x9c]
0043148d  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00431494  dd5948                    FSTP double ptr [ECX + 0x48]
00431497  83c408                    ADD ESP,0x8
LAB_0043149a:
0043149a  d9ee                      FLDZ
LAB_0043149c:
0043149c  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
004314a0  833a0f                    CMP dword ptr [EDX],0xf
004314a3  0f85d1030000              JNZ LAB_0043187a
004314a9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004314b0  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004314b7  dd4040                    FLD double ptr [EAX + 0x40]
004314ba  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
004314bd  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
004314c0  7e08                      JLE LAB_004314ca
004314c2  dc25087a4400              FSUB double ptr [DAT_00447a08]  ; DAT_00447a08
004314c8  eb06                      JMP LAB_004314d0
LAB_004314ca:
004314ca  dc05087a4400              FADD double ptr [DAT_00447a08]  ; DAT_00447a08
LAB_004314d0:
004314d0  dd5828                    FSTP double ptr [EAX + 0x28]
004314d3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004314da  dd4028                    FLD double ptr [EAX + 0x28]
004314dd  dd5840                    FSTP double ptr [EAX + 0x40]
004314e0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004314e7  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004314ee  dd4050                    FLD double ptr [EAX + 0x50]
004314f1  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
004314f4  3b5118                    CMP EDX,dword ptr [ECX + 0x18]
004314f7  7e08                      JLE LAB_00431501
004314f9  dc2510834400              FSUB double ptr [DAT_00448310]  ; DAT_00448310
004314ff  eb06                      JMP LAB_00431507
LAB_00431501:
00431501  dc0510834400              FADD double ptr [DAT_00448310]  ; DAT_00448310
LAB_00431507:
00431507  dd5838                    FSTP double ptr [EAX + 0x38]
0043150a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431511  dd4038                    FLD double ptr [EAX + 0x38]
00431514  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00431517:
00431517  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043151e  b9feffffff                MOV ECX,0xfffffffe
00431523  394814                    CMP dword ptr [EAX + 0x14],ECX
00431526  7c13                      JL LAB_0043153b
00431528  dd05f09a4400              FLD double ptr [DAT_00449af0]  ; DAT_00449af0
0043152e  894814                    MOV dword ptr [EAX + 0x14],ECX
00431531  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431538  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_0043153b:
0043153b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431542  dd05f09a4400              FLD double ptr [DAT_00449af0]  ; DAT_00449af0
00431548  dc5948                    FCOMP double ptr [ECX + 0x48]
0043154b  dfe0                      FNSTSW AX
0043154d  f6c405                    TEST AH,0x5
00431550  0f8a24030000              JP LAB_0043187a
00431556  dd4148                    FLD double ptr [ECX + 0x48]
00431559  dc25407a4400              FSUB double ptr [DAT_00447a40]  ; DAT_00447a40
0043155f  e906030000                JMP LAB_0043186a
LAB_00431564:
00431564  83f901                    CMP ECX,0x1
00431567  740a                      JZ LAB_00431573
00431569  83f904                    CMP ECX,0x4
0043156c  7405                      JZ LAB_00431573
0043156e  83f906                    CMP ECX,0x6
00431571  7567                      JNZ LAB_004315da
LAB_00431573:
00431573  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00431579  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0043157f  81fac9000000              CMP EDX,0xc9
00431585  7453                      JZ LAB_004315da
00431587  81faca000000              CMP EDX,0xca
0043158d  744b                      JZ LAB_004315da
0043158f  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00431592  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00431598  69d278010000              IMUL EDX,EDX,0x178
0043159e  81bc0aac070000e8030000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x3e8
004315a9  7407                      JZ LAB_004315b2
004315ab  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_004315b2:
004315b2  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004315b9  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004315c0  dd4040                    FLD double ptr [EAX + 0x40]
004315c3  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
004315c6  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
004315c9  0f8efbfeffff              JLE LAB_004314ca
004315cf  dc25087a4400              FSUB double ptr [DAT_00447a08]  ; DAT_00447a08
004315d5  e9f6feffff                JMP LAB_004314d0
LAB_004315da:
004315da  83f902                    CMP ECX,0x2
004315dd  0f8597020000              JNZ LAB_0043187a
004315e3  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004315e6  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004315ec  69d278010000              IMUL EDX,EDX,0x178
004315f2  81bc0aac070000d0070000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x7d0
004315fd  7407                      JZ LAB_00431606
004315ff  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_00431606:
00431606  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043160d  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00431614  dd4040                    FLD double ptr [EAX + 0x40]
00431617  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0043161a  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
0043161d  7e08                      JLE LAB_00431627
0043161f  dc25087a4400              FSUB double ptr [DAT_00447a08]  ; DAT_00447a08
00431625  eb06                      JMP LAB_0043162d
LAB_00431627:
00431627  dc05087a4400              FADD double ptr [DAT_00447a08]  ; DAT_00447a08
LAB_0043162d:
0043162d  dd5828                    FSTP double ptr [EAX + 0x28]
00431630  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431637  dd4028                    FLD double ptr [EAX + 0x28]
0043163a  dd5840                    FSTP double ptr [EAX + 0x40]
0043163d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431644  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
0043164b  dd4050                    FLD double ptr [EAX + 0x50]
0043164e  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
00431651  3b5118                    CMP EDX,dword ptr [ECX + 0x18]
00431654  7e0b                      JLE LAB_00431661
00431656  dc2510834400              FSUB double ptr [DAT_00448310]  ; DAT_00448310
0043165c  e9b5010000                JMP LAB_00431816
LAB_00431661:
00431661  dc0510834400              FADD double ptr [DAT_00448310]  ; DAT_00448310
00431667  e9aa010000                JMP LAB_00431816
LAB_0043166c:
0043166c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431673  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00431679  8b91f8060000              MOV EDX,dword ptr [ECX + 0x6f8]
0043167f  85d2                      TEST EDX,EDX
00431681  0f85ba000000              JNZ LAB_00431741
00431687  c78020030000ecffffff      MOV dword ptr [EAX + 0x320],0xffffffec
00431691  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431698  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043169e  3991f8060000              CMP dword ptr [ECX + 0x6f8],EDX
004316a4  752c                      JNZ LAB_004316d2
004316a6  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
004316ad  7523                      JNZ LAB_004316d2
004316af  3915d00b4500              CMP dword ptr [DAT_00450bd0],EDX  ; DAT_00450bd0
004316b5  751b                      JNZ LAB_004316d2
004316b7  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004316be  8b8254030000              MOV EAX,dword ptr [EDX + 0x354]
004316c4  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
004316cb  8380480300000b            ADD dword ptr [EAX + 0x348],0xb
LAB_004316d2:
004316d2  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004316d9  8b8144030000              MOV EAX,dword ptr [ECX + 0x344]
004316df  85c0                      TEST EAX,EAX
004316e1  7e0d                      JLE LAB_004316f0
004316e3  83f803                    CMP EAX,0x3
004316e6  7d08                      JGE LAB_004316f0
004316e8  830485681b45000b          ADD dword ptr [EAX*0x4 + DAT_00451b68],0xb  ; DAT_00451b68
LAB_004316f0:
004316f0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004316f7  dd4040                    FLD double ptr [EAX + 0x40]
004316fa  dd05e89a4400              FLD double ptr [DAT_00449ae8]  ; DAT_00449ae8
00431700  dcf9                      FDIV ST1,ST0
00431702  d9c9                      FXCH
00431704  dd5828                    FSTP double ptr [EAX + 0x28]
00431707  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043170e  dd4028                    FLD double ptr [EAX + 0x28]
00431711  dd5840                    FSTP double ptr [EAX + 0x40]
00431714  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043171b  dc7850                    FDIVR double ptr [EAX + 0x50]
0043171e  dd5838                    FSTP double ptr [EAX + 0x38]
00431721  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431728  dd4038                    FLD double ptr [EAX + 0x38]
0043172b  dd5850                    FSTP double ptr [EAX + 0x50]
0043172e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00431735  c74270b6000000            MOV dword ptr [EDX + 0x70],0xb6
0043173c  e9d6fdffff                JMP LAB_00431517
LAB_00431741:
00431741  83fa01                    CMP EDX,0x1
00431744  740a                      JZ LAB_00431750
00431746  83fa04                    CMP EDX,0x4
00431749  7405                      JZ LAB_00431750
0043174b  83fa06                    CMP EDX,0x6
0043174e  756c                      JNZ LAB_004317bc
LAB_00431750:
00431750  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
00431756  81f9c9000000              CMP ECX,0xc9
0043175c  745e                      JZ LAB_004317bc
0043175e  81f9ca000000              CMP ECX,0xca
00431764  7456                      JZ LAB_004317bc
00431766  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00431769  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043176f  69d278010000              IMUL EDX,EDX,0x178
00431775  81bc0aac070000e8030000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x3e8
00431780  7407                      JZ LAB_00431789
00431782  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_00431789:
00431789  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431790  dd4040                    FLD double ptr [EAX + 0x40]
00431793  dd05e89a4400              FLD double ptr [DAT_00449ae8]  ; DAT_00449ae8
00431799  dcf9                      FDIV ST1,ST0
0043179b  d9c9                      FXCH
0043179d  dd5828                    FSTP double ptr [EAX + 0x28]
004317a0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004317a7  dd4028                    FLD double ptr [EAX + 0x28]
004317aa  dd5840                    FSTP double ptr [EAX + 0x40]
004317ad  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004317b4  dc7850                    FDIVR double ptr [EAX + 0x50]
004317b7  e94bfdffff                JMP LAB_00431507
LAB_004317bc:
004317bc  83fa02                    CMP EDX,0x2
004317bf  0f85b5000000              JNZ LAB_0043187a
004317c5  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004317c8  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004317ce  69d278010000              IMUL EDX,EDX,0x178
004317d4  81bc0aac070000d0070000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x7d0
004317df  7407                      JZ LAB_004317e8
004317e1  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_004317e8:
004317e8  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004317ef  dd4040                    FLD double ptr [EAX + 0x40]
004317f2  dd05e89a4400              FLD double ptr [DAT_00449ae8]  ; DAT_00449ae8
004317f8  dcf9                      FDIV ST1,ST0
004317fa  d9c9                      FXCH
004317fc  dd5828                    FSTP double ptr [EAX + 0x28]
004317ff  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431806  dd4028                    FLD double ptr [EAX + 0x28]
00431809  dd5840                    FSTP double ptr [EAX + 0x40]
0043180c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431813  dc7850                    FDIVR double ptr [EAX + 0x50]
LAB_00431816:
00431816  dd5838                    FSTP double ptr [EAX + 0x38]
00431819  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431820  dd4038                    FLD double ptr [EAX + 0x38]
00431823  b9feffffff                MOV ECX,0xfffffffe
00431828  dd5850                    FSTP double ptr [EAX + 0x50]
0043182b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431832  394814                    CMP dword ptr [EAX + 0x14],ECX
00431835  7c13                      JL LAB_0043184a
00431837  dd05f09a4400              FLD double ptr [DAT_00449af0]  ; DAT_00449af0
0043183d  894814                    MOV dword ptr [EAX + 0x14],ECX
00431840  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431847  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_0043184a:
0043184a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431851  dd05f09a4400              FLD double ptr [DAT_00449af0]  ; DAT_00449af0
00431857  dc5948                    FCOMP double ptr [ECX + 0x48]
0043185a  dfe0                      FNSTSW AX
0043185c  f6c405                    TEST AH,0x5
0043185f  7a19                      JP LAB_0043187a
00431861  dd4148                    FLD double ptr [ECX + 0x48]
00431864  dc25e09a4400              FSUB double ptr [DAT_00449ae0]  ; DAT_00449ae0
LAB_0043186a:
0043186a  dd5948                    FSTP double ptr [ECX + 0x48]
0043186d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431874  dd4048                    FLD double ptr [EAX + 0x48]
00431877  dd5830                    FSTP double ptr [EAX + 0x30]
LAB_0043187a:
0043187a  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
0043187e  833900                    CMP dword ptr [ECX],0x0
00431881  0f8514020000              JNZ LAB_00431a9b
00431887  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043188e  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00431895  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00431898  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0043189b  3bc8                      CMP ECX,EAX
0043189d  7c27                      JL LAB_004318c6
0043189f  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
004318a4  7420                      JZ LAB_004318c6
004318a6  3bc8                      CMP ECX,EAX
004318a8  7e08                      JLE LAB_004318b2
004318aa  8bc3                      MOV EAX,EBX
004318ac  89442410                  MOV dword ptr [ESP + local_70],EAX
004318b0  eb1a                      JMP LAB_004318cc
LAB_004318b2:
004318b2  3bdf                      CMP EBX,EDI
004318b4  7e08                      JLE LAB_004318be
004318b6  8bc3                      MOV EAX,EBX
004318b8  89442410                  MOV dword ptr [ESP + local_70],EAX
004318bc  eb0e                      JMP LAB_004318cc
LAB_004318be:
004318be  8bc7                      MOV EAX,EDI
004318c0  89442410                  MOV dword ptr [ESP + local_70],EAX
004318c4  eb06                      JMP LAB_004318cc
LAB_004318c6:
004318c6  8bc7                      MOV EAX,EDI
004318c8  897c2410                  MOV dword ptr [ESP + local_70],EDI
LAB_004318cc:
004318cc  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
004318d3  8b886c030000              MOV ECX,dword ptr [EAX + 0x36c]
004318d9  83f90a                    CMP ECX,0xa
004318dc  0f8db9010000              JGE LAB_00431a9b
004318e2  8b542410                  MOV EDX,dword ptr [ESP + local_70]
004318e6  ddd8                      FSTP ST0
004318e8  83c101                    ADD ECX,0x1
004318eb  89886c030000              MOV dword ptr [EAX + 0x36c],ECX
004318f1  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
004318f8  8b886c030000              MOV ECX,dword ptr [EAX + 0x36c]
004318fe  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
00431902  83e901                    SUB ECX,0x1
00431905  837a1c3c                  CMP dword ptr [EDX + local_3c],0x3c
00431909  8b54241c                  MOV EDX,dword ptr [ESP + local_64]
0043190d  894c2418                  MOV dword ptr [ESP + local_68],ECX
00431911  8d1492                    LEA EDX,[EDX + EDX*0x4]
00431914  7e06                      JLE LAB_0043191c
00431916  03d2                      ADD EDX,EDX
00431918  03d2                      ADD EDX,EDX
0043191a  eb07                      JMP LAB_00431923
LAB_0043191c:
0043191c  8d14950a000000            LEA EDX,[EDX*0x4 + 0xa]
LAB_00431923:
00431923  899488c0030000            MOV dword ptr [EAX + ECX*0x4 + 0x3c0],EDX
0043192a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00431931  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00431934  8d0c8d70030000            LEA ECX,[ECX*0x4 + 0x370]
0043193b  69d278010000              IMUL EDX,EDX,0x178
00431941  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
00431948  894c2414                  MOV dword ptr [ESP + local_6c],ECX
0043194c  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00431952  7545                      JNZ LAB_00431999
00431954  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00431957  2b840af4070000            SUB EAX,dword ptr [EDX + ECX*0x1 + 0x7f4]
0043195e  8bd0                      MOV EDX,EAX
00431960  8b44240c                  MOV EAX,dword ptr [ESP + local_74]
00431964  03500c                    ADD EDX,dword ptr [EAX + local_4c]
00431967  035004                    ADD EDX,dword ptr [EAX + local_54]
0043196a  8b442410                  MOV EAX,dword ptr [ESP + local_70]
0043196e  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00431975  8b442414                  MOV EAX,dword ptr [ESP + local_6c]
00431979  891408                    MOV dword ptr [EAX + ECX*0x1],EDX
0043197c  8b542410                  MOV EDX,dword ptr [ESP + local_70]
00431980  8b8c9694010000            MOV ECX,dword ptr [ESI + EDX*0x4 + 0x194]
00431987  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043198e  03c1                      ADD EAX,ECX
00431990  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00431993  3908                      CMP dword ptr [EAX],ECX
00431995  7e45                      JLE LAB_004319dc
00431997  eb41                      JMP LAB_004319da
LAB_00431999:
00431999  8b940af4070000            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x7f4]
004319a0  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
004319a4  2b510c                    SUB EDX,dword ptr [ECX + local_4c]
004319a7  2b5104                    SUB EDX,dword ptr [ECX + local_54]
004319aa  035010                    ADD EDX,dword ptr [EAX + 0x10]
004319ad  8b442410                  MOV EAX,dword ptr [ESP + local_70]
004319b1  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004319b8  8b442414                  MOV EAX,dword ptr [ESP + local_6c]
004319bc  891408                    MOV dword ptr [EAX + ECX*0x1],EDX
004319bf  8b542410                  MOV EDX,dword ptr [ESP + local_70]
004319c3  8b8c9694010000            MOV ECX,dword ptr [ESI + EDX*0x4 + 0x194]
004319ca  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004319d1  03c1                      ADD EAX,ECX
004319d3  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
004319d6  3908                      CMP dword ptr [EAX],ECX
004319d8  7d02                      JGE LAB_004319dc
LAB_004319da:
004319da  8908                      MOV dword ptr [EAX],ECX
LAB_004319dc:
004319dc  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004319e3  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
004319e6  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
004319ec  69c078010000              IMUL EAX,EAX,0x178
004319f2  8b8410f8070000            MOV EAX,dword ptr [EAX + EDX*0x1 + 0x7f8]
004319f9  8b54240c                  MOV EDX,dword ptr [ESP + local_74]
004319fd  8944241c                  MOV dword ptr [ESP + local_64],EAX
00431a01  8b4210                    MOV EAX,dword ptr [EDX + local_48]
00431a04  99                        CDQ
00431a05  2bc2                      SUB EAX,EDX
00431a07  8b54241c                  MOV EDX,dword ptr [ESP + local_64]
00431a0b  d1f8                      SAR EAX,0x1
00431a0d  034114                    ADD EAX,dword ptr [ECX + 0x14]
00431a10  8b4c240c                  MOV ECX,dword ptr [ESP + local_74]
00431a14  034108                    ADD EAX,dword ptr [ECX + local_50]
00431a17  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431a1e  8b7914                    MOV EDI,dword ptr [ECX + 0x14]
00431a21  8bcf                      MOV ECX,EDI
00431a23  2bc2                      SUB EAX,EDX
00431a25  2bca                      SUB ECX,EDX
00431a27  3bc1                      CMP EAX,ECX
00431a29  8944241c                  MOV dword ptr [ESP + local_64],EAX
00431a2d  7d04                      JGE LAB_00431a33
00431a2f  03c1                      ADD EAX,ECX
00431a31  eb06                      JMP LAB_00431a39
LAB_00431a33:
00431a33  3bc7                      CMP EAX,EDI
00431a35  7e0b                      JLE LAB_00431a42
00431a37  03c7                      ADD EAX,EDI
LAB_00431a39:
00431a39  99                        CDQ
00431a3a  2bc2                      SUB EAX,EDX
00431a3c  d1f8                      SAR EAX,0x1
00431a3e  8944241c                  MOV dword ptr [ESP + local_64],EAX
LAB_00431a42:
00431a42  ff1598714400              CALL dword ptr [PTR_rand_00447198]  ; PTR_rand_00447198
00431a48  99                        CDQ
00431a49  b909000000                MOV ECX,0x9
00431a4e  f7f9                      IDIV ECX
00431a50  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00431a57  8b4c241c                  MOV ECX,dword ptr [ESP + local_64]
00431a5b  8b7c2418                  MOV EDI,dword ptr [ESP + local_68]
00431a5f  035018                    ADD EDX,dword ptr [EAX + 0x18]
00431a62  8b442410                  MOV EAX,dword ptr [ESP + local_70]
00431a66  8d540afc                  LEA EDX,[EDX + ECX*0x1 + -0x4]
00431a6a  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00431a71  8994b998030000            MOV dword ptr [ECX + EDI*0x4 + 0x398],EDX
00431a78  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
00431a7f  8b442414                  MOV EAX,dword ptr [ESP + local_6c]
00431a83  8d3c02                    LEA EDI,[EDX + EAX*0x1]
00431a86  ff1598714400              CALL dword ptr [PTR_rand_00447198]  ; PTR_rand_00447198
00431a8c  d9ee                      FLDZ
00431a8e  99                        CDQ
00431a8f  b909000000                MOV ECX,0x9
00431a94  f7f9                      IDIV ECX
00431a96  83ea04                    SUB EDX,0x4
00431a99  0117                      ADD dword ptr [EDI],EDX
LAB_00431a9b:
00431a9b  8b542424                  MOV EDX,dword ptr [ESP + local_5c]
00431a9f  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00431aa6  83c201                    ADD EDX,0x1
00431aa9  3b90e4020000              CMP EDX,dword ptr [EAX + 0x2e4]
00431aaf  89542424                  MOV dword ptr [ESP + local_5c],EDX
00431ab3  0f8c8dc6ffff              JL LAB_0042e146
LAB_00431ab9:
00431ab9  ddd8                      FSTP ST0
LAB_00431abb:
00431abb  5f                        POP EDI
00431abc  5e                        POP ESI
00431abd  5b                        POP EBX
00431abe  8be5                      MOV ESP,EBP
00431ac0  5d                        POP EBP
00431ac1  c20400                    RET 0x4
LAB_00431ac4:
00431ac4  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00431ac7  ddd8                      FSTP ST0
00431ac9  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00431acf  83c106                    ADD ECX,0x6
00431ad2  69c978010000              IMUL ECX,ECX,0x178
00431ad8  833c1100                  CMP dword ptr [ECX + EDX*0x1],0x0
00431adc  7edd                      JLE LAB_00431abb
00431ade  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431ae5  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00431ae8  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00431aee  69c978010000              IMUL ECX,ECX,0x178
00431af4  8b8411d8080000            MOV EAX,dword ptr [ECX + EDX*0x1 + 0x8d8]
00431afb  8138e8030000              CMP dword ptr [EAX],0x3e8
00431b01  7eb8                      JLE LAB_00431abb
00431b03  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00431b0a  c7816403000001000000      MOV dword ptr [ECX + 0x364],0x1
00431b14  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431b1b  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00431b1e  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00431b24  69d278010000              IMUL EDX,EDX,0x178
00431b2a  8b9411d8080000            MOV EDX,dword ptr [ECX + EDX*0x1 + 0x8d8]
00431b31  8b0a                      MOV ECX,dword ptr [EDX]
00431b33  81e9e8030000              SUB ECX,0x3e8
00431b39  894870                    MOV dword ptr [EAX + 0x70],ECX
00431b3c  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00431b43  c782b400000003000000      MOV dword ptr [EDX + 0xb4],0x3
00431b4d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00431b54  5f                        POP EDI
00431b55  5e                        POP ESI
00431b56  c780b4000000fdffffff      MOV dword ptr [EAX + 0xb4],0xfffffffd
00431b60  5b                        POP EBX
00431b61  8be5                      MOV ESP,EBP
00431b63  5d                        POP EBP
00431b64  c20400                    RET 0x4
