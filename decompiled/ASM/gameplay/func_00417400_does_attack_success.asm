; Function: does_attack_success (FUN_00417400)
; Entry: 0x00417400
; Size: 2942 bytes

FUN_00417400:
00417400  83ec30                    SUB ESP,0x30
00417403  8b442434                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00417407  56                        PUSH ESI
00417408  8bf1                      MOV ESI,ECX
0041740a  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417411  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
00417414  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041741a  69c978010000              IMUL ECX,ECX,0x178
00417420  8b44243c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00417424  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
0041742b  8d8c11a4070000            LEA ECX,[ECX + EDX*0x1 + 0x7a4]
00417432  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
00417435  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041743b  69d278010000              IMUL EDX,EDX,0x178
00417441  8d9402a4070000            LEA EDX,[EDX + EAX*0x1 + 0x7a4]
00417448  33c0                      XOR EAX,EAX
0041744a  398128010000              CMP dword ptr [ECX + 0x128],EAX
00417450  894c2424                  MOV dword ptr [ESP + local_10],ECX
00417454  89542418                  MOV dword ptr [ESP + local_1c],EDX
00417458  8944240c                  MOV dword ptr [ESP + local_28],EAX
0041745c  0f8e150b0000              JLE LAB_00417f77
00417462  53                        PUSH EBX
00417463  55                        PUSH EBP
00417464  57                        PUSH EDI
LAB_00417465:
00417465  8b4c2430                  MOV ECX,dword ptr [ESP + local_10]
00417469  8b542424                  MOV EDX,dword ptr [ESP + local_1c]
0041746d  8d0480                    LEA EAX,[EAX + EAX*0x4]
00417470  c1e004                    SHL EAX,0x4
00417473  038130010000              ADD EAX,dword ptr [ECX + 0x130]
00417479  83ba2c01000000            CMP dword ptr [EDX + 0x12c],0x0
00417480  89442410                  MOV dword ptr [ESP + local_30],EAX
00417484  c744242000000000          MOV dword ptr [ESP + local_20],0x0
0041748c  0f8ec70a0000              JLE LAB_00417f59
LAB_00417492:
00417492  8b442444                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00417496  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
0041749d  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004174a3  8944241c                  MOV dword ptr [ESP + local_24],EAX
004174a7  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
004174ad  3dc8000000                CMP EAX,0xc8
004174b2  89442428                  MOV dword ptr [ESP + local_18],EAX
004174b6  742a                      JZ LAB_004174e2
004174b8  3dcb000000                CMP EAX,0xcb
004174bd  7423                      JZ LAB_004174e2
004174bf  3dcd000000                CMP EAX,0xcd
004174c4  741c                      JZ LAB_004174e2
004174c6  3dce000000                CMP EAX,0xce
004174cb  7415                      JZ LAB_004174e2
004174cd  3dcf000000                CMP EAX,0xcf
004174d2  740e                      JZ LAB_004174e2
004174d4  3dd7000000                CMP EAX,0xd7
004174d9  7407                      JZ LAB_004174e2
004174db  3dd8000000                CMP EAX,0xd8
004174e0  752a                      JNZ LAB_0041750c
LAB_004174e2:
004174e2  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
004174e6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004174ed  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
004174f3  81baf4060000d1000000      CMP dword ptr [EDX + 0x6f4],0xd1
004174fd  7511                      JNZ LAB_00417510
004174ff  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417503  833809                    CMP dword ptr [EAX],0x9
00417506  0f854d0a0000              JNZ LAB_00417f59
LAB_0041750c:
0041750c  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_00417510:
00417510  8b4c2410                  MOV ECX,dword ptr [ESP + local_30]
00417514  8b11                      MOV EDX,dword ptr [ECX]
00417516  83fa03                    CMP EDX,0x3
00417519  89542414                  MOV dword ptr [ESP + local_2c],EDX
0041751d  751e                      JNZ LAB_0041753d
0041751f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00417526  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041752c  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00417533  0f85200a0000              JNZ LAB_00417f59
00417539  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_0041753d:
0041753d  85d2                      TEST EDX,EDX
0041753f  0f8567010000              JNZ LAB_004176ac
00417545  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417549  8b482c                    MOV ECX,dword ptr [EAX + 0x2c]
0041754c  83f904                    CMP ECX,0x4
0041754f  751d                      JNZ LAB_0041756e
00417551  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00417558  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041755e  3990f8060000              CMP dword ptr [EAX + 0x6f8],EDX
00417564  0f84ef090000              JZ LAB_00417f59
0041756a  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_0041756e:
0041756e  83f914                    CMP ECX,0x14
00417571  756e                      JNZ LAB_004175e1
00417573  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0041757a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417580  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
00417587  0f85cc090000              JNZ LAB_00417f59
0041758d  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00417591  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417598  8b7878                    MOV EDI,dword ptr [EAX + 0x78]
0041759b  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004175a1  69ff78010000              IMUL EDI,EDI,0x178
004175a7  83bc07ac07000012          CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x12
004175af  0f84a4090000              JZ LAB_00417f59
004175b5  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004175b9  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
004175c0  8b7878                    MOV EDI,dword ptr [EAX + 0x78]
004175c3  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004175c9  69ff78010000              IMUL EDI,EDI,0x178
004175cf  83bc07ac07000013          CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x13
004175d7  0f847c090000              JZ LAB_00417f59
004175dd  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_004175e1:
004175e1  83f915                    CMP ECX,0x15
004175e4  7550                      JNZ LAB_00417636
004175e6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004175ed  8b7878                    MOV EDI,dword ptr [EAX + 0x78]
004175f0  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004175f6  69ff78010000              IMUL EDI,EDI,0x178
004175fc  83bc07ac07000012          CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x12
00417604  0f844f090000              JZ LAB_00417f59
0041760a  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0041760e  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417615  8b7878                    MOV EDI,dword ptr [EAX + 0x78]
00417618  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041761e  69ff78010000              IMUL EDI,EDI,0x178
00417624  83bc07ac07000013          CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x13
0041762c  0f8427090000              JZ LAB_00417f59
00417632  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_00417636:
00417636  83f91e                    CMP ECX,0x1e
00417639  7520                      JNZ LAB_0041765b
0041763b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00417642  8b4070                    MOV EAX,dword ptr [EAX + 0x70]
00417645  3dc8000000                CMP EAX,0xc8
0041764a  7c0f                      JL LAB_0041765b
0041764c  3dca000000                CMP EAX,0xca
00417651  0f8e02090000              JLE LAB_00417f59
00417657  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_0041765b:
0041765b  83f902                    CMP ECX,0x2
0041765e  754c                      JNZ LAB_004176ac
00417660  8b4c2444                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00417664  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
0041766b  8b4878                    MOV ECX,dword ptr [EAX + 0x78]
0041766e  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417674  69c978010000              IMUL ECX,ECX,0x178
0041767a  83bc01ac07000013          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x13
00417682  7528                      JNZ LAB_004176ac
00417684  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0041768b  8b4878                    MOV ECX,dword ptr [EAX + 0x78]
0041768e  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417694  69c978010000              IMUL ECX,ECX,0x178
0041769a  83bc01ac07000012          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x12
004176a2  0f84b1080000              JZ LAB_00417f59
004176a8  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_004176ac:
004176ac  83fa08                    CMP EDX,0x8
004176af  751e                      JNZ LAB_004176cf
004176b1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004176b8  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
004176be  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
004176c5  0f858e080000              JNZ LAB_00417f59
004176cb  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_004176cf:
004176cf  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
004176d6  837b0800                  CMP dword ptr [EBX + 0x8],0x0
004176da  7412                      JZ LAB_004176ee
004176dc  83fa08                    CMP EDX,0x8
004176df  740d                      JZ LAB_004176ee
004176e1  83fa0e                    CMP EDX,0xe
004176e4  0f856f080000              JNZ LAB_00417f59
004176ea  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_004176ee:
004176ee  83fa04                    CMP EDX,0x4
004176f1  7c31                      JL LAB_00417724
004176f3  83fa06                    CMP EDX,0x6
004176f6  742c                      JZ LAB_00417724
004176f8  83fa09                    CMP EDX,0x9
004176fb  750f                      JNZ LAB_0041770c
004176fd  8b8b68030000              MOV ECX,dword ptr [EBX + 0x368]
00417703  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0041770a  7418                      JZ LAB_00417724
LAB_0041770c:
0041770c  83fa0a                    CMP EDX,0xa
0041770f  7413                      JZ LAB_00417724
00417711  83fa0b                    CMP EDX,0xb
00417714  740e                      JZ LAB_00417724
00417716  83fa0f                    CMP EDX,0xf
00417719  7409                      JZ LAB_00417724
0041771b  83fa10                    CMP EDX,0x10
0041771e  0f8542010000              JNZ LAB_00417866
LAB_00417724:
00417724  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0041772b  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041772e  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417734  69c978010000              IMUL ECX,ECX,0x178
0041773a  83bc01ac0700000d          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0xd
00417742  0f841e010000              JZ LAB_00417866
00417748  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0041774f  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00417752  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417758  69c978010000              IMUL ECX,ECX,0x178
0041775e  83bc01ac0700000a          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0xa
00417766  0f84fa000000              JZ LAB_00417866
0041776c  8b8b68030000              MOV ECX,dword ptr [EBX + 0x368]
00417772  81b9f4060000d4000000      CMP dword ptr [ECX + 0x6f4],0xd4
0041777c  753b                      JNZ LAB_004177b9
0041777e  817c2428d4000000          CMP dword ptr [ESP + local_18],0xd4
00417786  0f85da000000              JNZ LAB_00417866
0041778c  8b4370                    MOV EAX,dword ptr [EBX + 0x70]
0041778f  99                        CDQ
00417790  bd0a000000                MOV EBP,0xa
00417795  f7fd                      IDIV EBP
00417797  83fa05                    CMP EDX,0x5
0041779a  7519                      JNZ LAB_004177b5
0041779c  8b542444                  MOV EDX,dword ptr [ESP + Stack[0x4]]
004177a0  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
004177a7  8b4070                    MOV EAX,dword ptr [EAX + 0x70]
004177aa  99                        CDQ
004177ab  f7fd                      IDIV EBP
004177ad  85d2                      TEST EDX,EDX
004177af  0f84ad000000              JZ LAB_00417862
LAB_004177b5:
004177b5  8b542414                  MOV EDX,dword ptr [ESP + local_2c]
LAB_004177b9:
004177b9  8b442444                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004177bd  8bac8694010000            MOV EBP,dword ptr [ESI + EAX*0x4 + 0x194]
004177c4  8b8564030000              MOV EAX,dword ptr [EBP + 0x364]
004177ca  3b8364030000              CMP EAX,dword ptr [EBX + 0x364]
004177d0  0f8590000000              JNZ LAB_00417866
004177d6  85c0                      TEST EAX,EAX
004177d8  0f8488000000              JZ LAB_00417866
004177de  83fa08                    CMP EDX,0x8
004177e1  0f847f000000              JZ LAB_00417866
004177e7  8b542444                  MOV EDX,dword ptr [ESP + Stack[0x4]]
004177eb  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
004177f2  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004177f5  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004177fb  69d278010000              IMUL EDX,EDX,0x178
00417801  83bc02ac07000012          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x12
00417809  7511                      JNZ LAB_0041781c
0041780b  8b542410                  MOV EDX,dword ptr [ESP + local_30]
0041780f  8b422c                    MOV EAX,dword ptr [EDX + 0x2c]
00417812  83f815                    CMP EAX,0x15
00417815  7405                      JZ LAB_0041781c
00417817  83f816                    CMP EAX,0x16
0041781a  7546                      JNZ LAB_00417862
LAB_0041781c:
0041781c  8b44241c                  MOV EAX,dword ptr [ESP + local_24]
00417820  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
00417827  7517                      JNZ LAB_00417840
00417829  83b9f806000003            CMP dword ptr [ECX + 0x6f8],0x3
00417830  750e                      JNZ LAB_00417840
00417832  8a9580000000              MOV DL,byte ptr [EBP + 0x80]
00417838  3a9380000000              CMP DL,byte ptr [EBX + 0x80]
0041783e  7522                      JNZ LAB_00417862
LAB_00417840:
00417840  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
00417846  83f801                    CMP EAX,0x1
00417849  7417                      JZ LAB_00417862
0041784b  83f802                    CMP EAX,0x2
0041784e  7412                      JZ LAB_00417862
00417850  83f804                    CMP EAX,0x4
00417853  740d                      JZ LAB_00417862
00417855  83f806                    CMP EAX,0x6
00417858  0f85fb060000              JNZ LAB_00417f59
0041785e  8b7c2448                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_00417862:
00417862  8b542414                  MOV EDX,dword ptr [ESP + local_2c]
LAB_00417866:
00417866  83fa05                    CMP EDX,0x5
00417869  0f85aa000000              JNZ LAB_00417919
0041786f  8b442444                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00417873  8bac8694010000            MOV EBP,dword ptr [ESI + EAX*0x4 + 0x194]
0041787a  8b8da0000000              MOV ECX,dword ptr [EBP + 0xa0]
00417880  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
00417887  8b8264030000              MOV EAX,dword ptr [EDX + 0x364]
0041788d  3b8364030000              CMP EAX,dword ptr [EBX + 0x364]
00417893  0f8580000000              JNZ LAB_00417919
00417899  85c0                      TEST EAX,EAX
0041789b  747c                      JZ LAB_00417919
0041789d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004178a4  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
004178a7  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
004178ad  69c978010000              IMUL ECX,ECX,0x178
004178b3  83bc11ac0700000d          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xd
004178bb  745c                      JZ LAB_00417919
004178bd  8b8b68030000              MOV ECX,dword ptr [EBX + 0x368]
004178c3  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
004178c9  83f801                    CMP EAX,0x1
004178cc  744b                      JZ LAB_00417919
004178ce  83f802                    CMP EAX,0x2
004178d1  7446                      JZ LAB_00417919
004178d3  83f804                    CMP EAX,0x4
004178d6  7441                      JZ LAB_00417919
004178d8  83f806                    CMP EAX,0x6
004178db  743c                      JZ LAB_00417919
004178dd  81b9f4060000d4000000      CMP dword ptr [ECX + 0x6f4],0xd4
004178e7  0f856c060000              JNZ LAB_00417f59
004178ed  817c2428d4000000          CMP dword ptr [ESP + local_18],0xd4
004178f5  7522                      JNZ LAB_00417919
004178f7  8b4370                    MOV EAX,dword ptr [EBX + 0x70]
004178fa  99                        CDQ
004178fb  b90a000000                MOV ECX,0xa
00417900  f7f9                      IDIV ECX
00417902  83fa05                    CMP EDX,0x5
00417905  0f854e060000              JNZ LAB_00417f59
0041790b  8b4570                    MOV EAX,dword ptr [EBP + 0x70]
0041790e  99                        CDQ
0041790f  f7f9                      IDIV ECX
00417911  85d2                      TEST EDX,EDX
00417913  0f8540060000              JNZ LAB_00417f59
LAB_00417919:
00417919  80bb8000000000            CMP byte ptr [EBX + 0x80],0x0
00417920  8b442420                  MOV EAX,dword ptr [ESP + local_20]
00417924  8d1480                    LEA EDX,[EAX + EAX*0x4]
00417927  8b442424                  MOV EAX,dword ptr [ESP + local_1c]
0041792b  8b8834010000              MOV ECX,dword ptr [EAX + 0x134]
00417931  8b7cd104                  MOV EDI,dword ptr [ECX + EDX*0x8 + 0x4]
00417935  8d04d1                    LEA EAX,[ECX + EDX*0x8]
00417938  8b4c2410                  MOV ECX,dword ptr [ESP + local_30]
0041793c  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0041793f  8b6908                    MOV EBP,dword ptr [ECX + 0x8]
00417942  8b08                      MOV ECX,dword ptr [EAX]
00417944  894c243c                  MOV dword ptr [ESP + local_4],ECX
00417948  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041794b  894c2414                  MOV dword ptr [ESP + local_2c],ECX
0041794f  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00417952  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00417955  894c2428                  MOV dword ptr [ESP + local_18],ECX
00417959  89442438                  MOV dword ptr [ESP + local_8],EAX
0041795d  7529                      JNZ LAB_00417988
0041795f  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417963  8b8c8e94010000            MOV ECX,dword ptr [ESI + ECX*0x4 + 0x194]
0041796a  8b417c                    MOV EAX,dword ptr [ECX + 0x7c]
0041796d  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00417973  69c078010000              IMUL EAX,EAX,0x178
00417979  03c3                      ADD EAX,EBX
0041797b  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
0041797e  2b98f4070000              SUB EBX,dword ptr [EAX + 0x7f4]
00417984  03fb                      ADD EDI,EBX
00417986  eb35                      JMP LAB_004179bd
LAB_00417988:
00417988  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0041798c  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00417993  8b417c                    MOV EAX,dword ptr [ECX + 0x7c]
00417996  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
0041799c  69c078010000              IMUL EAX,EAX,0x178
004179a2  03c3                      ADD EAX,EBX
004179a4  8944242c                  MOV dword ptr [ESP + local_14],EAX
004179a8  8b80f4070000              MOV EAX,dword ptr [EAX + 0x7f4]
004179ae  034110                    ADD EAX,dword ptr [ECX + 0x10]
004179b1  2b442428                  SUB EAX,dword ptr [ESP + local_18]
004179b5  2bc7                      SUB EAX,EDI
004179b7  8bf8                      MOV EDI,EAX
004179b9  8b44242c                  MOV EAX,dword ptr [ESP + local_14]
LAB_004179bd:
004179bd  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
004179c0  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
004179c6  8b442444                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004179ca  014c2414                  ADD dword ptr [ESP + local_2c],ECX
004179ce  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004179d5  8b417c                    MOV EAX,dword ptr [ECX + 0x7c]
004179d8  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
004179de  69c078010000              IMUL EAX,EAX,0x178
004179e4  03c3                      ADD EAX,EBX
004179e6  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
004179e9  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
004179f0  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
004179f3  750a                      JNZ LAB_004179ff
004179f5  2b98f4070000              SUB EBX,dword ptr [EAX + 0x7f4]
004179fb  03d3                      ADD EDX,EBX
004179fd  eb19                      JMP LAB_00417a18
LAB_004179ff:
004179ff  0398f4070000              ADD EBX,dword ptr [EAX + 0x7f4]
00417a05  8944242c                  MOV dword ptr [ESP + local_14],EAX
00417a09  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417a0d  2b580c                    SUB EBX,dword ptr [EAX + 0xc]
00417a10  8b44242c                  MOV EAX,dword ptr [ESP + local_14]
00417a14  2bda                      SUB EBX,EDX
00417a16  8bd3                      MOV EDX,EBX
LAB_00417a18:
00417a18  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
00417a1e  c744243400000000          MOV dword ptr [ESP + local_c],0x0
00417a26  03e9                      ADD EBP,ECX
00417a28  8b4c2410                  MOV ECX,dword ptr [ESP + local_30]
00417a2c  8b4148                    MOV EAX,dword ptr [ECX + 0x48]
00417a2f  85c0                      TEST EAX,EAX
00417a31  7505                      JNZ LAB_00417a38
00417a33  b80f000000                MOV EAX,0xf
LAB_00417a38:
00417a38  8b4c2444                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00417a3c  8b8c8e94010000            MOV ECX,dword ptr [ESI + ECX*0x4 + 0x194]
00417a43  8b5c2448                  MOV EBX,dword ptr [ESP + Stack[0x8]]
00417a47  8b9c9e94010000            MOV EBX,dword ptr [ESI + EBX*0x4 + 0x194]
00417a4e  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
00417a51  2b4b18                    SUB ECX,dword ptr [EBX + 0x18]
00417a54  895c242c                  MOV dword ptr [ESP + local_14],EBX
00417a58  3bc8                      CMP ECX,EAX
00417a5a  7d0b                      JGE LAB_00417a67
00417a5c  f7d8                      NEG EAX
00417a5e  3bc8                      CMP ECX,EAX
00417a60  bb01000000                MOV EBX,0x1
00417a65  7f04                      JG LAB_00417a6b
LAB_00417a67:
00417a67  8b5c2434                  MOV EBX,dword ptr [ESP + local_c]
LAB_00417a6b:
00417a6b  8b4c2410                  MOV ECX,dword ptr [ESP + local_30]
00417a6f  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
00417a72  50                        PUSH EAX
00417a73  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
00417a76  8b4c2418                  MOV ECX,dword ptr [ESP + local_2c]
00417a7a  50                        PUSH EAX
00417a7b  8b442430                  MOV EAX,dword ptr [ESP + local_18]
00417a7f  55                        PUSH EBP
00417a80  52                        PUSH EDX
00417a81  8b542448                  MOV EDX,dword ptr [ESP + local_8]
00417a85  52                        PUSH EDX
00417a86  50                        PUSH EAX
00417a87  51                        PUSH ECX
00417a88  57                        PUSH EDI
00417a89  e832f7ffff                CALL FUN_004171c0  ; FUN_004171c0
00417a8e  83c420                    ADD ESP,0x20
00417a91  85c0                      TEST EAX,EAX
00417a93  0f84a5040000              JZ LAB_00417f3e
00417a99  85db                      TEST EBX,EBX
00417a9b  0f849d040000              JZ LAB_00417f3e
00417aa1  8b542448                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00417aa5  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
00417aac  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00417aaf  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00417ab5  69c978010000              IMUL ECX,ECX,0x178
00417abb  33ed                      XOR EBP,EBP
00417abd  83bc11ac0700000c          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xc
00417ac5  751b                      JNZ LAB_00417ae2
00417ac7  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417acb  83781c28                  CMP dword ptr [EAX + 0x1c],0x28
00417acf  7f11                      JG LAB_00417ae2
00417ad1  8b00                      MOV EAX,dword ptr [EAX]
00417ad3  83f80a                    CMP EAX,0xa
00417ad6  740a                      JZ LAB_00417ae2
00417ad8  83f80b                    CMP EAX,0xb
00417adb  7405                      JZ LAB_00417ae2
00417add  bd02000000                MOV EBP,0x2
LAB_00417ae2:
00417ae2  837c244c01                CMP dword ptr [ESP + Stack[0xc]],0x1
00417ae7  8b54241c                  MOV EDX,dword ptr [ESP + local_24]
00417aeb  0f8591000000              JNZ LAB_00417b82
00417af1  33c9                      XOR ECX,ECX
00417af3  398af8060000              CMP dword ptr [EDX + 0x6f8],ECX
00417af9  7414                      JZ LAB_00417b0f
00417afb  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
00417b01  3dc9000000                CMP EAX,0xc9
00417b06  7407                      JZ LAB_00417b0f
00417b08  3dca000000                CMP EAX,0xca
00417b0d  751b                      JNZ LAB_00417b2a
LAB_00417b0f:
00417b0f  8b5c2444                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00417b13  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417b1a  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00417b21  740b                      JZ LAB_00417b2e
00417b23  b901000000                MOV ECX,0x1
00417b28  eb04                      JMP LAB_00417b2e
LAB_00417b2a:
00417b2a  8b5c2444                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00417b2e:
00417b2e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417b35  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
00417b3c  7d31                      JGE LAB_00417b6f
00417b3e  8b80a0000000              MOV EAX,dword ptr [EAX + 0xa0]
00417b44  807c300401                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x1
00417b49  7524                      JNZ LAB_00417b6f
00417b4b  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417b52  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
00417b58  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
00417b5f  750e                      JNZ LAB_00417b6f
00417b61  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00417b68  7405                      JZ LAB_00417b6f
00417b6a  b901000000                MOV ECX,0x1
LAB_00417b6f:
00417b6f  817c243ce8030000          CMP dword ptr [ESP + local_4],0x3e8
00417b77  7c0d                      JL LAB_00417b86
00417b79  85c9                      TEST ECX,ECX
00417b7b  7509                      JNZ LAB_00417b86
00417b7d  8d6902                    LEA EBP,[ECX + 0x2]
00417b80  eb04                      JMP LAB_00417b86
LAB_00417b82:
00417b82  8b5c2444                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00417b86:
00417b86  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417b8a  83782400                  CMP dword ptr [EAX + 0x24],0x0
00417b8e  0f8520010000              JNZ LAB_00417cb4
00417b94  8b00                      MOV EAX,dword ptr [EAX]
00417b96  83f801                    CMP EAX,0x1
00417b99  0f8415010000              JZ LAB_00417cb4
00417b9f  83f802                    CMP EAX,0x2
00417ba2  0f840c010000              JZ LAB_00417cb4
00417ba8  83f807                    CMP EAX,0x7
00417bab  0f8403010000              JZ LAB_00417cb4
00417bb1  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00417bb5  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417bbc  8b487c                    MOV ECX,dword ptr [EAX + 0x7c]
00417bbf  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417bc5  69c978010000              IMUL ECX,ECX,0x178
00417bcb  81bc01ac070000ec030000    CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x3ec
00417bd6  7521                      JNZ LAB_00417bf9
00417bd8  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
00417bdf  0f8ecf000000              JLE LAB_00417cb4
00417be5  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417bec  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
00417bf3  0f8cbb000000              JL LAB_00417cb4
LAB_00417bf9:
00417bf9  85ed                      TEST EBP,EBP
00417bfb  0f85b3000000              JNZ LAB_00417cb4
00417c01  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417c08  8b4c242c                  MOV ECX,dword ptr [ESP + local_14]
00417c0c  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00417c0f  8b7810                    MOV EDI,dword ptr [EAX + 0x10]
00417c12  2bf9                      SUB EDI,ECX
00417c14  39a898000000              CMP dword ptr [EAX + 0x98],EBP
00417c1a  7d1f                      JGE LAB_00417c3b
00417c1c  8b80a0000000              MOV EAX,dword ptr [EAX + 0xa0]
00417c22  39442448                  CMP dword ptr [ESP + Stack[0x8]],EAX
00417c26  7507                      JNZ LAB_00417c2f
00417c28  bfd0070000                MOV EDI,0x7d0
00417c2d  eb12                      JMP LAB_00417c41
LAB_00417c2f:
00417c2f  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
00417c36  8b7a10                    MOV EDI,dword ptr [EDX + 0x10]
00417c39  2bf9                      SUB EDI,ECX
LAB_00417c3b:
00417c3b  85ff                      TEST EDI,EDI
00417c3d  7d02                      JGE LAB_00417c41
00417c3f  f7df                      NEG EDI
LAB_00417c41:
00417c41  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417c48  8b80e8020000              MOV EAX,dword ptr [EAX + 0x2e8]
00417c4e  3bf8                      CMP EDI,EAX
00417c50  7c1d                      JL LAB_00417c6f
00417c52  0f85e6020000              JNZ LAB_00417f3e
00417c58  6a02                      PUSH 0x2
00417c5a  6885000000                PUSH 0x85
00417c5f  e80cf5ffff                CALL FUN_00417170  ; FUN_00417170
00417c64  83c408                    ADD ESP,0x8
00417c67  85c0                      TEST EAX,EAX
00417c69  0f85cf020000              JNZ LAB_00417f3e
LAB_00417c6f:
00417c6f  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417c76  8b542448                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00417c7a  89b8e8020000              MOV dword ptr [EAX + 0x2e8],EDI
00417c80  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00417c87  899180020000              MOV dword ptr [ECX + 0x280],EDX
00417c8d  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417c94  8a4c2418                  MOV CL,byte ptr [ESP + local_28]
00417c98  8888d0020000              MOV byte ptr [EAX + 0x2d0],CL
00417c9e  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00417ca5  c782e402000001000000      MOV dword ptr [EDX + 0x2e4],0x1
00417caf  e98a020000                JMP LAB_00417f3e
LAB_00417cb4:
00417cb4  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00417cbb  83b9e402000014            CMP dword ptr [ECX + 0x2e4],0x14
00417cc2  0f8d76020000              JGE LAB_00417f3e
00417cc8  85ed                      TEST EBP,EBP
00417cca  0f856e020000              JNZ LAB_00417f3e
00417cd0  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00417cd4  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417cdb  8b787c                    MOV EDI,dword ptr [EAX + 0x7c]
00417cde  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417ce4  69ff78010000              IMUL EDI,EDI,0x178
00417cea  81bc07ac070000ec030000    CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x3ec
00417cf5  752a                      JNZ LAB_00417d21
00417cf7  39aaf8060000              CMP dword ptr [EDX + 0x6f8],EBP
00417cfd  7e08                      JLE LAB_00417d07
00417cff  39a998000000              CMP dword ptr [ECX + 0x98],EBP
00417d05  7d1a                      JGE LAB_00417d21
LAB_00417d07:
00417d07  8b542410                  MOV EDX,dword ptr [ESP + local_30]
00417d0b  8b02                      MOV EAX,dword ptr [EDX]
00417d0d  83f802                    CMP EAX,0x2
00417d10  740f                      JZ LAB_00417d21
00417d12  83f807                    CMP EAX,0x7
00417d15  740a                      JZ LAB_00417d21
00417d17  83f80a                    CMP EAX,0xa
00417d1a  7405                      JZ LAB_00417d21
00417d1c  bd02000000                MOV EBP,0x2
LAB_00417d21:
00417d21  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417d25  833801                    CMP dword ptr [EAX],0x1
00417d28  7545                      JNZ LAB_00417d6f
00417d2a  8b7910                    MOV EDI,dword ptr [ECX + 0x10]
00417d2d  8b44242c                  MOV EAX,dword ptr [ESP + local_14]
00417d31  2b7810                    SUB EDI,dword ptr [EAX + 0x10]
00417d34  7902                      JNS LAB_00417d38
00417d36  f7df                      NEG EDI
LAB_00417d38:
00417d38  8b80ec020000              MOV EAX,dword ptr [EAX + 0x2ec]
00417d3e  3bf8                      CMP EDI,EAX
00417d40  7c1c                      JL LAB_00417d5e
00417d42  7513                      JNZ LAB_00417d57
00417d44  6a02                      PUSH 0x2
00417d46  6886000000                PUSH 0x86
00417d4b  e820f4ffff                CALL FUN_00417170  ; FUN_00417170
00417d50  83c408                    ADD ESP,0x8
00417d53  85c0                      TEST EAX,EAX
00417d55  7407                      JZ LAB_00417d5e
LAB_00417d57:
00417d57  bd02000000                MOV EBP,0x2
00417d5c  eb11                      JMP LAB_00417d6f
LAB_00417d5e:
00417d5e  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417d62  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
00417d69  89baec020000              MOV dword ptr [EDX + 0x2ec],EDI
LAB_00417d6f:
00417d6f  8b442410                  MOV EAX,dword ptr [ESP + local_30]
00417d73  8b10                      MOV EDX,dword ptr [EAX]
00417d75  83fa04                    CMP EDX,0x4
00417d78  7518                      JNZ LAB_00417d92
00417d7a  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00417d81  83b92003000000            CMP dword ptr [ECX + 0x320],0x0
00417d88  7408                      JZ LAB_00417d92
00417d8a  83fd02                    CMP EBP,0x2
00417d8d  7403                      JZ LAB_00417d92
00417d8f  8d6afd                    LEA EBP,[EDX + -0x3]
LAB_00417d92:
00417d92  83fa01                    CMP EDX,0x1
00417d95  740c                      JZ LAB_00417da3
00417d97  83fa02                    CMP EDX,0x2
00417d9a  747d                      JZ LAB_00417e19
00417d9c  83fa07                    CMP EDX,0x7
00417d9f  746f                      JZ LAB_00417e10
00417da1  eb63                      JMP LAB_00417e06
LAB_00417da3:
00417da3  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417daa  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
00417db1  7413                      JZ LAB_00417dc6
00417db3  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417db7  8b8c8e94010000            MOV ECX,dword ptr [ESI + ECX*0x4 + 0x194]
00417dbe  8b7810                    MOV EDI,dword ptr [EAX + 0x10]
00417dc1  3b7910                    CMP EDI,dword ptr [ECX + 0x10]
00417dc4  7c1c                      JL LAB_00417de2
LAB_00417dc6:
00417dc6  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
00417dcd  7441                      JZ LAB_00417e10
00417dcf  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417dd3  8b8c8e94010000            MOV ECX,dword ptr [ESI + ECX*0x4 + 0x194]
00417dda  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00417ddd  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
00417de0  7c2e                      JL LAB_00417e10
LAB_00417de2:
00417de2  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417de6  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00417ded  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00417df0  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417df6  69c978010000              IMUL ECX,ECX,0x178
00417dfc  83bc01ac07000010          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x10
00417e04  750a                      JNZ LAB_00417e10
LAB_00417e06:
00417e06  83fd02                    CMP EBP,0x2
00417e09  7405                      JZ LAB_00417e10
00417e0b  bd01000000                MOV EBP,0x1
LAB_00417e10:
00417e10  83fa02                    CMP EDX,0x2
00417e13  0f859c000000              JNZ LAB_00417eb5
LAB_00417e19:
00417e19  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00417e20  83b99800000000            CMP dword ptr [ECX + 0x98],0x0
00417e27  7547                      JNZ LAB_00417e70
00417e29  80b9d100000000            CMP byte ptr [ECX + 0xd1],0x0
00417e30  0f847f000000              JZ LAB_00417eb5
00417e36  80b9ca00000000            CMP byte ptr [ECX + 0xca],0x0
00417e3d  7531                      JNZ LAB_00417e70
00417e3f  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00417e43  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
00417e4a  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00417e4d  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417e53  69ff78010000              IMUL EDI,EDI,0x178
00417e59  81bc07ac070000ec030000    CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x3ec
00417e64  750a                      JNZ LAB_00417e70
00417e66  83fd02                    CMP EBP,0x2
00417e69  7405                      JZ LAB_00417e70
00417e6b  bd01000000                MOV EBP,0x1
LAB_00417e70:
00417e70  80b9d100000000            CMP byte ptr [ECX + 0xd1],0x0
00417e77  743c                      JZ LAB_00417eb5
00417e79  80b9ca00000000            CMP byte ptr [ECX + 0xca],0x0
00417e80  7533                      JNZ LAB_00417eb5
00417e82  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417e86  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00417e8d  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00417e90  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417e96  69ff78010000              IMUL EDI,EDI,0x178
00417e9c  81bc07ac070000d4070000    CMP dword ptr [EDI + EAX*0x1 + 0x7ac],0x7d4
00417ea7  7510                      JNZ LAB_00417eb9
00417ea9  83fd02                    CMP EBP,0x2
00417eac  740b                      JZ LAB_00417eb9
00417eae  bd01000000                MOV EBP,0x1
00417eb3  eb04                      JMP LAB_00417eb9
LAB_00417eb5:
00417eb5  8b4c2448                  MOV ECX,dword ptr [ESP + Stack[0x8]]
LAB_00417eb9:
00417eb9  83fa07                    CMP EDX,0x7
00417ebc  7541                      JNZ LAB_00417eff
00417ebe  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417ec5  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
00417ecc  7431                      JZ LAB_00417eff
00417ece  80b8ca00000000            CMP byte ptr [EAX + 0xca],0x0
00417ed5  7528                      JNZ LAB_00417eff
00417ed7  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00417ede  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00417ee1  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00417ee7  69d278010000              IMUL EDX,EDX,0x178
00417eed  81bc02ac070000ec030000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x3ec
00417ef8  7505                      JNZ LAB_00417eff
00417efa  83fd02                    CMP EBP,0x2
00417efd  7505                      JNZ LAB_00417f04
LAB_00417eff:
00417eff  83fd01                    CMP EBP,0x1
00417f02  753a                      JNZ LAB_00417f3e
LAB_00417f04:
00417f04  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417f0b  8b90e4020000              MOV EDX,dword ptr [EAX + 0x2e4]
00417f11  898c9080020000            MOV dword ptr [EAX + EDX*0x4 + 0x280],ECX
00417f18  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417f1f  8b88e4020000              MOV ECX,dword ptr [EAX + 0x2e4]
00417f25  8a542418                  MOV DL,byte ptr [ESP + local_28]
00417f29  889401d0020000            MOV byte ptr [ECX + EAX*0x1 + 0x2d0],DL
00417f30  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00417f37  8380e402000001            ADD dword ptr [EAX + 0x2e4],0x1
LAB_00417f3e:
00417f3e  8b442420                  MOV EAX,dword ptr [ESP + local_20]
00417f42  8b4c2424                  MOV ECX,dword ptr [ESP + local_1c]
00417f46  83c001                    ADD EAX,0x1
00417f49  3b812c010000              CMP EAX,dword ptr [ECX + 0x12c]
00417f4f  89442420                  MOV dword ptr [ESP + local_20],EAX
00417f53  0f8c39f5ffff              JL LAB_00417492
LAB_00417f59:
00417f59  8b442418                  MOV EAX,dword ptr [ESP + local_28]
00417f5d  8b542430                  MOV EDX,dword ptr [ESP + local_10]
00417f61  83c001                    ADD EAX,0x1
00417f64  3b8228010000              CMP EAX,dword ptr [EDX + 0x128]
00417f6a  89442418                  MOV dword ptr [ESP + local_28],EAX
00417f6e  0f8cf1f4ffff              JL LAB_00417465
00417f74  5f                        POP EDI
00417f75  5d                        POP EBP
00417f76  5b                        POP EBX
LAB_00417f77:
00417f77  5e                        POP ESI
00417f78  83c430                    ADD ESP,0x30
00417f7b  c20c00                    RET 0xc
