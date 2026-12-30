; Function: teleport (FUN_00403270)
; Entry: 0x00403270
; Size: 614 bytes

FUN_00403270:
00403270  83ec08                    SUB ESP,0x8
00403273  8b442410                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00403277  53                        PUSH EBX
00403278  55                        PUSH EBP
00403279  83caff                    OR EDX,0xffffffff
0040327c  83f801                    CMP EAX,0x1
0040327f  56                        PUSH ESI
00403280  57                        PUSH EDI
00403281  89542410                  MOV dword ptr [ESP + local_8],EDX
00403285  0f850b010000              JNZ LAB_00403396
0040328b  8b54241c                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040328f  8d8194010000              LEA EAX,[ECX + 0x194]
00403295  c744241410270000          MOV dword ptr [ESP + local_4],0x2710
0040329d  33db                      XOR EBX,EBX
0040329f  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
LAB_004032a3:
004032a3  3bda                      CMP EBX,EDX
004032a5  7467                      JZ LAB_0040330e
004032a7  807c0b0400                CMP byte ptr [EBX + ECX*0x1 + 0x4],0x0
004032ac  7460                      JZ LAB_0040330e
004032ae  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004032b2  8b38                      MOV EDI,dword ptr [EAX]
004032b4  8b8768030000              MOV EAX,dword ptr [EDI + 0x368]
004032ba  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
004032c1  754b                      JNZ LAB_0040330e
004032c3  8bac9194010000            MOV EBP,dword ptr [ECX + EDX*0x4 + 0x194]
004032ca  8b8764030000              MOV EAX,dword ptr [EDI + 0x364]
004032d0  3b8564030000              CMP EAX,dword ptr [EBP + 0x364]
004032d6  7436                      JZ LAB_0040330e
004032d8  83bffc02000000            CMP dword ptr [EDI + 0x2fc],0x0
004032df  7e2d                      JLE LAB_0040330e
004032e1  8b4718                    MOV EAX,dword ptr [EDI + 0x18]
004032e4  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
004032e7  50                        PUSH EAX
004032e8  e8f3010000                CALL FUN_004034e0  ; FUN_004034e0
004032ed  8bf0                      MOV ESI,EAX
004032ef  8b4710                    MOV EAX,dword ptr [EDI + 0x10]
004032f2  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
004032f5  50                        PUSH EAX
004032f6  e8e5010000                CALL FUN_004034e0  ; FUN_004034e0
004032fb  03f0                      ADD ESI,EAX
004032fd  83c408                    ADD ESP,0x8
00403300  3b742414                  CMP ESI,dword ptr [ESP + local_4]
00403304  7d08                      JGE LAB_0040330e
00403306  895c2410                  MOV dword ptr [ESP + local_8],EBX
0040330a  89742414                  MOV dword ptr [ESP + local_4],ESI
LAB_0040330e:
0040330e  8344242004                ADD dword ptr [ESP + Stack[0x8]],0x4
00403313  83c301                    ADD EBX,0x1
00403316  81fb90010000              CMP EBX,0x190
0040331c  7c85                      JL LAB_004032a3
0040331e  8b442410                  MOV EAX,dword ptr [ESP + local_8]
00403322  83f8ff                    CMP EAX,-0x1
00403325  7520                      JNZ LAB_00403347
LAB_00403327:
00403327  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
0040332e  c7401400000000            MOV dword ptr [EAX + 0x14],0x0
00403335  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
0040333c  db4014                    FILD dword ptr [EAX + 0x14]
0040333f  dd5860                    FSTP double ptr [EAX + 0x60]
00403342  e965010000                JMP LAB_004034ac
LAB_00403347:
00403347  8bb49194010000            MOV ESI,dword ptr [ECX + EDX*0x4 + 0x194]
0040334e  c7461400000000            MOV dword ptr [ESI + 0x14],0x0
00403355  8bb48194010000            MOV ESI,dword ptr [ECX + EAX*0x4 + 0x194]
0040335c  8b7618                    MOV ESI,dword ptr [ESI + 0x18]
0040335f  8bbc9194010000            MOV EDI,dword ptr [ECX + EDX*0x4 + 0x194]
00403366  83c601                    ADD ESI,0x1
00403369  897718                    MOV dword ptr [EDI + 0x18],ESI
0040336c  8bb49194010000            MOV ESI,dword ptr [ECX + EDX*0x4 + 0x194]
00403373  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0040337a  8b848194010000            MOV EAX,dword ptr [ECX + EAX*0x4 + 0x194]
00403381  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00403384  7508                      JNZ LAB_0040338e
00403386  83e878                    SUB EAX,0x78
00403389  e9f4000000                JMP LAB_00403482
LAB_0040338e:
0040338e  83c078                    ADD EAX,0x78
00403391  e9ec000000                JMP LAB_00403482
LAB_00403396:
00403396  83f802                    CMP EAX,0x2
00403399  0f852d010000              JNZ LAB_004034cc
0040339f  89542414                  MOV dword ptr [ESP + local_4],EDX
004033a3  8d9194010000              LEA EDX,[ECX + 0x194]
004033a9  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
004033ad  8b54241c                  MOV EDX,dword ptr [ESP + Stack[0x4]]
004033b1  33db                      XOR EBX,EBX
LAB_004033b3:
004033b3  3bda                      CMP EBX,EDX
004033b5  7467                      JZ LAB_0040341e
004033b7  807c0b0400                CMP byte ptr [EBX + ECX*0x1 + 0x4],0x0
004033bc  7460                      JZ LAB_0040341e
004033be  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004033c2  8b38                      MOV EDI,dword ptr [EAX]
004033c4  8b8768030000              MOV EAX,dword ptr [EDI + 0x368]
004033ca  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
004033d1  754b                      JNZ LAB_0040341e
004033d3  8bac9194010000            MOV EBP,dword ptr [ECX + EDX*0x4 + 0x194]
004033da  8b8764030000              MOV EAX,dword ptr [EDI + 0x364]
004033e0  3b8564030000              CMP EAX,dword ptr [EBP + 0x364]
004033e6  7536                      JNZ LAB_0040341e
004033e8  83bffc02000000            CMP dword ptr [EDI + 0x2fc],0x0
004033ef  7e2d                      JLE LAB_0040341e
004033f1  8b4718                    MOV EAX,dword ptr [EDI + 0x18]
004033f4  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
004033f7  50                        PUSH EAX
004033f8  e8e3000000                CALL FUN_004034e0  ; FUN_004034e0
004033fd  8bf0                      MOV ESI,EAX
004033ff  8b4710                    MOV EAX,dword ptr [EDI + 0x10]
00403402  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
00403405  50                        PUSH EAX
00403406  e8d5000000                CALL FUN_004034e0  ; FUN_004034e0
0040340b  03f0                      ADD ESI,EAX
0040340d  83c408                    ADD ESP,0x8
00403410  3b742414                  CMP ESI,dword ptr [ESP + local_4]
00403414  7e08                      JLE LAB_0040341e
00403416  895c2410                  MOV dword ptr [ESP + local_8],EBX
0040341a  89742414                  MOV dword ptr [ESP + local_4],ESI
LAB_0040341e:
0040341e  8344242004                ADD dword ptr [ESP + Stack[0x8]],0x4
00403423  83c301                    ADD EBX,0x1
00403426  81fb90010000              CMP EBX,0x190
0040342c  7c85                      JL LAB_004033b3
0040342e  8b442410                  MOV EAX,dword ptr [ESP + local_8]
00403432  83f8ff                    CMP EAX,-0x1
00403435  0f84ecfeffff              JZ LAB_00403327
0040343b  8bb49194010000            MOV ESI,dword ptr [ECX + EDX*0x4 + 0x194]
00403442  c7461400000000            MOV dword ptr [ESI + 0x14],0x0
00403449  8bb48194010000            MOV ESI,dword ptr [ECX + EAX*0x4 + 0x194]
00403450  8b7618                    MOV ESI,dword ptr [ESI + 0x18]
00403453  8bbc9194010000            MOV EDI,dword ptr [ECX + EDX*0x4 + 0x194]
0040345a  83c601                    ADD ESI,0x1
0040345d  897718                    MOV dword ptr [EDI + 0x18],ESI
00403460  8bb49194010000            MOV ESI,dword ptr [ECX + EDX*0x4 + 0x194]
00403467  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0040346e  8b848194010000            MOV EAX,dword ptr [ECX + EAX*0x4 + 0x194]
00403475  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00403478  7505                      JNZ LAB_0040347f
0040347a  83e83c                    SUB EAX,0x3c
0040347d  eb03                      JMP LAB_00403482
LAB_0040347f:
0040347f  83c03c                    ADD EAX,0x3c
LAB_00403482:
00403482  894610                    MOV dword ptr [ESI + 0x10],EAX
00403485  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
0040348c  db4010                    FILD dword ptr [EAX + 0x10]
0040348f  dd5858                    FSTP double ptr [EAX + 0x58]
00403492  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
00403499  db4014                    FILD dword ptr [EAX + 0x14]
0040349c  dd5860                    FSTP double ptr [EAX + 0x60]
0040349f  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
004034a6  db4018                    FILD dword ptr [EAX + 0x18]
004034a9  dd5868                    FSTP double ptr [EAX + 0x68]
LAB_004034ac:
004034ac  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
004034b3  d9ee                      FLDZ
004034b5  dd5050                    FST double ptr [EAX + 0x50]
004034b8  8b849194010000            MOV EAX,dword ptr [ECX + EDX*0x4 + 0x194]
004034bf  dd5048                    FST double ptr [EAX + 0x48]
004034c2  8b8c9194010000            MOV ECX,dword ptr [ECX + EDX*0x4 + 0x194]
004034c9  dd5940                    FSTP double ptr [ECX + 0x40]
LAB_004034cc:
004034cc  5f                        POP EDI
004034cd  5e                        POP ESI
004034ce  5d                        POP EBP
004034cf  5b                        POP EBX
004034d0  83c408                    ADD ESP,0x8
004034d3  c20800                    RET 0x8
