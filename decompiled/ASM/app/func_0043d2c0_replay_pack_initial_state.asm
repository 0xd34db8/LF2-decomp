; Function: replay_pack_initial_state (FUN_0043d2c0)
; Entry: 0x0043d2c0
; Size: 2155 bytes

FUN_0043d2c0:
0043d2c0  81ec98000000              SUB ESP,0x98
0043d2c6  56                        PUSH ESI
0043d2c7  68a8884500                PUSH DAT_004588a8  ; DAT_004588a8
0043d2cc  e8afffffff                CALL FUN_0043d280  ; FUN_0043d280
0043d2d1  68180e6300                PUSH Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]
0043d2d6  6a01                      PUSH 0x1
0043d2d8  ff15b0714400              CALL dword ptr [PTR_calloc_004471b0]  ; PTR_calloc_004471b0
0043d2de  8b0d300c4500              MOV ECX,dword ptr [DAT_00450c30]  ; DAT_00450c30
0043d2e4  a3a8884500                MOV [DAT_004588a8],EAX  ; DAT_004588a8
0043d2e9  c7058c0b450000000000      MOV dword ptr [DAT_00450b8c],0x0  ; DAT_00450b8c
0043d2f3  c705800b450001000000      MOV dword ptr [DAT_00450b80],0x1  ; DAT_00450b80
0043d2fd  8908                      MOV dword ptr [EAX],ECX
0043d2ff  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d305  a128844500                MOV EAX,[DAT_00458428]  ; DAT_00458428
0043d30a  894208                    MOV dword ptr [EDX + 0x8],EAX
0043d30d  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d313  8b152c844500              MOV EDX,dword ptr [DAT_0045842c]  ; DAT_0045842c
0043d319  89510c                    MOV dword ptr [ECX + 0xc],EDX
0043d31c  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043d321  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0043d327  8b9424ac000000            MOV EDX,dword ptr [ESP + Stack[0x4]]
0043d32e  894804                    MOV dword ptr [EAX + 0x4],ECX
0043d331  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043d336  83c40c                    ADD ESP,0xc
0043d339  899048010000              MOV dword ptr [EAX + 0x148],EDX
0043d33f  33f6                      XOR ESI,ESI
LAB_0043d341:
0043d341  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d347  8d8ec0fc4400              LEA ECX,[ESI + DAT_0044fcc0]  ; DAT_0044fcc0
0043d34d  8d94164c010000            LEA EDX,[ESI + EDX*0x1 + 0x14c]
LAB_0043d354:
0043d354  8a01                      MOV AL,byte ptr [ECX]  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
0043d356  8802                      MOV byte ptr [EDX],AL
0043d358  83c101                    ADD ECX,0x1
0043d35b  83c201                    ADD EDX,0x1
0043d35e  84c0                      TEST AL,AL
0043d360  75f2                      JNZ LAB_0043d354
0043d362  83c60b                    ADD ESI,0xb
0043d365  83fe58                    CMP ESI,0x58
0043d368  7cd7                      JL LAB_0043d341
0043d36a  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d370  b918fd4400                MOV ECX,DAT_0044fd18  ; DAT_0044fd18
0043d375  81c2c00b6300              ADD EDX,Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58240]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58240]
0043d37b  eb03                      JMP LAB_0043d380
LAB_0043d380:
0043d380  8a01                      MOV AL,byte ptr [ECX]  ; DAT_0044fd18, DAT_0044fd19
0043d382  8802                      MOV byte ptr [EDX],AL  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58240], Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58241]
0043d384  83c101                    ADD ECX,0x1
0043d387  83c201                    ADD EDX,0x1
0043d38a  84c0                      TEST AL,AL
0043d38c  75f2                      JNZ LAB_0043d380
0043d38e  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d394  b900f94400                MOV ECX,DAT_0044f900  ; DAT_0044f900
0043d399  81c2240c6300              ADD EDX,Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58340]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58340]
0043d39f  90                        NOP
LAB_0043d3a0:
0043d3a0  8a01                      MOV AL,byte ptr [ECX]  ; DAT_0044f900, DAT_0044f901
0043d3a2  8802                      MOV byte ptr [EDX],AL  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58340], Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58341]
0043d3a4  83c101                    ADD ECX,0x1
0043d3a7  83c201                    ADD EDX,0x1
0043d3aa  84c0                      TEST AL,AL
0043d3ac  75f2                      JNZ LAB_0043d3a0
0043d3ae  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d3b4  b990f84400                MOV ECX,DAT_0044f890  ; DAT_0044f890
0043d3b9  81c2b40d6300              ADD EDX,Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58740]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58740]
0043d3bf  90                        NOP
LAB_0043d3c0:
0043d3c0  8a01                      MOV AL,byte ptr [ECX]  ; DAT_0044f890, DAT_0044f891
0043d3c2  8802                      MOV byte ptr [EDX],AL  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58740], Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58741]
0043d3c4  83c101                    ADD ECX,0x1
0043d3c7  83c201                    ADD EDX,0x1
0043d3ca  84c0                      TEST AL,AL
0043d3cc  75f2                      JNZ LAB_0043d3c0
0043d3ce  53                        PUSH EBX
0043d3cf  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043d3d4  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043d3da  8988a4010000              MOV dword ptr [EAX + 0x1a4],ECX
0043d3e0  8b8c24ac000000            MOV ECX,dword ptr [ESP + Stack[0xc]]
0043d3e7  bb30020000                MOV EBX,0x230
0043d3ec  2bd9                      SUB EBX,ECX
0043d3ee  895c2478                  MOV dword ptr [ESP + local_28],EBX
0043d3f2  bb78020000                MOV EBX,0x278
0043d3f7  2bd9                      SUB EBX,ECX
0043d3f9  895c2458                  MOV dword ptr [ESP + local_48],EBX
0043d3fd  bbc0020000                MOV EBX,0x2c0
0043d402  2bd9                      SUB EBX,ECX
0043d404  895c2418                  MOV dword ptr [ESP + local_88],EBX
0043d408  bb08030000                MOV EBX,0x308
0043d40d  2bd9                      SUB EBX,ECX
0043d40f  899c2498000000            MOV dword ptr [ESP + local_8],EBX
0043d416  bb50030000                MOV EBX,0x350
0043d41b  2bd9                      SUB EBX,ECX
0043d41d  895c2420                  MOV dword ptr [ESP + local_80],EBX
0043d421  bb98030000                MOV EBX,0x398
0043d426  2bd9                      SUB EBX,ECX
0043d428  895c2460                  MOV dword ptr [ESP + local_40],EBX
0043d42c  bbe0030000                MOV EBX,0x3e0
0043d431  2bd9                      SUB EBX,ECX
0043d433  895c2428                  MOV dword ptr [ESP + local_78],EBX
0043d437  bb28040000                MOV EBX,0x428
0043d43c  2bd9                      SUB EBX,ECX
0043d43e  899c2480000000            MOV dword ptr [ESP + local_20],EBX
0043d445  bb70040000                MOV EBX,0x470
0043d44a  2bd9                      SUB EBX,ECX
0043d44c  895c2430                  MOV dword ptr [ESP + local_70],EBX
0043d450  bbb8040000                MOV EBX,0x4b8
0043d455  2bd9                      SUB EBX,ECX
0043d457  895c2468                  MOV dword ptr [ESP + local_38],EBX
0043d45b  bb00050000                MOV EBX,0x500
0043d460  2bd9                      SUB EBX,ECX
0043d462  895c2438                  MOV dword ptr [ESP + local_68],EBX
0043d466  bba4010000                MOV EBX,0x1a4
0043d46b  2bd9                      SUB EBX,ECX
0043d46d  899c2490000000            MOV dword ptr [ESP + local_10],EBX
0043d474  bbec010000                MOV EBX,0x1ec
0043d479  2bd9                      SUB EBX,ECX
0043d47b  895c2440                  MOV dword ptr [ESP + local_60],EBX
0043d47f  bb34020000                MOV EBX,0x234
0043d484  2bd9                      SUB EBX,ECX
0043d486  895c2470                  MOV dword ptr [ESP + local_30],EBX
0043d48a  bb7c020000                MOV EBX,0x27c
0043d48f  2bd9                      SUB EBX,ECX
0043d491  895c2448                  MOV dword ptr [ESP + local_58],EBX
0043d495  8b9424a8000000            MOV EDX,dword ptr [ESP + Stack[0x8]]
0043d49c  bbc4020000                MOV EBX,0x2c4
0043d4a1  2bd9                      SUB EBX,ECX
0043d4a3  899c2488000000            MOV dword ptr [ESP + local_18],EBX
0043d4aa  bb0c030000                MOV EBX,0x30c
0043d4af  2bd9                      SUB EBX,ECX
0043d4b1  895c2450                  MOV dword ptr [ESP + local_50],EBX
0043d4b5  bb54030000                MOV EBX,0x354
0043d4ba  2bd9                      SUB EBX,ECX
0043d4bc  895c240c                  MOV dword ptr [ESP + local_94],EBX
0043d4c0  bb9c030000                MOV EBX,0x39c
0043d4c5  2bd9                      SUB EBX,ECX
0043d4c7  895c2410                  MOV dword ptr [ESP + local_90],EBX
0043d4cb  bbe4030000                MOV EBX,0x3e4
0043d4d0  2bd9                      SUB EBX,ECX
0043d4d2  895c2414                  MOV dword ptr [ESP + local_8c],EBX
0043d4d6  bb2c040000                MOV EBX,0x42c
0043d4db  2bd9                      SUB EBX,ECX
0043d4dd  55                        PUSH EBP
0043d4de  57                        PUSH EDI
0043d4df  895c2424                  MOV dword ptr [ESP + local_84],EBX
0043d4e3  bea0010000                MOV ESI,0x1a0
0043d4e8  bfe8010000                MOV EDI,0x1e8
0043d4ed  bb74040000                MOV EBX,0x474
0043d4f2  83c201                    ADD EDX,0x1
0043d4f5  2bf1                      SUB ESI,ECX
0043d4f7  2bf9                      SUB EDI,ECX
0043d4f9  2bd9                      SUB EBX,ECX
0043d4fb  895c242c                  MOV dword ptr [ESP + local_7c],EBX
0043d4ff  8d4108                    LEA EAX,[ECX + 0x8]
0043d502  bbbc040000                MOV EBX,0x4bc
0043d507  2bd9                      SUB EBX,ECX
0043d509  895c2434                  MOV dword ptr [ESP + local_74],EBX
0043d50d  bb04050000                MOV EBX,0x504
0043d512  2bd9                      SUB EBX,ECX
0043d514  895c243c                  MOV dword ptr [ESP + local_6c],EBX
0043d518  bba8010000                MOV EBX,0x1a8
0043d51d  2bd9                      SUB EBX,ECX
0043d51f  895c2444                  MOV dword ptr [ESP + local_64],EBX
0043d523  bbf0010000                MOV EBX,0x1f0
0043d528  2bd9                      SUB EBX,ECX
0043d52a  895c244c                  MOV dword ptr [ESP + local_5c],EBX
0043d52e  bb38020000                MOV EBX,0x238
0043d533  2bd9                      SUB EBX,ECX
0043d535  895c2454                  MOV dword ptr [ESP + local_54],EBX
0043d539  bb80020000                MOV EBX,0x280
0043d53e  2bd9                      SUB EBX,ECX
0043d540  895c245c                  MOV dword ptr [ESP + local_4c],EBX
0043d544  bbc8020000                MOV EBX,0x2c8
0043d549  2bd9                      SUB EBX,ECX
0043d54b  895c2464                  MOV dword ptr [ESP + local_44],EBX
0043d54f  bb10030000                MOV EBX,0x310
0043d554  2bd9                      SUB EBX,ECX
0043d556  895c246c                  MOV dword ptr [ESP + local_3c],EBX
0043d55a  bb58030000                MOV EBX,0x358
0043d55f  2bd9                      SUB EBX,ECX
0043d561  895c2474                  MOV dword ptr [ESP + local_34],EBX
0043d565  bba0030000                MOV EBX,0x3a0
0043d56a  2bd9                      SUB EBX,ECX
0043d56c  895c247c                  MOV dword ptr [ESP + local_2c],EBX
0043d570  bbe8030000                MOV EBX,0x3e8
0043d575  2bd9                      SUB EBX,ECX
0043d577  899c2484000000            MOV dword ptr [ESP + local_24],EBX
0043d57e  bb30040000                MOV EBX,0x430
0043d583  2bd9                      SUB EBX,ECX
0043d585  899c248c000000            MOV dword ptr [ESP + local_1c],EBX
0043d58c  bb78040000                MOV EBX,0x478
0043d591  2bd9                      SUB EBX,ECX
0043d593  899c2494000000            MOV dword ptr [ESP + local_14],EBX
0043d59a  bbc0040000                MOV EBX,0x4c0
0043d59f  2bd9                      SUB EBX,ECX
0043d5a1  899c249c000000            MOV dword ptr [ESP + local_c],EBX
0043d5a8  bb08050000                MOV EBX,0x508
0043d5ad  2bd9                      SUB EBX,ECX
0043d5af  899c24a4000000            MOV dword ptr [ESP + local_4],EBX
0043d5b6  c744241006000000          MOV dword ptr [ESP + local_98],0x6
0043d5be  8bff                      MOV EDI,EDI
LAB_0043d5c0:
0043d5c0  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d5c3  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0043d5c9  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d5cf  8d1c30                    LEA EBX,[EAX + ESI*0x1]
0043d5d2  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d5d5  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d5d8  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0043d5de  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
0043d5e4  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d5ea  8d1c38                    LEA EBX,[EAX + EDI*0x1]
0043d5ed  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d5f0  0fbe4aff                  MOVSX ECX,byte ptr [EDX + -0x1]
0043d5f4  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d5fa  8b9c2480000000            MOV EBX,dword ptr [ESP + local_28]
0043d601  03d8                      ADD EBX,EAX
0043d603  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d606  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d609  8b4908                    MOV ECX,dword ptr [ECX + 0x8]
0043d60c  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d612  8b5c2460                  MOV EBX,dword ptr [ESP + local_48]
0043d616  03d8                      ADD EBX,EAX
0043d618  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d61b  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d61e  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0043d621  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d627  8b5c2420                  MOV EBX,dword ptr [ESP + local_88]
0043d62b  03d8                      ADD EBX,EAX
0043d62d  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d630  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d633  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
0043d636  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d63c  8b9c24a0000000            MOV EBX,dword ptr [ESP + local_8]
0043d643  03d8                      ADD EBX,EAX
0043d645  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d648  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d64b  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0043d64e  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d654  8b5c2428                  MOV EBX,dword ptr [ESP + local_80]
0043d658  03d8                      ADD EBX,EAX
0043d65a  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d65d  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d660  8b8908030000              MOV ECX,dword ptr [ECX + 0x308]
0043d666  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d66c  8b5c2468                  MOV EBX,dword ptr [ESP + local_40]
0043d670  03d8                      ADD EBX,EAX
0043d672  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d675  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d678  8b8954030000              MOV ECX,dword ptr [ECX + 0x354]
0043d67e  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d684  8b5c2430                  MOV EBX,dword ptr [ESP + local_78]
0043d688  03d8                      ADD EBX,EAX
0043d68a  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d68d  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d690  8b8904030000              MOV ECX,dword ptr [ECX + 0x304]
0043d696  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d69c  8b9c2488000000            MOV EBX,dword ptr [ESP + local_20]
0043d6a3  03d8                      ADD EBX,EAX
0043d6a5  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d6a8  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d6ab  8b893c030000              MOV ECX,dword ptr [ECX + 0x33c]
0043d6b1  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d6b7  8b5c2438                  MOV EBX,dword ptr [ESP + local_70]
0043d6bb  03d8                      ADD EBX,EAX
0043d6bd  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d6c0  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d6c3  8b8944030000              MOV ECX,dword ptr [ECX + 0x344]
0043d6c9  8b5c2470                  MOV EBX,dword ptr [ESP + local_38]
0043d6cd  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d6d3  03d8                      ADD EBX,EAX
0043d6d5  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d6d8  8b48f8                    MOV ECX,dword ptr [EAX + -0x8]
0043d6db  8b5c2440                  MOV EBX,dword ptr [ESP + local_68]
0043d6df  8b8940030000              MOV ECX,dword ptr [ECX + 0x340]
0043d6e5  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d6eb  03d8                      ADD EBX,EAX
0043d6ed  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d6f0  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d6f3  8b9c2498000000            MOV EBX,dword ptr [ESP + local_10]
0043d6fa  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0043d700  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d706  03d8                      ADD EBX,EAX
0043d708  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d70b  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d70e  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0043d714  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
0043d71a  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d720  8b5c2448                  MOV EBX,dword ptr [ESP + local_60]
0043d724  03d8                      ADD EBX,EAX
0043d726  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d729  0fbe0a                    MOVSX ECX,byte ptr [EDX]
0043d72c  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d732  8b5c2478                  MOV EBX,dword ptr [ESP + local_30]
0043d736  03d8                      ADD EBX,EAX
0043d738  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d73b  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d73e  8b4908                    MOV ECX,dword ptr [ECX + 0x8]
0043d741  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d747  8b5c2450                  MOV EBX,dword ptr [ESP + local_58]
0043d74b  03d8                      ADD EBX,EAX
0043d74d  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d750  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d753  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0043d756  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d75c  8b9c2490000000            MOV EBX,dword ptr [ESP + local_18]
0043d763  03d8                      ADD EBX,EAX
0043d765  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d768  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d76b  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
0043d76e  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d774  8b5c2458                  MOV EBX,dword ptr [ESP + local_50]
0043d778  03d8                      ADD EBX,EAX
0043d77a  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d77d  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d780  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0043d783  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d789  8b5c2414                  MOV EBX,dword ptr [ESP + local_94]
0043d78d  03d8                      ADD EBX,EAX
0043d78f  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d792  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d795  8b8908030000              MOV ECX,dword ptr [ECX + 0x308]
0043d79b  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d7a1  8b5c2418                  MOV EBX,dword ptr [ESP + local_90]
0043d7a5  03d8                      ADD EBX,EAX
0043d7a7  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d7aa  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d7ad  8b8954030000              MOV ECX,dword ptr [ECX + 0x354]
0043d7b3  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d7b9  8b5c241c                  MOV EBX,dword ptr [ESP + local_8c]
0043d7bd  03d8                      ADD EBX,EAX
0043d7bf  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d7c2  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d7c5  8b8904030000              MOV ECX,dword ptr [ECX + 0x304]
0043d7cb  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d7d1  8b5c2424                  MOV EBX,dword ptr [ESP + local_84]
0043d7d5  03d8                      ADD EBX,EAX
0043d7d7  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d7da  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d7dd  8b893c030000              MOV ECX,dword ptr [ECX + 0x33c]
0043d7e3  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d7e9  8b5c242c                  MOV EBX,dword ptr [ESP + local_7c]
0043d7ed  03d8                      ADD EBX,EAX
0043d7ef  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d7f2  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d7f5  8b8944030000              MOV ECX,dword ptr [ECX + 0x344]
0043d7fb  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d801  8b5c2434                  MOV EBX,dword ptr [ESP + local_74]
0043d805  03d8                      ADD EBX,EAX
0043d807  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d80a  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0043d80d  8b8940030000              MOV ECX,dword ptr [ECX + 0x340]
0043d813  8b5c243c                  MOV EBX,dword ptr [ESP + local_6c]
0043d817  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d81d  03d8                      ADD EBX,EAX
0043d81f  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d822  8b08                      MOV ECX,dword ptr [EAX]
0043d824  8b5c2444                  MOV EBX,dword ptr [ESP + local_64]
0043d828  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0043d82e  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d834  03d8                      ADD EBX,EAX
0043d836  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d839  8b08                      MOV ECX,dword ptr [EAX]
0043d83b  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0043d841  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
0043d847  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d84d  8b5c244c                  MOV EBX,dword ptr [ESP + local_5c]
0043d851  03d8                      ADD EBX,EAX
0043d853  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d856  0fbe4a01                  MOVSX ECX,byte ptr [EDX + 0x1]
0043d85a  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d860  8b5c2454                  MOV EBX,dword ptr [ESP + local_54]
0043d864  03d8                      ADD EBX,EAX
0043d866  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d869  8b08                      MOV ECX,dword ptr [EAX]
0043d86b  8b4908                    MOV ECX,dword ptr [ECX + 0x8]
0043d86e  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d874  8b5c245c                  MOV EBX,dword ptr [ESP + local_4c]
0043d878  03d8                      ADD EBX,EAX
0043d87a  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d87d  8b08                      MOV ECX,dword ptr [EAX]
0043d87f  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0043d882  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d888  8b5c2464                  MOV EBX,dword ptr [ESP + local_44]
0043d88c  03d8                      ADD EBX,EAX
0043d88e  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d891  8b08                      MOV ECX,dword ptr [EAX]
0043d893  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
0043d896  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d89c  8b5c246c                  MOV EBX,dword ptr [ESP + local_3c]
0043d8a0  03d8                      ADD EBX,EAX
0043d8a2  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d8a5  8b08                      MOV ECX,dword ptr [EAX]
0043d8a7  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0043d8aa  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d8b0  8b5c2474                  MOV EBX,dword ptr [ESP + local_34]
0043d8b4  03d8                      ADD EBX,EAX
0043d8b6  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d8b9  8b08                      MOV ECX,dword ptr [EAX]
0043d8bb  8b8908030000              MOV ECX,dword ptr [ECX + 0x308]
0043d8c1  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d8c7  8b5c247c                  MOV EBX,dword ptr [ESP + local_2c]
0043d8cb  03d8                      ADD EBX,EAX
0043d8cd  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d8d0  8b08                      MOV ECX,dword ptr [EAX]
0043d8d2  8b8954030000              MOV ECX,dword ptr [ECX + 0x354]
0043d8d8  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d8de  8b9c2484000000            MOV EBX,dword ptr [ESP + local_24]
0043d8e5  03d8                      ADD EBX,EAX
0043d8e7  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d8ea  8b08                      MOV ECX,dword ptr [EAX]
0043d8ec  8b8904030000              MOV ECX,dword ptr [ECX + 0x304]
0043d8f2  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d8f8  8b9c248c000000            MOV EBX,dword ptr [ESP + local_1c]
0043d8ff  03d8                      ADD EBX,EAX
0043d901  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d904  8b08                      MOV ECX,dword ptr [EAX]
0043d906  8b893c030000              MOV ECX,dword ptr [ECX + 0x33c]
0043d90c  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d912  8b9c2494000000            MOV EBX,dword ptr [ESP + local_14]
0043d919  03d8                      ADD EBX,EAX
0043d91b  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d91e  8b08                      MOV ECX,dword ptr [EAX]
0043d920  8b8944030000              MOV ECX,dword ptr [ECX + 0x344]
0043d926  8b9c249c000000            MOV EBX,dword ptr [ESP + local_c]
0043d92d  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d933  03d8                      ADD EBX,EAX
0043d935  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d938  8b08                      MOV ECX,dword ptr [EAX]
0043d93a  8b9c24a4000000            MOV EBX,dword ptr [ESP + local_4]
0043d941  8b8940030000              MOV ECX,dword ptr [ECX + 0x340]
0043d947  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d94d  03d8                      ADD EBX,EAX
0043d94f  83c203                    ADD EDX,0x3
0043d952  83c00c                    ADD EAX,0xc
0043d955  836c241001                SUB dword ptr [ESP + local_98],0x1
0043d95a  890c2b                    MOV dword ptr [EBX + EBP*0x1],ECX
0043d95d  0f855dfcffff              JNZ LAB_0043d5c0
0043d963  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d969  b9d0ee4400                MOV ECX,DAT_0044eed0  ; DAT_0044eed0
0043d96e  81c250050000              ADD EDX,0x550
LAB_0043d974:
0043d974  8a01                      MOV AL,byte ptr [ECX]  ; DAT_0044eed0, DAT_0044eed1
0043d976  8802                      MOV byte ptr [EDX],AL
0043d978  83c101                    ADD ECX,0x1
0043d97b  83c201                    ADD EDX,0x1
0043d97e  84c0                      TEST AL,AL
0043d980  75f2                      JNZ LAB_0043d974
0043d982  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d988  a120f64400                MOV EAX,[DAT_0044f620]  ; DAT_0044f620
0043d98d  898244070000              MOV dword ptr [EDX + 0x744],EAX
0043d993  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d999  8b153cd04400              MOV EDX,dword ptr [DAT_0044d03c]  ; DAT_0044d03c
0043d99f  899148070000              MOV dword ptr [ECX + 0x748],EDX
0043d9a5  b84c070000                MOV EAX,0x74c
0043d9aa  b9f8d54400                MOV ECX,DAT_0044d5f8  ; DAT_0044d5f8
0043d9af  ba50d64400                MOV EDX,DAT_0044d650  ; DAT_0044d650
0043d9b4  bea8d64400                MOV ESI,DAT_0044d6a8  ; DAT_0044d6a8
0043d9b9  bf00d74400                MOV EDI,DAT_0044d700  ; DAT_0044d700
0043d9be  2bc8                      SUB ECX,EAX
0043d9c0  2bd0                      SUB EDX,EAX
0043d9c2  2bf0                      SUB ESI,EAX
0043d9c4  2bf8                      SUB EDI,EAX
0043d9c6  eb08                      JMP LAB_0043d9d0
LAB_0043d9d0:
0043d9d0  8b1c01                    MOV EBX,dword ptr [ECX + EAX*0x1]  ; DAT_0044d5f8, DAT_0044d5fc
0043d9d3  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d9d9  891c28                    MOV dword ptr [EAX + EBP*0x1],EBX
0043d9dc  8b1c02                    MOV EBX,dword ptr [EDX + EAX*0x1]  ; DAT_0044d650, DAT_0044d654
0043d9df  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d9e5  895c2858                  MOV dword ptr [EAX + EBP*0x1 + 0x58],EBX
0043d9e9  8b1c06                    MOV EBX,dword ptr [ESI + EAX*0x1]  ; DAT_0044d6a8, DAT_0044d6ac
0043d9ec  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043d9f2  899c28b0000000            MOV dword ptr [EAX + EBP*0x1 + 0xb0],EBX
0043d9f9  8b1c07                    MOV EBX,dword ptr [EDI + EAX*0x1]  ; DAT_0044d700, DAT_0044d704
0043d9fc  8b2da8884500              MOV EBP,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043da02  899c2808010000            MOV dword ptr [EAX + EBP*0x1 + 0x108],EBX
0043da09  83c004                    ADD EAX,0x4
0043da0c  3da4070000                CMP EAX,0x7a4
0043da11  7cbd                      JL LAB_0043d9d0
0043da13  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043da18  8b0dcc0b4500              MOV ECX,dword ptr [DAT_00450bcc]  ; DAT_00450bcc
0043da1e  5f                        POP EDI
0043da1f  8988c4080000              MOV dword ptr [EAX + 0x8c4],ECX
0043da25  5d                        POP EBP
0043da26  33c9                      XOR ECX,ECX
0043da28  33c0                      XOR EAX,EAX
0043da2a  5b                        POP EBX
0043da2b  eb03                      JMP LAB_0043da30
LAB_0043da30:
0043da30  8a9090ff4400              MOV DL,byte ptr [EAX + DAT_0044ff90]  ; DAT_0044ff90, DAT_0044ff91
0043da36  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043da3c  889406c8080000            MOV byte ptr [ESI + EAX*0x1 + 0x8c8],DL
0043da43  83c001                    ADD EAX,0x1
0043da46  3db90b0000                CMP EAX,0xbb9
0043da4b  7ce3                      JL LAB_0043da30
0043da4d  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043da52  8b1524d34400              MOV EDX,dword ptr [DAT_0044d324]  ; DAT_0044d324
0043da58  899088140000              MOV dword ptr [EAX + 0x1488],EDX
0043da5e  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043da63  8b1528d34400              MOV EDX,dword ptr [DAT_0044d328]  ; DAT_0044d328
0043da69  89908c140000              MOV dword ptr [EAX + 0x148c],EDX
0043da6f  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043da74  8b152cd34400              MOV EDX,dword ptr [DAT_0044d32c]  ; DAT_0044d32c
0043da7a  899090140000              MOV dword ptr [EAX + 0x1490],EDX
0043da80  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043da85  8b1530d34400              MOV EDX,dword ptr [DAT_0044d330]  ; DAT_0044d330
0043da8b  899094140000              MOV dword ptr [EAX + 0x1494],EDX
0043da91  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043da96  8b1534d34400              MOV EDX,dword ptr [DAT_0044d334]  ; DAT_0044d334
0043da9c  899098140000              MOV dword ptr [EAX + 0x1498],EDX
0043daa2  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043daa7  8b1538d34400              MOV EDX,dword ptr [DAT_0044d338]  ; DAT_0044d338
0043daad  89909c140000              MOV dword ptr [EAX + 0x149c],EDX
0043dab3  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043dab8  8b153cd34400              MOV EDX,dword ptr [DAT_0044d33c]  ; DAT_0044d33c
0043dabe  8990a0140000              MOV dword ptr [EAX + 0x14a0],EDX
0043dac4  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043dac9  8b1540d34400              MOV EDX,dword ptr [DAT_0044d340]  ; DAT_0044d340
0043dacf  8990a4140000              MOV dword ptr [EAX + 0x14a4],EDX
0043dad5  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043dada  8b1544d34400              MOV EDX,dword ptr [DAT_0044d344]  ; DAT_0044d344
0043dae0  8990a8140000              MOV dword ptr [EAX + 0x14a8],EDX
0043dae6  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043daeb  8b1548d34400              MOV EDX,dword ptr [DAT_0044d348]  ; DAT_0044d348
0043daf1  8990ac140000              MOV dword ptr [EAX + 0x14ac],EDX
0043daf7  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043dafc  8b154cd34400              MOV EDX,dword ptr [DAT_0044d34c]  ; DAT_0044d34c
0043db02  8990b0140000              MOV dword ptr [EAX + 0x14b0],EDX
0043db08  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043db0d  8b15900b4500              MOV EDX,dword ptr [DAT_00450b90]  ; DAT_00450b90
0043db13  8990b4140000              MOV dword ptr [EAX + 0x14b4],EDX
0043db19  890d340c4500              MOV dword ptr [DAT_00450c34],ECX  ; DAT_00450c34
0043db1f  890dd00b4500              MOV dword ptr [DAT_00450bd0],ECX  ; DAT_00450bd0
0043db25  890dd40b4500              MOV dword ptr [DAT_00450bd4],ECX  ; DAT_00450bd4
0043db2b  890dd80b4500              MOV dword ptr [DAT_00450bd8],ECX  ; DAT_00450bd8
0043db31  5e                        POP ESI
0043db32  81c498000000              ADD ESP,0x98
0043db38  c3                        RET
