; Function: net_async_socket_msg (FUN_00402ec0)
; Entry: 0x00402ec0
; Size: 680 bytes

FUN_00402ec0:
00402ec0  81eca4000000              SUB ESP,0xa4
00402ec6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00402ecb  33c4                      XOR EAX,ESP
00402ecd  898424a0000000            MOV dword ptr [ESP + local_4],EAX
00402ed4  0fb78424b0000000          MOVZX EAX,word ptr [ESP + Stack[0xc]]
00402edc  83c0ff                    ADD EAX,-0x1
00402edf  83f81f                    CMP EAX,0x1f
00402ee2  0f8772020000              JA caseD_2  ; caseD_2
00402ee8  0fb68084314000            MOVZX EAX,byte ptr [EAX + 0x403184]  ; PTR_caseD_2_00403180+3
switchD:
00402eef  ff248570314000            JMP dword ptr [EAX*0x4 + switchdataD_00403170]  ; caseD_1, caseD_2, caseD_8, caseD_10, caseD_20, switchdataD_00403170, str="81@"
caseD_8:
00402ef6  8b0db4f14400              MOV ECX,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00402efc  6a00                      PUSH 0x0
00402efe  6a00                      PUSH 0x0
00402f00  51                        PUSH ECX
00402f01  c605aff1440002            MOV byte ptr [DAT_0044f1af],0x2  ; DAT_0044f1af
00402f08  e8c5c40300                CALL accept  ; accept
00402f0d  83f8ff                    CMP EAX,-0x1
00402f10  a36cf44400                MOV [DAT_0044f46c],EAX  ; DAT_0044f46c
00402f15  7540                      JNZ LAB_00402f57
00402f17  6a00                      PUSH 0x0
00402f19  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402f1e  6810794400                PUSH s_Accpet()_Error_00447910  ; s_Accpet()_Error_00447910, str="Accpet() Error"
00402f23  6a00                      PUSH 0x0
00402f25  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402f2b  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00402f31  52                        PUSH EDX
00402f32  e87dc40300                CALL closesocket  ; closesocket
00402f37  a1b4f14400                MOV EAX,[DAT_0044f1b4]  ; DAT_0044f1b4
00402f3c  50                        PUSH EAX
00402f3d  e872c40300                CALL closesocket  ; closesocket
00402f42  8b8c24a0000000            MOV ECX,dword ptr [ESP + local_4]
00402f49  33cc                      XOR ECX,ESP
00402f4b  e862210400                CALL __security_check_cookie  ; __security_check_cookie
00402f50  81c4a4000000              ADD ESP,0xa4
00402f56  c3                        RET
LAB_00402f57:
00402f57  8b0db4f14400              MOV ECX,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00402f5d  55                        PUSH EBP
00402f5e  56                        PUSH ESI
00402f5f  57                        PUSH EDI
00402f60  51                        PUSH ECX
00402f61  e84ec40300                CALL closesocket  ; closesocket
00402f66  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00402f6c  6a00                      PUSH 0x0
00402f6e  6a0e                      PUSH 0xe
00402f70  6800794400                PUSH s_u_can_connect_00447900  ; s_u_can_connect_00447900, str="u can connect"
00402f75  52                        PUSH EDX
00402f76  e851c40300                CALL send  ; send
00402f7b  6a4d                      PUSH 0x4d
00402f7d  8d442410                  LEA EAX,[ESP + 0x10]
00402f81  6a00                      PUSH 0x0
00402f83  50                        PUSH EAX
00402f84  e817210400                CALL memset  ; memset
00402f89  8b2d98704400              MOV EBP,dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00402f8f  83c40c                    ADD ESP,0xc
00402f92  68b80b0000                PUSH 0xbb8
00402f97  ffd5                      CALL EBP
00402f99  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00402f9f  6a00                      PUSH 0x0
00402fa1  6a4d                      PUSH 0x4d
00402fa3  8d4c2414                  LEA ECX,[ESP + 0x14]
00402fa7  51                        PUSH ECX
00402fa8  52                        PUSH EDX
00402fa9  e818c40300                CALL recv  ; recv
00402fae  68f4010000                PUSH 0x1f4
00402fb3  ffd5                      CALL EBP
00402fb5  b913000000                MOV ECX,0x13
00402fba  beb0784400                MOV ESI,s_11110000000000000000000000000000_004478b0  ; s_11110000000000000000000000000000_004478b0, str="1111000000000000000000000000000000000000000000000000000000000000000000000000"
00402fbf  8d7c245c                  LEA EDI,[ESP + 0x5c]
00402fc3  f3a5                      MOVSD.REP ES:EDI,ESI  ; s_11110000000000000000000000000000_004478b0, str="1111000000000000000000000000000000000000000000000000000000000000000000000000", s_00000000000000000000000000000000_004478b0+4
00402fc5  6a2d                      PUSH 0x2d
00402fc7  8d842480000000            LEA EAX,[ESP + 0x80]
00402fce  6a5f                      PUSH 0x5f
00402fd0  50                        PUSH EAX
00402fd1  a4                        MOVSB ES:EDI,ESI  ; s_00000000000000000000000000000000_004478b0+4
00402fd2  e8c9200400                CALL memset  ; memset
00402fd7  83c40c                    ADD ESP,0xc
00402fda  33f6                      XOR ESI,ESI
00402fdc  8d642400                  LEA ESP,[ESP]
LAB_00402fe0:
00402fe0  8d86c0fc4400              LEA EAX,[ESI + DAT_0044fcc0]  ; DAT_0044fcc0
00402fe6  8bce                      MOV ECX,ESI
00402fe8  2bc8                      SUB ECX,EAX
00402fea  8d540c7c                  LEA EDX,[ESP + ECX*0x1 + 0x7c]
00402fee  8bff                      MOV EDI,EDI
LAB_00402ff0:
00402ff0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
00402ff2  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
00402ff5  83c001                    ADD EAX,0x1
00402ff8  84c9                      TEST CL,CL
00402ffa  75f4                      JNZ LAB_00402ff0
00402ffc  83c60b                    ADD ESI,0xb
00402fff  83fe2c                    CMP ESI,0x2c
00403002  7cdc                      JL LAB_00402fe0
00403004  33c0                      XOR EAX,EAX
LAB_00403006:
00403006  807c047c00                CMP byte ptr [ESP + EAX*0x1 + local_33],0x0
0040300b  7505                      JNZ LAB_00403012
0040300d  c644047c5f                MOV byte ptr [ESP + EAX*0x1 + local_33],0x5f
LAB_00403012:
00403012  83c001                    ADD EAX,0x1
00403015  83f82c                    CMP EAX,0x2c
00403018  7cec                      JL LAB_00403006
0040301a  a16cf44400                MOV EAX,[DAT_0044f46c]  ; DAT_0044f46c
0040301f  6a00                      PUSH 0x0
00403021  6a4d                      PUSH 0x4d
00403023  8d542464                  LEA EDX,[ESP + 0x64]
00403027  52                        PUSH EDX
00403028  50                        PUSH EAX
00403029  c68424b800000000          MOV byte ptr [ESP + local_8],0x0
00403031  e896c30300                CALL send  ; send
00403036  68f4010000                PUSH 0x1f4
0040303b  ffd5                      CALL EBP
0040303d  8b0d6cf44400              MOV ECX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00403043  6a00                      PUSH 0x0
00403045  68b90b0000                PUSH 0xbb9
0040304a  6890ff4400                PUSH DAT_0044ff90  ; DAT_0044ff90
0040304f  51                        PUSH ECX
00403050  e877c30300                CALL send  ; send
00403055  5f                        POP EDI
00403056  b031                      MOV AL,0x31
00403058  5e                        POP ESI
00403059  83c9ff                    OR ECX,0xffffffff
0040305c  38442404                  CMP byte ptr [ESP + local_a4],AL
00403060  c7054c0b450001000000      MOV dword ptr [DAT_00450b4c],0x1  ; DAT_00450b4c
0040306a  c705500b450002000000      MOV dword ptr [DAT_00450b50],0x2  ; DAT_00450b50
00403074  c705540b450003000000      MOV dword ptr [DAT_00450b54],0x3  ; DAT_00450b54
0040307e  c705580b450004000000      MOV dword ptr [DAT_00450b58],0x4  ; DAT_00450b58
00403088  5d                        POP EBP
00403089  7506                      JNZ LAB_00403091
0040308b  890d4c0b4500              MOV dword ptr [DAT_00450b4c],ECX  ; DAT_00450b4c
LAB_00403091:
00403091  38442401                  CMP byte ptr [ESP + local_a3],AL
00403095  7506                      JNZ LAB_0040309d
00403097  890d500b4500              MOV dword ptr [DAT_00450b50],ECX  ; DAT_00450b50
LAB_0040309d:
0040309d  38442402                  CMP byte ptr [ESP + local_a2],AL
004030a1  7506                      JNZ LAB_004030a9
004030a3  890d540b4500              MOV dword ptr [DAT_00450b54],ECX  ; DAT_00450b54
LAB_004030a9:
004030a9  38442403                  CMP byte ptr [ESP + local_a1],AL
004030ad  7506                      JNZ LAB_004030b5
004030af  890d580b4500              MOV dword ptr [DAT_00450b58],ECX  ; DAT_00450b58
LAB_004030b5:
004030b5  38442404                  CMP byte ptr [ESP + local_a0],AL
004030b9  7506                      JNZ LAB_004030c1
004030bb  890d5c0b4500              MOV dword ptr [DAT_00450b5c],ECX  ; DAT_00450b5c
LAB_004030c1:
004030c1  38442405                  CMP byte ptr [ESP + local_9f],AL
004030c5  7506                      JNZ LAB_004030cd
004030c7  890d600b4500              MOV dword ptr [DAT_00450b60],ECX  ; DAT_00450b60
LAB_004030cd:
004030cd  38442406                  CMP byte ptr [ESP + local_9e],AL
004030d1  7506                      JNZ LAB_004030d9
004030d3  890d640b4500              MOV dword ptr [DAT_00450b64],ECX  ; DAT_00450b64
LAB_004030d9:
004030d9  38442407                  CMP byte ptr [ESP + local_9d],AL
004030dd  7506                      JNZ LAB_004030e5
004030df  890d680b4500              MOV dword ptr [DAT_00450b68],ECX  ; DAT_00450b68
LAB_004030e5:
004030e5  33c0                      XOR EAX,EAX
004030e7  eb07                      JMP LAB_004030f0
LAB_004030f0:
004030f0  8a4c0420                  MOV CL,byte ptr [ESP + EAX*0x1 + local_83]
004030f4  80f95f                    CMP CL,0x5f
004030f7  8888ecfc4400              MOV byte ptr [EAX + DAT_0044fcec],CL  ; DAT_0044fcec, DAT_0044fced
004030fd  7507                      JNZ LAB_00403106
004030ff  c680ecfc440000            MOV byte ptr [EAX + DAT_0044fcec],0x0  ; DAT_0044fcec, DAT_0044fced
LAB_00403106:
00403106  83c001                    ADD EAX,0x1
00403109  83f82c                    CMP EAX,0x2c
0040310c  7ce2                      JL LAB_004030f0
0040310e  c605aef1440001            MOV byte ptr [DAT_0044f1ae],0x1  ; DAT_0044f1ae
00403115  8b8c24a0000000            MOV ECX,dword ptr [ESP + local_4]
0040311c  33cc                      XOR ECX,ESP
0040311e  e88f1f0400                CALL __security_check_cookie  ; __security_check_cookie
00403123  81c4a4000000              ADD ESP,0xa4
00403129  c3                        RET
caseD_10:
0040312a  6a00                      PUSH 0x0
0040312c  689c784400                PUSH s_Handle_Message_0044789c  ; s_Handle_Message_0044789c, str="Handle Message"
00403131  6890784400                PUSH s_FD_CONNECT_00447890  ; s_FD_CONNECT_00447890, str="FD_CONNECT"
00403136  eb1a                      JMP LAB_00403152
caseD_1:
00403138  6a00                      PUSH 0x0
0040313a  689c784400                PUSH s_Handle_Message_0044789c  ; s_Handle_Message_0044789c, str="Handle Message"
0040313f  6888784400                PUSH s_FD_READ_00447888  ; s_FD_READ_00447888, str="FD_READ"
00403144  eb0c                      JMP LAB_00403152
caseD_20:
00403146  6a00                      PUSH 0x0
00403148  689c784400                PUSH s_Handle_Message_0044789c  ; s_Handle_Message_0044789c, str="Handle Message"
0040314d  687c784400                PUSH s_FD_CLOSE_0044787c  ; s_FD_CLOSE_0044787c, str="FD_CLOSE"
LAB_00403152:
00403152  6a00                      PUSH 0x0
00403154  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
caseD_2:
caseD_3:
caseD_4:
caseD_5:
caseD_6:
caseD_7:
caseD_9:
caseD_a:
caseD_b:
caseD_c:
caseD_d:
caseD_e:
caseD_f:
caseD_11:
caseD_12:
caseD_13:
caseD_14:
caseD_15:
caseD_16:
caseD_17:
caseD_18:
caseD_19:
caseD_1a:
caseD_1b:
caseD_1c:
caseD_1d:
caseD_1e:
caseD_1f:
0040315a  8b8c24a0000000            MOV ECX,dword ptr [ESP + local_4]
00403161  33cc                      XOR ECX,ESP
00403163  e84a1f0400                CALL __security_check_cookie  ; __security_check_cookie
00403168  81c4a4000000              ADD ESP,0xa4
0040316e  c3                        RET
