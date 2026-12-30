; Function: decrypt_dat (FUN_004148a0)
; Entry: 0x004148a0
; Size: 390 bytes

FUN_004148a0:
004148a0  81ec64010000              SUB ESP,0x164
004148a6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004148ab  33c4                      XOR EAX,ESP
004148ad  89842460010000            MOV dword ptr [ESP + local_4],EAX
004148b4  8b15207b4400              MOV EDX,dword ptr [s_\temporary.txt_00447b1c+4]  ; s_\temporary.txt_00447b1c+4, str="\\temporary.txt"
004148ba  8b842468010000            MOV EAX,dword ptr [ESP + Stack[0x4]]
004148c1  53                        PUSH EBX
004148c2  8b1d90714400              MOV EBX,dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
004148c8  55                        PUSH EBP
004148c9  56                        PUSH ESI
004148ca  57                        PUSH EDI
004148cb  b909000000                MOV ECX,0x9
004148d0  be2c894400                MOV ESI,s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c  ; s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c, str="SiuHungIsAGoodBearBecauseHeIsVeryGood"
004148d5  8d7c241c                  LEA EDI,[ESP + 0x1c]
004148d9  f3a5                      MOVSD.REP ES:EDI,ESI  ; s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c, str="SiuHungIsAGoodBearBecauseHeIsVeryGood", s_ungIsAGoodBearBecauseHeIsVeryGoo_0044892c+4, str="ungIsAGoodBearBecauseHeIsVeryGood"
004148db  8b0d1c7b4400              MOV ECX,dword ptr [s_data\temporary.txt_00447b1c]  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
004148e1  894c2444                  MOV dword ptr [ESP + local_130],ECX
004148e5  8b0d247b4400              MOV ECX,dword ptr [s_porary.txt_00447b1c+8]  ; s_porary.txt_00447b1c+8, str="porary.txt"
004148eb  89542448                  MOV dword ptr [ESP + local_12c],EDX
004148ef  8b15287b4400              MOV EDX,dword ptr [s_ry.txt_00447b1c+0xc]  ; s_ry.txt_00447b1c+0xc, str="ry.txt"
004148f5  894c244c                  MOV dword ptr [ESP + local_128],ECX
004148f9  668b0d2c7b4400            MOV CX,word ptr [s_xt_00447b1c+0x10]  ; s_xt_00447b1c+0x10, str="xt"
00414900  89542450                  MOV dword ptr [ESP + local_124],EDX
00414904  8a152e7b4400              MOV DL,byte ptr [s__00447b1c+0x12]  ; s__00447b1c+0x12
0041490a  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0041490f  66a5                      MOVSW ES:EDI,ESI  ; s_ungIsAGoodBearBecauseHeIsVeryGoo_0044892c+4, str="ungIsAGoodBearBecauseHeIsVeryGood"
00414911  50                        PUSH EAX
00414912  33f6                      XOR ESI,ESI
00414914  66894c245c                MOV word ptr [ESP + local_120],CX
00414919  8854245e                  MOV byte ptr [ESP + local_11e],DL
0041491d  ffd3                      CALL EBX
0041491f  8bf8                      MOV EDI,EAX
00414921  8d44244c                  LEA EAX,[ESP + 0x4c]
00414925  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0041492a  50                        PUSH EAX
0041492b  ffd3                      CALL EBX
0041492d  8b2d88714400              MOV EBP,dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
00414933  83c410                    ADD ESP,0x10
00414936  89442414                  MOV dword ptr [ESP + local_160],EAX
0041493a  8d5e7b                    LEA EBX,[ESI + 0x7b]
0041493d  8d4900                    LEA ECX,[ECX]
LAB_00414940:
00414940  8d44241c                  LEA EAX,[ESP + 0x1c]
00414944  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00414947:
00414947  8a08                      MOV CL,byte ptr [EAX]
00414949  83c001                    ADD EAX,0x1
0041494c  84c9                      TEST CL,CL
0041494e  75f7                      JNZ LAB_00414947
00414950  2bc2                      SUB EAX,EDX
00414952  8bc8                      MOV ECX,EAX
00414954  8d4601                    LEA EAX,[ESI + 0x1]
00414957  33d2                      XOR EDX,EDX
00414959  f7f1                      DIV ECX
0041495b  8d4c2418                  LEA ECX,[ESP + 0x18]
0041495f  51                        PUSH ECX
00414960  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414965  57                        PUSH EDI
00414966  8bf2                      MOV ESI,EDX
00414968  ffd5                      CALL EBP
0041496a  83c40c                    ADD ESP,0xc
0041496d  83eb01                    SUB EBX,0x1
00414970  75ce                      JNZ LAB_00414940
00414972  8d542410                  LEA EDX,[ESP + 0x10]
00414976  52                        PUSH EDX
00414977  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
0041497c  57                        PUSH EDI
0041497d  895c241c                  MOV dword ptr [ESP + local_164],EBX
00414981  ffd5                      CALL EBP
00414983  8b1d8c714400              MOV EBX,dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
00414989  57                        PUSH EDI
0041498a  ffd3                      CALL EBX
0041498c  83c410                    ADD ESP,0x10
0041498f  85c0                      TEST EAX,EAX
00414991  7567                      JNZ LAB_004149fa
LAB_00414993:
00414993  0fbe44341c                MOVSX EAX,byte ptr [ESP + ESI*0x1 + 0x1c]
00414998  29442410                  SUB dword ptr [ESP + local_164],EAX
0041499c  7908                      JNS LAB_004149a6
0041499e  8144241000010000          ADD dword ptr [ESP + local_164],0x100
LAB_004149a6:
004149a6  8d44241c                  LEA EAX,[ESP + 0x1c]
004149aa  8d5001                    LEA EDX,[EAX + 0x1]
004149ad  8d4900                    LEA ECX,[ECX]
LAB_004149b0:
004149b0  8a08                      MOV CL,byte ptr [EAX]
004149b2  83c001                    ADD EAX,0x1
004149b5  84c9                      TEST CL,CL
004149b7  75f7                      JNZ LAB_004149b0
004149b9  2bc2                      SUB EAX,EDX
004149bb  8bc8                      MOV ECX,EAX
004149bd  33d2                      XOR EDX,EDX
004149bf  8d4601                    LEA EAX,[ESI + 0x1]
004149c2  f7f1                      DIV ECX
004149c4  8b4c2410                  MOV ECX,dword ptr [ESP + local_164]
004149c8  51                        PUSH ECX
004149c9  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
004149ce  8bf2                      MOV ESI,EDX
004149d0  8b54241c                  MOV EDX,dword ptr [ESP + local_160]
004149d4  52                        PUSH EDX
004149d5  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
004149db  8d44241c                  LEA EAX,[ESP + 0x1c]
004149df  50                        PUSH EAX
004149e0  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
004149e5  57                        PUSH EDI
004149e6  c744242800000000          MOV dword ptr [ESP + local_164],0x0
004149ee  ffd5                      CALL EBP
004149f0  57                        PUSH EDI
004149f1  ffd3                      CALL EBX
004149f3  83c41c                    ADD ESP,0x1c
004149f6  85c0                      TEST EAX,EAX
004149f8  7499                      JZ LAB_00414993
LAB_004149fa:
004149fa  8b3584714400              MOV ESI,dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
00414a00  57                        PUSH EDI
00414a01  ffd6                      CALL ESI
00414a03  8b4c2418                  MOV ECX,dword ptr [ESP + local_160]
00414a07  51                        PUSH ECX
00414a08  ffd6                      CALL ESI
00414a0a  8b8c2478010000            MOV ECX,dword ptr [ESP + local_4]
00414a11  83c408                    ADD ESP,0x8
00414a14  5f                        POP EDI
00414a15  5e                        POP ESI
00414a16  5d                        POP EBP
00414a17  5b                        POP EBX
00414a18  33cc                      XOR ECX,ESP
00414a1a  e893060300                CALL __security_check_cookie  ; __security_check_cookie
00414a1f  81c464010000              ADD ESP,0x164
00414a25  c3                        RET
