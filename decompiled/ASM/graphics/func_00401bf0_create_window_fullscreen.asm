; Function: create_window_fullscreen (FUN_00401bf0)
; Entry: 0x00401bf0
; Size: 150 bytes

FUN_00401bf0:
00401bf0  83ec28                    SUB ESP,0x28
00401bf3  8b442430                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00401bf7  56                        PUSH ESI
00401bf8  8b742430                  MOV ESI,dword ptr [ESP + Stack[0x4]]
00401bfc  68007f0000                PUSH 0x7f00
00401c01  56                        PUSH ESI
00401c02  c744240c03000000          MOV dword ptr [ESP + local_28],0x3
00401c0a  89442410                  MOV dword ptr [ESP + local_24],EAX
00401c0e  c744241400000000          MOV dword ptr [ESP + local_20],0x0
00401c16  c744241800000000          MOV dword ptr [ESP + local_1c],0x0
00401c1e  8974241c                  MOV dword ptr [ESP + local_18],ESI
00401c22  ff15e0714400              CALL dword ptr [PTR_LoadIconA_004471e0]  ; PTR_LoadIconA_004471e0
00401c28  8d4c2404                  LEA ECX,[ESP + 0x4]
00401c2c  51                        PUSH ECX
00401c2d  8944241c                  MOV dword ptr [ESP + local_14],EAX
00401c31  c744242400000000          MOV dword ptr [ESP + local_c],0x0
00401c39  c744242834764400          MOV dword ptr [ESP + local_8],s_Marti_00447634  ; s_Marti_00447634, str="Marti"
00401c41  c744242c34764400          MOV dword ptr [ESP + local_4],s_Marti_00447634  ; s_Marti_00447634, str="Marti"
00401c49  ff15d8714400              CALL dword ptr [PTR_RegisterClassA_004471d8]  ; PTR_RegisterClassA_004471d8
00401c4f  6a00                      PUSH 0x0
00401c51  56                        PUSH ESI
00401c52  8b35e4714400              MOV ESI,dword ptr [PTR_GetSystemMetrics_004471e4]  ; PTR_GetSystemMetrics_004471e4
00401c58  6a00                      PUSH 0x0
00401c5a  6a00                      PUSH 0x0
00401c5c  6a01                      PUSH 0x1
00401c5e  ffd6                      CALL ESI
00401c60  50                        PUSH EAX
00401c61  6a00                      PUSH 0x0
00401c63  ffd6                      CALL ESI
00401c65  50                        PUSH EAX
00401c66  6a00                      PUSH 0x0
00401c68  6a00                      PUSH 0x0
00401c6a  6800000080                PUSH 0x80000000
00401c6f  6820764400                PUSH s_Little_Fighter_2_00447620  ; s_Little_Fighter_2_00447620, str="Little Fighter 2"
00401c74  6834764400                PUSH s_Marti_00447634  ; s_Marti_00447634, str="Marti"
00401c79  6a08                      PUSH 0x8
00401c7b  ff15d4714400              CALL dword ptr [PTR_CreateWindowExA_004471d4]  ; PTR_CreateWindowExA_004471d4
00401c81  5e                        POP ESI
00401c82  83c428                    ADD ESP,0x28
00401c85  c3                        RET
