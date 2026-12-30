; Function: load_ui_surfaces (FUN_0043c780)
; Entry: 0x0043c780
; Size: 1236 bytes

FUN_0043c780:
0043c780  81ec60040000              SUB ESP,0x460
0043c786  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043c78b  33c4                      XOR EAX,ESP
0043c78d  8984245c040000            MOV dword ptr [ESP + local_4],EAX
0043c794  a184d74400                MOV EAX,[DAT_0044d784]  ; DAT_0044d784
0043c799  53                        PUSH EBX
0043c79a  56                        PUSH ESI
0043c79b  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043c7a1  50                        PUSH EAX
0043c7a2  6804a04400                PUSH s_data\ad%d.txt_0044a004  ; s_data\ad%d.txt_0044a004, str="data\\ad%d.txt"
0043c7a7  68683c4500                PUSH DAT_00453c68  ; DAT_00453c68
0043c7ac  ffd6                      CALL ESI
0043c7ae  8b0d84d74400              MOV ECX,dword ptr [DAT_0044d784]  ; DAT_0044d784
0043c7b4  51                        PUSH ECX
0043c7b5  68509f4400                PUSH s_sprite\sys\ad%d.bmp_00449f50  ; s_sprite\sys\ad%d.bmp_00449f50, str="sprite\\sys\\ad%d.bmp"
0043c7ba  68403d4500                PUSH DAT_00453d40  ; DAT_00453d40
0043c7bf  ffd6                      CALL ESI
0043c7c1  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0043c7c6  33db                      XOR EBX,EBX
0043c7c8  68683c4500                PUSH DAT_00453c68  ; DAT_00453c68
0043c7cd  895c242c                  MOV dword ptr [ESP + local_45c],EBX
0043c7d1  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0043c7d7  83c420                    ADD ESP,0x20
0043c7da  3bc3                      CMP EAX,EBX
0043c7dc  89442410                  MOV dword ptr [ESP + local_458],EAX
0043c7e0  0f8446040000              JZ LAB_0043cc2c
0043c7e6  50                        PUSH EAX
0043c7e7  8d942474020000            LEA EDX,[ESP + 0x274]
0043c7ee  68f4010000                PUSH 0x1f4
0043c7f3  52                        PUSH EDX
0043c7f4  ff159c714400              CALL dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
0043c7fa  6878d74400                PUSH DAT_0044d778  ; DAT_0044d778
0043c7ff  8d842480020000            LEA EAX,[ESP + 0x280]
0043c806  687c964400                PUSH DAT_0044967c  ; DAT_0044967c, str="%d "
0043c80b  be9dffffff                MOV ESI,0xffffff9d
0043c810  50                        PUSH EAX
0043c811  893578d74400              MOV dword ptr [DAT_0044d778],ESI  ; DAT_0044d778
0043c817  ff1558714400              CALL dword ptr [PTR_sscanf_00447158]  ; PTR_sscanf_00447158
0043c81d  83c418                    ADD ESP,0x18
0043c820  393578d74400              CMP dword ptr [DAT_0044d778],ESI  ; DAT_0044d778
0043c826  751b                      JNZ LAB_0043c843
0043c828  8b442410                  MOV EAX,dword ptr [ESP + local_458]
0043c82c  50                        PUSH EAX
0043c82d  c744241001000000          MOV dword ptr [ESP + local_45c],0x1
0043c835  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0043c83b  83c404                    ADD ESP,0x4
0043c83e  e9f1030000                JMP LAB_0043cc34
LAB_0043c843:
0043c843  55                        PUSH EBP
0043c844  c744240c184a4500          MOV dword ptr [ESP + local_460],DAT_00454a18  ; DAT_00454a18
0043c84c  57                        PUSH EDI
0043c84d  8d4900                    LEA ECX,[ECX]
LAB_0043c850:
0043c850  8b542418                  MOV EDX,dword ptr [ESP + local_458]
0043c854  8b4c2410                  MOV ECX,dword ptr [ESP + local_460]
0043c858  52                        PUSH EDX
0043c859  8d842488000000            LEA EAX,[ESP + 0x88]
0043c860  68f4010000                PUSH 0x1f4
0043c865  8d349de03c4500            LEA ESI,[EBX*0x4 + DAT_00453ce0]  ; DAT_00453ce0
0043c86c  8d3c9d703f4500            LEA EDI,[EBX*0x4 + DAT_00453f70]  ; DAT_00453f70
0043c873  8d2c9db8834500            LEA EBP,[EBX*0x4 + DAT_004583b8]  ; DAT_004583b8
0043c87a  50                        PUSH EAX
0043c87b  c7069dffffff              MOV dword ptr [ESI],0xffffff9d  ; DAT_00453ce0, DAT_00453ce4
0043c881  c7079dffffff              MOV dword ptr [EDI],0xffffff9d  ; DAT_00453f70, DAT_00453f74
0043c887  c7049d083c45009dffffff    MOV dword ptr [EBX*0x4 + DAT_00453c08],0xffffff9d  ; DAT_00453c08, DAT_00453c0c
0043c892  c745009dffffff            MOV dword ptr [EBP],0xffffff9d  ; DAT_004583b8, DAT_004583bc
0043c899  66c7012d00                MOV word ptr [ECX],0x2d  ; DAT_00454a18
0043c89e  ff159c714400              CALL dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
0043c8a4  8b54241c                  MOV EDX,dword ptr [ESP + local_460]
0043c8a8  8d4c2428                  LEA ECX,[ESP + 0x28]
0043c8ac  51                        PUSH ECX
0043c8ad  52                        PUSH EDX
0043c8ae  56                        PUSH ESI  ; DAT_00453ce0
0043c8af  57                        PUSH EDI  ; DAT_00453f70
0043c8b0  8d049d083c4500            LEA EAX,[EBX*0x4 + DAT_00453c08]  ; DAT_00453c08
0043c8b7  50                        PUSH EAX  ; DAT_00453c08
0043c8b8  55                        PUSH EBP  ; DAT_004583b8
0043c8b9  8d442474                  LEA EAX,[ESP + 0x74]
0043c8bd  50                        PUSH EAX
0043c8be  8d8c24ac000000            LEA ECX,[ESP + 0xac]
0043c8c5  68d0a04400                PUSH s_%s_%d_%d_%d_%d_%s_%s_0044a0d0  ; s_%s_%d_%d_%d_%d_%s_%s_0044a0d0, str="%s %d %d %d %d %s %s"
0043c8ca  51                        PUSH ECX
0043c8cb  ff1558714400              CALL dword ptr [PTR_sscanf_00447158]  ; PTR_sscanf_00447158
0043c8d1  83c430                    ADD ESP,0x30
0043c8d4  bfcca04400                MOV EDI,DAT_0044a0cc  ; DAT_0044a0cc, str="ba"
0043c8d9  8d742450                  LEA ESI,[ESP + 0x50]
0043c8dd  b903000000                MOV ECX,0x3
0043c8e2  33d2                      XOR EDX,EDX
0043c8e4  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a0cc, str="ba", DAT_0044a0cd
0043c8e6  0f85b2020000              JNZ LAB_0043cb9e
0043c8ec  bfc8a04400                MOV EDI,DAT_0044a0c8  ; DAT_0044a0c8, str="bae"
0043c8f1  8d74241c                  LEA ESI,[ESP + 0x1c]
0043c8f5  b904000000                MOV ECX,0x4
0043c8fa  33c0                      XOR EAX,EAX
0043c8fc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a0c8, str="bae", DAT_0044a0c9, str="ae"
0043c8fe  0f859a020000              JNZ LAB_0043cb9e
0043c904  8b4c2410                  MOV ECX,dword ptr [ESP + local_460]
0043c908  8a01                      MOV AL,byte ptr [ECX]
0043c90a  3c3f                      CMP AL,0x3f
0043c90c  740c                      JZ LAB_0043c91a
0043c90e  3c68                      CMP AL,0x68
0043c910  7408                      JZ LAB_0043c91a
0043c912  3c48                      CMP AL,0x48
0043c914  0f8584020000              JNZ LAB_0043cb9e
LAB_0043c91a:
0043c91a  b89dffffff                MOV EAX,0xffffff9d
0043c91f  394500                    CMP dword ptr [EBP],EAX  ; DAT_004583b8
0043c922  0f8476020000              JZ LAB_0043cb9e
0043c928  39049d083c4500            CMP dword ptr [EBX*0x4 + DAT_00453c08],EAX  ; DAT_00453c08
0043c92f  0f8469020000              JZ LAB_0043cb9e
0043c935  39049d703f4500            CMP dword ptr [EBX*0x4 + DAT_00453f70],EAX  ; DAT_00453f70
0043c93c  0f845c020000              JZ LAB_0043cb9e
0043c942  39049de03c4500            CMP dword ptr [EBX*0x4 + DAT_00453ce0],EAX  ; DAT_00453ce0
0043c949  0f844f020000              JZ LAB_0043cb9e
0043c94f  83c164                    ADD ECX,0x64
0043c952  83c301                    ADD EBX,0x1
0043c955  81f978534500              CMP ECX,DAT_00455378  ; DAT_00455378
0043c95b  894c2410                  MOV dword ptr [ESP + local_460],ECX
0043c95f  0f8cebfeffff              JL LAB_0043c850
0043c965  33db                      XOR EBX,EBX
0043c967  c7442410f8464500          MOV dword ptr [ESP + local_460],DAT_004546f8  ; DAT_004546f8
0043c96f  90                        NOP
LAB_0043c970:
0043c970  8b542418                  MOV EDX,dword ptr [ESP + local_458]
0043c974  8b4c2410                  MOV ECX,dword ptr [ESP + local_460]
0043c978  52                        PUSH EDX
0043c979  8d842488000000            LEA EAX,[ESP + 0x88]
0043c980  68f4010000                PUSH 0x1f4
0043c985  8d349d503f4500            LEA ESI,[EBX*0x4 + DAT_00453f50]  ; DAT_00453f50
0043c98c  8d3c9dd0464500            LEA EDI,[EBX*0x4 + DAT_004546d0]  ; DAT_004546d0
0043c993  8d2c9d28294500            LEA EBP,[EBX*0x4 + DAT_00452928]  ; DAT_00452928
0043c99a  50                        PUSH EAX
0043c99b  c7069dffffff              MOV dword ptr [ESI],0xffffff9d  ; DAT_00453f50, DAT_00453f54
0043c9a1  c7079dffffff              MOV dword ptr [EDI],0xffffff9d  ; DAT_004546d0, DAT_004546d4
0043c9a7  c745009dffffff            MOV dword ptr [EBP],0xffffff9d  ; DAT_00452928, DAT_0045292c
0043c9ae  66c7012d00                MOV word ptr [ECX],0x2d  ; DAT_004546f8
0043c9b3  ff159c714400              CALL dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
0043c9b9  8b54241c                  MOV EDX,dword ptr [ESP + local_460]
0043c9bd  8d4c245c                  LEA ECX,[ESP + 0x5c]
0043c9c1  51                        PUSH ECX
0043c9c2  52                        PUSH EDX
0043c9c3  56                        PUSH ESI  ; DAT_00453f50
0043c9c4  57                        PUSH EDI  ; DAT_004546d0
0043c9c5  55                        PUSH EBP  ; DAT_00452928
0043c9c6  8d44243c                  LEA EAX,[ESP + 0x3c]
0043c9ca  50                        PUSH EAX
0043c9cb  8d8c24a8000000            LEA ECX,[ESP + 0xa8]
0043c9d2  68b4a04400                PUSH s_%s_%d_%d_%d_%s_%s_0044a0b4  ; s_%s_%d_%d_%d_%s_%s_0044a0b4, str="%s %d %d %d %s %s"
0043c9d7  51                        PUSH ECX
0043c9d8  ff1558714400              CALL dword ptr [PTR_sscanf_00447158]  ; PTR_sscanf_00447158
0043c9de  83c42c                    ADD ESP,0x2c
0043c9e1  bfb0a04400                MOV EDI,DAT_0044a0b0  ; DAT_0044a0b0, str="ta"
0043c9e6  8d74241c                  LEA ESI,[ESP + 0x1c]
0043c9ea  b903000000                MOV ECX,0x3
0043c9ef  33d2                      XOR EDX,EDX
0043c9f1  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a0b0, str="ta", DAT_0044a0b1
0043c9f3  0f85b2010000              JNZ LAB_0043cbab
0043c9f9  bfaca04400                MOV EDI,DAT_0044a0ac  ; DAT_0044a0ac, str="tae"
0043c9fe  8d742450                  LEA ESI,[ESP + 0x50]
0043ca02  b904000000                MOV ECX,0x4
0043ca07  33c0                      XOR EAX,EAX
0043ca09  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a0ac, str="tae", DAT_0044a0ad, str="ae"
0043ca0b  0f859a010000              JNZ LAB_0043cbab
0043ca11  8b4c2410                  MOV ECX,dword ptr [ESP + local_460]
0043ca15  8a01                      MOV AL,byte ptr [ECX]
0043ca17  3c3f                      CMP AL,0x3f
0043ca19  740c                      JZ LAB_0043ca27
0043ca1b  3c68                      CMP AL,0x68
0043ca1d  7408                      JZ LAB_0043ca27
0043ca1f  3c48                      CMP AL,0x48
0043ca21  0f8584010000              JNZ LAB_0043cbab
LAB_0043ca27:
0043ca27  b89dffffff                MOV EAX,0xffffff9d
0043ca2c  394500                    CMP dword ptr [EBP],EAX  ; DAT_00452928
0043ca2f  0f8476010000              JZ LAB_0043cbab
0043ca35  39049dd0464500            CMP dword ptr [EBX*0x4 + DAT_004546d0],EAX  ; DAT_004546d0
0043ca3c  0f8469010000              JZ LAB_0043cbab
0043ca42  39049d503f4500            CMP dword ptr [EBX*0x4 + DAT_00453f50],EAX  ; DAT_00453f50
0043ca49  0f845c010000              JZ LAB_0043cbab
0043ca4f  83c164                    ADD ECX,0x64
0043ca52  83c301                    ADD EBX,0x1
0043ca55  81f9184a4500              CMP ECX,DAT_00454a18  ; DAT_00454a18
0043ca5b  894c2410                  MOV dword ptr [ESP + local_460],ECX
0043ca5f  0f8c0bffffff              JL LAB_0043c970
0043ca65  8b4c2418                  MOV ECX,dword ptr [ESP + local_458]
0043ca69  8b1d9c714400              MOV EBX,dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
0043ca6f  51                        PUSH ECX
0043ca70  8d942488000000            LEA EDX,[ESP + 0x88]
0043ca77  68f4010000                PUSH 0x1f4
0043ca7c  52                        PUSH EDX
0043ca7d  a3bc544500                MOV [DAT_004554bc],EAX  ; DAT_004554bc
0043ca82  66c705a83d45002d00        MOV word ptr [DAT_00453da8],0x2d  ; DAT_00453da8
0043ca8b  ffd3                      CALL EBX
0043ca8d  8b2d58714400              MOV EBP,dword ptr [PTR_sscanf_00447158]  ; PTR_sscanf_00447158
0043ca93  8d44245c                  LEA EAX,[ESP + 0x5c]
0043ca97  50                        PUSH EAX
0043ca98  68a83d4500                PUSH DAT_00453da8  ; DAT_00453da8
0043ca9d  68bc544500                PUSH DAT_004554bc  ; DAT_004554bc
0043caa2  8d4c2434                  LEA ECX,[ESP + 0x34]
0043caa6  51                        PUSH ECX
0043caa7  8d9424a0000000            LEA EDX,[ESP + 0xa0]
0043caae  68a0a04400                PUSH s_%s_%d_%s_%s_0044a0a0  ; s_%s_%d_%s_%s_0044a0a0, str="%s %d %s %s"
0043cab3  52                        PUSH EDX
0043cab4  ffd5                      CALL EBP
0043cab6  83c424                    ADD ESP,0x24
0043cab9  bf9ca04400                MOV EDI,DAT_0044a09c  ; DAT_0044a09c, str="un"
0043cabe  8d74241c                  LEA ESI,[ESP + 0x1c]
0043cac2  b903000000                MOV ECX,0x3
0043cac7  33c0                      XOR EAX,EAX
0043cac9  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a09c, str="un", DAT_0044a09d
0043cacb  0f85f6000000              JNZ LAB_0043cbc7
0043cad1  bf98a04400                MOV EDI,DAT_0044a098  ; DAT_0044a098, str="une"
0043cad6  8d742450                  LEA ESI,[ESP + 0x50]
0043cada  b904000000                MOV ECX,0x4
0043cadf  33d2                      XOR EDX,EDX
0043cae1  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a098, str="une", DAT_0044a099, str="ne"
0043cae3  0f85de000000              JNZ LAB_0043cbc7
0043cae9  a0a83d4500                MOV AL,[DAT_00453da8]  ; DAT_00453da8
0043caee  3c3f                      CMP AL,0x3f
0043caf0  740c                      JZ LAB_0043cafe
0043caf2  3c68                      CMP AL,0x68
0043caf4  7408                      JZ LAB_0043cafe
0043caf6  3c48                      CMP AL,0x48
0043caf8  0f85c9000000              JNZ LAB_0043cbc7
LAB_0043cafe:
0043cafe  b89dffffff                MOV EAX,0xffffff9d
0043cb03  3905bc544500              CMP dword ptr [DAT_004554bc],EAX  ; DAT_004554bc
0043cb09  0f84bd000000              JZ LAB_0043cbcc
0043cb0f  a37c754500                MOV [DAT_0045757c],EAX  ; DAT_0045757c
0043cb14  a3a43d4500                MOV [DAT_00453da4],EAX  ; DAT_00453da4
0043cb19  8b442418                  MOV EAX,dword ptr [ESP + local_458]
0043cb1d  50                        PUSH EAX
0043cb1e  8d8c2488000000            LEA ECX,[ESP + 0x88]
0043cb25  68f4010000                PUSH 0x1f4
0043cb2a  51                        PUSH ECX
0043cb2b  ffd3                      CALL EBX
0043cb2d  8d54245c                  LEA EDX,[ESP + 0x5c]
0043cb31  52                        PUSH EDX
0043cb32  687c754500                PUSH DAT_0045757c  ; DAT_0045757c
0043cb37  68a43d4500                PUSH DAT_00453da4  ; DAT_00453da4
0043cb3c  8d442434                  LEA EAX,[ESP + 0x34]
0043cb40  50                        PUSH EAX
0043cb41  8d8c24a0000000            LEA ECX,[ESP + 0xa0]
0043cb48  688ca04400                PUSH s_%s_%d_%d_%s_0044a08c  ; s_%s_%d_%d_%s_0044a08c, str="%s %d %d %s"
0043cb4d  51                        PUSH ECX
0043cb4e  ffd5                      CALL EBP
0043cb50  83c424                    ADD ESP,0x24
0043cb53  bf88a04400                MOV EDI,DAT_0044a088  ; DAT_0044a088
0043cb58  8d74241c                  LEA ESI,[ESP + 0x1c]
0043cb5c  b902000000                MOV ECX,0x2
0043cb61  33d2                      XOR EDX,EDX
0043cb63  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a088, DAT_0044a089
0043cb65  7529                      JNZ LAB_0043cb90
0043cb67  bf84a04400                MOV EDI,DAT_0044a084  ; DAT_0044a084, str="ye"
0043cb6c  8d742450                  LEA ESI,[ESP + 0x50]
0043cb70  b903000000                MOV ECX,0x3
0043cb75  33c0                      XOR EAX,EAX
0043cb77  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a084, str="ye", DAT_0044a085
0043cb79  7515                      JNZ LAB_0043cb90
0043cb7b  b89dffffff                MOV EAX,0xffffff9d
0043cb80  3905a43d4500              CMP dword ptr [DAT_00453da4],EAX  ; DAT_00453da4
0043cb86  7408                      JZ LAB_0043cb90
0043cb88  39057c754500              CMP dword ptr [DAT_0045757c],EAX  ; DAT_0045757c
0043cb8e  7543                      JNZ LAB_0043cbd3
LAB_0043cb90:
0043cb90  33c0                      XOR EAX,EAX
0043cb92  a37c754500                MOV [DAT_0045757c],EAX  ; DAT_0045757c
0043cb97  a3a43d4500                MOV [DAT_00453da4],EAX  ; DAT_00453da4
0043cb9c  eb74                      JMP LAB_0043cc12
LAB_0043cb9e:
0043cb9e  c7049db88345009dffffff    MOV dword ptr [EBX*0x4 + DAT_004583b8],0xffffff9d  ; DAT_004583b8
0043cba9  eb67                      JMP LAB_0043cc12
LAB_0043cbab:
0043cbab  b89dffffff                MOV EAX,0xffffff9d
0043cbb0  89049d28294500            MOV dword ptr [EBX*0x4 + DAT_00452928],EAX  ; DAT_00452928
0043cbb7  89049dd0464500            MOV dword ptr [EBX*0x4 + DAT_004546d0],EAX  ; DAT_004546d0
0043cbbe  89049d503f4500            MOV dword ptr [EBX*0x4 + DAT_00453f50],EAX  ; DAT_00453f50
0043cbc5  eb4b                      JMP LAB_0043cc12
LAB_0043cbc7:
0043cbc7  b89dffffff                MOV EAX,0xffffff9d
LAB_0043cbcc:
0043cbcc  a3bc544500                MOV [DAT_004554bc],EAX  ; DAT_004554bc
0043cbd1  eb3f                      JMP LAB_0043cc12
LAB_0043cbd3:
0043cbd3  8b4c2418                  MOV ECX,dword ptr [ESP + local_458]
0043cbd7  51                        PUSH ECX
0043cbd8  8d942488000000            LEA EDX,[ESP + 0x88]
0043cbdf  68f4010000                PUSH 0x1f4
0043cbe4  52                        PUSH EDX
0043cbe5  ffd3                      CALL EBX
0043cbe7  8d442428                  LEA EAX,[ESP + 0x28]
0043cbeb  50                        PUSH EAX
0043cbec  8d8c2494000000            LEA ECX,[ESP + 0x94]
0043cbf3  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0043cbf8  51                        PUSH ECX
0043cbf9  ffd5                      CALL EBP
0043cbfb  83c418                    ADD ESP,0x18
0043cbfe  bf40a04400                MOV EDI,DAT_0044a040  ; DAT_0044a040, str="<end>"
0043cc03  8d74241c                  LEA ESI,[ESP + 0x1c]
0043cc07  b906000000                MOV ECX,0x6
0043cc0c  33d2                      XOR EDX,EDX
0043cc0e  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a040, str="<end>", DAT_0044a041, str="end>"
0043cc10  7408                      JZ LAB_0043cc1a
LAB_0043cc12:
0043cc12  c744241401000000          MOV dword ptr [ESP + local_45c],0x1
LAB_0043cc1a:
0043cc1a  8b442418                  MOV EAX,dword ptr [ESP + local_458]
0043cc1e  5f                        POP EDI
0043cc1f  5d                        POP EBP
0043cc20  50                        PUSH EAX
0043cc21  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0043cc27  83c404                    ADD ESP,0x4
0043cc2a  eb08                      JMP LAB_0043cc34
LAB_0043cc2c:
0043cc2c  c744240c01000000          MOV dword ptr [ESP + local_45c],0x1
LAB_0043cc34:
0043cc34  8b8c2464040000            MOV ECX,dword ptr [ESP + local_4]
0043cc3b  33c0                      XOR EAX,EAX
0043cc3d  3944240c                  CMP dword ptr [ESP + local_45c],EAX
0043cc41  5e                        POP ESI
0043cc42  0f94c0                    SETZ AL
0043cc45  5b                        POP EBX
0043cc46  33cc                      XOR ECX,ESP
0043cc48  e865840000                CALL __security_check_cookie  ; __security_check_cookie
0043cc4d  81c460040000              ADD ESP,0x460
0043cc53  c3                        RET
