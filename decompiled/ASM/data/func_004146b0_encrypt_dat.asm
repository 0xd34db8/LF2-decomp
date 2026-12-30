; Function: encrypt_dat (FUN_004146b0)
; Entry: 0x004146b0
; Size: 471 bytes

FUN_004146b0:
004146b0  81ec64010000              SUB ESP,0x164
004146b6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004146bb  33c4                      XOR EAX,ESP
004146bd  89842460010000            MOV dword ptr [ESP + local_4],EAX
004146c4  53                        PUSH EBX
004146c5  8b9c246c010000            MOV EBX,dword ptr [ESP + Stack[0x4]]
004146cc  55                        PUSH EBP
004146cd  56                        PUSH ESI
004146ce  57                        PUSH EDI
004146cf  b909000000                MOV ECX,0x9
004146d4  be2c894400                MOV ESI,s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c  ; s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c, str="SiuHungIsAGoodBearBecauseHeIsVeryGood"
004146d9  8d7c241c                  LEA EDI,[ESP + 0x1c]
004146dd  f3a5                      MOVSD.REP ES:EDI,ESI  ; s_SiuHungIsAGoodBearBecauseHeIsVer_0044892c, str="SiuHungIsAGoodBearBecauseHeIsVeryGood", s_ungIsAGoodBearBecauseHeIsVeryGoo_0044892c+4, str="ungIsAGoodBearBecauseHeIsVeryGood"
004146df  66a5                      MOVSW ES:EDI,ESI  ; s_ungIsAGoodBearBecauseHeIsVeryGoo_0044892c+4, str="ungIsAGoodBearBecauseHeIsVeryGood"
004146e1  8d542444                  LEA EDX,[ESP + 0x44]
004146e5  33f6                      XOR ESI,ESI
004146e7  8bc3                      MOV EAX,EBX
004146e9  2bd3                      SUB EDX,EBX
004146eb  eb03                      JMP LAB_004146f0
LAB_004146f0:
004146f0  8a08                      MOV CL,byte ptr [EAX]
004146f2  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
004146f5  83c001                    ADD EAX,0x1
004146f8  84c9                      TEST CL,CL
004146fa  75f4                      JNZ LAB_004146f0
004146fc  8d442444                  LEA EAX,[ESP + 0x44]
00414700  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00414703:
00414703  8a08                      MOV CL,byte ptr [EAX]
00414705  83c001                    ADD EAX,0x1
00414708  84c9                      TEST CL,CL
0041470a  75f7                      JNZ LAB_00414703
0041470c  2bc2                      SUB EAX,EDX
0041470e  c644044164                MOV byte ptr [ESP + EAX*0x1 + 0x41],0x64
00414713  8d442444                  LEA EAX,[ESP + 0x44]
00414717  8d5001                    LEA EDX,[EAX + 0x1]
0041471a  8d9b00000000              LEA EBX,[EBX]
LAB_00414720:
00414720  8a08                      MOV CL,byte ptr [EAX]
00414722  83c001                    ADD EAX,0x1
00414725  84c9                      TEST CL,CL
00414727  75f7                      JNZ LAB_00414720
00414729  2bc2                      SUB EAX,EDX
0041472b  c644044261                MOV byte ptr [ESP + EAX*0x1 + 0x42],0x61
00414730  8d442444                  LEA EAX,[ESP + 0x44]
00414734  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00414737:
00414737  8a08                      MOV CL,byte ptr [EAX]
00414739  83c001                    ADD EAX,0x1
0041473c  84c9                      TEST CL,CL
0041473e  75f7                      JNZ LAB_00414737
00414740  8b3d90714400              MOV EDI,dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
00414746  2bc2                      SUB EAX,EDX
00414748  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0041474d  53                        PUSH EBX
0041474e  c644044b74                MOV byte ptr [ESP + EAX*0x1 + 0x4b],0x74
00414753  ffd7                      CALL EDI
00414755  8be8                      MOV EBP,EAX
00414757  8d44244c                  LEA EAX,[ESP + 0x4c]
0041475b  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
00414760  50                        PUSH EAX
00414761  ffd7                      CALL EDI
00414763  8bd8                      MOV EBX,EAX
00414765  83c410                    ADD ESP,0x10
00414768  895c2414                  MOV dword ptr [ESP + local_160],EBX
0041476c  c74424187b000000          MOV dword ptr [ESP + local_15c],0x7b
LAB_00414774:
00414774  ff1598714400              CALL dword ptr [PTR_rand_00447198]  ; PTR_rand_00447198
0041477a  99                        CDQ
0041477b  b919000000                MOV ECX,0x19
00414780  f7f9                      IDIV ECX
00414782  0fbe44341c                MOVSX EAX,byte ptr [ESP + ESI*0x1 + 0x1c]
00414787  8d4c0241                  LEA ECX,[EDX + EAX*0x1 + 0x41]
0041478b  81e1ff000080              AND ECX,0x800000ff
00414791  7908                      JNS LAB_0041479b
00414793  49                        DEC ECX
00414794  81c900ffffff              OR ECX,0xffffff00
0041479a  41                        INC ECX
LAB_0041479b:
0041479b  8d44241c                  LEA EAX,[ESP + 0x1c]
0041479f  8d7801                    LEA EDI,[EAX + 0x1]
LAB_004147a2:
004147a2  8a10                      MOV DL,byte ptr [EAX]
004147a4  83c001                    ADD EAX,0x1
004147a7  84d2                      TEST DL,DL
004147a9  75f7                      JNZ LAB_004147a2
004147ab  2bc7                      SUB EAX,EDI
004147ad  8bf8                      MOV EDI,EAX
004147af  8d4601                    LEA EAX,[ESI + 0x1]
004147b2  33d2                      XOR EDX,EDX
004147b4  f7f7                      DIV EDI
004147b6  0fbec9                    MOVSX ECX,CL
004147b9  51                        PUSH ECX
004147ba  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
004147bf  53                        PUSH EBX
004147c0  8bf2                      MOV ESI,EDX
004147c2  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
004147c8  83c40c                    ADD ESP,0xc
004147cb  836c241801                SUB dword ptr [ESP + local_15c],0x1
004147d0  75a2                      JNZ LAB_00414774
004147d2  8b3d88714400              MOV EDI,dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
004147d8  8d542410                  LEA EDX,[ESP + 0x10]
004147dc  52                        PUSH EDX
004147dd  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
004147e2  55                        PUSH EBP
004147e3  ffd7                      CALL EDI
004147e5  55                        PUSH EBP
004147e6  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
004147ec  83c410                    ADD ESP,0x10
004147ef  85c0                      TEST EAX,EAX
004147f1  757a                      JNZ LAB_0041486d
004147f3  eb0b                      JMP LAB_00414800
LAB_00414800:
00414800  0fbe5c341c                MOVSX EBX,byte ptr [ESP + ESI*0x1 + 0x1c]
00414805  035c2410                  ADD EBX,dword ptr [ESP + local_164]
00414809  81e3ff000080              AND EBX,0x800000ff
0041480f  7908                      JNS LAB_00414819
00414811  4b                        DEC EBX
00414812  81cb00ffffff              OR EBX,0xffffff00
00414818  43                        INC EBX
LAB_00414819:
00414819  8d44241c                  LEA EAX,[ESP + 0x1c]
0041481d  895c2410                  MOV dword ptr [ESP + local_164],EBX
00414821  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00414824:
00414824  8a08                      MOV CL,byte ptr [EAX]
00414826  83c001                    ADD EAX,0x1
00414829  84c9                      TEST CL,CL
0041482b  75f7                      JNZ LAB_00414824
0041482d  2bc2                      SUB EAX,EDX
0041482f  8bc8                      MOV ECX,EAX
00414831  8d4601                    LEA EAX,[ESI + 0x1]
00414834  33d2                      XOR EDX,EDX
00414836  f7f1                      DIV ECX
00414838  8b4c2414                  MOV ECX,dword ptr [ESP + local_160]
0041483c  0fbec3                    MOVSX EAX,BL
0041483f  50                        PUSH EAX
00414840  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414845  51                        PUSH ECX
00414846  8bf2                      MOV ESI,EDX
00414848  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0041484e  8d54241c                  LEA EDX,[ESP + 0x1c]
00414852  52                        PUSH EDX
00414853  6828894400                PUSH DAT_00448928  ; DAT_00448928, str="%c"
00414858  55                        PUSH EBP
00414859  ffd7                      CALL EDI
0041485b  55                        PUSH EBP
0041485c  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
00414862  83c41c                    ADD ESP,0x1c
00414865  85c0                      TEST EAX,EAX
00414867  7497                      JZ LAB_00414800
00414869  8b5c2414                  MOV EBX,dword ptr [ESP + local_160]
LAB_0041486d:
0041486d  8b3584714400              MOV ESI,dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
00414873  55                        PUSH EBP
00414874  ffd6                      CALL ESI
00414876  53                        PUSH EBX
00414877  ffd6                      CALL ESI
00414879  8b8c2478010000            MOV ECX,dword ptr [ESP + local_4]
00414880  83c408                    ADD ESP,0x8
00414883  5f                        POP EDI
00414884  5e                        POP ESI
00414885  5d                        POP EBP
00414886  5b                        POP EBX
00414887  33cc                      XOR ECX,ESP
00414889  e824080300                CALL __security_check_cookie  ; __security_check_cookie
0041488e  81c464010000              ADD ESP,0x164
00414894  c3                        RET
