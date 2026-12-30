; Function: render_replay_hud (FUN_0041b390)
; Entry: 0x0041b390
; Size: 575 bytes

FUN_0041b390:
0041b390  837c240404                CMP dword ptr [ESP + Stack[0x4]],0x4
0041b395  53                        PUSH EBX
0041b396  56                        PUSH ESI
0041b397  57                        PUSH EDI
0041b398  bb85000000                MOV EBX,0x85
0041b39d  7505                      JNZ LAB_0041b3a4
0041b39f  bb9b000000                MOV EBX,0x9b
LAB_0041b3a4:
0041b3a4  bf34914400                MOV EDI,s_<No_name>_00449134  ; s_<No_name>_00449134, str="<No name>"
0041b3a9  be18fd4400                MOV ESI,DAT_0044fd18  ; DAT_0044fd18
0041b3ae  b90a000000                MOV ECX,0xa
0041b3b3  33c0                      XOR EAX,EAX
0041b3b5  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<No_name>_00449134, str="<No name>", DAT_0044fd18, s_No_name>_00449134+1, str="No name>", DAT_0044fd19
0041b3b7  7446                      JZ LAB_0041b3ff
0041b3b9  8b0d2c914400              MOV ECX,dword ptr [s_Author:_0044912c]  ; s_Author:_0044912c, str="Author:"
0041b3bf  8b1530914400              MOV EDX,dword ptr [s_or:_0044912c+4]  ; s_or:_0044912c+4, str="or:"
0041b3c5  50                        PUSH EAX
0041b3c6  50                        PUSH EAX
0041b3c7  6a01                      PUSH 0x1
0041b3c9  6a40                      PUSH 0x40
0041b3cb  53                        PUSH EBX
0041b3cc  6a0a                      PUSH 0xa
0041b3ce  68600f4500                PUSH DAT_00450f60  ; DAT_00450f60
0041b3d3  890d600f4500              MOV dword ptr [DAT_00450f60],ECX  ; DAT_00450f60
0041b3d9  8915640f4500              MOV dword ptr [DAT_00450f64],EDX  ; DAT_00450f64
0041b3df  e88c860000                CALL FUN_00423a70  ; FUN_00423a70
0041b3e4  6a00                      PUSH 0x0
0041b3e6  6a00                      PUSH 0x0
0041b3e8  6a01                      PUSH 0x1
0041b3ea  6a40                      PUSH 0x40
0041b3ec  53                        PUSH EBX
0041b3ed  6a4b                      PUSH 0x4b
0041b3ef  6818fd4400                PUSH DAT_0044fd18  ; DAT_0044fd18
0041b3f4  e877860000                CALL FUN_00423a70  ; FUN_00423a70
0041b3f9  83c438                    ADD ESP,0x38
0041b3fc  83c316                    ADD EBX,0x16
LAB_0041b3ff:
0041b3ff  bf20914400                MOV EDI,s_<No_info>_00449120  ; s_<No_info>_00449120, str="<No info>"
0041b404  be00f94400                MOV ESI,DAT_0044f900  ; DAT_0044f900
0041b409  b90a000000                MOV ECX,0xa
0041b40e  33c0                      XOR EAX,EAX
0041b410  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<No_info>_00449120, str="<No info>", DAT_0044f900, s_No_info>_00449120+1, str="No info>", DAT_0044f901
0041b412  7443                      JZ LAB_0041b457
0041b414  8b0d18914400              MOV ECX,dword ptr [DAT_00449118]  ; DAT_00449118, str="  Info:"
0041b41a  8b151c914400              MOV EDX,dword ptr [DAT_0044911c]  ; DAT_0044911c, str="fo:"
0041b420  50                        PUSH EAX
0041b421  50                        PUSH EAX
0041b422  6a04                      PUSH 0x4
0041b424  6a40                      PUSH 0x40
0041b426  53                        PUSH EBX
0041b427  6a0a                      PUSH 0xa
0041b429  68600f4500                PUSH DAT_00450f60  ; DAT_00450f60
0041b42e  890d600f4500              MOV dword ptr [DAT_00450f60],ECX  ; DAT_00450f60
0041b434  8915640f4500              MOV dword ptr [DAT_00450f64],EDX  ; DAT_00450f64
0041b43a  e831860000                CALL FUN_00423a70  ; FUN_00423a70
0041b43f  6a00                      PUSH 0x0
0041b441  6a00                      PUSH 0x0
0041b443  6a04                      PUSH 0x4
0041b445  6a40                      PUSH 0x40
0041b447  53                        PUSH EBX
0041b448  6a4b                      PUSH 0x4b
0041b44a  6800f94400                PUSH DAT_0044f900  ; DAT_0044f900
0041b44f  e81c860000                CALL FUN_00423a70  ; FUN_00423a70
0041b454  83c438                    ADD ESP,0x38
LAB_0041b457:
0041b457  8b4c2418                  MOV ECX,dword ptr [ESP + Stack[0xc]]
0041b45b  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0041b461  83c10f                    ADD ECX,0xf
0041b464  b889888888                MOV EAX,0x88888889
0041b469  f7e9                      IMUL ECX
0041b46b  03d1                      ADD EDX,ECX
0041b46d  c1fa04                    SAR EDX,0x4
0041b470  8bca                      MOV ECX,EDX
0041b472  c1e91f                    SHR ECX,0x1f
0041b475  03ca                      ADD ECX,EDX
0041b477  81f9100e0000              CMP ECX,0xe10
0041b47d  7d33                      JGE LAB_0041b4b2
0041b47f  b889888888                MOV EAX,0x88888889
0041b484  f7e9                      IMUL ECX
0041b486  03d1                      ADD EDX,ECX
0041b488  c1fa05                    SAR EDX,0x5
0041b48b  8bc2                      MOV EAX,EDX
0041b48d  c1e81f                    SHR EAX,0x1f
0041b490  03c2                      ADD EAX,EDX
0041b492  8bd0                      MOV EDX,EAX
0041b494  c1e204                    SHL EDX,0x4
0041b497  2bd0                      SUB EDX,EAX
0041b499  03d2                      ADD EDX,EDX
0041b49b  03d2                      ADD EDX,EDX
0041b49d  2bca                      SUB ECX,EDX
0041b49f  51                        PUSH ECX
0041b4a0  50                        PUSH EAX
0041b4a1  680c914400                PUSH s_%02d:%02d_0044910c  ; s_%02d:%02d_0044910c, str="%02d:%02d"
0041b4a6  68980e4500                PUSH DAT_00450e98  ; DAT_00450e98
0041b4ab  ffd7                      CALL EDI
0041b4ad  83c410                    ADD ESP,0x10
0041b4b0  eb39                      JMP LAB_0041b4eb
LAB_0041b4b2:
0041b4b2  b8c5b3a291                MOV EAX,0x91a2b3c5
0041b4b7  f7e9                      IMUL ECX
0041b4b9  03d1                      ADD EDX,ECX
0041b4bb  c1fa0b                    SAR EDX,0xb
0041b4be  8bf2                      MOV ESI,EDX
0041b4c0  c1ee1f                    SHR ESI,0x1f
0041b4c3  03f2                      ADD ESI,EDX
0041b4c5  8bc6                      MOV EAX,ESI
0041b4c7  69c0100e0000              IMUL EAX,EAX,0xe10
0041b4cd  2bc8                      SUB ECX,EAX
0041b4cf  8bc1                      MOV EAX,ECX
0041b4d1  99                        CDQ
0041b4d2  b93c000000                MOV ECX,0x3c
0041b4d7  f7f9                      IDIV ECX
0041b4d9  52                        PUSH EDX
0041b4da  50                        PUSH EAX
0041b4db  56                        PUSH ESI
0041b4dc  68fc904400                PUSH s_%02d:%02d:%02d_004490fc  ; s_%02d:%02d:%02d_004490fc, str="%02d:%02d:%02d"
0041b4e1  68980e4500                PUSH DAT_00450e98  ; DAT_00450e98
0041b4e6  ffd7                      CALL EDI
0041b4e8  83c414                    ADD ESP,0x14
LAB_0041b4eb:
0041b4eb  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x8]]
0041b4ef  83c10f                    ADD ECX,0xf
0041b4f2  b889888888                MOV EAX,0x88888889
0041b4f7  f7e9                      IMUL ECX
0041b4f9  03d1                      ADD EDX,ECX
0041b4fb  c1fa04                    SAR EDX,0x4
0041b4fe  8bca                      MOV ECX,EDX
0041b500  c1e91f                    SHR ECX,0x1f
0041b503  03ca                      ADD ECX,EDX
0041b505  81f9100e0000              CMP ECX,0xe10
0041b50b  7d33                      JGE LAB_0041b540
0041b50d  b889888888                MOV EAX,0x88888889
0041b512  f7e9                      IMUL ECX
0041b514  03d1                      ADD EDX,ECX
0041b516  c1fa05                    SAR EDX,0x5
0041b519  8bc2                      MOV EAX,EDX
0041b51b  c1e81f                    SHR EAX,0x1f
0041b51e  03c2                      ADD EAX,EDX
0041b520  8bd0                      MOV EDX,EAX
0041b522  c1e204                    SHL EDX,0x4
0041b525  2bd0                      SUB EDX,EAX
0041b527  03d2                      ADD EDX,EDX
0041b529  03d2                      ADD EDX,EDX
0041b52b  2bca                      SUB ECX,EDX
0041b52d  51                        PUSH ECX
0041b52e  50                        PUSH EAX
0041b52f  68ec904400                PUSH s_/_%02d:%02d_004490ec  ; s_/_%02d:%02d_004490ec, str=" / %02d:%02d"
0041b534  68300e4500                PUSH DAT_00450e30  ; DAT_00450e30
0041b539  ffd7                      CALL EDI
0041b53b  83c410                    ADD ESP,0x10
0041b53e  eb39                      JMP LAB_0041b579
LAB_0041b540:
0041b540  b8c5b3a291                MOV EAX,0x91a2b3c5
0041b545  f7e9                      IMUL ECX
0041b547  03d1                      ADD EDX,ECX
0041b549  c1fa0b                    SAR EDX,0xb
0041b54c  8bf2                      MOV ESI,EDX
0041b54e  c1ee1f                    SHR ESI,0x1f
0041b551  03f2                      ADD ESI,EDX
0041b553  8bc6                      MOV EAX,ESI
0041b555  69c0100e0000              IMUL EAX,EAX,0xe10
0041b55b  2bc8                      SUB ECX,EAX
0041b55d  8bc1                      MOV EAX,ECX
0041b55f  99                        CDQ
0041b560  b93c000000                MOV ECX,0x3c
0041b565  f7f9                      IDIV ECX
0041b567  52                        PUSH EDX
0041b568  50                        PUSH EAX
0041b569  56                        PUSH ESI
0041b56a  68d8904400                PUSH s_/_%02d:%02d:%02d_004490d8  ; s_/_%02d:%02d:%02d_004490d8, str=" / %02d:%02d:%02d"
0041b56f  68300e4500                PUSH DAT_00450e30  ; DAT_00450e30
0041b574  ffd7                      CALL EDI
0041b576  83c414                    ADD ESP,0x14
LAB_0041b579:
0041b579  b8300e4500                MOV EAX,DAT_00450e30  ; DAT_00450e30
0041b57e  8bd0                      MOV EDX,EAX
LAB_0041b580:
0041b580  8a08                      MOV CL,byte ptr [EAX]  ; DAT_00450e30, DAT_00450e31
0041b582  83c001                    ADD EAX,0x1
0041b585  84c9                      TEST CL,CL
0041b587  75f7                      JNZ LAB_0041b580
0041b589  bf980e4500                MOV EDI,DAT_00450e98  ; DAT_00450e98
0041b58e  2bc2                      SUB EAX,EDX
0041b590  83c7ff                    ADD EDI,-0x1
LAB_0041b593:
0041b593  8a4f01                    MOV CL,byte ptr [EDI + 0x1]  ; DAT_00450e98, DAT_00450e99
0041b596  83c701                    ADD EDI,0x1
0041b599  84c9                      TEST CL,CL
0041b59b  75f6                      JNZ LAB_0041b593
0041b59d  8bc8                      MOV ECX,EAX
0041b59f  c1e902                    SHR ECX,0x2
0041b5a2  6a00                      PUSH 0x0
0041b5a4  8bf2                      MOV ESI,EDX
0041b5a6  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_00450e30, DAT_00450e98
0041b5a8  6a00                      PUSH 0x0
0041b5aa  6a04                      PUSH 0x4
0041b5ac  6a40                      PUSH 0x40
0041b5ae  68fe010000                PUSH 0x1fe
0041b5b3  8bc8                      MOV ECX,EAX
0041b5b5  83e103                    AND ECX,0x3
0041b5b8  6a05                      PUSH 0x5
0041b5ba  68980e4500                PUSH DAT_00450e98  ; DAT_00450e98
0041b5bf  f3a4                      MOVSB.REP ES:EDI,ESI  ; DAT_00450e30, DAT_00450e98
0041b5c1  e8aa840000                CALL FUN_00423a70  ; FUN_00423a70
0041b5c6  83c41c                    ADD ESP,0x1c
0041b5c9  5f                        POP EDI
0041b5ca  5e                        POP ESI
0041b5cb  5b                        POP EBX
0041b5cc  c20c00                    RET 0xc
