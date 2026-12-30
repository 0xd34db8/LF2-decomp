; Function: loading_progress_tick (FUN_004242e0)
; Entry: 0x004242e0
; Size: 971 bytes

FUN_004242e0:
004242e0  83ec0c                    SUB ESP,0xc
004242e3  833dc011450000            CMP dword ptr [DAT_004511c0],0x0  ; DAT_004511c0
004242ea  56                        PUSH ESI
004242eb  8b3550724400              MOV ESI,dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
004242f1  7507                      JNZ LAB_004242fa
004242f3  ffd6                      CALL ESI
004242f5  a3c0114500                MOV [DAT_004511c0],EAX  ; DAT_004511c0
LAB_004242fa:
004242fa  ffd6                      CALL ESI
004242fc  2b05c0114500              SUB EAX,dword ptr [DAT_004511c0]  ; DAT_004511c0
00424302  83f821                    CMP EAX,0x21
00424305  0f8673030000              JBE LAB_0042467e
0042430b  ffd6                      CALL ESI
0042430d  8bc8                      MOV ECX,EAX
0042430f  a1c0114500                MOV EAX,[DAT_004511c0]  ; DAT_004511c0
00424314  2bc8                      SUB ECX,EAX
00424316  83f964                    CMP ECX,0x64
00424319  7605                      JBE LAB_00424320
0042431b  ffd6                      CALL ESI
0042431d  83e864                    SUB EAX,0x64
LAB_00424320:
00424320  8b742418                  MOV ESI,dword ptr [ESP + Stack[0x8]]
00424324  8b0d8c114500              MOV ECX,dword ptr [DAT_0045118c]  ; DAT_0045118c
0042432a  56                        PUSH ESI
0042432b  6a00                      PUSH 0x0
0042432d  6a00                      PUSH 0x0
0042432f  6aff                      PUSH -0x1
00424331  6a00                      PUSH 0x0
00424333  83c021                    ADD EAX,0x21
00424336  6a00                      PUSH 0x0
00424338  a3c0114500                MOV [DAT_004511c0],EAX  ; DAT_004511c0
0042433d  e8ceac0100                CALL FUN_0043f010  ; FUN_0043f010
00424342  a1bc114500                MOV EAX,[DAT_004511bc]  ; DAT_004511bc
00424347  83c001                    ADD EAX,0x1
0042434a  99                        CDQ
0042434b  b90a000000                MOV ECX,0xa
00424350  f7f9                      IDIV ECX
00424352  6a3c                      PUSH 0x3c
00424354  6860020000                PUSH 0x260
00424359  83fa02                    CMP EDX,0x2
0042435c  8915bc114500              MOV dword ptr [DAT_004511bc],EDX  ; DAT_004511bc
00424362  7d17                      JGE LAB_0042437b
00424364  8b54241c                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00424368  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042436d  686464ff00                PUSH 0xff6464
00424372  680d1b6000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[2993]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[2993]
00424377  52                        PUSH EDX
00424378  50                        PUSH EAX
00424379  eb36                      JMP LAB_004243b1
LAB_0042437b:
0042437b  83c2fb                    ADD EDX,-0x5
0042437e  83fa02                    CMP EDX,0x2
00424381  7718                      JA LAB_0042439b
00424383  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00424387  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042438d  68ffffff00                PUSH 0xffffff
00424392  680d1b6000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[2993]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[2993]
00424397  51                        PUSH ECX
00424398  52                        PUSH EDX
00424399  eb16                      JMP LAB_004243b1
LAB_0042439b:
0042439b  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0042439f  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004243a5  68b4b4ff00                PUSH 0xffb4b4
004243aa  680d1b6000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[2993]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[2993]
004243af  50                        PUSH EAX
004243b0  51                        PUSH ECX
LAB_004243b1:
004243b1  e8dacefdff                CALL FUN_00401290  ; FUN_00401290
004243b6  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
004243bc  b8e7030000                MOV EAX,0x3e7
004243c1  83c418                    ADD ESP,0x18
004243c4  85c9                      TEST ECX,ECX
004243c6  89442408                  MOV dword ptr [ESP + local_8],EAX
004243ca  8944240c                  MOV dword ptr [ESP + local_4],EAX
004243ce  0f84ad010000              JZ LAB_00424581
004243d4  833900                    CMP dword ptr [ECX],0x0
004243d7  0f84a4010000              JZ LAB_00424581
004243dd  53                        PUSH EBX
004243de  55                        PUSH EBP
004243df  b8f8464500                MOV EAX,DAT_004546f8  ; DAT_004546f8
004243e4  57                        PUSH EDI
004243e5  33db                      XOR EBX,EBX
004243e7  89442410                  MOV dword ptr [ESP + local_c],EAX  ; DAT_004546f8
004243eb  eb09                      JMP LAB_004243f6
LAB_004243f0:
004243f0  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
LAB_004243f6:
004243f6  80383f                    CMP byte ptr [EAX],0x3f  ; DAT_004546f8, DAT_0045475c
004243f9  0f8438010000              JZ LAB_00424537
004243ff  33d2                      XOR EDX,EDX
00424401  be04000000                MOV ESI,0x4
00424406  8bc3                      MOV EAX,EBX
00424408  f7f6                      DIV ESI
0042440a  891d18844500              MOV dword ptr [DAT_00458418],EBX  ; DAT_00458418
00424410  69c0c2000000              IMUL EAX,EAX,0xc2
00424416  8bea                      MOV EBP,EDX
00424418  8b542424                  MOV EDX,dword ptr [ESP + Stack[0x8]]
0042441c  8bf5                      MOV ESI,EBP
0042441e  52                        PUSH EDX
0042441f  69f6c6000000              IMUL ESI,ESI,0xc6
00424425  6a00                      PUSH 0x0
00424427  058e000000                ADD EAX,0x8e
0042442c  8bf8                      MOV EDI,EAX
0042442e  6a01                      PUSH 0x1
00424430  8d4302                    LEA EAX,[EBX + 0x2]
00424433  50                        PUSH EAX
00424434  57                        PUSH EDI
00424435  83c601                    ADD ESI,0x1
00424438  56                        PUSH ESI
00424439  e8d2ab0100                CALL FUN_0043f010  ; FUN_0043f010
0042443e  397c2418                  CMP dword ptr [ESP + local_4],EDI
00424442  7e04                      JLE LAB_00424448
00424444  897c2418                  MOV dword ptr [ESP + local_4],EDI
LAB_00424448:
00424448  39742414                  CMP dword ptr [ESP + local_8],ESI
0042444c  7e04                      JLE LAB_00424452
0042444e  89742414                  MOV dword ptr [ESP + local_8],ESI
LAB_00424452:
00424452  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00424457  3bc6                      CMP EAX,ESI
00424459  0f8ed4000000              JLE LAB_00424533
0042445f  8d8ec6000000              LEA ECX,[ESI + 0xc6]
00424465  3bc1                      CMP EAX,ECX
00424467  7c09                      JL LAB_00424472
00424469  83fd03                    CMP EBP,0x3
0042446c  0f85c1000000              JNZ LAB_00424533
LAB_00424472:
00424472  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00424477  3bc7                      CMP EAX,EDI
00424479  0f8eb4000000              JLE LAB_00424533
0042447f  8d97c2000000              LEA EDX,[EDI + 0xc2]
00424485  3bc2                      CMP EAX,EDX
00424487  0f8da6000000              JGE LAB_00424533
0042448d  68ffffff00                PUSH 0xffffff
00424492  6a01                      PUSH 0x1
00424494  68c6000000                PUSH 0xc6
00424499  57                        PUSH EDI
0042449a  56                        PUSH ESI
0042449b  e8c00cffff                CALL FUN_00415160  ; FUN_00415160
004244a0  68ffffff00                PUSH 0xffffff
004244a5  6a01                      PUSH 0x1
004244a7  68c6000000                PUSH 0xc6
004244ac  8d87c1000000              LEA EAX,[EDI + 0xc1]
004244b2  50                        PUSH EAX
004244b3  56                        PUSH ESI
004244b4  e8a70cffff                CALL FUN_00415160  ; FUN_00415160
004244b9  68ffffff00                PUSH 0xffffff
004244be  68c2000000                PUSH 0xc2
004244c3  6a01                      PUSH 0x1
004244c5  57                        PUSH EDI
004244c6  56                        PUSH ESI
004244c7  e8940cffff                CALL FUN_00415160  ; FUN_00415160
004244cc  68ffffff00                PUSH 0xffffff
004244d1  68c2000000                PUSH 0xc2
004244d6  6a01                      PUSH 0x1
004244d8  57                        PUSH EDI
004244d9  81c6c5000000              ADD ESI,0xc5
004244df  56                        PUSH ESI
004244e0  e87b0cffff                CALL FUN_00415160  ; FUN_00415160
004244e5  83c450                    ADD ESP,0x50
004244e8  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004244ef  7542                      JNZ LAB_00424533
004244f1  833db811450000            CMP dword ptr [DAT_004511b8],0x0  ; DAT_004511b8
004244f8  7539                      JNZ LAB_00424533
004244fa  6a00                      PUSH 0x0
004244fc  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00424501  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
0042450b  e820d5fdff                CALL FUN_00401a30  ; FUN_00401a30
00424510  682c010000                PUSH 0x12c
00424515  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
0042451b  8b4c2410                  MOV ECX,dword ptr [ESP + local_c]
0042451f  6a01                      PUSH 0x1
00424521  6a00                      PUSH 0x0
00424523  6a00                      PUSH 0x0
00424525  51                        PUSH ECX
00424526  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
0042452b  6a00                      PUSH 0x0
0042452d  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00424533:
00424533  8b742424                  MOV ESI,dword ptr [ESP + Stack[0x8]]
LAB_00424537:
00424537  8b442410                  MOV EAX,dword ptr [ESP + local_c]
0042453b  83c064                    ADD EAX,0x64
0042453e  83c301                    ADD EBX,0x1
00424541  3d184a4500                CMP EAX,DAT_00454a18  ; DAT_00454a18
00424546  89442410                  MOV dword ptr [ESP + local_c],EAX  ; DAT_0045475c, DAT_004547c0
0042454a  0f8ca0feffff              JL LAB_004243f0
00424550  8b4c2414                  MOV ECX,dword ptr [ESP + local_8]
00424554  81f9e7030000              CMP ECX,0x3e7
0042455a  5f                        POP EDI
0042455b  5d                        POP EBP
0042455c  5b                        POP EBX
0042455d  7d22                      JGE LAB_00424581
0042455f  8b44240c                  MOV EAX,dword ptr [ESP + local_4]
00424563  3de7030000                CMP EAX,0x3e7
00424568  7d17                      JGE LAB_00424581
0042456a  56                        PUSH ESI
0042456b  6a00                      PUSH 0x0
0042456d  6a01                      PUSH 0x1
0042456f  6a0c                      PUSH 0xc
00424571  83c0f6                    ADD EAX,-0xa
00424574  50                        PUSH EAX
00424575  51                        PUSH ECX
00424576  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
0042457c  e88faa0100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00424581:
00424581  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
00424587  56                        PUSH ESI
00424588  6a00                      PUSH 0x0
0042458a  6a01                      PUSH 0x1
0042458c  6a0e                      PUSH 0xe
0042458e  6817020000                PUSH 0x217
00424593  6a00                      PUSH 0x0
00424595  e876aa0100                CALL FUN_0043f010  ; FUN_0043f010
0042459a  8b15f0464500              MOV EDX,dword ptr [DAT_004546f0]  ; DAT_004546f0
004245a0  83c2ff                    ADD EDX,-0x1
004245a3  81fa91000000              CMP EDX,0x91
004245a9  7770                      JA LAB_0042461b
004245ab  813ddc3c450017020000      CMP dword ptr [DAT_00453cdc],0x217  ; DAT_00453cdc
004245b5  7c64                      JL LAB_0042461b
004245b7  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004245bd  56                        PUSH ESI
004245be  6a00                      PUSH 0x0
004245c0  6a01                      PUSH 0x1
004245c2  6a0d                      PUSH 0xd
004245c4  6817020000                PUSH 0x217
004245c9  6a00                      PUSH 0x0
004245cb  e840aa0100                CALL FUN_0043f010  ; FUN_0043f010
004245d0  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004245d7  7542                      JNZ LAB_0042461b
004245d9  833db811450000            CMP dword ptr [DAT_004511b8],0x0  ; DAT_004511b8
004245e0  7539                      JNZ LAB_0042461b
004245e2  6a00                      PUSH 0x0
004245e4  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004245e9  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
004245f3  e838d4fdff                CALL FUN_00401a30  ; FUN_00401a30
004245f8  682c010000                PUSH 0x12c
004245fd  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00424603  6a01                      PUSH 0x1
00424605  6a00                      PUSH 0x0
00424607  6a00                      PUSH 0x0
00424609  68bc964400                PUSH s_http://www.littlefighter.com/adv_004496bc  ; s_http://www.littlefighter.com/adv_004496bc, str="http://www.littlefighter.com/advertise"
0042460e  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00424613  6a00                      PUSH 0x0
00424615  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_0042461b:
0042461b  a180754500                MOV EAX,[DAT_00457580]  ; DAT_00457580
00424620  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00424626  a3b8114500                MOV [DAT_004511b8],EAX  ; DAT_004511b8
0042462b  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00424630  83c102                    ADD ECX,0x2
00424633  3d07030000                CMP EAX,0x307
00424638  7e05                      JLE LAB_0042463f
0042463a  b807030000                MOV EAX,0x307
LAB_0042463f:
0042463f  81f917020000              CMP ECX,0x217
00424645  7e05                      JLE LAB_0042464c
00424647  b917020000                MOV ECX,0x217
LAB_0042464c:
0042464c  56                        PUSH ESI
0042464d  6a00                      PUSH 0x0
0042464f  6a01                      PUSH 0x1
00424651  6aff                      PUSH -0x1
00424653  51                        PUSH ECX
00424654  8b0d70114500              MOV ECX,dword ptr [DAT_00451170]  ; DAT_00451170
0042465a  50                        PUSH EAX
0042465b  e8b0a90100                CALL FUN_0043f010  ; FUN_0043f010
00424660  56                        PUSH ESI
00424661  e83ae2fdff                CALL FUN_004028a0  ; FUN_004028a0
00424666  8b0d48834500              MOV ECX,dword ptr [DAT_00458348]  ; DAT_00458348
0042466c  51                        PUSH ECX
0042466d  e8cea20100                CALL FUN_0043e940  ; FUN_0043e940
00424672  83c408                    ADD ESP,0x8
00424675  5e                        POP ESI
00424676  83c40c                    ADD ESP,0xc
00424679  e9b28b0100                JMP FUN_0043d230  ; FUN_0043d230
LAB_0042467e:
0042467e  ffd6                      CALL ESI
00424680  8bd0                      MOV EDX,EAX
00424682  a1c0114500                MOV EAX,[DAT_004511c0]  ; DAT_004511c0
00424687  2bc2                      SUB EAX,EDX
00424689  83c021                    ADD EAX,0x21
0042468c  85c0                      TEST EAX,EAX
0042468e  7e19                      JLE LAB_004246a9
00424690  83f805                    CMP EAX,0x5
00424693  7e0d                      JLE LAB_004246a2
00424695  6a05                      PUSH 0x5
00424697  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
0042469d  5e                        POP ESI
0042469e  83c40c                    ADD ESP,0xc
004246a1  c3                        RET
LAB_004246a2:
004246a2  50                        PUSH EAX
004246a3  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
LAB_004246a9:
004246a9  5e                        POP ESI
004246aa  83c40c                    ADD ESP,0xc
004246ad  c3                        RET
