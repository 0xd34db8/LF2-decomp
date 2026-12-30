; Function: load_dat (FUN_0040ef70)
; Entry: 0x0040ef70
; Size: 13138 bytes

FUN_0040ef70:
0040ef70  6aff                      PUSH -0x1
0040ef72  68305d4400                PUSH LAB_00445d30
0040ef77  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0040ef7d  50                        PUSH EAX
0040ef7e  81ecdc040000              SUB ESP,0x4dc
0040ef84  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0040ef89  33c4                      XOR EAX,ESP
0040ef8b  898424d8040000            MOV dword ptr [ESP + local_10],EAX
0040ef92  53                        PUSH EBX
0040ef93  55                        PUSH EBP
0040ef94  56                        PUSH ESI
0040ef95  57                        PUSH EDI
0040ef96  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0040ef9b  33c4                      XOR EAX,ESP
0040ef9d  50                        PUSH EAX
0040ef9e  8d8424f0040000            LEA EAX,[ESP + 0x4f0]
0040efa5  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0040efab  8bb42408050000            MOV ESI,dword ptr [ESP + Stack[0xc]]
0040efb2  8b84240c050000            MOV EAX,dword ptr [ESP + Stack[0x10]]
0040efb9  8be9                      MOV EBP,ECX
0040efbb  89742424                  MOV dword ptr [ESP + local_4d8],ESI
0040efbf  89442428                  MOV dword ptr [ESP + local_4d4],EAX
0040efc3  8dbda4070000              LEA EDI,[EBP + 0x7a4]
0040efc9  bb8f010000                MOV EBX,0x18f
0040efce  8bff                      MOV EDI,EDI
LAB_0040efd0:
0040efd0  8bcf                      MOV ECX,EDI
0040efd2  e819ccffff                CALL FUN_0040bbf0  ; FUN_0040bbf0
0040efd7  81c778010000              ADD EDI,0x178
0040efdd  83eb01                    SUB EBX,0x1
0040efe0  79ee                      JNS LAB_0040efd0
0040efe2  c785ac000000ffffffff      MOV dword ptr [EBP + 0xac],0xffffffff
0040efec  c785a8000000ffffffff      MOV dword ptr [EBP + 0xa8],0xffffffff
0040eff6  c785a4000000ffffffff      MOV dword ptr [EBP + 0xa4],0xffffffff
0040f000  33c0                      XOR EAX,EAX
0040f002  8985a0000000              MOV dword ptr [EBP + 0xa0],EAX
0040f008  89859c000000              MOV dword ptr [EBP + 0x9c],EAX
0040f00e  898598000000              MOV dword ptr [EBP + 0x98],EAX
0040f014  898590000000              MOV dword ptr [EBP + 0x90],EAX
0040f01a  898594000000              MOV dword ptr [EBP + 0x94],EAX
0040f020  8b0d70884400              MOV ECX,dword ptr [DAT_00448870]  ; DAT_00448870, str="none"
0040f026  898d00070000              MOV dword ptr [EBP + 0x700],ECX
0040f02c  0fb61574884400            MOVZX EDX,byte ptr [DAT_00448874]  ; DAT_00448874
0040f033  889504070000              MOV byte ptr [EBP + 0x704],DL
0040f039  8b0d70884400              MOV ECX,dword ptr [DAT_00448870]  ; DAT_00448870, str="none"
0040f03f  898d24530200              MOV dword ptr [EBP + 0x25324],ECX
0040f045  0fb61574884400            MOVZX EDX,byte ptr [DAT_00448874]  ; DAT_00448874
0040f04c  8b8c2400050000            MOV ECX,dword ptr [ESP + Stack[0x4]]
0040f053  898598040000              MOV dword ptr [EBP + 0x498],EAX
0040f059  889528530200              MOV byte ptr [EBP + 0x25328],DL
0040f05f  8b942404050000            MOV EDX,dword ptr [ESP + Stack[0x8]]
0040f066  898df4060000              MOV dword ptr [EBP + 0x6f4],ECX
0040f06c  b8b80b0000                MOV EAX,0xbb8
0040f071  8995f8060000              MOV dword ptr [EBP + 0x6f8],EDX
0040f077  89852c060000              MOV dword ptr [EBP + 0x62c],EAX
0040f07d  898530060000              MOV dword ptr [EBP + 0x630],EAX
0040f083  898534060000              MOV dword ptr [EBP + 0x634],EAX
0040f089  898538060000              MOV dword ptr [EBP + 0x638],EAX
0040f08f  89853c060000              MOV dword ptr [EBP + 0x63c],EAX
0040f095  898540060000              MOV dword ptr [EBP + 0x640],EAX
0040f09b  898544060000              MOV dword ptr [EBP + 0x644],EAX
0040f0a1  898548060000              MOV dword ptr [EBP + 0x648],EAX
0040f0a7  89854c060000              MOV dword ptr [EBP + 0x64c],EAX
0040f0ad  898550060000              MOV dword ptr [EBP + 0x650],EAX
0040f0b3  33c0                      XOR EAX,EAX
0040f0b5  8dbdb0000000              LEA EDI,[EBP + 0xb0]
0040f0bb  b9c8000000                MOV ECX,0xc8
0040f0c0  f3ab                      STOSD.REP ES:EDI
0040f0c2  8bc6                      MOV EAX,ESI
0040f0c4  8d4801                    LEA ECX,[EAX + 0x1]
LAB_0040f0c7:
0040f0c7  8a10                      MOV DL,byte ptr [EAX]
0040f0c9  83c001                    ADD EAX,0x1
0040f0cc  84d2                      TEST DL,DL
0040f0ce  75f7                      JNZ LAB_0040f0c7
0040f0d0  2bc1                      SUB EAX,ECX
0040f0d2  8a4c06fd                  MOV CL,byte ptr [ESI + EAX*0x1 + -0x3]
0040f0d6  80f964                    CMP CL,0x64
0040f0d9  7405                      JZ LAB_0040f0e0
0040f0db  80f944                    CMP CL,0x44
0040f0de  751a                      JNZ LAB_0040f0fa
LAB_0040f0e0:
0040f0e0  8a4c06fe                  MOV CL,byte ptr [ESI + EAX*0x1 + -0x2]
0040f0e4  80f961                    CMP CL,0x61
0040f0e7  7405                      JZ LAB_0040f0ee
0040f0e9  80f941                    CMP CL,0x41
0040f0ec  750c                      JNZ LAB_0040f0fa
LAB_0040f0ee:
0040f0ee  8a4406ff                  MOV AL,byte ptr [ESI + EAX*0x1 + -0x1]
0040f0f2  3c74                      CMP AL,0x74
0040f0f4  7415                      JZ LAB_0040f10b
0040f0f6  3c54                      CMP AL,0x54
0040f0f8  7411                      JZ LAB_0040f10b
LAB_0040f0fa:
0040f0fa  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0040f0ff  56                        PUSH ESI
0040f100  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040f106  83c408                    ADD ESP,0x8
0040f109  eb19                      JMP LAB_0040f124
LAB_0040f10b:
0040f10b  56                        PUSH ESI
0040f10c  e88f570000                CALL FUN_004148a0  ; FUN_004148a0
0040f111  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0040f116  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
0040f11b  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040f121  83c40c                    ADD ESP,0xc
LAB_0040f124:
0040f124  50                        PUSH EAX
0040f125  89442418                  MOV dword ptr [ESP + local_4e8],EAX
0040f129  c74424300a000000          MOV dword ptr [ESP + local_4d0],0xa
0040f131  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0040f137  83c404                    ADD ESP,0x4
0040f13a  85c0                      TEST EAX,EAX
0040f13c  0f854b310000              JNZ LAB_0041228d
0040f142  8b1d88714400              MOV EBX,dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040f148  eb06                      JMP LAB_0040f150
LAB_0040f150:
0040f150  8b4c2414                  MOV ECX,dword ptr [ESP + local_4e8]
0040f154  8d442470                  LEA EAX,[ESP + 0x70]
0040f158  50                        PUSH EAX
0040f159  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040f15e  51                        PUSH ECX
0040f15f  ffd3                      CALL EBX
0040f161  8d44247c                  LEA EAX,[ESP + 0x7c]
0040f165  83c40c                    ADD ESP,0xc
0040f168  33f6                      XOR ESI,ESI
0040f16a  8d5001                    LEA EDX,[EAX + 0x1]
0040f16d  8d4900                    LEA ECX,[ECX]
LAB_0040f170:
0040f170  8a08                      MOV CL,byte ptr [EAX]
0040f172  83c001                    ADD EAX,0x1
0040f175  84c9                      TEST CL,CL
0040f177  75f7                      JNZ LAB_0040f170
0040f179  2bc2                      SUB EAX,EDX
0040f17b  742f                      JZ LAB_0040f1ac
0040f17d  8b3d20f64400              MOV EDI,dword ptr [DAT_0044f620]  ; DAT_0044f620
LAB_0040f183:
0040f183  0fbe543470                MOVSX EDX,byte ptr [ESP + ESI*0x1 + 0x70]
0040f188  0fafd6                    IMUL EDX,ESI
0040f18b  03fa                      ADD EDI,EDX
0040f18d  8d442470                  LEA EAX,[ESP + 0x70]
0040f191  83c601                    ADD ESI,0x1
0040f194  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0040f197:
0040f197  8a08                      MOV CL,byte ptr [EAX]
0040f199  83c001                    ADD EAX,0x1
0040f19c  84c9                      TEST CL,CL
0040f19e  75f7                      JNZ LAB_0040f197
0040f1a0  2bc2                      SUB EAX,EDX
0040f1a2  3bf0                      CMP ESI,EAX
0040f1a4  72dd                      JC LAB_0040f183
0040f1a6  893d20f64400              MOV dword ptr [DAT_0044f620],EDI  ; DAT_0044f620
LAB_0040f1ac:
0040f1ac  836c242c01                SUB dword ptr [ESP + local_4d0],0x1
0040f1b1  750d                      JNZ LAB_0040f1c0
0040f1b3  c744242c0a000000          MOV dword ptr [ESP + local_4d0],0xa
0040f1bb  e870e00200                CALL FUN_0043d230  ; FUN_0043d230
LAB_0040f1c0:
0040f1c0  bf64884400                MOV EDI,s_<bmp_begin>_00448864  ; s_<bmp_begin>_00448864, str="<bmp_begin>"
0040f1c5  8d742470                  LEA ESI,[ESP + 0x70]
0040f1c9  b90c000000                MOV ECX,0xc
0040f1ce  33c0                      XOR EAX,EAX
0040f1d0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<bmp_begin>_00448864, str="<bmp_begin>", s_bmp_begin>_00448864+1, str="bmp_begin>"
0040f1d2  0f858d0f0000              JNZ LAB_00410165
LAB_0040f1d8:
0040f1d8  837c242800                CMP dword ptr [ESP + local_4d4],0x0
0040f1dd  7412                      JZ LAB_0040f1f1
0040f1df  8b4c2428                  MOV ECX,dword ptr [ESP + local_4d4]
0040f1e3  8b542424                  MOV EDX,dword ptr [ESP + local_4d8]
0040f1e7  51                        PUSH ECX
0040f1e8  52                        PUSH EDX
0040f1e9  e8f2500100                CALL FUN_004242e0  ; FUN_004242e0
0040f1ee  83c408                    ADD ESP,0x8
LAB_0040f1f1:
0040f1f1  8b4c2414                  MOV ECX,dword ptr [ESP + local_4e8]
0040f1f5  8d442470                  LEA EAX,[ESP + 0x70]
0040f1f9  50                        PUSH EAX
0040f1fa  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040f1ff  51                        PUSH ECX
0040f200  ffd3                      CALL EBX
0040f202  83c40c                    ADD ESP,0xc
0040f205  bf58884400                MOV EDI,s_<bmp_end>_00448858  ; s_<bmp_end>_00448858, str="<bmp_end>"
0040f20a  8d742470                  LEA ESI,[ESP + 0x70]
0040f20e  b90a000000                MOV ECX,0xa
0040f213  33d2                      XOR EDX,EDX
0040f215  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<bmp_end>_00448858, str="<bmp_end>", s_bmp_end>_00448858+1, str="bmp_end>"
0040f217  0f840b0b0000              JZ LAB_0040fd28
0040f21d  33c0                      XOR EAX,EAX
0040f21f  90                        NOP
LAB_0040f220:
0040f220  8a4c0470                  MOV CL,byte ptr [ESP + EAX*0x1 + local_48b]
0040f224  888c0468010000            MOV byte ptr [ESP + EAX*0x1 + local_394+0x1],CL
0040f22b  83c001                    ADD EAX,0x1
0040f22e  84c9                      TEST CL,CL
0040f230  75ee                      JNZ LAB_0040f220
0040f232  888c246c010000            MOV byte ptr [ESP + local_390],CL
0040f239  bf50884400                MOV EDI,DAT_00448850  ; DAT_00448850, str="file"
0040f23e  8db42468010000            LEA ESI,[ESP + 0x168]
0040f245  b905000000                MOV ECX,0x5
0040f24a  33c0                      XOR EAX,EAX
0040f24c  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448850, str="file", DAT_00448851, str="ile"
0040f24e  0f8575040000              JNZ LAB_0040f6c9
0040f254  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f25a  85c0                      TEST EAX,EAX
0040f25c  0f8e40040000              JLE LAB_0040f6a2
0040f262  33d2                      XOR EDX,EDX
0040f264  89948528060000            MOV dword ptr [EBP + EAX*0x4 + 0x628],EDX
0040f26b  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040f271  83e901                    SUB ECX,0x1
0040f274  85c9                      TEST ECX,ECX
0040f276  7e35                      JLE LAB_0040f2ad
0040f278  8d85a4060000              LEA EAX,[EBP + 0x6a4]
0040f27e  8bff                      MOV EDI,EDI
LAB_0040f280:
0040f280  8b7028                    MOV ESI,dword ptr [EAX + 0x28]
0040f283  0faf30                    IMUL ESI,dword ptr [EAX]
0040f286  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040f28c  01b48d28060000            ADD dword ptr [EBP + ECX*0x4 + 0x628],ESI
0040f293  8d8c8d28060000            LEA ECX,[EBP + ECX*0x4 + 0x628]
0040f29a  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040f2a0  83c201                    ADD EDX,0x1
0040f2a3  83e901                    SUB ECX,0x1
0040f2a6  83c004                    ADD EAX,0x4
0040f2a9  3bd1                      CMP EDX,ECX
0040f2ab  7cd3                      JL LAB_0040f280
LAB_0040f2ad:
0040f2ad  68501f0000                PUSH 0x1f50
0040f2b2  e8f55d0300                CALL operator_new  ; operator_new
0040f2b7  83c404                    ADD ESP,0x4
0040f2ba  89442420                  MOV dword ptr [ESP + local_4dc],EAX
0040f2be  33f6                      XOR ESI,ESI
0040f2c0  3bc6                      CMP EAX,ESI
0040f2c2  c78424f804000003000000    MOV dword ptr [ESP + local_4],0x3
0040f2cd  741d                      JZ LAB_0040f2ec
0040f2cf  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040f2d5  8d1492                    LEA EDX,[EDX + EDX*0x4]
0040f2d8  56                        PUSH ESI
0040f2d9  8d8cd574040000            LEA ECX,[EBP + EDX*0x8 + 0x474]
0040f2e0  51                        PUSH ECX
0040f2e1  6a40                      PUSH 0x40
0040f2e3  8bc8                      MOV ECX,EAX
0040f2e5  e866fb0200                CALL FUN_0043ee50  ; FUN_0043ee50
0040f2ea  eb02                      JMP LAB_0040f2ee
LAB_0040f2ec:
0040f2ec  33c0                      XOR EAX,EAX
LAB_0040f2ee:
0040f2ee  8b7c2428                  MOV EDI,dword ptr [ESP + local_4d4]
0040f2f2  3bfe                      CMP EDI,ESI
0040f2f4  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040f2fa  c78424f8040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040f305  89849550070000            MOV dword ptr [EBP + EDX*0x4 + 0x750],EAX
0040f30c  740e                      JZ LAB_0040f31c
0040f30e  8b442424                  MOV EAX,dword ptr [ESP + local_4d8]
0040f312  57                        PUSH EDI
0040f313  50                        PUSH EAX
0040f314  e8c74f0100                CALL FUN_004242e0  ; FUN_004242e0
0040f319  83c408                    ADD ESP,0x8
LAB_0040f31c:
0040f31c  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f322  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0040f325  8d84cd74040000            LEA EAX,[EBP + ECX*0x8 + 0x474]
0040f32c  8d942438010000            LEA EDX,[ESP + 0x138]
0040f333  2bd0                      SUB EDX,EAX
LAB_0040f335:
0040f335  8a08                      MOV CL,byte ptr [EAX]
0040f337  880c10                    MOV byte ptr [EAX + EDX*0x1],CL
0040f33a  83c001                    ADD EAX,0x1
0040f33d  84c9                      TEST CL,CL
0040f33f  75f4                      JNZ LAB_0040f335
0040f341  8d842438010000            LEA EAX,[ESP + 0x138]
0040f348  8d5001                    LEA EDX,[EAX + 0x1]
0040f34b  eb03                      JMP LAB_0040f350
LAB_0040f350:
0040f350  8a08                      MOV CL,byte ptr [EAX]
0040f352  83c001                    ADD EAX,0x1
0040f355  84c9                      TEST CL,CL
0040f357  75f7                      JNZ LAB_0040f350
0040f359  8b0d48884400              MOV ECX,dword ptr [s_ror.bmp_00448844+4]  ; s_ror.bmp_00448844+4, str="ror.bmp"
0040f35f  2bc2                      SUB EAX,EDX
0040f361  8b1544884400              MOV EDX,dword ptr [s__mirror.bmp_00448844]  ; s__mirror.bmp_00448844, str="_mirror.bmp"
0040f367  8d840434010000            LEA EAX,[ESP + EAX*0x1 + 0x134]
0040f36e  8910                      MOV dword ptr [EAX],EDX
0040f370  8b154c884400              MOV EDX,dword ptr [s_bmp_00448844+8]  ; s_bmp_00448844+8, str="bmp"
0040f376  894804                    MOV dword ptr [EAX + local_3c4],ECX
0040f379  68501f0000                PUSH 0x1f50
0040f37e  895008                    MOV dword ptr [EAX + local_3c0],EDX  ; Rsrc_Bitmap_MENU_WAIT_404.ImageData[64002]
0040f381  e8265d0300                CALL operator_new  ; operator_new
0040f386  83c404                    ADD ESP,0x4
0040f389  89442420                  MOV dword ptr [ESP + local_4dc],EAX
0040f38d  3bc6                      CMP EAX,ESI
0040f38f  c78424f804000004000000    MOV dword ptr [ESP + local_4],0x4
0040f39a  7415                      JZ LAB_0040f3b1
0040f39c  6a01                      PUSH 0x1
0040f39e  8d8c243c010000            LEA ECX,[ESP + 0x13c]
0040f3a5  51                        PUSH ECX
0040f3a6  6a40                      PUSH 0x40
0040f3a8  8bc8                      MOV ECX,EAX
0040f3aa  e8a1fa0200                CALL FUN_0043ee50  ; FUN_0043ee50
0040f3af  eb02                      JMP LAB_0040f3b3
LAB_0040f3b1:
0040f3b1  33c0                      XOR EAX,EAX
LAB_0040f3b3:
0040f3b3  3bfe                      CMP EDI,ESI
0040f3b5  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040f3bb  c78424f8040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040f3c6  89849578070000            MOV dword ptr [EBP + EDX*0x4 + 0x778],EAX
0040f3cd  740e                      JZ LAB_0040f3dd
0040f3cf  8b442424                  MOV EAX,dword ptr [ESP + local_4d8]
0040f3d3  57                        PUSH EDI
0040f3d4  50                        PUSH EAX
0040f3d5  e8064f0100                CALL FUN_004242e0  ; FUN_004242e0
0040f3da  83c408                    ADD ESP,0x8
LAB_0040f3dd:
0040f3dd  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040f3e3  8b948d78070000            MOV EDX,dword ptr [EBP + ECX*0x4 + 0x778]
0040f3ea  3932                      CMP dword ptr [EDX],ESI
0040f3ec  0f8504010000              JNZ LAB_0040f4f6
0040f3f2  68501f0000                PUSH 0x1f50
0040f3f7  e8b05c0300                CALL operator_new  ; operator_new
0040f3fc  83c404                    ADD ESP,0x4
0040f3ff  89442420                  MOV dword ptr [ESP + local_4dc],EAX
0040f403  3bc6                      CMP EAX,ESI
0040f405  c78424f804000005000000    MOV dword ptr [ESP + local_4],0x5
0040f410  741d                      JZ LAB_0040f42f
0040f412  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040f418  8d0c92                    LEA ECX,[EDX + EDX*0x4]
0040f41b  56                        PUSH ESI
0040f41c  8d94cd74040000            LEA EDX,[EBP + ECX*0x8 + 0x474]
0040f423  52                        PUSH EDX
0040f424  6a40                      PUSH 0x40
0040f426  8bc8                      MOV ECX,EAX
0040f428  e823fa0200                CALL FUN_0043ee50  ; FUN_0043ee50
0040f42d  eb02                      JMP LAB_0040f431
LAB_0040f42f:
0040f42f  33c0                      XOR EAX,EAX
LAB_0040f431:
0040f431  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040f437  6a64                      PUSH 0x64
0040f439  8d94246c010000            LEA EDX,[ESP + 0x16c]
0040f440  56                        PUSH ESI
0040f441  52                        PUSH EDX
0040f442  c7842404050000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040f44d  89848d78070000            MOV dword ptr [EBP + ECX*0x4 + 0x778],EAX
0040f454  e8475c0300                CALL memset  ; memset
0040f459  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f45f  c784247401000064000000    MOV dword ptr [ESP + local_394],0x64
0040f46a  c784247801000002000000    MOV dword ptr [ESP + local_390],0x2
0040f475  8974246c                  MOV dword ptr [ESP + local_49c],ESI
0040f479  89742470                  MOV dword ptr [ESP + local_498],ESI
0040f47d  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f484  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0040f487  89542474                  MOV dword ptr [ESP + local_494],EDX
0040f48b  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f492  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0040f495  89542478                  MOV dword ptr [ESP + local_490],EDX
0040f499  8974243c                  MOV dword ptr [ESP + local_4cc],ESI
0040f49d  89742440                  MOV dword ptr [ESP + local_4c8],ESI
0040f4a1  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f4a8  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0040f4ab  89542444                  MOV dword ptr [ESP + local_4c4],EDX
0040f4af  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f4b6  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0040f4b9  83c40c                    ADD ESP,0xc
0040f4bc  8954243c                  MOV dword ptr [ESP + local_4c0],EDX
0040f4c0  8b8c8578070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x778]
0040f4c7  8b848550070000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f4ce  8b00                      MOV EAX,dword ptr [EAX]
0040f4d0  8b09                      MOV ECX,dword ptr [ECX]
0040f4d2  8b11                      MOV EDX,dword ptr [ECX]
0040f4d4  8dbc2468010000            LEA EDI,[ESP + 0x168]
0040f4db  57                        PUSH EDI
0040f4dc  6800080001                PUSH 0x1000800
0040f4e1  8d7c2438                  LEA EDI,[ESP + 0x38]
0040f4e5  57                        PUSH EDI
0040f4e6  50                        PUSH EAX
0040f4e7  8d442470                  LEA EAX,[ESP + 0x70]
0040f4eb  50                        PUSH EAX
0040f4ec  51                        PUSH ECX
0040f4ed  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
0040f4f0  ffd1                      CALL ECX
0040f4f2  8b7c2428                  MOV EDI,dword ptr [ESP + 0x28]
LAB_0040f4f6:
0040f4f6  3bfe                      CMP EDI,ESI
0040f4f8  740e                      JZ LAB_0040f508
0040f4fa  8b542424                  MOV EDX,dword ptr [ESP + local_4d8]
0040f4fe  57                        PUSH EDI
0040f4ff  52                        PUSH EDX
0040f500  e8db4d0100                CALL FUN_004242e0  ; FUN_004242e0
0040f505  83c408                    ADD ESP,0x8
LAB_0040f508:
0040f508  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f50e  8b8c85c8060000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x6c8]
0040f515  0faf8c85a0060000          IMUL ECX,dword ptr [EBP + EAX*0x4 + 0x6a0]
0040f51d  8b948550070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f524  894a0c                    MOV dword ptr [EDX + 0xc],ECX
0040f527  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f52d  8b8c85c8060000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x6c8]
0040f534  0faf8c85a0060000          IMUL ECX,dword ptr [EBP + EAX*0x4 + 0x6a0]
0040f53c  8b948578070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x778]
0040f543  894a0c                    MOV dword ptr [EDX + 0xc],ECX
0040f546  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f54c  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f553  39710c                    CMP dword ptr [ECX + 0xc],ESI
0040f556  0f8e46010000              JLE LAB_0040f6a2
0040f55c  b9e0070000                MOV ECX,0x7e0
LAB_0040f561:
0040f561  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
0040f567  8bc6                      MOV EAX,ESI
0040f569  99                        CDQ
0040f56a  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
0040f571  8b84bd50060000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x650]
0040f578  83c001                    ADD EAX,0x1
0040f57b  83c104                    ADD ECX,0x4
0040f57e  0fafd0                    IMUL EDX,EAX
0040f581  8b84bd50070000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x750]
0040f588  8994012cf8ffff            MOV dword ptr [ECX + EAX*0x1 + 0xfffff82c],EDX
0040f58f  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
0040f595  8bc6                      MOV EAX,ESI
0040f597  99                        CDQ
0040f598  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
0040f59f  8b94bd78060000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x678]
0040f5a6  83c201                    ADD EDX,0x1
0040f5a9  0fafc2                    IMUL EAX,EDX
0040f5ac  8b94bd50070000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x750]
0040f5b3  894411fc                  MOV dword ptr [ECX + EDX*0x1 + -0x4],EAX
0040f5b7  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f5bd  8b948550070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f5c4  8b848550060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x650]
0040f5cb  898411cc070000            MOV dword ptr [ECX + EDX*0x1 + 0x7cc],EAX
0040f5d2  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f5d8  8b948550070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x750]
0040f5df  8b848578060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x678]
0040f5e6  8984119c0f0000            MOV dword ptr [ECX + EDX*0x1 + 0xf9c],EAX
0040f5ed  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
0040f5f3  8bc6                      MOV EAX,ESI
0040f5f5  99                        CDQ
0040f5f6  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
0040f5fd  8b84bd50060000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x650]
0040f604  83c001                    ADD EAX,0x1
0040f607  0fafd0                    IMUL EDX,EAX
0040f60a  8b84bd50070000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x750]
0040f611  8b4004                    MOV EAX,dword ptr [EAX + 0x4]
0040f614  2bc2                      SUB EAX,EDX
0040f616  2b84bd50060000            SUB EAX,dword ptr [EBP + EDI*0x4 + 0x650]
0040f61d  8b94bd78070000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x778]
0040f624  8984112cf8ffff            MOV dword ptr [ECX + EDX*0x1 + 0xfffff82c],EAX
0040f62b  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
0040f631  8bc6                      MOV EAX,ESI
0040f633  99                        CDQ
0040f634  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
0040f63b  8b94bd78060000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x678]
0040f642  83c201                    ADD EDX,0x1
0040f645  83c601                    ADD ESI,0x1
0040f648  0fafc2                    IMUL EAX,EDX
0040f64b  8b94bd78070000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x778]
0040f652  894411fc                  MOV dword ptr [ECX + EDX*0x1 + -0x4],EAX
0040f656  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f65c  8b948578070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x778]
0040f663  8b848550060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x650]
0040f66a  898411cc070000            MOV dword ptr [ECX + EDX*0x1 + 0x7cc],EAX
0040f671  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f677  8b948578070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x778]
0040f67e  8b848578060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x678]
0040f685  8984119c0f0000            MOV dword ptr [ECX + EDX*0x1 + 0xf9c],EAX
0040f68c  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040f692  8b849550070000            MOV EAX,dword ptr [EBP + EDX*0x4 + 0x750]
0040f699  3b700c                    CMP ESI,dword ptr [EAX + 0xc]
0040f69c  0f8cbffeffff              JL LAB_0040f561
LAB_0040f6a2:
0040f6a2  83859804000001            ADD dword ptr [EBP + 0x498],0x1
0040f6a9  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040f6af  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0040f6b2  8b442414                  MOV EAX,dword ptr [ESP + local_4e8]
0040f6b6  8d94cd74040000            LEA EDX,[EBP + ECX*0x8 + 0x474]
0040f6bd  52                        PUSH EDX
0040f6be  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040f6c3  50                        PUSH EAX
0040f6c4  ffd3                      CALL EBX
0040f6c6  83c40c                    ADD ESP,0xc
LAB_0040f6c9:
0040f6c9  bf3c884400                MOV EDI,s_head:_0044883c  ; s_head:_0044883c, str="head:"
0040f6ce  8d742470                  LEA ESI,[ESP + 0x70]
0040f6d2  b906000000                MOV ECX,0x6
0040f6d7  33d2                      XOR EDX,EDX
0040f6d9  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_head:_0044883c, str="head:", s_ead:_0044883c+1, str="ead:"
0040f6db  7554                      JNZ LAB_0040f731
0040f6dd  8b442414                  MOV EAX,dword ptr [ESP + local_4e8]
0040f6e1  8db500070000              LEA ESI,[EBP + 0x700]
0040f6e7  56                        PUSH ESI
0040f6e8  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040f6ed  50                        PUSH EAX
0040f6ee  ffd3                      CALL EBX
0040f6f0  68501f0000                PUSH 0x1f50
0040f6f5  e8b2590300                CALL operator_new  ; operator_new
0040f6fa  83c410                    ADD ESP,0x10
0040f6fd  89442420                  MOV dword ptr [ESP + 0x20],EAX
0040f701  85c0                      TEST EAX,EAX
0040f703  c78424f804000006000000    MOV dword ptr [ESP + 0x4f8],0x6
0040f70e  740e                      JZ LAB_0040f71e
0040f710  6a00                      PUSH 0x0
0040f712  56                        PUSH ESI
0040f713  6a40                      PUSH 0x40
0040f715  8bc8                      MOV ECX,EAX
0040f717  e834f70200                CALL FUN_0043ee50  ; FUN_0043ee50
0040f71c  eb02                      JMP LAB_0040f720
LAB_0040f71e:
0040f71e  33c0                      XOR EAX,EAX
LAB_0040f720:
0040f720  c78424f8040000ffffffff    MOV dword ptr [ESP + 0x4f8],0xffffffff
0040f72b  8985fc060000              MOV dword ptr [EBP + 0x6fc],EAX
LAB_0040f731:
0040f731  bf34884400                MOV EDI,s_small:_00448834  ; s_small:_00448834, str="small:"
0040f736  8d742470                  LEA ESI,[ESP + 0x70]
0040f73a  b907000000                MOV ECX,0x7
0040f73f  33d2                      XOR EDX,EDX
0040f741  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_small:_00448834, str="small:", s_mall:_00448834+1, str="mall:"
0040f743  7554                      JNZ LAB_0040f799
0040f745  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0040f749  8db52c070000              LEA ESI,[EBP + 0x72c]
0040f74f  56                        PUSH ESI
0040f750  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040f755  50                        PUSH EAX
0040f756  ffd3                      CALL EBX
0040f758  68501f0000                PUSH 0x1f50
0040f75d  e84a590300                CALL operator_new  ; operator_new
0040f762  83c410                    ADD ESP,0x10
0040f765  89442420                  MOV dword ptr [ESP + 0x20],EAX
0040f769  85c0                      TEST EAX,EAX
0040f76b  c78424f804000007000000    MOV dword ptr [ESP + 0x4f8],0x7
0040f776  740e                      JZ LAB_0040f786
0040f778  6a00                      PUSH 0x0
0040f77a  56                        PUSH ESI
0040f77b  6a40                      PUSH 0x40
0040f77d  8bc8                      MOV ECX,EAX
0040f77f  e8ccf60200                CALL FUN_0043ee50  ; FUN_0043ee50
0040f784  eb02                      JMP LAB_0040f788
LAB_0040f786:
0040f786  33c0                      XOR EAX,EAX
LAB_0040f788:
0040f788  c78424f8040000ffffffff    MOV dword ptr [ESP + 0x4f8],0xffffffff
0040f793  898528070000              MOV dword ptr [EBP + 0x728],EAX
LAB_0040f799:
0040f799  bf20884400                MOV EDI,s_walking_frame_rate_00448820  ; s_walking_frame_rate_00448820, str="walking_frame_rate"
0040f79e  8d742470                  LEA ESI,[ESP + 0x70]
0040f7a2  b913000000                MOV ECX,0x13
0040f7a7  33d2                      XOR EDX,EDX
0040f7a9  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_walking_frame_rate_00448820, str="walking_frame_rate", s_alking_frame_rate_00448820+1, str="alking_frame_rate"
0040f7ab  7510                      JNZ LAB_0040f7bd
0040f7ad  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0040f7b1  55                        PUSH EBP
0040f7b2  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040f7b7  50                        PUSH EAX
0040f7b8  ffd3                      CALL EBX
0040f7ba  83c40c                    ADD ESP,0xc
LAB_0040f7bd:
0040f7bd  bf10884400                MOV EDI,s_walking_speed_00448810  ; s_walking_speed_00448810, str="walking_speed"
0040f7c2  8d742470                  LEA ESI,[ESP + 0x70]
0040f7c6  b90e000000                MOV ECX,0xe
0040f7cb  33d2                      XOR EDX,EDX
0040f7cd  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_walking_speed_00448810, str="walking_speed", s_alking_speed_00448810+1, str="alking_speed"
0040f7cf  7513                      JNZ LAB_0040f7e4
0040f7d1  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f7d5  8d4508                    LEA EAX,[EBP + 0x8]
0040f7d8  50                        PUSH EAX
0040f7d9  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f7de  51                        PUSH ECX
0040f7df  ffd3                      CALL EBX
0040f7e1  83c40c                    ADD ESP,0xc
LAB_0040f7e4:
0040f7e4  bf00884400                MOV EDI,s_walking_speedz_00448800  ; s_walking_speedz_00448800, str="walking_speedz"
0040f7e9  8d742470                  LEA ESI,[ESP + 0x70]
0040f7ed  b90f000000                MOV ECX,0xf
0040f7f2  33d2                      XOR EDX,EDX
0040f7f4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_walking_speedz_00448800, str="walking_speedz", s_alking_speedz_00448800+1, str="alking_speedz"
0040f7f6  7513                      JNZ LAB_0040f80b
0040f7f8  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f7fc  8d4510                    LEA EAX,[EBP + 0x10]
0040f7ff  50                        PUSH EAX
0040f800  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f805  51                        PUSH ECX
0040f806  ffd3                      CALL EBX
0040f808  83c40c                    ADD ESP,0xc
LAB_0040f80b:
0040f80b  bfec874400                MOV EDI,s_running_frame_rate_004487ec  ; s_running_frame_rate_004487ec, str="running_frame_rate"
0040f810  8d742470                  LEA ESI,[ESP + 0x70]
0040f814  b913000000                MOV ECX,0x13
0040f819  33d2                      XOR EDX,EDX
0040f81b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_running_frame_rate_004487ec, str="running_frame_rate", s_unning_frame_rate_004487ec+1, str="unning_frame_rate"
0040f81d  7513                      JNZ LAB_0040f832
0040f81f  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f823  8d4518                    LEA EAX,[EBP + 0x18]
0040f826  50                        PUSH EAX
0040f827  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040f82c  51                        PUSH ECX
0040f82d  ffd3                      CALL EBX
0040f82f  83c40c                    ADD ESP,0xc
LAB_0040f832:
0040f832  bfdc874400                MOV EDI,s_running_speed_004487dc  ; s_running_speed_004487dc, str="running_speed"
0040f837  8d742470                  LEA ESI,[ESP + 0x70]
0040f83b  b90e000000                MOV ECX,0xe
0040f840  33d2                      XOR EDX,EDX
0040f842  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_running_speed_004487dc, str="running_speed", s_unning_speed_004487dc+1, str="unning_speed"
0040f844  7513                      JNZ LAB_0040f859
0040f846  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f84a  8d4520                    LEA EAX,[EBP + 0x20]
0040f84d  50                        PUSH EAX
0040f84e  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f853  51                        PUSH ECX
0040f854  ffd3                      CALL EBX
0040f856  83c40c                    ADD ESP,0xc
LAB_0040f859:
0040f859  bfcc874400                MOV EDI,s_running_speedz_004487cc  ; s_running_speedz_004487cc, str="running_speedz"
0040f85e  8d742470                  LEA ESI,[ESP + 0x70]
0040f862  b90f000000                MOV ECX,0xf
0040f867  33d2                      XOR EDX,EDX
0040f869  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_running_speedz_004487cc, str="running_speedz", s_unning_speedz_004487cc+1, str="unning_speedz"
0040f86b  7513                      JNZ LAB_0040f880
0040f86d  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f871  8d4528                    LEA EAX,[EBP + 0x28]
0040f874  50                        PUSH EAX
0040f875  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f87a  51                        PUSH ECX
0040f87b  ffd3                      CALL EBX
0040f87d  83c40c                    ADD ESP,0xc
LAB_0040f880:
0040f880  bfb8874400                MOV EDI,s_heavy_walking_speed_004487b8  ; s_heavy_walking_speed_004487b8, str="heavy_walking_speed"
0040f885  8d742470                  LEA ESI,[ESP + 0x70]
0040f889  b914000000                MOV ECX,0x14
0040f88e  33d2                      XOR EDX,EDX
0040f890  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_heavy_walking_speed_004487b8, str="heavy_walking_speed", s_eavy_walking_speed_004487b8+1, str="eavy_walking_speed"
0040f892  7513                      JNZ LAB_0040f8a7
0040f894  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f898  8d4530                    LEA EAX,[EBP + 0x30]
0040f89b  50                        PUSH EAX
0040f89c  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f8a1  51                        PUSH ECX
0040f8a2  ffd3                      CALL EBX
0040f8a4  83c40c                    ADD ESP,0xc
LAB_0040f8a7:
0040f8a7  bfa0874400                MOV EDI,s_heavy_walking_speedz_004487a0  ; s_heavy_walking_speedz_004487a0, str="heavy_walking_speedz"
0040f8ac  8d742470                  LEA ESI,[ESP + 0x70]
0040f8b0  b915000000                MOV ECX,0x15
0040f8b5  33d2                      XOR EDX,EDX
0040f8b7  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_heavy_walking_speedz_004487a0, str="heavy_walking_speedz", s_eavy_walking_speedz_004487a0+1, str="eavy_walking_speedz"
0040f8b9  7513                      JNZ LAB_0040f8ce
0040f8bb  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f8bf  8d4538                    LEA EAX,[EBP + 0x38]
0040f8c2  50                        PUSH EAX
0040f8c3  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f8c8  51                        PUSH ECX
0040f8c9  ffd3                      CALL EBX
0040f8cb  83c40c                    ADD ESP,0xc
LAB_0040f8ce:
0040f8ce  bf8c874400                MOV EDI,s_heavy_running_speed_0044878c  ; s_heavy_running_speed_0044878c, str="heavy_running_speed"
0040f8d3  8d742470                  LEA ESI,[ESP + 0x70]
0040f8d7  b914000000                MOV ECX,0x14
0040f8dc  33d2                      XOR EDX,EDX
0040f8de  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_heavy_running_speed_0044878c, str="heavy_running_speed", s_eavy_running_speed_0044878c+1, str="eavy_running_speed"
0040f8e0  7513                      JNZ LAB_0040f8f5
0040f8e2  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f8e6  8d4540                    LEA EAX,[EBP + 0x40]
0040f8e9  50                        PUSH EAX
0040f8ea  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f8ef  51                        PUSH ECX
0040f8f0  ffd3                      CALL EBX
0040f8f2  83c40c                    ADD ESP,0xc
LAB_0040f8f5:
0040f8f5  bf74874400                MOV EDI,s_heavy_running_speedz_00448774  ; s_heavy_running_speedz_00448774, str="heavy_running_speedz"
0040f8fa  8d742470                  LEA ESI,[ESP + 0x70]
0040f8fe  b915000000                MOV ECX,0x15
0040f903  33d2                      XOR EDX,EDX
0040f905  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_heavy_running_speedz_00448774, str="heavy_running_speedz", s_eavy_running_speedz_00448774+1, str="eavy_running_speedz"
0040f907  7513                      JNZ LAB_0040f91c
0040f909  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f90d  8d4548                    LEA EAX,[EBP + 0x48]
0040f910  50                        PUSH EAX
0040f911  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f916  51                        PUSH ECX
0040f917  ffd3                      CALL EBX
0040f919  83c40c                    ADD ESP,0xc
LAB_0040f91c:
0040f91c  bf68874400                MOV EDI,s_jump_height_00448768  ; s_jump_height_00448768, str="jump_height"
0040f921  8d742470                  LEA ESI,[ESP + 0x70]
0040f925  b90c000000                MOV ECX,0xc
0040f92a  33d2                      XOR EDX,EDX
0040f92c  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_jump_height_00448768, str="jump_height", s_ump_height_00448768+1, str="ump_height"
0040f92e  7513                      JNZ LAB_0040f943
0040f930  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f934  8d4550                    LEA EAX,[EBP + 0x50]
0040f937  50                        PUSH EAX
0040f938  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f93d  51                        PUSH ECX
0040f93e  ffd3                      CALL EBX
0040f940  83c40c                    ADD ESP,0xc
LAB_0040f943:
0040f943  bf58874400                MOV EDI,s_jump_distance_00448758  ; s_jump_distance_00448758, str="jump_distance"
0040f948  8d742470                  LEA ESI,[ESP + 0x70]
0040f94c  b90e000000                MOV ECX,0xe
0040f951  33d2                      XOR EDX,EDX
0040f953  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_jump_distance_00448758, str="jump_distance", s_ump_distance_00448758+1, str="ump_distance"
0040f955  7513                      JNZ LAB_0040f96a
0040f957  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f95b  8d4558                    LEA EAX,[EBP + 0x58]
0040f95e  50                        PUSH EAX
0040f95f  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f964  51                        PUSH ECX
0040f965  ffd3                      CALL EBX
0040f967  83c40c                    ADD ESP,0xc
LAB_0040f96a:
0040f96a  bf48874400                MOV EDI,s_jump_distancez_00448748  ; s_jump_distancez_00448748, str="jump_distancez"
0040f96f  8d742470                  LEA ESI,[ESP + 0x70]
0040f973  b90f000000                MOV ECX,0xf
0040f978  33d2                      XOR EDX,EDX
0040f97a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_jump_distancez_00448748, str="jump_distancez", s_ump_distancez_00448748+1, str="ump_distancez"
0040f97c  7513                      JNZ LAB_0040f991
0040f97e  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f982  8d4560                    LEA EAX,[EBP + 0x60]
0040f985  50                        PUSH EAX
0040f986  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f98b  51                        PUSH ECX
0040f98c  ffd3                      CALL EBX
0040f98e  83c40c                    ADD ESP,0xc
LAB_0040f991:
0040f991  bf3c874400                MOV EDI,s_dash_height_0044873c  ; s_dash_height_0044873c, str="dash_height"
0040f996  8d742470                  LEA ESI,[ESP + 0x70]
0040f99a  b90c000000                MOV ECX,0xc
0040f99f  33d2                      XOR EDX,EDX
0040f9a1  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_dash_height_0044873c, str="dash_height", s_ash_height_0044873c+1, str="ash_height"
0040f9a3  7513                      JNZ LAB_0040f9b8
0040f9a5  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f9a9  8d4568                    LEA EAX,[EBP + 0x68]
0040f9ac  50                        PUSH EAX
0040f9ad  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f9b2  51                        PUSH ECX
0040f9b3  ffd3                      CALL EBX
0040f9b5  83c40c                    ADD ESP,0xc
LAB_0040f9b8:
0040f9b8  bf2c874400                MOV EDI,s_dash_distance_0044872c  ; s_dash_distance_0044872c, str="dash_distance"
0040f9bd  8d742470                  LEA ESI,[ESP + 0x70]
0040f9c1  b90e000000                MOV ECX,0xe
0040f9c6  33d2                      XOR EDX,EDX
0040f9c8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_dash_distance_0044872c, str="dash_distance", s_ash_distance_0044872c+1, str="ash_distance"
0040f9ca  7513                      JNZ LAB_0040f9df
0040f9cc  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f9d0  8d4570                    LEA EAX,[EBP + 0x70]
0040f9d3  50                        PUSH EAX
0040f9d4  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040f9d9  51                        PUSH ECX
0040f9da  ffd3                      CALL EBX
0040f9dc  83c40c                    ADD ESP,0xc
LAB_0040f9df:
0040f9df  bf1c874400                MOV EDI,s_dash_distancez_0044871c  ; s_dash_distancez_0044871c, str="dash_distancez"
0040f9e4  8d742470                  LEA ESI,[ESP + 0x70]
0040f9e8  b90f000000                MOV ECX,0xf
0040f9ed  33d2                      XOR EDX,EDX
0040f9ef  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_dash_distancez_0044871c, str="dash_distancez", s_ash_distancez_0044871c+1, str="ash_distancez"
0040f9f1  7513                      JNZ LAB_0040fa06
0040f9f3  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040f9f7  8d4578                    LEA EAX,[EBP + 0x78]
0040f9fa  50                        PUSH EAX
0040f9fb  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040fa00  51                        PUSH ECX
0040fa01  ffd3                      CALL EBX
0040fa03  83c40c                    ADD ESP,0xc
LAB_0040fa06:
0040fa06  bf0c874400                MOV EDI,s_rowing_height_0044870c  ; s_rowing_height_0044870c, str="rowing_height"
0040fa0b  8d742470                  LEA ESI,[ESP + 0x70]
0040fa0f  b90e000000                MOV ECX,0xe
0040fa14  33d2                      XOR EDX,EDX
0040fa16  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_rowing_height_0044870c, str="rowing_height", s_owing_height_0044870c+1, str="owing_height"
0040fa18  7516                      JNZ LAB_0040fa30
0040fa1a  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040fa1e  8d8580000000              LEA EAX,[EBP + 0x80]
0040fa24  50                        PUSH EAX
0040fa25  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040fa2a  51                        PUSH ECX
0040fa2b  ffd3                      CALL EBX
0040fa2d  83c40c                    ADD ESP,0xc
LAB_0040fa30:
0040fa30  bffc864400                MOV EDI,s_rowing_distance_004486fc  ; s_rowing_distance_004486fc, str="rowing_distance"
0040fa35  8d742470                  LEA ESI,[ESP + 0x70]
0040fa39  b910000000                MOV ECX,0x10
0040fa3e  33d2                      XOR EDX,EDX
0040fa40  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_rowing_distance_004486fc, str="rowing_distance", s_owing_distance_004486fc+1, str="owing_distance"
0040fa42  7516                      JNZ LAB_0040fa5a
0040fa44  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040fa48  8d8588000000              LEA EAX,[EBP + 0x88]
0040fa4e  50                        PUSH EAX
0040fa4f  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040fa54  51                        PUSH ECX
0040fa55  ffd3                      CALL EBX
0040fa57  83c40c                    ADD ESP,0xc
LAB_0040fa5a:
0040fa5a  bf147b4400                MOV EDI,s_name:_00447b14  ; s_name:_00447b14, str="name:"
0040fa5f  8d742470                  LEA ESI,[ESP + 0x70]
0040fa63  b906000000                MOV ECX,0x6
0040fa68  33d2                      XOR EDX,EDX
0040fa6a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_name:_00447b14, str="name:", s_ame:_00447b14+1, str="ame:"
0040fa6c  7516                      JNZ LAB_0040fa84
0040fa6e  8d8524530200              LEA EAX,[EBP + 0x25324]
0040fa74  50                        PUSH EAX
0040fa75  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0040fa79  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040fa7e  50                        PUSH EAX
0040fa7f  ffd3                      CALL EBX
0040fa81  83c40c                    ADD ESP,0xc
LAB_0040fa84:
0040fa84  bff8864400                MOV EDI,DAT_004486f8  ; DAT_004486f8, str="w:"
0040fa89  8d742470                  LEA ESI,[ESP + 0x70]
0040fa8d  b903000000                MOV ECX,0x3
0040fa92  33d2                      XOR EDX,EDX
0040fa94  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486f8, str="w:", DAT_004486f9
0040fa96  751d                      JNZ LAB_0040fab5
0040fa98  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040fa9e  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0040faa2  8d8c8550060000            LEA ECX,[EBP + EAX*0x4 + 0x650]
0040faa9  51                        PUSH ECX
0040faaa  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040faaf  52                        PUSH EDX
0040fab0  ffd3                      CALL EBX
0040fab2  83c40c                    ADD ESP,0xc
LAB_0040fab5:
0040fab5  bff4864400                MOV EDI,DAT_004486f4  ; DAT_004486f4, str="h:"
0040faba  8d742470                  LEA ESI,[ESP + 0x70]
0040fabe  b903000000                MOV ECX,0x3
0040fac3  33c0                      XOR EAX,EAX
0040fac5  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486f4, str="h:", DAT_004486f5
0040fac7  751d                      JNZ LAB_0040fae6
0040fac9  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040facf  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0040fad3  8d948d78060000            LEA EDX,[EBP + ECX*0x4 + 0x678]
0040fada  52                        PUSH EDX
0040fadb  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040fae0  50                        PUSH EAX
0040fae1  ffd3                      CALL EBX
0040fae3  83c40c                    ADD ESP,0xc
LAB_0040fae6:
0040fae6  bfec864400                MOV EDI,DAT_004486ec  ; DAT_004486ec, str="row:"
0040faeb  8d742470                  LEA ESI,[ESP + 0x70]
0040faef  b905000000                MOV ECX,0x5
0040faf4  33d2                      XOR EDX,EDX
0040faf6  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486ec, str="row:", DAT_004486ed, str="ow:"
0040faf8  751d                      JNZ LAB_0040fb17
0040fafa  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040fb00  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0040fb04  8d8c85a0060000            LEA ECX,[EBP + EAX*0x4 + 0x6a0]
0040fb0b  51                        PUSH ECX
0040fb0c  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040fb11  52                        PUSH EDX
0040fb12  ffd3                      CALL EBX
0040fb14  83c40c                    ADD ESP,0xc
LAB_0040fb17:
0040fb17  bfe4864400                MOV EDI,DAT_004486e4  ; DAT_004486e4, str="col:"
0040fb1c  8d742470                  LEA ESI,[ESP + 0x70]
0040fb20  b905000000                MOV ECX,0x5
0040fb25  33c0                      XOR EAX,EAX
0040fb27  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486e4, str="col:", DAT_004486e5, str="ol:"
0040fb29  751d                      JNZ LAB_0040fb48
0040fb2b  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040fb31  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0040fb35  8d948dc8060000            LEA EDX,[EBP + ECX*0x4 + 0x6c8]
0040fb3c  52                        PUSH EDX
0040fb3d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040fb42  50                        PUSH EAX
0040fb43  ffd3                      CALL EBX
0040fb45  83c40c                    ADD ESP,0xc
LAB_0040fb48:
0040fb48  bfd8864400                MOV EDI,s_weapon_hp:_004486d8  ; s_weapon_hp:_004486d8, str="weapon_hp:"
0040fb4d  8d742470                  LEA ESI,[ESP + 0x70]
0040fb51  b90b000000                MOV ECX,0xb
0040fb56  33d2                      XOR EDX,EDX
0040fb58  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_weapon_hp:_004486d8, str="weapon_hp:", s_eapon_hp:_004486d8+1, str="eapon_hp:"
0040fb5a  7516                      JNZ LAB_0040fb72
0040fb5c  8d8590000000              LEA EAX,[EBP + 0x90]
0040fb62  50                        PUSH EAX
0040fb63  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0040fb67  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040fb6c  50                        PUSH EAX
0040fb6d  ffd3                      CALL EBX
0040fb6f  83c40c                    ADD ESP,0xc
LAB_0040fb72:
0040fb72  bfc4864400                MOV EDI,s_weapon_drop_hurt:_004486c4  ; s_weapon_drop_hurt:_004486c4, str="weapon_drop_hurt:"
0040fb77  8d742470                  LEA ESI,[ESP + 0x70]
0040fb7b  b912000000                MOV ECX,0x12
0040fb80  33d2                      XOR EDX,EDX
0040fb82  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_weapon_drop_hurt:_004486c4, str="weapon_drop_hurt:", s_eapon_drop_hurt:_004486c4+1, str="eapon_drop_hurt:"
0040fb84  7516                      JNZ LAB_0040fb9c
0040fb86  8d8594000000              LEA EAX,[EBP + 0x94]
0040fb8c  50                        PUSH EAX
0040fb8d  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0040fb91  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040fb96  50                        PUSH EAX
0040fb97  ffd3                      CALL EBX
0040fb99  83c40c                    ADD ESP,0xc
LAB_0040fb9c:
0040fb9c  bfb0864400                MOV EDI,s_weapon_hit_sound:_004486b0  ; s_weapon_hit_sound:_004486b0, str="weapon_hit_sound:"
0040fba1  8d742470                  LEA ESI,[ESP + 0x70]
0040fba5  b912000000                MOV ECX,0x12
0040fbaa  33d2                      XOR EDX,EDX
0040fbac  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_weapon_hit_sound:_004486b0, str="weapon_hit_sound:", s_eapon_hit_sound:_004486b0+1, str="eapon_hit_sound:"
0040fbae  756b                      JNZ LAB_0040fc1b
0040fbb0  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040fbb4  8d842468010000            LEA EAX,[ESP + 0x168]
0040fbbb  50                        PUSH EAX
0040fbbc  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040fbc1  51                        PUSH ECX
0040fbc2  ffd3                      CALL EBX
0040fbc4  8d842474010000            LEA EAX,[ESP + 0x174]
0040fbcb  83c40c                    ADD ESP,0xc
0040fbce  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0040fbd1:
0040fbd1  8a08                      MOV CL,byte ptr [EAX]
0040fbd3  83c001                    ADD EAX,0x1
0040fbd6  84c9                      TEST CL,CL
0040fbd8  75f7                      JNZ LAB_0040fbd1
0040fbda  2bc2                      SUB EAX,EDX
0040fbdc  83c001                    ADD EAX,0x1
0040fbdf  50                        PUSH EAX
0040fbe0  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
0040fbe6  83c404                    ADD ESP,0x4
0040fbe9  898598000000              MOV dword ptr [EBP + 0x98],EAX
0040fbef  8d8c2468010000            LEA ECX,[ESP + 0x168]
0040fbf6  8bd0                      MOV EDX,EAX
LAB_0040fbf8:
0040fbf8  8a01                      MOV AL,byte ptr [ECX]
0040fbfa  8802                      MOV byte ptr [EDX],AL
0040fbfc  83c101                    ADD ECX,0x1
0040fbff  83c201                    ADD EDX,0x1
0040fc02  84c0                      TEST AL,AL
0040fc04  75f2                      JNZ LAB_0040fbf8
0040fc06  8b9598000000              MOV EDX,dword ptr [EBP + 0x98]
0040fc0c  8d85a4000000              LEA EAX,[EBP + 0xa4]
0040fc12  50                        PUSH EAX
0040fc13  52                        PUSH EDX
0040fc14  8bcd                      MOV ECX,EBP
0040fc16  e875c1ffff                CALL FUN_0040bd90  ; FUN_0040bd90
LAB_0040fc1b:
0040fc1b  bf9c864400                MOV EDI,s_weapon_drop_sound:_0044869c  ; s_weapon_drop_sound:_0044869c, str="weapon_drop_sound:"
0040fc20  8d742470                  LEA ESI,[ESP + 0x70]
0040fc24  b913000000                MOV ECX,0x13
0040fc29  33c0                      XOR EAX,EAX
0040fc2b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_weapon_drop_sound:_0044869c, str="weapon_drop_sound:", s_eapon_drop_sound:_0044869c+1, str="eapon_drop_sound:"
0040fc2d  756b                      JNZ LAB_0040fc9a
0040fc2f  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0040fc33  8d8c2468010000            LEA ECX,[ESP + 0x168]
0040fc3a  51                        PUSH ECX
0040fc3b  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040fc40  52                        PUSH EDX
0040fc41  ffd3                      CALL EBX
0040fc43  8d842474010000            LEA EAX,[ESP + 0x174]
0040fc4a  83c40c                    ADD ESP,0xc
0040fc4d  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0040fc50:
0040fc50  8a08                      MOV CL,byte ptr [EAX]
0040fc52  83c001                    ADD EAX,0x1
0040fc55  84c9                      TEST CL,CL
0040fc57  75f7                      JNZ LAB_0040fc50
0040fc59  2bc2                      SUB EAX,EDX
0040fc5b  83c001                    ADD EAX,0x1
0040fc5e  50                        PUSH EAX
0040fc5f  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
0040fc65  83c404                    ADD ESP,0x4
0040fc68  89859c000000              MOV dword ptr [EBP + 0x9c],EAX
0040fc6e  8d8c2468010000            LEA ECX,[ESP + 0x168]
0040fc75  8bd0                      MOV EDX,EAX
LAB_0040fc77:
0040fc77  8a01                      MOV AL,byte ptr [ECX]
0040fc79  8802                      MOV byte ptr [EDX],AL
0040fc7b  83c101                    ADD ECX,0x1
0040fc7e  83c201                    ADD EDX,0x1
0040fc81  84c0                      TEST AL,AL
0040fc83  75f2                      JNZ LAB_0040fc77
0040fc85  8d85a8000000              LEA EAX,[EBP + 0xa8]
0040fc8b  50                        PUSH EAX
0040fc8c  8b859c000000              MOV EAX,dword ptr [EBP + 0x9c]
0040fc92  50                        PUSH EAX
0040fc93  8bcd                      MOV ECX,EBP
0040fc95  e8f6c0ffff                CALL FUN_0040bd90  ; FUN_0040bd90
LAB_0040fc9a:
0040fc9a  bf84864400                MOV EDI,s_weapon_broken_sound:_00448684  ; s_weapon_broken_sound:_00448684, str="weapon_broken_sound:"
0040fc9f  8d742470                  LEA ESI,[ESP + 0x70]
0040fca3  b915000000                MOV ECX,0x15
0040fca8  33d2                      XOR EDX,EDX
0040fcaa  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_weapon_broken_sound:_00448684, str="weapon_broken_sound:", s_eapon_broken_sound:_00448684+1, str="eapon_broken_sound:"
0040fcac  0f8526f5ffff              JNZ LAB_0040f1d8
0040fcb2  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0040fcb6  8d842468010000            LEA EAX,[ESP + 0x168]
0040fcbd  50                        PUSH EAX
0040fcbe  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040fcc3  51                        PUSH ECX
0040fcc4  ffd3                      CALL EBX
0040fcc6  8d842474010000            LEA EAX,[ESP + 0x174]
0040fccd  83c40c                    ADD ESP,0xc
0040fcd0  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0040fcd3:
0040fcd3  8a08                      MOV CL,byte ptr [EAX]
0040fcd5  83c001                    ADD EAX,0x1
0040fcd8  84c9                      TEST CL,CL
0040fcda  75f7                      JNZ LAB_0040fcd3
0040fcdc  2bc2                      SUB EAX,EDX
0040fcde  83c001                    ADD EAX,0x1
0040fce1  50                        PUSH EAX
0040fce2  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
0040fce8  83c404                    ADD ESP,0x4
0040fceb  8985a0000000              MOV dword ptr [EBP + 0xa0],EAX
0040fcf1  8d8c2468010000            LEA ECX,[ESP + 0x168]
0040fcf8  8bd0                      MOV EDX,EAX
0040fcfa  8d9b00000000              LEA EBX,[EBX]
LAB_0040fd00:
0040fd00  8a01                      MOV AL,byte ptr [ECX]
0040fd02  8802                      MOV byte ptr [EDX],AL
0040fd04  83c101                    ADD ECX,0x1
0040fd07  83c201                    ADD EDX,0x1
0040fd0a  84c0                      TEST AL,AL
0040fd0c  75f2                      JNZ LAB_0040fd00
0040fd0e  8b95a0000000              MOV EDX,dword ptr [EBP + 0xa0]
0040fd14  8d85ac000000              LEA EAX,[EBP + 0xac]
0040fd1a  50                        PUSH EAX
0040fd1b  52                        PUSH EDX
0040fd1c  8bcd                      MOV ECX,EBP
0040fd1e  e86dc0ffff                CALL FUN_0040bd90  ; FUN_0040bd90
0040fd23  e9b0f4ffff                JMP LAB_0040f1d8
LAB_0040fd28:
0040fd28  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040fd2e  33f6                      XOR ESI,ESI
0040fd30  89b48528060000            MOV dword ptr [EBP + EAX*0x4 + 0x628],ESI
0040fd37  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040fd3d  83e901                    SUB ECX,0x1
0040fd40  33d2                      XOR EDX,EDX
0040fd42  85c9                      TEST ECX,ECX
0040fd44  7e37                      JLE LAB_0040fd7d
0040fd46  8d85a4060000              LEA EAX,[EBP + 0x6a4]
0040fd4c  8d642400                  LEA ESP,[ESP]
LAB_0040fd50:
0040fd50  8b7828                    MOV EDI,dword ptr [EAX + 0x28]
0040fd53  0faf38                    IMUL EDI,dword ptr [EAX]
0040fd56  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040fd5c  01bc8d28060000            ADD dword ptr [EBP + ECX*0x4 + 0x628],EDI
0040fd63  8d8c8d28060000            LEA ECX,[EBP + ECX*0x4 + 0x628]
0040fd6a  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040fd70  83c201                    ADD EDX,0x1
0040fd73  83e901                    SUB ECX,0x1
0040fd76  83c004                    ADD EAX,0x4
0040fd79  3bd1                      CMP EDX,ECX
0040fd7b  7cd3                      JL LAB_0040fd50
LAB_0040fd7d:
0040fd7d  68501f0000                PUSH 0x1f50
0040fd82  e825530300                CALL operator_new  ; operator_new
0040fd87  83c404                    ADD ESP,0x4
0040fd8a  89442420                  MOV dword ptr [ESP + local_4dc],EAX
0040fd8e  3bc6                      CMP EAX,ESI
0040fd90  89b424f8040000            MOV dword ptr [ESP + local_4],ESI
0040fd97  741d                      JZ LAB_0040fdb6
0040fd99  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040fd9f  8d1492                    LEA EDX,[EDX + EDX*0x4]
0040fda2  56                        PUSH ESI
0040fda3  8d8cd574040000            LEA ECX,[EBP + EDX*0x8 + 0x474]
0040fdaa  51                        PUSH ECX
0040fdab  6a40                      PUSH 0x40
0040fdad  8bc8                      MOV ECX,EAX
0040fdaf  e89cf00200                CALL FUN_0043ee50  ; FUN_0043ee50
0040fdb4  eb02                      JMP LAB_0040fdb8
LAB_0040fdb6:
0040fdb6  33c0                      XOR EAX,EAX
LAB_0040fdb8:
0040fdb8  8b7c2428                  MOV EDI,dword ptr [ESP + local_4d4]
0040fdbc  3bfe                      CMP EDI,ESI
0040fdbe  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040fdc4  c78424f8040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040fdcf  89849550070000            MOV dword ptr [EBP + EDX*0x4 + 0x750],EAX
0040fdd6  740e                      JZ LAB_0040fde6
0040fdd8  8b442424                  MOV EAX,dword ptr [ESP + local_4d8]
0040fddc  57                        PUSH EDI
0040fddd  50                        PUSH EAX
0040fdde  e8fd440100                CALL FUN_004242e0  ; FUN_004242e0
0040fde3  83c408                    ADD ESP,0x8
LAB_0040fde6:
0040fde6  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040fdec  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0040fdef  8d84cd74040000            LEA EAX,[EBP + ECX*0x8 + 0x474]
0040fdf6  8d942438010000            LEA EDX,[ESP + 0x138]
0040fdfd  2bd0                      SUB EDX,EAX
0040fdff  90                        NOP
LAB_0040fe00:
0040fe00  8a08                      MOV CL,byte ptr [EAX]
0040fe02  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0040fe05  83c001                    ADD EAX,0x1
0040fe08  84c9                      TEST CL,CL
0040fe0a  75f4                      JNZ LAB_0040fe00
0040fe0c  8d842438010000            LEA EAX,[ESP + 0x138]
0040fe13  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0040fe16:
0040fe16  8a08                      MOV CL,byte ptr [EAX]
0040fe18  83c001                    ADD EAX,0x1
0040fe1b  84c9                      TEST CL,CL
0040fe1d  75f7                      JNZ LAB_0040fe16
0040fe1f  8b0d48884400              MOV ECX,dword ptr [s_ror.bmp_00448844+4]  ; s_ror.bmp_00448844+4, str="ror.bmp"
0040fe25  2bc2                      SUB EAX,EDX
0040fe27  8b1544884400              MOV EDX,dword ptr [s__mirror.bmp_00448844]  ; s__mirror.bmp_00448844, str="_mirror.bmp"
0040fe2d  8d840434010000            LEA EAX,[ESP + EAX*0x1 + 0x134]
0040fe34  8910                      MOV dword ptr [EAX],EDX
0040fe36  8b154c884400              MOV EDX,dword ptr [s_bmp_00448844+8]  ; s_bmp_00448844+8, str="bmp"
0040fe3c  894804                    MOV dword ptr [EAX + local_3c4],ECX
0040fe3f  68501f0000                PUSH 0x1f50
0040fe44  895008                    MOV dword ptr [EAX + local_3c0],EDX  ; Rsrc_Bitmap_MENU_WAIT_404.ImageData[64002]
0040fe47  e860520300                CALL operator_new  ; operator_new
0040fe4c  83c404                    ADD ESP,0x4
0040fe4f  89442420                  MOV dword ptr [ESP + local_4dc],EAX
0040fe53  3bc6                      CMP EAX,ESI
0040fe55  c78424f804000001000000    MOV dword ptr [ESP + local_4],0x1
0040fe60  7415                      JZ LAB_0040fe77
0040fe62  6a01                      PUSH 0x1
0040fe64  8d8c243c010000            LEA ECX,[ESP + 0x13c]
0040fe6b  51                        PUSH ECX
0040fe6c  6a40                      PUSH 0x40
0040fe6e  8bc8                      MOV ECX,EAX
0040fe70  e8dbef0200                CALL FUN_0043ee50  ; FUN_0043ee50
0040fe75  eb02                      JMP LAB_0040fe79
LAB_0040fe77:
0040fe77  33c0                      XOR EAX,EAX
LAB_0040fe79:
0040fe79  3bfe                      CMP EDI,ESI
0040fe7b  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040fe81  c78424f8040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040fe8c  89849578070000            MOV dword ptr [EBP + EDX*0x4 + 0x778],EAX
0040fe93  740e                      JZ LAB_0040fea3
0040fe95  8b442424                  MOV EAX,dword ptr [ESP + local_4d8]
0040fe99  57                        PUSH EDI
0040fe9a  50                        PUSH EAX
0040fe9b  e840440100                CALL FUN_004242e0  ; FUN_004242e0
0040fea0  83c408                    ADD ESP,0x8
LAB_0040fea3:
0040fea3  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040fea9  8b948d78070000            MOV EDX,dword ptr [EBP + ECX*0x4 + 0x778]
0040feb0  3932                      CMP dword ptr [EDX],ESI
0040feb2  0f8501010000              JNZ LAB_0040ffb9
0040feb8  68501f0000                PUSH 0x1f50
0040febd  e8ea510300                CALL operator_new  ; operator_new
0040fec2  83c404                    ADD ESP,0x4
0040fec5  89442420                  MOV dword ptr [ESP + local_4dc],EAX
0040fec9  3bc6                      CMP EAX,ESI
0040fecb  bf02000000                MOV EDI,0x2
0040fed0  89bc24f8040000            MOV dword ptr [ESP + local_4],EDI
0040fed7  741d                      JZ LAB_0040fef6
0040fed9  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
0040fedf  8d0c92                    LEA ECX,[EDX + EDX*0x4]
0040fee2  56                        PUSH ESI
0040fee3  8d94cd74040000            LEA EDX,[EBP + ECX*0x8 + 0x474]
0040feea  52                        PUSH EDX
0040feeb  6a40                      PUSH 0x40
0040feed  8bc8                      MOV ECX,EAX
0040feef  e85cef0200                CALL FUN_0043ee50  ; FUN_0043ee50
0040fef4  eb02                      JMP LAB_0040fef8
LAB_0040fef6:
0040fef6  33c0                      XOR EAX,EAX
LAB_0040fef8:
0040fef8  8b8d98040000              MOV ECX,dword ptr [EBP + 0x498]
0040fefe  6a64                      PUSH 0x64
0040ff00  8d94246c010000            LEA EDX,[ESP + 0x16c]
0040ff07  56                        PUSH ESI
0040ff08  52                        PUSH EDX
0040ff09  c7842404050000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040ff14  89848d78070000            MOV dword ptr [EBP + ECX*0x4 + 0x778],EAX
0040ff1b  e880510300                CALL memset  ; memset
0040ff20  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040ff26  89bc2478010000            MOV dword ptr [ESP + local_390],EDI
0040ff2d  c784247401000064000000    MOV dword ptr [ESP + local_394],0x64
0040ff38  8974245c                  MOV dword ptr [ESP + local_4ac],ESI
0040ff3c  89742460                  MOV dword ptr [ESP + local_4a8],ESI
0040ff40  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040ff47  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0040ff4a  89542464                  MOV dword ptr [ESP + local_4a4],EDX
0040ff4e  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040ff55  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0040ff58  89542468                  MOV dword ptr [ESP + local_4a0],EDX
0040ff5c  8974244c                  MOV dword ptr [ESP + local_4bc],ESI
0040ff60  89742450                  MOV dword ptr [ESP + local_4b8],ESI
0040ff64  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040ff6b  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0040ff6e  89542454                  MOV dword ptr [ESP + local_4b4],EDX
0040ff72  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
0040ff79  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0040ff7c  83c40c                    ADD ESP,0xc
0040ff7f  8954244c                  MOV dword ptr [ESP + local_4b0],EDX
0040ff83  8b8c8578070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x778]
0040ff8a  8b848550070000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x750]
0040ff91  8b00                      MOV EAX,dword ptr [EAX]
0040ff93  8b09                      MOV ECX,dword ptr [ECX]
0040ff95  8b11                      MOV EDX,dword ptr [ECX]
0040ff97  8dbc2468010000            LEA EDI,[ESP + 0x168]
0040ff9e  57                        PUSH EDI
0040ff9f  6800080001                PUSH 0x1000800
0040ffa4  8d7c2448                  LEA EDI,[ESP + 0x48]
0040ffa8  57                        PUSH EDI
0040ffa9  50                        PUSH EAX
0040ffaa  8d442460                  LEA EAX,[ESP + 0x60]
0040ffae  50                        PUSH EAX
0040ffaf  51                        PUSH ECX
0040ffb0  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
0040ffb3  ffd1                      CALL ECX
0040ffb5  8b7c2428                  MOV EDI,dword ptr [ESP + 0x28]
LAB_0040ffb9:
0040ffb9  3bfe                      CMP EDI,ESI
0040ffbb  740e                      JZ LAB_0040ffcb
0040ffbd  8b542424                  MOV EDX,dword ptr [ESP + local_4d8]
0040ffc1  57                        PUSH EDI
0040ffc2  52                        PUSH EDX
0040ffc3  e818430100                CALL FUN_004242e0  ; FUN_004242e0
0040ffc8  83c408                    ADD ESP,0x8
LAB_0040ffcb:
0040ffcb  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040ffd1  8b8c85c8060000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x6c8]
0040ffd8  0faf8c85a0060000          IMUL ECX,dword ptr [EBP + EAX*0x4 + 0x6a0]
0040ffe0  8b948550070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x750]
0040ffe7  894a0c                    MOV dword ptr [EDX + 0xc],ECX
0040ffea  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0040fff0  8b8c85c8060000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x6c8]
0040fff7  0faf8c85a0060000          IMUL ECX,dword ptr [EBP + EAX*0x4 + 0x6a0]
0040ffff  8b948578070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x778]
00410006  894a0c                    MOV dword ptr [EDX + 0xc],ECX
00410009  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0041000f  8b8c8550070000            MOV ECX,dword ptr [EBP + EAX*0x4 + 0x750]
00410016  39710c                    CMP dword ptr [ECX + 0xc],ESI
00410019  0f8e46010000              JLE LAB_00410165
0041001f  b9e0070000                MOV ECX,0x7e0
LAB_00410024:
00410024  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
0041002a  8bc6                      MOV EAX,ESI
0041002c  99                        CDQ
0041002d  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
00410034  8b84bd50060000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x650]
0041003b  83c001                    ADD EAX,0x1
0041003e  83c104                    ADD ECX,0x4
00410041  0fafd0                    IMUL EDX,EAX
00410044  8b84bd50070000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x750]
0041004b  8994012cf8ffff            MOV dword ptr [ECX + EAX*0x1 + 0xfffff82c],EDX
00410052  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
00410058  8bc6                      MOV EAX,ESI
0041005a  99                        CDQ
0041005b  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
00410062  8b94bd78060000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x678]
00410069  83c201                    ADD EDX,0x1
0041006c  0fafc2                    IMUL EAX,EDX
0041006f  8b94bd50070000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x750]
00410076  894411fc                  MOV dword ptr [ECX + EDX*0x1 + -0x4],EAX
0041007a  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
00410080  8b948550070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x750]
00410087  8b848550060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x650]
0041008e  898411cc070000            MOV dword ptr [ECX + EDX*0x1 + 0x7cc],EAX
00410095  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0041009b  8b948550070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x750]
004100a2  8b848578060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x678]
004100a9  8984119c0f0000            MOV dword ptr [ECX + EDX*0x1 + 0xf9c],EAX
004100b0  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
004100b6  8bc6                      MOV EAX,ESI
004100b8  99                        CDQ
004100b9  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
004100c0  8b84bd50060000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x650]
004100c7  83c001                    ADD EAX,0x1
004100ca  0fafd0                    IMUL EDX,EAX
004100cd  8b84bd50070000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x750]
004100d4  8b4004                    MOV EAX,dword ptr [EAX + 0x4]
004100d7  2bc2                      SUB EAX,EDX
004100d9  2b84bd50060000            SUB EAX,dword ptr [EBP + EDI*0x4 + 0x650]
004100e0  8b94bd78070000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x778]
004100e7  8984112cf8ffff            MOV dword ptr [ECX + EDX*0x1 + 0xfffff82c],EAX
004100ee  8bbd98040000              MOV EDI,dword ptr [EBP + 0x498]
004100f4  8bc6                      MOV EAX,ESI
004100f6  99                        CDQ
004100f7  f7bcbda0060000            IDIV dword ptr [EBP + EDI*0x4 + 0x6a0]
004100fe  8b94bd78060000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x678]
00410105  83c201                    ADD EDX,0x1
00410108  83c601                    ADD ESI,0x1
0041010b  0fafc2                    IMUL EAX,EDX
0041010e  8b94bd78070000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x778]
00410115  894411fc                  MOV dword ptr [ECX + EDX*0x1 + -0x4],EAX
00410119  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0041011f  8b948578070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x778]
00410126  8b848550060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x650]
0041012d  898411cc070000            MOV dword ptr [ECX + EDX*0x1 + 0x7cc],EAX
00410134  8b8598040000              MOV EAX,dword ptr [EBP + 0x498]
0041013a  8b948578070000            MOV EDX,dword ptr [EBP + EAX*0x4 + 0x778]
00410141  8b848578060000            MOV EAX,dword ptr [EBP + EAX*0x4 + 0x678]
00410148  8984119c0f0000            MOV dword ptr [ECX + EDX*0x1 + 0xf9c],EAX
0041014f  8b9598040000              MOV EDX,dword ptr [EBP + 0x498]
00410155  8b849550070000            MOV EAX,dword ptr [EBP + EDX*0x4 + 0x750]
0041015c  3b700c                    CMP ESI,dword ptr [EAX + 0xc]
0041015f  0f8cbffeffff              JL LAB_00410024
LAB_00410165:
00410165  bf6c864400                MOV EDI,s_<weapon_strength_list>_0044866c  ; s_<weapon_strength_list>_0044866c, str="<weapon_strength_list>"
0041016a  8d742470                  LEA ESI,[ESP + 0x70]
0041016e  b917000000                MOV ECX,0x17
00410173  33d2                      XOR EDX,EDX
00410175  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<weapon_strength_list>_0044866c, str="<weapon_strength_list>", s_weapon_strength_list>_0044866c+1, str="weapon_strength_list>"
00410177  0f857b020000              JNZ LAB_004103f8
0041017d  8b4c2414                  MOV ECX,dword ptr [ESP + local_4e8]
00410181  8d442470                  LEA EAX,[ESP + 0x70]
00410185  50                        PUSH EAX
00410186  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0041018b  51                        PUSH ECX
0041018c  89542428                  MOV dword ptr [ESP + local_4e0],EDX
00410190  ffd3                      CALL EBX
00410192  83c40c                    ADD ESP,0xc
00410195  bf50864400                MOV EDI,s_<weapon_strength_list_end>_00448650  ; s_<weapon_strength_list_end>_00448650, str="<weapon_strength_list_end>"
0041019a  8d742470                  LEA ESI,[ESP + 0x70]
0041019e  b91b000000                MOV ECX,0x1b
004101a3  33d2                      XOR EDX,EDX
004101a5  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<weapon_strength_list_end>_00448650, str="<weapon_strength_list_end>", s_weapon_strength_list_end>_00448650+1, str="weapon_strength_list_end>"
004101a7  0f844b020000              JZ LAB_004103f8
004101ad  8d4900                    LEA ECX,[ECX]
LAB_004101b0:
004101b0  bf48864400                MOV EDI,s_entry:_00448648  ; s_entry:_00448648, str="entry:"
004101b5  8d742470                  LEA ESI,[ESP + 0x70]
004101b9  b907000000                MOV ECX,0x7
004101be  33c0                      XOR EAX,EAX
004101c0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_entry:_00448648, str="entry:", s_ntry:_00448648+1, str="ntry:"
004101c2  752c                      JNZ LAB_004101f0
004101c4  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
004101c8  8bc8                      MOV ECX,EAX
004101ca  c1e104                    SHL ECX,0x4
004101cd  2bc8                      SUB ECX,EAX
004101cf  8d944dd0030000            LEA EDX,[EBP + ECX*0x2 + 0x3d0]
004101d6  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
004101da  52                        PUSH EDX
004101db  8d442420                  LEA EAX,[ESP + 0x20]
004101df  50                        PUSH EAX
004101e0  6840864400                PUSH s_%d_%s_00448640  ; s_%d_%s_00448640, str="%d %s"
004101e5  51                        PUSH ECX
004101e6  ffd3                      CALL EBX
004101e8  83c410                    ADD ESP,0x10
004101eb  e9dc010000                JMP LAB_004103cc
LAB_004101f0:
004101f0  bf38864400                MOV EDI,DAT_00448638  ; DAT_00448638, str="dvx:"
004101f5  8d742470                  LEA ESI,[ESP + 0x70]
004101f9  b905000000                MOV ECX,0x5
004101fe  33d2                      XOR EDX,EDX
00410200  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448638, str="dvx:", DAT_00448639, str="vx:"
00410202  7516                      JNZ LAB_0041021a
00410204  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
00410208  8d0480                    LEA EAX,[EAX + EAX*0x4]
0041020b  c1e004                    SHL EAX,0x4
0041020e  8d8c28c4000000            LEA ECX,[EAX + EBP*0x1 + 0xc4]
00410215  e9a2010000                JMP LAB_004103bc
LAB_0041021a:
0041021a  bf30864400                MOV EDI,DAT_00448630  ; DAT_00448630, str="dvy:"
0041021f  8d742470                  LEA ESI,[ESP + 0x70]
00410223  b905000000                MOV ECX,0x5
00410228  33c0                      XOR EAX,EAX
0041022a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448630, str="dvy:", DAT_00448631, str="vy:"
0041022c  7521                      JNZ LAB_0041024f
0041022e  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
00410232  8d0c80                    LEA ECX,[EAX + EAX*0x4]
00410235  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410239  c1e104                    SHL ECX,0x4
0041023c  8d9429c8000000            LEA EDX,[ECX + EBP*0x1 + 0xc8]
00410243  52                        PUSH EDX
00410244  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410249  50                        PUSH EAX
0041024a  e978010000                JMP LAB_004103c7
LAB_0041024f:
0041024f  bf28864400                MOV EDI,DAT_00448628  ; DAT_00448628, str="fall:"
00410254  8d742470                  LEA ESI,[ESP + 0x70]
00410258  b906000000                MOV ECX,0x6
0041025d  33d2                      XOR EDX,EDX
0041025f  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448628, str="fall:", DAT_00448629, str="all:"
00410261  7516                      JNZ LAB_00410279
00410263  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
00410267  8d0480                    LEA EAX,[EAX + EAX*0x4]
0041026a  c1e004                    SHL EAX,0x4
0041026d  8d8c28cc000000            LEA ECX,[EAX + EBP*0x1 + 0xcc]
00410274  e943010000                JMP LAB_004103bc
LAB_00410279:
00410279  bf20864400                MOV EDI,s_arest:_00448620  ; s_arest:_00448620, str="arest:"
0041027e  8d742470                  LEA ESI,[ESP + 0x70]
00410282  b907000000                MOV ECX,0x7
00410287  33c0                      XOR EAX,EAX
00410289  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_arest:_00448620, str="arest:", s_rest:_00448620+1, str="rest:"
0041028b  7521                      JNZ LAB_004102ae
0041028d  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
00410291  8d0c80                    LEA ECX,[EAX + EAX*0x4]
00410294  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410298  c1e104                    SHL ECX,0x4
0041029b  8d9429d0000000            LEA EDX,[ECX + EBP*0x1 + 0xd0]
004102a2  52                        PUSH EDX
004102a3  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004102a8  50                        PUSH EAX
004102a9  e919010000                JMP LAB_004103c7
LAB_004102ae:
004102ae  bf18864400                MOV EDI,s_vrest:_00448618  ; s_vrest:_00448618, str="vrest:"
004102b3  8d742470                  LEA ESI,[ESP + 0x70]
004102b7  b907000000                MOV ECX,0x7
004102bc  33d2                      XOR EDX,EDX
004102be  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_vrest:_00448618, str="vrest:", s_rest:_00448618+1, str="rest:"
004102c0  7516                      JNZ LAB_004102d8
004102c2  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
004102c6  8d0480                    LEA EAX,[EAX + EAX*0x4]
004102c9  c1e004                    SHL EAX,0x4
004102cc  8d8c28d4000000            LEA ECX,[EAX + EBP*0x1 + 0xd4]
004102d3  e9e4000000                JMP LAB_004103bc
LAB_004102d8:
004102d8  bf0c864400                MOV EDI,s_respond:_0044860c  ; s_respond:_0044860c, str="respond:"
004102dd  8d742470                  LEA ESI,[ESP + 0x70]
004102e1  b909000000                MOV ECX,0x9
004102e6  33c0                      XOR EAX,EAX
004102e8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_respond:_0044860c, str="respond:", s_espond:_0044860c+1, str="espond:"
004102ea  7521                      JNZ LAB_0041030d
004102ec  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
004102f0  8d0c80                    LEA ECX,[EAX + EAX*0x4]
004102f3  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004102f7  c1e104                    SHL ECX,0x4
004102fa  8d9429d8000000            LEA EDX,[ECX + EBP*0x1 + 0xd8]
00410301  52                        PUSH EDX
00410302  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410307  50                        PUSH EAX
00410308  e9ba000000                JMP LAB_004103c7
LAB_0041030d:
0041030d  bf00864400                MOV EDI,s_bdefend:_00448600  ; s_bdefend:_00448600, str="bdefend:"
00410312  8d742470                  LEA ESI,[ESP + 0x70]
00410316  b909000000                MOV ECX,0x9
0041031b  33d2                      XOR EDX,EDX
0041031d  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_bdefend:_00448600, str="bdefend:", s_defend:_00448600+1, str="defend:"
0041031f  751d                      JNZ LAB_0041033e
00410321  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
00410325  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00410329  8d44800f                  LEA EAX,[EAX + EAX*0x4 + 0xf]
0041032d  c1e004                    SHL EAX,0x4
00410330  03c5                      ADD EAX,EBP
00410332  50                        PUSH EAX
00410333  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410338  51                        PUSH ECX
00410339  e989000000                JMP LAB_004103c7
LAB_0041033e:
0041033e  bff8854400                MOV EDI,s_injury:_004485f8  ; s_injury:_004485f8, str="injury:"
00410343  8d742470                  LEA ESI,[ESP + 0x70]
00410347  b908000000                MOV ECX,0x8
0041034c  33d2                      XOR EDX,EDX
0041034e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_injury:_004485f8, str="injury:", s_njury:_004485f8+1, str="njury:"
00410350  7513                      JNZ LAB_00410365
00410352  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
00410356  8d0480                    LEA EAX,[EAX + EAX*0x4]
00410359  c1e004                    SHL EAX,0x4
0041035c  8d8c28f4000000            LEA ECX,[EAX + EBP*0x1 + 0xf4]
00410363  eb57                      JMP LAB_004103bc
LAB_00410365:
00410365  bff0854400                MOV EDI,DAT_004485f0  ; DAT_004485f0, str="zwidth:"
0041036a  8d742470                  LEA ESI,[ESP + 0x70]
0041036e  b908000000                MOV ECX,0x8
00410373  33c0                      XOR EAX,EAX
00410375  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485f0, str="zwidth:", s_width:_004485f1, str="width:"
00410377  751e                      JNZ LAB_00410397
00410379  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
0041037d  8d0c80                    LEA ECX,[EAX + EAX*0x4]
00410380  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410384  c1e104                    SHL ECX,0x4
00410387  8d9429f8000000            LEA EDX,[ECX + EBP*0x1 + 0xf8]
0041038e  52                        PUSH EDX
0041038f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410394  50                        PUSH EAX
00410395  eb30                      JMP LAB_004103c7
LAB_00410397:
00410397  bfe8854400                MOV EDI,s_effect:_004485e8  ; s_effect:_004485e8, str="effect:"
0041039c  8d742470                  LEA ESI,[ESP + 0x70]
004103a0  b908000000                MOV ECX,0x8
004103a5  33d2                      XOR EDX,EDX
004103a7  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_effect:_004485e8, str="effect:", s_ffect:_004485e8+1, str="ffect:"
004103a9  7521                      JNZ LAB_004103cc
004103ab  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
004103af  8d0480                    LEA EAX,[EAX + EAX*0x4]
004103b2  c1e004                    SHL EAX,0x4
004103b5  8d8c28dc000000            LEA ECX,[EAX + EBP*0x1 + 0xdc]
LAB_004103bc:
004103bc  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004103c0  51                        PUSH ECX
004103c1  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004103c6  52                        PUSH EDX
LAB_004103c7:
004103c7  ffd3                      CALL EBX
004103c9  83c40c                    ADD ESP,0xc
LAB_004103cc:
004103cc  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
004103d0  8d442470                  LEA EAX,[ESP + 0x70]
004103d4  50                        PUSH EAX
004103d5  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
004103da  51                        PUSH ECX
004103db  ffd3                      CALL EBX
004103dd  83c40c                    ADD ESP,0xc
004103e0  bf50864400                MOV EDI,s_<weapon_strength_list_end>_00448650  ; s_<weapon_strength_list_end>_00448650, str="<weapon_strength_list_end>"
004103e5  8d742470                  LEA ESI,[ESP + 0x70]
004103e9  b91b000000                MOV ECX,0x1b
004103ee  33d2                      XOR EDX,EDX
004103f0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<weapon_strength_list_end>_00448650, str="<weapon_strength_list_end>", s_weapon_strength_list_end>_00448650+1, str="weapon_strength_list_end>"
004103f2  0f85b8fdffff              JNZ LAB_004101b0
LAB_004103f8:
004103f8  bfe0854400                MOV EDI,s_<frame>_004485e0  ; s_<frame>_004485e0, str="<frame>"
004103fd  8d742470                  LEA ESI,[ESP + 0x70]
00410401  b908000000                MOV ECX,0x8
00410406  33c0                      XOR EAX,EAX
00410408  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<frame>_004485e0, str="<frame>", s_frame>_004485e0+1, str="frame>"
0041040a  0f85671e0000              JNZ LAB_00412277
00410410  8b742414                  MOV ESI,dword ptr [ESP + 0x14]
00410414  8d4c2418                  LEA ECX,[ESP + 0x18]
00410418  51                        PUSH ECX
00410419  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041041e  56                        PUSH ESI
0041041f  ffd3                      CALL EBX
00410421  8b542424                  MOV EDX,dword ptr [ESP + 0x24]
00410425  69d278010000              IMUL EDX,EDX,0x178
0041042b  8d842a00090000            LEA EAX,[EDX + EBP*0x1 + 0x900]
00410432  50                        PUSH EAX
00410433  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00410438  56                        PUSH ESI
00410439  ffd3                      CALL EBX
0041043b  8b4c2430                  MOV ECX,dword ptr [ESP + 0x30]
0041043f  83c106                    ADD ECX,0x6
00410442  69c978010000              IMUL ECX,ECX,0x178
00410448  c7042900000000            MOV dword ptr [ECX + EBP*0x1],0x0
0041044f  8b542430                  MOV EDX,dword ptr [ESP + 0x30]
00410453  69d278010000              IMUL EDX,EDX,0x178
00410459  c7842acc08000000000000    MOV dword ptr [EDX + EBP*0x1 + 0x8cc],0x0
00410464  8b442430                  MOV EAX,dword ptr [ESP + 0x30]
00410468  69c078010000              IMUL EAX,EAX,0x178
0041046e  c68428a407000001          MOV byte ptr [EAX + EBP*0x1 + 0x7a4],0x1
00410476  8b4c2430                  MOV ECX,dword ptr [ESP + 0x30]
0041047a  51                        PUSH ECX
0041047b  8d9424dc030000            LEA EDX,[ESP + 0x3dc]
00410482  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410487  52                        PUSH EDX
00410488  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0041048e  8d842494000000            LEA EAX,[ESP + 0x94]
00410495  50                        PUSH EAX
00410496  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0041049b  56                        PUSH ESI
0041049c  ffd3                      CALL EBX
0041049e  83c430                    ADD ESP,0x30
004104a1  bfd4854400                MOV EDI,s_<frame_end>_004485d4  ; s_<frame_end>_004485d4, str="<frame_end>"
004104a6  8d742470                  LEA ESI,[ESP + 0x70]
004104aa  b90c000000                MOV ECX,0xc
004104af  33d2                      XOR EDX,EDX
004104b1  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<frame_end>_004485d4, str="<frame_end>", s_frame_end>_004485d4+1, str="frame_end>"
004104b3  0f84371a0000              JZ LAB_00411ef0
004104b9  8da42400000000            LEA ESP,[ESP]
LAB_004104c0:
004104c0  bfcc854400                MOV EDI,DAT_004485cc  ; DAT_004485cc, str="pic:"
004104c5  8d742470                  LEA ESI,[ESP + 0x70]
004104c9  b905000000                MOV ECX,0x5
004104ce  33c0                      XOR EAX,EAX
004104d0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485cc, str="pic:", DAT_004485cd, str="ic:"
004104d2  7521                      JNZ LAB_004104f5
004104d4  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004104d8  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004104dc  69c978010000              IMUL ECX,ECX,0x178
004104e2  8d9429a8070000            LEA EDX,[ECX + EBP*0x1 + 0x7a8]
004104e9  52                        PUSH EDX
004104ea  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004104ef  50                        PUSH EAX
004104f0  ffd3                      CALL EBX
004104f2  83c40c                    ADD ESP,0xc
LAB_004104f5:
004104f5  bfc4854400                MOV EDI,s_state:_004485c4  ; s_state:_004485c4, str="state:"
004104fa  8d742470                  LEA ESI,[ESP + 0x70]
004104fe  b907000000                MOV ECX,0x7
00410503  33d2                      XOR EDX,EDX
00410505  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_state:_004485c4, str="state:", s_tate:_004485c4+1, str="tate:"
00410507  7521                      JNZ LAB_0041052a
00410509  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041050d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410511  69c078010000              IMUL EAX,EAX,0x178
00410517  8d8c28ac070000            LEA ECX,[EAX + EBP*0x1 + 0x7ac]
0041051e  51                        PUSH ECX
0041051f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410524  52                        PUSH EDX
00410525  ffd3                      CALL EBX
00410527  83c40c                    ADD ESP,0xc
LAB_0041052a:
0041052a  bfbc854400                MOV EDI,DAT_004485bc  ; DAT_004485bc, str="wait:"
0041052f  8d742470                  LEA ESI,[ESP + 0x70]
00410533  b906000000                MOV ECX,0x6
00410538  33c0                      XOR EAX,EAX
0041053a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485bc, str="wait:", DAT_004485bd, str="ait:"
0041053c  7521                      JNZ LAB_0041055f
0041053e  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410542  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410546  69c978010000              IMUL ECX,ECX,0x178
0041054c  8d9429b0070000            LEA EDX,[ECX + EBP*0x1 + 0x7b0]
00410553  52                        PUSH EDX
00410554  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410559  50                        PUSH EAX
0041055a  ffd3                      CALL EBX
0041055c  83c40c                    ADD ESP,0xc
LAB_0041055f:
0041055f  bfb4854400                MOV EDI,DAT_004485b4  ; DAT_004485b4, str="next:"
00410564  8d742470                  LEA ESI,[ESP + 0x70]
00410568  b906000000                MOV ECX,0x6
0041056d  33d2                      XOR EDX,EDX
0041056f  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485b4, str="next:", DAT_004485b5, str="ext:"
00410571  7521                      JNZ LAB_00410594
00410573  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410577  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041057b  69c078010000              IMUL EAX,EAX,0x178
00410581  8d8c28b4070000            LEA ECX,[EAX + EBP*0x1 + 0x7b4]
00410588  51                        PUSH ECX
00410589  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041058e  52                        PUSH EDX
0041058f  ffd3                      CALL EBX
00410591  83c40c                    ADD ESP,0xc
LAB_00410594:
00410594  bf38864400                MOV EDI,DAT_00448638  ; DAT_00448638, str="dvx:"
00410599  8d742470                  LEA ESI,[ESP + 0x70]
0041059d  b905000000                MOV ECX,0x5
004105a2  33c0                      XOR EAX,EAX
004105a4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448638, str="dvx:", DAT_00448639, str="vx:"
004105a6  7521                      JNZ LAB_004105c9
004105a8  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004105ac  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004105b0  69c978010000              IMUL ECX,ECX,0x178
004105b6  8d9429b8070000            LEA EDX,[ECX + EBP*0x1 + 0x7b8]
004105bd  52                        PUSH EDX
004105be  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004105c3  50                        PUSH EAX
004105c4  ffd3                      CALL EBX
004105c6  83c40c                    ADD ESP,0xc
LAB_004105c9:
004105c9  bf30864400                MOV EDI,DAT_00448630  ; DAT_00448630, str="dvy:"
004105ce  8d742470                  LEA ESI,[ESP + 0x70]
004105d2  b905000000                MOV ECX,0x5
004105d7  33d2                      XOR EDX,EDX
004105d9  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448630, str="dvy:", DAT_00448631, str="vy:"
004105db  7521                      JNZ LAB_004105fe
004105dd  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004105e1  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004105e5  69c078010000              IMUL EAX,EAX,0x178
004105eb  8d8c28bc070000            LEA ECX,[EAX + EBP*0x1 + 0x7bc]
004105f2  51                        PUSH ECX
004105f3  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004105f8  52                        PUSH EDX
004105f9  ffd3                      CALL EBX
004105fb  83c40c                    ADD ESP,0xc
LAB_004105fe:
004105fe  bfac854400                MOV EDI,DAT_004485ac  ; DAT_004485ac, str="dvz:"
00410603  8d742470                  LEA ESI,[ESP + 0x70]
00410607  b905000000                MOV ECX,0x5
0041060c  33c0                      XOR EAX,EAX
0041060e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485ac, str="dvz:", DAT_004485ad, str="vz:"
00410610  7521                      JNZ LAB_00410633
00410612  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410616  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041061a  69c978010000              IMUL ECX,ECX,0x178
00410620  8d9429c0070000            LEA EDX,[ECX + EBP*0x1 + 0x7c0]
00410627  52                        PUSH EDX
00410628  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041062d  50                        PUSH EAX
0041062e  ffd3                      CALL EBX
00410630  83c40c                    ADD ESP,0xc
LAB_00410633:
00410633  bfa0854400                MOV EDI,s_centerx:_004485a0  ; s_centerx:_004485a0, str="centerx:"
00410638  8d742470                  LEA ESI,[ESP + 0x70]
0041063c  b909000000                MOV ECX,0x9
00410641  33d2                      XOR EDX,EDX
00410643  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_centerx:_004485a0, str="centerx:", s_enterx:_004485a0+1, str="enterx:"
00410645  7521                      JNZ LAB_00410668
00410647  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041064b  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041064f  69c078010000              IMUL EAX,EAX,0x178
00410655  8d8c28f4070000            LEA ECX,[EAX + EBP*0x1 + 0x7f4]
0041065c  51                        PUSH ECX
0041065d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410662  52                        PUSH EDX
00410663  ffd3                      CALL EBX
00410665  83c40c                    ADD ESP,0xc
LAB_00410668:
00410668  bf94854400                MOV EDI,s_centery:_00448594  ; s_centery:_00448594, str="centery:"
0041066d  8d742470                  LEA ESI,[ESP + 0x70]
00410671  b909000000                MOV ECX,0x9
00410676  33c0                      XOR EAX,EAX
00410678  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_centery:_00448594, str="centery:", s_entery:_00448594+1, str="entery:"
0041067a  7521                      JNZ LAB_0041069d
0041067c  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410680  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410684  69c978010000              IMUL ECX,ECX,0x178
0041068a  8d9429f8070000            LEA EDX,[ECX + EBP*0x1 + 0x7f8]
00410691  52                        PUSH EDX
00410692  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410697  50                        PUSH EAX
00410698  ffd3                      CALL EBX
0041069a  83c40c                    ADD ESP,0xc
LAB_0041069d:
0041069d  bf8c854400                MOV EDI,DAT_0044858c  ; DAT_0044858c, str="hit_a:"
004106a2  8d742470                  LEA ESI,[ESP + 0x70]
004106a6  b907000000                MOV ECX,0x7
004106ab  33d2                      XOR EDX,EDX
004106ad  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044858c, str="hit_a:", s_it_a:_0044858d, str="it_a:"
004106af  7521                      JNZ LAB_004106d2
004106b1  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004106b5  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004106b9  69c078010000              IMUL EAX,EAX,0x178
004106bf  8d8c28c8070000            LEA ECX,[EAX + EBP*0x1 + 0x7c8]
004106c6  51                        PUSH ECX
004106c7  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004106cc  52                        PUSH EDX
004106cd  ffd3                      CALL EBX
004106cf  83c40c                    ADD ESP,0xc
LAB_004106d2:
004106d2  bf84854400                MOV EDI,DAT_00448584  ; DAT_00448584, str="hit_d:"
004106d7  8d742470                  LEA ESI,[ESP + 0x70]
004106db  b907000000                MOV ECX,0x7
004106e0  33c0                      XOR EAX,EAX
004106e2  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448584, str="hit_d:", s_it_d:_00448585, str="it_d:"
004106e4  7521                      JNZ LAB_00410707
004106e6  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004106ea  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004106ee  69c978010000              IMUL ECX,ECX,0x178
004106f4  8d9429cc070000            LEA EDX,[ECX + EBP*0x1 + 0x7cc]
004106fb  52                        PUSH EDX
004106fc  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410701  50                        PUSH EAX
00410702  ffd3                      CALL EBX
00410704  83c40c                    ADD ESP,0xc
LAB_00410707:
00410707  bf7c854400                MOV EDI,DAT_0044857c  ; DAT_0044857c, str="hit_j:"
0041070c  8d742470                  LEA ESI,[ESP + 0x70]
00410710  b907000000                MOV ECX,0x7
00410715  33d2                      XOR EDX,EDX
00410717  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044857c, str="hit_j:", s_it_j:_0044857d, str="it_j:"
00410719  7521                      JNZ LAB_0041073c
0041071b  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041071f  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410723  69c078010000              IMUL EAX,EAX,0x178
00410729  8d8c28d0070000            LEA ECX,[EAX + EBP*0x1 + 0x7d0]
00410730  51                        PUSH ECX
00410731  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410736  52                        PUSH EDX
00410737  ffd3                      CALL EBX
00410739  83c40c                    ADD ESP,0xc
LAB_0041073c:
0041073c  bf74854400                MOV EDI,DAT_00448574  ; DAT_00448574, str="hit_Fa:"
00410741  8d742470                  LEA ESI,[ESP + 0x70]
00410745  b908000000                MOV ECX,0x8
0041074a  33c0                      XOR EAX,EAX
0041074c  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448574, str="hit_Fa:", s_it_Fa:_00448575, str="it_Fa:"
0041074e  7521                      JNZ LAB_00410771
00410750  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410754  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410758  69c978010000              IMUL ECX,ECX,0x178
0041075e  8d9429d4070000            LEA EDX,[ECX + EBP*0x1 + 0x7d4]
00410765  52                        PUSH EDX
00410766  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041076b  50                        PUSH EAX
0041076c  ffd3                      CALL EBX
0041076e  83c40c                    ADD ESP,0xc
LAB_00410771:
00410771  bf6c854400                MOV EDI,DAT_0044856c  ; DAT_0044856c, str="hit_Ua:"
00410776  8d742470                  LEA ESI,[ESP + 0x70]
0041077a  b908000000                MOV ECX,0x8
0041077f  33d2                      XOR EDX,EDX
00410781  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044856c, str="hit_Ua:", s_it_Ua:_0044856d, str="it_Ua:"
00410783  7521                      JNZ LAB_004107a6
00410785  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410789  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041078d  69c078010000              IMUL EAX,EAX,0x178
00410793  8d8c28d8070000            LEA ECX,[EAX + EBP*0x1 + 0x7d8]
0041079a  51                        PUSH ECX
0041079b  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004107a0  52                        PUSH EDX
004107a1  ffd3                      CALL EBX
004107a3  83c40c                    ADD ESP,0xc
LAB_004107a6:
004107a6  bf64854400                MOV EDI,DAT_00448564  ; DAT_00448564, str="hit_Da:"
004107ab  8d742470                  LEA ESI,[ESP + 0x70]
004107af  b908000000                MOV ECX,0x8
004107b4  33c0                      XOR EAX,EAX
004107b6  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448564, str="hit_Da:", s_it_Da:_00448565, str="it_Da:"
004107b8  7521                      JNZ LAB_004107db
004107ba  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004107be  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004107c2  69c978010000              IMUL ECX,ECX,0x178
004107c8  8d9429dc070000            LEA EDX,[ECX + EBP*0x1 + 0x7dc]
004107cf  52                        PUSH EDX
004107d0  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004107d5  50                        PUSH EAX
004107d6  ffd3                      CALL EBX
004107d8  83c40c                    ADD ESP,0xc
LAB_004107db:
004107db  bf5c854400                MOV EDI,DAT_0044855c  ; DAT_0044855c, str="hit_Fj:"
004107e0  8d742470                  LEA ESI,[ESP + 0x70]
004107e4  b908000000                MOV ECX,0x8
004107e9  33d2                      XOR EDX,EDX
004107eb  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044855c, str="hit_Fj:", s_it_Fj:_0044855d, str="it_Fj:"
004107ed  7521                      JNZ LAB_00410810
004107ef  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004107f3  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004107f7  69c078010000              IMUL EAX,EAX,0x178
004107fd  8d8c28e0070000            LEA ECX,[EAX + EBP*0x1 + 0x7e0]
00410804  51                        PUSH ECX
00410805  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041080a  52                        PUSH EDX
0041080b  ffd3                      CALL EBX
0041080d  83c40c                    ADD ESP,0xc
LAB_00410810:
00410810  bf54854400                MOV EDI,DAT_00448554  ; DAT_00448554, str="hit_Uj:"
00410815  8d742470                  LEA ESI,[ESP + 0x70]
00410819  b908000000                MOV ECX,0x8
0041081e  33c0                      XOR EAX,EAX
00410820  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448554, str="hit_Uj:", s_it_Uj:_00448555, str="it_Uj:"
00410822  7521                      JNZ LAB_00410845
00410824  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410828  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041082c  69c978010000              IMUL ECX,ECX,0x178
00410832  8d9429e4070000            LEA EDX,[ECX + EBP*0x1 + 0x7e4]
00410839  52                        PUSH EDX
0041083a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041083f  50                        PUSH EAX
00410840  ffd3                      CALL EBX
00410842  83c40c                    ADD ESP,0xc
LAB_00410845:
00410845  bf4c854400                MOV EDI,DAT_0044854c  ; DAT_0044854c, str="hit_Dj:"
0041084a  8d742470                  LEA ESI,[ESP + 0x70]
0041084e  b908000000                MOV ECX,0x8
00410853  33d2                      XOR EDX,EDX
00410855  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044854c, str="hit_Dj:", s_it_Dj:_0044854d, str="it_Dj:"
00410857  7521                      JNZ LAB_0041087a
00410859  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041085d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410861  69c078010000              IMUL EAX,EAX,0x178
00410867  8d8c28e8070000            LEA ECX,[EAX + EBP*0x1 + 0x7e8]
0041086e  51                        PUSH ECX
0041086f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410874  52                        PUSH EDX
00410875  ffd3                      CALL EBX
00410877  83c40c                    ADD ESP,0xc
LAB_0041087a:
0041087a  bf44854400                MOV EDI,DAT_00448544  ; DAT_00448544, str="hit_ja:"
0041087f  8d742470                  LEA ESI,[ESP + 0x70]
00410883  b908000000                MOV ECX,0x8
00410888  33c0                      XOR EAX,EAX
0041088a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448544, str="hit_ja:", s_it_ja:_00448545, str="it_ja:"
0041088c  7521                      JNZ LAB_004108af
0041088e  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410892  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410896  69c978010000              IMUL ECX,ECX,0x178
0041089c  8d9429ec070000            LEA EDX,[ECX + EBP*0x1 + 0x7ec]
004108a3  52                        PUSH EDX
004108a4  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004108a9  50                        PUSH EAX
004108aa  ffd3                      CALL EBX
004108ac  83c40c                    ADD ESP,0xc
LAB_004108af:
004108af  bf40854400                MOV EDI,DAT_00448540  ; DAT_00448540, str="mp:"
004108b4  8d742470                  LEA ESI,[ESP + 0x70]
004108b8  b904000000                MOV ECX,0x4
004108bd  33d2                      XOR EDX,EDX
004108bf  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448540, str="mp:", DAT_00448541, str="p:"
004108c1  7521                      JNZ LAB_004108e4
004108c3  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004108c7  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004108cb  69c078010000              IMUL EAX,EAX,0x178
004108d1  8d8c28f0070000            LEA ECX,[EAX + EBP*0x1 + 0x7f0]
004108d8  51                        PUSH ECX
004108d9  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004108de  52                        PUSH EDX
004108df  ffd3                      CALL EBX
004108e1  83c40c                    ADD ESP,0xc
LAB_004108e4:
004108e4  bf38854400                MOV EDI,s_sound:_00448538  ; s_sound:_00448538, str="sound:"
004108e9  8d742470                  LEA ESI,[ESP + 0x70]
004108ed  b907000000                MOV ECX,0x7
004108f2  33c0                      XOR EAX,EAX
004108f4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_sound:_00448538, str="sound:", s_ound:_00448538+1, str="ound:"
004108f6  0f85a3010000              JNZ LAB_00410a9f
004108fc  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410900  8d8c2494020000            LEA ECX,[ESP + 0x294]
00410907  51                        PUSH ECX
00410908  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0041090d  52                        PUSH EDX
0041090e  ffd3                      CALL EBX
00410910  8d8424a0020000            LEA EAX,[ESP + 0x2a0]
00410917  83c40c                    ADD ESP,0xc
0041091a  8d5001                    LEA EDX,[EAX + 0x1]
0041091d  8d4900                    LEA ECX,[ECX]
LAB_00410920:
00410920  8a08                      MOV CL,byte ptr [EAX]
00410922  83c001                    ADD EAX,0x1
00410925  84c9                      TEST CL,CL
00410927  75f7                      JNZ LAB_00410920
00410929  2bc2                      SUB EAX,EDX
0041092b  83c001                    ADD EAX,0x1
0041092e  50                        PUSH EAX
0041092f  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
00410935  8b4c241c                  MOV ECX,dword ptr [ESP + 0x1c]
00410939  69c978010000              IMUL ECX,ECX,0x178
0041093f  89842914090000            MOV dword ptr [ECX + EBP*0x1 + 0x914],EAX
00410946  8b54241c                  MOV EDX,dword ptr [ESP + 0x1c]
0041094a  83c404                    ADD ESP,0x4
0041094d  69d278010000              IMUL EDX,EDX,0x178
00410953  8b942a14090000            MOV EDX,dword ptr [EDX + EBP*0x1 + 0x914]
0041095a  8d8c2494020000            LEA ECX,[ESP + 0x294]
LAB_00410961:
00410961  8a01                      MOV AL,byte ptr [ECX]
00410963  8802                      MOV byte ptr [EDX],AL
00410965  83c101                    ADD ECX,0x1
00410968  83c201                    ADD EDX,0x1
0041096b  84c0                      TEST AL,AL
0041096d  75f2                      JNZ LAB_00410961
0041096f  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410973  69c078010000              IMUL EAX,EAX,0x178
00410979  33ff                      XOR EDI,EDI
0041097b  c7842818090000ffffffff    MOV dword ptr [EAX + EBP*0x1 + 0x918],0xffffffff
00410986  393d38844500              CMP dword ptr [DAT_00458438],EDI  ; DAT_00458438
0041098c  7e6b                      JLE LAB_004109f9
0041098e  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410992  69c978010000              IMUL ECX,ECX,0x178
00410998  8b942914090000            MOV EDX,dword ptr [ECX + EBP*0x1 + 0x914]
0041099f  8d0429                    LEA EAX,[ECX + EBP*0x1]
004109a2  8954241c                  MOV dword ptr [ESP + 0x1c],EDX
004109a6  89442420                  MOV dword ptr [ESP + 0x20],EAX
004109aa  ba38564500                MOV EDX,DAT_00455638  ; DAT_00455638
004109af  90                        NOP
LAB_004109b0:
004109b0  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
004109b4  8bf2                      MOV ESI,EDX
LAB_004109b6:
004109b6  8a08                      MOV CL,byte ptr [EAX]
004109b8  3a0e                      CMP CL,byte ptr [ESI]  ; DAT_00455638, DAT_0045564c, DAT_0045564e
004109ba  751a                      JNZ LAB_004109d6
004109bc  84c9                      TEST CL,CL
004109be  7412                      JZ LAB_004109d2
004109c0  8a4801                    MOV CL,byte ptr [EAX + 0x1]
004109c3  3a4e01                    CMP CL,byte ptr [ESI + 0x1]  ; DAT_00455639, DAT_0045564d
004109c6  750e                      JNZ LAB_004109d6
004109c8  83c002                    ADD EAX,0x2
004109cb  83c602                    ADD ESI,0x2
004109ce  84c9                      TEST CL,CL
004109d0  75e4                      JNZ LAB_004109b6
LAB_004109d2:
004109d2  33c0                      XOR EAX,EAX
004109d4  eb05                      JMP LAB_004109db
LAB_004109d6:
004109d6  1bc0                      SBB EAX,EAX
004109d8  83d8ff                    SBB EAX,-0x1
LAB_004109db:
004109db  85c0                      TEST EAX,EAX
004109dd  7410                      JZ LAB_004109ef
004109df  83c701                    ADD EDI,0x1
004109e2  83c214                    ADD EDX,0x14
004109e5  3b3d38844500              CMP EDI,dword ptr [DAT_00458438]  ; DAT_00458438
004109eb  7cc3                      JL LAB_004109b0
004109ed  eb0a                      JMP LAB_004109f9
LAB_004109ef:
004109ef  8b442420                  MOV EAX,dword ptr [ESP + 0x20]
004109f3  89b818090000              MOV dword ptr [EAX + 0x918],EDI
LAB_004109f9:
004109f9  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004109fd  69c978010000              IMUL ECX,ECX,0x178
00410a03  83bc2918090000ff          CMP dword ptr [ECX + EBP*0x1 + 0x918],-0x1
00410a0b  8d842918090000            LEA EAX,[ECX + EBP*0x1 + 0x918]
00410a12  0f8587000000              JNZ LAB_00410a9f
00410a18  8b1538844500              MOV EDX,dword ptr [DAT_00458438]  ; DAT_00458438
00410a1e  8910                      MOV dword ptr [EAX],EDX
00410a20  833dccee440000            CMP dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
00410a27  743e                      JZ LAB_00410a67
00410a29  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410a2d  69c078010000              IMUL EAX,EAX,0x178
00410a33  8b8c2814090000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x914]
00410a3a  51                        PUSH ECX
00410a3b  8b0d38844500              MOV ECX,dword ptr [DAT_00458438]  ; DAT_00458438
00410a41  8d0c8d48294500            LEA ECX,[ECX*0x4 + DAT_00452948]  ; DAT_00452948
00410a48  e8930affff                CALL FUN_004014e0  ; FUN_004014e0
00410a4d  8b1538844500              MOV EDX,dword ptr [DAT_00458438]  ; DAT_00458438
00410a53  8b049548294500            MOV EAX,dword ptr [EDX*0x4 + DAT_00452948]  ; DAT_00452948
00410a5a  8b08                      MOV ECX,dword ptr [EAX]
00410a5c  8b513c                    MOV EDX,dword ptr [ECX + 0x3c]
00410a5f  68f0d8ffff                PUSH 0xffffd8f0
00410a64  50                        PUSH EAX
00410a65  ffd2                      CALL EDX
LAB_00410a67:
00410a67  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410a6b  8b3538844500              MOV ESI,dword ptr [DAT_00458438]  ; DAT_00458438
00410a71  69c078010000              IMUL EAX,EAX,0x178
00410a77  8b8c2814090000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x914]
00410a7e  8d14b6                    LEA EDX,[ESI + ESI*0x4]
00410a81  8d149538564500            LEA EDX,[EDX*0x4 + DAT_00455638]  ; DAT_00455638
LAB_00410a88:
00410a88  8a01                      MOV AL,byte ptr [ECX]
00410a8a  8802                      MOV byte ptr [EDX],AL  ; DAT_00455638, DAT_00455639
00410a8c  83c101                    ADD ECX,0x1
00410a8f  83c201                    ADD EDX,0x1
00410a92  84c0                      TEST AL,AL
00410a94  75f2                      JNZ LAB_00410a88
00410a96  83c601                    ADD ESI,0x1
00410a99  893538844500              MOV dword ptr [DAT_00458438],ESI  ; DAT_00458438
LAB_00410a9f:
00410a9f  bf30854400                MOV EDI,s_opoint:_00448530  ; s_opoint:_00448530, str="opoint:"
00410aa4  8d742470                  LEA ESI,[ESP + 0x70]
00410aa8  b908000000                MOV ECX,0x8
00410aad  33d2                      XOR EDX,EDX
00410aaf  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_opoint:_00448530, str="opoint:", s_point:_00448530+1, str="point:"
00410ab1  0f850d020000              JNZ LAB_00410cc4
00410ab7  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00410abb  8d442470                  LEA EAX,[ESP + 0x70]
00410abf  50                        PUSH EAX
00410ac0  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00410ac5  51                        PUSH ECX
00410ac6  ffd3                      CALL EBX
00410ac8  83c40c                    ADD ESP,0xc
00410acb  bf24854400                MOV EDI,s_opoint_end:_00448524  ; s_opoint_end:_00448524, str="opoint_end:"
00410ad0  8d742470                  LEA ESI,[ESP + 0x70]
00410ad4  b90c000000                MOV ECX,0xc
00410ad9  33d2                      XOR EDX,EDX
00410adb  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_opoint_end:_00448524, str="opoint_end:", s_point_end:_00448524+1, str="point_end:"
00410add  0f84e1010000              JZ LAB_00410cc4
00410ae3  eb0b                      JMP LAB_00410af0
LAB_00410af0:
00410af0  bf1c854400                MOV EDI,s_kind:_0044851c  ; s_kind:_0044851c, str="kind:"
00410af5  8d742470                  LEA ESI,[ESP + 0x70]
00410af9  b906000000                MOV ECX,0x6
00410afe  33c0                      XOR EAX,EAX
00410b00  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_kind:_0044851c, str="kind:", s_ind:_0044851c+1, str="ind:"
00410b02  7521                      JNZ LAB_00410b25
00410b04  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410b08  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410b0c  69c978010000              IMUL ECX,ECX,0x178
00410b12  8d9429fc070000            LEA EDX,[ECX + EBP*0x1 + 0x7fc]
00410b19  52                        PUSH EDX
00410b1a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410b1f  50                        PUSH EAX
00410b20  ffd3                      CALL EBX
00410b22  83c40c                    ADD ESP,0xc
LAB_00410b25:
00410b25  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
00410b2a  8d742470                  LEA ESI,[ESP + 0x70]
00410b2e  b903000000                MOV ECX,0x3
00410b33  33d2                      XOR EDX,EDX
00410b35  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
00410b37  7521                      JNZ LAB_00410b5a
00410b39  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410b3d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410b41  69c078010000              IMUL EAX,EAX,0x178
00410b47  8d8c2800080000            LEA ECX,[EAX + EBP*0x1 + 0x800]
00410b4e  51                        PUSH ECX
00410b4f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410b54  52                        PUSH EDX
00410b55  ffd3                      CALL EBX
00410b57  83c40c                    ADD ESP,0xc
LAB_00410b5a:
00410b5a  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
00410b5f  8d742470                  LEA ESI,[ESP + 0x70]
00410b63  b903000000                MOV ECX,0x3
00410b68  33c0                      XOR EAX,EAX
00410b6a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
00410b6c  7521                      JNZ LAB_00410b8f
00410b6e  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410b72  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410b76  69c978010000              IMUL ECX,ECX,0x178
00410b7c  8d942904080000            LEA EDX,[ECX + EBP*0x1 + 0x804]
00410b83  52                        PUSH EDX
00410b84  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410b89  50                        PUSH EAX
00410b8a  ffd3                      CALL EBX
00410b8c  83c40c                    ADD ESP,0xc
LAB_00410b8f:
00410b8f  bf14854400                MOV EDI,s_action:_00448514  ; s_action:_00448514, str="action:"
00410b94  8d742470                  LEA ESI,[ESP + 0x70]
00410b98  b908000000                MOV ECX,0x8
00410b9d  33d2                      XOR EDX,EDX
00410b9f  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_action:_00448514, str="action:", s_ction:_00448514+1, str="ction:"
00410ba1  7521                      JNZ LAB_00410bc4
00410ba3  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410ba7  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410bab  69c078010000              IMUL EAX,EAX,0x178
00410bb1  8d8c2808080000            LEA ECX,[EAX + EBP*0x1 + 0x808]
00410bb8  51                        PUSH ECX
00410bb9  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410bbe  52                        PUSH EDX
00410bbf  ffd3                      CALL EBX
00410bc1  83c40c                    ADD ESP,0xc
LAB_00410bc4:
00410bc4  bf38864400                MOV EDI,DAT_00448638  ; DAT_00448638, str="dvx:"
00410bc9  8d742470                  LEA ESI,[ESP + 0x70]
00410bcd  b905000000                MOV ECX,0x5
00410bd2  33c0                      XOR EAX,EAX
00410bd4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448638, str="dvx:", DAT_00448639, str="vx:"
00410bd6  7521                      JNZ LAB_00410bf9
00410bd8  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410bdc  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410be0  69c978010000              IMUL ECX,ECX,0x178
00410be6  8d94290c080000            LEA EDX,[ECX + EBP*0x1 + 0x80c]
00410bed  52                        PUSH EDX
00410bee  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410bf3  50                        PUSH EAX
00410bf4  ffd3                      CALL EBX
00410bf6  83c40c                    ADD ESP,0xc
LAB_00410bf9:
00410bf9  bf30864400                MOV EDI,DAT_00448630  ; DAT_00448630, str="dvy:"
00410bfe  8d742470                  LEA ESI,[ESP + 0x70]
00410c02  b905000000                MOV ECX,0x5
00410c07  33d2                      XOR EDX,EDX
00410c09  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448630, str="dvy:", DAT_00448631, str="vy:"
00410c0b  7521                      JNZ LAB_00410c2e
00410c0d  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410c11  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410c15  69c078010000              IMUL EAX,EAX,0x178
00410c1b  8d8c2810080000            LEA ECX,[EAX + EBP*0x1 + 0x810]
00410c22  51                        PUSH ECX
00410c23  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410c28  52                        PUSH EDX
00410c29  ffd3                      CALL EBX
00410c2b  83c40c                    ADD ESP,0xc
LAB_00410c2e:
00410c2e  bf0c854400                MOV EDI,DAT_0044850c  ; DAT_0044850c, str="oid:"
00410c33  8d742470                  LEA ESI,[ESP + 0x70]
00410c37  b905000000                MOV ECX,0x5
00410c3c  33c0                      XOR EAX,EAX
00410c3e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044850c, str="oid:", DAT_0044850d, str="id:"
00410c40  7521                      JNZ LAB_00410c63
00410c42  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410c46  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410c4a  69c978010000              IMUL ECX,ECX,0x178
00410c50  8d942914080000            LEA EDX,[ECX + EBP*0x1 + 0x814]
00410c57  52                        PUSH EDX
00410c58  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410c5d  50                        PUSH EAX
00410c5e  ffd3                      CALL EBX
00410c60  83c40c                    ADD ESP,0xc
LAB_00410c63:
00410c63  bf04854400                MOV EDI,s_facing:_00448504  ; s_facing:_00448504, str="facing:"
00410c68  8d742470                  LEA ESI,[ESP + 0x70]
00410c6c  b908000000                MOV ECX,0x8
00410c71  33d2                      XOR EDX,EDX
00410c73  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_facing:_00448504, str="facing:", s_acing:_00448504+1, str="acing:"
00410c75  7521                      JNZ LAB_00410c98
00410c77  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410c7b  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410c7f  69c078010000              IMUL EAX,EAX,0x178
00410c85  8d8c2818080000            LEA ECX,[EAX + EBP*0x1 + 0x818]
00410c8c  51                        PUSH ECX
00410c8d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410c92  52                        PUSH EDX
00410c93  ffd3                      CALL EBX
00410c95  83c40c                    ADD ESP,0xc
LAB_00410c98:
00410c98  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00410c9c  8d442470                  LEA EAX,[ESP + 0x70]
00410ca0  50                        PUSH EAX
00410ca1  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00410ca6  51                        PUSH ECX
00410ca7  ffd3                      CALL EBX
00410ca9  83c40c                    ADD ESP,0xc
00410cac  bf24854400                MOV EDI,s_opoint_end:_00448524  ; s_opoint_end:_00448524, str="opoint_end:"
00410cb1  8d742470                  LEA ESI,[ESP + 0x70]
00410cb5  b90c000000                MOV ECX,0xc
00410cba  33d2                      XOR EDX,EDX
00410cbc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_opoint_end:_00448524, str="opoint_end:", s_point_end:_00448524+1, str="point_end:"
00410cbe  0f852cfeffff              JNZ LAB_00410af0
LAB_00410cc4:
00410cc4  bffc844400                MOV EDI,s_bpoint:_004484fc  ; s_bpoint:_004484fc, str="bpoint:"
00410cc9  8d742470                  LEA ESI,[ESP + 0x70]
00410ccd  b908000000                MOV ECX,0x8
00410cd2  33c0                      XOR EAX,EAX
00410cd4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_bpoint:_004484fc, str="bpoint:", s_point:_004484fc+1, str="point:"
00410cd6  0f85ca000000              JNZ LAB_00410da6
00410cdc  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410ce0  8d4c2470                  LEA ECX,[ESP + 0x70]
00410ce4  51                        PUSH ECX
00410ce5  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00410cea  52                        PUSH EDX
00410ceb  ffd3                      CALL EBX
00410ced  83c40c                    ADD ESP,0xc
00410cf0  bff0844400                MOV EDI,s_bpoint_end:_004484f0  ; s_bpoint_end:_004484f0, str="bpoint_end:"
00410cf5  8d742470                  LEA ESI,[ESP + 0x70]
00410cf9  b90c000000                MOV ECX,0xc
00410cfe  33c0                      XOR EAX,EAX
00410d00  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_bpoint_end:_004484f0, str="bpoint_end:", s_point_end:_004484f0+1, str="point_end:"
00410d02  0f849e000000              JZ LAB_00410da6
00410d08  eb06                      JMP LAB_00410d10
LAB_00410d10:
00410d10  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
00410d15  8d742470                  LEA ESI,[ESP + 0x70]
00410d19  b903000000                MOV ECX,0x3
00410d1e  33d2                      XOR EDX,EDX
00410d20  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
00410d22  7521                      JNZ LAB_00410d45
00410d24  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410d28  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410d2c  69c078010000              IMUL EAX,EAX,0x178
00410d32  8d8c2824080000            LEA ECX,[EAX + EBP*0x1 + 0x824]
00410d39  51                        PUSH ECX
00410d3a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410d3f  52                        PUSH EDX
00410d40  ffd3                      CALL EBX
00410d42  83c40c                    ADD ESP,0xc
LAB_00410d45:
00410d45  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
00410d4a  8d742470                  LEA ESI,[ESP + 0x70]
00410d4e  b903000000                MOV ECX,0x3
00410d53  33c0                      XOR EAX,EAX
00410d55  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
00410d57  7521                      JNZ LAB_00410d7a
00410d59  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410d5d  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410d61  69c978010000              IMUL ECX,ECX,0x178
00410d67  8d942928080000            LEA EDX,[ECX + EBP*0x1 + 0x828]
00410d6e  52                        PUSH EDX
00410d6f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410d74  50                        PUSH EAX
00410d75  ffd3                      CALL EBX
00410d77  83c40c                    ADD ESP,0xc
LAB_00410d7a:
00410d7a  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410d7e  8d4c2470                  LEA ECX,[ESP + 0x70]
00410d82  51                        PUSH ECX
00410d83  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00410d88  52                        PUSH EDX
00410d89  ffd3                      CALL EBX
00410d8b  83c40c                    ADD ESP,0xc
00410d8e  bff0844400                MOV EDI,s_bpoint_end:_004484f0  ; s_bpoint_end:_004484f0, str="bpoint_end:"
00410d93  8d742470                  LEA ESI,[ESP + 0x70]
00410d97  b90c000000                MOV ECX,0xc
00410d9c  33c0                      XOR EAX,EAX
00410d9e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_bpoint_end:_004484f0, str="bpoint_end:", s_point_end:_004484f0+1, str="point_end:"
00410da0  0f856affffff              JNZ LAB_00410d10
LAB_00410da6:
00410da6  bfe8844400                MOV EDI,s_cpoint:_004484e8  ; s_cpoint:_004484e8, str="cpoint:"
00410dab  8d742470                  LEA ESI,[ESP + 0x70]
00410daf  b908000000                MOV ECX,0x8
00410db4  33d2                      XOR EDX,EDX
00410db6  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_cpoint:_004484e8, str="cpoint:", s_point:_004484e8+1, str="point:"
00410db8  0f854d040000              JNZ LAB_0041120b
00410dbe  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00410dc2  8d442470                  LEA EAX,[ESP + 0x70]
00410dc6  50                        PUSH EAX
00410dc7  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00410dcc  51                        PUSH ECX
00410dcd  ffd3                      CALL EBX
00410dcf  83c40c                    ADD ESP,0xc
00410dd2  bfdc844400                MOV EDI,s_cpoint_end:_004484dc  ; s_cpoint_end:_004484dc, str="cpoint_end:"
00410dd7  8d742470                  LEA ESI,[ESP + 0x70]
00410ddb  b90c000000                MOV ECX,0xc
00410de0  33d2                      XOR EDX,EDX
00410de2  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_cpoint_end:_004484dc, str="cpoint_end:", s_point_end:_004484dc+1, str="point_end:"
00410de4  0f8421040000              JZ LAB_0041120b
00410dea  8d9b00000000              LEA EBX,[EBX]
LAB_00410df0:
00410df0  bf1c854400                MOV EDI,s_kind:_0044851c  ; s_kind:_0044851c, str="kind:"
00410df5  8d742470                  LEA ESI,[ESP + 0x70]
00410df9  b906000000                MOV ECX,0x6
00410dfe  33c0                      XOR EAX,EAX
00410e00  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_kind:_0044851c, str="kind:", s_ind:_0044851c+1, str="ind:"
00410e02  7521                      JNZ LAB_00410e25
00410e04  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410e08  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410e0c  69c978010000              IMUL ECX,ECX,0x178
00410e12  8d94292c080000            LEA EDX,[ECX + EBP*0x1 + 0x82c]
00410e19  52                        PUSH EDX
00410e1a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410e1f  50                        PUSH EAX
00410e20  ffd3                      CALL EBX
00410e22  83c40c                    ADD ESP,0xc
LAB_00410e25:
00410e25  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
00410e2a  8d742470                  LEA ESI,[ESP + 0x70]
00410e2e  b903000000                MOV ECX,0x3
00410e33  33d2                      XOR EDX,EDX
00410e35  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
00410e37  7521                      JNZ LAB_00410e5a
00410e39  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410e3d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410e41  69c078010000              IMUL EAX,EAX,0x178
00410e47  8d8c2830080000            LEA ECX,[EAX + EBP*0x1 + 0x830]
00410e4e  51                        PUSH ECX
00410e4f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410e54  52                        PUSH EDX
00410e55  ffd3                      CALL EBX
00410e57  83c40c                    ADD ESP,0xc
LAB_00410e5a:
00410e5a  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
00410e5f  8d742470                  LEA ESI,[ESP + 0x70]
00410e63  b903000000                MOV ECX,0x3
00410e68  33c0                      XOR EAX,EAX
00410e6a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
00410e6c  7521                      JNZ LAB_00410e8f
00410e6e  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410e72  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410e76  69c978010000              IMUL ECX,ECX,0x178
00410e7c  8d942934080000            LEA EDX,[ECX + EBP*0x1 + 0x834]
00410e83  52                        PUSH EDX
00410e84  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410e89  50                        PUSH EAX
00410e8a  ffd3                      CALL EBX
00410e8c  83c40c                    ADD ESP,0xc
LAB_00410e8f:
00410e8f  bff8854400                MOV EDI,s_injury:_004485f8  ; s_injury:_004485f8, str="injury:"
00410e94  8d742470                  LEA ESI,[ESP + 0x70]
00410e98  b908000000                MOV ECX,0x8
00410e9d  33d2                      XOR EDX,EDX
00410e9f  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_injury:_004485f8, str="injury:", s_njury:_004485f8+1, str="njury:"
00410ea1  7521                      JNZ LAB_00410ec4
00410ea3  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410ea7  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410eab  69c078010000              IMUL EAX,EAX,0x178
00410eb1  8d8c2838080000            LEA ECX,[EAX + EBP*0x1 + 0x838]
00410eb8  51                        PUSH ECX
00410eb9  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410ebe  52                        PUSH EDX
00410ebf  ffd3                      CALL EBX
00410ec1  83c40c                    ADD ESP,0xc
LAB_00410ec4:
00410ec4  bfd4844400                MOV EDI,s_cover:_004484d4  ; s_cover:_004484d4, str="cover:"
00410ec9  8d742470                  LEA ESI,[ESP + 0x70]
00410ecd  b907000000                MOV ECX,0x7
00410ed2  33c0                      XOR EAX,EAX
00410ed4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_cover:_004484d4, str="cover:", s_over:_004484d4+1, str="over:"
00410ed6  7521                      JNZ LAB_00410ef9
00410ed8  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410edc  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410ee0  69c978010000              IMUL ECX,ECX,0x178
00410ee6  8d94293c080000            LEA EDX,[ECX + EBP*0x1 + 0x83c]
00410eed  52                        PUSH EDX
00410eee  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410ef3  50                        PUSH EAX
00410ef4  ffd3                      CALL EBX
00410ef6  83c40c                    ADD ESP,0xc
LAB_00410ef9:
00410ef9  bfc8844400                MOV EDI,s_vaction:_004484c8  ; s_vaction:_004484c8, str="vaction:"
00410efe  8d742470                  LEA ESI,[ESP + 0x70]
00410f02  b909000000                MOV ECX,0x9
00410f07  33d2                      XOR EDX,EDX
00410f09  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_vaction:_004484c8, str="vaction:", s_action:_004484c8+1, str="action:"
00410f0b  7521                      JNZ LAB_00410f2e
00410f0d  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410f11  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410f15  69c078010000              IMUL EAX,EAX,0x178
00410f1b  8d8c2840080000            LEA ECX,[EAX + EBP*0x1 + 0x840]
00410f22  51                        PUSH ECX
00410f23  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410f28  52                        PUSH EDX
00410f29  ffd3                      CALL EBX
00410f2b  83c40c                    ADD ESP,0xc
LAB_00410f2e:
00410f2e  bfbc844400                MOV EDI,s_aaction:_004484bc  ; s_aaction:_004484bc, str="aaction:"
00410f33  8d742470                  LEA ESI,[ESP + 0x70]
00410f37  b909000000                MOV ECX,0x9
00410f3c  33c0                      XOR EAX,EAX
00410f3e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_aaction:_004484bc, str="aaction:", s_action:_004484bc+1, str="action:"
00410f40  7521                      JNZ LAB_00410f63
00410f42  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410f46  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410f4a  69c978010000              IMUL ECX,ECX,0x178
00410f50  8d942944080000            LEA EDX,[ECX + EBP*0x1 + 0x844]
00410f57  52                        PUSH EDX
00410f58  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410f5d  50                        PUSH EAX
00410f5e  ffd3                      CALL EBX
00410f60  83c40c                    ADD ESP,0xc
LAB_00410f63:
00410f63  bfb0844400                MOV EDI,s_jaction:_004484b0  ; s_jaction:_004484b0, str="jaction:"
00410f68  8d742470                  LEA ESI,[ESP + 0x70]
00410f6c  b909000000                MOV ECX,0x9
00410f71  33d2                      XOR EDX,EDX
00410f73  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_jaction:_004484b0, str="jaction:", s_action:_004484b0+1, str="action:"
00410f75  7521                      JNZ LAB_00410f98
00410f77  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410f7b  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410f7f  69c078010000              IMUL EAX,EAX,0x178
00410f85  8d8c2848080000            LEA ECX,[EAX + EBP*0x1 + 0x848]
00410f8c  51                        PUSH ECX
00410f8d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410f92  52                        PUSH EDX
00410f93  ffd3                      CALL EBX
00410f95  83c40c                    ADD ESP,0xc
LAB_00410f98:
00410f98  bfa4844400                MOV EDI,s_taction:_004484a4  ; s_taction:_004484a4, str="taction:"
00410f9d  8d742470                  LEA ESI,[ESP + 0x70]
00410fa1  b909000000                MOV ECX,0x9
00410fa6  33c0                      XOR EAX,EAX
00410fa8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_taction:_004484a4, str="taction:", s_action:_004484a4+1, str="action:"
00410faa  7521                      JNZ LAB_00410fcd
00410fac  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00410fb0  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00410fb4  69c978010000              IMUL ECX,ECX,0x178
00410fba  8d942964080000            LEA EDX,[ECX + EBP*0x1 + 0x864]
00410fc1  52                        PUSH EDX
00410fc2  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410fc7  50                        PUSH EAX
00410fc8  ffd3                      CALL EBX
00410fca  83c40c                    ADD ESP,0xc
LAB_00410fcd:
00410fcd  bf98844400                MOV EDI,s_daction:_00448498  ; s_daction:_00448498, str="daction:"
00410fd2  8d742470                  LEA ESI,[ESP + 0x70]
00410fd6  b909000000                MOV ECX,0x9
00410fdb  33d2                      XOR EDX,EDX
00410fdd  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_daction:_00448498, str="daction:", s_action:_00448498+1, str="action:"
00410fdf  7521                      JNZ LAB_00411002
00410fe1  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00410fe5  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00410fe9  69c078010000              IMUL EAX,EAX,0x178
00410fef  8d8c284c080000            LEA ECX,[EAX + EBP*0x1 + 0x84c]
00410ff6  51                        PUSH ECX
00410ff7  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00410ffc  52                        PUSH EDX
00410ffd  ffd3                      CALL EBX
00410fff  83c40c                    ADD ESP,0xc
LAB_00411002:
00411002  bf8c844400                MOV EDI,DAT_0044848c  ; DAT_0044848c, str="throwvx:"
00411007  8d742470                  LEA ESI,[ESP + 0x70]
0041100b  b909000000                MOV ECX,0x9
00411010  33c0                      XOR EAX,EAX
00411012  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044848c, str="throwvx:", s_hrowvx:_0044848d, str="hrowvx:"
00411014  7521                      JNZ LAB_00411037
00411016  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
0041101a  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041101e  69c978010000              IMUL ECX,ECX,0x178
00411024  8d942950080000            LEA EDX,[ECX + EBP*0x1 + 0x850]
0041102b  52                        PUSH EDX
0041102c  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411031  50                        PUSH EAX
00411032  ffd3                      CALL EBX
00411034  83c40c                    ADD ESP,0xc
LAB_00411037:
00411037  bf80844400                MOV EDI,DAT_00448480  ; DAT_00448480, str="throwvy:"
0041103c  8d742470                  LEA ESI,[ESP + 0x70]
00411040  b909000000                MOV ECX,0x9
00411045  33d2                      XOR EDX,EDX
00411047  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448480, str="throwvy:", s_hrowvy:_00448481, str="hrowvy:"
00411049  7521                      JNZ LAB_0041106c
0041104b  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041104f  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411053  69c078010000              IMUL EAX,EAX,0x178
00411059  8d8c2854080000            LEA ECX,[EAX + EBP*0x1 + 0x854]
00411060  51                        PUSH ECX
00411061  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411066  52                        PUSH EDX
00411067  ffd3                      CALL EBX
00411069  83c40c                    ADD ESP,0xc
LAB_0041106c:
0041106c  bf74844400                MOV EDI,DAT_00448474  ; DAT_00448474, str="throwvz:"
00411071  8d742470                  LEA ESI,[ESP + 0x70]
00411075  b909000000                MOV ECX,0x9
0041107a  33c0                      XOR EAX,EAX
0041107c  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448474, str="throwvz:", s_hrowvz:_00448475, str="hrowvz:"
0041107e  7521                      JNZ LAB_004110a1
00411080  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411084  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00411088  69c978010000              IMUL ECX,ECX,0x178
0041108e  8d94296c080000            LEA EDX,[ECX + EBP*0x1 + 0x86c]
00411095  52                        PUSH EDX
00411096  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041109b  50                        PUSH EAX
0041109c  ffd3                      CALL EBX
0041109e  83c40c                    ADD ESP,0xc
LAB_004110a1:
004110a1  bf68844400                MOV EDI,s_hurtable:_00448468  ; s_hurtable:_00448468, str="hurtable:"
004110a6  8d742470                  LEA ESI,[ESP + 0x70]
004110aa  b90a000000                MOV ECX,0xa
004110af  33d2                      XOR EDX,EDX
004110b1  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_hurtable:_00448468, str="hurtable:", s_urtable:_00448468+1, str="urtable:"
004110b3  7521                      JNZ LAB_004110d6
004110b5  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004110b9  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004110bd  69c078010000              IMUL EAX,EAX,0x178
004110c3  8d8c2858080000            LEA ECX,[EAX + EBP*0x1 + 0x858]
004110ca  51                        PUSH ECX
004110cb  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004110d0  52                        PUSH EDX
004110d1  ffd3                      CALL EBX
004110d3  83c40c                    ADD ESP,0xc
LAB_004110d6:
004110d6  bf58844400                MOV EDI,s_throwinjury:_00448458  ; s_throwinjury:_00448458, str="throwinjury:"
004110db  8d742470                  LEA ESI,[ESP + 0x70]
004110df  b90d000000                MOV ECX,0xd
004110e4  33c0                      XOR EAX,EAX
004110e6  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_throwinjury:_00448458, str="throwinjury:", s_hrowinjury:_00448458+1, str="hrowinjury:"
004110e8  7521                      JNZ LAB_0041110b
004110ea  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004110ee  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004110f2  69c978010000              IMUL ECX,ECX,0x178
004110f8  8d942968080000            LEA EDX,[ECX + EBP*0x1 + 0x868]
004110ff  52                        PUSH EDX
00411100  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411105  50                        PUSH EAX
00411106  ffd3                      CALL EBX
00411108  83c40c                    ADD ESP,0xc
LAB_0041110b:
0041110b  bf48844400                MOV EDI,s_fronthurtact:_00448448  ; s_fronthurtact:_00448448, str="fronthurtact:"
00411110  8d742470                  LEA ESI,[ESP + 0x70]
00411114  b90e000000                MOV ECX,0xe
00411119  33d2                      XOR EDX,EDX
0041111b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_fronthurtact:_00448448, str="fronthurtact:", s_ronthurtact:_00448448+1, str="ronthurtact:"
0041111d  7521                      JNZ LAB_00411140
0041111f  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411123  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411127  69c078010000              IMUL EAX,EAX,0x178
0041112d  8d8c2838080000            LEA ECX,[EAX + EBP*0x1 + 0x838]
00411134  51                        PUSH ECX
00411135  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041113a  52                        PUSH EDX
0041113b  ffd3                      CALL EBX
0041113d  83c40c                    ADD ESP,0xc
LAB_00411140:
00411140  bf38844400                MOV EDI,s_backhurtact:_00448438  ; s_backhurtact:_00448438, str="backhurtact:"
00411145  8d742470                  LEA ESI,[ESP + 0x70]
00411149  b90d000000                MOV ECX,0xd
0041114e  33c0                      XOR EAX,EAX
00411150  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_backhurtact:_00448438, str="backhurtact:", s_ackhurtact:_00448438+1, str="ackhurtact:"
00411152  7521                      JNZ LAB_00411175
00411154  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411158  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041115c  69c978010000              IMUL ECX,ECX,0x178
00411162  8d94293c080000            LEA EDX,[ECX + EBP*0x1 + 0x83c]
00411169  52                        PUSH EDX
0041116a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041116f  50                        PUSH EAX
00411170  ffd3                      CALL EBX
00411172  83c40c                    ADD ESP,0xc
LAB_00411175:
00411175  bf2c844400                MOV EDI,s_decrease:_0044842c  ; s_decrease:_0044842c, str="decrease:"
0041117a  8d742470                  LEA ESI,[ESP + 0x70]
0041117e  b90a000000                MOV ECX,0xa
00411183  33d2                      XOR EDX,EDX
00411185  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_decrease:_0044842c, str="decrease:", s_ecrease:_0044842c+1, str="ecrease:"
00411187  7521                      JNZ LAB_004111aa
00411189  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041118d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411191  69c078010000              IMUL EAX,EAX,0x178
00411197  8d8c285c080000            LEA ECX,[EAX + EBP*0x1 + 0x85c]
0041119e  51                        PUSH ECX
0041119f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004111a4  52                        PUSH EDX
004111a5  ffd3                      CALL EBX
004111a7  83c40c                    ADD ESP,0xc
LAB_004111aa:
004111aa  bf20844400                MOV EDI,s_dircontrol:_00448420  ; s_dircontrol:_00448420, str="dircontrol:"
004111af  8d742470                  LEA ESI,[ESP + 0x70]
004111b3  b90c000000                MOV ECX,0xc
004111b8  33c0                      XOR EAX,EAX
004111ba  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_dircontrol:_00448420, str="dircontrol:", s_ircontrol:_00448420+1, str="ircontrol:"
004111bc  7521                      JNZ LAB_004111df
004111be  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004111c2  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004111c6  69c978010000              IMUL ECX,ECX,0x178
004111cc  8d942960080000            LEA EDX,[ECX + EBP*0x1 + 0x860]
004111d3  52                        PUSH EDX
004111d4  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004111d9  50                        PUSH EAX
004111da  ffd3                      CALL EBX
004111dc  83c40c                    ADD ESP,0xc
LAB_004111df:
004111df  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004111e3  8d4c2470                  LEA ECX,[ESP + 0x70]
004111e7  51                        PUSH ECX
004111e8  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
004111ed  52                        PUSH EDX
004111ee  ffd3                      CALL EBX
004111f0  83c40c                    ADD ESP,0xc
004111f3  bfdc844400                MOV EDI,s_cpoint_end:_004484dc  ; s_cpoint_end:_004484dc, str="cpoint_end:"
004111f8  8d742470                  LEA ESI,[ESP + 0x70]
004111fc  b90c000000                MOV ECX,0xc
00411201  33c0                      XOR EAX,EAX
00411203  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_cpoint_end:_004484dc, str="cpoint_end:", s_point_end:_004484dc+1, str="point_end:"
00411205  0f85e5fbffff              JNZ LAB_00410df0
LAB_0041120b:
0041120b  bf18844400                MOV EDI,s_wpoint:_00448418  ; s_wpoint:_00448418, str="wpoint:"
00411210  8d742470                  LEA ESI,[ESP + 0x70]
00411214  b908000000                MOV ECX,0x8
00411219  33d2                      XOR EDX,EDX
0041121b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_wpoint:_00448418, str="wpoint:", s_point:_00448418+1, str="point:"
0041121d  0f8536020000              JNZ LAB_00411459
00411223  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00411227  8d442470                  LEA EAX,[ESP + 0x70]
0041122b  50                        PUSH EAX
0041122c  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00411231  51                        PUSH ECX
00411232  ffd3                      CALL EBX
00411234  83c40c                    ADD ESP,0xc
00411237  bf0c844400                MOV EDI,s_wpoint_end:_0044840c  ; s_wpoint_end:_0044840c, str="wpoint_end:"
0041123c  8d742470                  LEA ESI,[ESP + 0x70]
00411240  b90c000000                MOV ECX,0xc
00411245  33d2                      XOR EDX,EDX
00411247  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_wpoint_end:_0044840c, str="wpoint_end:", s_point_end:_0044840c+1, str="point_end:"
00411249  0f840a020000              JZ LAB_00411459
0041124f  90                        NOP
LAB_00411250:
00411250  bf1c854400                MOV EDI,s_kind:_0044851c  ; s_kind:_0044851c, str="kind:"
00411255  8d742470                  LEA ESI,[ESP + 0x70]
00411259  b906000000                MOV ECX,0x6
0041125e  33c0                      XOR EAX,EAX
00411260  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_kind:_0044851c, str="kind:", s_ind:_0044851c+1, str="ind:"
00411262  7521                      JNZ LAB_00411285
00411264  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411268  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041126c  69c978010000              IMUL ECX,ECX,0x178
00411272  8d94297c080000            LEA EDX,[ECX + EBP*0x1 + 0x87c]
00411279  52                        PUSH EDX
0041127a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041127f  50                        PUSH EAX
00411280  ffd3                      CALL EBX
00411282  83c40c                    ADD ESP,0xc
LAB_00411285:
00411285  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
0041128a  8d742470                  LEA ESI,[ESP + 0x70]
0041128e  b903000000                MOV ECX,0x3
00411293  33d2                      XOR EDX,EDX
00411295  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
00411297  7521                      JNZ LAB_004112ba
00411299  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041129d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004112a1  69c078010000              IMUL EAX,EAX,0x178
004112a7  8d8c2880080000            LEA ECX,[EAX + EBP*0x1 + 0x880]
004112ae  51                        PUSH ECX
004112af  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004112b4  52                        PUSH EDX
004112b5  ffd3                      CALL EBX
004112b7  83c40c                    ADD ESP,0xc
LAB_004112ba:
004112ba  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
004112bf  8d742470                  LEA ESI,[ESP + 0x70]
004112c3  b903000000                MOV ECX,0x3
004112c8  33c0                      XOR EAX,EAX
004112ca  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
004112cc  7521                      JNZ LAB_004112ef
004112ce  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004112d2  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004112d6  69c978010000              IMUL ECX,ECX,0x178
004112dc  8d942984080000            LEA EDX,[ECX + EBP*0x1 + 0x884]
004112e3  52                        PUSH EDX
004112e4  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004112e9  50                        PUSH EAX
004112ea  ffd3                      CALL EBX
004112ec  83c40c                    ADD ESP,0xc
LAB_004112ef:
004112ef  bf00844400                MOV EDI,s_weaponact:_00448400  ; s_weaponact:_00448400, str="weaponact:"
004112f4  8d742470                  LEA ESI,[ESP + 0x70]
004112f8  b90b000000                MOV ECX,0xb
004112fd  33d2                      XOR EDX,EDX
004112ff  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_weaponact:_00448400, str="weaponact:", s_eaponact:_00448400+1, str="eaponact:"
00411301  7521                      JNZ LAB_00411324
00411303  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411307  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041130b  69c078010000              IMUL EAX,EAX,0x178
00411311  8d8c2888080000            LEA ECX,[EAX + EBP*0x1 + 0x888]
00411318  51                        PUSH ECX
00411319  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041131e  52                        PUSH EDX
0041131f  ffd3                      CALL EBX
00411321  83c40c                    ADD ESP,0xc
LAB_00411324:
00411324  bff4834400                MOV EDI,s_attacking:_004483f4  ; s_attacking:_004483f4, str="attacking:"
00411329  8d742470                  LEA ESI,[ESP + 0x70]
0041132d  b90b000000                MOV ECX,0xb
00411332  33c0                      XOR EAX,EAX
00411334  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_attacking:_004483f4, str="attacking:", s_ttacking:_004483f4+1, str="ttacking:"
00411336  7521                      JNZ LAB_00411359
00411338  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
0041133c  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00411340  69c978010000              IMUL ECX,ECX,0x178
00411346  8d94298c080000            LEA EDX,[ECX + EBP*0x1 + 0x88c]
0041134d  52                        PUSH EDX
0041134e  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411353  50                        PUSH EAX
00411354  ffd3                      CALL EBX
00411356  83c40c                    ADD ESP,0xc
LAB_00411359:
00411359  bfd4844400                MOV EDI,s_cover:_004484d4  ; s_cover:_004484d4, str="cover:"
0041135e  8d742470                  LEA ESI,[ESP + 0x70]
00411362  b907000000                MOV ECX,0x7
00411367  33d2                      XOR EDX,EDX
00411369  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_cover:_004484d4, str="cover:", s_over:_004484d4+1, str="over:"
0041136b  7521                      JNZ LAB_0041138e
0041136d  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411371  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411375  69c078010000              IMUL EAX,EAX,0x178
0041137b  8d8c2890080000            LEA ECX,[EAX + EBP*0x1 + 0x890]
00411382  51                        PUSH ECX
00411383  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411388  52                        PUSH EDX
00411389  ffd3                      CALL EBX
0041138b  83c40c                    ADD ESP,0xc
LAB_0041138e:
0041138e  bf38864400                MOV EDI,DAT_00448638  ; DAT_00448638, str="dvx:"
00411393  8d742470                  LEA ESI,[ESP + 0x70]
00411397  b905000000                MOV ECX,0x5
0041139c  33c0                      XOR EAX,EAX
0041139e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448638, str="dvx:", DAT_00448639, str="vx:"
004113a0  7521                      JNZ LAB_004113c3
004113a2  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004113a6  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004113aa  69c978010000              IMUL ECX,ECX,0x178
004113b0  8d942994080000            LEA EDX,[ECX + EBP*0x1 + 0x894]
004113b7  52                        PUSH EDX
004113b8  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004113bd  50                        PUSH EAX
004113be  ffd3                      CALL EBX
004113c0  83c40c                    ADD ESP,0xc
LAB_004113c3:
004113c3  bf30864400                MOV EDI,DAT_00448630  ; DAT_00448630, str="dvy:"
004113c8  8d742470                  LEA ESI,[ESP + 0x70]
004113cc  b905000000                MOV ECX,0x5
004113d1  33d2                      XOR EDX,EDX
004113d3  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448630, str="dvy:", DAT_00448631, str="vy:"
004113d5  7521                      JNZ LAB_004113f8
004113d7  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004113db  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004113df  69c078010000              IMUL EAX,EAX,0x178
004113e5  8d8c2898080000            LEA ECX,[EAX + EBP*0x1 + 0x898]
004113ec  51                        PUSH ECX
004113ed  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004113f2  52                        PUSH EDX
004113f3  ffd3                      CALL EBX
004113f5  83c40c                    ADD ESP,0xc
LAB_004113f8:
004113f8  bfac854400                MOV EDI,DAT_004485ac  ; DAT_004485ac, str="dvz:"
004113fd  8d742470                  LEA ESI,[ESP + 0x70]
00411401  b905000000                MOV ECX,0x5
00411406  33c0                      XOR EAX,EAX
00411408  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485ac, str="dvz:", DAT_004485ad, str="vz:"
0041140a  7521                      JNZ LAB_0041142d
0041140c  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411410  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00411414  69c978010000              IMUL ECX,ECX,0x178
0041141a  8d94299c080000            LEA EDX,[ECX + EBP*0x1 + 0x89c]
00411421  52                        PUSH EDX
00411422  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411427  50                        PUSH EAX
00411428  ffd3                      CALL EBX
0041142a  83c40c                    ADD ESP,0xc
LAB_0041142d:
0041142d  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411431  8d4c2470                  LEA ECX,[ESP + 0x70]
00411435  51                        PUSH ECX
00411436  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0041143b  52                        PUSH EDX
0041143c  ffd3                      CALL EBX
0041143e  83c40c                    ADD ESP,0xc
00411441  bf0c844400                MOV EDI,s_wpoint_end:_0044840c  ; s_wpoint_end:_0044840c, str="wpoint_end:"
00411446  8d742470                  LEA ESI,[ESP + 0x70]
0041144a  b90c000000                MOV ECX,0xc
0041144f  33c0                      XOR EAX,EAX
00411451  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_wpoint_end:_0044840c, str="wpoint_end:", s_point_end:_0044840c+1, str="point_end:"
00411453  0f85f7fdffff              JNZ LAB_00411250
LAB_00411459:
00411459  bfec834400                MOV EDI,DAT_004483ec  ; DAT_004483ec, str="itr:"
0041145e  8d742470                  LEA ESI,[ESP + 0x70]
00411462  b905000000                MOV ECX,0x5
00411467  33d2                      XOR EDX,EDX
00411469  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004483ec, str="itr:", DAT_004483ed, str="tr:"
0041146b  0f85ca060000              JNZ LAB_00411b3b
00411471  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411475  69c078010000              IMUL EAX,EAX,0x178
0041147b  838428cc08000001          ADD dword ptr [EAX + EBP*0x1 + 0x8cc],0x1
00411483  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411487  8d8428cc080000            LEA EAX,[EAX + EBP*0x1 + 0x8cc]
0041148e  8bc1                      MOV EAX,ECX
00411490  69c078010000              IMUL EAX,EAX,0x178
00411496  83bc28cc08000001          CMP dword ptr [EAX + EBP*0x1 + 0x8cc],0x1
0041149e  7523                      JNZ LAB_004114c3
004114a0  6890010000                PUSH 0x190
004114a5  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
004114ab  8b4c241c                  MOV ECX,dword ptr [ESP + 0x1c]
004114af  83c404                    ADD ESP,0x4
004114b2  69c978010000              IMUL ECX,ECX,0x178
004114b8  898429d4080000            MOV dword ptr [ECX + EBP*0x1 + 0x8d4],EAX
004114bf  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
LAB_004114c3:
004114c3  33c0                      XOR EAX,EAX
004114c5  33f6                      XOR ESI,ESI
004114c7  eb0b                      JMP LAB_004114d4
LAB_004114d0:
004114d0  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
LAB_004114d4:
004114d4  69c978010000              IMUL ECX,ECX,0x178
004114da  8b9429cc080000            MOV EDX,dword ptr [ECX + EBP*0x1 + 0x8cc]
004114e1  8d1492                    LEA EDX,[EDX + EDX*0x4]
004114e4  8d1490                    LEA EDX,[EAX + EDX*0x4]
004114e7  03cd                      ADD ECX,EBP
004114e9  8b89d4080000              MOV ECX,dword ptr [ECX + 0x8d4]
004114ef  897491b0                  MOV dword ptr [ECX + EDX*0x4 + -0x50],ESI
004114f3  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
004114f7  69d278010000              IMUL EDX,EDX,0x178
004114fd  8d0c2a                    LEA ECX,[EDX + EBP*0x1]
00411500  8b91cc080000              MOV EDX,dword ptr [ECX + 0x8cc]
00411506  8b89d4080000              MOV ECX,dword ptr [ECX + 0x8d4]
0041150c  8d1492                    LEA EDX,[EDX + EDX*0x4]
0041150f  8d1490                    LEA EDX,[EAX + EDX*0x4]
00411512  897491b4                  MOV dword ptr [ECX + EDX*0x4 + -0x4c],ESI
00411516  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
0041151a  69d278010000              IMUL EDX,EDX,0x178
00411520  8d0c2a                    LEA ECX,[EDX + EBP*0x1]
00411523  8b91cc080000              MOV EDX,dword ptr [ECX + 0x8cc]
00411529  8b89d4080000              MOV ECX,dword ptr [ECX + 0x8d4]
0041152f  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411532  8d1490                    LEA EDX,[EAX + EDX*0x4]
00411535  897491b8                  MOV dword ptr [ECX + EDX*0x4 + -0x48],ESI
00411539  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
0041153d  69d278010000              IMUL EDX,EDX,0x178
00411543  8d0c2a                    LEA ECX,[EDX + EBP*0x1]
00411546  8b91cc080000              MOV EDX,dword ptr [ECX + 0x8cc]
0041154c  8b89d4080000              MOV ECX,dword ptr [ECX + 0x8d4]
00411552  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411555  8d1490                    LEA EDX,[EAX + EDX*0x4]
00411558  897491bc                  MOV dword ptr [ECX + EDX*0x4 + -0x44],ESI
0041155c  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
00411560  69d278010000              IMUL EDX,EDX,0x178
00411566  8d0c2a                    LEA ECX,[EDX + EBP*0x1]
00411569  8b91cc080000              MOV EDX,dword ptr [ECX + 0x8cc]
0041156f  8b89d4080000              MOV ECX,dword ptr [ECX + 0x8d4]
00411575  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411578  8d1490                    LEA EDX,[EAX + EDX*0x4]
0041157b  83c005                    ADD EAX,0x5
0041157e  83f814                    CMP EAX,0x14
00411581  897491c0                  MOV dword ptr [ECX + EDX*0x4 + -0x40],ESI
00411585  0f8c45ffffff              JL LAB_004114d0
0041158b  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0041158f  8d542470                  LEA EDX,[ESP + 0x70]
00411593  52                        PUSH EDX
00411594  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00411599  50                        PUSH EAX
0041159a  ffd3                      CALL EBX
0041159c  83c40c                    ADD ESP,0xc
0041159f  bfe0834400                MOV EDI,s_itr_end:_004483e0  ; s_itr_end:_004483e0, str="itr_end:"
004115a4  8d742470                  LEA ESI,[ESP + 0x70]
004115a8  b909000000                MOV ECX,0x9
004115ad  33d2                      XOR EDX,EDX
004115af  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_itr_end:_004483e0, str="itr_end:", s_tr_end:_004483e0+1, str="tr_end:"
004115b1  0f8484050000              JZ LAB_00411b3b
004115b7  eb07                      JMP LAB_004115c0
LAB_004115c0:
004115c0  bf1c854400                MOV EDI,s_kind:_0044851c  ; s_kind:_0044851c, str="kind:"
004115c5  8d742470                  LEA ESI,[ESP + 0x70]
004115c9  b906000000                MOV ECX,0x6
004115ce  33c0                      XOR EAX,EAX
004115d0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_kind:_0044851c, str="kind:", s_ind:_0044851c+1, str="ind:"
004115d2  7533                      JNZ LAB_00411607
004115d4  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004115d8  69c978010000              IMUL ECX,ECX,0x178
004115de  8d0429                    LEA EAX,[ECX + EBP*0x1]
004115e1  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
004115e7  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
004115ed  8d1489                    LEA EDX,[ECX + ECX*0x4]
004115f0  c1e204                    SHL EDX,0x4
004115f3  8d4c02b0                  LEA ECX,[EDX + EAX*0x1 + -0x50]
004115f7  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004115fb  51                        PUSH ECX
004115fc  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411601  52                        PUSH EDX
00411602  ffd3                      CALL EBX
00411604  83c40c                    ADD ESP,0xc
LAB_00411607:
00411607  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
0041160c  8d742470                  LEA ESI,[ESP + 0x70]
00411610  b903000000                MOV ECX,0x3
00411615  33c0                      XOR EAX,EAX
00411617  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
00411619  7533                      JNZ LAB_0041164e
0041161b  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
0041161f  69c978010000              IMUL ECX,ECX,0x178
00411625  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411628  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
0041162e  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411634  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411637  c1e204                    SHL EDX,0x4
0041163a  8d4c02b4                  LEA ECX,[EDX + EAX*0x1 + -0x4c]
0041163e  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411642  51                        PUSH ECX
00411643  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411648  52                        PUSH EDX
00411649  ffd3                      CALL EBX
0041164b  83c40c                    ADD ESP,0xc
LAB_0041164e:
0041164e  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
00411653  8d742470                  LEA ESI,[ESP + 0x70]
00411657  b903000000                MOV ECX,0x3
0041165c  33c0                      XOR EAX,EAX
0041165e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
00411660  7533                      JNZ LAB_00411695
00411662  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411666  69c978010000              IMUL ECX,ECX,0x178
0041166c  8d0429                    LEA EAX,[ECX + EBP*0x1]
0041166f  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411675  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
0041167b  8d1489                    LEA EDX,[ECX + ECX*0x4]
0041167e  c1e204                    SHL EDX,0x4
00411681  8d4c02b8                  LEA ECX,[EDX + EAX*0x1 + -0x48]
00411685  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411689  51                        PUSH ECX
0041168a  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041168f  52                        PUSH EDX
00411690  ffd3                      CALL EBX
00411692  83c40c                    ADD ESP,0xc
LAB_00411695:
00411695  bff8864400                MOV EDI,DAT_004486f8  ; DAT_004486f8, str="w:"
0041169a  8d742470                  LEA ESI,[ESP + 0x70]
0041169e  b903000000                MOV ECX,0x3
004116a3  33c0                      XOR EAX,EAX
004116a5  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486f8, str="w:", DAT_004486f9
004116a7  7533                      JNZ LAB_004116dc
004116a9  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004116ad  69c978010000              IMUL ECX,ECX,0x178
004116b3  8d0429                    LEA EAX,[ECX + EBP*0x1]
004116b6  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
004116bc  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
004116c2  8d1489                    LEA EDX,[ECX + ECX*0x4]
004116c5  c1e204                    SHL EDX,0x4
004116c8  8d4c02bc                  LEA ECX,[EDX + EAX*0x1 + -0x44]
004116cc  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004116d0  51                        PUSH ECX
004116d1  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004116d6  52                        PUSH EDX
004116d7  ffd3                      CALL EBX
004116d9  83c40c                    ADD ESP,0xc
LAB_004116dc:
004116dc  bff4864400                MOV EDI,DAT_004486f4  ; DAT_004486f4, str="h:"
004116e1  8d742470                  LEA ESI,[ESP + 0x70]
004116e5  b903000000                MOV ECX,0x3
004116ea  33c0                      XOR EAX,EAX
004116ec  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486f4, str="h:", DAT_004486f5
004116ee  7533                      JNZ LAB_00411723
004116f0  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004116f4  69c978010000              IMUL ECX,ECX,0x178
004116fa  8d0429                    LEA EAX,[ECX + EBP*0x1]
004116fd  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411703  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411709  8d1489                    LEA EDX,[ECX + ECX*0x4]
0041170c  c1e204                    SHL EDX,0x4
0041170f  8d4c02c0                  LEA ECX,[EDX + EAX*0x1 + -0x40]
00411713  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411717  51                        PUSH ECX
00411718  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041171d  52                        PUSH EDX
0041171e  ffd3                      CALL EBX
00411720  83c40c                    ADD ESP,0xc
LAB_00411723:
00411723  bf38864400                MOV EDI,DAT_00448638  ; DAT_00448638, str="dvx:"
00411728  8d742470                  LEA ESI,[ESP + 0x70]
0041172c  b905000000                MOV ECX,0x5
00411731  33c0                      XOR EAX,EAX
00411733  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448638, str="dvx:", DAT_00448639, str="vx:"
00411735  7533                      JNZ LAB_0041176a
00411737  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
0041173b  69c978010000              IMUL ECX,ECX,0x178
00411741  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411744  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
0041174a  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411750  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411753  c1e204                    SHL EDX,0x4
00411756  8d4c02c4                  LEA ECX,[EDX + EAX*0x1 + -0x3c]
0041175a  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041175e  51                        PUSH ECX
0041175f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411764  52                        PUSH EDX
00411765  ffd3                      CALL EBX
00411767  83c40c                    ADD ESP,0xc
LAB_0041176a:
0041176a  bf30864400                MOV EDI,DAT_00448630  ; DAT_00448630, str="dvy:"
0041176f  8d742470                  LEA ESI,[ESP + 0x70]
00411773  b905000000                MOV ECX,0x5
00411778  33c0                      XOR EAX,EAX
0041177a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448630, str="dvy:", DAT_00448631, str="vy:"
0041177c  7533                      JNZ LAB_004117b1
0041177e  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411782  69c978010000              IMUL ECX,ECX,0x178
00411788  8d0429                    LEA EAX,[ECX + EBP*0x1]
0041178b  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411791  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411797  8d1489                    LEA EDX,[ECX + ECX*0x4]
0041179a  c1e204                    SHL EDX,0x4
0041179d  8d4c02c8                  LEA ECX,[EDX + EAX*0x1 + -0x38]
004117a1  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004117a5  51                        PUSH ECX
004117a6  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004117ab  52                        PUSH EDX
004117ac  ffd3                      CALL EBX
004117ae  83c40c                    ADD ESP,0xc
LAB_004117b1:
004117b1  bf28864400                MOV EDI,DAT_00448628  ; DAT_00448628, str="fall:"
004117b6  8d742470                  LEA ESI,[ESP + 0x70]
004117ba  b906000000                MOV ECX,0x6
004117bf  33c0                      XOR EAX,EAX
004117c1  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448628, str="fall:", DAT_00448629, str="all:"
004117c3  7533                      JNZ LAB_004117f8
004117c5  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004117c9  69c978010000              IMUL ECX,ECX,0x178
004117cf  8d0429                    LEA EAX,[ECX + EBP*0x1]
004117d2  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
004117d8  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
004117de  8d1489                    LEA EDX,[ECX + ECX*0x4]
004117e1  c1e204                    SHL EDX,0x4
004117e4  8d4c02cc                  LEA ECX,[EDX + EAX*0x1 + -0x34]
004117e8  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004117ec  51                        PUSH ECX
004117ed  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004117f2  52                        PUSH EDX
004117f3  ffd3                      CALL EBX
004117f5  83c40c                    ADD ESP,0xc
LAB_004117f8:
004117f8  bf20864400                MOV EDI,s_arest:_00448620  ; s_arest:_00448620, str="arest:"
004117fd  8d742470                  LEA ESI,[ESP + 0x70]
00411801  b907000000                MOV ECX,0x7
00411806  33c0                      XOR EAX,EAX
00411808  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_arest:_00448620, str="arest:", s_rest:_00448620+1, str="rest:"
0041180a  7533                      JNZ LAB_0041183f
0041180c  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411810  69c978010000              IMUL ECX,ECX,0x178
00411816  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411819  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
0041181f  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411825  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411828  c1e204                    SHL EDX,0x4
0041182b  8d4c02d0                  LEA ECX,[EDX + EAX*0x1 + -0x30]
0041182f  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411833  51                        PUSH ECX
00411834  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411839  52                        PUSH EDX
0041183a  ffd3                      CALL EBX
0041183c  83c40c                    ADD ESP,0xc
LAB_0041183f:
0041183f  bf18864400                MOV EDI,s_vrest:_00448618  ; s_vrest:_00448618, str="vrest:"
00411844  8d742470                  LEA ESI,[ESP + 0x70]
00411848  b907000000                MOV ECX,0x7
0041184d  33c0                      XOR EAX,EAX
0041184f  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_vrest:_00448618, str="vrest:", s_rest:_00448618+1, str="rest:"
00411851  7533                      JNZ LAB_00411886
00411853  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411857  69c978010000              IMUL ECX,ECX,0x178
0041185d  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411860  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411866  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
0041186c  8d1489                    LEA EDX,[ECX + ECX*0x4]
0041186f  c1e204                    SHL EDX,0x4
00411872  8d4c02d4                  LEA ECX,[EDX + EAX*0x1 + -0x2c]
00411876  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041187a  51                        PUSH ECX
0041187b  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411880  52                        PUSH EDX
00411881  ffd3                      CALL EBX
00411883  83c40c                    ADD ESP,0xc
LAB_00411886:
00411886  bf0c864400                MOV EDI,s_respond:_0044860c  ; s_respond:_0044860c, str="respond:"
0041188b  8d742470                  LEA ESI,[ESP + 0x70]
0041188f  b909000000                MOV ECX,0x9
00411894  33c0                      XOR EAX,EAX
00411896  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_respond:_0044860c, str="respond:", s_espond:_0044860c+1, str="espond:"
00411898  7533                      JNZ LAB_004118cd
0041189a  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
0041189e  69c978010000              IMUL ECX,ECX,0x178
004118a4  8d0429                    LEA EAX,[ECX + EBP*0x1]
004118a7  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
004118ad  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
004118b3  8d1489                    LEA EDX,[ECX + ECX*0x4]
004118b6  c1e204                    SHL EDX,0x4
004118b9  8d4c02d8                  LEA ECX,[EDX + EAX*0x1 + -0x28]
004118bd  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004118c1  51                        PUSH ECX
004118c2  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004118c7  52                        PUSH EDX
004118c8  ffd3                      CALL EBX
004118ca  83c40c                    ADD ESP,0xc
LAB_004118cd:
004118cd  bf00864400                MOV EDI,s_bdefend:_00448600  ; s_bdefend:_00448600, str="bdefend:"
004118d2  8d742470                  LEA ESI,[ESP + 0x70]
004118d6  b909000000                MOV ECX,0x9
004118db  33c0                      XOR EAX,EAX
004118dd  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_bdefend:_00448600, str="bdefend:", s_defend:_00448600+1, str="defend:"
004118df  7533                      JNZ LAB_00411914
004118e1  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004118e5  69c978010000              IMUL ECX,ECX,0x178
004118eb  8d0429                    LEA EAX,[ECX + EBP*0x1]
004118ee  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
004118f4  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
004118fa  8d1489                    LEA EDX,[ECX + ECX*0x4]
004118fd  c1e204                    SHL EDX,0x4
00411900  8d4c02f0                  LEA ECX,[EDX + EAX*0x1 + -0x10]
00411904  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411908  51                        PUSH ECX
00411909  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041190e  52                        PUSH EDX
0041190f  ffd3                      CALL EBX
00411911  83c40c                    ADD ESP,0xc
LAB_00411914:
00411914  bff8854400                MOV EDI,s_injury:_004485f8  ; s_injury:_004485f8, str="injury:"
00411919  8d742470                  LEA ESI,[ESP + 0x70]
0041191d  b908000000                MOV ECX,0x8
00411922  33c0                      XOR EAX,EAX
00411924  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_injury:_004485f8, str="injury:", s_njury:_004485f8+1, str="njury:"
00411926  7533                      JNZ LAB_0041195b
00411928  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
0041192c  69c978010000              IMUL ECX,ECX,0x178
00411932  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411935  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
0041193b  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411941  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411944  c1e204                    SHL EDX,0x4
00411947  8d4c02f4                  LEA ECX,[EDX + EAX*0x1 + -0xc]
0041194b  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041194f  51                        PUSH ECX
00411950  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411955  52                        PUSH EDX
00411956  ffd3                      CALL EBX
00411958  83c40c                    ADD ESP,0xc
LAB_0041195b:
0041195b  bff0854400                MOV EDI,DAT_004485f0  ; DAT_004485f0, str="zwidth:"
00411960  8d742470                  LEA ESI,[ESP + 0x70]
00411964  b908000000                MOV ECX,0x8
00411969  33c0                      XOR EAX,EAX
0041196b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004485f0, str="zwidth:", s_width:_004485f1, str="width:"
0041196d  7533                      JNZ LAB_004119a2
0041196f  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411973  69c978010000              IMUL ECX,ECX,0x178
00411979  8d0429                    LEA EAX,[ECX + EBP*0x1]
0041197c  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411982  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411988  8d1489                    LEA EDX,[ECX + ECX*0x4]
0041198b  c1e204                    SHL EDX,0x4
0041198e  8d4c02f8                  LEA ECX,[EDX + EAX*0x1 + -0x8]
00411992  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411996  51                        PUSH ECX
00411997  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0041199c  52                        PUSH EDX
0041199d  ffd3                      CALL EBX
0041199f  83c40c                    ADD ESP,0xc
LAB_004119a2:
004119a2  bfe8854400                MOV EDI,s_effect:_004485e8  ; s_effect:_004485e8, str="effect:"
004119a7  8d742470                  LEA ESI,[ESP + 0x70]
004119ab  b908000000                MOV ECX,0x8
004119b0  33c0                      XOR EAX,EAX
004119b2  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_effect:_004485e8, str="effect:", s_ffect:_004485e8+1, str="ffect:"
004119b4  7533                      JNZ LAB_004119e9
004119b6  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
004119ba  69c978010000              IMUL ECX,ECX,0x178
004119c0  8d0429                    LEA EAX,[ECX + EBP*0x1]
004119c3  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
004119c9  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
004119cf  8d1489                    LEA EDX,[ECX + ECX*0x4]
004119d2  c1e204                    SHL EDX,0x4
004119d5  8d4c02dc                  LEA ECX,[EDX + EAX*0x1 + -0x24]
004119d9  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
004119dd  51                        PUSH ECX
004119de  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004119e3  52                        PUSH EDX
004119e4  ffd3                      CALL EBX
004119e6  83c40c                    ADD ESP,0xc
LAB_004119e9:
004119e9  bfd0834400                MOV EDI,s_catchingact:_004483d0  ; s_catchingact:_004483d0, str="catchingact:"
004119ee  8d742470                  LEA ESI,[ESP + 0x70]
004119f2  b90d000000                MOV ECX,0xd
004119f7  33c0                      XOR EAX,EAX
004119f9  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_catchingact:_004483d0, str="catchingact:", s_atchingact:_004483d0+1, str="atchingact:"
004119fb  7538                      JNZ LAB_00411a35
004119fd  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411a01  69c978010000              IMUL ECX,ECX,0x178
00411a07  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411a0a  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411a10  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411a16  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411a19  c1e204                    SHL EDX,0x4
00411a1c  03c2                      ADD EAX,EDX
00411a1e  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411a22  8d48e4                    LEA ECX,[EAX + -0x1c]
00411a25  51                        PUSH ECX
00411a26  83c0e0                    ADD EAX,-0x20
00411a29  50                        PUSH EAX
00411a2a  68f47a4400                PUSH s_%d_%d_00447af4  ; s_%d_%d_00447af4, str="%d %d"
00411a2f  52                        PUSH EDX
00411a30  ffd3                      CALL EBX
00411a32  83c410                    ADD ESP,0x10
LAB_00411a35:
00411a35  bfc4834400                MOV EDI,s_caughtact:_004483c4  ; s_caughtact:_004483c4, str="caughtact:"
00411a3a  8d742470                  LEA ESI,[ESP + 0x70]
00411a3e  b90b000000                MOV ECX,0xb
00411a43  33c0                      XOR EAX,EAX
00411a45  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_caughtact:_004483c4, str="caughtact:", s_aughtact:_004483c4+1, str="aughtact:"
00411a47  7538                      JNZ LAB_00411a81
00411a49  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411a4d  69c978010000              IMUL ECX,ECX,0x178
00411a53  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411a56  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411a5c  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411a62  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411a65  c1e204                    SHL EDX,0x4
00411a68  03c2                      ADD EAX,EDX
00411a6a  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411a6e  8d48ec                    LEA ECX,[EAX + -0x14]
00411a71  51                        PUSH ECX
00411a72  83c0e8                    ADD EAX,-0x18
00411a75  50                        PUSH EAX
00411a76  68f47a4400                PUSH s_%d_%d_00447af4  ; s_%d_%d_00447af4, str="%d %d"
00411a7b  52                        PUSH EDX
00411a7c  ffd3                      CALL EBX
00411a7e  83c410                    ADD ESP,0x10
LAB_00411a81:
00411a81  bfb8834400                MOV EDI,s_pickingact:_004483b8  ; s_pickingact:_004483b8, str="pickingact:"
00411a86  8d742470                  LEA ESI,[ESP + 0x70]
00411a8a  b90c000000                MOV ECX,0xc
00411a8f  33c0                      XOR EAX,EAX
00411a91  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_pickingact:_004483b8, str="pickingact:", s_ickingact:_004483b8+1, str="ickingact:"
00411a93  7533                      JNZ LAB_00411ac8
00411a95  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411a99  69c978010000              IMUL ECX,ECX,0x178
00411a9f  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411aa2  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411aa8  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411aae  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411ab1  c1e204                    SHL EDX,0x4
00411ab4  8d4c02e0                  LEA ECX,[EDX + EAX*0x1 + -0x20]
00411ab8  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411abc  51                        PUSH ECX
00411abd  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411ac2  52                        PUSH EDX
00411ac3  ffd3                      CALL EBX
00411ac5  83c40c                    ADD ESP,0xc
LAB_00411ac8:
00411ac8  bfac834400                MOV EDI,s_pickedact:_004483ac  ; s_pickedact:_004483ac, str="pickedact:"
00411acd  8d742470                  LEA ESI,[ESP + 0x70]
00411ad1  b90b000000                MOV ECX,0xb
00411ad6  33c0                      XOR EAX,EAX
00411ad8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_pickedact:_004483ac, str="pickedact:", s_ickedact:_004483ac+1, str="ickedact:"
00411ada  7533                      JNZ LAB_00411b0f
00411adc  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411ae0  69c978010000              IMUL ECX,ECX,0x178
00411ae6  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411ae9  8b88cc080000              MOV ECX,dword ptr [EAX + 0x8cc]
00411aef  8b80d4080000              MOV EAX,dword ptr [EAX + 0x8d4]
00411af5  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411af8  c1e204                    SHL EDX,0x4
00411afb  8d4c02e4                  LEA ECX,[EDX + EAX*0x1 + -0x1c]
00411aff  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411b03  51                        PUSH ECX
00411b04  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411b09  52                        PUSH EDX
00411b0a  ffd3                      CALL EBX
00411b0c  83c40c                    ADD ESP,0xc
LAB_00411b0f:
00411b0f  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00411b13  8d442470                  LEA EAX,[ESP + 0x70]
00411b17  50                        PUSH EAX
00411b18  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00411b1d  51                        PUSH ECX
00411b1e  ffd3                      CALL EBX
00411b20  83c40c                    ADD ESP,0xc
00411b23  bfe0834400                MOV EDI,s_itr_end:_004483e0  ; s_itr_end:_004483e0, str="itr_end:"
00411b28  8d742470                  LEA ESI,[ESP + 0x70]
00411b2c  b909000000                MOV ECX,0x9
00411b31  33d2                      XOR EDX,EDX
00411b33  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_itr_end:_004483e0, str="itr_end:", s_tr_end:_004483e0+1, str="tr_end:"
00411b35  0f8585faffff              JNZ LAB_004115c0
LAB_00411b3b:
00411b3b  bfa4834400                MOV EDI,DAT_004483a4  ; DAT_004483a4, str="bdy:"
00411b40  8d742470                  LEA ESI,[ESP + 0x70]
00411b44  b905000000                MOV ECX,0x5
00411b49  33c0                      XOR EAX,EAX
00411b4b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004483a4, str="bdy:", DAT_004483a5, str="dy:"
00411b4d  0f8571030000              JNZ LAB_00411ec4
00411b53  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411b57  83c106                    ADD ECX,0x6
00411b5a  69c978010000              IMUL ECX,ECX,0x178
00411b60  83042901                  ADD dword ptr [ECX + EBP*0x1],0x1
00411b64  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411b67  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411b6b  8d5006                    LEA EDX,[EAX + 0x6]
00411b6e  69d278010000              IMUL EDX,EDX,0x178
00411b74  833c2a01                  CMP dword ptr [EDX + EBP*0x1],0x1
00411b78  7523                      JNZ LAB_00411b9d
00411b7a  68c8000000                PUSH 0xc8
00411b7f  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
00411b85  8b4c241c                  MOV ECX,dword ptr [ESP + 0x1c]
00411b89  83c404                    ADD ESP,0x4
00411b8c  69c978010000              IMUL ECX,ECX,0x178
00411b92  898429d8080000            MOV dword ptr [ECX + EBP*0x1 + 0x8d8],EAX
00411b99  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
LAB_00411b9d:
00411b9d  8d5006                    LEA EDX,[EAX + 0x6]
00411ba0  69c078010000              IMUL EAX,EAX,0x178
00411ba6  69d278010000              IMUL EDX,EDX,0x178
00411bac  8b0c2a                    MOV ECX,dword ptr [EDX + EBP*0x1]
00411baf  8b9428d8080000            MOV EDX,dword ptr [EAX + EBP*0x1 + 0x8d8]
00411bb6  8d0c89                    LEA ECX,[ECX + ECX*0x4]
00411bb9  33c0                      XOR EAX,EAX
00411bbb  8944cad8                  MOV dword ptr [EDX + ECX*0x8 + -0x28],EAX
00411bbf  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411bc3  8d5106                    LEA EDX,[ECX + 0x6]
00411bc6  69c978010000              IMUL ECX,ECX,0x178
00411bcc  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411bd3  69d278010000              IMUL EDX,EDX,0x178
00411bd9  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411bdc  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411bdf  8944d1dc                  MOV dword ptr [ECX + EDX*0x8 + -0x24],EAX
00411be3  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411be7  8d5106                    LEA EDX,[ECX + 0x6]
00411bea  69c978010000              IMUL ECX,ECX,0x178
00411bf0  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411bf7  69d278010000              IMUL EDX,EDX,0x178
00411bfd  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411c00  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411c03  8944d1e0                  MOV dword ptr [ECX + EDX*0x8 + -0x20],EAX
00411c07  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411c0b  8d5106                    LEA EDX,[ECX + 0x6]
00411c0e  69c978010000              IMUL ECX,ECX,0x178
00411c14  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411c1b  69d278010000              IMUL EDX,EDX,0x178
00411c21  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411c24  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411c27  8944d1e4                  MOV dword ptr [ECX + EDX*0x8 + -0x1c],EAX
00411c2b  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411c2f  8d5106                    LEA EDX,[ECX + 0x6]
00411c32  69c978010000              IMUL ECX,ECX,0x178
00411c38  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411c3f  69d278010000              IMUL EDX,EDX,0x178
00411c45  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411c48  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411c4b  8944d1e8                  MOV dword ptr [ECX + EDX*0x8 + -0x18],EAX
00411c4f  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411c53  8d5106                    LEA EDX,[ECX + 0x6]
00411c56  69c978010000              IMUL ECX,ECX,0x178
00411c5c  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411c63  69d278010000              IMUL EDX,EDX,0x178
00411c69  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411c6c  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411c6f  8944d1ec                  MOV dword ptr [ECX + EDX*0x8 + -0x14],EAX
00411c73  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411c77  8d5106                    LEA EDX,[ECX + 0x6]
00411c7a  69c978010000              IMUL ECX,ECX,0x178
00411c80  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411c87  69d278010000              IMUL EDX,EDX,0x178
00411c8d  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411c90  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411c93  8944d1f0                  MOV dword ptr [ECX + EDX*0x8 + -0x10],EAX
00411c97  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411c9b  8d5106                    LEA EDX,[ECX + 0x6]
00411c9e  69c978010000              IMUL ECX,ECX,0x178
00411ca4  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411cab  69d278010000              IMUL EDX,EDX,0x178
00411cb1  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411cb4  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411cb7  8944d1f4                  MOV dword ptr [ECX + EDX*0x8 + -0xc],EAX
00411cbb  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411cbf  8d5106                    LEA EDX,[ECX + 0x6]
00411cc2  69c978010000              IMUL ECX,ECX,0x178
00411cc8  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411ccf  69d278010000              IMUL EDX,EDX,0x178
00411cd5  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411cd8  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411cdb  8944d1f8                  MOV dword ptr [ECX + EDX*0x8 + -0x8],EAX
00411cdf  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411ce3  8d5106                    LEA EDX,[ECX + 0x6]
00411ce6  69d278010000              IMUL EDX,EDX,0x178
00411cec  69c978010000              IMUL ECX,ECX,0x178
00411cf2  8b142a                    MOV EDX,dword ptr [EDX + EBP*0x1]
00411cf5  8b8c29d8080000            MOV ECX,dword ptr [ECX + EBP*0x1 + 0x8d8]
00411cfc  8d1492                    LEA EDX,[EDX + EDX*0x4]
00411cff  8944d1fc                  MOV dword ptr [ECX + EDX*0x8 + -0x4],EAX
00411d03  8d542470                  LEA EDX,[ESP + 0x70]
00411d07  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
00411d0b  52                        PUSH EDX
00411d0c  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00411d11  50                        PUSH EAX
00411d12  ffd3                      CALL EBX
00411d14  83c40c                    ADD ESP,0xc
00411d17  bf98834400                MOV EDI,DAT_00448398  ; DAT_00448398, str="bdy_end:"
00411d1c  8d742470                  LEA ESI,[ESP + 0x70]
00411d20  b909000000                MOV ECX,0x9
00411d25  33d2                      XOR EDX,EDX
00411d27  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448398, str="bdy_end:", s_dy_end:_00448399, str="dy_end:"
00411d29  0f8495010000              JZ LAB_00411ec4
00411d2f  90                        NOP
LAB_00411d30:
00411d30  bf1c854400                MOV EDI,s_kind:_0044851c  ; s_kind:_0044851c, str="kind:"
00411d35  8d742470                  LEA ESI,[ESP + 0x70]
00411d39  b906000000                MOV ECX,0x6
00411d3e  33c0                      XOR EAX,EAX
00411d40  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_kind:_0044851c, str="kind:", s_ind:_0044851c+1, str="ind:"
00411d42  7534                      JNZ LAB_00411d78
00411d44  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411d48  8d4806                    LEA ECX,[EAX + 0x6]
00411d4b  69c078010000              IMUL EAX,EAX,0x178
00411d51  8b8428d8080000            MOV EAX,dword ptr [EAX + EBP*0x1 + 0x8d8]
00411d58  69c978010000              IMUL ECX,ECX,0x178
00411d5e  8b0c29                    MOV ECX,dword ptr [ECX + EBP*0x1]
00411d61  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411d64  8d4cd0d8                  LEA ECX,[EAX + EDX*0x8 + -0x28]
00411d68  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411d6c  51                        PUSH ECX
00411d6d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411d72  52                        PUSH EDX
00411d73  ffd3                      CALL EBX
00411d75  83c40c                    ADD ESP,0xc
LAB_00411d78:
00411d78  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
00411d7d  8d742470                  LEA ESI,[ESP + 0x70]
00411d81  b903000000                MOV ECX,0x3
00411d86  33c0                      XOR EAX,EAX
00411d88  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
00411d8a  7534                      JNZ LAB_00411dc0
00411d8c  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411d90  8d4806                    LEA ECX,[EAX + 0x6]
00411d93  69c078010000              IMUL EAX,EAX,0x178
00411d99  8b8428d8080000            MOV EAX,dword ptr [EAX + EBP*0x1 + 0x8d8]
00411da0  69c978010000              IMUL ECX,ECX,0x178
00411da6  8b0c29                    MOV ECX,dword ptr [ECX + EBP*0x1]
00411da9  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411dac  8d4cd0dc                  LEA ECX,[EAX + EDX*0x8 + -0x24]
00411db0  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411db4  51                        PUSH ECX
00411db5  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411dba  52                        PUSH EDX
00411dbb  ffd3                      CALL EBX
00411dbd  83c40c                    ADD ESP,0xc
LAB_00411dc0:
00411dc0  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
00411dc5  8d742470                  LEA ESI,[ESP + 0x70]
00411dc9  b903000000                MOV ECX,0x3
00411dce  33c0                      XOR EAX,EAX
00411dd0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
00411dd2  7534                      JNZ LAB_00411e08
00411dd4  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411dd8  8d4806                    LEA ECX,[EAX + 0x6]
00411ddb  69c078010000              IMUL EAX,EAX,0x178
00411de1  8b8428d8080000            MOV EAX,dword ptr [EAX + EBP*0x1 + 0x8d8]
00411de8  69c978010000              IMUL ECX,ECX,0x178
00411dee  8b0c29                    MOV ECX,dword ptr [ECX + EBP*0x1]
00411df1  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411df4  8d4cd0e0                  LEA ECX,[EAX + EDX*0x8 + -0x20]
00411df8  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411dfc  51                        PUSH ECX
00411dfd  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411e02  52                        PUSH EDX
00411e03  ffd3                      CALL EBX
00411e05  83c40c                    ADD ESP,0xc
LAB_00411e08:
00411e08  bff8864400                MOV EDI,DAT_004486f8  ; DAT_004486f8, str="w:"
00411e0d  8d742470                  LEA ESI,[ESP + 0x70]
00411e11  b903000000                MOV ECX,0x3
00411e16  33c0                      XOR EAX,EAX
00411e18  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486f8, str="w:", DAT_004486f9
00411e1a  7534                      JNZ LAB_00411e50
00411e1c  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411e20  8d4806                    LEA ECX,[EAX + 0x6]
00411e23  69c078010000              IMUL EAX,EAX,0x178
00411e29  8b8428d8080000            MOV EAX,dword ptr [EAX + EBP*0x1 + 0x8d8]
00411e30  69c978010000              IMUL ECX,ECX,0x178
00411e36  8b0c29                    MOV ECX,dword ptr [ECX + EBP*0x1]
00411e39  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411e3c  8d4cd0e4                  LEA ECX,[EAX + EDX*0x8 + -0x1c]
00411e40  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411e44  51                        PUSH ECX
00411e45  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411e4a  52                        PUSH EDX
00411e4b  ffd3                      CALL EBX
00411e4d  83c40c                    ADD ESP,0xc
LAB_00411e50:
00411e50  bff4864400                MOV EDI,DAT_004486f4  ; DAT_004486f4, str="h:"
00411e55  8d742470                  LEA ESI,[ESP + 0x70]
00411e59  b903000000                MOV ECX,0x3
00411e5e  33c0                      XOR EAX,EAX
00411e60  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_004486f4, str="h:", DAT_004486f5
00411e62  7534                      JNZ LAB_00411e98
00411e64  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411e68  8d4806                    LEA ECX,[EAX + 0x6]
00411e6b  69c078010000              IMUL EAX,EAX,0x178
00411e71  8b8428d8080000            MOV EAX,dword ptr [EAX + EBP*0x1 + 0x8d8]
00411e78  69c978010000              IMUL ECX,ECX,0x178
00411e7e  8b0c29                    MOV ECX,dword ptr [ECX + EBP*0x1]
00411e81  8d1489                    LEA EDX,[ECX + ECX*0x4]
00411e84  8d4cd0e8                  LEA ECX,[EAX + EDX*0x8 + -0x18]
00411e88  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
00411e8c  51                        PUSH ECX
00411e8d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00411e92  52                        PUSH EDX
00411e93  ffd3                      CALL EBX
00411e95  83c40c                    ADD ESP,0xc
LAB_00411e98:
00411e98  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00411e9c  8d442470                  LEA EAX,[ESP + 0x70]
00411ea0  50                        PUSH EAX
00411ea1  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00411ea6  51                        PUSH ECX
00411ea7  ffd3                      CALL EBX
00411ea9  83c40c                    ADD ESP,0xc
00411eac  bf98834400                MOV EDI,DAT_00448398  ; DAT_00448398, str="bdy_end:"
00411eb1  8d742470                  LEA ESI,[ESP + 0x70]
00411eb5  b909000000                MOV ECX,0x9
00411eba  33d2                      XOR EDX,EDX
00411ebc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448398, str="bdy_end:", s_dy_end:_00448399, str="dy_end:"
00411ebe  0f856cfeffff              JNZ LAB_00411d30
LAB_00411ec4:
00411ec4  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
00411ec8  8d442470                  LEA EAX,[ESP + 0x70]
00411ecc  50                        PUSH EAX
00411ecd  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00411ed2  51                        PUSH ECX
00411ed3  ffd3                      CALL EBX
00411ed5  83c40c                    ADD ESP,0xc
00411ed8  bfd4854400                MOV EDI,s_<frame_end>_004485d4  ; s_<frame_end>_004485d4, str="<frame_end>"
00411edd  8d742470                  LEA ESI,[ESP + 0x70]
00411ee1  b90c000000                MOV ECX,0xc
00411ee6  33d2                      XOR EDX,EDX
00411ee8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<frame_end>_004485d4, str="<frame_end>", s_frame_end>_004485d4+1, str="frame_end>"
00411eea  0f85d0e5ffff              JNZ LAB_004104c0
LAB_00411ef0:
00411ef0  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411ef4  8bc8                      MOV ECX,EAX
00411ef6  69c978010000              IMUL ECX,ECX,0x178
00411efc  03cd                      ADD ECX,EBP
00411efe  83b9cc08000000            CMP dword ptr [ECX + 0x8cc],0x0
00411f05  0f8ea7010000              JLE LAB_004120b2
00411f0b  8b91d4080000              MOV EDX,dword ptr [ECX + 0x8d4]
00411f11  8b4204                    MOV EAX,dword ptr [EDX + 0x4]
00411f14  8981dc080000              MOV dword ptr [ECX + 0x8dc],EAX
00411f1a  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411f1e  69c978010000              IMUL ECX,ECX,0x178
00411f24  8b9429d4080000            MOV EDX,dword ptr [ECX + EBP*0x1 + 0x8d4]
00411f2b  8d0429                    LEA EAX,[ECX + EBP*0x1]
00411f2e  8b4a08                    MOV ECX,dword ptr [EDX + 0x8]
00411f31  8988e0080000              MOV dword ptr [EAX + 0x8e0],ECX
00411f37  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
00411f3b  69d278010000              IMUL EDX,EDX,0x178
00411f41  8b8c2ad4080000            MOV ECX,dword ptr [EDX + EBP*0x1 + 0x8d4]
00411f48  8d042a                    LEA EAX,[EDX + EBP*0x1]
00411f4b  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
00411f4e  035104                    ADD EDX,dword ptr [ECX + 0x4]
00411f51  8990e4080000              MOV dword ptr [EAX + 0x8e4],EDX
00411f57  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00411f5b  69c078010000              IMUL EAX,EAX,0x178
00411f61  8b8c28d4080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8d4]
00411f68  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
00411f6b  035108                    ADD EDX,dword ptr [ECX + 0x8]
00411f6e  03c5                      ADD EAX,EBP
00411f70  8990e8080000              MOV dword ptr [EAX + 0x8e8],EDX
00411f76  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
00411f7a  8bc1                      MOV EAX,ECX
00411f7c  69c078010000              IMUL EAX,EAX,0x178
00411f82  ba01000000                MOV EDX,0x1
00411f87  03c5                      ADD EAX,EBP
00411f89  3990cc080000              CMP dword ptr [EAX + 0x8cc],EDX
00411f8f  8954241c                  MOV dword ptr [ESP + 0x1c],EDX
00411f93  0f8ee6000000              JLE LAB_0041207f
00411f99  ba50000000                MOV EDX,0x50
00411f9e  8bff                      MOV EDI,EDI
LAB_00411fa0:
00411fa0  8bb0d4080000              MOV ESI,dword ptr [EAX + 0x8d4]
00411fa6  8b741604                  MOV ESI,dword ptr [ESI + EDX*0x1 + 0x4]
00411faa  3bb0dc080000              CMP ESI,dword ptr [EAX + 0x8dc]
00411fb0  7d0a                      JGE LAB_00411fbc
00411fb2  89b0dc080000              MOV dword ptr [EAX + 0x8dc],ESI
00411fb8  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
LAB_00411fbc:
00411fbc  8bc1                      MOV EAX,ECX
00411fbe  69c078010000              IMUL EAX,EAX,0x178
00411fc4  8bb428d4080000            MOV ESI,dword ptr [EAX + EBP*0x1 + 0x8d4]
00411fcb  8b741608                  MOV ESI,dword ptr [ESI + EDX*0x1 + 0x8]
00411fcf  03c5                      ADD EAX,EBP
00411fd1  3bb0e0080000              CMP ESI,dword ptr [EAX + 0x8e0]
00411fd7  7d0a                      JGE LAB_00411fe3
00411fd9  89b0e0080000              MOV dword ptr [EAX + 0x8e0],ESI
00411fdf  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
LAB_00411fe3:
00411fe3  8bc1                      MOV EAX,ECX
00411fe5  69c078010000              IMUL EAX,EAX,0x178
00411feb  8bb428d4080000            MOV ESI,dword ptr [EAX + EBP*0x1 + 0x8d4]
00411ff2  8b7c160c                  MOV EDI,dword ptr [ESI + EDX*0x1 + 0xc]
00411ff6  037c1604                  ADD EDI,dword ptr [ESI + EDX*0x1 + 0x4]
00411ffa  03c5                      ADD EAX,EBP
00411ffc  03f2                      ADD ESI,EDX
00411ffe  3bb8e4080000              CMP EDI,dword ptr [EAX + 0x8e4]
00412004  7e19                      JLE LAB_0041201f
00412006  8b88d4080000              MOV ECX,dword ptr [EAX + 0x8d4]
0041200c  8b74110c                  MOV ESI,dword ptr [ECX + EDX*0x1 + 0xc]
00412010  03ca                      ADD ECX,EDX
00412012  037104                    ADD ESI,dword ptr [ECX + 0x4]
00412015  89b0e4080000              MOV dword ptr [EAX + 0x8e4],ESI
0041201b  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
LAB_0041201f:
0041201f  8bc1                      MOV EAX,ECX
00412021  69c078010000              IMUL EAX,EAX,0x178
00412027  8bb428d4080000            MOV ESI,dword ptr [EAX + EBP*0x1 + 0x8d4]
0041202e  8b7c1610                  MOV EDI,dword ptr [ESI + EDX*0x1 + 0x10]
00412032  037c1608                  ADD EDI,dword ptr [ESI + EDX*0x1 + 0x8]
00412036  03c5                      ADD EAX,EBP
00412038  03f2                      ADD ESI,EDX
0041203a  3bb8e8080000              CMP EDI,dword ptr [EAX + 0x8e8]
00412040  7e19                      JLE LAB_0041205b
00412042  8b88d4080000              MOV ECX,dword ptr [EAX + 0x8d4]
00412048  8b741110                  MOV ESI,dword ptr [ECX + EDX*0x1 + 0x10]
0041204c  03ca                      ADD ECX,EDX
0041204e  037108                    ADD ESI,dword ptr [ECX + 0x8]
00412051  89b0e8080000              MOV dword ptr [EAX + 0x8e8],ESI
00412057  8b4c2418                  MOV ECX,dword ptr [ESP + 0x18]
LAB_0041205b:
0041205b  8b74241c                  MOV ESI,dword ptr [ESP + 0x1c]
0041205f  8bc1                      MOV EAX,ECX
00412061  69c078010000              IMUL EAX,EAX,0x178
00412067  83c601                    ADD ESI,0x1
0041206a  03c5                      ADD EAX,EBP
0041206c  83c250                    ADD EDX,0x50
0041206f  3bb0cc080000              CMP ESI,dword ptr [EAX + 0x8cc]
00412075  8974241c                  MOV dword ptr [ESP + 0x1c],ESI
00412079  0f8c21ffffff              JL LAB_00411fa0
LAB_0041207f:
0041207f  69c978010000              IMUL ECX,ECX,0x178
00412085  8b9429dc080000            MOV EDX,dword ptr [ECX + EBP*0x1 + 0x8dc]
0041208c  299429e4080000            SUB dword ptr [ECX + EBP*0x1 + 0x8e4],EDX
00412093  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00412097  03cd                      ADD ECX,EBP
00412099  69c078010000              IMUL EAX,EAX,0x178
0041209f  8b8c28e0080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8e0]
004120a6  03c5                      ADD EAX,EBP
004120a8  2988e8080000              SUB dword ptr [EAX + 0x8e8],ECX
004120ae  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
LAB_004120b2:
004120b2  8d5006                    LEA EDX,[EAX + 0x6]
004120b5  69d278010000              IMUL EDX,EDX,0x178
004120bb  833c2a00                  CMP dword ptr [EDX + EBP*0x1],0x0
004120bf  0f8eb2010000              JLE LAB_00412277
004120c5  69c078010000              IMUL EAX,EAX,0x178
004120cb  8b8c28d8080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8d8]
004120d2  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
004120d5  899428ec080000            MOV dword ptr [EAX + EBP*0x1 + 0x8ec],EDX
004120dc  03c5                      ADD EAX,EBP
004120de  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004120e2  69c078010000              IMUL EAX,EAX,0x178
004120e8  8b8c28d8080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8d8]
004120ef  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
004120f2  03c5                      ADD EAX,EBP
004120f4  8990f0080000              MOV dword ptr [EAX + 0x8f0],EDX
004120fa  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
004120fe  69c078010000              IMUL EAX,EAX,0x178
00412104  8b8c28d8080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8d8]
0041210b  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
0041210e  035104                    ADD EDX,dword ptr [ECX + 0x4]
00412111  03c5                      ADD EAX,EBP
00412113  8990f4080000              MOV dword ptr [EAX + 0x8f4],EDX
00412119  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041211d  69c078010000              IMUL EAX,EAX,0x178
00412123  8b8c28d8080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8d8]
0041212a  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0041212d  035108                    ADD EDX,dword ptr [ECX + 0x8]
00412130  03c5                      ADD EAX,EBP
00412132  8990f8080000              MOV dword ptr [EAX + 0x8f8],EDX
00412138  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
0041213c  8d4806                    LEA ECX,[EAX + 0x6]
0041213f  69c978010000              IMUL ECX,ECX,0x178
00412145  833c2901                  CMP dword ptr [ECX + EBP*0x1],0x1
00412149  c744241c01000000          MOV dword ptr [ESP + 0x1c],0x1
00412151  0f8eef000000              JLE LAB_00412246
00412157  b928000000                MOV ECX,0x28
0041215c  8d642400                  LEA ESP,[ESP]
LAB_00412160:
00412160  8bd0                      MOV EDX,EAX
00412162  69d278010000              IMUL EDX,EDX,0x178
00412168  8bb42ad8080000            MOV ESI,dword ptr [EDX + EBP*0x1 + 0x8d8]
0041216f  8b740e04                  MOV ESI,dword ptr [ESI + ECX*0x1 + 0x4]
00412173  03d5                      ADD EDX,EBP
00412175  3bb2ec080000              CMP ESI,dword ptr [EDX + 0x8ec]
0041217b  7d0a                      JGE LAB_00412187
0041217d  89b2ec080000              MOV dword ptr [EDX + 0x8ec],ESI
00412183  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
LAB_00412187:
00412187  8bd0                      MOV EDX,EAX
00412189  69d278010000              IMUL EDX,EDX,0x178
0041218f  8bb42ad8080000            MOV ESI,dword ptr [EDX + EBP*0x1 + 0x8d8]
00412196  8b740e08                  MOV ESI,dword ptr [ESI + ECX*0x1 + 0x8]
0041219a  03d5                      ADD EDX,EBP
0041219c  3bb2f0080000              CMP ESI,dword ptr [EDX + 0x8f0]
004121a2  7d0a                      JGE LAB_004121ae
004121a4  89b2f0080000              MOV dword ptr [EDX + 0x8f0],ESI
004121aa  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
LAB_004121ae:
004121ae  8bd0                      MOV EDX,EAX
004121b0  69d278010000              IMUL EDX,EDX,0x178
004121b6  8bb42ad8080000            MOV ESI,dword ptr [EDX + EBP*0x1 + 0x8d8]
004121bd  8b7c0e0c                  MOV EDI,dword ptr [ESI + ECX*0x1 + 0xc]
004121c1  037c0e04                  ADD EDI,dword ptr [ESI + ECX*0x1 + 0x4]
004121c5  03d5                      ADD EDX,EBP
004121c7  03f1                      ADD ESI,ECX
004121c9  3bbaf4080000              CMP EDI,dword ptr [EDX + 0x8f4]
004121cf  7e19                      JLE LAB_004121ea
004121d1  8b82d8080000              MOV EAX,dword ptr [EDX + 0x8d8]
004121d7  8b74080c                  MOV ESI,dword ptr [EAX + ECX*0x1 + 0xc]
004121db  03c1                      ADD EAX,ECX
004121dd  037004                    ADD ESI,dword ptr [EAX + 0x4]
004121e0  89b2f4080000              MOV dword ptr [EDX + 0x8f4],ESI
004121e6  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
LAB_004121ea:
004121ea  8bd0                      MOV EDX,EAX
004121ec  69d278010000              IMUL EDX,EDX,0x178
004121f2  8bb42ad8080000            MOV ESI,dword ptr [EDX + EBP*0x1 + 0x8d8]
004121f9  8b7c0e10                  MOV EDI,dword ptr [ESI + ECX*0x1 + 0x10]
004121fd  037c0e08                  ADD EDI,dword ptr [ESI + ECX*0x1 + 0x8]
00412201  03d5                      ADD EDX,EBP
00412203  03f1                      ADD ESI,ECX
00412205  3bbaf8080000              CMP EDI,dword ptr [EDX + 0x8f8]
0041220b  7e19                      JLE LAB_00412226
0041220d  8b82d8080000              MOV EAX,dword ptr [EDX + 0x8d8]
00412213  8b740810                  MOV ESI,dword ptr [EAX + ECX*0x1 + 0x10]
00412217  03c1                      ADD EAX,ECX
00412219  037008                    ADD ESI,dword ptr [EAX + 0x8]
0041221c  89b2f8080000              MOV dword ptr [EDX + 0x8f8],ESI
00412222  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
LAB_00412226:
00412226  8b54241c                  MOV EDX,dword ptr [ESP + 0x1c]
0041222a  8d7006                    LEA ESI,[EAX + 0x6]
0041222d  69f678010000              IMUL ESI,ESI,0x178
00412233  83c201                    ADD EDX,0x1
00412236  83c128                    ADD ECX,0x28
00412239  3b142e                    CMP EDX,dword ptr [ESI + EBP*0x1]
0041223c  8954241c                  MOV dword ptr [ESP + 0x1c],EDX
00412240  0f8c1affffff              JL LAB_00412160
LAB_00412246:
00412246  69c078010000              IMUL EAX,EAX,0x178
0041224c  8b8c28ec080000            MOV ECX,dword ptr [EAX + EBP*0x1 + 0x8ec]
00412253  298c28f4080000            SUB dword ptr [EAX + EBP*0x1 + 0x8f4],ECX
0041225a  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
0041225e  03c5                      ADD EAX,EBP
00412260  69d278010000              IMUL EDX,EDX,0x178
00412266  8b8c2af0080000            MOV ECX,dword ptr [EDX + EBP*0x1 + 0x8f0]
0041226d  298c2af8080000            SUB dword ptr [EDX + EBP*0x1 + 0x8f8],ECX
00412274  8d042a                    LEA EAX,[EDX + EBP*0x1]
LAB_00412277:
00412277  8b542414                  MOV EDX,dword ptr [ESP + 0x14]
0041227b  52                        PUSH EDX
0041227c  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
00412282  83c404                    ADD ESP,0x4
00412285  85c0                      TEST EAX,EAX
00412287  0f84c3ceffff              JZ LAB_0040f150
LAB_0041228d:
0041228d  8b442414                  MOV EAX,dword ptr [ESP + local_4e8]
00412291  8b3d84714400              MOV EDI,dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
00412297  50                        PUSH EAX
00412298  ffd7                      CALL EDI
0041229a  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0041229f  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
004122a4  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
004122aa  8bf0                      MOV ESI,EAX
004122ac  68587a4400                PUSH s_Do_not_erase_this_file._00447a57+1  ; s_Do_not_erase_this_file._00447a57+1, str="Do not erase this file."
004122b1  56                        PUSH ESI
004122b2  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
004122b8  56                        PUSH ESI
004122b9  ffd7                      CALL EDI
004122bb  83c418                    ADD ESP,0x18
004122be  8bc5                      MOV EAX,EBP
004122c0  8b8c24f0040000            MOV ECX,dword ptr [ESP + 0x4f0]
004122c7  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
004122ce  59                        POP ECX
004122cf  5f                        POP EDI
004122d0  5e                        POP ESI
004122d1  5d                        POP EBP
004122d2  5b                        POP EBX
004122d3  8b8c24d8040000            MOV ECX,dword ptr [ESP + 0x4d8]
004122da  33cc                      XOR ECX,ESP
004122dc  e8d12d0300                CALL __security_check_cookie  ; __security_check_cookie
004122e1  81c4e8040000              ADD ESP,0x4e8
004122e7  c21000                    RET 0x10
