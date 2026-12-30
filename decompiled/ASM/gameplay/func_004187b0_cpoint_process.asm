; Function: cpoint_process (FUN_004187b0)
; Entry: 0x004187b0
; Size: 1145 bytes

FUN_004187b0:
004187b0  83ec10                    SUB ESP,0x10
004187b3  53                        PUSH EBX
004187b4  55                        PUSH EBP
004187b5  56                        PUSH ESI
004187b6  33db                      XOR EBX,EBX
004187b8  8da994010000              LEA EBP,[ECX + 0x194]
004187be  57                        PUSH EDI
004187bf  895c2414                  MOV dword ptr [ESP + local_c],EBX
004187c3  896c241c                  MOV dword ptr [ESP + local_4],EBP
004187c7  eb07                      JMP LAB_004187d0
LAB_004187d0:
004187d0  807c190400                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x0
004187d5  0f8433040000              JZ LAB_00418c0e
004187db  8b4500                    MOV EAX,dword ptr [EBP]
004187de  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004187e1  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004187e7  69d278010000              IMUL EDX,EDX,0x178
004187ed  83bc022c08000001          CMP dword ptr [EDX + EAX*0x1 + 0x82c],0x1
004187f5  8dbc022c080000            LEA EDI,[EDX + EAX*0x1 + 0x82c]
004187fc  897c2410                  MOV dword ptr [ESP + local_10],EDI
00418800  0f8508040000              JNZ LAB_00418c0e
00418806  8b4500                    MOV EAX,dword ptr [EBP]
00418809  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0041880c  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418812  69d278010000              IMUL EDX,EDX,0x178
00418818  83bc02ac07000009          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x9
00418820  0f85e8030000              JNZ LAB_00418c0e
00418826  8b5500                    MOV EDX,dword ptr [EBP]
00418829  8bb28c000000              MOV ESI,dword ptr [EDX + 0x8c]
0041882f  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418836  399890000000              CMP dword ptr [EAX + 0x90],EBX
0041883c  0f85cc030000              JNZ LAB_00418c0e
00418842  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00418845  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041884b  69d278010000              IMUL EDX,EDX,0x178
00418851  83bc022c08000002          CMP dword ptr [EDX + EAX*0x1 + 0x82c],0x2
00418859  0f85af030000              JNZ LAB_00418c0e
0041885f  8b94b194010000            MOV EDX,dword ptr [ECX + ESI*0x4 + 0x194]
00418866  83bab400000000            CMP dword ptr [EDX + 0xb4],0x0
0041886d  7506                      JNZ LAB_00418875
0041886f  837f2c01                  CMP dword ptr [EDI + 0x2c],0x1
00418873  7406                      JZ LAB_0041887b
LAB_00418875:
00418875  837f2c00                  CMP dword ptr [EDI + 0x2c],0x0
00418879  7508                      JNZ LAB_00418883
LAB_0041887b:
0041887b  8bc2                      MOV EAX,EDX
0041887d  8b5714                    MOV EDX,dword ptr [EDI + 0x14]
00418880  895070                    MOV dword ptr [EAX + 0x70],EDX
LAB_00418883:
00418883  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
0041888a  83787000                  CMP dword ptr [EAX + 0x70],0x0
0041888e  7d1d                      JGE LAB_004188ad
00418890  b201                      MOV DL,0x1
00418892  2a9080000000              SUB DL,byte ptr [EAX + 0x80]
00418898  889080000000              MOV byte ptr [EAX + 0x80],DL
0041889e  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004188a5  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004188a8  f7da                      NEG EDX
004188aa  895070                    MOV dword ptr [EAX + 0x70],EDX
LAB_004188ad:
004188ad  8b470c                    MOV EAX,dword ptr [EDI + 0xc]
004188b0  85c0                      TEST EAX,EAX
004188b2  0f8438010000              JZ LAB_004189f0
004188b8  8b5500                    MOV EDX,dword ptr [EBP]
004188bb  83ba8800000000            CMP dword ptr [EDX + 0x88],0x0
004188c2  0f8528010000              JNZ LAB_004189f0
004188c8  85c0                      TEST EAX,EAX
004188ca  0f8e4d010000              JLE LAB_00418a1d
004188d0  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
004188d7  83bb4003000000            CMP dword ptr [EBX + 0x340],0x0
004188de  8bf8                      MOV EDI,EAX
004188e0  7e0c                      JLE LAB_004188ee
004188e2  6bc064                    IMUL EAX,EAX,0x64
004188e5  99                        CDQ
004188e6  f7bb40030000              IDIV dword ptr [EBX + 0x340]
004188ec  8bf8                      MOV EDI,EAX
LAB_004188ee:
004188ee  8b83fc020000              MOV EAX,dword ptr [EBX + 0x2fc]
004188f4  85c0                      TEST EAX,EAX
004188f6  7e52                      JLE LAB_0041894a
004188f8  3bf8                      CMP EDI,EAX
004188fa  7c4e                      JL LAB_0041894a
004188fc  83bbf4020000ff            CMP dword ptr [EBX + 0x2f4],-0x1
00418903  7545                      JNZ LAB_0041894a
00418905  8b4500                    MOV EAX,dword ptr [EBP]
00418908  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
0041890e  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
00418915  ba01000000                MOV EDX,0x1
0041891a  019058030000              ADD dword ptr [EAX + 0x358],EDX
00418920  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418927  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0041892d  85c0                      TEST EAX,EAX
0041892f  7e19                      JLE LAB_0041894a
00418931  83f803                    CMP EAX,0x3
00418934  7d14                      JGE LAB_0041894a
00418936  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
0041893d  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
00418943  011485601b4500            ADD dword ptr [EAX*0x4 + DAT_00451b60],EDX  ; DAT_00451b60
LAB_0041894a:
0041894a  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418951  29b8fc020000              SUB dword ptr [EAX + 0x2fc],EDI
00418957  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
0041895e  b855555555                MOV EAX,0x55555555
00418963  f7ef                      IMUL EDI
00418965  2bd7                      SUB EDX,EDI
00418967  d1fa                      SAR EDX,0x1
00418969  8bc2                      MOV EAX,EDX
0041896b  c1e81f                    SHR EAX,0x1f
0041896e  03c2                      ADD EAX,EDX
00418970  018300030000              ADD dword ptr [EBX + 0x300],EAX
00418976  8b5500                    MOV EDX,dword ptr [EBP]
00418979  c7828800000001000000      MOV dword ptr [EDX + 0x88],0x1
00418983  8b4500                    MOV EAX,dword ptr [EBP]
00418986  c780b400000002000000      MOV dword ptr [EAX + 0xb4],0x2
00418990  8b94b194010000            MOV EDX,dword ptr [ECX + ESI*0x4 + 0x194]
00418997  c782b4000000fdffffff      MOV dword ptr [EDX + 0xb4],0xfffffffd
004189a1  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004189a8  01b84c030000              ADD dword ptr [EAX + 0x34c],EDI
004189ae  8b4500                    MOV EAX,dword ptr [EBP]
004189b1  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
004189b7  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
004189be  01b848030000              ADD dword ptr [EAX + 0x348],EDI
004189c4  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004189cb  83b84403000000            CMP dword ptr [EAX + 0x344],0x0
004189d2  7e18                      JLE LAB_004189ec
004189d4  8bd0                      MOV EDX,EAX
004189d6  83ba4403000003            CMP dword ptr [EDX + 0x344],0x3
004189dd  7d0d                      JGE LAB_004189ec
004189df  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
004189e5  013c85681b4500            ADD dword ptr [EAX*0x4 + DAT_00451b68],EDI  ; DAT_00451b68
LAB_004189ec:
004189ec  8b7c2410                  MOV EDI,dword ptr [ESP + local_10]
LAB_004189f0:
004189f0  8b4500                    MOV EAX,dword ptr [EBP]
004189f3  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
004189fa  8bd0                      MOV EDX,EAX
004189fc  8b9a68030000              MOV EBX,dword ptr [EDX + 0x368]
00418a02  8b4270                    MOV EAX,dword ptr [EDX + 0x70]
00418a05  7553                      JNZ LAB_00418a5a
00418a07  69c078010000              IMUL EAX,EAX,0x178
00418a0d  03d8                      ADD EBX,EAX
00418a0f  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00418a12  2b83f4070000              SUB EAX,dword ptr [EBX + 0x7f4]
00418a18  034704                    ADD EAX,dword ptr [EDI + 0x4]
00418a1b  eb51                      JMP LAB_00418a6e
LAB_00418a1d:
00418a1d  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418a24  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
00418a27  0190fc020000              ADD dword ptr [EAX + 0x2fc],EDX
00418a2d  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
00418a30  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
00418a37  b856555555                MOV EAX,0x55555556
00418a3c  f7ea                      IMUL EDX
00418a3e  8bc2                      MOV EAX,EDX
00418a40  c1e81f                    SHR EAX,0x1f
00418a43  03c2                      ADD EAX,EDX
00418a45  018300030000              ADD dword ptr [EBX + 0x300],EAX
00418a4b  8b5500                    MOV EDX,dword ptr [EBP]
00418a4e  c7828800000001000000      MOV dword ptr [EDX + 0x88],0x1
00418a58  eb96                      JMP LAB_004189f0
LAB_00418a5a:
00418a5a  69c078010000              IMUL EAX,EAX,0x178
00418a60  03d8                      ADD EBX,EAX
00418a62  8b83f4070000              MOV EAX,dword ptr [EBX + 0x7f4]
00418a68  2b4704                    SUB EAX,dword ptr [EDI + 0x4]
00418a6b  034210                    ADD EAX,dword ptr [EDX + 0x10]
LAB_00418a6e:
00418a6e  8b5214                    MOV EDX,dword ptr [EDX + 0x14]
00418a71  2b93f8070000              SUB EDX,dword ptr [EBX + 0x7f8]
00418a77  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
00418a7e  035708                    ADD EDX,dword ptr [EDI + 0x8]
00418a81  8b7f14                    MOV EDI,dword ptr [EDI + 0x14]
00418a84  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00418a8a  69ff78010000              IMUL EDI,EDI,0x178
00418a90  8d9c1f2c080000            LEA EBX,[EDI + EBX*0x1 + 0x82c]
00418a97  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418a9e  80bf8000000000            CMP byte ptr [EDI + 0x80],0x0
00418aa5  895c2418                  MOV dword ptr [ESP + local_8],EBX
00418aa9  7557                      JNZ LAB_00418b02
00418aab  8b5f70                    MOV EBX,dword ptr [EDI + 0x70]
00418aae  8bbf68030000              MOV EDI,dword ptr [EDI + 0x368]
00418ab4  69db78010000              IMUL EBX,EBX,0x178
00418aba  8b9c3bf4070000            MOV EBX,dword ptr [EBX + EDI*0x1 + 0x7f4]
00418ac1  8b7c2418                  MOV EDI,dword ptr [ESP + local_8]
00418ac5  2b5f04                    SUB EBX,dword ptr [EDI + 0x4]
00418ac8  03d8                      ADD EBX,EAX
00418aca  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418ad1  895810                    MOV dword ptr [EAX + 0x10],EBX
00418ad4  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418adb  8b5870                    MOV EBX,dword ptr [EAX + 0x70]
00418ade  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418ae4  69db78010000              IMUL EBX,EBX,0x178
00418aea  8b9c03f8070000            MOV EBX,dword ptr [EBX + EAX*0x1 + 0x7f8]
00418af1  2b5f08                    SUB EBX,dword ptr [EDI + 0x8]
00418af4  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418afb  03da                      ADD EBX,EDX
00418afd  895814                    MOV dword ptr [EAX + 0x14],EBX
00418b00  eb52                      JMP LAB_00418b54
LAB_00418b02:
00418b02  8b6f70                    MOV EBP,dword ptr [EDI + 0x70]
00418b05  8bbf68030000              MOV EDI,dword ptr [EDI + 0x368]
00418b0b  69ed78010000              IMUL EBP,EBP,0x178
00418b11  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
00418b14  2b9c2ff4070000            SUB EBX,dword ptr [EDI + EBP*0x1 + 0x7f4]
00418b1b  8b6c241c                  MOV EBP,dword ptr [ESP + local_4]
00418b1f  03d8                      ADD EBX,EAX
00418b21  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418b28  895810                    MOV dword ptr [EAX + 0x10],EBX
00418b2b  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418b32  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418b35  8b9868030000              MOV EBX,dword ptr [EAX + 0x368]
00418b3b  69ff78010000              IMUL EDI,EDI,0x178
00418b41  8bbc1ff8070000            MOV EDI,dword ptr [EDI + EBX*0x1 + 0x7f8]
00418b48  8b5c2418                  MOV EBX,dword ptr [ESP + local_8]
00418b4c  2b7b08                    SUB EDI,dword ptr [EBX + 0x8]
00418b4f  03fa                      ADD EDI,EDX
00418b51  897814                    MOV dword ptr [EAX + 0x14],EDI
LAB_00418b54:
00418b54  8b5500                    MOV EDX,dword ptr [EBP]
00418b57  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00418b5a  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418b61  895018                    MOV dword ptr [EAX + 0x18],EDX
00418b64  8b442410                  MOV EAX,dword ptr [ESP + local_10]
00418b68  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00418b6b  99                        CDQ
00418b6c  bf0a000000                MOV EDI,0xa
00418b71  f7ff                      IDIV EDI
00418b73  8b5c2414                  MOV EBX,dword ptr [ESP + local_c]
00418b77  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418b7e  85d2                      TEST EDX,EDX
00418b80  7411                      JZ LAB_00418b93
00418b82  83401801                  ADD dword ptr [EAX + 0x18],0x1
00418b86  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418b8d  834014ff                  ADD dword ptr [EAX + 0x14],-0x1
00418b91  eb0f                      JMP LAB_00418ba2
LAB_00418b93:
00418b93  834018ff                  ADD dword ptr [EAX + 0x18],-0x1
00418b97  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418b9e  83401401                  ADD dword ptr [EAX + 0x14],0x1
LAB_00418ba2:
00418ba2  8b542410                  MOV EDX,dword ptr [ESP + local_10]
00418ba6  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
00418ba9  b867666666                MOV EAX,0x66666667
00418bae  f7ea                      IMUL EDX
00418bb0  c1fa02                    SAR EDX,0x2
00418bb3  8bc2                      MOV EAX,EDX
00418bb5  c1e81f                    SHR EAX,0x1f
00418bb8  03c2                      ADD EAX,EDX
00418bba  83f801                    CMP EAX,0x1
00418bbd  750b                      JNZ LAB_00418bca
00418bbf  8b4500                    MOV EAX,dword ptr [EBP]
00418bc2  8a8080000000              MOV AL,byte ptr [EAX + 0x80]
00418bc8  eb10                      JMP LAB_00418bda
LAB_00418bca:
00418bca  83f802                    CMP EAX,0x2
00418bcd  7518                      JNZ LAB_00418be7
00418bcf  8b5500                    MOV EDX,dword ptr [EBP]
00418bd2  b001                      MOV AL,0x1
00418bd4  2a8280000000              SUB AL,byte ptr [EDX + 0x80]
LAB_00418bda:
00418bda  8b94b194010000            MOV EDX,dword ptr [ECX + ESI*0x4 + 0x194]
00418be1  888280000000              MOV byte ptr [EDX + 0x80],AL
LAB_00418be7:
00418be7  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418bee  db4018                    FILD dword ptr [EAX + 0x18]
00418bf1  dd5868                    FSTP double ptr [EAX + 0x68]
00418bf4  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418bfb  db4010                    FILD dword ptr [EAX + 0x10]
00418bfe  dd5858                    FSTP double ptr [EAX + 0x58]
00418c01  8bb4b194010000            MOV ESI,dword ptr [ECX + ESI*0x4 + 0x194]
00418c08  db4614                    FILD dword ptr [ESI + 0x14]
00418c0b  dd5e60                    FSTP double ptr [ESI + 0x60]
LAB_00418c0e:
00418c0e  83c301                    ADD EBX,0x1
00418c11  83c504                    ADD EBP,0x4
00418c14  81fb90010000              CMP EBX,0x190
00418c1a  895c2414                  MOV dword ptr [ESP + local_c],EBX
00418c1e  896c241c                  MOV dword ptr [ESP + local_4],EBP
00418c22  0f8ca8fbffff              JL LAB_004187d0
00418c28  5f                        POP EDI
00418c29  5e                        POP ESI
00418c2a  5d                        POP EBP
00418c2b  5b                        POP EBX
00418c2c  83c410                    ADD ESP,0x10
00418c2f  c3                        RET
