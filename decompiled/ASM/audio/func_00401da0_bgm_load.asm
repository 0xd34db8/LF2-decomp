; Function: bgm_load (FUN_00401da0)
; Entry: 0x00401da0
; Size: 230 bytes

FUN_00401da0:
00401da0  81ec08010000              SUB ESP,0x108
00401da6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00401dab  33c4                      XOR EAX,ESP
00401dad  89842404010000            MOV dword ptr [ESP + local_4],EAX
00401db4  53                        PUSH EBX
00401db5  55                        PUSH EBP
00401db6  8bac2414010000            MOV EBP,dword ptr [ESP + Stack[0x4]]
00401dbd  56                        PUSH ESI
00401dbe  57                        PUSH EDI
00401dbf  6838ef4400                PUSH DAT_0044ef38  ; DAT_0044ef38
00401dc4  8d442414                  LEA EAX,[ESP + 0x14]
00401dc8  683c764400                PUSH s_%s\graph.log_0044763c  ; s_%s\graph.log_0044763c, str="%s\\graph.log"
00401dcd  50                        PUSH EAX
00401dce  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00401dd4  83c40c                    ADD ESP,0xc
00401dd7  6a00                      PUSH 0x0
00401dd9  6880000000                PUSH 0x80
00401dde  6a02                      PUSH 0x2
00401de0  6a00                      PUSH 0x0
00401de2  6a00                      PUSH 0x0
00401de4  6800000040                PUSH 0x40000000
00401de9  8d4c2428                  LEA ECX,[ESP + 0x28]
00401ded  51                        PUSH ECX
00401dee  ff1594704400              CALL dword ptr [PTR_CreateFileA_00447094]  ; PTR_CreateFileA_00447094
00401df4  8bd8                      MOV EBX,EAX
00401df6  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401dfb  8b10                      MOV EDX,dword ptr [EAX]
00401dfd  53                        PUSH EBX
00401dfe  50                        PUSH EAX
00401dff  8b423c                    MOV EAX,dword ptr [EDX + 0x3c]
00401e02  ffd0                      CALL EAX
00401e04  8bc5                      MOV EAX,EBP
00401e06  8d7001                    LEA ESI,[EAX + 0x1]
00401e09  8da42400000000            LEA ESP,[ESP]
LAB_00401e10:
00401e10  8a08                      MOV CL,byte ptr [EAX]
00401e12  83c001                    ADD EAX,0x1
00401e15  84c9                      TEST CL,CL
00401e17  75f7                      JNZ LAB_00401e10
00401e19  2bc6                      SUB EAX,ESI
00401e1b  8d7001                    LEA ESI,[EAX + 0x1]
00401e1e  33c9                      XOR ECX,ECX
00401e20  8bc6                      MOV EAX,ESI
00401e22  ba02000000                MOV EDX,0x2
00401e27  f7e2                      MUL EDX
00401e29  0f90c1                    SETO CL
00401e2c  f7d9                      NEG ECX
00401e2e  0bc8                      OR ECX,EAX
00401e30  51                        PUSH ECX
00401e31  e892320400                CALL operator_new[]  ; operator_new[]
00401e36  83c404                    ADD ESP,0x4
00401e39  56                        PUSH ESI
00401e3a  8bf8                      MOV EDI,EAX
00401e3c  57                        PUSH EDI
00401e3d  6aff                      PUSH -0x1
00401e3f  55                        PUSH EBP
00401e40  6a00                      PUSH 0x0
00401e42  6a00                      PUSH 0x0
00401e44  ff1590704400              CALL dword ptr [PTR_MultiByteToWideChar_00447090]  ; PTR_MultiByteToWideChar_00447090
00401e4a  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401e4f  8b08                      MOV ECX,dword ptr [EAX]
00401e51  8b5134                    MOV EDX,dword ptr [ECX + 0x34]
00401e54  6a00                      PUSH 0x0
00401e56  57                        PUSH EDI
00401e57  50                        PUSH EAX
00401e58  ffd2                      CALL EDX
00401e5a  53                        PUSH EBX
00401e5b  8bf0                      MOV ESI,EAX
00401e5d  ff158c704400              CALL dword ptr [PTR_CloseHandle_0044708c]  ; PTR_CloseHandle_0044708c
00401e63  8b8c2414010000            MOV ECX,dword ptr [ESP + 0x114]
00401e6a  33c0                      XOR EAX,EAX
00401e6c  85f6                      TEST ESI,ESI
00401e6e  5f                        POP EDI
00401e6f  0f9dc0                    SETGE AL
00401e72  5e                        POP ESI
00401e73  5d                        POP EBP
00401e74  5b                        POP EBX
00401e75  33cc                      XOR ECX,ESP
00401e77  83e801                    SUB EAX,0x1
00401e7a  e833320400                CALL __security_check_cookie  ; __security_check_cookie
00401e7f  81c408010000              ADD ESP,0x108
00401e85  c3                        RET
