; Function: bgm_menu (FUN_00402130)
; Entry: 0x00402130
; Size: 1142 bytes

FUN_00402130:
00402130  56                        PUSH ESI
00402131  be01000000                MOV ESI,0x1
00402136  39742408                  CMP dword ptr [ESP + Stack[0x4]],ESI
0040213a  7530                      JNZ LAB_0040216c
0040213c  837c240c00                CMP dword ptr [ESP + Stack[0x8]],0x0
00402141  7507                      JNZ LAB_0040214a
00402143  837c241000                CMP dword ptr [ESP + Stack[0xc]],0x0
00402148  7469                      JZ LAB_004021b3
LAB_0040214a:
0040214a  833d8cf14400ff            CMP dword ptr [DAT_0044f18c],-0x1  ; DAT_0044f18c
00402151  740f                      JZ LAB_00402162
00402153  c7058cf14400ffffffff      MOV dword ptr [DAT_0044f18c],0xffffffff  ; DAT_0044f18c
0040215d  e9d3030000                JMP LAB_00402535
LAB_00402162:
00402162  33c9                      XOR ECX,ECX
00402164  890d8cf14400              MOV dword ptr [DAT_0044f18c],ECX  ; DAT_0044f18c
0040216a  eb56                      JMP LAB_004021c2
LAB_0040216c:
0040216c  837c241000                CMP dword ptr [ESP + Stack[0xc]],0x0
00402171  8b0d8cf14400              MOV ECX,dword ptr [DAT_0044f18c]  ; DAT_0044f18c
00402177  7408                      JZ LAB_00402181
00402179  03ce                      ADD ECX,ESI
0040217b  890d8cf14400              MOV dword ptr [DAT_0044f18c],ECX  ; DAT_0044f18c
LAB_00402181:
00402181  83f908                    CMP ECX,0x8
00402184  7e09                      JLE LAB_0040218f
00402186  83c9ff                    OR ECX,0xffffffff
00402189  890d8cf14400              MOV dword ptr [DAT_0044f18c],ECX  ; DAT_0044f18c
LAB_0040218f:
0040218f  837c240c00                CMP dword ptr [ESP + Stack[0x8]],0x0
00402194  7408                      JZ LAB_0040219e
00402196  2bce                      SUB ECX,ESI
00402198  890d8cf14400              MOV dword ptr [DAT_0044f18c],ECX  ; DAT_0044f18c
LAB_0040219e:
0040219e  83f9ff                    CMP ECX,-0x1
004021a1  7d3c                      JGE LAB_004021df
004021a3  b908000000                MOV ECX,0x8
004021a8  890d8cf14400              MOV dword ptr [DAT_0044f18c],ECX  ; DAT_0044f18c
004021ae  e93e010000                JMP LAB_004022f1
LAB_004021b3:
004021b3  8b0d8cf14400              MOV ECX,dword ptr [DAT_0044f18c]  ; DAT_0044f18c
004021b9  83f9ff                    CMP ECX,-0x1
004021bc  0f8473030000              JZ LAB_00402535
LAB_004021c2:
004021c2  66a1a4774400              MOV AX,[DAT_004477a4]  ; DAT_004477a4, str="ON"
004021c8  8a15a6774400              MOV DL,byte ptr [DAT_004477a6]  ; DAT_004477a6
004021ce  66a328f14400              MOV [DAT_0044f128],AX  ; DAT_0044f128
004021d4  88152af14400              MOV byte ptr [DAT_0044f12a],DL  ; DAT_0044f12a
004021da  e951030000                JMP LAB_00402530
LAB_004021df:
004021df  85c9                      TEST ECX,ECX
004021e1  7527                      JNZ LAB_0040220a
004021e3  a19c774400                MOV EAX,[s_Random_0044779c]  ; s_Random_0044779c, str="Random"
004021e8  668b15a0774400            MOV DX,word ptr [s_om_0044779c+4]  ; s_om_0044779c+4, str="om"
004021ef  a328f14400                MOV [DAT_0044f128],EAX  ; DAT_0044f128
004021f4  a0a2774400                MOV AL,[s__0044779c+6]  ; s__0044779c+6
004021f9  6689152cf14400            MOV word ptr [DAT_0044f12c],DX  ; DAT_0044f12c
00402200  a22ef14400                MOV [DAT_0044f12e],AL  ; DAT_0044f12e
00402205  e915010000                JMP LAB_0040231f
LAB_0040220a:
0040220a  3bce                      CMP ECX,ESI
0040220c  7527                      JNZ LAB_00402235
0040220e  8b1590774400              MOV EDX,dword ptr [s_Main_Theme_00447790]  ; s_Main_Theme_00447790, str="Main Theme"
00402214  a194774400                MOV EAX,[s_Theme_00447790+4]  ; s_Theme_00447790+4, str=" Theme"
00402219  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
0040221f  668b1598774400            MOV DX,word ptr [s_me_00447790+8]  ; s_me_00447790+8, str="me"
00402226  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
0040222b  a09a774400                MOV AL,[s__00447790+0xa]  ; s__00447790+0xa
00402230  e9de000000                JMP LAB_00402313
LAB_00402235:
00402235  83f902                    CMP ECX,0x2
00402238  751b                      JNZ LAB_00402255
0040223a  8b1588774400              MOV EDX,dword ptr [s_Stage_1_00447788]  ; s_Stage_1_00447788, str="Stage 1"
00402240  a18c774400                MOV EAX,[s_e_1_00447788+4]  ; s_e_1_00447788+4, str="e 1"
00402245  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
0040224b  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
00402250  e9ca000000                JMP LAB_0040231f
LAB_00402255:
00402255  83f903                    CMP ECX,0x3
00402258  751b                      JNZ LAB_00402275
0040225a  8b1580774400              MOV EDX,dword ptr [s_Stage_2_00447780]  ; s_Stage_2_00447780, str="Stage 2"
00402260  a184774400                MOV EAX,[s_e_2_00447780+4]  ; s_e_2_00447780+4, str="e 2"
00402265  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
0040226b  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
00402270  e9aa000000                JMP LAB_0040231f
LAB_00402275:
00402275  83f904                    CMP ECX,0x4
00402278  751b                      JNZ LAB_00402295
0040227a  8b1578774400              MOV EDX,dword ptr [s_Stage_3_00447778]  ; s_Stage_3_00447778, str="Stage 3"
00402280  a17c774400                MOV EAX,[s_e_3_00447778+4]  ; s_e_3_00447778+4, str="e 3"
00402285  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
0040228b  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
00402290  e98a000000                JMP LAB_0040231f
LAB_00402295:
00402295  83f905                    CMP ECX,0x5
00402298  7518                      JNZ LAB_004022b2
0040229a  8b1570774400              MOV EDX,dword ptr [s_Stage_4_00447770]  ; s_Stage_4_00447770, str="Stage 4"
004022a0  a174774400                MOV EAX,[s_e_4_00447770+4]  ; s_e_4_00447770+4, str="e 4"
004022a5  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
004022ab  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
004022b0  eb6d                      JMP LAB_0040231f
LAB_004022b2:
004022b2  83f906                    CMP ECX,0x6
004022b5  7518                      JNZ LAB_004022cf
004022b7  8b1568774400              MOV EDX,dword ptr [s_Stage_5_00447768]  ; s_Stage_5_00447768, str="Stage 5"
004022bd  a16c774400                MOV EAX,[s_e_5_00447768+4]  ; s_e_5_00447768+4, str="e 5"
004022c2  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
004022c8  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
004022cd  eb50                      JMP LAB_0040231f
LAB_004022cf:
004022cf  83f907                    CMP ECX,0x7
004022d2  7518                      JNZ LAB_004022ec
004022d4  8b1560774400              MOV EDX,dword ptr [DAT_00447760]  ; DAT_00447760, str="Boss"
004022da  a064774400                MOV AL,[DAT_00447764]  ; DAT_00447764
004022df  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
004022e5  a22cf14400                MOV [DAT_0044f12c],AL  ; DAT_0044f12c
004022ea  eb33                      JMP LAB_0040231f
LAB_004022ec:
004022ec  83f908                    CMP ECX,0x8
004022ef  752e                      JNZ LAB_0040231f
LAB_004022f1:
004022f1  8b1554774400              MOV EDX,dword ptr [s_Final_Boss_00447754]  ; s_Final_Boss_00447754, str="Final Boss"
004022f7  a158774400                MOV EAX,[s_l_Boss_00447754+4]  ; s_l_Boss_00447754+4, str="l Boss"
004022fc  891528f14400              MOV dword ptr [DAT_0044f128],EDX  ; DAT_0044f128
00402302  668b155c774400            MOV DX,word ptr [s_ss_00447754+8]  ; s_ss_00447754+8, str="ss"
00402309  a32cf14400                MOV [DAT_0044f12c],EAX  ; DAT_0044f12c
0040230e  a05e774400                MOV AL,[s__00447754+0xa]  ; s__00447754+0xa
LAB_00402313:
00402313  a232f14400                MOV [DAT_0044f132],AL  ; DAT_0044f132
00402318  66891530f14400            MOV word ptr [DAT_0044f130],DX  ; DAT_0044f130
LAB_0040231f:
0040231f  85c9                      TEST ECX,ECX
00402321  8bc1                      MOV EAX,ECX
00402323  7513                      JNZ LAB_00402338
00402325  6a08                      PUSH 0x8
00402327  56                        PUSH ESI
00402328  e8434e0100                CALL FUN_00417170  ; FUN_00417170
0040232d  8b0d8cf14400              MOV ECX,dword ptr [DAT_0044f18c]  ; DAT_0044f18c
00402333  83c408                    ADD ESP,0x8
00402336  03c6                      ADD EAX,ESI
LAB_00402338:
00402338  3bc6                      CMP EAX,ESI
0040233a  7531                      JNZ LAB_0040236d
0040233c  8b1544774400              MOV EDX,dword ptr [DAT_00447744]  ; DAT_00447744, str="bgm\\main.wma"
00402342  a148774400                MOV EAX,[DAT_00447748]  ; DAT_00447748, str="main.wma"
00402347  8915d0ee4400              MOV dword ptr [DAT_0044eed0],EDX  ; DAT_0044eed0
0040234d  8b154c774400              MOV EDX,dword ptr [DAT_0044774c]  ; DAT_0044774c, str=".wma"
00402353  a3d4ee4400                MOV [DAT_0044eed4],EAX  ; DAT_0044eed4
00402358  a050774400                MOV AL,[DAT_00447750]  ; DAT_00447750
0040235d  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
00402363  a2dcee4400                MOV [DAT_0044eedc],AL  ; DAT_0044eedc
00402368  e9c3010000                JMP LAB_00402530
LAB_0040236d:
0040236d  83f802                    CMP EAX,0x2
00402370  753f                      JNZ LAB_004023b1
00402372  8b1534774400              MOV EDX,dword ptr [s_bgm\stage1.wma_00447734]  ; s_bgm\stage1.wma_00447734, str="bgm\\stage1.wma"
00402378  a138774400                MOV EAX,[s_stage1.wma_00447734+4]  ; s_stage1.wma_00447734+4, str="stage1.wma"
0040237d  8915d0ee4400              MOV dword ptr [DAT_0044eed0],EDX  ; DAT_0044eed0
00402383  8b153c774400              MOV EDX,dword ptr [s_e1.wma_00447734+8]  ; s_e1.wma_00447734+8, str="e1.wma"
00402389  a3d4ee4400                MOV [DAT_0044eed4],EAX  ; DAT_0044eed4
0040238e  66a140774400              MOV AX,[s_ma_00447734+0xc]  ; s_ma_00447734+0xc, str="ma"
00402394  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
0040239a  8a1542774400              MOV DL,byte ptr [s__00447734+0xe]  ; s__00447734+0xe
004023a0  66a3dcee4400              MOV [DAT_0044eedc],AX  ; DAT_0044eedc
004023a6  8815deee4400              MOV byte ptr [DAT_0044eede],DL  ; DAT_0044eede
004023ac  e97f010000                JMP LAB_00402530
LAB_004023b1:
004023b1  83f803                    CMP EAX,0x3
004023b4  753d                      JNZ LAB_004023f3
004023b6  a124774400                MOV EAX,[s_bgm\stage2.wma_00447724]  ; s_bgm\stage2.wma_00447724, str="bgm\\stage2.wma"
004023bb  8b1528774400              MOV EDX,dword ptr [s_stage2.wma_00447724+4]  ; s_stage2.wma_00447724+4, str="stage2.wma"
004023c1  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
004023c6  a12c774400                MOV EAX,[s_e2.wma_00447724+8]  ; s_e2.wma_00447724+8, str="e2.wma"
004023cb  8915d4ee4400              MOV dword ptr [DAT_0044eed4],EDX  ; DAT_0044eed4
004023d1  668b1530774400            MOV DX,word ptr [s_ma_00447724+0xc]  ; s_ma_00447724+0xc, str="ma"
004023d8  a3d8ee4400                MOV [DAT_0044eed8],EAX  ; DAT_0044eed8
004023dd  a032774400                MOV AL,[s__00447724+0xe]  ; s__00447724+0xe
004023e2  668915dcee4400            MOV word ptr [DAT_0044eedc],DX  ; DAT_0044eedc
004023e9  a2deee4400                MOV [DAT_0044eede],AL  ; DAT_0044eede
004023ee  e93d010000                JMP LAB_00402530
LAB_004023f3:
004023f3  83f804                    CMP EAX,0x4
004023f6  753f                      JNZ LAB_00402437
004023f8  8b1514774400              MOV EDX,dword ptr [DAT_00447714]  ; DAT_00447714, str="bgm\\stage3.wma"
004023fe  a118774400                MOV EAX,[DAT_00447718]  ; DAT_00447718, str="stage3.wma"
00402403  8915d0ee4400              MOV dword ptr [DAT_0044eed0],EDX  ; DAT_0044eed0
00402409  8b151c774400              MOV EDX,dword ptr [DAT_0044771c]  ; DAT_0044771c, str="e3.wma"
0040240f  a3d4ee4400                MOV [DAT_0044eed4],EAX  ; DAT_0044eed4
00402414  66a120774400              MOV AX,[DAT_00447720]  ; DAT_00447720, str="ma"
0040241a  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
00402420  8a1522774400              MOV DL,byte ptr [DAT_00447722]  ; DAT_00447722
00402426  66a3dcee4400              MOV [DAT_0044eedc],AX  ; DAT_0044eedc
0040242c  8815deee4400              MOV byte ptr [DAT_0044eede],DL  ; DAT_0044eede
00402432  e9f9000000                JMP LAB_00402530
LAB_00402437:
00402437  83f805                    CMP EAX,0x5
0040243a  753d                      JNZ LAB_00402479
0040243c  a104774400                MOV EAX,[DAT_00447704]  ; DAT_00447704, str="bgm\\stage4.wma"
00402441  8b1508774400              MOV EDX,dword ptr [DAT_00447708]  ; DAT_00447708, str="stage4.wma"
00402447  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
0040244c  a10c774400                MOV EAX,[DAT_0044770c]  ; DAT_0044770c, str="e4.wma"
00402451  8915d4ee4400              MOV dword ptr [DAT_0044eed4],EDX  ; DAT_0044eed4
00402457  668b1510774400            MOV DX,word ptr [DAT_00447710]  ; DAT_00447710, str="ma"
0040245e  a3d8ee4400                MOV [DAT_0044eed8],EAX  ; DAT_0044eed8
00402463  a012774400                MOV AL,[DAT_00447712]  ; DAT_00447712
00402468  668915dcee4400            MOV word ptr [DAT_0044eedc],DX  ; DAT_0044eedc
0040246f  a2deee4400                MOV [DAT_0044eede],AL  ; DAT_0044eede
00402474  e9b7000000                JMP LAB_00402530
LAB_00402479:
00402479  83f806                    CMP EAX,0x6
0040247c  753c                      JNZ LAB_004024ba
0040247e  8b15f4764400              MOV EDX,dword ptr [DAT_004476f4]  ; DAT_004476f4, str="bgm\\stage5.wma"
00402484  a1f8764400                MOV EAX,[DAT_004476f8]  ; DAT_004476f8, str="stage5.wma"
00402489  8915d0ee4400              MOV dword ptr [DAT_0044eed0],EDX  ; DAT_0044eed0
0040248f  8b15fc764400              MOV EDX,dword ptr [DAT_004476fc]  ; DAT_004476fc, str="e5.wma"
00402495  a3d4ee4400                MOV [DAT_0044eed4],EAX  ; DAT_0044eed4
0040249a  66a100774400              MOV AX,[DAT_00447700]  ; DAT_00447700, str="ma"
004024a0  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
004024a6  8a1502774400              MOV DL,byte ptr [DAT_00447702]  ; DAT_00447702
004024ac  66a3dcee4400              MOV [DAT_0044eedc],AX  ; DAT_0044eedc
004024b2  8815deee4400              MOV byte ptr [DAT_0044eede],DL  ; DAT_0044eede
004024b8  eb76                      JMP LAB_00402530
LAB_004024ba:
004024ba  83f807                    CMP EAX,0x7
004024bd  7530                      JNZ LAB_004024ef
004024bf  a1e4764400                MOV EAX,[DAT_004476e4]  ; DAT_004476e4, str="bgm\\boss1.wma"
004024c4  8b15e8764400              MOV EDX,dword ptr [DAT_004476e8]  ; DAT_004476e8, str="boss1.wma"
004024ca  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
004024cf  a1ec764400                MOV EAX,[DAT_004476ec]  ; DAT_004476ec, str="1.wma"
004024d4  8915d4ee4400              MOV dword ptr [DAT_0044eed4],EDX  ; DAT_0044eed4
004024da  668b15f0764400            MOV DX,word ptr [DAT_004476f0]  ; DAT_004476f0
004024e1  a3d8ee4400                MOV [DAT_0044eed8],EAX  ; DAT_0044eed8
004024e6  668915dcee4400            MOV word ptr [DAT_0044eedc],DX  ; DAT_0044eedc
004024ed  eb41                      JMP LAB_00402530
LAB_004024ef:
004024ef  83f808                    CMP EAX,0x8
004024f2  7530                      JNZ LAB_00402524
004024f4  a1d4764400                MOV EAX,[s_bgm\boss2.wma_004476d4]  ; s_bgm\boss2.wma_004476d4, str="bgm\\boss2.wma"
004024f9  8b15d8764400              MOV EDX,dword ptr [s_boss2.wma_004476d4+4]  ; s_boss2.wma_004476d4+4, str="boss2.wma"
004024ff  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
00402504  a1dc764400                MOV EAX,[s_2.wma_004476d4+8]  ; s_2.wma_004476d4+8, str="2.wma"
00402509  8915d4ee4400              MOV dword ptr [DAT_0044eed4],EDX  ; DAT_0044eed4
0040250f  668b15e0764400            MOV DX,word ptr [s_a_004476d4+0xc]  ; s_a_004476d4+0xc
00402516  a3d8ee4400                MOV [DAT_0044eed8],EAX  ; DAT_0044eed8
0040251b  668915dcee4400            MOV word ptr [DAT_0044eedc],DX  ; DAT_0044eedc
00402522  eb0c                      JMP LAB_00402530
LAB_00402524:
00402524  83f8ff                    CMP EAX,-0x1
00402527  7507                      JNZ LAB_00402530
00402529  c605d0ee440000            MOV byte ptr [DAT_0044eed0],0x0  ; DAT_0044eed0
LAB_00402530:
00402530  83f9ff                    CMP ECX,-0x1
00402533  751b                      JNZ LAB_00402550
LAB_00402535:
00402535  c70528f144004f464600      MOV dword ptr [DAT_0044f128],Rsrc_Bitmap_BATTLEMODE_404.ImageData[25459]  ; DAT_0044f128, Rsrc_Bitmap_BATTLEMODE_404.ImageData[25459]
0040253f  c70510d0440000000000      MOV dword ptr [DAT_0044d010],0x0  ; DAT_0044d010
00402549  e8b2fbffff                CALL FUN_00402100  ; FUN_00402100
0040254e  eb06                      JMP LAB_00402556
LAB_00402550:
00402550  893510d04400              MOV dword ptr [DAT_0044d010],ESI  ; DAT_0044d010
LAB_00402556:
00402556  6828f14400                PUSH DAT_0044f128  ; DAT_0044f128
0040255b  68c8764400                PUSH s_Music:_%s_004476c8  ; s_Music:_%s_004476c8, str="Music: %s"
00402560  6860f04400                PUSH DAT_0044f060  ; DAT_0044f060
00402565  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0040256b  8b742420                  MOV ESI,dword ptr [ESP + Stack[0x10]]
0040256f  6a03                      PUSH 0x3
00402571  685b020000                PUSH 0x25b
00402576  685a77d800                PUSH 0xd8775a
0040257b  6a00                      PUSH 0x0
0040257d  6860f04400                PUSH DAT_0044f060  ; DAT_0044f060
00402582  56                        PUSH ESI
00402583  e808edffff                CALL FUN_00401290  ; FUN_00401290
00402588  6a14                      PUSH 0x14
0040258a  685b020000                PUSH 0x25b
0040258f  68223fa000                PUSH 0xa03f22
00402594  6a00                      PUSH 0x0
00402596  68a8764400                PUSH s_(Press_Left/Right_to_change)_004476a8  ; s_(Press_Left/Right_to_change)_004476a8, str="(Press Left/Right to change)"
0040259b  56                        PUSH ESI
0040259c  e8efecffff                CALL FUN_00401290  ; FUN_00401290
004025a1  83c43c                    ADD ESP,0x3c
004025a4  5e                        POP ESI
004025a5  c3                        RET
