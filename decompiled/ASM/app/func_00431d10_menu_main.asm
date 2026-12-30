; Function: menu_main (FUN_00431d10)
; Entry: 0x00431d10
; Size: 3479 bytes

FUN_00431d10:
00431d10  81ec08070000              SUB ESP,0x708
00431d16  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00431d1b  33c4                      XOR EAX,ESP
00431d1d  89842404070000            MOV dword ptr [ESP + local_4],EAX
00431d24  8b842410070000            MOV EAX,dword ptr [ESP + Stack[0x8]]
00431d2b  8b942418070000            MOV EDX,dword ptr [ESP + Stack[0x10]]
00431d32  56                        PUSH ESI
00431d33  8bb42410070000            MOV ESI,dword ptr [ESP + Stack[0x4]]
00431d3a  6865251200                PUSH 0x122565
00431d3f  6826020000                PUSH 0x226
00431d44  681a030000                PUSH 0x31a
00431d49  894c241c                  MOV dword ptr [ESP + local_6fc],ECX
00431d4d  8b8c2424070000            MOV ECX,dword ptr [ESP + Stack[0xc]]
00431d54  6a00                      PUSH 0x0
00431d56  6a00                      PUSH 0x0
00431d58  89742420                  MOV dword ptr [ESP + local_700],ESI
00431d5c  8944241c                  MOV dword ptr [ESP + local_704],EAX
00431d60  894c2418                  MOV dword ptr [ESP + local_708],ECX
00431d64  89542428                  MOV dword ptr [ESP + local_6f8],EDX
00431d68  c7057c1b450000000000      MOV dword ptr [DAT_00451b7c],0x0  ; DAT_00451b7c
00431d72  e8e933feff                CALL FUN_00415160  ; FUN_00415160
00431d77  83c414                    ADD ESP,0x14
00431d7a  833dac11450000            CMP dword ptr [DAT_004511ac],0x0  ; DAT_004511ac
00431d81  7505                      JNZ LAB_00431d88
00431d83  e8b81affff                CALL FUN_00423840  ; FUN_00423840
LAB_00431d88:
00431d88  53                        PUSH EBX
00431d89  55                        PUSH EBP
00431d8a  57                        PUSH EDI
00431d8b  e84019ffff                CALL FUN_004236d0  ; FUN_004236d0
00431d90  a1a43d4500                MOV EAX,[DAT_00453da4]  ; DAT_00453da4
00431d95  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
00431d9b  56                        PUSH ESI
00431d9c  6a00                      PUSH 0x0
00431d9e  6a01                      PUSH 0x1
00431da0  6aff                      PUSH -0x1
00431da2  50                        PUSH EAX
00431da3  6a00                      PUSH 0x0
00431da5  e866d20000                CALL FUN_0043f010  ; FUN_0043f010
00431daa  8b0da43d4500              MOV ECX,dword ptr [DAT_00453da4]  ; DAT_00453da4
00431db0  56                        PUSH ESI
00431db1  6a00                      PUSH 0x0
00431db3  6a01                      PUSH 0x1
00431db5  6a01                      PUSH 0x1
00431db7  83c160                    ADD ECX,0x60
00431dba  51                        PUSH ECX
00431dbb  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00431dc1  6899000000                PUSH 0x99
00431dc6  e845d20000                CALL FUN_0043f010  ; FUN_0043f010
00431dcb  b907000000                MOV ECX,0x7
00431dd0  bed8984400                MOV ESI,DAT_004498d8  ; DAT_004498d8, str="bz\"Pasvl Xqqg-\"Vtbtvkz\"Zooi"
00431dd5  8d7c2428                  LEA EDI,[ESP + 0x28]
00431dd9  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_004498d8, str="bz\"Pasvl Xqqg-\"Vtbtvkz\"Zooi", s_asvl_Xqqg-"Vtbtvkz"Zooi_004498dc, str="asvl Xqqg-\"Vtbtvkz\"Zooi"
00431ddb  b907000000                MOV ECX,0x7
00431de0  beb8984400                MOV ESI,DAT_004498b8  ; DAT_004498b8, str="1:;<-3238-\"dlm\"uihjws!thsftyee"
00431de5  8d7c2444                  LEA EDI,[ESP + 0x44]
00431de9  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_004498b8, str="1:;<-3238-\"dlm\"uihjws!thsftyee", DAT_004498bc, str="-3238-\"dlm\"uihjws!thsftyee"
00431deb  8b1d7c754500              MOV EBX,dword ptr [DAT_0045757c]  ; DAT_0045757c
00431df1  66a5                      MOVSW ES:EDI,ESI  ; DAT_004498bc, str="-3238-\"dlm\"uihjws!thsftyee"
00431df3  a4                        MOVSB ES:EDI,ESI  ; s_238-"dlm"uihjws!thsftyee_004498be, str="238-\"dlm\"uihjws!thsftyee"
00431df4  b907000000                MOV ECX,0x7
00431df9  be04924400                MOV ESI,DAT_00449204  ; DAT_00449204, str="huvs:01zwx0OiuvoeGkjhugu.dqp"
00431dfe  8d7c2478                  LEA EDI,[ESP + 0x78]
00431e02  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_00449204, str="huvs:01zwx0OiuvoeGkjhugu.dqp", s_:01zwx0OiuvoeGkjhugu.dqp_00449208, str=":01zwx0OiuvoeGkjhugu.dqp"
00431e04  8d442428                  LEA EAX,[ESP + 0x28]
00431e08  81c3eb010000              ADD EBX,0x1eb
00431e0e  a4                        MOVSB ES:EDI,ESI  ; s_:01zwx0OiuvoeGkjhugu.dqp_00449208, str=":01zwx0OiuvoeGkjhugu.dqp"
00431e0f  33c9                      XOR ECX,ECX
00431e11  8d7001                    LEA ESI,[EAX + 0x1]
LAB_00431e14:
00431e14  8a10                      MOV DL,byte ptr [EAX]
00431e16  83c001                    ADD EAX,0x1
00431e19  84d2                      TEST DL,DL
00431e1b  75f7                      JNZ LAB_00431e14
00431e1d  2bc6                      SUB EAX,ESI
00431e1f  7422                      JZ LAB_00431e43
LAB_00431e21:
00431e21  8ad1                      MOV DL,CL
00431e23  80e203                    AND DL,0x3
00431e26  28540c28                  SUB byte ptr [ESP + ECX*0x1 + local_6ef],DL
00431e2a  8d442428                  LEA EAX,[ESP + 0x28]
00431e2e  83c101                    ADD ECX,0x1
00431e31  8d7001                    LEA ESI,[EAX + 0x1]
LAB_00431e34:
00431e34  8a10                      MOV DL,byte ptr [EAX]
00431e36  83c001                    ADD EAX,0x1
00431e39  84d2                      TEST DL,DL
00431e3b  75f7                      JNZ LAB_00431e34
00431e3d  2bc6                      SUB EAX,ESI
00431e3f  3bc8                      CMP ECX,EAX
00431e41  72de                      JC LAB_00431e21
LAB_00431e43:
00431e43  8d442444                  LEA EAX,[ESP + 0x44]
00431e47  33c9                      XOR ECX,ECX
00431e49  8d7001                    LEA ESI,[EAX + 0x1]
00431e4c  8d642400                  LEA ESP,[ESP]
LAB_00431e50:
00431e50  8a10                      MOV DL,byte ptr [EAX]
00431e52  83c001                    ADD EAX,0x1
00431e55  84d2                      TEST DL,DL
00431e57  75f7                      JNZ LAB_00431e50
00431e59  2bc6                      SUB EAX,ESI
00431e5b  7424                      JZ LAB_00431e81
00431e5d  8d4900                    LEA ECX,[ECX]
LAB_00431e60:
00431e60  8ac1                      MOV AL,CL
00431e62  2403                      AND AL,0x3
00431e64  28440c44                  SUB byte ptr [ESP + ECX*0x1 + local_6d4+0x1],AL
00431e68  8d442444                  LEA EAX,[ESP + 0x44]
00431e6c  83c101                    ADD ECX,0x1
00431e6f  8d7001                    LEA ESI,[EAX + 0x1]
LAB_00431e72:
00431e72  8a10                      MOV DL,byte ptr [EAX]
00431e74  83c001                    ADD EAX,0x1
00431e77  84d2                      TEST DL,DL
00431e79  75f7                      JNZ LAB_00431e72
00431e7b  2bc6                      SUB EAX,ESI
00431e7d  3bc8                      CMP ECX,EAX
00431e7f  72df                      JC LAB_00431e60
LAB_00431e81:
00431e81  8d442478                  LEA EAX,[ESP + 0x78]
00431e85  33c9                      XOR ECX,ECX
00431e87  8d7001                    LEA ESI,[EAX + 0x1]
00431e8a  8d9b00000000              LEA EBX,[EBX]
LAB_00431e90:
00431e90  8a10                      MOV DL,byte ptr [EAX]
00431e92  83c001                    ADD EAX,0x1
00431e95  84d2                      TEST DL,DL
00431e97  75f7                      JNZ LAB_00431e90
00431e99  2bc6                      SUB EAX,ESI
00431e9b  7425                      JZ LAB_00431ec2
00431e9d  8d4900                    LEA ECX,[ECX]
LAB_00431ea0:
00431ea0  8ad1                      MOV DL,CL
00431ea2  80e203                    AND DL,0x3
00431ea5  28540c78                  SUB byte ptr [ESP + ECX*0x1 + local_6a0+0x1],DL
00431ea9  8d442478                  LEA EAX,[ESP + 0x78]
00431ead  83c101                    ADD ECX,0x1
00431eb0  8d7001                    LEA ESI,[EAX + 0x1]
LAB_00431eb3:
00431eb3  8a10                      MOV DL,byte ptr [EAX]
00431eb5  83c001                    ADD EAX,0x1
00431eb8  84d2                      TEST DL,DL
00431eba  75f7                      JNZ LAB_00431eb3
00431ebc  2bc6                      SUB EAX,ESI
00431ebe  3bc8                      CMP ECX,EAX
00431ec0  72de                      JC LAB_00431ea0
LAB_00431ec2:
00431ec2  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00431ec8  53                        PUSH EBX
00431ec9  684f020000                PUSH 0x24f
00431ece  685077d000                PUSH 0xd07750
00431ed3  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00431ed8  8d442438                  LEA EAX,[ESP + 0x38]
00431edc  50                        PUSH EAX
00431edd  51                        PUSH ECX
00431ede  e8adf3fcff                CALL FUN_00401290  ; FUN_00401290
00431ee3  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00431ee8  8d7b14                    LEA EDI,[EBX + 0x14]
00431eeb  57                        PUSH EDI
00431eec  684f020000                PUSH 0x24f
00431ef1  685077d000                PUSH 0xd07750
00431ef6  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00431efb  8d54246c                  LEA EDX,[ESP + 0x6c]
00431eff  52                        PUSH EDX
00431f00  50                        PUSH EAX
00431f01  e88af3fcff                CALL FUN_00401290  ; FUN_00401290
00431f06  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00431f0c  8d7328                    LEA ESI,[EBX + 0x28]
00431f0f  56                        PUSH ESI
00431f10  684f020000                PUSH 0x24f
00431f15  685077d000                PUSH 0xd07750
00431f1a  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00431f1f  8d8c24b8000000            LEA ECX,[ESP + 0xb8]
00431f26  51                        PUSH ECX
00431f27  52                        PUSH EDX
00431f28  e863f3fcff                CALL FUN_00401290  ; FUN_00401290
00431f2d  8b2d98704400              MOV EBP,dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00431f33  83c448                    ADD ESP,0x48
00431f36  813df04645004f020000      CMP dword ptr [DAT_004546f0],0x24f  ; DAT_004546f0
00431f40  0f8e8a000000              JLE LAB_00431fd0
00431f46  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00431f4b  8d4b1e                    LEA ECX,[EBX + 0x1e]
00431f4e  3bc1                      CMP EAX,ECX
00431f50  7e7e                      JLE LAB_00431fd0
00431f52  8d533c                    LEA EDX,[EBX + 0x3c]
00431f55  3bc2                      CMP EAX,EDX
00431f57  7c09                      JL LAB_00431f62
00431f59  833d7c75450000            CMP dword ptr [DAT_0045757c],0x0  ; DAT_0045757c
00431f60  756e                      JNZ LAB_00431fd0
LAB_00431f62:
00431f62  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00431f68  56                        PUSH ESI
00431f69  684f020000                PUSH 0x24f
00431f6e  68ffffff00                PUSH 0xffffff
00431f73  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00431f78  8d842488000000            LEA EAX,[ESP + 0x88]
00431f7f  50                        PUSH EAX
00431f80  51                        PUSH ECX
00431f81  e80af3fcff                CALL FUN_00401290  ; FUN_00401290
00431f86  83c418                    ADD ESP,0x18
00431f89  833dc413450000            CMP dword ptr [DAT_004513c4],0x0  ; DAT_004513c4
00431f90  753e                      JNZ LAB_00431fd0
00431f92  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00431f99  7535                      JNZ LAB_00431fd0
00431f9b  6a00                      PUSH 0x0
00431f9d  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00431fa2  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00431fac  e87ffafcff                CALL FUN_00401a30  ; FUN_00401a30
00431fb1  682c010000                PUSH 0x12c
00431fb6  ffd5                      CALL EBP
00431fb8  6a01                      PUSH 0x1
00431fba  6a00                      PUSH 0x0
00431fbc  6a00                      PUSH 0x0
00431fbe  689c984400                PUSH s_http://littlefighter.com_0044989c  ; s_http://littlefighter.com_0044989c, str="http://littlefighter.com"
00431fc3  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00431fc8  6a00                      PUSH 0x0
00431fca  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00431fd0:
00431fd0  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00431fd5  3d63020000                CMP EAX,0x263
00431fda  0f8ea8000000              JLE LAB_00432088
00431fe0  3dae020000                CMP EAX,0x2ae
00431fe5  0f8d9d000000              JGE LAB_00432088
00431feb  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00431ff0  3bc3                      CMP EAX,EBX
00431ff2  0f8e90000000              JLE LAB_00432088
00431ff8  3bc7                      CMP EAX,EDI
00431ffa  0f8d88000000              JGE LAB_00432088
00432000  33c0                      XOR EAX,EAX
LAB_00432002:
00432002  8a4c042b                  MOV CL,byte ptr [ESP + EAX*0x1 + local_6ec]
00432006  888c04ac000000            MOV byte ptr [ESP + EAX*0x1 + local_66c+0x1],CL
0043200d  83c001                    ADD EAX,0x1
00432010  84c9                      TEST CL,CL
00432012  75ee                      JNZ LAB_00432002
00432014  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00432019  53                        PUSH EBX
0043201a  6863020000                PUSH 0x263
0043201f  68ffffff00                PUSH 0xffffff
00432024  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00432029  8d9424bc000000            LEA EDX,[ESP + 0xbc]
00432030  52                        PUSH EDX
00432031  50                        PUSH EAX
00432032  888c24ce000000            MOV byte ptr [ESP + local_662],CL
00432039  e852f2fcff                CALL FUN_00401290  ; FUN_00401290
0043203e  83c418                    ADD ESP,0x18
00432041  833dc413450000            CMP dword ptr [DAT_004513c4],0x0  ; DAT_004513c4
00432048  753e                      JNZ LAB_00432088
0043204a  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00432051  7535                      JNZ LAB_00432088
00432053  6a00                      PUSH 0x0
00432055  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043205a  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00432064  e8c7f9fcff                CALL FUN_00401a30  ; FUN_00401a30
00432069  682c010000                PUSH 0x12c
0043206e  ffd5                      CALL EBP
00432070  6a01                      PUSH 0x1
00432072  6a00                      PUSH 0x0
00432074  6a00                      PUSH 0x0
00432076  6884984400                PUSH s_http://martiwong.com_00449884  ; s_http://martiwong.com_00449884, str="http://martiwong.com"
0043207b  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00432080  6a00                      PUSH 0x0
00432082  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00432088:
00432088  813df0464500b4020000      CMP dword ptr [DAT_004546f0],0x2b4  ; DAT_004546f0
00432092  0f8e9f000000              JLE LAB_00432137
00432098  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
0043209d  3bc3                      CMP EAX,EBX
0043209f  0f8e92000000              JLE LAB_00432137
004320a5  3bc7                      CMP EAX,EDI
004320a7  0f8d8a000000              JGE LAB_00432137
004320ad  33c0                      XOR EAX,EAX
004320af  90                        NOP
LAB_004320b0:
004320b0  8a4c0437                  MOV CL,byte ptr [ESP + EAX*0x1 + local_6e0]
004320b4  888c04ac000000            MOV byte ptr [ESP + EAX*0x1 + local_66c+0x1],CL
004320bb  83c001                    ADD EAX,0x1
004320be  84c9                      TEST CL,CL
004320c0  75ee                      JNZ LAB_004320b0
004320c2  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004320c8  53                        PUSH EBX
004320c9  68b6020000                PUSH 0x2b6
004320ce  68ffffff00                PUSH 0xffffff
004320d3  888c24c4000000            MOV byte ptr [ESP + local_660],CL
004320da  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
004320df  8d8c24bc000000            LEA ECX,[ESP + 0xbc]
004320e6  51                        PUSH ECX
004320e7  52                        PUSH EDX
004320e8  e8a3f1fcff                CALL FUN_00401290  ; FUN_00401290
004320ed  83c418                    ADD ESP,0x18
004320f0  833dc413450000            CMP dword ptr [DAT_004513c4],0x0  ; DAT_004513c4
004320f7  753e                      JNZ LAB_00432137
004320f9  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00432100  7535                      JNZ LAB_00432137
00432102  6a00                      PUSH 0x0
00432104  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00432109  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00432113  e818f9fcff                CALL FUN_00401a30  ; FUN_00401a30
00432118  682c010000                PUSH 0x12c
0043211d  ffd5                      CALL EBP
0043211f  6a01                      PUSH 0x1
00432121  6a00                      PUSH 0x0
00432123  6a00                      PUSH 0x0
00432125  686c984400                PUSH s_http://lf2.net/starsky_0044986c  ; s_http://lf2.net/starsky_0044986c, str="http://lf2.net/starsky"
0043212a  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
0043212f  6a00                      PUSH 0x0
00432131  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00432137:
00432137  8b5c2418                  MOV EBX,dword ptr [ESP + local_700]
0043213b  8b35a43d4500              MOV ESI,dword ptr [DAT_00453da4]  ; DAT_00453da4
00432141  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00432147  53                        PUSH EBX
00432148  6a00                      PUSH 0x0
0043214a  6a01                      PUSH 0x1
0043214c  6a01                      PUSH 0x1
0043214e  81c6ce000000              ADD ESI,0xce
00432154  56                        PUSH ESI
00432155  68f4000000                PUSH 0xf4
0043215a  e8b1ce0000                CALL FUN_0043f010  ; FUN_0043f010
0043215f  803daff1440000            CMP byte ptr [DAT_0044f1af],0x0  ; DAT_0044f1af
00432166  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043216c  53                        PUSH EBX
0043216d  6a00                      PUSH 0x0
0043216f  8dbea0000000              LEA EDI,[ESI + 0xa0]
00432175  6a01                      PUSH 0x1
00432177  7e04                      JLE LAB_0043217d
00432179  6a32                      PUSH 0x32
0043217b  eb02                      JMP LAB_0043217f
LAB_0043217d:
0043217d  6a33                      PUSH 0x33
LAB_0043217f:
0043217f  57                        PUSH EDI
00432180  6801010000                PUSH 0x101
00432185  e886ce0000                CALL FUN_0043f010  ; FUN_0043f010
0043218a  8b442410                  MOV EAX,dword ptr [ESP + local_708]
0043218e  833800                    CMP dword ptr [EAX],0x0
00432191  751b                      JNZ LAB_004321ae
00432193  53                        PUSH EBX
00432194  6a00                      PUSH 0x0
00432196  6a00                      PUSH 0x0
00432198  6a02                      PUSH 0x2
0043219a  8d4efe                    LEA ECX,[ESI + -0x2]
0043219d  51                        PUSH ECX
0043219e  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004321a4  6821010000                PUSH 0x121
004321a9  e862ce0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004321ae:
004321ae  8b542410                  MOV EDX,dword ptr [ESP + local_708]
004321b2  833a01                    CMP dword ptr [EDX],0x1
004321b5  751b                      JNZ LAB_004321d2
004321b7  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004321bd  53                        PUSH EBX
004321be  6a00                      PUSH 0x0
004321c0  6a00                      PUSH 0x0
004321c2  6a03                      PUSH 0x3
004321c4  8d4619                    LEA EAX,[ESI + 0x19]
004321c7  50                        PUSH EAX
004321c8  6813010000                PUSH 0x113
004321cd  e83ece0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004321d2:
004321d2  8b4c2410                  MOV ECX,dword ptr [ESP + local_708]
004321d6  833902                    CMP dword ptr [ECX],0x2
004321d9  751b                      JNZ LAB_004321f6
004321db  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004321e1  53                        PUSH EBX
004321e2  6a00                      PUSH 0x0
004321e4  6a00                      PUSH 0x0
004321e6  6a04                      PUSH 0x4
004321e8  8d5634                    LEA EDX,[ESI + 0x34]
004321eb  52                        PUSH EDX
004321ec  6801010000                PUSH 0x101
004321f1  e81ace0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004321f6:
004321f6  8b442410                  MOV EAX,dword ptr [ESP + local_708]
004321fa  833803                    CMP dword ptr [EAX],0x3
004321fd  751b                      JNZ LAB_0043221a
004321ff  53                        PUSH EBX
00432200  6a00                      PUSH 0x0
00432202  6a00                      PUSH 0x0
00432204  6a05                      PUSH 0x5
00432206  8d4e4f                    LEA ECX,[ESI + 0x4f]
00432209  51                        PUSH ECX
0043220a  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00432210  6801010000                PUSH 0x101
00432215  e8f6cd0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043221a:
0043221a  8b542410                  MOV EDX,dword ptr [ESP + local_708]
0043221e  833a04                    CMP dword ptr [EDX],0x4
00432221  751b                      JNZ LAB_0043223e
00432223  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00432229  53                        PUSH EBX
0043222a  6a00                      PUSH 0x0
0043222c  6a00                      PUSH 0x0
0043222e  6a26                      PUSH 0x26
00432230  8d4669                    LEA EAX,[ESI + 0x69]
00432233  50                        PUSH EAX
00432234  6822010000                PUSH 0x122
00432239  e8d2cd0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043223e:
0043223e  8b4c2410                  MOV ECX,dword ptr [ESP + local_708]
00432242  833905                    CMP dword ptr [ECX],0x5
00432245  751e                      JNZ LAB_00432265
00432247  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043224d  53                        PUSH EBX
0043224e  6a00                      PUSH 0x0
00432250  6a00                      PUSH 0x0
00432252  6a06                      PUSH 0x6
00432254  8d9685000000              LEA EDX,[ESI + 0x85]
0043225a  52                        PUSH EDX
0043225b  682b010000                PUSH 0x12b
00432260  e8abcd0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00432265:
00432265  8b442410                  MOV EAX,dword ptr [ESP + local_708]
00432269  833806                    CMP dword ptr [EAX],0x6
0043226c  7518                      JNZ LAB_00432286
0043226e  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00432274  53                        PUSH EBX
00432275  6a00                      PUSH 0x0
00432277  6a00                      PUSH 0x0
00432279  6a31                      PUSH 0x31
0043227b  57                        PUSH EDI
0043227c  6801010000                PUSH 0x101
00432281  e88acd0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00432286:
00432286  8b4c2410                  MOV ECX,dword ptr [ESP + local_708]
0043228a  833907                    CMP dword ptr [ECX],0x7
0043228d  751e                      JNZ LAB_004322ad
0043228f  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00432295  53                        PUSH EBX
00432296  6a00                      PUSH 0x0
00432298  6a00                      PUSH 0x0
0043229a  6a07                      PUSH 0x7
0043229c  81c6bc000000              ADD ESI,0xbc
004322a2  56                        PUSH ESI
004322a3  6838010000                PUSH 0x138
004322a8  e863cd0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004322ad:
004322ad  8b4c241c                  MOV ECX,dword ptr [ESP + local_6fc]
004322b1  e8baf8ffff                CALL FUN_00431b70  ; FUN_00431b70
004322b6  8b4c2410                  MOV ECX,dword ptr [ESP + local_708]
004322ba  33d2                      XOR EDX,EDX
004322bc  3915a4134500              CMP dword ptr [DAT_004513a4],EDX  ; DAT_004513a4
004322c2  7425                      JZ LAB_004322e9
004322c4  8301ff                    ADD dword ptr [ECX],-0x1
004322c7  8915c0134500              MOV dword ptr [DAT_004513c0],EDX  ; DAT_004513c0
004322cd  7906                      JNS LAB_004322d5
004322cf  c70107000000              MOV dword ptr [ECX],0x7
LAB_004322d5:
004322d5  803daff1440000            CMP byte ptr [DAT_0044f1af],0x0  ; DAT_0044f1af
004322dc  7e0b                      JLE LAB_004322e9
004322de  833906                    CMP dword ptr [ECX],0x6
004322e1  7506                      JNZ LAB_004322e9
004322e3  c70105000000              MOV dword ptr [ECX],0x5
LAB_004322e9:
004322e9  3915a8134500              CMP dword ptr [DAT_004513a8],EDX  ; DAT_004513a8
004322ef  742d                      JZ LAB_0043231e
004322f1  8b01                      MOV EAX,dword ptr [ECX]
004322f3  83c001                    ADD EAX,0x1
004322f6  2507000080                AND EAX,0x80000007
004322fb  8915c0134500              MOV dword ptr [DAT_004513c0],EDX  ; DAT_004513c0
00432301  7905                      JNS LAB_00432308
00432303  48                        DEC EAX
00432304  83c8f8                    OR EAX,0xfffffff8
00432307  40                        INC EAX
LAB_00432308:
00432308  8901                      MOV dword ptr [ECX],EAX
0043230a  803daff1440000            CMP byte ptr [DAT_0044f1af],0x0  ; DAT_0044f1af
00432311  7e0b                      JLE LAB_0043231e
00432313  83f806                    CMP EAX,0x6
00432316  7506                      JNZ LAB_0043231e
00432318  c70107000000              MOV dword ptr [ECX],0x7
LAB_0043231e:
0043231e  3915b4134500              CMP dword ptr [DAT_004513b4],EDX  ; DAT_004513b4
00432324  0f84ce050000              JZ LAB_004328f8
0043232a  8b542410                  MOV EDX,dword ptr [ESP + local_708]
0043232e  833a07                    CMP dword ptr [EDX],0x7
00432331  c705c013450000000000      MOV dword ptr [DAT_004513c0],0x0  ; DAT_004513c0
0043233b  7d0c                      JGE LAB_00432349
0043233d  6a00                      PUSH 0x0
0043233f  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00432344  e8e7f6fcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00432349:
00432349  8b442410                  MOV EAX,dword ptr [ESP + local_708]
0043234d  8b742414                  MOV ESI,dword ptr [ESP + local_704]
00432351  33ff                      XOR EDI,EDI
00432353  3938                      CMP dword ptr [EAX],EDI
00432355  bb64000000                MOV EBX,0x64
0043235a  7531                      JNZ LAB_0043238d
0043235c  8b4c2420                  MOV ECX,dword ptr [ESP + local_6f8]
00432360  8939                      MOV dword ptr [ECX],EDI
00432362  c70603000000              MOV dword ptr [ESI],0x3
00432368  891d24d04400              MOV dword ptr [DAT_0044d024],EBX  ; DAT_0044d024
0043236e  c70528d0440001000000      MOV dword ptr [DAT_0044d028],0x1  ; DAT_0044d028
00432378  893dc0134500              MOV dword ptr [DAT_004513c0],EDI  ; DAT_004513c0
0043237e  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
00432388  e88315ffff                CALL FUN_00423910  ; FUN_00423910
LAB_0043238d:
0043238d  8b542410                  MOV EDX,dword ptr [ESP + local_708]
00432391  833a01                    CMP dword ptr [EDX],0x1
00432394  7531                      JNZ LAB_004323c7
00432396  8b442420                  MOV EAX,dword ptr [ESP + local_6f8]
0043239a  8938                      MOV dword ptr [EAX],EDI
0043239c  c70603000000              MOV dword ptr [ESI],0x3
004323a2  891d24d04400              MOV dword ptr [DAT_0044d024],EBX  ; DAT_0044d024
004323a8  c70528d0440001000000      MOV dword ptr [DAT_0044d028],0x1  ; DAT_0044d028
004323b2  893dc0134500              MOV dword ptr [DAT_004513c0],EDI  ; DAT_004513c0
004323b8  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
004323c2  e84915ffff                CALL FUN_00423910  ; FUN_00423910
LAB_004323c7:
004323c7  8b4c2410                  MOV ECX,dword ptr [ESP + local_708]
004323cb  833902                    CMP dword ptr [ECX],0x2
004323ce  7527                      JNZ LAB_004323f7
004323d0  c70614000000              MOV dword ptr [ESI],0x14
004323d6  893d24d04400              MOV dword ptr [DAT_0044d024],EDI  ; DAT_0044d024
004323dc  893d28d04400              MOV dword ptr [DAT_0044d028],EDI  ; DAT_0044d028
004323e2  893dc0134500              MOV dword ptr [DAT_004513c0],EDI  ; DAT_004513c0
004323e8  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
004323f2  e81915ffff                CALL FUN_00423910  ; FUN_00423910
LAB_004323f7:
004323f7  8b542410                  MOV EDX,dword ptr [ESP + local_708]
004323fb  833a03                    CMP dword ptr [EDX],0x3
004323fe  7527                      JNZ LAB_00432427
00432400  c70678000000              MOV dword ptr [ESI],0x78
00432406  893d24d04400              MOV dword ptr [DAT_0044d024],EDI  ; DAT_0044d024
0043240c  893d28d04400              MOV dword ptr [DAT_0044d028],EDI  ; DAT_0044d028
00432412  893dc0134500              MOV dword ptr [DAT_004513c0],EDI  ; DAT_004513c0
00432418  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
00432422  e8e914ffff                CALL FUN_00423910  ; FUN_00423910
LAB_00432427:
00432427  8b442410                  MOV EAX,dword ptr [ESP + local_708]
0043242b  833804                    CMP dword ptr [EAX],0x4
0043242e  7531                      JNZ LAB_00432461
00432430  8b4c2420                  MOV ECX,dword ptr [ESP + local_6f8]
00432434  8939                      MOV dword ptr [ECX],EDI
00432436  c70603000000              MOV dword ptr [ESI],0x3
0043243c  891d24d04400              MOV dword ptr [DAT_0044d024],EBX  ; DAT_0044d024
00432442  c70528d0440001000000      MOV dword ptr [DAT_0044d028],0x1  ; DAT_0044d028
0043244c  893dc0134500              MOV dword ptr [DAT_004513c0],EDI  ; DAT_004513c0
00432452  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
0043245c  e8af14ffff                CALL FUN_00423910  ; FUN_00423910
LAB_00432461:
00432461  8b542410                  MOV EDX,dword ptr [ESP + local_708]
00432465  833a05                    CMP dword ptr [EDX],0x5
00432468  7525                      JNZ LAB_0043248f
0043246a  c70602000000              MOV dword ptr [ESI],0x2
00432470  c7052c0c450001000000      MOV dword ptr [DAT_00450c2c],0x1  ; DAT_00450c2c
0043247a  893dc0134500              MOV dword ptr [DAT_004513c0],EDI  ; DAT_004513c0
00432480  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
0043248a  e88114ffff                CALL FUN_00423910  ; FUN_00423910
LAB_0043248f:
0043248f  8b442410                  MOV EAX,dword ptr [ESP + local_708]
00432493  833806                    CMP dword ptr [EAX],0x6
00432496  0f853f040000              JNZ LAB_004328db
0043249c  8b4c241c                  MOV ECX,dword ptr [ESP + local_6fc]
004324a0  e8cbf7ffff                CALL FUN_00431c70  ; FUN_00431c70
004324a5  682c010000                PUSH 0x12c
004324aa  ffd5                      CALL EBP
004324ac  6804010000                PUSH 0x104
004324b1  8d8c2414010000            LEA ECX,[ESP + 0x114]
004324b8  57                        PUSH EDI
004324b9  51                        PUSH ECX
004324ba  e8e12b0100                CALL memset  ; memset
004324bf  6a58                      PUSH 0x58
004324c1  8d9424bc000000            LEA EDX,[ESP + 0xbc]
004324c8  57                        PUSH EDI
004324c9  52                        PUSH EDX
004324ca  e8d12b0100                CALL memset  ; memset
004324cf  8d842428010000            LEA EAX,[ESP + 0x128]
004324d6  57                        PUSH EDI
004324d7  57                        PUSH EDI
004324d8  c78424cc00000058000000    MOV dword ptr [ESP + local_66c],0x58
004324e3  89bc24d0000000            MOV dword ptr [ESP + local_668],EDI
004324ea  898424e8000000            MOV dword ptr [ESP + local_650],EAX
004324f1  c7842434020000633a5c00    MOV dword ptr [ESP + local_504],Rsrc_Bitmap_MENU_BACK8_404.ImageData[17539]  ; Rsrc_Bitmap_MENU_BACK8_404.ImageData[17539]
004324fc  c78424d8000000c09c4400    MOV dword ptr [ESP + local_660],s_LF2_recording_files_(*.lfr)_00449cc0  ; s_LF2_recording_files_(*.lfr)_00449cc0, str="LF2 recording files (*.lfr)"
00432507  ff15a4714400              CALL dword ptr [PTR__getcwd_004471a4]  ; PTR__getcwd_004471a4
0043250d  83c420                    ADD ESP,0x20
00432510  3bc7                      CMP EAX,EDI
00432512  7472                      JZ LAB_00432586
00432514  8db42414020000            LEA ESI,[ESP + 0x214]
0043251b  8bc8                      MOV ECX,EAX
0043251d  2bf0                      SUB ESI,EAX
0043251f  90                        NOP
LAB_00432520:
00432520  8a11                      MOV DL,byte ptr [ECX]
00432522  881431                    MOV byte ptr [ECX + ESI*0x1],DL
00432525  83c101                    ADD ECX,0x1
00432528  84d2                      TEST DL,DL
0043252a  75f4                      JNZ LAB_00432520
0043252c  8db42418030000            LEA ESI,[ESP + 0x318]
00432533  8bc8                      MOV ECX,EAX
00432535  2bf0                      SUB ESI,EAX
LAB_00432537:
00432537  8a11                      MOV DL,byte ptr [ECX]
00432539  881431                    MOV byte ptr [ECX + ESI*0x1],DL
0043253c  83c101                    ADD ECX,0x1
0043253f  84d2                      TEST DL,DL
00432541  75f4                      JNZ LAB_00432537
00432543  50                        PUSH EAX
00432544  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043254a  8d842418020000            LEA EAX,[ESP + 0x218]
00432551  83c404                    ADD ESP,0x4
00432554  83c0ff                    ADD EAX,-0x1
LAB_00432557:
00432557  8a4801                    MOV CL,byte ptr [EAX + local_504]
0043255a  83c001                    ADD EAX,0x1
0043255d  84c9                      TEST CL,CL
0043255f  75f6                      JNZ LAB_00432557
00432561  8b0db49c4400              MOV ECX,dword ptr [s_\recording_00449cb4]  ; s_\recording_00449cb4, str="\\recording"
00432567  8b15b89c4400              MOV EDX,dword ptr [s_ording_00449cb4+4]  ; s_ording_00449cb4+4, str="ording"
0043256d  8908                      MOV dword ptr [EAX],ECX
0043256f  668b0dbc9c4400            MOV CX,word ptr [s_ng_00449cb4+8]  ; s_ng_00449cb4+8, str="ng"
00432576  895004                    MOV dword ptr [EAX + local_4ff],EDX
00432579  8a15be9c4400              MOV DL,byte ptr [s__00449cb4+0xa]  ; s__00449cb4+0xa
0043257f  66894808                  MOV word ptr [EAX + local_4fb],CX
00432583  88500a                    MOV byte ptr [EAX + local_4f9],DL
LAB_00432586:
00432586  8d842414020000            LEA EAX,[ESP + 0x214]
0043258d  898424d8000000            MOV dword ptr [ESP + local_640],EAX
00432594  b803010000                MOV EAX,0x103
00432599  8d9424ac000000            LEA EDX,[ESP + 0xac]
004325a0  8d8c2410060000            LEA ECX,[ESP + 0x610]
004325a7  52                        PUSH EDX
004325a8  898424d0000000            MOV dword ptr [ESP + local_64c],EAX
004325af  898c24d4000000            MOV dword ptr [ESP + local_648],ECX
004325b6  898424d8000000            MOV dword ptr [ESP + local_644],EAX
004325bd  c78424e400000004180000    MOV dword ptr [ESP + local_638],0x1804
004325c8  ff1500704400              CALL dword ptr [PTR_GetOpenFileNameA_00447000]  ; PTR_GetOpenFileNameA_00447000
004325ce  85c0                      TEST EAX,EAX
004325d0  8b3da0714400              MOV EDI,dword ptr [PTR__chdir_004471a0]  ; PTR__chdir_004471a0
004325d6  0f84f0020000              JZ LAB_004328cc
004325dc  8d842418030000            LEA EAX,[ESP + 0x318]
004325e3  50                        PUSH EAX
004325e4  ffd7                      CALL EDI
004325e6  68ac884500                PUSH DAT_004588ac  ; DAT_004588ac
004325eb  e890ac0000                CALL FUN_0043d280  ; FUN_0043d280
004325f0  8d842418010000            LEA EAX,[ESP + 0x118]
004325f7  83c408                    ADD ESP,0x8
004325fa  8d5001                    LEA EDX,[EAX + 0x1]
004325fd  8d4900                    LEA ECX,[ECX]
LAB_00432600:
00432600  8a08                      MOV CL,byte ptr [EAX]
00432602  83c001                    ADD EAX,0x1
00432605  84c9                      TEST CL,CL
00432607  75f7                      JNZ LAB_00432600
00432609  2bc2                      SUB EAX,EDX
0043260b  83f804                    CMP EAX,0x4
0043260e  7e56                      JLE LAB_00432666
00432610  80bc040c0100002e          CMP byte ptr [ESP + EAX*0x1 + 0x10c],0x2e
00432618  8d840410010000            LEA EAX,[ESP + EAX*0x1 + 0x110]
0043261f  7545                      JNZ LAB_00432666
00432621  8a48fd                    MOV CL,byte ptr [EAX + local_60b]
00432624  80f974                    CMP CL,0x74
00432627  7405                      JZ LAB_0043262e
00432629  80f954                    CMP CL,0x54
0043262c  7538                      JNZ LAB_00432666
LAB_0043262e:
0043262e  8a48fe                    MOV CL,byte ptr [EAX + local_60a]
00432631  80f978                    CMP CL,0x78
00432634  7405                      JZ LAB_0043263b
00432636  80f958                    CMP CL,0x58
00432639  752b                      JNZ LAB_00432666
LAB_0043263b:
0043263b  8a40ff                    MOV AL,byte ptr [EAX + local_609]
0043263e  3c74                      CMP AL,0x74
00432640  7404                      JZ LAB_00432646
00432642  3c54                      CMP AL,0x54
00432644  7520                      JNZ LAB_00432666
LAB_00432646:
00432646  6a01                      PUSH 0x1
00432648  6a00                      PUSH 0x0
0043264a  6a00                      PUSH 0x0
0043264c  8d8c241c010000            LEA ECX,[ESP + 0x11c]
00432653  51                        PUSH ECX
00432654  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00432659  6a00                      PUSH 0x0
0043265b  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
00432661  e966020000                JMP LAB_004328cc
LAB_00432666:
00432666  8d942410010000            LEA EDX,[ESP + 0x110]
0043266d  52                        PUSH EDX
0043266e  e8adbf0000                CALL FUN_0043e620  ; FUN_0043e620
00432673  33f6                      XOR ESI,ESI
00432675  83c404                    ADD ESP,0x4
00432678  3bc6                      CMP EAX,ESI
0043267a  7513                      JNZ LAB_0043268f
0043267c  56                        PUSH ESI
0043267d  56                        PUSH ESI
0043267e  68809c4400                PUSH s_Loading_error!_Recording_file_ma_00449c80  ; s_Loading_error!_Recording_file_ma_00449c80, str="Loading error!  Recording file may be corrupted!!"
00432683  56                        PUSH ESI
00432684  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0043268a  e93d020000                JMP LAB_004328cc
LAB_0043268f:
0043268f  83f8ff                    CMP EAX,-0x1
00432692  7513                      JNZ LAB_004326a7
00432694  56                        PUSH ESI
00432695  56                        PUSH ESI
00432696  68309c4400                PUSH s_File_path_error!_File_path_shoul_00449c30  ; s_File_path_error!_File_path_shoul_00449c30, str="File path error!  File path should not contain chinese or unicode character!"
0043269b  56                        PUSH ESI
0043269c  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
004326a2  e925020000                JMP LAB_004328cc
LAB_004326a7:
004326a7  8b44241c                  MOV EAX,dword ptr [ESP + local_6fc]
004326ab  8b88d4070000              MOV ECX,dword ptr [EAX + 0x7d4]
004326b1  8b6c2410                  MOV EBP,dword ptr [ESP + local_708]
004326b5  51                        PUSH ECX
004326b6  8d9094010000              LEA EDX,[EAX + 0x194]
004326bc  52                        PUSH EDX
004326bd  83c004                    ADD EAX,0x4
004326c0  50                        PUSH EAX
004326c1  55                        PUSH EBP
004326c2  e8d9b80000                CALL FUN_0043dfa0  ; FUN_0043dfa0
004326c7  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
004326cd  8b8144070000              MOV EAX,dword ptr [ECX + 0x744]
004326d3  83c410                    ADD ESP,0x10
004326d6  3b0520f64400              CMP EAX,dword ptr [DAT_0044f620]  ; DAT_0044f620
004326dc  740c                      JZ LAB_004326ea
004326de  56                        PUSH ESI
004326df  56                        PUSH ESI
004326e0  68609b4400                PUSH s_Error!_Recording_file_are_record_00449b60  ; s_Error!_Recording_file_are_record_00449b60, str="Error!  Recording file are recorded in a LF2 with some data files (character or stage files) different from yours.  Your LF2 has to use the same set of data files in order in replay this recording file!"
004326e5  e9a1000000                JMP LAB_0043278b
LAB_004326ea:
004326ea  a13cd04400                MOV EAX,[DAT_0044d03c]  ; DAT_0044d03c
004326ef  398148070000              CMP dword ptr [ECX + 0x748],EAX
004326f5  0f84af000000              JZ LAB_004327aa
004326fb  8a155c9b4400              MOV DL,byte ptr [DAT_00449b5c]  ; DAT_00449b5c
00432701  8b35589b4400              MOV ESI,dword ptr [DAT_00449b58]  ; DAT_00449b58, str="v2.0"
00432707  c644244400                MOV byte ptr [ESP + local_6d4],0x0
0043270c  c644247800                MOV byte ptr [ESP + local_6a0],0x0
00432711  83b9480700001e            CMP dword ptr [ECX + 0x748],0x1e
00432718  7508                      JNZ LAB_00432722
0043271a  89742444                  MOV dword ptr [ESP + local_6d4],ESI
0043271e  88542448                  MOV byte ptr [ESP + local_6d0],DL
LAB_00432722:
00432722  398148070000              CMP dword ptr [ECX + 0x748],EAX
00432728  7e28                      JLE LAB_00432752
0043272a  8b0d489b4400              MOV ECX,dword ptr [s_a_newer_version_00449b48]  ; s_a_newer_version_00449b48, str="a newer version"
00432730  894c2444                  MOV dword ptr [ESP + local_6d4],ECX
00432734  8b0d4c9b4400              MOV ECX,dword ptr [s_wer_version_00449b48+4]  ; s_wer_version_00449b48+4, str="wer version"
0043273a  894c2448                  MOV dword ptr [ESP + local_6d0],ECX
0043273e  8b0d509b4400              MOV ECX,dword ptr [s_version_00449b48+8]  ; s_version_00449b48+8, str="version"
00432744  894c244c                  MOV dword ptr [ESP + local_6cc],ECX
00432748  8b0d549b4400              MOV ECX,dword ptr [s_ion_00449b48+0xc]  ; s_ion_00449b48+0xc, str="ion"
0043274e  894c2450                  MOV dword ptr [ESP + local_6c8],ECX  ; Rsrc_Bitmap_MENU_CLIP7_404.ImageData[230697]
LAB_00432752:
00432752  83f81e                    CMP EAX,0x1e
00432755  7508                      JNZ LAB_0043275f
00432757  89742478                  MOV dword ptr [ESP + local_6a0],ESI
0043275b  8854247c                  MOV byte ptr [ESP + local_69c],DL
LAB_0043275f:
0043275f  8d542478                  LEA EDX,[ESP + 0x78]
00432763  52                        PUSH EDX
00432764  8d442448                  LEA EAX,[ESP + 0x48]
00432768  50                        PUSH EAX
00432769  8d8c2424040000            LEA ECX,[ESP + 0x424]
00432770  68009b4400                PUSH s_Version_error._Recording_file_ar_00449aff+1  ; s_Version_error._Recording_file_ar_00449aff+1
00432775  51                        PUSH ECX
00432776  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043277c  83c410                    ADD ESP,0x10
0043277f  33f6                      XOR ESI,ESI
00432781  56                        PUSH ESI
00432782  56                        PUSH ESI
00432783  8d942424040000            LEA EDX,[ESP + 0x424]
0043278a  52                        PUSH EDX
LAB_0043278b:
0043278b  56                        PUSH ESI
0043278c  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00432792  8935880b4500              MOV dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
00432798  8935840b4500              MOV dword ptr [DAT_00450b84],ESI  ; DAT_00450b84
0043279e  c7450006000000            MOV dword ptr [EBP],0x6
004327a5  e922010000                JMP LAB_004328cc
LAB_004327aa:
004327aa  8b91c0080000              MOV EDX,dword ptr [ECX + 0x8c0]
004327b0  b86bca5f6b                MOV EAX,0x6b5fca6b
004327b5  f7ea                      IMUL EDX
004327b7  c1fa16                    SAR EDX,0x16
004327ba  8bc2                      MOV EAX,EDX
004327bc  c1e81f                    SHR EAX,0x1f
004327bf  8d5402ff                  LEA EDX,[EDX + EAX*0x1 + -0x1]
004327c3  891580d34400              MOV dword ptr [DAT_0044d380],EDX  ; DAT_0044d380
004327c9  8b81c0080000              MOV EAX,dword ptr [ECX + 0x8c0]
004327cf  99                        CDQ
004327d0  be80969800                MOV ESI,0x989680
004327d5  f7fe                      IDIV ESI
004327d7  b883de1b43                MOV EAX,0x431bde83
004327dc  bd40420f00                MOV EBP,0xf4240
004327e1  f7ea                      IMUL EDX
004327e3  c1fa12                    SAR EDX,0x12
004327e6  8bc2                      MOV EAX,EDX
004327e8  c1e81f                    SHR EAX,0x1f
004327eb  8d5402ff                  LEA EDX,[EDX + EAX*0x1 + -0x1]
004327ef  8915741b4500              MOV dword ptr [DAT_00451b74],EDX  ; DAT_00451b74
004327f5  8bb1c0080000              MOV ESI,dword ptr [ECX + 0x8c0]
004327fb  8bc6                      MOV EAX,ESI
004327fd  99                        CDQ
004327fe  f7fd                      IDIV EBP
00432800  b889b5f814                MOV EAX,0x14f8b589
00432805  f7ea                      IMUL EDX
00432807  c1fa0d                    SAR EDX,0xd
0043280a  8bc2                      MOV EAX,EDX
0043280c  c1e81f                    SHR EAX,0x1f
0043280f  03c2                      ADD EAX,EDX
00432811  8d2c80                    LEA EBP,[EAX + EAX*0x4]
00432814  8bc6                      MOV EAX,ESI
00432816  99                        CDQ
00432817  bea0860100                MOV ESI,0x186a0
0043281c  f7fe                      IDIV ESI
0043281e  b8ad8bdb68                MOV EAX,0x68db8bad
00432823  be10270000                MOV ESI,0x2710
00432828  f7ea                      IMUL EDX
0043282a  c1fa0c                    SAR EDX,0xc
0043282d  8bc2                      MOV EAX,EDX
0043282f  c1e81f                    SHR EAX,0x1f
00432832  03c2                      ADD EAX,EDX
00432834  8d0468                    LEA EAX,[EAX + EBP*0x2]
00432837  8d1480                    LEA EDX,[EAX + EAX*0x4]
0043283a  03d2                      ADD EDX,EDX
0043283c  891558d74400              MOV dword ptr [DAT_0044d758],EDX  ; DAT_0044d758
00432842  8b81c0080000              MOV EAX,dword ptr [ECX + 0x8c0]
00432848  99                        CDQ
00432849  f7fe                      IDIV ESI
0043284b  b8d34d6210                MOV EAX,0x10624dd3
00432850  bee8030000                MOV ESI,0x3e8
00432855  f7ea                      IMUL EDX
00432857  c1fa06                    SAR EDX,0x6
0043285a  8bc2                      MOV EAX,EDX
0043285c  c1e81f                    SHR EAX,0x1f
0043285f  8d5402ff                  LEA EDX,[EDX + EAX*0x1 + -0x1]
00432863  891584d34400              MOV dword ptr [DAT_0044d384],EDX  ; DAT_0044d384
00432869  8b81c0080000              MOV EAX,dword ptr [ECX + 0x8c0]
0043286f  99                        CDQ
00432870  f7fe                      IDIV ESI
00432872  b81f85eb51                MOV EAX,0x51eb851f
00432877  f7ea                      IMUL EDX
00432879  c1fa05                    SAR EDX,0x5
0043287c  8bc2                      MOV EAX,EDX
0043287e  c1e81f                    SHR EAX,0x1f
00432881  8d5402ff                  LEA EDX,[EDX + EAX*0x1 + -0x1]
00432885  8915781b4500              MOV dword ptr [DAT_00451b78],EDX  ; DAT_00451b78
0043288b  8b89c0080000              MOV ECX,dword ptr [ECX + 0x8c0]
00432891  8bc1                      MOV EAX,ECX
00432893  99                        CDQ
00432894  f7fb                      IDIV EBX
00432896  b867666666                MOV EAX,0x66666667
0043289b  f7ea                      IMUL EDX
0043289d  c1fa02                    SAR EDX,0x2
004328a0  8bc2                      MOV EAX,EDX
004328a2  c1e81f                    SHR EAX,0x1f
004328a5  03c2                      ADD EAX,EDX
004328a7  8d3480                    LEA ESI,[EAX + EAX*0x4]
004328aa  8bc1                      MOV EAX,ECX
004328ac  99                        CDQ
004328ad  b90a000000                MOV ECX,0xa
004328b2  f7f9                      IDIV ECX
004328b4  8d0472                    LEA EAX,[EDX + ESI*0x2]
004328b7  8d1480                    LEA EDX,[EAX + EAX*0x4]
004328ba  8b442414                  MOV EAX,dword ptr [ESP + local_704]
004328be  03d2                      ADD EDX,EDX
004328c0  89155cd74400              MOV dword ptr [DAT_0044d75c],EDX  ; DAT_0044d75c
004328c6  c70000000000              MOV dword ptr [EAX],0x0
LAB_004328cc:
004328cc  8d8c2418030000            LEA ECX,[ESP + 0x318]
004328d3  51                        PUSH ECX
004328d4  ffd7                      CALL EDI
004328d6  83c404                    ADD ESP,0x4
004328d9  33ff                      XOR EDI,EDI
LAB_004328db:
004328db  8b542410                  MOV EDX,dword ptr [ESP + local_708]
004328df  833a07                    CMP dword ptr [EDX],0x7
004328e2  7514                      JNZ LAB_004328f8
004328e4  e8c7f0fcff                CALL FUN_004019b0  ; FUN_004019b0
004328e9  393d34844500              CMP dword ptr [DAT_00458434],EDI  ; DAT_00458434
004328ef  7507                      JNZ LAB_004328f8
004328f1  57                        PUSH EDI
004328f2  ff15f0714400              CALL dword ptr [PTR_PostQuitMessage_004471f0]  ; PTR_PostQuitMessage_004471f0
LAB_004328f8:
004328f8  8b442418                  MOV EAX,dword ptr [ESP + local_700]
004328fc  50                        PUSH EAX
004328fd  68c4134500                PUSH DAT_004513c4  ; DAT_004513c4
00432902  e8f911ffff                CALL FUN_00423b00  ; FUN_00423b00
00432907  83c408                    ADD ESP,0x8
0043290a  833dc013450000            CMP dword ptr [DAT_004513c0],0x0  ; DAT_004513c0
00432911  0f8e91000000              JLE LAB_004329a8
00432917  8b4c2418                  MOV ECX,dword ptr [ESP + local_700]
0043291b  51                        PUSH ECX
0043291c  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00432922  6a00                      PUSH 0x0
00432924  6a01                      PUSH 0x1
00432926  6a07                      PUSH 0x7
00432928  6a27                      PUSH 0x27
0043292a  6a05                      PUSH 0x5
0043292c  e8dfc60000                CALL FUN_0043f010  ; FUN_0043f010
00432931  33ed                      XOR EBP,EBP
00432933  bb74fb4400                MOV EBX,DAT_0044fb74  ; DAT_0044fb74
00432938  eb06                      JMP LAB_00432940
LAB_00432940:
00432940  be5d000000                MOV ESI,0x5d
00432945  8bfb                      MOV EDI,EBX
LAB_00432947:
00432947  8b0f                      MOV ECX,dword ptr [EDI]  ; DAT_0044fb74, DAT_0044fb78, DAT_0044fbc4
00432949  8d542414                  LEA EDX,[ESP + 0x14]
0043294d  52                        PUSH EDX
0043294e  8d44242c                  LEA EAX,[ESP + 0x2c]
00432952  50                        PUSH EAX
00432953  51                        PUSH ECX
00432954  e8a701ffff                CALL FUN_00422b00  ; FUN_00422b00
00432959  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043295f  8bd5                      MOV EDX,EBP
00432961  2b542420                  SUB EDX,dword ptr [ESP + local_704]
00432965  56                        PUSH ESI
00432966  81c282000000              ADD EDX,0x82
0043296c  52                        PUSH EDX
0043296d  68ffffff00                PUSH 0xffffff
00432972  6812256500                PUSH Rsrc_Bitmap_MENU_CLIP5_404.ImageData[51446]  ; Rsrc_Bitmap_MENU_CLIP5_404.ImageData[51446]
00432977  8d442444                  LEA EAX,[ESP + 0x44]
0043297b  50                        PUSH EAX
0043297c  51                        PUSH ECX
0043297d  e80ee9fcff                CALL FUN_00401290  ; FUN_00401290
00432982  83c614                    ADD ESI,0x14
00432985  83c424                    ADD ESP,0x24
00432988  83c704                    ADD EDI,0x4
0043298b  81fee9000000              CMP ESI,0xe9
00432991  7cb4                      JL LAB_00432947
00432993  83c350                    ADD EBX,0x50
00432996  83c56c                    ADD EBP,0x6c
00432999  81fbb4fc4400              CMP EBX,DAT_0044fcb4  ; DAT_0044fcb4
0043299f  7c9f                      JL LAB_00432940
004329a1  832dc013450001            SUB dword ptr [DAT_004513c0],0x1  ; DAT_004513c0
LAB_004329a8:
004329a8  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
004329ae  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
004329b3  5f                        POP EDI
004329b4  83c102                    ADD ECX,0x2
004329b7  3d07030000                CMP EAX,0x307
004329bc  5d                        POP EBP
004329bd  5b                        POP EBX
004329be  7e05                      JLE LAB_004329c5
004329c0  b807030000                MOV EAX,0x307
LAB_004329c5:
004329c5  81f917020000              CMP ECX,0x217
004329cb  7e05                      JLE LAB_004329d2
004329cd  b917020000                MOV ECX,0x217
LAB_004329d2:
004329d2  8b54240c                  MOV EDX,dword ptr [ESP + local_700]
004329d6  52                        PUSH EDX
004329d7  6a00                      PUSH 0x0
004329d9  6a01                      PUSH 0x1
004329db  6aff                      PUSH -0x1
004329dd  51                        PUSH ECX
004329de  8b0d70114500              MOV ECX,dword ptr [DAT_00451170]  ; DAT_00451170
004329e4  50                        PUSH EAX
004329e5  e826c60000                CALL FUN_0043f010  ; FUN_0043f010
004329ea  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
004329ef  3ddf000000                CMP EAX,0xdf
004329f4  0f8c91000000              JL LAB_00432a8b
004329fa  8b0da43d4500              MOV ECX,dword ptr [DAT_00453da4]  ; DAT_00453da4
00432a00  8b15dc3c4500              MOV EDX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00432a06  8db1c2000000              LEA ESI,[ECX + 0xc2]
00432a0c  3bd6                      CMP EDX,ESI
00432a0e  7e33                      JLE LAB_00432a43
00432a10  3d3e020000                CMP EAX,0x23e
00432a15  7d50                      JGE LAB_00432a67
00432a17  81c1b0010000              ADD ECX,0x1b0
00432a1d  3bd1                      CMP EDX,ECX
00432a1f  7d6a                      JGE LAB_00432a8b
00432a21  8b0d80754500              MOV ECX,dword ptr [DAT_00457580]  ; DAT_00457580
00432a27  83f901                    CMP ECX,0x1
00432a2a  751d                      JNZ LAB_00432a49
00432a2c  85c0                      TEST EAX,EAX
00432a2e  7419                      JZ LAB_00432a49
00432a30  33c0                      XOR EAX,EAX
00432a32  a380754500                MOV [DAT_00457580],EAX  ; DAT_00457580
00432a37  c705c0134500c2010000      MOV dword ptr [DAT_004513c0],0x1c2  ; DAT_004513c0
00432a41  eb4d                      JMP LAB_00432a90
LAB_00432a43:
00432a43  8b0d80754500              MOV ECX,dword ptr [DAT_00457580]  ; DAT_00457580
LAB_00432a49:
00432a49  890dc4134500              MOV dword ptr [DAT_004513c4],ECX  ; DAT_004513c4
00432a4f  5e                        POP ESI
00432a50  8b8c2404070000            MOV ECX,dword ptr [ESP + local_4]
00432a57  33cc                      XOR ECX,ESP
00432a59  e854260100                CALL __security_check_cookie  ; __security_check_cookie
00432a5e  81c408070000              ADD ESP,0x708
00432a64  c21000                    RET 0x10
LAB_00432a67:
00432a67  8b1580754500              MOV EDX,dword ptr [DAT_00457580]  ; DAT_00457580
00432a6d  8915c4134500              MOV dword ptr [DAT_004513c4],EDX  ; DAT_004513c4
00432a73  5e                        POP ESI
00432a74  8b8c2404070000            MOV ECX,dword ptr [ESP + local_4]
00432a7b  33cc                      XOR ECX,ESP
00432a7d  e830260100                CALL __security_check_cookie  ; __security_check_cookie
00432a82  81c408070000              ADD ESP,0x708
00432a88  c21000                    RET 0x10
LAB_00432a8b:
00432a8b  a180754500                MOV EAX,[DAT_00457580]  ; DAT_00457580
LAB_00432a90:
00432a90  8b8c2408070000            MOV ECX,dword ptr [ESP + local_4]
00432a97  5e                        POP ESI
00432a98  33cc                      XOR ECX,ESP
00432a9a  a3c4134500                MOV [DAT_004513c4],EAX  ; DAT_004513c4
00432a9f  e80e260100                CALL __security_check_cookie  ; __security_check_cookie
00432aa4  81c408070000              ADD ESP,0x708
00432aaa  c21000                    RET 0x10
