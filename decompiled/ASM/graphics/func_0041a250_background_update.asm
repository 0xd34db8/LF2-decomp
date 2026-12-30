; Function: background_update (FUN_0041a250)
; Entry: 0x0041a250
; Size: 828 bytes

FUN_0041a250:
0041a250  83ec14                    SUB ESP,0x14
0041a253  53                        PUSH EBX
0041a254  57                        PUSH EDI
0041a255  8b3d24d04400              MOV EDI,dword ptr [DAT_0044d024]  ; DAT_0044d024
0041a25b  83ff63                    CMP EDI,0x63
0041a25e  8bd9                      MOV EBX,ECX
0041a260  7512                      JNZ LAB_0041a274
0041a262  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0041a266  50                        PUSH EAX
0041a267  e8e4fdffff                CALL FUN_0041a050  ; FUN_0041a050
0041a26c  5f                        POP EDI
0041a26d  5b                        POP EBX
0041a26e  83c414                    ADD ESP,0x14
0041a271  c20400                    RET 0x4
LAB_0041a274:
0041a274  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a27a  8bd7                      MOV EDX,EDI
0041a27c  69d290090000              IMUL EDX,EDX,0x990
0041a282  56                        PUSH ESI
0041a283  33f6                      XOR ESI,ESI
0041a285  39b411cc5dd404            CMP dword ptr [ECX + EDX*0x1 + 0x4d45dcc],ESI
0041a28c  89542410                  MOV dword ptr [ESP + local_10],EDX
0041a290  0f8ef4020000              JLE LAB_0041a58a
0041a296  69ff64020000              IMUL EDI,EDI,0x264
0041a29c  8d04bd0463d404            LEA EAX,[EDI*0x4 + 0x4d46304]
0041a2a3  55                        PUSH EBP
0041a2a4  89442410                  MOV dword ptr [ESP + local_14],EAX
0041a2a8  eb06                      JMP LAB_0041a2b0
LAB_0041a2b0:
0041a2b0  8b442410                  MOV EAX,dword ptr [ESP + local_14]
0041a2b4  8b840848030000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x348]
0041a2bb  85c0                      TEST EAX,EAX
0041a2bd  0f8530020000              JNZ LAB_0041a4f3
0041a2c3  8d0437                    LEA EAX,[EDI + ESI*0x1]
0041a2c6  8d0485f463d404            LEA EAX,[EAX*0x4 + 0x4d463f4]
0041a2cd  833c0800                  CMP dword ptr [EAX + ECX*0x1],0x0
0041a2d1  8944241c                  MOV dword ptr [ESP + local_8],EAX
0041a2d5  0f85f8000000              JNZ LAB_0041a3d3
0041a2db  33c0                      XOR EAX,EAX
0041a2dd  81bc11b05dd4041a030000    CMP dword ptr [ECX + EDX*0x1 + 0x4d45db0],0x31a
0041a2e8  8944241c                  MOV dword ptr [ESP + local_8],EAX
0041a2ec  7e36                      JLE LAB_0041a324
0041a2ee  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041a2f4  8b6c2414                  MOV EBP,dword ptr [ESP + local_10]
0041a2f8  8bac2ab05dd404            MOV EBP,dword ptr [EDX + EBP*0x1 + 0x4d45db0]
0041a2ff  8d0437                    LEA EAX,[EDI + ESI*0x1]
0041a302  8b84821462d404            MOV EAX,dword ptr [EDX + EAX*0x4 + 0x4d46214]
0041a309  2d1a030000                SUB EAX,0x31a
0041a30e  0faf05c40b4500            IMUL EAX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a315  99                        CDQ
0041a316  81ed1a030000              SUB EBP,0x31a
0041a31c  f7fd                      IDIV EBP
0041a31e  f7d8                      NEG EAX
0041a320  8944241c                  MOV dword ptr [ESP + local_8],EAX
LAB_0041a324:
0041a324  8d2c37                    LEA EBP,[EDI + ESI*0x1]
0041a327  83bca95c65d40400          CMP dword ptr [ECX + EBP*0x4 + 0x4d4655c],0x0
0041a32f  8d2cad5c65d404            LEA EBP,[EBP*0x4 + 0x4d4655c]
0041a336  7e55                      JLE LAB_0041a38d
0041a338  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a33e  8d0437                    LEA EAX,[EDI + ESI*0x1]
0041a341  8d0485d465d404            LEA EAX,[EAX*0x4 + 0x4d465d4]
0041a348  89442418                  MOV dword ptr [ESP + local_c],EAX
0041a34c  8b0401                    MOV EAX,dword ptr [ECX + EAX*0x1]
0041a34f  83c001                    ADD EAX,0x1
0041a352  99                        CDQ
0041a353  f73c29                    IDIV dword ptr [ECX + EBP*0x1]
0041a356  8b6c2418                  MOV EBP,dword ptr [ESP + local_c]
0041a35a  891429                    MOV dword ptr [ECX + EBP*0x1],EDX
0041a35d  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041a363  8b1428                    MOV EDX,dword ptr [EAX + EBP*0x1]
0041a366  8d0c37                    LEA ECX,[EDI + ESI*0x1]
0041a369  3b94886c64d404            CMP EDX,dword ptr [EAX + ECX*0x4 + 0x4d4646c]
0041a370  0f8cf4010000              JL LAB_0041a56a
0041a376  8b1428                    MOV EDX,dword ptr [EAX + EBP*0x1]
0041a379  8d0c37                    LEA ECX,[EDI + ESI*0x1]
0041a37c  3b9488e464d404            CMP EDX,dword ptr [EAX + ECX*0x4 + 0x4d464e4]
0041a383  0f8fe1010000              JG LAB_0041a56a
0041a389  8b44241c                  MOV EAX,dword ptr [ESP + local_8]
LAB_0041a38d:
0041a38d  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a393  8b542428                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0041a397  52                        PUSH EDX
0041a398  6a00                      PUSH 0x0
0041a39a  8d1437                    LEA EDX,[EDI + ESI*0x1]
0041a39d  8b94919c61d404            MOV EDX,dword ptr [ECX + EDX*0x4 + 0x4d4619c]
0041a3a4  52                        PUSH EDX
0041a3a5  6aff                      PUSH -0x1
0041a3a7  8d9437c1183501            LEA EDX,[EDI + ESI*0x1 + 0x13518c1]
0041a3ae  8b1491                    MOV EDX,dword ptr [ECX + EDX*0x4]
0041a3b1  52                        PUSH EDX
0041a3b2  8d1437                    LEA EDX,[EDI + ESI*0x1]
0041a3b5  8b94918c62d404            MOV EDX,dword ptr [ECX + EDX*0x4 + 0x4d4628c]
0041a3bc  03d0                      ADD EDX,EAX
0041a3be  8d0437                    LEA EAX,[EDI + ESI*0x1]
0041a3c1  8b8c81c466d404            MOV ECX,dword ptr [ECX + EAX*0x4 + 0x4d466c4]
0041a3c8  52                        PUSH EDX
0041a3c9  e8424c0200                CALL FUN_0043f010  ; FUN_0043f010
0041a3ce  e997010000                JMP LAB_0041a56a
LAB_0041a3d3:
0041a3d3  8d2c37                    LEA EBP,[EDI + ESI*0x1]
0041a3d6  83bca95c65d40400          CMP dword ptr [ECX + EBP*0x4 + 0x4d4655c],0x0
0041a3de  8d2cad5c65d404            LEA EBP,[EBP*0x4 + 0x4d4655c]
0041a3e5  7e59                      JLE LAB_0041a440
0041a3e7  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a3ed  8d0437                    LEA EAX,[EDI + ESI*0x1]
0041a3f0  8d0485d465d404            LEA EAX,[EAX*0x4 + 0x4d465d4]
0041a3f7  89442418                  MOV dword ptr [ESP + local_c],EAX
0041a3fb  8b0401                    MOV EAX,dword ptr [ECX + EAX*0x1]
0041a3fe  83c001                    ADD EAX,0x1
0041a401  99                        CDQ
0041a402  f73c29                    IDIV dword ptr [ECX + EBP*0x1]
0041a405  8b6c2418                  MOV EBP,dword ptr [ESP + local_c]
0041a409  891429                    MOV dword ptr [ECX + EBP*0x1],EDX
0041a40c  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041a412  8b1428                    MOV EDX,dword ptr [EAX + EBP*0x1]
0041a415  8d0c37                    LEA ECX,[EDI + ESI*0x1]
0041a418  3b94886c64d404            CMP EDX,dword ptr [EAX + ECX*0x4 + 0x4d4646c]
0041a41f  0f8c45010000              JL LAB_0041a56a
0041a425  8b1428                    MOV EDX,dword ptr [EAX + EBP*0x1]
0041a428  8d0c37                    LEA ECX,[EDI + ESI*0x1]
0041a42b  3b9488e464d404            CMP EDX,dword ptr [EAX + ECX*0x4 + 0x4d464e4]
0041a432  0f8f32010000              JG LAB_0041a56a
0041a438  8b44241c                  MOV EAX,dword ptr [ESP + local_8]
0041a43c  8b542414                  MOV EDX,dword ptr [ESP + local_10]
LAB_0041a440:
0041a440  8babd4070000              MOV EBP,dword ptr [EBX + 0x7d4]
0041a446  8b0428                    MOV EAX,dword ptr [EAX + EBP*0x1]
0041a449  8b8c2ab05dd404            MOV ECX,dword ptr [EDX + EBP*0x1 + 0x4d45db0]
0041a450  89442420                  MOV dword ptr [ESP + local_4],EAX
0041a454  8d0437                    LEA EAX,[EDI + ESI*0x1]
0041a457  8d04851462d404            LEA EAX,[EAX*0x4 + 0x4d46214]
0041a45e  8944241c                  MOV dword ptr [ESP + local_8],EAX
0041a462  8b0428                    MOV EAX,dword ptr [EAX + EBP*0x1]
0041a465  2d1a030000                SUB EAX,0x31a
0041a46a  0faf05c40b4500            IMUL EAX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a471  81e91a030000              SUB ECX,0x31a
0041a477  99                        CDQ
0041a478  f7f9                      IDIV ECX
0041a47a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a480  8d1437                    LEA EDX,[EDI + ESI*0x1]
0041a483  8bac958c62d404            MOV EBP,dword ptr [EBP + EDX*0x4 + 0x4d4628c]
0041a48a  8b54241c                  MOV EDX,dword ptr [ESP + local_8]
0041a48e  f7d8                      NEG EAX
0041a490  3b2c0a                    CMP EBP,dword ptr [EDX + ECX*0x1]
0041a493  89442418                  MOV dword ptr [ESP + local_c],EAX
0041a497  0f8dcd000000              JGE LAB_0041a56a
0041a49d  eb05                      JMP LAB_0041a4a4
LAB_0041a4a0:
0041a4a0  8b442418                  MOV EAX,dword ptr [ESP + local_c]
LAB_0041a4a4:
0041a4a4  8b542428                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0041a4a8  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a4ae  52                        PUSH EDX
0041a4af  8b542414                  MOV EDX,dword ptr [ESP + local_14]
0041a4b3  8b940a98feffff            MOV EDX,dword ptr [EDX + ECX*0x1 + 0xfffffe98]
0041a4ba  6a00                      PUSH 0x0
0041a4bc  52                        PUSH EDX
0041a4bd  8b54241c                  MOV EDX,dword ptr [ESP + local_14]
0041a4c1  8b140a                    MOV EDX,dword ptr [EDX + ECX*0x1]
0041a4c4  6aff                      PUSH -0x1
0041a4c6  52                        PUSH EDX
0041a4c7  8b542424                  MOV EDX,dword ptr [ESP + local_14]
0041a4cb  8b8c0ac0030000            MOV ECX,dword ptr [EDX + ECX*0x1 + 0x3c0]
0041a4d2  03c5                      ADD EAX,EBP
0041a4d4  50                        PUSH EAX
0041a4d5  e8364b0200                CALL FUN_0043f010  ; FUN_0043f010
0041a4da  036c2420                  ADD EBP,dword ptr [ESP + local_4]
0041a4de  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041a4e4  8b4c2410                  MOV ECX,dword ptr [ESP + local_14]
0041a4e8  3bac0110ffffff            CMP EBP,dword ptr [ECX + EAX*0x1 + 0xffffff10]
0041a4ef  7caf                      JL LAB_0041a4a0
0041a4f1  eb77                      JMP LAB_0041a56a
LAB_0041a4f3:
0041a4f3  8bc8                      MOV ECX,EAX
0041a4f5  81f917531700              CMP ECX,0x175317
0041a4fb  7507                      JNZ LAB_0041a504
0041a4fd  b9104f1000                MOV ECX,0x104f10
0041a502  eb2b                      JMP LAB_0041a52f
LAB_0041a504:
0041a504  81f947535700              CMP ECX,Rsrc_Bitmap_MENU_BACK5_404.ImageData[2691]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[2691]
0041a50a  7507                      JNZ LAB_0041a513
0041a50c  b94b4e5a00                MOV ECX,Rsrc_Bitmap_MENU_BACK7_404.ImageData[4683]  ; Rsrc_Bitmap_MENU_BACK7_404.ImageData[4683]
0041a511  eb1c                      JMP LAB_0041a52f
LAB_0041a513:
0041a513  81f957779700              CMP ECX,0x977757
0041a519  7507                      JNZ LAB_0041a522
0041a51b  b95a6e9a00                MOV ECX,0x9a6e5a
0041a520  eb0d                      JMP LAB_0041a52f
LAB_0041a522:
0041a522  81f91f3f4700              CMP ECX,Rsrc_Bitmap_CS2_404.ImageData[459]  ; Rsrc_Bitmap_CS2_404.ImageData[459]
0041a528  7505                      JNZ LAB_0041a52f
0041a52a  b918384200                MOV ECX,0x423818
LAB_0041a52f:
0041a52f  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041a535  51                        PUSH ECX  ; Rsrc_Bitmap_MENU_BACK7_404.ImageData[4683]
0041a536  8d1437                    LEA EDX,[EDI + ESI*0x1]
0041a539  8b8c907c63d404            MOV ECX,dword ptr [EAX + EDX*0x4 + 0x4d4637c]
0041a540  51                        PUSH ECX
0041a541  8d1437                    LEA EDX,[EDI + ESI*0x1]
0041a544  8b8c901462d404            MOV ECX,dword ptr [EAX + EDX*0x4 + 0x4d46214]
0041a54b  51                        PUSH ECX
0041a54c  8d9437c1183501            LEA EDX,[EDI + ESI*0x1 + 0x13518c1]
0041a553  8b0c90                    MOV ECX,dword ptr [EAX + EDX*0x4]
0041a556  8d1437                    LEA EDX,[EDI + ESI*0x1]
0041a559  8b84908c62d404            MOV EAX,dword ptr [EAX + EDX*0x4 + 0x4d4628c]
0041a560  51                        PUSH ECX
0041a561  50                        PUSH EAX
0041a562  e8f9abffff                CALL FUN_00415160  ; FUN_00415160
0041a567  83c414                    ADD ESP,0x14
LAB_0041a56a:
0041a56a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a570  8b542414                  MOV EDX,dword ptr [ESP + local_10]
0041a574  8344241004                ADD dword ptr [ESP + local_14],0x4
0041a579  83c601                    ADD ESI,0x1
0041a57c  3bb411cc5dd404            CMP ESI,dword ptr [ECX + EDX*0x1 + 0x4d45dcc]
0041a583  0f8c27fdffff              JL LAB_0041a2b0
0041a589  5d                        POP EBP
LAB_0041a58a:
0041a58a  5e                        POP ESI
0041a58b  5f                        POP EDI
0041a58c  5b                        POP EBX
0041a58d  83c414                    ADD ESP,0x14
0041a590  c20400                    RET 0x4
