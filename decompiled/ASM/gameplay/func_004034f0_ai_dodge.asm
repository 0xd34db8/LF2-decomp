; Function: ai_dodge (FUN_004034f0)
; Entry: 0x004034f0
; Size: 1359 bytes

FUN_004034f0:
004034f0  53                        PUSH EBX
004034f1  55                        PUSH EBP
004034f2  56                        PUSH ESI
004034f3  57                        PUSH EDI
004034f4  8b7c2418                  MOV EDI,dword ptr [ESP + Stack[0x8]]
004034f8  8bf1                      MOV ESI,ECX
004034fa  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00403501  8b8568030000              MOV EAX,dword ptr [EBP + 0x368]
00403507  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0040350d  83f804                    CMP EAX,0x4
00403510  740a                      JZ LAB_0040351c
00403512  83f805                    CMP EAX,0x5
00403515  7405                      JZ LAB_0040351c
00403517  83f81f                    CMP EAX,0x1f
0040351a  7505                      JNZ LAB_00403521
LAB_0040351c:
0040351c  83f824                    CMP EAX,0x24
0040351f  746e                      JZ LAB_0040358f
LAB_00403521:
00403521  8bdd                      MOV EBX,EBP
00403523  dd4340                    FLD double ptr [EBX + 0x40]
00403526  e8a51b0400                CALL FUN_004450d0  ; FUN_004450d0
0040352b  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0040352f  8b8c8e94010000            MOV ECX,dword ptr [ESI + ECX*0x4 + 0x194]
00403536  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
00403539  03c0                      ADD EAX,EAX
0040353b  2bd0                      SUB EDX,EAX
0040353d  2b5310                    SUB EDX,dword ptr [EBX + 0x10]
00403540  52                        PUSH EDX
00403541  e89affffff                CALL FUN_004034e0  ; FUN_004034e0
00403546  83c404                    ADD ESP,0x4
00403549  83f850                    CMP EAX,0x50
0040354c  7d41                      JGE LAB_0040358f
0040354e  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
00403551  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
00403554  50                        PUSH EAX
00403555  e886ffffff                CALL FUN_004034e0  ; FUN_004034e0
0040355a  83c404                    ADD ESP,0x4
0040355d  83f805                    CMP EAX,0x5
00403560  7d2d                      JGE LAB_0040358f
00403562  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00403568  83c103                    ADD ECX,0x3
0040356b  51                        PUSH ECX
0040356c  6a37                      PUSH 0x37
0040356e  e8fd3b0100                CALL FUN_00417170  ; FUN_00417170
00403573  83c408                    ADD ESP,0x8
00403576  85c0                      TEST EAX,EAX
00403578  7515                      JNZ LAB_0040358f
0040357a  837c24200e                CMP dword ptr [ESP + Stack[0x10]],0xe
0040357f  740e                      JZ LAB_0040358f
00403581  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00403588  c682d100000001            MOV byte ptr [EDX + 0xd1],0x1
LAB_0040358f:
0040358f  837c242800                CMP dword ptr [ESP + Stack[0x18]],0x0
00403594  741e                      JZ LAB_004035b4
00403596  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040359a  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004035a1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004035a8  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
004035ab  3b4210                    CMP EAX,dword ptr [EDX + 0x10]
004035ae  0f8f84040000              JG LAB_00403a38
LAB_004035b4:
004035b4  837c242c00                CMP dword ptr [ESP + Stack[0x1c]],0x0
004035b9  741e                      JZ LAB_004035d9
004035bb  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x4]]
004035bf  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
004035c6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004035cd  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
004035d0  3b4810                    CMP ECX,dword ptr [EAX + 0x10]
004035d3  0f8c5f040000              JL LAB_00403a38
LAB_004035d9:
004035d9  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
004035df  83c201                    ADD EDX,0x1
004035e2  52                        PUSH EDX
004035e3  6a38                      PUSH 0x38
004035e5  e8863b0100                CALL FUN_00417170  ; FUN_00417170
004035ea  83c408                    ADD ESP,0x8
004035ed  85c0                      TEST EAX,EAX
004035ef  0f8543040000              JNZ LAB_00403a38
004035f5  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
004035fc  8b8568030000              MOV EAX,dword ptr [EBP + 0x368]
00403602  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
00403608  83f802                    CMP EAX,0x2
0040360b  7431                      JZ LAB_0040363e
0040360d  83f804                    CMP EAX,0x4
00403610  742c                      JZ LAB_0040363e
00403612  83f806                    CMP EAX,0x6
00403615  7427                      JZ LAB_0040363e
00403617  83f809                    CMP EAX,0x9
0040361a  7422                      JZ LAB_0040363e
0040361c  83f80a                    CMP EAX,0xa
0040361f  741d                      JZ LAB_0040363e
00403621  83f80b                    CMP EAX,0xb
00403624  7418                      JZ LAB_0040363e
00403626  83f808                    CMP EAX,0x8
00403629  7413                      JZ LAB_0040363e
0040362b  83f807                    CMP EAX,0x7
0040362e  740e                      JZ LAB_0040363e
00403630  83f821                    CMP EAX,0x21
00403633  7409                      JZ LAB_0040363e
00403635  83f822                    CMP EAX,0x22
00403638  0f85aa000000              JNZ LAB_004036e8
LAB_0040363e:
0040363e  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00403642  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00403649  dd4340                    FLD double ptr [EBX + 0x40]
0040364c  e87f1a0400                CALL FUN_004450d0  ; FUN_004450d0
00403651  8b5310                    MOV EDX,dword ptr [EBX + 0x10]
00403654  8b5d10                    MOV EBX,dword ptr [EBP + 0x10]
00403657  8d0442                    LEA EAX,[EDX + EAX*0x2]
0040365a  2bc3                      SUB EAX,EBX
0040365c  50                        PUSH EAX
0040365d  e87efeffff                CALL FUN_004034e0  ; FUN_004034e0
00403662  83c404                    ADD ESP,0x4
00403665  83f864                    CMP EAX,0x64
00403668  7e7e                      JLE LAB_004036e8
0040366a  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0040366e  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00403675  dd4040                    FLD double ptr [EAX + 0x40]
00403678  89442418                  MOV dword ptr [ESP + Stack[0x8]],EAX
0040367c  e84f1a0400                CALL FUN_004450d0  ; FUN_004450d0
00403681  8b542418                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00403685  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00403688  8d1441                    LEA EDX,[ECX + EAX*0x2]
0040368b  2bd3                      SUB EDX,EBX
0040368d  52                        PUSH EDX
0040368e  e84dfeffff                CALL FUN_004034e0  ; FUN_004034e0
00403693  83c404                    ADD ESP,0x4
00403696  3d84030000                CMP EAX,0x384
0040369b  7d4b                      JGE LAB_004036e8
0040369d  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004036a1  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004036a8  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
004036ab  2b5518                    SUB EDX,dword ptr [EBP + 0x18]
004036ae  52                        PUSH EDX
004036af  e82cfeffff                CALL FUN_004034e0  ; FUN_004034e0
004036b4  83c404                    ADD ESP,0x4
004036b7  83f805                    CMP EAX,0x5
004036ba  7d2c                      JGE LAB_004036e8
004036bc  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
004036c1  83c00a                    ADD EAX,0xa
004036c4  50                        PUSH EAX
004036c5  6a39                      PUSH 0x39
004036c7  e8a43a0100                CALL FUN_00417170  ; FUN_00417170
004036cc  83c408                    ADD ESP,0x8
004036cf  85c0                      TEST EAX,EAX
004036d1  7515                      JNZ LAB_004036e8
004036d3  837c24200e                CMP dword ptr [ESP + Stack[0x10]],0xe
004036d8  740e                      JZ LAB_004036e8
004036da  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004036e1  c681d300000001            MOV byte ptr [ECX + 0xd3],0x1
LAB_004036e8:
004036e8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004036ef  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
004036f5  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
004036fb  83f802                    CMP EAX,0x2
004036fe  7431                      JZ LAB_00403731
00403700  83f804                    CMP EAX,0x4
00403703  742c                      JZ LAB_00403731
00403705  83f806                    CMP EAX,0x6
00403708  7427                      JZ LAB_00403731
0040370a  83f809                    CMP EAX,0x9
0040370d  7422                      JZ LAB_00403731
0040370f  83f80a                    CMP EAX,0xa
00403712  741d                      JZ LAB_00403731
00403714  83f80b                    CMP EAX,0xb
00403717  7418                      JZ LAB_00403731
00403719  83f808                    CMP EAX,0x8
0040371c  7413                      JZ LAB_00403731
0040371e  83f807                    CMP EAX,0x7
00403721  740e                      JZ LAB_00403731
00403723  83f821                    CMP EAX,0x21
00403726  7409                      JZ LAB_00403731
00403728  83f822                    CMP EAX,0x22
0040372b  0f853a010000              JNZ LAB_0040386b
LAB_00403731:
00403731  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00403735  8bac8694010000            MOV EBP,dword ptr [ESI + EAX*0x4 + 0x194]
0040373c  dd4540                    FLD double ptr [EBP + 0x40]
0040373f  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
00403742  e889190400                CALL FUN_004450d0  ; FUN_004450d0
00403747  8b4d10                    MOV ECX,dword ptr [EBP + 0x10]
0040374a  8d1441                    LEA EDX,[ECX + EAX*0x2]
0040374d  2bd3                      SUB EDX,EBX
0040374f  52                        PUSH EDX
00403750  e88bfdffff                CALL FUN_004034e0  ; FUN_004034e0
00403755  83c404                    ADD ESP,0x4
00403758  83f85a                    CMP EAX,0x5a
0040375b  0f8e0a010000              JLE LAB_0040386b
00403761  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00403768  8a8a80000000              MOV CL,byte ptr [EDX + 0x80]
0040376e  84c9                      TEST CL,CL
00403770  7510                      JNZ LAB_00403782
00403772  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00403776  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
0040377d  395810                    CMP dword ptr [EAX + 0x10],EBX
00403780  7f1d                      JG LAB_0040379f
LAB_00403782:
00403782  80f901                    CMP CL,0x1
00403785  0f85e0000000              JNZ LAB_0040386b
0040378b  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0040378f  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00403796  395810                    CMP dword ptr [EAX + 0x10],EBX
00403799  0f8dcc000000              JGE LAB_0040386b
LAB_0040379f:
0040379f  8b4a70                    MOV ECX,dword ptr [EDX + 0x70]
004037a2  83f96e                    CMP ECX,0x6e
004037a5  740c                      JZ LAB_004037b3
004037a7  81f9eb000000              CMP ECX,0xeb
004037ad  0f8cb8000000              JL LAB_0040386b
LAB_004037b3:
004037b3  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
004037b6  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
004037b9  50                        PUSH EAX
004037ba  e821fdffff                CALL FUN_004034e0  ; FUN_004034e0
004037bf  83c404                    ADD ESP,0x4
004037c2  83f80d                    CMP EAX,0xd
004037c5  0f8da0000000              JGE LAB_0040386b
004037cb  837c24200e                CMP dword ptr [ESP + Stack[0x10]],0xe
004037d0  0f8495000000              JZ LAB_0040386b
004037d6  8bca                      MOV ECX,EDX
004037d8  c681c900000000            MOV byte ptr [ECX + 0xc9],0x0
004037df  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004037e6  c682c800000000            MOV byte ptr [EDX + 0xc8],0x0
004037ed  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004037f4  8b542414                  MOV EDX,dword ptr [ESP + Stack[0x4]]
004037f8  c680ca00000000            MOV byte ptr [EAX + 0xca],0x0
004037ff  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
00403806  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040380d  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00403810  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
00403813  7e0b                      JLE LAB_00403820
00403815  8bc1                      MOV EAX,ECX
00403817  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
0040381e  eb07                      JMP LAB_00403827
LAB_00403820:
00403820  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
LAB_00403827:
00403827  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040382e  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
00403834  83b8f406000022            CMP dword ptr [EAX + 0x6f4],0x22
0040383b  7520                      JNZ LAB_0040385d
0040383d  6a02                      PUSH 0x2
0040383f  6a3a                      PUSH 0x3a
00403841  e82a390100                CALL FUN_00417170  ; FUN_00417170
00403846  83c408                    ADD ESP,0x8
00403849  85c0                      TEST EAX,EAX
0040384b  7510                      JNZ LAB_0040385d
0040384d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403854  c681d200000001            MOV byte ptr [ECX + 0xd2],0x1
0040385b  eb0e                      JMP LAB_0040386b
LAB_0040385d:
0040385d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00403864  c682d100000001            MOV byte ptr [EDX + 0xd1],0x1
LAB_0040386b:
0040386b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403872  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00403878  83b9f406000001            CMP dword ptr [ECX + 0x6f4],0x1
0040387f  0f85a9000000              JNZ LAB_0040392e
00403885  8b542414                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00403889  8bac9694010000            MOV EBP,dword ptr [ESI + EDX*0x4 + 0x194]
00403890  dd4540                    FLD double ptr [EBP + 0x40]
00403893  8b5810                    MOV EBX,dword ptr [EAX + 0x10]
00403896  e835180400                CALL FUN_004450d0  ; FUN_004450d0
0040389b  8b4d10                    MOV ECX,dword ptr [EBP + 0x10]
0040389e  8d1441                    LEA EDX,[ECX + EAX*0x2]
004038a1  2bd3                      SUB EDX,EBX
004038a3  52                        PUSH EDX
004038a4  e837fcffff                CALL FUN_004034e0  ; FUN_004034e0
004038a9  83c404                    ADD ESP,0x4
004038ac  83f864                    CMP EAX,0x64
004038af  7e7d                      JLE LAB_0040392e
004038b1  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004038b5  8bac8694010000            MOV EBP,dword ptr [ESI + EAX*0x4 + 0x194]
004038bc  dd4540                    FLD double ptr [EBP + 0x40]
004038bf  e80c180400                CALL FUN_004450d0  ; FUN_004450d0
004038c4  8b4d10                    MOV ECX,dword ptr [EBP + 0x10]
004038c7  8d1441                    LEA EDX,[ECX + EAX*0x2]
004038ca  2bd3                      SUB EDX,EBX
004038cc  52                        PUSH EDX
004038cd  e80efcffff                CALL FUN_004034e0  ; FUN_004034e0
004038d2  83c404                    ADD ESP,0x4
004038d5  3d2c010000                CMP EAX,0x12c
004038da  7d52                      JGE LAB_0040392e
004038dc  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004038e0  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004038e7  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004038ee  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
004038f1  2b5018                    SUB EDX,dword ptr [EAX + 0x18]
004038f4  52                        PUSH EDX
004038f5  e8e6fbffff                CALL FUN_004034e0  ; FUN_004034e0
004038fa  83c404                    ADD ESP,0x4
004038fd  83f805                    CMP EAX,0x5
00403900  7d2c                      JGE LAB_0040392e
00403902  a118f64400                MOV EAX,[DAT_0044f618]  ; DAT_0044f618
00403907  83c00a                    ADD EAX,0xa
0040390a  50                        PUSH EAX
0040390b  6a3b                      PUSH 0x3b
0040390d  e85e380100                CALL FUN_00417170  ; FUN_00417170
00403912  83c408                    ADD ESP,0x8
00403915  85c0                      TEST EAX,EAX
00403917  7515                      JNZ LAB_0040392e
00403919  837c24200e                CMP dword ptr [ESP + Stack[0x10]],0xe
0040391e  740e                      JZ LAB_0040392e
00403920  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403927  c681d300000001            MOV byte ptr [ECX + 0xd3],0x1
LAB_0040392e:
0040392e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403935  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0040393b  83baf406000001            CMP dword ptr [EDX + 0x6f4],0x1
00403942  0f85f0000000              JNZ LAB_00403a38
00403948  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0040394c  8bac8e94010000            MOV EBP,dword ptr [ESI + ECX*0x4 + 0x194]
00403953  dd4540                    FLD double ptr [EBP + 0x40]
00403956  8b5810                    MOV EBX,dword ptr [EAX + 0x10]
00403959  e872170400                CALL FUN_004450d0  ; FUN_004450d0
0040395e  8b5510                    MOV EDX,dword ptr [EBP + 0x10]
00403961  8d0442                    LEA EAX,[EDX + EAX*0x2]
00403964  2bc3                      SUB EAX,EBX
00403966  50                        PUSH EAX
00403967  e874fbffff                CALL FUN_004034e0  ; FUN_004034e0
0040396c  83c404                    ADD ESP,0x4
0040396f  83f85a                    CMP EAX,0x5a
00403972  0f8ec0000000              JLE LAB_00403a38
00403978  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040397f  8a8d80000000              MOV CL,byte ptr [EBP + 0x80]
00403985  84c9                      TEST CL,CL
00403987  8b542414                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040398b  750c                      JNZ LAB_00403999
0040398d  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
00403994  395810                    CMP dword ptr [EAX + 0x10],EBX
00403997  7f19                      JG LAB_004039b2
LAB_00403999:
00403999  80f901                    CMP CL,0x1
0040399c  0f8596000000              JNZ LAB_00403a38
004039a2  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
004039a9  395810                    CMP dword ptr [EAX + 0x10],EBX
004039ac  0f8d86000000              JGE LAB_00403a38
LAB_004039b2:
004039b2  8b4d70                    MOV ECX,dword ptr [EBP + 0x70]
004039b5  83f96e                    CMP ECX,0x6e
004039b8  7408                      JZ LAB_004039c2
004039ba  81f9eb000000              CMP ECX,0xeb
004039c0  7c76                      JL LAB_00403a38
LAB_004039c2:
004039c2  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
004039c5  2b4d18                    SUB ECX,dword ptr [EBP + 0x18]
004039c8  51                        PUSH ECX
004039c9  e812fbffff                CALL FUN_004034e0  ; FUN_004034e0
004039ce  83c404                    ADD ESP,0x4
004039d1  83f807                    CMP EAX,0x7
004039d4  7d62                      JGE LAB_00403a38
004039d6  837c24200e                CMP dword ptr [ESP + Stack[0x10]],0xe
004039db  745b                      JZ LAB_00403a38
004039dd  8bc5                      MOV EAX,EBP
004039df  c680c900000000            MOV byte ptr [EAX + 0xc9],0x0
004039e6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004039ed  c681c800000000            MOV byte ptr [ECX + 0xc8],0x0
004039f4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004039fb  c680ca00000000            MOV byte ptr [EAX + 0xca],0x0
00403a02  8b949694010000            MOV EDX,dword ptr [ESI + EDX*0x4 + 0x194]
00403a09  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403a10  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00403a13  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
00403a16  7e09                      JLE LAB_00403a21
00403a18  c681d000000001            MOV byte ptr [ECX + 0xd0],0x1
00403a1f  eb09                      JMP LAB_00403a2a
LAB_00403a21:
00403a21  8bd1                      MOV EDX,ECX
00403a23  c682cf00000001            MOV byte ptr [EDX + 0xcf],0x1
LAB_00403a2a:
00403a2a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403a31  c680d100000001            MOV byte ptr [EAX + 0xd1],0x1
LAB_00403a38:
00403a38  5f                        POP EDI
00403a39  5e                        POP ESI
00403a3a  5d                        POP EBP
00403a3b  5b                        POP EBX
00403a3c  c21c00                    RET 0x1c
