; Function: load_data_txt (FUN_004122f0)
; Entry: 0x004122f0
; Size: 1294 bytes

FUN_004122f0:
004122f0  6aff                      PUSH -0x1
004122f2  68a65d4400                PUSH LAB_00445da6
004122f7  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
004122fd  50                        PUSH EAX
004122fe  81ec70020000              SUB ESP,0x270
00412304  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00412309  33c4                      XOR EAX,ESP
0041230b  8984246c020000            MOV dword ptr [ESP + local_10],EAX
00412312  53                        PUSH EBX
00412313  55                        PUSH EBP
00412314  56                        PUSH ESI
00412315  57                        PUSH EDI
00412316  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0041231b  33c4                      XOR EAX,ESP
0041231d  50                        PUSH EAX
0041231e  8d842484020000            LEA EAX,[ESP + 0x284]
00412325  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0041232b  8b842494020000            MOV EAX,dword ptr [ESP + Stack[0x4]]
00412332  8be9                      MOV EBP,ECX
00412334  8b8c2498020000            MOV ECX,dword ptr [ESP + Stack[0x8]]
0041233b  c7856010d80460090000      MOV dword ptr [EBP + 0x4d81060],0x960
00412345  c7856410d8045e010000      MOV dword ptr [EBP + 0x4d81064],0x15e
0041234f  c7856810d804d6010000      MOV dword ptr [EBP + 0x4d81068],0x1d6
00412359  c7857410d80425000000      MOV dword ptr [EBP + 0x4d81074],0x25
00412363  c7857810d80409000000      MOV dword ptr [EBP + 0x4d81078],0x9
0041236d  8b1500894400              MOV EDX,dword ptr [s_Lee_On_Road_00448900]  ; s_Lee_On_Road_00448900, str="Lee On Road"
00412373  89952c14d804              MOV dword ptr [EBP + 0x4d8142c],EDX
00412379  89442418                  MOV dword ptr [ESP + local_278],EAX
0041237d  a104894400                MOV EAX,[s_On_Road_00448900+4]  ; s_On_Road_00448900+4, str="On Road"
00412382  89853014d804              MOV dword ptr [EBP + 0x4d81430],EAX
00412388  894c2424                  MOV dword ptr [ESP + local_26c],ECX
0041238c  8b0d08894400              MOV ECX,dword ptr [s_oad_00448900+8]  ; s_oad_00448900+8, str="oad"
00412392  898d3414d804              MOV dword ptr [EBP + 0x4d81434],ECX  ; Rsrc_Bitmap_MENU_CLIP5_404.ImageData[1363]
00412398  8b15f8884400              MOV EDX,dword ptr [DAT_004488f8]  ; DAT_004488f8, str="shadow1"
0041239e  8db50414d804              LEA ESI,[EBP + 0x4d81404]
004123a4  8916                      MOV dword ptr [ESI],EDX
004123a6  a1fc884400                MOV EAX,[DAT_004488fc]  ; DAT_004488fc, str="ow1"
004123ab  68501f0000                PUSH 0x1f50
004123b0  894604                    MOV dword ptr [ESI + 0x4],EAX
004123b3  e8f42c0300                CALL operator_new  ; operator_new
004123b8  83c404                    ADD ESP,0x4
004123bb  89442414                  MOV dword ptr [ESP + local_27c],EAX
004123bf  33db                      XOR EBX,EBX
004123c1  3bc3                      CMP EAX,EBX
004123c3  899c248c020000            MOV dword ptr [ESP + local_4],EBX
004123ca  740d                      JZ LAB_004123d9
004123cc  53                        PUSH EBX
004123cd  56                        PUSH ESI
004123ce  6a40                      PUSH 0x40
004123d0  8bc8                      MOV ECX,EAX
004123d2  e879ca0200                CALL FUN_0043ee50  ; FUN_0043ee50
004123d7  eb02                      JMP LAB_004123db
LAB_004123d9:
004123d9  33c0                      XOR EAX,EAX
LAB_004123db:
004123db  8985ec19d804              MOV dword ptr [EBP + 0x4d819ec],EAX
004123e1  8b0dec884400              MOV ECX,dword ptr [DAT_004488ec]  ; DAT_004488ec, str="back99_1"
004123e7  8db58010d804              LEA ESI,[EBP + 0x4d81080]
004123ed  890e                      MOV dword ptr [ESI],ECX
004123ef  8b15f0884400              MOV EDX,dword ptr [DAT_004488f0]  ; DAT_004488f0, str="99_1"
004123f5  895604                    MOV dword ptr [ESI + 0x4],EDX
004123f8  a0f4884400                MOV AL,[DAT_004488f4]  ; DAT_004488f4
004123fd  83cfff                    OR EDI,0xffffffff
00412400  68501f0000                PUSH 0x1f50
00412405  89bc2490020000            MOV dword ptr [ESP + local_4],EDI
0041240c  884608                    MOV byte ptr [ESI + 0x8],AL
0041240f  e8982c0300                CALL operator_new  ; operator_new
00412414  83c404                    ADD ESP,0x4
00412417  89442414                  MOV dword ptr [ESP + local_27c],EAX
0041241b  3bc3                      CMP EAX,EBX
0041241d  c784248c02000001000000    MOV dword ptr [ESP + local_4],0x1
00412428  740d                      JZ LAB_00412437
0041242a  53                        PUSH EBX
0041242b  56                        PUSH ESI
0041242c  6a40                      PUSH 0x40
0041242e  8bc8                      MOV ECX,EAX
00412430  e81bca0200                CALL FUN_0043ee50  ; FUN_0043ee50
00412435  eb02                      JMP LAB_00412439
LAB_00412437:
00412437  33c0                      XOR EAX,EAX
LAB_00412439:
00412439  89857419d804              MOV dword ptr [EBP + 0x4d81974],EAX
0041243f  8b0de0884400              MOV ECX,dword ptr [DAT_004488e0]  ; DAT_004488e0, str="back99_2"
00412445  8db59e10d804              LEA ESI,[EBP + 0x4d8109e]
0041244b  890e                      MOV dword ptr [ESI],ECX
0041244d  8b15e4884400              MOV EDX,dword ptr [DAT_004488e4]  ; DAT_004488e4, str="99_2"
00412453  895604                    MOV dword ptr [ESI + 0x4],EDX
00412456  a0e8884400                MOV AL,[DAT_004488e8]  ; DAT_004488e8
0041245b  68501f0000                PUSH 0x1f50
00412460  89bc2490020000            MOV dword ptr [ESP + local_4],EDI
00412467  884608                    MOV byte ptr [ESI + 0x8],AL
0041246a  e83d2c0300                CALL operator_new  ; operator_new
0041246f  83c404                    ADD ESP,0x4
00412472  89442414                  MOV dword ptr [ESP + local_27c],EAX
00412476  3bc3                      CMP EAX,EBX
00412478  c784248c02000002000000    MOV dword ptr [ESP + local_4],0x2
00412483  740d                      JZ LAB_00412492
00412485  53                        PUSH EBX
00412486  56                        PUSH ESI
00412487  6a40                      PUSH 0x40
00412489  8bc8                      MOV ECX,EAX
0041248b  e8c0c90200                CALL FUN_0043ee50  ; FUN_0043ee50
00412490  eb02                      JMP LAB_00412494
LAB_00412492:
00412492  33c0                      XOR EAX,EAX
LAB_00412494:
00412494  89857819d804              MOV dword ptr [EBP + 0x4d81978],EAX
0041249a  8b0dd4884400              MOV ECX,dword ptr [DAT_004488d4]  ; DAT_004488d4, str="back99_3"
004124a0  8db5bc10d804              LEA ESI,[EBP + 0x4d810bc]
004124a6  890e                      MOV dword ptr [ESI],ECX
004124a8  8b15d8884400              MOV EDX,dword ptr [DAT_004488d8]  ; DAT_004488d8, str="99_3"
004124ae  895604                    MOV dword ptr [ESI + 0x4],EDX
004124b1  a0dc884400                MOV AL,[DAT_004488dc]  ; DAT_004488dc
004124b6  68501f0000                PUSH 0x1f50
004124bb  89bc2490020000            MOV dword ptr [ESP + local_4],EDI
004124c2  884608                    MOV byte ptr [ESI + 0x8],AL
004124c5  e8e22b0300                CALL operator_new  ; operator_new
004124ca  83c404                    ADD ESP,0x4
004124cd  89442414                  MOV dword ptr [ESP + local_27c],EAX
004124d1  3bc3                      CMP EAX,EBX
004124d3  c784248c02000003000000    MOV dword ptr [ESP + local_4],0x3
004124de  740d                      JZ LAB_004124ed
004124e0  53                        PUSH EBX
004124e1  56                        PUSH ESI
004124e2  6a40                      PUSH 0x40
004124e4  8bc8                      MOV ECX,EAX
004124e6  e865c90200                CALL FUN_0043ee50  ; FUN_0043ee50
004124eb  eb02                      JMP LAB_004124ef
LAB_004124ed:
004124ed  33c0                      XOR EAX,EAX
LAB_004124ef:
004124ef  8b742418                  MOV ESI,dword ptr [ESP + local_278]
004124f3  89857c19d804              MOV dword ptr [EBP + 0x4d8197c],EAX
004124f9  8b0d9c774400              MOV ECX,dword ptr [s_Random_0044779c]  ; s_Random_0044779c, str="Random"
004124ff  898dbc1dd804              MOV dword ptr [EBP + 0x4d81dbc],ECX
00412505  668b15a0774400            MOV DX,word ptr [s_om_0044779c+4]  ; s_om_0044779c+4, str="om"
0041250c  668995c01dd804            MOV word ptr [EBP + 0x4d81dc0],DX
00412513  a0a2774400                MOV AL,[s__0044779c+6]  ; s__0044779c+6
00412518  8bcd                      MOV ECX,EBP
0041251a  2bce                      SUB ECX,ESI
0041251c  8885c21dd804              MOV byte ptr [EBP + 0x4d81dc2],AL
00412522  89bc248c020000            MOV dword ptr [ESP + local_4],EDI
00412529  8bc6                      MOV EAX,ESI
0041252b  8d918823d804              LEA EDX,[ECX + 0x4d82388]
LAB_00412531:
00412531  8a08                      MOV CL,byte ptr [EAX]
00412533  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
00412536  83c001                    ADD EAX,0x1
00412539  84c9                      TEST CL,CL
0041253b  75f4                      JNZ LAB_00412531
0041253d  899d8423d804              MOV dword ptr [EBP + 0x4d82384],EBX
00412543  899d8023d804              MOV dword ptr [EBP + 0x4d82380],EBX
00412549  ff1550724400              CALL dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
0041254f  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
00412554  56                        PUSH ESI
00412555  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0041255b  8bd8                      MOV EBX,EAX
0041255d  53                        PUSH EBX
0041255e  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
00412564  83c40c                    ADD ESP,0xc
00412567  85c0                      TEST EAX,EAX
00412569  0f8552020000              JNZ LAB_004127c1
LAB_0041256f:
0041256f  8d542428                  LEA EDX,[ESP + 0x28]
00412573  52                        PUSH EDX
00412574  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00412579  53                        PUSH EBX
0041257a  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
00412580  8d742434                  LEA ESI,[ESP + 0x34]
00412584  83c40c                    ADD ESP,0xc
00412587  33c9                      XOR ECX,ECX
00412589  8d5601                    LEA EDX,[ESI + 0x1]
0041258c  8d642400                  LEA ESP,[ESP]
LAB_00412590:
00412590  8a06                      MOV AL,byte ptr [ESI]
00412592  83c601                    ADD ESI,0x1
00412595  84c0                      TEST AL,AL
00412597  75f7                      JNZ LAB_00412590
00412599  2bf2                      SUB ESI,EDX
0041259b  742f                      JZ LAB_004125cc
0041259d  8b3d20f64400              MOV EDI,dword ptr [DAT_0044f620]  ; DAT_0044f620
LAB_004125a3:
004125a3  0fbe440c28                MOVSX EAX,byte ptr [ESP + ECX*0x1 + local_267]
004125a8  0fafc1                    IMUL EAX,ECX
004125ab  03f8                      ADD EDI,EAX
004125ad  8d442428                  LEA EAX,[ESP + 0x28]
004125b1  83c101                    ADD ECX,0x1
004125b4  8d7001                    LEA ESI,[EAX + 0x1]
LAB_004125b7:
004125b7  8a10                      MOV DL,byte ptr [EAX]
004125b9  83c001                    ADD EAX,0x1
004125bc  84d2                      TEST DL,DL
004125be  75f7                      JNZ LAB_004125b7
004125c0  2bc6                      SUB EAX,ESI
004125c2  3bc8                      CMP ECX,EAX
004125c4  72dd                      JC LAB_004125a3
004125c6  893d20f64400              MOV dword ptr [DAT_0044f620],EDI  ; DAT_0044f620
LAB_004125cc:
004125cc  bfc8884400                MOV EDI,s_<object>_004488c8  ; s_<object>_004488c8, str="<object>"
004125d1  8d742428                  LEA ESI,[ESP + 0x28]
004125d5  b909000000                MOV ECX,0x9
004125da  33d2                      XOR EDX,EDX
004125dc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<object>_004488c8, str="<object>", s_object>_004488c8+1, str="object>"
004125de  0f8502010000              JNZ LAB_004126e6
004125e4  8d442428                  LEA EAX,[ESP + 0x28]
004125e8  50                        PUSH EAX
004125e9  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
004125ee  53                        PUSH EBX
004125ef  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
004125f5  83c40c                    ADD ESP,0xc
004125f8  bfb8884400                MOV EDI,s_<object_end>_004488b8  ; s_<object_end>_004488b8, str="<object_end>"
004125fd  8d742428                  LEA ESI,[ESP + 0x28]
00412601  b90d000000                MOV ECX,0xd
00412606  33d2                      XOR EDX,EDX
00412608  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<object_end>_004488b8, str="<object_end>", s_object_end>_004488b8+1, str="object_end>"
0041260a  0f84d6000000              JZ LAB_004126e6
LAB_00412610:
00412610  bfd47b4400                MOV EDI,DAT_00447bd4  ; DAT_00447bd4, str="id:"
00412615  8d742428                  LEA ESI,[ESP + 0x28]
00412619  b904000000                MOV ECX,0x4
0041261e  33c0                      XOR EAX,EAX
00412620  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447bd4, str="id:", DAT_00447bd5, str="d:"
00412622  0f8592000000              JNZ LAB_004126ba
00412628  8d8c24f0000000            LEA ECX,[ESP + 0xf0]
0041262f  51                        PUSH ECX
00412630  8d54242c                  LEA EDX,[ESP + 0x2c]
00412634  52                        PUSH EDX
00412635  8d442420                  LEA EAX,[ESP + 0x20]
00412639  50                        PUSH EAX
0041263a  8bca                      MOV ECX,EDX
0041263c  51                        PUSH ECX
0041263d  8d542430                  LEA EDX,[ESP + 0x30]
00412641  52                        PUSH EDX
00412642  68a8884400                PUSH s_%d_%s_%d_%s_%s_004488a8  ; s_%d_%s_%d_%s_%s_004488a8, str="%d %s %d %s %s"
00412647  53                        PUSH EBX
00412648  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0041264e  8b742440                  MOV ESI,dword ptr [ESP + local_26c]
00412652  8d84240c010000            LEA EAX,[ESP + 0x10c]
00412659  56                        PUSH ESI
0041265a  50                        PUSH EAX
0041265b  e8801c0100                CALL FUN_004242e0  ; FUN_004242e0
00412660  6860530200                PUSH 0x25360
00412665  e8422a0300                CALL operator_new  ; operator_new
0041266a  83c428                    ADD ESP,0x28
0041266d  8944241c                  MOV dword ptr [ESP + local_274],EAX
00412671  85c0                      TEST EAX,EAX
00412673  c784248c02000004000000    MOV dword ptr [ESP + local_4],0x4
0041267e  741c                      JZ LAB_0041269c
00412680  8b542418                  MOV EDX,dword ptr [ESP + local_278]
00412684  56                        PUSH ESI
00412685  8d8c24f4000000            LEA ECX,[ESP + 0xf4]
0041268c  51                        PUSH ECX
0041268d  8b4c2428                  MOV ECX,dword ptr [ESP + local_270]
00412691  52                        PUSH EDX
00412692  51                        PUSH ECX
00412693  8bc8                      MOV ECX,EAX
00412695  e8d6c8ffff                CALL FUN_0040ef70  ; FUN_0040ef70
0041269a  eb02                      JMP LAB_0041269e
LAB_0041269c:
0041269c  33c0                      XOR EAX,EAX
LAB_0041269e:
0041269e  8b958023d804              MOV EDX,dword ptr [EBP + 0x4d82380]
004126a4  89449500                  MOV dword ptr [EBP + EDX*0x4],EAX
004126a8  83858023d80401            ADD dword ptr [EBP + 0x4d82380],0x1
004126af  c784248c020000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
LAB_004126ba:
004126ba  8d442428                  LEA EAX,[ESP + 0x28]
004126be  50                        PUSH EAX
004126bf  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
004126c4  53                        PUSH EBX
004126c5  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
004126cb  83c40c                    ADD ESP,0xc
004126ce  bfb8884400                MOV EDI,s_<object_end>_004488b8  ; s_<object_end>_004488b8, str="<object_end>"
004126d3  8d742428                  LEA ESI,[ESP + 0x28]
004126d7  b90d000000                MOV ECX,0xd
004126dc  33d2                      XOR EDX,EDX
004126de  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<object_end>_004488b8, str="<object_end>", s_object_end>_004488b8+1, str="object_end>"
004126e0  0f852affffff              JNZ LAB_00412610
LAB_004126e6:
004126e6  bf98884400                MOV EDI,s_<background>_00448898  ; s_<background>_00448898, str="<background>"
004126eb  8d742428                  LEA ESI,[ESP + 0x28]
004126ef  b90d000000                MOV ECX,0xd
004126f4  33c0                      XOR EAX,EAX
004126f6  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<background>_00448898, str="<background>", s_background>_00448898+1, str="background>"
004126f8  0f85b1000000              JNZ LAB_004127af
004126fe  8d4c2428                  LEA ECX,[ESP + 0x28]
00412702  51                        PUSH ECX
00412703  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00412708  53                        PUSH EBX
00412709  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0041270f  83c40c                    ADD ESP,0xc
00412712  bf84884400                MOV EDI,s_<background_end>_00448884  ; s_<background_end>_00448884, str="<background_end>"
00412717  8d742428                  LEA ESI,[ESP + 0x28]
0041271b  b911000000                MOV ECX,0x11
00412720  33d2                      XOR EDX,EDX
00412722  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<background_end>_00448884, str="<background_end>", s_background_end>_00448884+1, str="background_end>"
00412724  0f8485000000              JZ LAB_004127af
0041272a  8d9b00000000              LEA EBX,[EBX]
LAB_00412730:
00412730  bfd47b4400                MOV EDI,DAT_00447bd4  ; DAT_00447bd4, str="id:"
00412735  8d742428                  LEA ESI,[ESP + 0x28]
00412739  b904000000                MOV ECX,0x4
0041273e  33c0                      XOR EAX,EAX
00412740  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447bd4, str="id:", DAT_00447bd5, str="d:"
00412742  7543                      JNZ LAB_00412787
00412744  8d8c24b8010000            LEA ECX,[ESP + 0x1b8]
0041274b  51                        PUSH ECX
0041274c  8d54242c                  LEA EDX,[ESP + 0x2c]
00412750  52                        PUSH EDX
00412751  8d44241c                  LEA EAX,[ESP + 0x1c]
00412755  50                        PUSH EAX
00412756  6878884400                PUSH s_%d_%s_%s_00448878  ; s_%d_%s_%s_00448878, str="%d %s %s"
0041275b  53                        PUSH EBX
0041275c  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
00412762  8b542428                  MOV EDX,dword ptr [ESP + 0x28]
00412766  8b858423d804              MOV EAX,dword ptr [EBP + 0x4d82384]
0041276c  83c414                    ADD ESP,0x14
0041276f  8d8c24b8010000            LEA ECX,[ESP + 0x1b8]
00412776  51                        PUSH ECX
00412777  52                        PUSH EDX
00412778  50                        PUSH EAX
00412779  8bcd                      MOV ECX,EBP
0041277b  e8e099ffff                CALL FUN_0040c160  ; FUN_0040c160
00412780  83858423d80401            ADD dword ptr [EBP + 0x4d82384],0x1
LAB_00412787:
00412787  8d4c2428                  LEA ECX,[ESP + 0x28]
0041278b  51                        PUSH ECX
0041278c  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00412791  53                        PUSH EBX
00412792  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
00412798  83c40c                    ADD ESP,0xc
0041279b  bf84884400                MOV EDI,s_<background_end>_00448884  ; s_<background_end>_00448884, str="<background_end>"
004127a0  8d742428                  LEA ESI,[ESP + 0x28]
004127a4  b911000000                MOV ECX,0x11
004127a9  33d2                      XOR EDX,EDX
004127ab  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<background_end>_00448884, str="<background_end>", s_background_end>_00448884+1, str="background_end>"
004127ad  7581                      JNZ LAB_00412730
LAB_004127af:
004127af  53                        PUSH EBX
004127b0  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
004127b6  83c404                    ADD ESP,0x4
004127b9  85c0                      TEST EAX,EAX
004127bb  0f84aefdffff              JZ LAB_0041256f
LAB_004127c1:
004127c1  53                        PUSH EBX
004127c2  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
004127c8  83c404                    ADD ESP,0x4
004127cb  8bcd                      MOV ECX,EBP
004127cd  e83ea1ffff                CALL FUN_0040c910  ; FUN_0040c910
004127d2  8bc5                      MOV EAX,EBP
004127d4  8b8c2484020000            MOV ECX,dword ptr [ESP + 0x284]
004127db  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
004127e2  59                        POP ECX
004127e3  5f                        POP EDI
004127e4  5e                        POP ESI
004127e5  5d                        POP EBP
004127e6  5b                        POP EBX
004127e7  8b8c246c020000            MOV ECX,dword ptr [ESP + 0x26c]
004127ee  33cc                      XOR ECX,ESP
004127f0  e8bd280300                CALL __security_check_cookie  ; __security_check_cookie
004127f5  81c47c020000              ADD ESP,0x27c
004127fb  c20800                    RET 0x8
