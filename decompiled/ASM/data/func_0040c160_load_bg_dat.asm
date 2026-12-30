; Function: load_bg_dat (FUN_0040c160)
; Entry: 0x0040c160
; Size: 1945 bytes

FUN_0040c160:
0040c160  6aff                      PUSH -0x1
0040c162  688e5c4400                PUSH LAB_00445c8e
0040c167  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0040c16d  50                        PUSH EAX
0040c16e  81ecdc000000              SUB ESP,0xdc
0040c174  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0040c179  33c4                      XOR EAX,ESP
0040c17b  898424d8000000            MOV dword ptr [ESP + local_10],EAX
0040c182  53                        PUSH EBX
0040c183  55                        PUSH EBP
0040c184  56                        PUSH ESI
0040c185  57                        PUSH EDI
0040c186  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0040c18b  33c4                      XOR EAX,ESP
0040c18d  50                        PUSH EAX
0040c18e  8d8424f0000000            LEA EAX,[ESP + 0xf0]
0040c195  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0040c19b  8bf9                      MOV EDI,ECX
0040c19d  8b8c2408010000            MOV ECX,dword ptr [ESP + Stack[0xc]]
0040c1a4  8bc1                      MOV EAX,ECX
0040c1a6  897c2418                  MOV dword ptr [ESP + local_e4],EDI
0040c1aa  8d7001                    LEA ESI,[EAX + 0x1]
0040c1ad  8d4900                    LEA ECX,[ECX]
LAB_0040c1b0:
0040c1b0  8a10                      MOV DL,byte ptr [EAX]
0040c1b2  83c001                    ADD EAX,0x1
0040c1b5  84d2                      TEST DL,DL
0040c1b7  75f7                      JNZ LAB_0040c1b0
0040c1b9  2bc6                      SUB EAX,ESI
0040c1bb  8a5401fd                  MOV DL,byte ptr [ECX + EAX*0x1 + -0x3]
0040c1bf  80fa64                    CMP DL,0x64
0040c1c2  7405                      JZ LAB_0040c1c9
0040c1c4  80fa44                    CMP DL,0x44
0040c1c7  751a                      JNZ LAB_0040c1e3
LAB_0040c1c9:
0040c1c9  8a5401fe                  MOV DL,byte ptr [ECX + EAX*0x1 + -0x2]
0040c1cd  80fa61                    CMP DL,0x61
0040c1d0  7405                      JZ LAB_0040c1d7
0040c1d2  80fa41                    CMP DL,0x41
0040c1d5  750c                      JNZ LAB_0040c1e3
LAB_0040c1d7:
0040c1d7  8a4401ff                  MOV AL,byte ptr [ECX + EAX*0x1 + -0x1]
0040c1db  3c74                      CMP AL,0x74
0040c1dd  741b                      JZ LAB_0040c1fa
0040c1df  3c54                      CMP AL,0x54
0040c1e1  7417                      JZ LAB_0040c1fa
LAB_0040c1e3:
0040c1e3  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0040c1e8  51                        PUSH ECX
0040c1e9  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040c1ef  8be8                      MOV EBP,EAX
0040c1f1  83c408                    ADD ESP,0x8
0040c1f4  896c2414                  MOV dword ptr [ESP + local_e8],EBP
0040c1f8  eb1f                      JMP LAB_0040c219
LAB_0040c1fa:
0040c1fa  51                        PUSH ECX
0040c1fb  e8a0860000                CALL FUN_004148a0  ; FUN_004148a0
0040c200  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0040c205  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
0040c20a  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040c210  83c40c                    ADD ESP,0xc
0040c213  89442414                  MOV dword ptr [ESP + local_e8],EAX
0040c217  8be8                      MOV EBP,EAX
LAB_0040c219:
0040c219  8b9c2400010000            MOV EBX,dword ptr [ESP + Stack[0x4]]
0040c220  69db90090000              IMUL EBX,EBX,0x990
0040c226  33c0                      XOR EAX,EAX
0040c228  895c241c                  MOV dword ptr [ESP + local_e0],EBX
0040c22c  03df                      ADD EBX,EDI
0040c22e  55                        PUSH EBP
0040c22f  8983cc5dd404              MOV dword ptr [EBX + 0x4d45dcc],EAX
0040c235  8983bc5dd404              MOV dword ptr [EBX + 0x4d45dbc],EAX
0040c23b  8983c05dd404              MOV dword ptr [EBX + 0x4d45dc0],EAX
0040c241  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0040c247  83c404                    ADD ESP,0x4
0040c24a  85c0                      TEST EAX,EAX
0040c24c  0f855b060000              JNZ LAB_0040c8ad
LAB_0040c252:
0040c252  8d442424                  LEA EAX,[ESP + 0x24]
0040c256  50                        PUSH EAX
0040c257  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c25c  55                        PUSH EBP
0040c25d  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c263  8d442430                  LEA EAX,[ESP + 0x30]
0040c267  83c40c                    ADD ESP,0xc
0040c26a  33f6                      XOR ESI,ESI
0040c26c  8d5001                    LEA EDX,[EAX + 0x1]
0040c26f  90                        NOP
LAB_0040c270:
0040c270  8a08                      MOV CL,byte ptr [EAX]
0040c272  83c001                    ADD EAX,0x1
0040c275  84c9                      TEST CL,CL
0040c277  75f7                      JNZ LAB_0040c270
0040c279  2bc2                      SUB EAX,EDX
0040c27b  742f                      JZ LAB_0040c2ac
0040c27d  8b3d20f64400              MOV EDI,dword ptr [DAT_0044f620]  ; DAT_0044f620
LAB_0040c283:
0040c283  0fbe4c3424                MOVSX ECX,byte ptr [ESP + ESI*0x1 + local_d7]
0040c288  0fafce                    IMUL ECX,ESI
0040c28b  8d442424                  LEA EAX,[ESP + 0x24]
0040c28f  03f9                      ADD EDI,ECX
0040c291  83c601                    ADD ESI,0x1
0040c294  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0040c297:
0040c297  8a08                      MOV CL,byte ptr [EAX]
0040c299  83c001                    ADD EAX,0x1
0040c29c  84c9                      TEST CL,CL
0040c29e  75f7                      JNZ LAB_0040c297
0040c2a0  2bc2                      SUB EAX,EDX
0040c2a2  3bf0                      CMP ESI,EAX
0040c2a4  72dd                      JC LAB_0040c283
0040c2a6  893d20f64400              MOV dword ptr [DAT_0044f620],EDI  ; DAT_0044f620
LAB_0040c2ac:
0040c2ac  bf147b4400                MOV EDI,s_name:_00447b14  ; s_name:_00447b14, str="name:"
0040c2b1  8d742424                  LEA ESI,[ESP + 0x24]
0040c2b5  b906000000                MOV ECX,0x6
0040c2ba  33d2                      XOR EDX,EDX
0040c2bc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_name:_00447b14, str="name:", s_ame:_00447b14+1, str="ame:"
0040c2be  0f858a000000              JNZ LAB_0040c34e
0040c2c4  8d842488000000            LEA EAX,[ESP + 0x88]
0040c2cb  50                        PUSH EAX
0040c2cc  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c2d1  55                        PUSH EBP
0040c2d2  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c2d8  8d842494000000            LEA EAX,[ESP + 0x94]
0040c2df  83c40c                    ADD ESP,0xc
0040c2e2  c68424a500000000          MOV byte ptr [ESP + local_57],0x0
0040c2ea  33f6                      XOR ESI,ESI
0040c2ec  8d5001                    LEA EDX,[EAX + 0x1]
0040c2ef  90                        NOP
LAB_0040c2f0:
0040c2f0  8a08                      MOV CL,byte ptr [EAX]
0040c2f2  83c001                    ADD EAX,0x1
0040c2f5  84c9                      TEST CL,CL
0040c2f7  75f7                      JNZ LAB_0040c2f0
0040c2f9  2bc2                      SUB EAX,EDX
0040c2fb  85c0                      TEST EAX,EAX
0040c2fd  7e30                      JLE LAB_0040c32f
0040c2ff  90                        NOP
LAB_0040c300:
0040c300  80bc34880000005f          CMP byte ptr [ESP + ESI*0x1 + local_73],0x5f
0040c308  7508                      JNZ LAB_0040c312
0040c30a  c684348800000020          MOV byte ptr [ESP + ESI*0x1 + local_73],0x20
LAB_0040c312:
0040c312  8d842488000000            LEA EAX,[ESP + 0x88]
0040c319  83c601                    ADD ESI,0x1
0040c31c  8d5001                    LEA EDX,[EAX + 0x1]
0040c31f  90                        NOP
LAB_0040c320:
0040c320  8a08                      MOV CL,byte ptr [EAX]
0040c322  83c001                    ADD EAX,0x1
0040c325  84c9                      TEST CL,CL
0040c327  75f7                      JNZ LAB_0040c320
0040c329  2bc2                      SUB EAX,EDX
0040c32b  3bf0                      CMP ESI,EAX
0040c32d  7cd1                      JL LAB_0040c300
LAB_0040c32f:
0040c32f  8d842488000000            LEA EAX,[ESP + 0x88]
0040c336  8bd0                      MOV EDX,EAX
0040c338  8bcb                      MOV ECX,EBX
0040c33a  2bca                      SUB ECX,EDX
0040c33c  8d917c61d404              LEA EDX,[ECX + 0x4d4617c]
LAB_0040c342:
0040c342  8a08                      MOV CL,byte ptr [EAX]
0040c344  880c10                    MOV byte ptr [EAX + EDX*0x1],CL
0040c347  83c001                    ADD EAX,0x1
0040c34a  84c9                      TEST CL,CL
0040c34c  75f4                      JNZ LAB_0040c342
LAB_0040c34e:
0040c34e  bf0c7b4400                MOV EDI,DAT_00447b0c  ; DAT_00447b0c, str="width:"
0040c353  8d742424                  LEA ESI,[ESP + 0x24]
0040c357  b907000000                MOV ECX,0x7
0040c35c  33c0                      XOR EAX,EAX
0040c35e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447b0c, str="width:", s_idth:_00447b0d, str="idth:"
0040c360  7516                      JNZ LAB_0040c378
0040c362  8d8bb05dd404              LEA ECX,[EBX + 0x4d45db0]
0040c368  51                        PUSH ECX
0040c369  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c36e  55                        PUSH EBP
0040c36f  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c375  83c40c                    ADD ESP,0xc
LAB_0040c378:
0040c378  bffc7a4400                MOV EDI,s_zboundary:_00447afc  ; s_zboundary:_00447afc, str="zboundary:"
0040c37d  8d742424                  LEA ESI,[ESP + 0x24]
0040c381  b90b000000                MOV ECX,0xb
0040c386  33d2                      XOR EDX,EDX
0040c388  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_zboundary:_00447afc, str="zboundary:", s_boundary:_00447afc+1, str="boundary:"
0040c38a  751d                      JNZ LAB_0040c3a9
0040c38c  8d83b85dd404              LEA EAX,[EBX + 0x4d45db8]
0040c392  50                        PUSH EAX
0040c393  8d8bb45dd404              LEA ECX,[EBX + 0x4d45db4]
0040c399  51                        PUSH ECX
0040c39a  68f47a4400                PUSH s_%d_%d_00447af4  ; s_%d_%d_00447af4, str="%d %d"
0040c39f  55                        PUSH EBP
0040c3a0  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c3a6  83c410                    ADD ESP,0x10
LAB_0040c3a9:
0040c3a9  bfe47a4400                MOV EDI,s_perspective:_00447ae4  ; s_perspective:_00447ae4, str="perspective:"
0040c3ae  8d742424                  LEA ESI,[ESP + 0x24]
0040c3b2  b90d000000                MOV ECX,0xd
0040c3b7  33d2                      XOR EDX,EDX
0040c3b9  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_perspective:_00447ae4, str="perspective:", s_erspective:_00447ae4+1, str="erspective:"
0040c3bb  751d                      JNZ LAB_0040c3da
0040c3bd  8d83c05dd404              LEA EAX,[EBX + 0x4d45dc0]
0040c3c3  50                        PUSH EAX
0040c3c4  8d83bc5dd404              LEA EAX,[EBX + 0x4d45dbc]
0040c3ca  50                        PUSH EAX
0040c3cb  68f47a4400                PUSH s_%d_%d_00447af4  ; s_%d_%d_00447af4, str="%d %d"
0040c3d0  55                        PUSH EBP
0040c3d1  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c3d7  83c410                    ADD ESP,0x10
LAB_0040c3da:
0040c3da  bfdc7a4400                MOV EDI,s_shadow:_00447adc  ; s_shadow:_00447adc, str="shadow:"
0040c3df  8d742424                  LEA ESI,[ESP + 0x24]
0040c3e3  b908000000                MOV ECX,0x8
0040c3e8  33c0                      XOR EAX,EAX
0040c3ea  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_shadow:_00447adc, str="shadow:", s_hadow:_00447adc+1, str="hadow:"
0040c3ec  756a                      JNZ LAB_0040c458
0040c3ee  8d8bc85dd404              LEA ECX,[EBX + 0x4d45dc8]
0040c3f4  51                        PUSH ECX
0040c3f5  8d93c45dd404              LEA EDX,[EBX + 0x4d45dc4]
0040c3fb  52                        PUSH EDX
0040c3fc  8d842490000000            LEA EAX,[ESP + 0x90]
0040c403  50                        PUSH EAX
0040c404  8db35461d404              LEA ESI,[EBX + 0x4d46154]
0040c40a  56                        PUSH ESI
0040c40b  68d07a4400                PUSH s_%s_%s_%d_%d_00447ad0  ; s_%s_%s_%d_%d_00447ad0, str="%s %s %d %d"
0040c410  55                        PUSH EBP
0040c411  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c417  68501f0000                PUSH 0x1f50
0040c41c  e88b8c0300                CALL operator_new  ; operator_new
0040c421  83c41c                    ADD ESP,0x1c
0040c424  89442420                  MOV dword ptr [ESP + local_dc],EAX
0040c428  85c0                      TEST EAX,EAX
0040c42a  c78424f800000000000000    MOV dword ptr [ESP + local_4],0x0
0040c435  740e                      JZ LAB_0040c445
0040c437  6a00                      PUSH 0x0
0040c439  56                        PUSH ESI
0040c43a  6a40                      PUSH 0x40
0040c43c  8bc8                      MOV ECX,EAX
0040c43e  e80d2a0300                CALL FUN_0043ee50  ; FUN_0043ee50
0040c443  eb02                      JMP LAB_0040c447
LAB_0040c445:
0040c445  33c0                      XOR EAX,EAX
LAB_0040c447:
0040c447  c78424f8000000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
0040c452  89833c67d404              MOV dword ptr [EBX + 0x4d4673c],EAX
LAB_0040c458:
0040c458  bfc87a4400                MOV EDI,s_layer:_00447ac8  ; s_layer:_00447ac8, str="layer:"
0040c45d  8d742424                  LEA ESI,[ESP + 0x24]
0040c461  b907000000                MOV ECX,0x7
0040c466  33d2                      XOR EDX,EDX
0040c468  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_layer:_00447ac8, str="layer:", s_ayer:_00447ac8+1, str="ayer:"
0040c46a  0f852b040000              JNZ LAB_0040c89b
0040c470  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c476  8b54241c                  MOV EDX,dword ptr [ESP + local_e0]
0040c47a  8bc8                      MOV ECX,EAX
0040c47c  c1e104                    SHL ECX,0x4
0040c47f  2bc8                      SUB ECX,EAX
0040c481  8d044a                    LEA EAX,[EDX + ECX*0x2]
0040c484  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c488  8d9408d05dd404            LEA EDX,[EAX + ECX*0x1 + 0x4d45dd0]
0040c48f  52                        PUSH EDX
0040c490  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c495  55                        PUSH EBP
0040c496  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c49c  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c4a2  8bac240c010000            MOV EBP,dword ptr [ESP + Stack[0x4]]
0040c4a9  8b442424                  MOV EAX,dword ptr [ESP + local_e4]
0040c4ad  69ed64020000              IMUL EBP,EBP,0x264
0040c4b3  03d5                      ADD EDX,EBP
0040c4b5  33c9                      XOR ECX,ECX
0040c4b7  898c904c66d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d4664c],ECX
0040c4be  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c4c4  03d5                      ADD EDX,EBP
0040c4c6  898c908c62d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d4628c],ECX
0040c4cd  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c4d3  03d5                      ADD EDX,EBP
0040c4d5  898c900463d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d46304],ECX
0040c4dc  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c4e2  03d5                      ADD EDX,EBP
0040c4e4  898c901462d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d46214],ECX
0040c4eb  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c4f1  03d5                      ADD EDX,EBP
0040c4f3  898c907c63d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d4637c],ECX
0040c4fa  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c500  03d5                      ADD EDX,EBP
0040c502  898c90f463d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d463f4],ECX
0040c509  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c50f  03d5                      ADD EDX,EBP
0040c511  898c909c61d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d4619c],ECX
0040c518  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c51e  03d5                      ADD EDX,EBP
0040c520  898c905c65d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d4655c],ECX
0040c527  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c52d  03d5                      ADD EDX,EBP
0040c52f  898c906c64d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d4646c],ECX
0040c536  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c53c  03d5                      ADD EDX,EBP
0040c53e  898c90e464d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d464e4],ECX
0040c545  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c54b  03d5                      ADD EDX,EBP
0040c54d  898c90d465d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d465d4],ECX
0040c554  8b93cc5dd404              MOV EDX,dword ptr [EBX + 0x4d45dcc]
0040c55a  03d5                      ADD EDX,EBP
0040c55c  898c90c466d404            MOV dword ptr [EAX + EDX*0x4 + 0x4d466c4],ECX
0040c563  8b4c2420                  MOV ECX,dword ptr [ESP + local_e8]
0040c567  8d442430                  LEA EAX,[ESP + 0x30]
0040c56b  50                        PUSH EAX
0040c56c  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c571  51                        PUSH ECX
0040c572  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c578  83c418                    ADD ESP,0x18
0040c57b  bfbc7a4400                MOV EDI,s_layer_end_00447abc  ; s_layer_end_00447abc, str="layer_end"
0040c580  8d742424                  LEA ESI,[ESP + 0x24]
0040c584  b90a000000                MOV ECX,0xa
0040c589  33d2                      XOR EDX,EDX
0040c58b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_layer_end_00447abc, str="layer_end", s_ayer_end_00447abc+1, str="ayer_end"
0040c58d  0f84fd020000              JZ LAB_0040c890
0040c593  eb0b                      JMP LAB_0040c5a0
LAB_0040c5a0:
0040c5a0  bfac7a4400                MOV EDI,s_transparency:_00447aac  ; s_transparency:_00447aac, str="transparency:"
0040c5a5  8d742424                  LEA ESI,[ESP + 0x24]
0040c5a9  b90e000000                MOV ECX,0xe
0040c5ae  33c0                      XOR EAX,EAX
0040c5b0  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_transparency:_00447aac, str="transparency:", s_ransparency:_00447aac+1, str="ransparency:"
0040c5b2  7527                      JNZ LAB_0040c5db
0040c5b4  8b8bcc5dd404              MOV ECX,dword ptr [EBX + 0x4d45dcc]
0040c5ba  8b542418                  MOV EDX,dword ptr [ESP + local_e4]
0040c5be  03cd                      ADD ECX,EBP
0040c5c0  8d848a9c61d404            LEA EAX,[EDX + ECX*0x4 + 0x4d4619c]
0040c5c7  8b4c2414                  MOV ECX,dword ptr [ESP + local_e8]
0040c5cb  50                        PUSH EAX
0040c5cc  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c5d1  51                        PUSH ECX
0040c5d2  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c5d8  83c40c                    ADD ESP,0xc
LAB_0040c5db:
0040c5db  bf0c7b4400                MOV EDI,DAT_00447b0c  ; DAT_00447b0c, str="width:"
0040c5e0  8d742424                  LEA ESI,[ESP + 0x24]
0040c5e4  b907000000                MOV ECX,0x7
0040c5e9  33d2                      XOR EDX,EDX
0040c5eb  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447b0c, str="width:", s_idth:_00447b0d, str="idth:"
0040c5ed  7527                      JNZ LAB_0040c616
0040c5ef  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c5f5  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c5f9  03c5                      ADD EAX,EBP
0040c5fb  8d94811462d404            LEA EDX,[ECX + EAX*0x4 + 0x4d46214]
0040c602  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c606  52                        PUSH EDX
0040c607  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c60c  50                        PUSH EAX
0040c60d  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c613  83c40c                    ADD ESP,0xc
LAB_0040c616:
0040c616  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
0040c61b  8d742424                  LEA ESI,[ESP + 0x24]
0040c61f  b903000000                MOV ECX,0x3
0040c624  33d2                      XOR EDX,EDX
0040c626  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
0040c628  7527                      JNZ LAB_0040c651
0040c62a  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c630  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c634  03c5                      ADD EAX,EBP
0040c636  8d94818c62d404            LEA EDX,[ECX + EAX*0x4 + 0x4d4628c]
0040c63d  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c641  52                        PUSH EDX
0040c642  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c647  50                        PUSH EAX
0040c648  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c64e  83c40c                    ADD ESP,0xc
LAB_0040c651:
0040c651  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
0040c656  8d742424                  LEA ESI,[ESP + 0x24]
0040c65a  b903000000                MOV ECX,0x3
0040c65f  33d2                      XOR EDX,EDX
0040c661  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
0040c663  7527                      JNZ LAB_0040c68c
0040c665  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c66b  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c66f  03c5                      ADD EAX,EBP
0040c671  8d94810463d404            LEA EDX,[ECX + EAX*0x4 + 0x4d46304]
0040c678  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c67c  52                        PUSH EDX
0040c67d  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c682  50                        PUSH EAX
0040c683  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c689  83c40c                    ADD ESP,0xc
LAB_0040c68c:
0040c68c  bf9c7a4400                MOV EDI,s_height:_00447a9c  ; s_height:_00447a9c, str="height:"
0040c691  8d742424                  LEA ESI,[ESP + 0x24]
0040c695  b908000000                MOV ECX,0x8
0040c69a  33d2                      XOR EDX,EDX
0040c69c  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_height:_00447a9c, str="height:", s_eight:_00447a9c+1, str="eight:"
0040c69e  7527                      JNZ LAB_0040c6c7
0040c6a0  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c6a6  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c6aa  03c5                      ADD EAX,EBP
0040c6ac  8d94817c63d404            LEA EDX,[ECX + EAX*0x4 + 0x4d4637c]
0040c6b3  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c6b7  52                        PUSH EDX
0040c6b8  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c6bd  50                        PUSH EAX
0040c6be  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c6c4  83c40c                    ADD ESP,0xc
LAB_0040c6c7:
0040c6c7  bf947a4400                MOV EDI,s_rect:_00447a94  ; s_rect:_00447a94, str="rect:"
0040c6cc  8d742424                  LEA ESI,[ESP + 0x24]
0040c6d0  b906000000                MOV ECX,0x6
0040c6d5  33d2                      XOR EDX,EDX
0040c6d7  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_rect:_00447a94, str="rect:", s_ect:_00447a94+1, str="ect:"
0040c6d9  755e                      JNZ LAB_0040c739
0040c6db  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c6e1  8b742418                  MOV ESI,dword ptr [ESP + local_e4]
0040c6e5  8b542414                  MOV EDX,dword ptr [ESP + local_e8]
0040c6e9  03c5                      ADD EAX,EBP
0040c6eb  8d8c864c66d404            LEA ECX,[ESI + EAX*0x4 + 0x4d4664c]
0040c6f2  51                        PUSH ECX
0040c6f3  68907a4400                PUSH DAT_00447a90  ; DAT_00447a90, str="%ld"
0040c6f8  52                        PUSH EDX
0040c6f9  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c6ff  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c705  03c5                      ADD EAX,EBP
0040c707  8d8c864c66d404            LEA ECX,[ESI + EAX*0x4 + 0x4d4664c]
0040c70e  8b01                      MOV EAX,dword ptr [ECX]
0040c710  8bd0                      MOV EDX,EAX
0040c712  c1fa0b                    SAR EDX,0xb
0040c715  8bf0                      MOV ESI,EAX
0040c717  83e21f                    AND EDX,0x1f
0040c71a  c1fe05                    SAR ESI,0x5
0040c71d  c1e209                    SHL EDX,0x9
0040c720  83e63f                    AND ESI,0x3f
0040c723  03d6                      ADD EDX,ESI
0040c725  83e01f                    AND EAX,0x1f
0040c728  c1e207                    SHL EDX,0x7
0040c72b  83c40c                    ADD ESP,0xc
0040c72e  03d0                      ADD EDX,EAX
0040c730  8d04d507070700            LEA EAX,[EDX*0x8 + 0x70707]
0040c737  8901                      MOV dword ptr [ECX],EAX
LAB_0040c739:
0040c739  bf887a4400                MOV EDI,DAT_00447a88  ; DAT_00447a88, str="rect32:"
0040c73e  8d742424                  LEA ESI,[ESP + 0x24]
0040c742  b908000000                MOV ECX,0x8
0040c747  33d2                      XOR EDX,EDX
0040c749  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447a88, str="rect32:", s_ect32:_00447a89, str="ect32:"
0040c74b  7527                      JNZ LAB_0040c774
0040c74d  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c753  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c757  03c5                      ADD EAX,EBP
0040c759  8d94814c66d404            LEA EDX,[ECX + EAX*0x4 + 0x4d4664c]
0040c760  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c764  52                        PUSH EDX
0040c765  68907a4400                PUSH DAT_00447a90  ; DAT_00447a90, str="%ld"
0040c76a  50                        PUSH EAX
0040c76b  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c771  83c40c                    ADD ESP,0xc
LAB_0040c774:
0040c774  bf807a4400                MOV EDI,DAT_00447a80  ; DAT_00447a80, str="loop:"
0040c779  8d742424                  LEA ESI,[ESP + 0x24]
0040c77d  b906000000                MOV ECX,0x6
0040c782  33d2                      XOR EDX,EDX
0040c784  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447a80, str="loop:", DAT_00447a81, str="oop:"
0040c786  7527                      JNZ LAB_0040c7af
0040c788  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c78e  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c792  03c5                      ADD EAX,EBP
0040c794  8d9481f463d404            LEA EDX,[ECX + EAX*0x4 + 0x4d463f4]
0040c79b  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c79f  52                        PUSH EDX
0040c7a0  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c7a5  50                        PUSH EAX
0040c7a6  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c7ac  83c40c                    ADD ESP,0xc
LAB_0040c7af:
0040c7af  bf7c7a4400                MOV EDI,DAT_00447a7c  ; DAT_00447a7c, str="cc:"
0040c7b4  8d742424                  LEA ESI,[ESP + 0x24]
0040c7b8  b904000000                MOV ECX,0x4
0040c7bd  33d2                      XOR EDX,EDX
0040c7bf  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447a7c, str="cc:", DAT_00447a7d, str="c:"
0040c7c1  7527                      JNZ LAB_0040c7ea
0040c7c3  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c7c9  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c7cd  03c5                      ADD EAX,EBP
0040c7cf  8d94815c65d404            LEA EDX,[ECX + EAX*0x4 + 0x4d4655c]
0040c7d6  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c7da  52                        PUSH EDX
0040c7db  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c7e0  50                        PUSH EAX
0040c7e1  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c7e7  83c40c                    ADD ESP,0xc
LAB_0040c7ea:
0040c7ea  bf787a4400                MOV EDI,DAT_00447a78  ; DAT_00447a78, str="c1:"
0040c7ef  8d742424                  LEA ESI,[ESP + 0x24]
0040c7f3  b904000000                MOV ECX,0x4
0040c7f8  33d2                      XOR EDX,EDX
0040c7fa  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447a78, str="c1:", DAT_00447a79, str="1:"
0040c7fc  7527                      JNZ LAB_0040c825
0040c7fe  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c804  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c808  03c5                      ADD EAX,EBP
0040c80a  8d94816c64d404            LEA EDX,[ECX + EAX*0x4 + 0x4d4646c]
0040c811  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c815  52                        PUSH EDX
0040c816  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c81b  50                        PUSH EAX
0040c81c  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c822  83c40c                    ADD ESP,0xc
LAB_0040c825:
0040c825  bf747a4400                MOV EDI,DAT_00447a74  ; DAT_00447a74, str="c2:"
0040c82a  8d742424                  LEA ESI,[ESP + 0x24]
0040c82e  b904000000                MOV ECX,0x4
0040c833  33d2                      XOR EDX,EDX
0040c835  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447a74, str="c2:", DAT_00447a75, str="2:"
0040c837  7527                      JNZ LAB_0040c860
0040c839  8b83cc5dd404              MOV EAX,dword ptr [EBX + 0x4d45dcc]
0040c83f  8b4c2418                  MOV ECX,dword ptr [ESP + local_e4]
0040c843  03c5                      ADD EAX,EBP
0040c845  8d9481e464d404            LEA EDX,[ECX + EAX*0x4 + 0x4d464e4]
0040c84c  8b442414                  MOV EAX,dword ptr [ESP + local_e8]
0040c850  52                        PUSH EDX
0040c851  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c856  50                        PUSH EAX
0040c857  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c85d  83c40c                    ADD ESP,0xc
LAB_0040c860:
0040c860  8b542414                  MOV EDX,dword ptr [ESP + local_e8]
0040c864  8d4c2424                  LEA ECX,[ESP + 0x24]
0040c868  51                        PUSH ECX
0040c869  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c86e  52                        PUSH EDX
0040c86f  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c875  83c40c                    ADD ESP,0xc
0040c878  bfbc7a4400                MOV EDI,s_layer_end_00447abc  ; s_layer_end_00447abc, str="layer_end"
0040c87d  8d742424                  LEA ESI,[ESP + 0x24]
0040c881  b90a000000                MOV ECX,0xa
0040c886  33c0                      XOR EAX,EAX
0040c888  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_layer_end_00447abc, str="layer_end", s_ayer_end_00447abc+1, str="ayer_end"
0040c88a  0f8510fdffff              JNZ LAB_0040c5a0
LAB_0040c890:
0040c890  8383cc5dd40401            ADD dword ptr [EBX + 0x4d45dcc],0x1
0040c897  8b6c2414                  MOV EBP,dword ptr [ESP + local_e8]
LAB_0040c89b:
0040c89b  55                        PUSH EBP
0040c89c  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0040c8a2  83c404                    ADD ESP,0x4
0040c8a5  85c0                      TEST EAX,EAX
0040c8a7  0f84a5f9ffff              JZ LAB_0040c252
LAB_0040c8ad:
0040c8ad  8b3d84714400              MOV EDI,dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0040c8b3  55                        PUSH EBP
0040c8b4  ffd7                      CALL EDI
0040c8b6  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0040c8bb  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
0040c8c0  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040c8c6  8bf0                      MOV ESI,EAX
0040c8c8  68587a4400                PUSH s_Do_not_erase_this_file._00447a57+1  ; s_Do_not_erase_this_file._00447a57+1, str="Do not erase this file."
0040c8cd  56                        PUSH ESI
0040c8ce  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0040c8d4  56                        PUSH ESI
0040c8d5  ffd7                      CALL EDI
0040c8d7  83c418                    ADD ESP,0x18
0040c8da  8b8c24f0000000            MOV ECX,dword ptr [ESP + local_c]
0040c8e1  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0040c8e8  59                        POP ECX
0040c8e9  5f                        POP EDI
0040c8ea  5e                        POP ESI
0040c8eb  5d                        POP EBP
0040c8ec  5b                        POP EBX
0040c8ed  8b8c24d8000000            MOV ECX,dword ptr [ESP + local_10]
0040c8f4  33cc                      XOR ECX,ESP
0040c8f6  e8b7870300                CALL __security_check_cookie  ; __security_check_cookie
0040c8fb  81c4e8000000              ADD ESP,0xe8
0040c901  c20c00                    RET 0xc
