; Function: control_txt (FUN_00423480)
; Entry: 0x00423480
; Size: 576 bytes

FUN_00423480:
00423480  81ec00020000              SUB ESP,0x200
00423486  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0042348b  33c4                      XOR EAX,ESP
0042348d  898424fc010000            MOV dword ptr [ESP + local_4],EAX
00423494  53                        PUSH EBX
00423495  55                        PUSH EBP
00423496  56                        PUSH ESI
00423497  57                        PUSH EDI
00423498  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0042349d  6880964400                PUSH s_data\control.txt_00449680  ; s_data\control.txt_00449680, str="data\\control.txt"
004234a2  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
004234a8  8b2d88714400              MOV EBP,dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
004234ae  83c408                    ADD ESP,0x8
004234b1  89442410                  MOV dword ptr [ESP + local_200],EAX
004234b5  bb70fb4400                MOV EBX,DAT_0044fb70  ; DAT_0044fb70
004234ba  8d9b00000000              LEA EBX,[EBX]  ; DAT_0044fb70
LAB_004234c0:
004234c0  8bf3                      MOV ESI,EBX
004234c2  bf0b000000                MOV EDI,0xb
004234c7  eb07                      JMP LAB_004234d0
LAB_004234d0:
004234d0  8b442410                  MOV EAX,dword ptr [ESP + local_200]
004234d4  56                        PUSH ESI  ; DAT_0044fb70, DAT_0044fb74
004234d5  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004234da  50                        PUSH EAX
004234db  ffd5                      CALL EBP
004234dd  83c40c                    ADD ESP,0xc
004234e0  83c604                    ADD ESI,0x4
004234e3  83ef01                    SUB EDI,0x1
004234e6  75e8                      JNZ LAB_004234d0
004234e8  83c350                    ADD EBX,0x50
004234eb  81fbb0fc4400              CMP EBX,DAT_0044fcb0  ; DAT_0044fcb0
004234f1  7ccd                      JL LAB_004234c0
004234f3  8b5c2410                  MOV EBX,dword ptr [ESP + local_200]
004234f7  68e1fc4400                PUSH DAT_0044fce1  ; DAT_0044fce1
004234fc  68d6fc4400                PUSH DAT_0044fcd6  ; DAT_0044fcd6
00423501  68cbfc4400                PUSH DAT_0044fccb  ; DAT_0044fccb
00423506  68c0fc4400                PUSH DAT_0044fcc0  ; DAT_0044fcc0
0042350b  686c964400                PUSH s_%s_%s_%s_%s_0044966c  ; s_%s_%s_%s_%s_0044966c, str="%s %s %s %s\n"
00423510  53                        PUSH EBX
00423511  ffd5                      CALL EBP
00423513  83c418                    ADD ESP,0x18
00423516  bec0fc4400                MOV ESI,DAT_0044fcc0  ; DAT_0044fcc0
0042351b  eb03                      JMP LAB_00423520
LAB_00423520:
00423520  8bc6                      MOV EAX,ESI
00423522  33c9                      XOR ECX,ECX
00423524  8d7801                    LEA EDI,[EAX + 0x1]  ; DAT_0044fcc1
LAB_00423527:
00423527  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
00423529  83c001                    ADD EAX,0x1
0042352c  84d2                      TEST DL,DL
0042352e  75f7                      JNZ LAB_00423527
00423530  2bc7                      SUB EAX,EDI
00423532  7421                      JZ LAB_00423555
LAB_00423534:
00423534  803c0e60                  CMP byte ptr [ESI + ECX*0x1],0x60  ; DAT_0044fccb, DAT_0044fccc
00423538  7504                      JNZ LAB_0042353e
0042353a  c6040e20                  MOV byte ptr [ESI + ECX*0x1],0x20  ; DAT_0044fccb, DAT_0044fccc
LAB_0042353e:
0042353e  8bc6                      MOV EAX,ESI
00423540  83c101                    ADD ECX,0x1
00423543  8d7801                    LEA EDI,[EAX + 0x1]  ; DAT_0044fccc
LAB_00423546:
00423546  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044fccb, DAT_0044fccc
00423548  83c001                    ADD EAX,0x1
0042354b  84d2                      TEST DL,DL
0042354d  75f7                      JNZ LAB_00423546
0042354f  2bc7                      SUB EAX,EDI
00423551  3bc8                      CMP ECX,EAX
00423553  72df                      JC LAB_00423534
LAB_00423555:
00423555  83c60b                    ADD ESI,0xb
00423558  81feecfc4400              CMP ESI,DAT_0044fcec  ; DAT_0044fcec
0042355e  7cc0                      JL LAB_00423520
00423560  68e80b4500                PUSH DAT_00450be8  ; DAT_00450be8
00423565  685c964400                PUSH DAT_0044965c  ; DAT_0044965c
0042356a  53                        PUSH EBX
0042356b  ffd5                      CALL EBP
0042356d  68e40b4500                PUSH DAT_00450be4  ; DAT_00450be4
00423572  685c964400                PUSH DAT_0044965c  ; DAT_0044965c
00423577  53                        PUSH EBX
00423578  ffd5                      CALL EBP
0042357a  8b359c714400              MOV ESI,dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
00423580  53                        PUSH EBX
00423581  6a64                      PUSH 0x64
00423583  6818fd4400                PUSH DAT_0044fd18  ; DAT_0044fd18
00423588  ffd6                      CALL ESI
0042358a  53                        PUSH EBX
0042358b  6a64                      PUSH 0x64
0042358d  6890f84400                PUSH DAT_0044f890  ; DAT_0044f890
00423592  ffd6                      CALL ESI
00423594  b818fd4400                MOV EAX,DAT_0044fd18  ; DAT_0044fd18
00423599  83c430                    ADD ESP,0x30
0042359c  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044fd19
0042359f  90                        NOP
LAB_004235a0:
004235a0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fd18, DAT_0044fd19
004235a2  83c001                    ADD EAX,0x1
004235a5  84c9                      TEST CL,CL
004235a7  75f7                      JNZ LAB_004235a0
004235a9  2bc2                      SUB EAX,EDX
004235ab  7439                      JZ LAB_004235e6
004235ad  b818fd4400                MOV EAX,DAT_0044fd18  ; DAT_0044fd18
004235b2  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044fd19
LAB_004235b5:
004235b5  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fd18, DAT_0044fd19
004235b7  83c001                    ADD EAX,0x1
004235ba  84c9                      TEST CL,CL
004235bc  75f7                      JNZ LAB_004235b5
004235be  2bc2                      SUB EAX,EDX
004235c0  83c0ff                    ADD EAX,-0x1
004235c3  7821                      JS LAB_004235e6
LAB_004235c5:
004235c5  8a8818fd4400              MOV CL,byte ptr [EAX + 0x44fd18]  ; DAT_0044fd17, DAT_0044fd16, DAT_0044fd18
004235cb  80f920                    CMP CL,0x20
004235ce  740a                      JZ LAB_004235da
004235d0  80f90d                    CMP CL,0xd
004235d3  7405                      JZ LAB_004235da
004235d5  80f90a                    CMP CL,0xa
004235d8  750c                      JNZ LAB_004235e6
LAB_004235da:
004235da  83e801                    SUB EAX,0x1
004235dd  c68019fd440000            MOV byte ptr [EAX + 0x44fd19],0x0  ; DAT_0044fd17, DAT_0044fd16, DAT_0044fd18
004235e4  79df                      JNS LAB_004235c5
LAB_004235e6:
004235e6  b890f84400                MOV EAX,DAT_0044f890  ; DAT_0044f890
004235eb  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044f891
004235ee  8bff                      MOV EDI,EDI
LAB_004235f0:
004235f0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044f890, DAT_0044f891
004235f2  83c001                    ADD EAX,0x1
004235f5  84c9                      TEST CL,CL
004235f7  75f7                      JNZ LAB_004235f0
004235f9  2bc2                      SUB EAX,EDX
004235fb  7439                      JZ LAB_00423636
004235fd  b890f84400                MOV EAX,DAT_0044f890  ; DAT_0044f890
00423602  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044f891
LAB_00423605:
00423605  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044f890, DAT_0044f891
00423607  83c001                    ADD EAX,0x1
0042360a  84c9                      TEST CL,CL
0042360c  75f7                      JNZ LAB_00423605
0042360e  2bc2                      SUB EAX,EDX
00423610  83c0ff                    ADD EAX,-0x1
00423613  7821                      JS LAB_00423636
LAB_00423615:
00423615  8a8890f84400              MOV CL,byte ptr [EAX + 0x44f890]  ; DAT_0044f88c+3, DAT_0044f88c+2, DAT_0044f890
0042361b  80f920                    CMP CL,0x20
0042361e  740a                      JZ LAB_0042362a
00423620  80f90d                    CMP CL,0xd
00423623  7405                      JZ LAB_0042362a
00423625  80f90a                    CMP CL,0xa
00423628  750c                      JNZ LAB_00423636
LAB_0042362a:
0042362a  83e801                    SUB EAX,0x1
0042362d  c68091f8440000            MOV byte ptr [EAX + 0x44f891],0x0  ; DAT_0044f88c+3, DAT_0044f88c+2, DAT_0044f890
00423634  79df                      JNS LAB_00423615
LAB_00423636:
00423636  53                        PUSH EBX
00423637  8b1d8c714400              MOV EBX,dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0042363d  c60500f9440000            MOV byte ptr [DAT_0044f900],0x0  ; DAT_0044f900
00423644  ffd3                      CALL EBX
00423646  83c404                    ADD ESP,0x4
00423649  85c0                      TEST EAX,EAX
0042364b  742d                      JZ LAB_0042367a
0042364d  8b6c2410                  MOV EBP,dword ptr [ESP + local_200]
LAB_00423651:
00423651  55                        PUSH EBP
00423652  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
00423658  8b8c2410020000            MOV ECX,dword ptr [ESP + local_4]
0042365f  83c404                    ADD ESP,0x4
00423662  5f                        POP EDI
00423663  5e                        POP ESI
00423664  5d                        POP EBP
00423665  5b                        POP EBX
00423666  33cc                      XOR ECX,ESP
00423668  e8451a0200                CALL __security_check_cookie  ; __security_check_cookie
0042366d  81c400020000              ADD ESP,0x200
00423673  c3                        RET
LAB_00423674:
00423674  8b359c714400              MOV ESI,dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
LAB_0042367a:
0042367a  8b6c2410                  MOV EBP,dword ptr [ESP + local_200]
0042367e  55                        PUSH EBP
0042367f  8d4c241c                  LEA ECX,[ESP + 0x1c]
00423683  6a64                      PUSH 0x64
00423685  51                        PUSH ECX
00423686  ffd6                      CALL ESI
00423688  8d442424                  LEA EAX,[ESP + 0x24]
0042368c  83c40c                    ADD ESP,0xc
0042368f  8bc8                      MOV ECX,EAX
LAB_00423691:
00423691  8a10                      MOV DL,byte ptr [EAX]
00423693  83c001                    ADD EAX,0x1
00423696  84d2                      TEST DL,DL
00423698  75f7                      JNZ LAB_00423691
0042369a  bf00f94400                MOV EDI,DAT_0044f900  ; DAT_0044f900
0042369f  2bc1                      SUB EAX,ECX
004236a1  8bf1                      MOV ESI,ECX
004236a3  83c7ff                    ADD EDI,-0x1
LAB_004236a6:
004236a6  8a4f01                    MOV CL,byte ptr [EDI + 0x1]  ; DAT_0044f900, DAT_0044f901
004236a9  83c701                    ADD EDI,0x1
004236ac  84c9                      TEST CL,CL
004236ae  75f6                      JNZ LAB_004236a6
004236b0  8bc8                      MOV ECX,EAX
004236b2  c1e902                    SHR ECX,0x2
004236b5  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044f900, DAT_0044f904, DAT_0044f901
004236b7  8bc8                      MOV ECX,EAX
004236b9  83e103                    AND ECX,0x3
004236bc  55                        PUSH EBP
004236bd  f3a4                      MOVSB.REP ES:EDI,ESI  ; DAT_0044f904, DAT_0044f905
004236bf  ffd3                      CALL EBX
004236c1  83c404                    ADD ESP,0x4
004236c4  85c0                      TEST EAX,EAX
004236c6  74ac                      JZ LAB_00423674
004236c8  eb87                      JMP LAB_00423651
