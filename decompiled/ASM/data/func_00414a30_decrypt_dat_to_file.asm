; Function: decrypt_dat_to_file (FUN_00414a30)
; Entry: 0x00414a30
; Size: 320 bytes

FUN_00414a30:
00414a30  83ec38                    SUB ESP,0x38
00414a33  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00414a38  33c4                      XOR EAX,ESP
00414a3a  89442434                  MOV dword ptr [ESP + local_4],EAX
00414a3e  8b44243c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00414a42  53                        PUSH EBX
00414a43  8b5c2444                  MOV EBX,dword ptr [ESP + Stack[0x8]]
00414a47  55                        PUSH EBP
00414a48  8b2d90714400              MOV EBP,dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
00414a4e  56                        PUSH ESI
00414a4f  57                        PUSH EDI
00414a50  b909000000                MOV ECX,0x9
00414a55  be2c894400                MOV ESI,s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c  ; s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c, str="SiuHungIsAGoodBearBecauseHeIsVeryGood"
00414a5a  8d7c241c                  LEA EDI,[ESP + 0x1c]
00414a5e  f3a5                      MOVSD.REP ES:EDI,ESI  ; s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c, str="SiuHungIsAGoodBearBecauseHeIsVeryGood", s_ungIsAGoodBearBecauseHeIsVeryGoo_0044892c+4, str="ungIsAGoodBearBecauseHeIsVeryGood"
00414a60  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
00414a65  66a5                      MOVSW ES:EDI,ESI  ; s_ungIsAGoodBearBecauseHeIsVeryGoo_0044892c+4, str="ungIsAGoodBearBecauseHeIsVeryGood"
00414a67  50                        PUSH EAX
00414a68  33f6                      XOR ESI,ESI
00414a6a  ffd5                      CALL EBP
00414a6c  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
00414a71  53                        PUSH EBX
00414a72  8bf8                      MOV EDI,EAX
00414a74  ffd5                      CALL EBP
00414a76  8b2d88714400              MOV EBP,dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
00414a7c  83c410                    ADD ESP,0x10
00414a7f  89442414                  MOV dword ptr [ESP + local_34],EAX
00414a83  8d5e7b                    LEA EBX,[ESI + 0x7b]
LAB_00414a86:
00414a86  8d44241c                  LEA EAX,[ESP + 0x1c]
00414a8a  8d5001                    LEA EDX,[EAX + 0x1]
00414a8d  8d4900                    LEA ECX,[ECX]
LAB_00414a90:
00414a90  8a08                      MOV CL,byte ptr [EAX]
00414a92  83c001                    ADD EAX,0x1
00414a95  84c9                      TEST CL,CL
00414a97  75f7                      JNZ LAB_00414a90
00414a99  2bc2                      SUB EAX,EDX
00414a9b  8bc8                      MOV ECX,EAX
00414a9d  8d4601                    LEA EAX,[ESI + 0x1]
00414aa0  33d2                      XOR EDX,EDX
00414aa2  f7f1                      DIV ECX
00414aa4  8d442418                  LEA EAX,[ESP + 0x18]
00414aa8  50                        PUSH EAX
00414aa9  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414aae  57                        PUSH EDI
00414aaf  8bf2                      MOV ESI,EDX
00414ab1  ffd5                      CALL EBP
00414ab3  83c40c                    ADD ESP,0xc
00414ab6  83eb01                    SUB EBX,0x1
00414ab9  75cb                      JNZ LAB_00414a86
00414abb  8d4c2410                  LEA ECX,[ESP + 0x10]
00414abf  51                        PUSH ECX
00414ac0  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414ac5  57                        PUSH EDI
00414ac6  895c241c                  MOV dword ptr [ESP + local_38],EBX
00414aca  ffd5                      CALL EBP
00414acc  8b1d8c714400              MOV EBX,dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
00414ad2  57                        PUSH EDI
00414ad3  ffd3                      CALL EBX
00414ad5  83c410                    ADD ESP,0x10
00414ad8  85c0                      TEST EAX,EAX
00414ada  756e                      JNZ LAB_00414b4a
00414adc  8d642400                  LEA ESP,[ESP]
LAB_00414ae0:
00414ae0  0fbe54341c                MOVSX EDX,byte ptr [ESP + ESI*0x1 + 0x1c]
00414ae5  29542410                  SUB dword ptr [ESP + local_38],EDX
00414ae9  7908                      JNS LAB_00414af3
00414aeb  8144241000010000          ADD dword ptr [ESP + local_38],0x100
LAB_00414af3:
00414af3  8d44241c                  LEA EAX,[ESP + 0x1c]
00414af7  8d5001                    LEA EDX,[EAX + 0x1]
00414afa  8d9b00000000              LEA EBX,[EBX]
LAB_00414b00:
00414b00  8a08                      MOV CL,byte ptr [EAX]
00414b02  83c001                    ADD EAX,0x1
00414b05  84c9                      TEST CL,CL
00414b07  75f7                      JNZ LAB_00414b00
00414b09  2bc2                      SUB EAX,EDX
00414b0b  8bc8                      MOV ECX,EAX
00414b0d  8d4601                    LEA EAX,[ESI + 0x1]
00414b10  33d2                      XOR EDX,EDX
00414b12  f7f1                      DIV ECX
00414b14  8b442410                  MOV EAX,dword ptr [ESP + local_38]
00414b18  8b4c2414                  MOV ECX,dword ptr [ESP + local_34]
00414b1c  50                        PUSH EAX
00414b1d  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414b22  51                        PUSH ECX
00414b23  8bf2                      MOV ESI,EDX
00414b25  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
00414b2b  8d54241c                  LEA EDX,[ESP + 0x1c]
00414b2f  52                        PUSH EDX
00414b30  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414b35  57                        PUSH EDI
00414b36  c744242800000000          MOV dword ptr [ESP + local_38],0x0
00414b3e  ffd5                      CALL EBP
00414b40  57                        PUSH EDI
00414b41  ffd3                      CALL EBX
00414b43  83c41c                    ADD ESP,0x1c
00414b46  85c0                      TEST EAX,EAX
00414b48  7496                      JZ LAB_00414ae0
LAB_00414b4a:
00414b4a  8b3584714400              MOV ESI,dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
00414b50  57                        PUSH EDI
00414b51  ffd6                      CALL ESI
00414b53  8b442418                  MOV EAX,dword ptr [ESP + local_34]
00414b57  50                        PUSH EAX
00414b58  ffd6                      CALL ESI
00414b5a  8b4c244c                  MOV ECX,dword ptr [ESP + local_4]
00414b5e  83c408                    ADD ESP,0x8
00414b61  5f                        POP EDI
00414b62  5e                        POP ESI
00414b63  5d                        POP EBP
00414b64  5b                        POP EBX
00414b65  33cc                      XOR ECX,ESP
00414b67  e846050300                CALL __security_check_cookie  ; __security_check_cookie
00414b6c  83c438                    ADD ESP,0x38
00414b6f  c3                        RET
