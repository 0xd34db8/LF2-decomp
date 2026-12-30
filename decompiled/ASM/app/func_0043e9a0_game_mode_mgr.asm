; Function: game_mode_mgr (FUN_0043e9a0)
; Entry: 0x0043e9a0
; Size: 866 bytes

FUN_0043e9a0:
0043e9a0  6aff                      PUSH -0x1
0043e9a2  68a8624400                PUSH LAB_004462a8
0043e9a7  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0043e9ad  50                        PUSH EAX
0043e9ae  81ec34010000              SUB ESP,0x134
0043e9b4  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043e9b9  33c4                      XOR EAX,ESP
0043e9bb  89842430010000            MOV dword ptr [ESP + local_10],EAX
0043e9c2  53                        PUSH EBX
0043e9c3  55                        PUSH EBP
0043e9c4  56                        PUSH ESI
0043e9c5  57                        PUSH EDI
0043e9c6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043e9cb  33c4                      XOR EAX,ESP
0043e9cd  50                        PUSH EAX
0043e9ce  8d842448010000            LEA EAX,[ESP + 0x148]
0043e9d5  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0043e9db  a1a4934500                MOV EAX,[DAT_004593a4]  ; DAT_004593a4
0043e9e0  8b15ec0b4500              MOV EDX,dword ptr [DAT_00450bec]  ; DAT_00450bec
0043e9e6  33f6                      XOR ESI,ESI
0043e9e8  33c9                      XOR ECX,ECX
0043e9ea  b364                      MOV BL,0x64
0043e9ec  8d642400                  LEA ESP,[ESP]
LAB_0043e9f0:
0043e9f0  389978534500              CMP byte ptr [ECX + DAT_00455378],BL  ; DAT_00455378, DAT_00455379
0043e9f6  7545                      JNZ LAB_0043ea3d
0043e9f8  3bc6                      CMP EAX,ESI
0043e9fa  750a                      JNZ LAB_0043ea06
0043e9fc  83f941                    CMP ECX,0x41
0043e9ff  753a                      JNZ LAB_0043ea3b
0043ea01  8d41c0                    LEA EAX,[ECX + -0x40]
0043ea04  eb37                      JMP LAB_0043ea3d
LAB_0043ea06:
0043ea06  83f801                    CMP EAX,0x1
0043ea09  750a                      JNZ LAB_0043ea15
0043ea0b  83f942                    CMP ECX,0x42
0043ea0e  7517                      JNZ LAB_0043ea27
0043ea10  8d41c0                    LEA EAX,[ECX + -0x40]
0043ea13  eb28                      JMP LAB_0043ea3d
LAB_0043ea15:
0043ea15  83f802                    CMP EAX,0x2
0043ea18  7517                      JNZ LAB_0043ea31
0043ea1a  83f943                    CMP ECX,0x43
0043ea1d  750d                      JNZ LAB_0043ea2c
0043ea1f  8d41c0                    LEA EAX,[ECX + -0x40]
0043ea22  8d51be                    LEA EDX,[ECX + -0x42]
0043ea25  eb16                      JMP LAB_0043ea3d
LAB_0043ea27:
0043ea27  83f941                    CMP ECX,0x41
0043ea2a  eb0d                      JMP LAB_0043ea39
LAB_0043ea2c:
0043ea2c  83f942                    CMP ECX,0x42
0043ea2f  eb08                      JMP LAB_0043ea39
LAB_0043ea31:
0043ea31  83f803                    CMP EAX,0x3
0043ea34  7505                      JNZ LAB_0043ea3b
0043ea36  83f943                    CMP ECX,0x43
LAB_0043ea39:
0043ea39  7402                      JZ LAB_0043ea3d
LAB_0043ea3b:
0043ea3b  33c0                      XOR EAX,EAX
LAB_0043ea3d:
0043ea3d  83c101                    ADD ECX,0x1
0043ea40  81f9fa000000              CMP ECX,0xfa
0043ea46  7ca8                      JL LAB_0043e9f0
0043ea48  3bd6                      CMP EDX,ESI
0043ea4a  8915ec0b4500              MOV dword ptr [DAT_00450bec],EDX  ; DAT_00450bec
0043ea50  a3a4934500                MOV [DAT_004593a4],EAX  ; DAT_004593a4
0043ea55  7436                      JZ LAB_0043ea8d
0043ea57  381de8534500              CMP byte ptr [DAT_004553e8],BL  ; DAT_004553e8
0043ea5d  7506                      JNZ LAB_0043ea65
0043ea5f  8935a0934500              MOV dword ptr [DAT_004593a0],ESI  ; DAT_004593a0
LAB_0043ea65:
0043ea65  381de9534500              CMP byte ptr [DAT_004553e9],BL  ; DAT_004553e9
0043ea6b  bd01000000                MOV EBP,0x1
0043ea70  7506                      JNZ LAB_0043ea78
0043ea72  892da0934500              MOV dword ptr [DAT_004593a0],EBP  ; DAT_004593a0
LAB_0043ea78:
0043ea78  381dea534500              CMP byte ptr [DAT_004553ea],BL  ; DAT_004553ea
0043ea7e  bf02000000                MOV EDI,0x2
0043ea83  7510                      JNZ LAB_0043ea95
0043ea85  893da0934500              MOV dword ptr [DAT_004593a0],EDI  ; DAT_004593a0
0043ea8b  eb08                      JMP LAB_0043ea95
LAB_0043ea8d:
0043ea8d  bd01000000                MOV EBP,0x1
0043ea92  8d7d01                    LEA EDI,[EBP + 0x1]
LAB_0043ea95:
0043ea95  392de4dc4400              CMP dword ptr [DAT_0044dce4],EBP  ; DAT_0044dce4
0043ea9b  0f85f1000000              JNZ LAB_0043eb92
0043eaa1  56                        PUSH ESI
0043eaa2  6a40                      PUSH 0x40
0043eaa4  e837feffff                CALL FUN_0043e8e0  ; FUN_0043e8e0
0043eaa9  83c408                    ADD ESP,0x8
0043eaac  892d40844500              MOV dword ptr [DAT_00458440],EBP  ; DAT_00458440
0043eab2  893de4dc4400              MOV dword ptr [DAT_0044dce4],EDI  ; DAT_0044dce4
0043eab8  8935a0934500              MOV dword ptr [DAT_004593a0],ESI  ; DAT_004593a0
LAB_0043eabe:
0043eabe  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043eac4  56                        PUSH ESI
0043eac5  51                        PUSH ECX
LAB_0043eac6:
0043eac6  e88527fcff                CALL FUN_00401250  ; FUN_00401250
0043eacb  83c408                    ADD ESP,0x8
0043eace  392da0934500              CMP dword ptr [DAT_004593a0],EBP  ; DAT_004593a0
0043ead4  0f85cc010000              JNZ LAB_0043eca6
0043eada  393de4dc4400              CMP dword ptr [DAT_0044dce4],EDI  ; DAT_0044dce4
0043eae0  0f858f010000              JNZ LAB_0043ec75
0043eae6  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0043eaeb  6880894400                PUSH s_data\data.txt_00448980  ; s_data\data.txt_00448980, str="data\\data.txt"
0043eaf0  c705e4dc440003000000      MOV dword ptr [DAT_0044dce4],0x3  ; DAT_0044dce4
0043eafa  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0043eb00  8bd8                      MOV EBX,EAX
0043eb02  53                        PUSH EBX
0043eb03  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0043eb09  83c40c                    ADD ESP,0xc
0043eb0c  85c0                      TEST EAX,EAX
0043eb0e  7550                      JNZ LAB_0043eb60
0043eb10  8b2d88714400              MOV EBP,dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
LAB_0043eb16:
0043eb16  8d542418                  LEA EDX,[ESP + 0x18]
0043eb1a  52                        PUSH EDX
0043eb1b  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0043eb20  53                        PUSH EBX
0043eb21  ffd5                      CALL EBP
0043eb23  83c40c                    ADD ESP,0xc
0043eb26  bfc8a14400                MOV EDI,s_<file_editing>_0044a1c8  ; s_<file_editing>_0044a1c8, str="<file_editing>"
0043eb2b  8d742418                  LEA ESI,[ESP + 0x18]
0043eb2f  b90f000000                MOV ECX,0xf
0043eb34  33c0                      XOR EAX,EAX
0043eb36  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<file_editing>_0044a1c8, str="<file_editing>", s_file_editing>_0044a1c8+1, str="file_editing>"
0043eb38  7510                      JNZ LAB_0043eb4a
0043eb3a  68c8894500                PUSH DAT_004589c8  ; DAT_004589c8
0043eb3f  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0043eb44  53                        PUSH EBX
0043eb45  ffd5                      CALL EBP
0043eb47  83c40c                    ADD ESP,0xc
LAB_0043eb4a:
0043eb4a  53                        PUSH EBX
0043eb4b  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0043eb51  83c404                    ADD ESP,0x4
0043eb54  85c0                      TEST EAX,EAX
0043eb56  74be                      JZ LAB_0043eb16
0043eb58  bd01000000                MOV EBP,0x1
0043eb5d  8d7d01                    LEA EDI,[EBP + 0x1]
LAB_0043eb60:
0043eb60  6860530200                PUSH 0x25360
0043eb65  e842650000                CALL operator_new  ; operator_new
0043eb6a  83c404                    ADD ESP,0x4
0043eb6d  89442414                  MOV dword ptr [ESP + local_140],EAX
0043eb71  85c0                      TEST EAX,EAX
0043eb73  c784245001000000000000    MOV dword ptr [ESP + local_4],0x0
0043eb7e  742e                      JZ LAB_0043ebae
0043eb80  68c8894500                PUSH DAT_004589c8  ; DAT_004589c8
0043eb85  6a00                      PUSH 0x0
0043eb87  6a00                      PUSH 0x0
0043eb89  8bc8                      MOV ECX,EAX
0043eb8b  e84058fdff                CALL FUN_004143d0  ; FUN_004143d0
0043eb90  eb1e                      JMP LAB_0043ebb0
LAB_0043eb92:
0043eb92  392da0934500              CMP dword ptr [DAT_004593a0],EBP  ; DAT_004593a0
0043eb98  0f8520ffffff              JNZ LAB_0043eabe
0043eb9e  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043eba3  6845290000                PUSH 0x2945
0043eba8  50                        PUSH EAX
0043eba9  e918ffffff                JMP LAB_0043eac6
LAB_0043ebae:
0043ebae  33c0                      XOR EAX,EAX
LAB_0043ebb0:
0043ebb0  83ceff                    OR ESI,0xffffffff
0043ebb3  6860530200                PUSH 0x25360
0043ebb8  89b42454010000            MOV dword ptr [ESP + local_4],ESI
0043ebbf  a3bc894500                MOV [DAT_004589bc],EAX  ; DAT_004589bc
0043ebc4  e8e3640000                CALL operator_new  ; operator_new
0043ebc9  83c404                    ADD ESP,0x4
0043ebcc  89442414                  MOV dword ptr [ESP + local_140],EAX
0043ebd0  85c0                      TEST EAX,EAX
0043ebd2  89ac2450010000            MOV dword ptr [ESP + local_4],EBP
0043ebd9  7411                      JZ LAB_0043ebec
0043ebdb  68d48d4400                PUSH s_data\weapon0.txt_00448dd4  ; s_data\weapon0.txt_00448dd4, str="data\\weapon0.txt"
0043ebe0  55                        PUSH EBP
0043ebe1  6a00                      PUSH 0x0
0043ebe3  8bc8                      MOV ECX,EAX
0043ebe5  e8e657fdff                CALL FUN_004143d0  ; FUN_004143d0
0043ebea  eb02                      JMP LAB_0043ebee
LAB_0043ebec:
0043ebec  33c0                      XOR EAX,EAX
LAB_0043ebee:
0043ebee  6860530200                PUSH 0x25360
0043ebf3  89b42454010000            MOV dword ptr [ESP + local_4],ESI
0043ebfa  a3c0894500                MOV [DAT_004589c0],EAX  ; DAT_004589c0
0043ebff  e8a8640000                CALL operator_new  ; operator_new
0043ec04  83c404                    ADD ESP,0x4
0043ec07  89442414                  MOV dword ptr [ESP + local_140],EAX
0043ec0b  85c0                      TEST EAX,EAX
0043ec0d  89bc2450010000            MOV dword ptr [ESP + local_4],EDI
0043ec14  7411                      JZ LAB_0043ec27
0043ec16  68708d4400                PUSH s_data\weapon1.txt_00448d70  ; s_data\weapon1.txt_00448d70, str="data\\weapon1.txt"
0043ec1b  57                        PUSH EDI
0043ec1c  6a00                      PUSH 0x0
0043ec1e  8bc8                      MOV ECX,EAX
0043ec20  e8ab57fdff                CALL FUN_004143d0  ; FUN_004143d0
0043ec25  eb02                      JMP LAB_0043ec29
LAB_0043ec27:
0043ec27  33c0                      XOR EAX,EAX
LAB_0043ec29:
0043ec29  6860530200                PUSH 0x25360
0043ec2e  89b42454010000            MOV dword ptr [ESP + local_4],ESI
0043ec35  a3b8894500                MOV [DAT_004589b8],EAX  ; DAT_004589b8
0043ec3a  e86d640000                CALL operator_new  ; operator_new
0043ec3f  83c404                    ADD ESP,0x4
0043ec42  89442414                  MOV dword ptr [ESP + local_140],EAX
0043ec46  85c0                      TEST EAX,EAX
0043ec48  c784245001000003000000    MOV dword ptr [ESP + local_4],0x3
0043ec53  7412                      JZ LAB_0043ec67
0043ec55  68848d4400                PUSH s_data\weapon6.txt_00448d84  ; s_data\weapon6.txt_00448d84, str="data\\weapon6.txt"
0043ec5a  6a06                      PUSH 0x6
0043ec5c  6a00                      PUSH 0x0
0043ec5e  8bc8                      MOV ECX,EAX
0043ec60  e86b57fdff                CALL FUN_004143d0  ; FUN_004143d0
0043ec65  eb02                      JMP LAB_0043ec69
LAB_0043ec67:
0043ec67  33c0                      XOR EAX,EAX
LAB_0043ec69:
0043ec69  89b42450010000            MOV dword ptr [ESP + local_4],ESI
0043ec70  a3b4894500                MOV [DAT_004589b4],EAX  ; DAT_004589b4
LAB_0043ec75:
0043ec75  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043ec7b  8b15b4894500              MOV EDX,dword ptr [DAT_004589b4]  ; DAT_004589b4
0043ec81  a1b8894500                MOV EAX,[DAT_004589b8]  ; DAT_004589b8
0043ec86  68c8894500                PUSH DAT_004589c8  ; DAT_004589c8
0043ec8b  51                        PUSH ECX
0043ec8c  8b0dc0894500              MOV ECX,dword ptr [DAT_004589c0]  ; DAT_004589c0
0043ec92  52                        PUSH EDX
0043ec93  8b15bc894500              MOV EDX,dword ptr [DAT_004589bc]  ; DAT_004589bc
0043ec99  50                        PUSH EAX
0043ec9a  51                        PUSH ECX
0043ec9b  52                        PUSH EDX
0043ec9c  b9f98a4500                MOV ECX,DAT_00458af9  ; DAT_00458af9
0043eca1  e82a65fdff                CALL FUN_004151d0  ; FUN_004151d0
LAB_0043eca6:
0043eca6  833da093450000            CMP dword ptr [DAT_004593a0],0x0  ; DAT_004593a0
0043ecad  7510                      JNZ LAB_0043ecbf
0043ecaf  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043ecb4  50                        PUSH EAX
0043ecb5  b9008b4500                MOV ECX,DAT_00458b00  ; DAT_00458b00
0043ecba  e8f159feff                CALL FUN_004246b0  ; FUN_004246b0
LAB_0043ecbf:
0043ecbf  393da0934500              CMP dword ptr [DAT_004593a0],EDI  ; DAT_004593a0
0043ecc5  7511                      JNZ LAB_0043ecd8
0043ecc7  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043eccd  51                        PUSH ECX
0043ecce  b9f88a4500                MOV ECX,DAT_00458af8  ; DAT_00458af8
0043ecd3  e8985efdff                CALL FUN_00414b70  ; FUN_00414b70
LAB_0043ecd8:
0043ecd8  8bc5                      MOV EAX,EBP
0043ecda  8b8c2448010000            MOV ECX,dword ptr [ESP + 0x148]
0043ece1  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0043ece8  59                        POP ECX
0043ece9  5f                        POP EDI
0043ecea  5e                        POP ESI
0043eceb  5d                        POP EBP
0043ecec  5b                        POP EBX
0043eced  8b8c2430010000            MOV ECX,dword ptr [ESP + 0x130]
0043ecf4  33cc                      XOR ECX,ESP
0043ecf6  e8b7630000                CALL __security_check_cookie  ; __security_check_cookie
0043ecfb  81c440010000              ADD ESP,0x140
0043ed01  c3                        RET
