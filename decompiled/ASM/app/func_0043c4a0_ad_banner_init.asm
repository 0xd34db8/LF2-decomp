; Function: ad_banner_init (FUN_0043c4a0)
; Entry: 0x0043c4a0
; Size: 486 bytes

FUN_0043c4a0:
0043c4a0  81ecbc000000              SUB ESP,0xbc
0043c4a6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043c4ab  33c4                      XOR EAX,ESP
0043c4ad  898424b8000000            MOV dword ptr [ESP + local_4],EAX
0043c4b4  56                        PUSH ESI
0043c4b5  57                        PUSH EDI
0043c4b6  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0043c4bb  6854a04400                PUSH s_data\adinfo.txt_0044a054  ; s_data\adinfo.txt_0044a054, str="data\\adinfo.txt"
0043c4c0  c744241000000000          MOV dword ptr [ESP + local_bc],0x0
0043c4c8  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0043c4ce  8bf0                      MOV ESI,EAX
0043c4d0  83c408                    ADD ESP,0x8
0043c4d3  85f6                      TEST ESI,ESI
0043c4d5  7448                      JZ LAB_0043c51f
0043c4d7  8d442424                  LEA EAX,[ESP + 0x24]
0043c4db  50                        PUSH EAX
0043c4dc  8d8c2490000000            LEA ECX,[ESP + 0x90]
0043c4e3  51                        PUSH ECX
0043c4e4  8d542460                  LEA EDX,[ESP + 0x60]
0043c4e8  52                        PUSH EDX
0043c4e9  68b0274500                PUSH DAT_004527b0  ; DAT_004527b0
0043c4ee  6848a04400                PUSH s_%s_%s_%s_%s_0044a048  ; s_%s_%s_%s_%s_0044a048, str="%s %s %s %s"
0043c4f3  56                        PUSH ESI
0043c4f4  c644243c00                MOV byte ptr [ESP + local_a0],0x0
0043c4f9  c68424a400000000          MOV byte ptr [ESP + local_38],0x0
0043c501  c644247000                MOV byte ptr [ESP + local_6c],0x0
0043c506  c605b027450000            MOV byte ptr [DAT_004527b0],0x0  ; DAT_004527b0
0043c50d  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0043c513  56                        PUSH ESI
0043c514  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0043c51a  83c41c                    ADD ESP,0x1c
0043c51d  eb08                      JMP LAB_0043c527
LAB_0043c51f:
0043c51f  c744240801000000          MOV dword ptr [ESP + local_bc],0x1
LAB_0043c527:
0043c527  bf40a04400                MOV EDI,DAT_0044a040  ; DAT_0044a040, str="<end>"
0043c52c  8d742424                  LEA ESI,[ESP + 0x24]
0043c530  b906000000                MOV ECX,0x6
0043c535  33c0                      XOR EAX,EAX
0043c537  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_0044a040, str="<end>", DAT_0044a041, str="end>"
0043c539  740d                      JZ LAB_0043c548
0043c53b  c744240801000000          MOV dword ptr [ESP + local_bc],0x1
0043c543  e91e010000                JMP LAB_0043c666
LAB_0043c548:
0043c548  837c240800                CMP dword ptr [ESP + local_bc],0x0
0043c54d  0f8513010000              JNZ LAB_0043c666
0043c553  53                        PUSH EBX
0043c554  8b1d58714400              MOV EBX,dword ptr [PTR_sscanf_00447158]  ; PTR_sscanf_00447158
0043c55a  33d2                      XOR EDX,EDX
0043c55c  bf94964400                MOV EDI,DAT_00449694  ; DAT_00449694, str="now"
0043c561  beb0274500                MOV ESI,DAT_004527b0  ; DAT_004527b0
0043c566  b904000000                MOV ECX,0x4
0043c56b  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00449694, str="now", DAT_004527b0, DAT_00449695, str="ow", DAT_004527b1
0043c56d  55                        PUSH EBP
0043c56e  8d6a9d                    LEA EBP,[EDX + -0x63]
0043c571  0f8482000000              JZ LAB_0043c5f9
0043c577  bf34a04400                MOV EDI,s_dont_update_0044a034  ; s_dont_update_0044a034, str="dont_update"
0043c57c  beb0274500                MOV ESI,DAT_004527b0  ; DAT_004527b0
0043c581  b90c000000                MOV ECX,0xc
0043c586  33c0                      XOR EAX,EAX
0043c588  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_dont_update_0044a034, str="dont_update", DAT_004527b0, s_ont_update_0044a034+1, str="ont_update", DAT_004527b1
0043c58a  746d                      JZ LAB_0043c5f9
0043c58c  8d4c241c                  LEA ECX,[ESP + 0x1c]
0043c590  51                        PUSH ECX
0043c591  8d54241c                  LEA EDX,[ESP + 0x1c]
0043c595  52                        PUSH EDX
0043c596  8d44241c                  LEA EAX,[ESP + 0x1c]
0043c59a  50                        PUSH EAX
0043c59b  8d4c242c                  LEA ECX,[ESP + 0x2c]
0043c59f  51                        PUSH ECX
0043c5a0  8d542434                  LEA EDX,[ESP + 0x34]
0043c5a4  52                        PUSH EDX
0043c5a5  8d44243c                  LEA EAX,[ESP + 0x3c]
0043c5a9  50                        PUSH EAX
0043c5aa  6814a04400                PUSH s_%04d/%02d/%02d/%02d/%02d/%02d_0044a014  ; s_%04d/%02d/%02d/%02d/%02d/%02d_0044a014, str="%04d/%02d/%02d/%02d/%02d/%02d"
0043c5af  68b0274500                PUSH DAT_004527b0  ; DAT_004527b0
0043c5b4  896c2448                  MOV dword ptr [ESP + local_a4],EBP
0043c5b8  896c2444                  MOV dword ptr [ESP + local_a8],EBP
0043c5bc  896c2440                  MOV dword ptr [ESP + local_ac],EBP
0043c5c0  896c2434                  MOV dword ptr [ESP + local_b8],EBP
0043c5c4  896c2438                  MOV dword ptr [ESP + local_b4],EBP
0043c5c8  896c243c                  MOV dword ptr [ESP + local_b0],EBP
0043c5cc  ffd3                      CALL EBX
0043c5ce  83c420                    ADD ESP,0x20
0043c5d1  396c2428                  CMP dword ptr [ESP + local_a4],EBP
0043c5d5  0f8481000000              JZ LAB_0043c65c
0043c5db  396c2424                  CMP dword ptr [ESP + local_a8],EBP
0043c5df  747b                      JZ LAB_0043c65c
0043c5e1  396c2420                  CMP dword ptr [ESP + local_ac],EBP
0043c5e5  7475                      JZ LAB_0043c65c
0043c5e7  396c2414                  CMP dword ptr [ESP + local_b8],EBP
0043c5eb  746f                      JZ LAB_0043c65c
0043c5ed  396c2418                  CMP dword ptr [ESP + local_b4],EBP
0043c5f1  7469                      JZ LAB_0043c65c
0043c5f3  396c241c                  CMP dword ptr [ESP + local_b0],EBP
0043c5f7  7463                      JZ LAB_0043c65c
LAB_0043c5f9:
0043c5f9  6884d74400                PUSH DAT_0044d784  ; DAT_0044d784
0043c5fe  8d4c2464                  LEA ECX,[ESP + 0x64]
0043c602  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0043c607  51                        PUSH ECX
0043c608  ffd3                      CALL EBX
0043c60a  6888d74400                PUSH DAT_0044d788  ; DAT_0044d788
0043c60f  8d9424a4000000            LEA EDX,[ESP + 0xa4]
0043c616  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0043c61b  52                        PUSH EDX
0043c61c  ffd3                      CALL EBX
0043c61e  a184d74400                MOV EAX,[DAT_0044d784]  ; DAT_0044d784
0043c623  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043c629  50                        PUSH EAX
0043c62a  6804a04400                PUSH s_data\ad%d.txt_0044a004  ; s_data\ad%d.txt_0044a004, str="data\\ad%d.txt"
0043c62f  68683c4500                PUSH DAT_00453c68  ; DAT_00453c68
0043c634  ffd6                      CALL ESI
0043c636  8b0d84d74400              MOV ECX,dword ptr [DAT_0044d784]  ; DAT_0044d784
0043c63c  51                        PUSH ECX
0043c63d  68509f4400                PUSH s_sprite\sys\ad%d.bmp_00449f50  ; s_sprite\sys\ad%d.bmp_00449f50, str="sprite\\sys\\ad%d.bmp"
0043c642  68403d4500                PUSH DAT_00453d40  ; DAT_00453d40
0043c647  ffd6                      CALL ESI
0043c649  83c430                    ADD ESP,0x30
0043c64c  392d84d74400              CMP dword ptr [DAT_0044d784],EBP  ; DAT_0044d784
0043c652  7408                      JZ LAB_0043c65c
0043c654  392d88d74400              CMP dword ptr [DAT_0044d788],EBP  ; DAT_0044d788
0043c65a  7508                      JNZ LAB_0043c664
LAB_0043c65c:
0043c65c  c744241001000000          MOV dword ptr [ESP + local_bc],0x1
LAB_0043c664:
0043c664  5d                        POP EBP
0043c665  5b                        POP EBX
LAB_0043c666:
0043c666  8b8c24c0000000            MOV ECX,dword ptr [ESP + local_4]
0043c66d  33c0                      XOR EAX,EAX
0043c66f  39442408                  CMP dword ptr [ESP + local_bc],EAX
0043c673  5f                        POP EDI
0043c674  0f94c0                    SETZ AL
0043c677  5e                        POP ESI
0043c678  33cc                      XOR ECX,ESP
0043c67a  e8338a0000                CALL __security_check_cookie  ; __security_check_cookie
0043c67f  81c4bc000000              ADD ESP,0xbc
0043c685  c3                        RET
