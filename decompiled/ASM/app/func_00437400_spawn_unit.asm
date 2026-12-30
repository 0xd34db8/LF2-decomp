; Function: spawn_unit (FUN_00437400)
; Entry: 0x00437400
; Size: 1112 bytes

FUN_00437400:
00437400  51                        PUSH ECX
00437401  53                        PUSH EBX
00437402  55                        PUSH EBP
00437403  56                        PUSH ESI
00437404  57                        PUSH EDI
00437405  8bf9                      MOV EDI,ECX
00437407  be14000000                MOV ESI,0x14
0043740c  8d642400                  LEA ESP,[ESP]
LAB_00437410:
00437410  807c370400                CMP byte ptr [EDI + ESI*0x1 + 0x4],0x0
00437415  8b5c2418                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00437419  750a                      JNZ LAB_00437425
0043741b  833cb5e014450000          CMP dword ptr [ESI*0x4 + 0x4514e0],0x0  ; DAT_00451530, DAT_00451534
00437423  741f                      JZ LAB_00437444
LAB_00437425:
00437425  83c601                    ADD ESI,0x1
00437428  81fe90010000              CMP ESI,0x190
0043742e  7ce0                      JL LAB_00437410
LAB_00437430:
00437430  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00437434  5f                        POP EDI
00437435  5e                        POP ESI
00437436  5d                        POP EBP
00437437  c744830cffffffff          MOV dword ptr [EBX + EAX*0x4 + 0xc],0xffffffff
0043743f  5b                        POP EBX
00437440  59                        POP ECX
00437441  c20800                    RET 0x8
LAB_00437444:
00437444  8b83b4000000              MOV EAX,dword ptr [EBX + 0xb4]
0043744a  8babac000000              MOV EBP,dword ptr [EBX + 0xac]
00437450  89442418                  MOV dword ptr [ESP + Stack[0x4]],EAX
00437454  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
00437459  83f8ff                    CMP EAX,-0x1
0043745c  7514                      JNZ LAB_00437472
0043745e  81fd2c010000              CMP EBP,0x12c
00437464  742c                      JZ LAB_00437492
00437466  db442418                  FILD dword ptr [ESP + Stack[0x4]]
0043746a  dc0da0794400              FMUL double ptr [DAT_004479a0]  ; DAT_004479a0
00437470  eb17                      JMP LAB_00437489
LAB_00437472:
00437472  83f802                    CMP EAX,0x2
00437475  751b                      JNZ LAB_00437492
00437477  81fd2c010000              CMP EBP,0x12c
0043747d  7413                      JZ LAB_00437492
0043747f  db442418                  FILD dword ptr [ESP + Stack[0x4]]
00437483  dc0d289d4400              FMUL double ptr [DAT_00449d28]  ; DAT_00449d28
LAB_00437489:
00437489  e842dc0000                CALL FUN_004450d0  ; FUN_004450d0
0043748e  89442418                  MOV dword ptr [ESP + Stack[0x4]],EAX
LAB_00437492:
00437492  81fde8030000              CMP EBP,0x3e8
00437498  756a                      JNZ LAB_00437504
0043749a  a14cd34400                MOV EAX,[DAT_0044d34c]  ; DAT_0044d34c
0043749f  83f80a                    CMP EAX,0xa
004374a2  7405                      JZ LAB_004374a9
004374a4  83f8ff                    CMP EAX,-0x1
004374a7  754a                      JNZ LAB_004374f3
LAB_004374a9:
004374a9  c744241032000000          MOV dword ptr [ESP + local_4],0x32
LAB_004374b1:
004374b1  6a0a                      PUSH 0xa
004374b3  680f010000                PUSH 0x10f
004374b8  e8b3fcfdff                CALL FUN_00417170  ; FUN_00417170
004374bd  6a0a                      PUSH 0xa
004374bf  6810010000                PUSH 0x110
004374c4  8be8                      MOV EBP,EAX
004374c6  e8a5fcfdff                CALL FUN_00417170  ; FUN_00417170
004374cb  8b148524d34400            MOV EDX,dword ptr [EAX*0x4 + DAT_0044d324]  ; DAT_0044d324
004374d2  8b0cad24d34400            MOV ECX,dword ptr [EBP*0x4 + DAT_0044d324]  ; DAT_0044d324
004374d9  83c410                    ADD ESP,0x10
004374dc  836c241001                SUB dword ptr [ESP + local_4],0x1
004374e1  8914ad24d34400            MOV dword ptr [EBP*0x4 + DAT_0044d324],EDX  ; DAT_0044d324
004374e8  890c8524d34400            MOV dword ptr [EAX*0x4 + DAT_0044d324],ECX  ; DAT_0044d324
004374ef  75c0                      JNZ LAB_004374b1
004374f1  33c0                      XOR EAX,EAX
LAB_004374f3:
004374f3  8b2c8524d34400            MOV EBP,dword ptr [EAX*0x4 + DAT_0044d324]  ; DAT_0044d324, DAT_0044d320
004374fa  83c001                    ADD EAX,0x1
004374fd  a34cd34400                MOV [DAT_0044d34c],EAX  ; DAT_0044d34c
00437502  eb54                      JMP LAB_00437558
LAB_00437504:
00437504  81fdb80b0000              CMP EBP,0xbb8
0043750a  7509                      JNZ LAB_00437515
0043750c  6a02                      PUSH 0x2
0043750e  6811010000                PUSH 0x111
00437513  eb36                      JMP LAB_0043754b
LAB_00437515:
00437515  81fdb90b0000              CMP EBP,0xbb9
0043751b  753b                      JNZ LAB_00437558
0043751d  6a07                      PUSH 0x7
0043751f  6812010000                PUSH 0x112
00437524  e847fcfdff                CALL FUN_00417170  ; FUN_00417170
00437529  83c408                    ADD ESP,0x8
0043752c  85c0                      TEST EAX,EAX
0043752e  7514                      JNZ LAB_00437544
00437530  8d6820                    LEA EBP,[EAX + 0x20]
00437533  8b442418                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00437537  8d0c8500000000            LEA ECX,[EAX*0x4 + 0x0]
0043753e  894c2418                  MOV dword ptr [ESP + Stack[0x4]],ECX
00437542  eb14                      JMP LAB_00437558
LAB_00437544:
00437544  6a02                      PUSH 0x2
00437546  6813010000                PUSH 0x113
LAB_0043754b:
0043754b  e820fcfdff                CALL FUN_00417170  ; FUN_00417170
00437550  8be8                      MOV EBP,EAX
00437552  83c408                    ADD ESP,0x8
00437555  83c51e                    ADD EBP,0x1e
LAB_00437558:
00437558  8b97d4070000              MOV EDX,dword ptr [EDI + 0x7d4]
0043755e  8b8a8023d804              MOV ECX,dword ptr [EDX + 0x4d82380]
00437564  33c0                      XOR EAX,EAX
00437566  85c9                      TEST ECX,ECX
00437568  0f8ec2feffff              JLE LAB_00437430
0043756e  89542410                  MOV dword ptr [ESP + local_4],EDX
LAB_00437572:
00437572  8b12                      MOV EDX,dword ptr [EDX]
00437574  39aaf4060000              CMP dword ptr [EDX + 0x6f4],EBP
0043757a  7426                      JZ LAB_004375a2
0043757c  8b542410                  MOV EDX,dword ptr [ESP + local_4]
00437580  83c001                    ADD EAX,0x1
00437583  83c204                    ADD EDX,0x4
00437586  3bc1                      CMP EAX,ECX
00437588  89542410                  MOV dword ptr [ESP + local_4],EDX
0043758c  7ce4                      JL LAB_00437572
0043758e  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00437592  5f                        POP EDI
00437593  5e                        POP ESI
00437594  5d                        POP EBP
00437595  c744830cffffffff          MOV dword ptr [EBX + EAX*0x4 + 0xc],0xffffffff
0043759d  5b                        POP EBX
0043759e  59                        POP ECX
0043759f  c20800                    RET 0x8
LAB_004375a2:
004375a2  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x8]]
004375a6  89748b0c                  MOV dword ptr [EBX + ECX*0x4 + 0xc],ESI
004375aa  c6443e0401                MOV byte ptr [ESI + EDI*0x1 + 0x4],0x1
004375af  8b97d4070000              MOV EDX,dword ptr [EDI + 0x7d4]
004375b5  8bacb794010000            MOV EBP,dword ptr [EDI + ESI*0x4 + 0x194]
004375bc  8b0482                    MOV EAX,dword ptr [EDX + EAX*0x4]
004375bf  8bcd                      MOV ECX,EBP
004375c1  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
004375c5  e806ecfcff                CALL FUN_004061d0  ; FUN_004061d0
004375ca  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
004375d0  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004375d4  898568030000              MOV dword ptr [EBP + 0x368],EAX
004375da  8b8890000000              MOV ECX,dword ptr [EAX + 0x90]
004375e0  dd5d58                    FSTP double ptr [EBP + 0x58]
004375e3  d9ee                      FLDZ
004375e5  898d1c030000              MOV dword ptr [EBP + 0x31c],ECX
004375eb  dd5d60                    FSTP double ptr [EBP + 0x60]
004375ee  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
004375f4  dd5d68                    FSTP double ptr [EBP + 0x68]
004375f7  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
004375fd  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
00437603  69d290090000              IMUL EDX,EDX,0x990
00437609  8b8c10b85dd404            MOV ECX,dword ptr [EAX + EDX*0x1 + 0x4d45db8]
00437610  2b8c10b45dd404            SUB ECX,dword ptr [EAX + EDX*0x1 + 0x4d45db4]
00437617  03c2                      ADD EAX,EDX
00437619  51                        PUSH ECX
0043761a  6814010000                PUSH 0x114
0043761f  e84cfbfdff                CALL FUN_00417170  ; FUN_00417170
00437624  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043762a  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
00437630  69d290090000              IMUL EDX,EDX,0x990
00437636  03840ab45dd404            ADD EAX,dword ptr [EDX + ECX*0x1 + 0x4d45db4]
0043763d  8b94b794010000            MOV EDX,dword ptr [EDI + ESI*0x4 + 0x194]
00437644  83c408                    ADD ESP,0x8
00437647  894218                    MOV dword ptr [EDX + 0x18],EAX
0043764a  81bbb000000018fcffff      CMP dword ptr [EBX + 0xb0],0xfffffc18
00437654  7424                      JZ LAB_0043767a
00437656  682c010000                PUSH 0x12c
0043765b  6815010000                PUSH 0x115
00437660  e80bfbfdff                CALL FUN_00417170  ; FUN_00417170
00437665  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
0043766c  83c408                    ADD ESP,0x8
0043766f  0383b0000000              ADD EAX,dword ptr [EBX + 0xb0]
00437675  894110                    MOV dword ptr [ECX + 0x10],EAX
00437678  eb5c                      JMP LAB_004376d6
LAB_0043767a:
0043767a  6a02                      PUSH 0x2
0043767c  6816010000                PUSH 0x116
00437681  e8eafafdff                CALL FUN_00417170  ; FUN_00417170
00437686  83c408                    ADD ESP,0x8
00437689  85c0                      TEST EAX,EAX
0043768b  682c010000                PUSH 0x12c
00437690  7526                      JNZ LAB_004376b8
00437692  6817010000                PUSH 0x117
00437697  e8d4fafdff                CALL FUN_00417170  ; FUN_00417170
0043769c  8b15b40b4500              MOV EDX,dword ptr [DAT_00450bb4]  ; DAT_00450bb4
004376a2  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
004376a9  8d841096000000            LEA EAX,[EAX + EDX*0x1 + 0x96]
004376b0  83c408                    ADD ESP,0x8
004376b3  894110                    MOV dword ptr [ECX + 0x10],EAX
004376b6  eb1e                      JMP LAB_004376d6
LAB_004376b8:
004376b8  6818010000                PUSH 0x118
004376bd  e8aefafdff                CALL FUN_00417170  ; FUN_00417170
004376c2  ba6affffff                MOV EDX,0xffffff6a
004376c7  83c408                    ADD ESP,0x8
004376ca  2bd0                      SUB EDX,EAX
004376cc  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
004376d3  895010                    MOV dword ptr [EAX + 0x10],EDX
LAB_004376d6:
004376d6  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
004376dd  8b93bc000000              MOV EDX,dword ptr [EBX + 0xbc]
004376e3  89910c030000              MOV dword ptr [ECX + 0x30c],EDX
004376e9  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
004376f0  8b8bc0000000              MOV ECX,dword ptr [EBX + 0xc0]
004376f6  898814030000              MOV dword ptr [EAX + 0x314],ECX
004376fc  8b94b794010000            MOV EDX,dword ptr [EDI + ESI*0x4 + 0x194]
00437703  8b83c4000000              MOV EAX,dword ptr [EBX + 0xc4]
00437709  898210030000              MOV dword ptr [EDX + 0x310],EAX
0043770f  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
00437716  db4010                    FILD dword ptr [EAX + 0x10]
00437719  dd5858                    FSTP double ptr [EAX + 0x58]
0043771c  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
00437723  db4018                    FILD dword ptr [EAX + 0x18]
00437726  dd5868                    FSTP double ptr [EAX + 0x68]
00437729  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
00437730  8b442418                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00437734  c78108030000f4010000      MOV dword ptr [ECX + 0x308],0x1f4
0043773e  8b94b794010000            MOV EDX,dword ptr [EDI + ESI*0x4 + 0x194]
00437745  898200030000              MOV dword ptr [EDX + 0x300],EAX
0043774b  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
00437752  8981fc020000              MOV dword ptr [ECX + 0x2fc],EAX
00437758  8b94b794010000            MOV EDX,dword ptr [EDI + ESI*0x4 + 0x194]
0043775f  898204030000              MOV dword ptr [EDX + 0x304],EAX
00437765  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
0043776c  89b054030000              MOV dword ptr [EAX + 0x354],ESI
00437772  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
00437779  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043777f  8b89f8060000              MOV ECX,dword ptr [ECX + 0x6f8]
00437785  33d2                      XOR EDX,EDX
00437787  3bca                      CMP ECX,EDX
00437789  7432                      JZ LAB_004377bd
0043778b  83f905                    CMP ECX,0x5
0043778e  742d                      JZ LAB_004377bd
00437790  895008                    MOV dword ptr [EAX + 0x8],EDX
00437793  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
0043779a  899064030000              MOV dword ptr [EAX + 0x364],EDX
004377a0  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
004377a7  c74114d4feffff            MOV dword ptr [ECX + 0x14],0xfffffed4
004377ae  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
004377b5  db4014                    FILD dword ptr [EAX + 0x14]
004377b8  dd5860                    FSTP double ptr [EAX + 0x60]
004377bb  eb70                      JMP LAB_0043782d
LAB_004377bd:
004377bd  c7400814000000            MOV dword ptr [EAX + 0x8],0x14
004377c4  8b15b40b4500              MOV EDX,dword ptr [DAT_00450bb4]  ; DAT_00450bb4
004377ca  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
004377d1  81c2e6fcffff              ADD EDX,0xfffffce6
004377d7  395010                    CMP dword ptr [EAX + 0x10],EDX
004377da  0f9fc1                    SETG CL
004377dd  888880000000              MOV byte ptr [EAX + 0x80],CL
004377e3  8b94b794010000            MOV EDX,dword ptr [EDI + ESI*0x4 + 0x194]
004377ea  8b83c8000000              MOV EAX,dword ptr [EBX + 0xc8]
004377f0  894270                    MOV dword ptr [EDX + 0x70],EAX
004377f3  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
004377fa  c7816403000005000000      MOV dword ptr [ECX + 0x364],0x5
00437804  8b83cc000000              MOV EAX,dword ptr [EBX + 0xcc]
0043780a  8b94b794010000            MOV EDX,dword ptr [EDI + ESI*0x4 + 0x194]
00437811  894214                    MOV dword ptr [EDX + 0x14],EAX
00437814  8b84b794010000            MOV EAX,dword ptr [EDI + ESI*0x4 + 0x194]
0043781b  db4014                    FILD dword ptr [EAX + 0x14]
0043781e  dd5860                    FSTP double ptr [EAX + 0x60]
00437821  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
00437828  d9ee                      FLDZ
0043782a  dd5948                    FSTP double ptr [ECX + 0x48]
LAB_0043782d:
0043782d  8bb4b794010000            MOV ESI,dword ptr [EDI + ESI*0x4 + 0x194]
00437834  8b9668030000              MOV EDX,dword ptr [ESI + 0x368]
0043783a  83baf40600007a            CMP dword ptr [EDX + 0x6f4],0x7a
00437841  750a                      JNZ LAB_0043784d
00437843  c786fc020000c8000000      MOV dword ptr [ESI + 0x2fc],0xc8
LAB_0043784d:
0043784d  830301                    ADD dword ptr [EBX],0x1
00437850  5f                        POP EDI
00437851  5e                        POP ESI
00437852  5d                        POP EBP
00437853  5b                        POP EBX
00437854  59                        POP ECX
00437855  c20800                    RET 0x8
