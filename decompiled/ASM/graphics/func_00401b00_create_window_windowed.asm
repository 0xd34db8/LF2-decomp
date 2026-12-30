; Function: create_window_windowed (FUN_00401b00)
; Entry: 0x00401b00
; Size: 233 bytes

FUN_00401b00:
00401b00  83ec28                    SUB ESP,0x28
00401b03  53                        PUSH EBX
00401b04  56                        PUSH ESI
00401b05  8b35e4714400              MOV ESI,dword ptr [PTR_GetSystemMetrics_004471e4]  ; PTR_GetSystemMetrics_004471e4
00401b0b  57                        PUSH EDI
00401b0c  6a07                      PUSH 0x7
00401b0e  ffd6                      CALL ESI
00401b10  8bf8                      MOV EDI,EAX
00401b12  6a08                      PUSH 0x8
00401b14  03ff                      ADD EDI,EDI
00401b16  ffd6                      CALL ESI
00401b18  6a08                      PUSH 0x8
00401b1a  8bd8                      MOV EBX,EAX
00401b1c  ffd6                      CALL ESI
00401b1e  6a04                      PUSH 0x4
00401b20  03d8                      ADD EBX,EAX
00401b22  ffd6                      CALL ESI
00401b24  8b0d8cd74400              MOV ECX,dword ptr [DAT_0044d78c]  ; DAT_0044d78c
00401b2a  8b1590d74400              MOV EDX,dword ptr [DAT_0044d790]  ; DAT_0044d790
00401b30  8b742438                  MOV ESI,dword ptr [ESP + Stack[0x4]]
00401b34  03c3                      ADD EAX,EBX
00401b36  03cf                      ADD ECX,EDI
00401b38  03d0                      ADD EDX,EAX
00401b3a  8b44243c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00401b3e  68007f0000                PUSH 0x7f00
00401b43  33ff                      XOR EDI,EDI
00401b45  56                        PUSH ESI
00401b46  890d14d04400              MOV dword ptr [DAT_0044d014],ECX  ; DAT_0044d014
00401b4c  891518d04400              MOV dword ptr [DAT_0044d018],EDX  ; DAT_0044d018
00401b52  c744241403000000          MOV dword ptr [ESP + local_28],0x3
00401b5a  89442418                  MOV dword ptr [ESP + local_24],EAX
00401b5e  897c241c                  MOV dword ptr [ESP + local_20],EDI
00401b62  897c2420                  MOV dword ptr [ESP + local_1c],EDI
00401b66  89742424                  MOV dword ptr [ESP + local_18],ESI
00401b6a  ff15e0714400              CALL dword ptr [PTR_LoadIconA_004471e0]  ; PTR_LoadIconA_004471e0
00401b70  68007f0000                PUSH 0x7f00
00401b75  57                        PUSH EDI
00401b76  89442428                  MOV dword ptr [ESP + local_14],EAX
00401b7a  ff15dc714400              CALL dword ptr [PTR_LoadCursorA_004471dc]  ; PTR_LoadCursorA_004471dc
00401b80  8d4c240c                  LEA ECX,[ESP + 0xc]
00401b84  bb34764400                MOV EBX,s_Marti_00447634  ; s_Marti_00447634, str="Marti"
00401b89  51                        PUSH ECX
00401b8a  89442428                  MOV dword ptr [ESP + local_10],EAX
00401b8e  897c242c                  MOV dword ptr [ESP + local_c],EDI
00401b92  895c2430                  MOV dword ptr [ESP + local_8],EBX  ; s_Marti_00447634, str="Marti"
00401b96  895c2434                  MOV dword ptr [ESP + local_4],EBX  ; s_Marti_00447634, str="Marti"
00401b9a  ff15d8714400              CALL dword ptr [PTR_RegisterClassA_004471d8]  ; PTR_RegisterClassA_004471d8
00401ba0  8b1518d04400              MOV EDX,dword ptr [DAT_0044d018]  ; DAT_0044d018
00401ba6  a114d04400                MOV EAX,[DAT_0044d014]  ; DAT_0044d014
00401bab  57                        PUSH EDI
00401bac  56                        PUSH ESI
00401bad  57                        PUSH EDI
00401bae  57                        PUSH EDI
00401baf  52                        PUSH EDX
00401bb0  50                        PUSH EAX
00401bb1  6a05                      PUSH 0x5
00401bb3  6800000080                PUSH 0x80000000
00401bb8  680000cb10                PUSH 0x10cb0000
00401bbd  6820764400                PUSH s_Little_Fighter_2_00447620  ; s_Little_Fighter_2_00447620, str="Little Fighter 2"
00401bc2  53                        PUSH EBX  ; s_Marti_00447634, str="Marti"
00401bc3  57                        PUSH EDI
00401bc4  ff15d4714400              CALL dword ptr [PTR_CreateWindowExA_004471d4]  ; PTR_CreateWindowExA_004471d4
00401bca  8bf0                      MOV ESI,EAX
00401bcc  3bf7                      CMP ESI,EDI
00401bce  7509                      JNZ LAB_00401bd9
00401bd0  5f                        POP EDI
00401bd1  5e                        POP ESI
00401bd2  33c0                      XOR EAX,EAX
00401bd4  5b                        POP EBX
00401bd5  83c428                    ADD ESP,0x28
00401bd8  c3                        RET
LAB_00401bd9:
00401bd9  56                        PUSH ESI
00401bda  ff15d0714400              CALL dword ptr [PTR_UpdateWindow_004471d0]  ; PTR_UpdateWindow_004471d0
00401be0  5f                        POP EDI
00401be1  8bc6                      MOV EAX,ESI
00401be3  5e                        POP ESI
00401be4  5b                        POP EBX
00401be5  83c428                    ADD ESP,0x28
00401be8  c3                        RET
