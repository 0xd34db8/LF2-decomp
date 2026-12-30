; Function: bgm_select (FUN_004025d0)
; Entry: 0x004025d0
; Size: 574 bytes

FUN_004025d0:
004025d0  51                        PUSH ECX
004025d1  833d10d0440000            CMP dword ptr [DAT_0044d010],0x0  ; DAT_0044d010
004025d8  0f842e020000              JZ LAB_0040280c
004025de  8b0424                    MOV EAX,dword ptr [ESP]
004025e1  85c0                      TEST EAX,EAX
004025e3  750f                      JNZ LAB_004025f4
004025e5  6a08                      PUSH 0x8
004025e7  6a02                      PUSH 0x2
004025e9  e8824b0100                CALL FUN_00417170  ; FUN_00417170
004025ee  83c408                    ADD ESP,0x8
004025f1  83c001                    ADD EAX,0x1
LAB_004025f4:
004025f4  83f801                    CMP EAX,0x1
004025f7  7534                      JNZ LAB_0040262d
004025f9  a144774400                MOV EAX,[DAT_00447744]  ; DAT_00447744, str="bgm\\main.wma"
004025fe  8b0d48774400              MOV ECX,dword ptr [DAT_00447748]  ; DAT_00447748, str="main.wma"
00402604  8b154c774400              MOV EDX,dword ptr [DAT_0044774c]  ; DAT_0044774c, str=".wma"
0040260a  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
0040260f  a050774400                MOV AL,[DAT_00447750]  ; DAT_00447750
00402614  a2dcee4400                MOV [DAT_0044eedc],AL  ; DAT_0044eedc
00402619  890dd4ee4400              MOV dword ptr [DAT_0044eed4],ECX  ; DAT_0044eed4
0040261f  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
00402625  83c404                    ADD ESP,0x4
00402628  e983ffffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_0040262d:
0040262d  83f802                    CMP EAX,0x2
00402630  7544                      JNZ LAB_00402676
00402632  8b0d34774400              MOV ECX,dword ptr [s_bgm\stage1.wma_00447734]  ; s_bgm\stage1.wma_00447734, str="bgm\\stage1.wma"
00402638  8b1538774400              MOV EDX,dword ptr [s_stage1.wma_00447734+4]  ; s_stage1.wma_00447734+4, str="stage1.wma"
0040263e  a13c774400                MOV EAX,[s_e1.wma_00447734+8]  ; s_e1.wma_00447734+8, str="e1.wma"
00402643  890dd0ee4400              MOV dword ptr [DAT_0044eed0],ECX  ; DAT_0044eed0
00402649  668b0d40774400            MOV CX,word ptr [s_ma_00447734+0xc]  ; s_ma_00447734+0xc, str="ma"
00402650  8915d4ee4400              MOV dword ptr [DAT_0044eed4],EDX  ; DAT_0044eed4
00402656  8a1542774400              MOV DL,byte ptr [s__00447734+0xe]  ; s__00447734+0xe
0040265c  a3d8ee4400                MOV [DAT_0044eed8],EAX  ; DAT_0044eed8
00402661  66890ddcee4400            MOV word ptr [DAT_0044eedc],CX  ; DAT_0044eedc
00402668  8815deee4400              MOV byte ptr [DAT_0044eede],DL  ; DAT_0044eede
0040266e  83c404                    ADD ESP,0x4
00402671  e93affffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_00402676:
00402676  83f803                    CMP EAX,0x3
00402679  7542                      JNZ LAB_004026bd
0040267b  a124774400                MOV EAX,[s_bgm\stage2.wma_00447724]  ; s_bgm\stage2.wma_00447724, str="bgm\\stage2.wma"
00402680  8b0d28774400              MOV ECX,dword ptr [s_stage2.wma_00447724+4]  ; s_stage2.wma_00447724+4, str="stage2.wma"
00402686  8b152c774400              MOV EDX,dword ptr [s_e2.wma_00447724+8]  ; s_e2.wma_00447724+8, str="e2.wma"
0040268c  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
00402691  66a130774400              MOV AX,[s_ma_00447724+0xc]  ; s_ma_00447724+0xc, str="ma"
00402697  890dd4ee4400              MOV dword ptr [DAT_0044eed4],ECX  ; DAT_0044eed4
0040269d  8a0d32774400              MOV CL,byte ptr [s__00447724+0xe]  ; s__00447724+0xe
004026a3  66a3dcee4400              MOV [DAT_0044eedc],AX  ; DAT_0044eedc
004026a9  880ddeee4400              MOV byte ptr [DAT_0044eede],CL  ; DAT_0044eede
004026af  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
004026b5  83c404                    ADD ESP,0x4
004026b8  e9f3feffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_004026bd:
004026bd  83f804                    CMP EAX,0x4
004026c0  7542                      JNZ LAB_00402704
004026c2  8b1514774400              MOV EDX,dword ptr [DAT_00447714]  ; DAT_00447714, str="bgm\\stage3.wma"
004026c8  a118774400                MOV EAX,[DAT_00447718]  ; DAT_00447718, str="stage3.wma"
004026cd  8b0d1c774400              MOV ECX,dword ptr [DAT_0044771c]  ; DAT_0044771c, str="e3.wma"
004026d3  8915d0ee4400              MOV dword ptr [DAT_0044eed0],EDX  ; DAT_0044eed0
004026d9  668b1520774400            MOV DX,word ptr [DAT_00447720]  ; DAT_00447720, str="ma"
004026e0  a3d4ee4400                MOV [DAT_0044eed4],EAX  ; DAT_0044eed4
004026e5  a022774400                MOV AL,[DAT_00447722]  ; DAT_00447722
004026ea  890dd8ee4400              MOV dword ptr [DAT_0044eed8],ECX  ; DAT_0044eed8
004026f0  668915dcee4400            MOV word ptr [DAT_0044eedc],DX  ; DAT_0044eedc
004026f7  a2deee4400                MOV [DAT_0044eede],AL  ; DAT_0044eede
004026fc  83c404                    ADD ESP,0x4
004026ff  e9acfeffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_00402704:
00402704  83f805                    CMP EAX,0x5
00402707  7544                      JNZ LAB_0040274d
00402709  8b0d04774400              MOV ECX,dword ptr [DAT_00447704]  ; DAT_00447704, str="bgm\\stage4.wma"
0040270f  8b1508774400              MOV EDX,dword ptr [DAT_00447708]  ; DAT_00447708, str="stage4.wma"
00402715  a10c774400                MOV EAX,[DAT_0044770c]  ; DAT_0044770c, str="e4.wma"
0040271a  890dd0ee4400              MOV dword ptr [DAT_0044eed0],ECX  ; DAT_0044eed0
00402720  668b0d10774400            MOV CX,word ptr [DAT_00447710]  ; DAT_00447710, str="ma"
00402727  8915d4ee4400              MOV dword ptr [DAT_0044eed4],EDX  ; DAT_0044eed4
0040272d  8a1512774400              MOV DL,byte ptr [DAT_00447712]  ; DAT_00447712
00402733  a3d8ee4400                MOV [DAT_0044eed8],EAX  ; DAT_0044eed8
00402738  66890ddcee4400            MOV word ptr [DAT_0044eedc],CX  ; DAT_0044eedc
0040273f  8815deee4400              MOV byte ptr [DAT_0044eede],DL  ; DAT_0044eede
00402745  83c404                    ADD ESP,0x4
00402748  e963feffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_0040274d:
0040274d  83f806                    CMP EAX,0x6
00402750  7542                      JNZ LAB_00402794
00402752  a1f4764400                MOV EAX,[DAT_004476f4]  ; DAT_004476f4, str="bgm\\stage5.wma"
00402757  8b0df8764400              MOV ECX,dword ptr [DAT_004476f8]  ; DAT_004476f8, str="stage5.wma"
0040275d  8b15fc764400              MOV EDX,dword ptr [DAT_004476fc]  ; DAT_004476fc, str="e5.wma"
00402763  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
00402768  66a100774400              MOV AX,[DAT_00447700]  ; DAT_00447700, str="ma"
0040276e  890dd4ee4400              MOV dword ptr [DAT_0044eed4],ECX  ; DAT_0044eed4
00402774  8a0d02774400              MOV CL,byte ptr [DAT_00447702]  ; DAT_00447702
0040277a  66a3dcee4400              MOV [DAT_0044eedc],AX  ; DAT_0044eedc
00402780  880ddeee4400              MOV byte ptr [DAT_0044eede],CL  ; DAT_0044eede
00402786  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
0040278c  83c404                    ADD ESP,0x4
0040278f  e91cfeffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_00402794:
00402794  83f807                    CMP EAX,0x7
00402797  7538                      JNZ LAB_004027d1
00402799  8b15e4764400              MOV EDX,dword ptr [DAT_004476e4]  ; DAT_004476e4, str="bgm\\boss1.wma"
0040279f  a1e8764400                MOV EAX,[DAT_004476e8]  ; DAT_004476e8, str="boss1.wma"
004027a4  8b0dec764400              MOV ECX,dword ptr [DAT_004476ec]  ; DAT_004476ec, str="1.wma"
004027aa  8915d0ee4400              MOV dword ptr [DAT_0044eed0],EDX  ; DAT_0044eed0
004027b0  668b15f0764400            MOV DX,word ptr [DAT_004476f0]  ; DAT_004476f0
004027b7  a3d4ee4400                MOV [DAT_0044eed4],EAX  ; DAT_0044eed4
004027bc  890dd8ee4400              MOV dword ptr [DAT_0044eed8],ECX  ; DAT_0044eed8
004027c2  668915dcee4400            MOV word ptr [DAT_0044eedc],DX  ; DAT_0044eedc
004027c9  83c404                    ADD ESP,0x4
004027cc  e9dffdffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_004027d1:
004027d1  83f808                    CMP EAX,0x8
004027d4  752e                      JNZ LAB_00402804
004027d6  a1d4764400                MOV EAX,[s_bgm\boss2.wma_004476d4]  ; s_bgm\boss2.wma_004476d4, str="bgm\\boss2.wma"
004027db  8b0dd8764400              MOV ECX,dword ptr [s_boss2.wma_004476d4+4]  ; s_boss2.wma_004476d4+4, str="boss2.wma"
004027e1  8b15dc764400              MOV EDX,dword ptr [s_2.wma_004476d4+8]  ; s_2.wma_004476d4+8, str="2.wma"
004027e7  a3d0ee4400                MOV [DAT_0044eed0],EAX  ; DAT_0044eed0
004027ec  66a1e0764400              MOV AX,[s_a_004476d4+0xc]  ; s_a_004476d4+0xc
004027f2  66a3dcee4400              MOV [DAT_0044eedc],AX  ; DAT_0044eedc
004027f8  890dd4ee4400              MOV dword ptr [DAT_0044eed4],ECX  ; DAT_0044eed4
004027fe  8915d8ee4400              MOV dword ptr [DAT_0044eed8],EDX  ; DAT_0044eed8
LAB_00402804:
00402804  83c404                    ADD ESP,0x4
00402807  e9a4fdffff                JMP FUN_004025b0  ; FUN_004025b0
LAB_0040280c:
0040280c  59                        POP ECX
0040280d  c3                        RET
