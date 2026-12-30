; Function: firzen_fusion (FUN_004064d0)
; Entry: 0x004064d0
; Size: 1360 bytes

FUN_004064d0:
004064d0  83ec10                    SUB ESP,0x10
004064d3  d9ee                      FLDZ
004064d5  53                        PUSH EBX
004064d6  55                        PUSH EBP
004064d7  8be9                      MOV EBP,ECX
004064d9  56                        PUSH ESI
004064da  33c9                      XOR ECX,ECX
004064dc  57                        PUSH EDI
004064dd  894c2414                  MOV dword ptr [ESP + local_c],ECX
004064e1  8db594010000              LEA ESI,[EBP + 0x194]
LAB_004064e7:
004064e7  8b06                      MOV EAX,dword ptr [ESI]
004064e9  83b83803000000            CMP dword ptr [EAX + 0x338],0x0
004064f0  7e07                      JLE LAB_004064f9
004064f2  838038030000ff            ADD dword ptr [EAX + 0x338],-0x1
LAB_004064f9:
004064f9  8a5c2904                  MOV BL,byte ptr [ECX + EBP*0x1 + 0x4]
004064fd  80fb01                    CMP BL,0x1
00406500  0f85f9040000              JNZ LAB_004069ff
00406506  8b06                      MOV EAX,dword ptr [ESI]
00406508  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0040650e  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
00406514  83f907                    CMP ECX,0x7
00406517  7409                      JZ LAB_00406522
00406519  83f908                    CMP ECX,0x8
0040651c  0f85c3020000              JNZ LAB_004067e5
LAB_00406522:
00406522  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
00406528  85d2                      TEST EDX,EDX
0040652a  0f8eb5020000              JLE LAB_004067e5
00406530  8bc8                      MOV ECX,EAX
00406532  8b7970                    MOV EDI,dword ptr [ECX + 0x70]
00406535  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0040653b  69ff78010000              IMUL EDI,EDI,0x178
00406541  83bc0fac07000002          CMP dword ptr [EDI + ECX*0x1 + 0x7ac],0x2
00406549  0f8596020000              JNZ LAB_004067e5
0040654f  83b83803000000            CMP dword ptr [EAX + 0x338],0x0
00406556  0f8589020000              JNZ LAB_004067e5
0040655c  81fab1000000              CMP EDX,0xb1
00406562  7c0d                      JL LAB_00406571
00406564  833d2884450001            CMP dword ptr [DAT_00458428],0x1  ; DAT_00458428
0040656b  0f8574020000              JNZ LAB_004067e5
LAB_00406571:
00406571  33c0                      XOR EAX,EAX
00406573  89442410                  MOV dword ptr [ESP + local_10],EAX
00406577  8d8d94010000              LEA ECX,[EBP + 0x194]
LAB_0040657d:
0040657d  807c280401                CMP byte ptr [EAX + EBP*0x1 + 0x4],0x1
00406582  0f8541020000              JNZ LAB_004067c9
00406588  8b06                      MOV EAX,dword ptr [ESI]
0040658a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00406590  8b11                      MOV EDX,dword ptr [ECX]
00406592  8bba68030000              MOV EDI,dword ptr [EDX + 0x368]
00406598  bb0f000000                MOV EBX,0xf
0040659d  2b98f4060000              SUB EBX,dword ptr [EAX + 0x6f4]
004065a3  399ff4060000              CMP dword ptr [EDI + 0x6f4],EBX
004065a9  0f851a020000              JNZ LAB_004067c9
004065af  8b82fc020000              MOV EAX,dword ptr [EDX + 0x2fc]
004065b5  85c0                      TEST EAX,EAX
004065b7  8944241c                  MOV dword ptr [ESP + local_4],EAX
004065bb  0f8e08020000              JLE LAB_004067c9
004065c1  8b1e                      MOV EBX,dword ptr [ESI]
004065c3  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
004065c9  3b9a64030000              CMP EBX,dword ptr [EDX + 0x364]
004065cf  0f85f4010000              JNZ LAB_004067c9
004065d5  83ba3803000000            CMP dword ptr [EDX + 0x338],0x0
004065dc  0f85e7010000              JNZ LAB_004067c9
004065e2  3db1000000                CMP EAX,0xb1
004065e7  7c0d                      JL LAB_004065f6
004065e9  833d2884450001            CMP dword ptr [DAT_00458428],0x1  ; DAT_00458428
004065f0  0f85d3010000              JNZ LAB_004067c9
LAB_004065f6:
004065f6  8b4270                    MOV EAX,dword ptr [EDX + 0x70]
004065f9  85c0                      TEST EAX,EAX
004065fb  0f8cc8010000              JL LAB_004067c9
00406601  3d90010000                CMP EAX,0x190
00406606  0f8dbd010000              JGE LAB_004067c9
0040660c  69c078010000              IMUL EAX,EAX,0x178
00406612  8b8438ac070000            MOV EAX,dword ptr [EAX + EDI*0x1 + 0x7ac]
00406619  83f802                    CMP EAX,0x2
0040661c  741e                      JZ LAB_0040663c
0040661e  83f80e                    CMP EAX,0xe
00406621  0f84a2010000              JZ LAB_004067c9
00406627  837a1400                  CMP dword ptr [EDX + 0x14],0x0
0040662b  0f8598010000              JNZ LAB_004067c9
00406631  837c241009                CMP dword ptr [ESP + local_10],0x9
00406636  0f8e8d010000              JLE LAB_004067c9
LAB_0040663c:
0040663c  8b06                      MOV EAX,dword ptr [ESI]
0040663e  8b5810                    MOV EBX,dword ptr [EAX + 0x10]
00406641  8b7a10                    MOV EDI,dword ptr [EDX + 0x10]
00406644  8bc3                      MOV EAX,EBX
00406646  2bc7                      SUB EAX,EDI
00406648  50                        PUSH EAX
00406649  e892ceffff                CALL FUN_004034e0  ; FUN_004034e0
0040664e  83c404                    ADD ESP,0x4
00406651  83f832                    CMP EAX,0x32
00406654  0f8d6f010000              JGE LAB_004067c9
0040665a  8b06                      MOV EAX,dword ptr [ESI]
0040665c  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
0040665f  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
00406662  50                        PUSH EAX
00406663  e878ceffff                CALL FUN_004034e0  ; FUN_004034e0
00406668  83c404                    ADD ESP,0x4
0040666b  83f808                    CMP EAX,0x8
0040666e  0f8d55010000              JGE LAB_004067c9
00406674  3bdf                      CMP EBX,EDI
00406676  7f0b                      JG LAB_00406683
00406678  837c241009                CMP dword ptr [ESP + local_10],0x9
0040667d  0f8e46010000              JLE LAB_004067c9
LAB_00406683:
00406683  837c24140a                CMP dword ptr [ESP + local_c],0xa
00406688  0f8d3b010000              JGE LAB_004067c9
0040668e  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
00406694  8b828023d804              MOV EAX,dword ptr [EDX + 0x4d82380]
0040669a  33db                      XOR EBX,EBX
0040669c  85c0                      TEST EAX,EAX
0040669e  0f8e25010000              JLE LAB_004067c9
LAB_004066a4:
004066a4  8b3a                      MOV EDI,dword ptr [EDX]
004066a6  83bff406000033            CMP dword ptr [EDI + 0x6f4],0x33
004066ad  740f                      JZ LAB_004066be
004066af  83c301                    ADD EBX,0x1
004066b2  83c204                    ADD EDX,0x4
004066b5  3bd8                      CMP EBX,EAX
004066b7  7ceb                      JL LAB_004066a4
004066b9  e90b010000                JMP LAB_004067c9
LAB_004066be:
004066be  8b06                      MOV EAX,dword ptr [ESI]
004066c0  8b54241c                  MOV EDX,dword ptr [ESP + local_4]
004066c4  0190fc020000              ADD dword ptr [EAX + 0x2fc],EDX
004066ca  8b11                      MOV EDX,dword ptr [ECX]
004066cc  8b06                      MOV EAX,dword ptr [ESI]
004066ce  8b9200030000              MOV EDX,dword ptr [EDX + 0x300]
004066d4  019000030000              ADD dword ptr [EAX + 0x300],EDX
004066da  8b06                      MOV EAX,dword ptr [ESI]
004066dc  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
004066e2  3b9004030000              CMP EDX,dword ptr [EAX + 0x304]
004066e8  7e0c                      JLE LAB_004066f6
004066ea  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
004066f0  899000030000              MOV dword ptr [EAX + 0x300],EDX
LAB_004066f6:
004066f6  8b06                      MOV EAX,dword ptr [ESI]
004066f8  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
004066fe  3b9000030000              CMP EDX,dword ptr [EAX + 0x300]
00406704  7e0c                      JLE LAB_00406712
00406706  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
0040670c  8990fc020000              MOV dword ptr [EAX + 0x2fc],EDX
LAB_00406712:
00406712  8b06                      MOV EAX,dword ptr [ESI]
00406714  c7407022010000            MOV dword ptr [EAX + 0x70],0x122
0040671b  8b16                      MOV EDX,dword ptr [ESI]
0040671d  c7822803000001000000      MOV dword ptr [EDX + 0x328],0x1
00406727  8b06                      MOV EAX,dword ptr [ESI]
00406729  dd5040                    FST double ptr [EAX + 0x40]
0040672c  8b11                      MOV EDX,dword ptr [ECX]
0040672e  dd5248                    FST double ptr [EDX + 0x48]
00406731  8b01                      MOV EAX,dword ptr [ECX]
00406733  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00406736  8b3e                      MOV EDI,dword ptr [ESI]
00406738  034710                    ADD EAX,dword ptr [EDI + 0x10]
0040673b  99                        CDQ
0040673c  2bc2                      SUB EAX,EDX
0040673e  d1f8                      SAR EAX,0x1
00406740  894710                    MOV dword ptr [EDI + 0x10],EAX
00406743  8b11                      MOV EDX,dword ptr [ECX]
00406745  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00406748  8b3e                      MOV EDI,dword ptr [ESI]
0040674a  034718                    ADD EAX,dword ptr [EDI + 0x18]
0040674d  99                        CDQ
0040674e  2bc2                      SUB EAX,EDX
00406750  8b542410                  MOV EDX,dword ptr [ESP + local_10]
00406754  d1f8                      SAR EAX,0x1
00406756  894718                    MOV dword ptr [EDI + 0x18],EAX
00406759  8b06                      MOV EAX,dword ptr [ESI]
0040675b  db4010                    FILD dword ptr [EAX + 0x10]
0040675e  dd5858                    FSTP double ptr [EAX + 0x58]
00406761  8b06                      MOV EAX,dword ptr [ESI]
00406763  db4018                    FILD dword ptr [EAX + 0x18]
00406766  dd5868                    FSTP double ptr [EAX + 0x68]
00406769  8b06                      MOV EAX,dword ptr [ESI]
0040676b  89902c030000              MOV dword ptr [EAX + 0x32c],EDX
00406771  8b06                      MOV EAX,dword ptr [ESI]
00406773  c7803803000094110000      MOV dword ptr [EAX + 0x338],0x1194
0040677d  8b06                      MOV EAX,dword ptr [ESI]
0040677f  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
00406785  8bbff4060000              MOV EDI,dword ptr [EDI + 0x6f4]
0040678b  89b830030000              MOV dword ptr [EAX + 0x330],EDI
00406791  8b01                      MOV EAX,dword ptr [ECX]
00406793  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00406799  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0040679f  8b3e                      MOV EDI,dword ptr [ESI]
004067a1  898734030000              MOV dword ptr [EDI + 0x334],EAX
004067a7  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
004067ad  8b0498                    MOV EAX,dword ptr [EAX + EBX*0x4]
004067b0  8b3e                      MOV EDI,dword ptr [ESI]
004067b2  898768030000              MOV dword ptr [EDI + 0x368],EAX
004067b8  8b06                      MOV EAX,dword ptr [ESI]
004067ba  c78008030000f4010000      MOV dword ptr [EAX + 0x308],0x1f4
004067c4  c6442a0400                MOV byte ptr [EDX + EBP*0x1 + 0x4],0x0
LAB_004067c9:
004067c9  8b442410                  MOV EAX,dword ptr [ESP + local_10]
004067cd  83c001                    ADD EAX,0x1
004067d0  83c104                    ADD ECX,0x4
004067d3  83f814                    CMP EAX,0x14
004067d6  89442410                  MOV dword ptr [ESP + local_10],EAX
004067da  0f8c9dfdffff              JL LAB_0040657d
004067e0  e91a020000                JMP LAB_004069ff
LAB_004067e5:
004067e5  80fb01                    CMP BL,0x1
004067e8  0f8511020000              JNZ LAB_004069ff
004067ee  8b06                      MOV EAX,dword ptr [ESI]
004067f0  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004067f6  83b9f406000033            CMP dword ptr [ECX + 0x6f4],0x33
004067fd  0f85fc010000              JNZ LAB_004069ff
00406803  83b82803000001            CMP dword ptr [EAX + 0x328],0x1
0040680a  0f85ef010000              JNZ LAB_004069ff
00406810  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00406813  83f909                    CMP ECX,0x9
00406816  7c0c                      JL LAB_00406824
00406818  81f904010000              CMP ECX,0x104
0040681e  0f8edb010000              JLE LAB_004069ff
LAB_00406824:
00406824  83b83803000000            CMP dword ptr [EAX + 0x338],0x0
0040682b  0f8fce010000              JG LAB_004069ff
00406831  8bb82c030000              MOV EDI,dword ptr [EAX + 0x32c]
00406837  c78028030000ffffffff      MOV dword ptr [EAX + 0x328],0xffffffff
00406841  8b16                      MOV EDX,dword ptr [ESI]
00406843  c7823803000084030000      MOV dword ptr [EDX + 0x338],0x384
0040684d  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
00406853  33db                      XOR EBX,EBX
00406855  33c9                      XOR ECX,ECX
00406857  39988023d804              CMP dword ptr [EAX + 0x4d82380],EBX
0040685d  894c2410                  MOV dword ptr [ESP + local_10],ECX
00406861  0f8e8e000000              JLE LAB_004068f5
LAB_00406867:
00406867  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
0040686a  8b16                      MOV EDX,dword ptr [ESI]
0040686c  8b98f4060000              MOV EBX,dword ptr [EAX + 0x6f4]
00406872  3b9a30030000              CMP EBX,dword ptr [EDX + 0x330]
00406878  8944241c                  MOV dword ptr [ESP + local_4],EAX
0040687c  7508                      JNZ LAB_00406886
0040687e  898268030000              MOV dword ptr [EDX + 0x368],EAX
00406884  eb54                      JMP LAB_004068da
LAB_00406886:
00406886  3b9a34030000              CMP EBX,dword ptr [EDX + 0x334]
0040688c  754c                      JNZ LAB_004068da
0040688e  8b9cbd94010000            MOV EBX,dword ptr [EBP + EDI*0x4 + 0x194]
00406895  ddd8                      FSTP ST0
00406897  8bcb                      MOV ECX,EBX
00406899  e832f9ffff                CALL FUN_004061d0  ; FUN_004061d0
0040689e  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
004068a4  8b44241c                  MOV EAX,dword ptr [ESP + local_4]
004068a8  8b4c2410                  MOV ECX,dword ptr [ESP + local_10]
004068ac  898368030000              MOV dword ptr [EBX + 0x368],EAX
004068b2  8b8090000000              MOV EAX,dword ptr [EAX + 0x90]
004068b8  dd5b58                    FSTP double ptr [EBX + 0x58]
004068bb  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
004068c1  89831c030000              MOV dword ptr [EBX + 0x31c],EAX
004068c7  dd5b60                    FSTP double ptr [EBX + 0x60]
004068ca  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
004068d0  dd5b68                    FSTP double ptr [EBX + 0x68]
004068d3  c6442f0401                MOV byte ptr [EDI + EBP*0x1 + 0x4],0x1
004068d8  d9ee                      FLDZ
LAB_004068da:
004068da  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
004068e0  83c101                    ADD ECX,0x1
004068e3  3b888023d804              CMP ECX,dword ptr [EAX + 0x4d82380]
004068e9  894c2410                  MOV dword ptr [ESP + local_10],ECX
004068ed  0f8c74ffffff              JL LAB_00406867
004068f3  33db                      XOR EBX,EBX
LAB_004068f5:
004068f5  8b0e                      MOV ECX,dword ptr [ESI]
004068f7  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
004068fd  99                        CDQ
004068fe  2bc2                      SUB EAX,EDX
00406900  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00406907  d1f8                      SAR EAX,0x1
00406909  8982fc020000              MOV dword ptr [EDX + 0x2fc],EAX
0040690f  8b06                      MOV EAX,dword ptr [ESI]
00406911  8b8000030000              MOV EAX,dword ptr [EAX + 0x300]
00406917  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
0040691e  99                        CDQ
0040691f  2bc2                      SUB EAX,EDX
00406921  d1f8                      SAR EAX,0x1
00406923  898100030000              MOV dword ptr [ECX + 0x300],EAX
00406929  8b0e                      MOV ECX,dword ptr [ESI]
0040692b  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
00406931  99                        CDQ
00406932  2bc2                      SUB EAX,EDX
00406934  d1f8                      SAR EAX,0x1
00406936  8981fc020000              MOV dword ptr [ECX + 0x2fc],EAX
0040693c  8b0e                      MOV ECX,dword ptr [ESI]
0040693e  8b8100030000              MOV EAX,dword ptr [ECX + 0x300]
00406944  99                        CDQ
00406945  2bc2                      SUB EAX,EDX
00406947  d1f8                      SAR EAX,0x1
00406949  898100030000              MOV dword ptr [ECX + 0x300],EAX
0040694f  8b16                      MOV EDX,dword ptr [ESI]
00406951  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00406954  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0040695b  894810                    MOV dword ptr [EAX + 0x10],ECX
0040695e  8b16                      MOV EDX,dword ptr [ESI]
00406960  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
00406963  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0040696a  894818                    MOV dword ptr [EAX + 0x18],ECX
0040696d  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00406974  895a14                    MOV dword ptr [EDX + 0x14],EBX
00406977  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0040697e  db4010                    FILD dword ptr [EAX + 0x10]
00406981  dd5858                    FSTP double ptr [EAX + 0x58]
00406984  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0040698b  db4018                    FILD dword ptr [EAX + 0x18]
0040698e  dd5868                    FSTP double ptr [EAX + 0x68]
00406991  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00406998  dd5060                    FST double ptr [EAX + 0x60]
0040699b  8b0e                      MOV ECX,dword ptr [ESI]
0040699d  dd5140                    FST double ptr [ECX + 0x40]
004069a0  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
004069a7  dd5240                    FST double ptr [EDX + 0x40]
004069aa  8b06                      MOV EAX,dword ptr [ESI]
004069ac  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
004069b3  b101                      MOV CL,0x1
004069b5  2a8880000000              SUB CL,byte ptr [EAX + 0x80]
004069bb  b870000000                MOV EAX,0x70
004069c0  888a80000000              MOV byte ptr [EDX + 0x80],CL
004069c6  8b0e                      MOV ECX,dword ptr [ESI]
004069c8  894170                    MOV dword ptr [ECX + 0x70],EAX
004069cb  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
004069d2  894270                    MOV dword ptr [EDX + 0x70],EAX
004069d5  8b06                      MOV EAX,dword ptr [ESI]
004069d7  899808030000              MOV dword ptr [EAX + 0x308],EBX
004069dd  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
004069e4  899908030000              MOV dword ptr [ECX + 0x308],EBX
004069ea  8b16                      MOV EDX,dword ptr [ESI]
004069ec  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004069f3  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
004069f9  898864030000              MOV dword ptr [EAX + 0x364],ECX
LAB_004069ff:
004069ff  8b4c2414                  MOV ECX,dword ptr [ESP + local_c]
00406a03  83c101                    ADD ECX,0x1
00406a06  83c604                    ADD ESI,0x4
00406a09  83f914                    CMP ECX,0x14
00406a0c  894c2414                  MOV dword ptr [ESP + local_c],ECX
00406a10  0f8cd1faffff              JL LAB_004064e7
00406a16  5f                        POP EDI
00406a17  ddd8                      FSTP ST0
00406a19  5e                        POP ESI
00406a1a  5d                        POP EBP
00406a1b  5b                        POP EBX
00406a1c  83c410                    ADD ESP,0x10
00406a1f  c3                        RET
