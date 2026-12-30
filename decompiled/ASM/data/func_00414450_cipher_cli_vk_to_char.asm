; Function: cipher_cli_vk_to_char (FUN_00414450)
; Entry: 0x00414450
; Size: 606 bytes

FUN_00414450:
00414450  53                        PUSH EBX
00414451  8b5c2408                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00414455  32c0                      XOR AL,AL
00414457  83fb20                    CMP EBX,0x20
0041445a  7504                      JNZ LAB_00414460
0041445c  8ac3                      MOV AL,BL
0041445e  5b                        POP EBX
0041445f  c3                        RET
LAB_00414460:
00414460  8d4bbf                    LEA ECX,[EBX + -0x41]
00414463  83f919                    CMP ECX,0x19
00414466  56                        PUSH ESI
00414467  772f                      JA LAB_00414498
00414469  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00414470  8b35e8714400              MOV ESI,dword ptr [PTR_GetKeyState_004471e8]  ; PTR_GetKeyState_004471e8
00414476  7509                      JNZ LAB_00414481
00414478  6a14                      PUSH 0x14
0041447a  ffd6                      CALL ESI
0041447c  6685c0                    TEST AX,AX
0041447f  7412                      JZ LAB_00414493
LAB_00414481:
00414481  6a14                      PUSH 0x14
00414483  ffd6                      CALL ESI
00414485  6685c0                    TEST AX,AX
00414488  7e7d                      JLE LAB_00414507
0041448a  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00414491  7474                      JZ LAB_00414507
LAB_00414493:
00414493  5e                        POP ESI
00414494  8ac3                      MOV AL,BL
00414496  5b                        POP EBX
00414497  c3                        RET
LAB_00414498:
00414498  8d53a0                    LEA EDX,[EBX + -0x60]
0041449b  83fa09                    CMP EDX,0x9
0041449e  7708                      JA LAB_004144a8
004144a0  80eb30                    SUB BL,0x30
004144a3  5e                        POP ESI
004144a4  8ac3                      MOV AL,BL
004144a6  5b                        POP EBX
004144a7  c3                        RET
LAB_004144a8:
004144a8  83fb6b                    CMP EBX,0x6b
004144ab  0f8480000000              JZ LAB_00414531
004144b1  83fb6d                    CMP EBX,0x6d
004144b4  0f846d010000              JZ LAB_00414627
004144ba  83fb6a                    CMP EBX,0x6a
004144bd  0f8433010000              JZ LAB_004145f6
004144c3  83fb6f                    CMP EBX,0x6f
004144c6  0f84d0010000              JZ LAB_0041469c
004144cc  83fb6e                    CMP EBX,0x6e
004144cf  0f84ba010000              JZ LAB_0041468f
004144d5  8d4bbf                    LEA ECX,[EBX + -0x41]
004144d8  83f919                    CMP ECX,0x19
004144db  7732                      JA LAB_0041450f
004144dd  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
004144e4  8b35e8714400              MOV ESI,dword ptr [PTR_GetKeyState_004471e8]  ; PTR_GetKeyState_004471e8
004144ea  7509                      JNZ LAB_004144f5
004144ec  6a14                      PUSH 0x14
004144ee  ffd6                      CALL ESI
004144f0  6685c0                    TEST AX,AX
004144f3  7415                      JZ LAB_0041450a
LAB_004144f5:
004144f5  6a14                      PUSH 0x14
004144f7  ffd6                      CALL ESI
004144f9  6685c0                    TEST AX,AX
004144fc  7e09                      JLE LAB_00414507
004144fe  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00414505  7503                      JNZ LAB_0041450a
LAB_00414507:
00414507  80c320                    ADD BL,0x20
LAB_0041450a:
0041450a  5e                        POP ESI
0041450b  8ac3                      MOV AL,BL
0041450d  5b                        POP EBX
0041450e  c3                        RET
LAB_0041450f:
0041450f  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00414516  0f85f7000000              JNZ LAB_00414613
0041451c  81fbbd000000              CMP EBX,0xbd
00414522  7505                      JNZ LAB_00414529
00414524  5e                        POP ESI
00414525  b05f                      MOV AL,0x5f
00414527  5b                        POP EBX
00414528  c3                        RET
LAB_00414529:
00414529  81fbbb000000              CMP EBX,0xbb
0041452f  7505                      JNZ LAB_00414536
LAB_00414531:
00414531  5e                        POP ESI
00414532  b02b                      MOV AL,0x2b
00414534  5b                        POP EBX
00414535  c3                        RET
LAB_00414536:
00414536  81fbdb000000              CMP EBX,0xdb
0041453c  7505                      JNZ LAB_00414543
0041453e  5e                        POP ESI
0041453f  b07b                      MOV AL,0x7b
00414541  5b                        POP EBX
00414542  c3                        RET
LAB_00414543:
00414543  81fbdd000000              CMP EBX,0xdd
00414549  7505                      JNZ LAB_00414550
0041454b  5e                        POP ESI
0041454c  b07d                      MOV AL,0x7d
0041454e  5b                        POP EBX
0041454f  c3                        RET
LAB_00414550:
00414550  81fbba000000              CMP EBX,0xba
00414556  7505                      JNZ LAB_0041455d
00414558  5e                        POP ESI
00414559  b03a                      MOV AL,0x3a
0041455b  5b                        POP EBX
0041455c  c3                        RET
LAB_0041455d:
0041455d  81fbde000000              CMP EBX,0xde
00414563  7505                      JNZ LAB_0041456a
00414565  5e                        POP ESI
00414566  b022                      MOV AL,0x22
00414568  5b                        POP EBX
00414569  c3                        RET
LAB_0041456a:
0041456a  81fbdc000000              CMP EBX,0xdc
00414570  7505                      JNZ LAB_00414577
00414572  5e                        POP ESI
00414573  b07c                      MOV AL,0x7c
00414575  5b                        POP EBX
00414576  c3                        RET
LAB_00414577:
00414577  81fbbc000000              CMP EBX,0xbc
0041457d  7505                      JNZ LAB_00414584
0041457f  5e                        POP ESI
00414580  b03c                      MOV AL,0x3c
00414582  5b                        POP EBX
00414583  c3                        RET
LAB_00414584:
00414584  81fbbe000000              CMP EBX,0xbe
0041458a  7505                      JNZ LAB_00414591
0041458c  5e                        POP ESI
0041458d  b03e                      MOV AL,0x3e
0041458f  5b                        POP EBX
00414590  c3                        RET
LAB_00414591:
00414591  81fbbf000000              CMP EBX,0xbf
00414597  7505                      JNZ LAB_0041459e
00414599  5e                        POP ESI
0041459a  b03f                      MOV AL,0x3f
0041459c  5b                        POP EBX
0041459d  c3                        RET
LAB_0041459e:
0041459e  81fbc0000000              CMP EBX,0xc0
004145a4  7505                      JNZ LAB_004145ab
004145a6  5e                        POP ESI
004145a7  b07e                      MOV AL,0x7e
004145a9  5b                        POP EBX
004145aa  c3                        RET
LAB_004145ab:
004145ab  83fb31                    CMP EBX,0x31
004145ae  7505                      JNZ LAB_004145b5
004145b0  5e                        POP ESI
004145b1  b021                      MOV AL,0x21
004145b3  5b                        POP EBX
004145b4  c3                        RET
LAB_004145b5:
004145b5  83fb32                    CMP EBX,0x32
004145b8  7505                      JNZ LAB_004145bf
004145ba  5e                        POP ESI
004145bb  b040                      MOV AL,0x40
004145bd  5b                        POP EBX
004145be  c3                        RET
LAB_004145bf:
004145bf  83fb33                    CMP EBX,0x33
004145c2  7505                      JNZ LAB_004145c9
004145c4  5e                        POP ESI
004145c5  b023                      MOV AL,0x23
004145c7  5b                        POP EBX
004145c8  c3                        RET
LAB_004145c9:
004145c9  83fb34                    CMP EBX,0x34
004145cc  7505                      JNZ LAB_004145d3
004145ce  5e                        POP ESI
004145cf  b024                      MOV AL,0x24
004145d1  5b                        POP EBX
004145d2  c3                        RET
LAB_004145d3:
004145d3  83fb35                    CMP EBX,0x35
004145d6  7505                      JNZ LAB_004145dd
004145d8  5e                        POP ESI
004145d9  b025                      MOV AL,0x25
004145db  5b                        POP EBX
004145dc  c3                        RET
LAB_004145dd:
004145dd  83fb36                    CMP EBX,0x36
004145e0  7505                      JNZ LAB_004145e7
004145e2  5e                        POP ESI
004145e3  b05e                      MOV AL,0x5e
004145e5  5b                        POP EBX
004145e6  c3                        RET
LAB_004145e7:
004145e7  83fb37                    CMP EBX,0x37
004145ea  7505                      JNZ LAB_004145f1
004145ec  5e                        POP ESI
004145ed  b026                      MOV AL,0x26
004145ef  5b                        POP EBX
004145f0  c3                        RET
LAB_004145f1:
004145f1  83fb38                    CMP EBX,0x38
004145f4  7505                      JNZ LAB_004145fb
LAB_004145f6:
004145f6  5e                        POP ESI
004145f7  b02a                      MOV AL,0x2a
004145f9  5b                        POP EBX
004145fa  c3                        RET
LAB_004145fb:
004145fb  83fb39                    CMP EBX,0x39
004145fe  7505                      JNZ LAB_00414605
00414600  5e                        POP ESI
00414601  b028                      MOV AL,0x28
00414603  5b                        POP EBX
00414604  c3                        RET
LAB_00414605:
00414605  83fb30                    CMP EBX,0x30
00414608  0f859d000000              JNZ LAB_004146ab
0041460e  5e                        POP ESI
0041460f  b029                      MOV AL,0x29
00414611  5b                        POP EBX
00414612  c3                        RET
LAB_00414613:
00414613  8d53d0                    LEA EDX,[EBX + -0x30]
00414616  83fa09                    CMP EDX,0x9
00414619  0f86ebfeffff              JBE LAB_0041450a
0041461f  81fbbd000000              CMP EBX,0xbd
00414625  7505                      JNZ LAB_0041462c
LAB_00414627:
00414627  5e                        POP ESI
00414628  b02d                      MOV AL,0x2d
0041462a  5b                        POP EBX
0041462b  c3                        RET
LAB_0041462c:
0041462c  81fbbb000000              CMP EBX,0xbb
00414632  7505                      JNZ LAB_00414639
00414634  5e                        POP ESI
00414635  b03d                      MOV AL,0x3d
00414637  5b                        POP EBX
00414638  c3                        RET
LAB_00414639:
00414639  81fbdb000000              CMP EBX,0xdb
0041463f  7505                      JNZ LAB_00414646
00414641  5e                        POP ESI
00414642  b05b                      MOV AL,0x5b
00414644  5b                        POP EBX
00414645  c3                        RET
LAB_00414646:
00414646  81fbdd000000              CMP EBX,0xdd
0041464c  7505                      JNZ LAB_00414653
0041464e  5e                        POP ESI
0041464f  b05d                      MOV AL,0x5d
00414651  5b                        POP EBX
00414652  c3                        RET
LAB_00414653:
00414653  81fbba000000              CMP EBX,0xba
00414659  7505                      JNZ LAB_00414660
0041465b  5e                        POP ESI
0041465c  b03b                      MOV AL,0x3b
0041465e  5b                        POP EBX
0041465f  c3                        RET
LAB_00414660:
00414660  81fbde000000              CMP EBX,0xde
00414666  7505                      JNZ LAB_0041466d
00414668  5e                        POP ESI
00414669  b027                      MOV AL,0x27
0041466b  5b                        POP EBX
0041466c  c3                        RET
LAB_0041466d:
0041466d  81fbdc000000              CMP EBX,0xdc
00414673  7505                      JNZ LAB_0041467a
00414675  5e                        POP ESI
00414676  b05c                      MOV AL,0x5c
00414678  5b                        POP EBX
00414679  c3                        RET
LAB_0041467a:
0041467a  81fbbc000000              CMP EBX,0xbc
00414680  7505                      JNZ LAB_00414687
00414682  5e                        POP ESI
00414683  b02c                      MOV AL,0x2c
00414685  5b                        POP EBX
00414686  c3                        RET
LAB_00414687:
00414687  81fbbe000000              CMP EBX,0xbe
0041468d  7505                      JNZ LAB_00414694
LAB_0041468f:
0041468f  5e                        POP ESI
00414690  b02e                      MOV AL,0x2e
00414692  5b                        POP EBX
00414693  c3                        RET
LAB_00414694:
00414694  81fbbf000000              CMP EBX,0xbf
0041469a  7505                      JNZ LAB_004146a1
LAB_0041469c:
0041469c  5e                        POP ESI
0041469d  b02f                      MOV AL,0x2f
0041469f  5b                        POP EBX
004146a0  c3                        RET
LAB_004146a1:
004146a1  81fbc0000000              CMP EBX,0xc0
004146a7  7502                      JNZ LAB_004146ab
004146a9  b060                      MOV AL,0x60
LAB_004146ab:
004146ab  5e                        POP ESI
004146ac  5b                        POP EBX
004146ad  c3                        RET
