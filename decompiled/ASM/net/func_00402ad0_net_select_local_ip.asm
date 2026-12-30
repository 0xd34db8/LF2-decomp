; Function: net_select_local_ip (FUN_00402ad0)
; Entry: 0x00402ad0
; Size: 138 bytes

FUN_00402ad0:
00402ad0  81ec04040000              SUB ESP,0x404
00402ad6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00402adb  33c4                      XOR EAX,ESP
00402add  89842400040000            MOV dword ptr [ESP + local_4],EAX
00402ae4  53                        PUSH EBX
00402ae5  8b9c240c040000            MOV EBX,dword ptr [ESP + Stack[0x4]]
00402aec  55                        PUSH EBP
00402aed  56                        PUSH ESI
00402aee  57                        PUSH EDI
00402aef  33ff                      XOR EDI,EDI
00402af1  393b                      CMP dword ptr [EBX],EDI
00402af3  7446                      JZ LAB_00402b3b
00402af5  8b2d74714400              MOV EBP,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00402afb  8bc3                      MOV EAX,EBX
00402afd  8d4900                    LEA ECX,[ECX]
LAB_00402b00:
00402b00  8b00                      MOV EAX,dword ptr [EAX]
00402b02  8b30                      MOV ESI,dword ptr [EAX]
00402b04  6a00                      PUSH 0x0
00402b06  e885c80300                CALL htons  ; htons
00402b0b  56                        PUSH ESI
00402b0c  e879c80300                CALL inet_ntoa  ; inet_ntoa
00402b11  50                        PUSH EAX
00402b12  8d4c2414                  LEA ECX,[ESP + 0x14]
00402b16  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00402b1b  51                        PUSH ECX
00402b1c  ffd5                      CALL EBP
00402b1e  8d54241c                  LEA EDX,[ESP + 0x1c]
00402b22  52                        PUSH EDX
00402b23  e838ffffff                CALL FUN_00402a60  ; FUN_00402a60
00402b28  83c410                    ADD ESP,0x10
00402b2b  85c0                      TEST EAX,EAX
00402b2d  7527                      JNZ LAB_00402b56
00402b2f  83c701                    ADD EDI,0x1
00402b32  833cbb00                  CMP dword ptr [EBX + EDI*0x4],0x0
00402b36  8d04bb                    LEA EAX,[EBX + EDI*0x4]
00402b39  75c5                      JNZ LAB_00402b00
LAB_00402b3b:
00402b3b  33c0                      XOR EAX,EAX
LAB_00402b3d:
00402b3d  8b8c2410040000            MOV ECX,dword ptr [ESP + local_4]
00402b44  5f                        POP EDI
00402b45  5e                        POP ESI
00402b46  5d                        POP EBP
00402b47  5b                        POP EBX
00402b48  33cc                      XOR ECX,ESP
00402b4a  e863250400                CALL __security_check_cookie  ; __security_check_cookie
00402b4f  81c404040000              ADD ESP,0x404
00402b55  c3                        RET
LAB_00402b56:
00402b56  8bc7                      MOV EAX,EDI
00402b58  ebe3                      JMP LAB_00402b3d
