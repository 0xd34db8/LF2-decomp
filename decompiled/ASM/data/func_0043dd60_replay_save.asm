; Function: replay_save (FUN_0043dd60)
; Entry: 0x0043dd60
; Size: 405 bytes

FUN_0043dd60:
0043dd60  6aff                      PUSH -0x1
0043dd62  680c624400                PUSH LAB_0044620c
0043dd67  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0043dd6d  50                        PUSH EAX
0043dd6e  81ec88020000              SUB ESP,0x288
0043dd74  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043dd79  33c4                      XOR EAX,ESP
0043dd7b  89842484020000            MOV dword ptr [ESP + local_10],EAX
0043dd82  53                        PUSH EBX
0043dd83  55                        PUSH EBP
0043dd84  56                        PUSH ESI
0043dd85  57                        PUSH EDI
0043dd86  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043dd8b  33c4                      XOR EAX,ESP
0043dd8d  50                        PUSH EAX
0043dd8e  8d84249c020000            LEA EAX,[ESP + 0x29c]
0043dd95  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0043dd9b  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
0043dda0  8d8424a8000000            LEA EAX,[ESP + 0xa8]
0043dda7  6870a14400                PUSH s_recording\%s_0044a170  ; s_recording\%s_0044a170, str="recording\\%s"
0043ddac  50                        PUSH EAX
0043ddad  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043ddb3  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043ddb9  6800126300                PUSH Rsrc_Bitmap_MENU_CLIP3_404.ImageData[59840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[59840]
0043ddbe  6a01                      PUSH 0x1
0043ddc0  c744242800126300          MOV dword ptr [ESP + local_294],Rsrc_Bitmap_MENU_CLIP3_404.ImageData[59840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[59840]
0043ddc8  ff15b0714400              CALL dword ptr [PTR_calloc_004471b0]  ; PTR_calloc_004471b0
0043ddce  83c414                    ADD ESP,0x14
0043ddd1  68180e6300                PUSH Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]
0043ddd6  56                        PUSH ESI
0043ddd7  8d4c241c                  LEA ECX,[ESP + 0x1c]
0043dddb  8be8                      MOV EBP,EAX
0043dddd  51                        PUSH ECX
0043ddde  55                        PUSH EBP
0043dddf  e8cc160000                CALL FUN_0043f4b0  ; FUN_0043f4b0
0043dde4  b8a0d74400                MOV EAX,DAT_0044d7a0  ; DAT_0044d7a0
0043dde9  33ff                      XOR EDI,EDI
0043ddeb  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044d7a1
0043ddee  8bff                      MOV EDI,EDI
LAB_0043ddf0:
0043ddf0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044d7a0, DAT_0044d7a1
0043ddf2  83c001                    ADD EAX,0x1
0043ddf5  84c9                      TEST CL,CL
0043ddf7  75f7                      JNZ LAB_0043ddf0
0043ddf9  2bc2                      SUB EAX,EDX
0043ddfb  7452                      JZ LAB_0043de4f
0043ddfd  b8a0d74400                MOV EAX,DAT_0044d7a0  ; DAT_0044d7a0
0043de02  2bc5                      SUB EAX,EBP
0043de04  8bcd                      MOV ECX,EBP
0043de06  89442418                  MOV dword ptr [ESP + local_290],EAX
0043de0a  eb08                      JMP LAB_0043de14
LAB_0043de10:
0043de10  8b442418                  MOV EAX,dword ptr [ESP + local_290]
LAB_0043de14:
0043de14  3b7c2414                  CMP EDI,dword ptr [ESP + local_294]
0043de18  7335                      JNC LAB_0043de4f
0043de1a  8a0408                    MOV AL,byte ptr [EAX + ECX*0x1]
0043de1d  8a11                      MOV DL,byte ptr [ECX]
0043de1f  0fbef0                    MOVSX ESI,AL
0043de22  02c2                      ADD AL,DL
0043de24  2c30                      SUB AL,0x30
0043de26  0fbeda                    MOVSX EBX,DL
0043de29  8801                      MOV byte ptr [ECX],AL
0043de2b  b8a0d74400                MOV EAX,DAT_0044d7a0  ; DAT_0044d7a0
0043de30  8d741ed0                  LEA ESI,[ESI + EBX*0x1 + -0x30]
0043de34  83c701                    ADD EDI,0x1
0043de37  83c101                    ADD ECX,0x1
0043de3a  8d7001                    LEA ESI,[EAX + 0x1]  ; DAT_0044d7a1
0043de3d  8d4900                    LEA ECX,[ECX]
LAB_0043de40:
0043de40  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044d7a0, DAT_0044d7a1
0043de42  83c001                    ADD EAX,0x1
0043de45  84d2                      TEST DL,DL
0043de47  75f7                      JNZ LAB_0043de40
0043de49  2bc6                      SUB EAX,ESI
0043de4b  3bf8                      CMP EDI,EAX
0043de4d  72c1                      JC LAB_0043de10
LAB_0043de4f:
0043de4f  6a01                      PUSH 0x1
0043de51  6a40                      PUSH 0x40
0043de53  6a20                      PUSH 0x20
0043de55  8d9424b0000000            LEA EDX,[ESP + 0xb0]
0043de5c  52                        PUSH EDX
0043de5d  8d4c242c                  LEA ECX,[ESP + 0x2c]
0043de61  ff15d8704400              CALL dword ptr [PTR_basic_ofstream<>_004470d8]  ; PTR_basic_ofstream<char,std::char_traits<char>_>_004470d8
0043de67  6a04                      PUSH 0x4
0043de69  8d442418                  LEA EAX,[ESP + 0x18]
0043de6d  50                        PUSH EAX
0043de6e  8d4c2424                  LEA ECX,[ESP + 0x24]
0043de72  c78424ac02000000000000    MOV dword ptr [ESP + local_8],0x0
0043de7d  ff15dc704400              CALL dword ptr [PTR_write_004470dc]  ; PTR_write_004470dc
0043de83  8b4c2414                  MOV ECX,dword ptr [ESP + local_298]
0043de87  51                        PUSH ECX
0043de88  55                        PUSH EBP
0043de89  8d4c2424                  LEA ECX,[ESP + 0x24]
0043de8d  ff15dc704400              CALL dword ptr [PTR_write_004470dc]  ; PTR_write_004470dc
0043de93  8d4c241c                  LEA ECX,[ESP + 0x1c]
0043de97  ff15e4704400              CALL dword ptr [PTR_close_004470e4]  ; PTR_close_004470e4
0043de9d  8b357c714400              MOV ESI,dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043dea3  55                        PUSH EBP
0043dea4  ffd6                      CALL ESI
0043dea6  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043deac  52                        PUSH EDX
0043dead  ffd6                      CALL ESI
0043deaf  83c408                    ADD ESP,0x8
0043deb2  8d4c241c                  LEA ECX,[ESP + 0x1c]
0043deb6  c705a888450000000000      MOV dword ptr [DAT_004588a8],0x0  ; DAT_004588a8
0043dec0  c78424a4020000ffffffff    MOV dword ptr [ESP + local_8],0xffffffff
0043decb  ff15e0704400              CALL dword ptr [PTR_`vbase_destructor'_004470e0]  ; PTR_`vbase_destructor'_004470e0
0043ded1  8b8c249c020000            MOV ECX,dword ptr [ESP + local_10]
0043ded8  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0043dedf  59                        POP ECX
0043dee0  5f                        POP EDI
0043dee1  5e                        POP ESI
0043dee2  5d                        POP EBP
0043dee3  5b                        POP EBX
0043dee4  8b8c2484020000            MOV ECX,dword ptr [ESP + local_14]
0043deeb  33cc                      XOR ECX,ESP
0043deed  e8c0710000                CALL __security_check_cookie  ; __security_check_cookie
0043def2  81c494020000              ADD ESP,0x294
0043def8  c3                        RET
