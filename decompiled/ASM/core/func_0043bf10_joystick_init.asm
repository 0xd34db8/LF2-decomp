; Function: joystick_init (FUN_0043bf10)
; Entry: 0x0043bf10
; Size: 427 bytes

FUN_0043bf10:
0043bf10  81eccc010000              SUB ESP,0x1cc
0043bf16  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043bf1b  33c4                      XOR EAX,ESP
0043bf1d  898424c8010000            MOV dword ptr [ESP + local_4],EAX
0043bf24  56                        PUSH ESI
0043bf25  b8ec3f4500                MOV EAX,DAT_00453fec  ; DAT_00453fec
0043bf2a  33f6                      XOR ESI,ESI
0043bf2c  8d642400                  LEA ESP,[ESP]
LAB_0043bf30:
0043bf30  8a4807                    MOV CL,byte ptr [EAX + 0x7]  ; DAT_00453ff3, DAT_00454023
0043bf33  884806                    MOV byte ptr [EAX + 0x6],CL  ; DAT_00453ff2, DAT_00454022
0043bf36  884805                    MOV byte ptr [EAX + 0x5],CL  ; DAT_00453ff1, DAT_00454021
0043bf39  884804                    MOV byte ptr [EAX + 0x4],CL  ; DAT_00453ff0, DAT_00454020
0043bf3c  33c9                      XOR ECX,ECX
0043bf3e  8970e4                    MOV dword ptr [EAX + -0x1c],ESI  ; DAT_00453fd0, DAT_00454000
0043bf41  8930                      MOV dword ptr [EAX],ESI  ; DAT_00453fec, DAT_0045401c
0043bf43  8970fc                    MOV dword ptr [EAX + -0x4],ESI  ; DAT_00453fe8, DAT_00454018
0043bf46  894808                    MOV dword ptr [EAX + 0x8],ECX  ; DAT_00453ff4, DAT_00454024
0043bf49  6689480c                  MOV word ptr [EAX + 0xc],CX  ; DAT_00453ff8, DAT_00454028
0043bf4d  83c030                    ADD EAX,0x30
0043bf50  3dac404500                CMP EAX,DAT_004540ac  ; DAT_004540ac
0043bf55  7cd9                      JL LAB_0043bf30
0043bf57  ff1534724400              CALL dword ptr [PTR_joyGetNumDevs_00447234]  ; PTR_joyGetNumDevs_00447234
0043bf5d  85c0                      TEST EAX,EAX
0043bf5f  0f8440010000              JZ LAB_0043c0a5
0043bf65  53                        PUSH EBX
0043bf66  55                        PUSH EBP
0043bf67  57                        PUSH EDI
0043bf68  6a34                      PUSH 0x34
0043bf6a  8d442414                  LEA EAX,[ESP + 0x14]
0043bf6e  56                        PUSH ESI
0043bf6f  50                        PUSH EAX
0043bf70  e82b910000                CALL memset  ; memset
0043bf75  83c40c                    ADD ESP,0xc
0043bf78  8d4c2410                  LEA ECX,[ESP + 0x10]
0043bf7c  51                        PUSH ECX
0043bf7d  56                        PUSH ESI
0043bf7e  c744241834000000          MOV dword ptr [ESP + local_1cc],0x34
0043bf86  c744241c83000000          MOV dword ptr [ESP + local_1c8],0x83
0043bf8e  ff1540724400              CALL dword ptr [PTR_joyGetPosEx_00447240]  ; PTR_joyGetPosEx_00447240
0043bf94  3da7000000                CMP EAX,0xa7
0043bf99  8b1d44724400              MOV EBX,dword ptr [PTR_joySetThreshold_00447244]  ; PTR_joySetThreshold_00447244
0043bf9f  8b2d48724400              MOV EBP,dword ptr [PTR_joySetCapture_00447248]  ; PTR_joySetCapture_00447248
0043bfa5  7474                      JZ LAB_0043c01b
0043bfa7  6a64                      PUSH 0x64
0043bfa9  56                        PUSH ESI
0043bfaa  c705d03f450001000000      MOV dword ptr [DAT_00453fd0],0x1  ; DAT_00453fd0
0043bfb4  8935d43f4500              MOV dword ptr [DAT_00453fd4],ESI  ; DAT_00453fd4
0043bfba  ffd3                      CALL EBX
0043bfbc  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0043bfc2  6a01                      PUSH 0x1
0043bfc4  6a19                      PUSH 0x19
0043bfc6  56                        PUSH ESI
0043bfc7  52                        PUSH EDX
0043bfc8  ffd5                      CALL EBP
0043bfca  6894010000                PUSH 0x194
0043bfcf  8d442448                  LEA EAX,[ESP + 0x48]
0043bfd3  50                        PUSH EAX
0043bfd4  56                        PUSH ESI
0043bfd5  ff154c724400              CALL dword ptr [PTR_joyGetDevCapsA_0044724c]  ; PTR_joyGetDevCapsA_0044724c
0043bfdb  8b442468                  MOV EAX,dword ptr [ESP + local_174]
0043bfdf  8b4c246c                  MOV ECX,dword ptr [ESP + local_170]
0043bfe3  8b742470                  MOV ESI,dword ptr [ESP + local_16c]
0043bfe7  8b7c2474                  MOV EDI,dword ptr [ESP + local_168]
0043bfeb  a3d83f4500                MOV [DAT_00453fd8],EAX  ; DAT_00453fd8
0043bff0  03c1                      ADD EAX,ECX
0043bff2  99                        CDQ
0043bff3  2bc2                      SUB EAX,EDX
0043bff5  d1f8                      SAR EAX,0x1
0043bff7  a3e83f4500                MOV [DAT_00453fe8],EAX  ; DAT_00453fe8
0043bffc  8d0437                    LEA EAX,[EDI + ESI*0x1]
0043bfff  99                        CDQ
0043c000  2bc2                      SUB EAX,EDX
0043c002  d1f8                      SAR EAX,0x1
0043c004  890de03f4500              MOV dword ptr [DAT_00453fe0],ECX  ; DAT_00453fe0
0043c00a  8935dc3f4500              MOV dword ptr [DAT_00453fdc],ESI  ; DAT_00453fdc
0043c010  893de43f4500              MOV dword ptr [DAT_00453fe4],EDI  ; DAT_00453fe4
0043c016  a3ec3f4500                MOV [DAT_00453fec],EAX  ; DAT_00453fec
LAB_0043c01b:
0043c01b  8d4c2410                  LEA ECX,[ESP + 0x10]
0043c01f  51                        PUSH ECX
0043c020  be01000000                MOV ESI,0x1
0043c025  56                        PUSH ESI
0043c026  ff1540724400              CALL dword ptr [PTR_joyGetPosEx_00447240]  ; PTR_joyGetPosEx_00447240
0043c02c  3da7000000                CMP EAX,0xa7
0043c031  746f                      JZ LAB_0043c0a2
0043c033  6a64                      PUSH 0x64
0043c035  56                        PUSH ESI
0043c036  893500404500              MOV dword ptr [DAT_00454000],ESI  ; DAT_00454000
0043c03c  893504404500              MOV dword ptr [DAT_00454004],ESI  ; DAT_00454004
0043c042  ffd3                      CALL EBX
0043c044  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0043c04a  56                        PUSH ESI
0043c04b  6a19                      PUSH 0x19
0043c04d  56                        PUSH ESI
0043c04e  52                        PUSH EDX
0043c04f  ffd5                      CALL EBP
0043c051  6894010000                PUSH 0x194
0043c056  8d442448                  LEA EAX,[ESP + 0x48]
0043c05a  50                        PUSH EAX
0043c05b  56                        PUSH ESI
0043c05c  ff154c724400              CALL dword ptr [PTR_joyGetDevCapsA_0044724c]  ; PTR_joyGetDevCapsA_0044724c
0043c062  8b442468                  MOV EAX,dword ptr [ESP + local_174]
0043c066  8b4c246c                  MOV ECX,dword ptr [ESP + local_170]
0043c06a  8b742470                  MOV ESI,dword ptr [ESP + local_16c]
0043c06e  8b7c2474                  MOV EDI,dword ptr [ESP + local_168]
0043c072  a308404500                MOV [DAT_00454008],EAX  ; DAT_00454008
0043c077  03c1                      ADD EAX,ECX
0043c079  99                        CDQ
0043c07a  2bc2                      SUB EAX,EDX
0043c07c  d1f8                      SAR EAX,0x1
0043c07e  a318404500                MOV [DAT_00454018],EAX  ; DAT_00454018
0043c083  8d0437                    LEA EAX,[EDI + ESI*0x1]
0043c086  99                        CDQ
0043c087  2bc2                      SUB EAX,EDX
0043c089  d1f8                      SAR EAX,0x1
0043c08b  890d10404500              MOV dword ptr [DAT_00454010],ECX  ; DAT_00454010
0043c091  89350c404500              MOV dword ptr [DAT_0045400c],ESI  ; DAT_0045400c
0043c097  893d14404500              MOV dword ptr [DAT_00454014],EDI  ; DAT_00454014
0043c09d  a31c404500                MOV [DAT_0045401c],EAX  ; DAT_0045401c
LAB_0043c0a2:
0043c0a2  5f                        POP EDI
0043c0a3  5d                        POP EBP
0043c0a4  5b                        POP EBX
LAB_0043c0a5:
0043c0a5  8b8c24cc010000            MOV ECX,dword ptr [ESP + local_4]
0043c0ac  5e                        POP ESI
0043c0ad  33cc                      XOR ECX,ESP
0043c0af  e8fe8f0000                CALL __security_check_cookie  ; __security_check_cookie
0043c0b4  81c4cc010000              ADD ESP,0x1cc
0043c0ba  c3                        RET
