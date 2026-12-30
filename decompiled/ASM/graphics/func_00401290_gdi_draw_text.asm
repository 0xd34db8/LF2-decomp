; Function: gdi_draw_text (FUN_00401290)
; Entry: 0x00401290
; Size: 111 bytes

FUN_00401290:
00401290  56                        PUSH ESI
00401291  8b742408                  MOV ESI,dword ptr [ESP + Stack[0x4]]
00401295  8b06                      MOV EAX,dword ptr [ESI]
00401297  8b5044                    MOV EDX,dword ptr [EAX + 0x44]
0040129a  57                        PUSH EDI
0040129b  8d4c240c                  LEA ECX,[ESP + 0xc]
0040129f  51                        PUSH ECX
004012a0  56                        PUSH ESI
004012a1  ffd2                      CALL EDX
004012a3  8bf8                      MOV EDI,EAX
004012a5  85ff                      TEST EDI,EDI
004012a7  7c53                      JL LAB_004012fc
004012a9  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004012ad  8b4c240c                  MOV ECX,dword ptr [ESP + 0xc]
004012b1  53                        PUSH EBX
004012b2  50                        PUSH EAX
004012b3  51                        PUSH ECX
004012b4  ff152c704400              CALL dword ptr [PTR_SetBkColor_0044702c]  ; PTR_SetBkColor_0044702c
004012ba  8b54241c                  MOV EDX,dword ptr [ESP + 0x1c]
004012be  8b442410                  MOV EAX,dword ptr [ESP + 0x10]
004012c2  52                        PUSH EDX
004012c3  50                        PUSH EAX
004012c4  ff1534704400              CALL dword ptr [PTR_SetTextColor_00447034]  ; PTR_SetTextColor_00447034
004012ca  8b5c2414                  MOV EBX,dword ptr [ESP + 0x14]
004012ce  53                        PUSH EBX
004012cf  ff1584704400              CALL dword ptr [PTR_lstrlenA_00447084]  ; PTR_lstrlenA_00447084
004012d5  8b4c2424                  MOV ECX,dword ptr [ESP + 0x24]
004012d9  8b542420                  MOV EDX,dword ptr [ESP + 0x20]
004012dd  50                        PUSH EAX
004012de  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004012e2  53                        PUSH EBX
004012e3  51                        PUSH ECX
004012e4  52                        PUSH EDX
004012e5  50                        PUSH EAX
004012e6  ff1538704400              CALL dword ptr [PTR_TextOutA_00447038]  ; PTR_TextOutA_00447038
004012ec  8b542410                  MOV EDX,dword ptr [ESP + 0x10]
004012f0  8b0e                      MOV ECX,dword ptr [ESI]
004012f2  8b4168                    MOV EAX,dword ptr [ECX + 0x68]
004012f5  52                        PUSH EDX
004012f6  56                        PUSH ESI
004012f7  ffd0                      CALL EAX
004012f9  8bc7                      MOV EAX,EDI
004012fb  5b                        POP EBX
LAB_004012fc:
004012fc  5f                        POP EDI
004012fd  5e                        POP ESI
004012fe  c3                        RET
