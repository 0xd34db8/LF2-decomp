; Function: ddraw_create_fake_flipper (FUN_00401110)
; Entry: 0x00401110
; Size: 187 bytes

FUN_00401110:
00401110  83ec6c                    SUB ESP,0x6c
00401113  8b4c2474                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00401117  56                        PUSH ESI
00401118  8b742474                  MOV ESI,dword ptr [ESP + Stack[0x4]]
0040111c  8b06                      MOV EAX,dword ptr [ESI]
0040111e  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
00401121  57                        PUSH EDI
00401122  6a00                      PUSH 0x0
00401124  51                        PUSH ECX
00401125  8d542410                  LEA EDX,[ESP + 0x10]
00401129  52                        PUSH EDX
0040112a  56                        PUSH ESI
0040112b  c74424186c000000          MOV dword ptr [ESP + local_6c],0x6c
00401133  c744241c01000000          MOV dword ptr [ESP + local_68],0x1
0040113b  c784248000000000020000    MOV dword ptr [ESP + local_4],0x200
00401146  ffd0                      CALL EAX
00401148  8bf8                      MOV EDI,EAX
0040114a  85ff                      TEST EDI,EDI
0040114c  7d13                      JGE LAB_00401161
0040114e  68cc734400                PUSH s_DDCreateFakeFlipper:_Couldn't_cr_004473cc  ; s_DDCreateFakeFlipper:_Couldn't_cr_004473cc, str="DDCreateFakeFlipper: Couldn't create primary.\n"
00401153  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
00401159  8bc7                      MOV EAX,EDI
0040115b  5f                        POP EDI
0040115c  5e                        POP ESI
0040115d  83c46c                    ADD ESP,0x6c
00401160  c3                        RET
LAB_00401161:
00401161  8b0d8cd74400              MOV ECX,dword ptr [DAT_0044d78c]  ; DAT_0044d78c
00401167  8b1590d74400              MOV EDX,dword ptr [DAT_0044d790]  ; DAT_0044d790
0040116d  8b06                      MOV EAX,dword ptr [ESI]
0040116f  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
00401172  6a00                      PUSH 0x0
00401174  894c2418                  MOV dword ptr [ESP + 0x18],ECX
00401178  8b8c2484000000            MOV ECX,dword ptr [ESP + 0x84]
0040117f  89542414                  MOV dword ptr [ESP + 0x14],EDX
00401183  51                        PUSH ECX
00401184  8d542410                  LEA EDX,[ESP + 0x10]
00401188  52                        PUSH EDX
00401189  56                        PUSH ESI
0040118a  c744241c07000000          MOV dword ptr [ESP + 0x1c],0x7
00401192  c784248000000040000000    MOV dword ptr [ESP + 0x80],0x40
0040119d  ffd0                      CALL EAX
0040119f  8bf0                      MOV ESI,EAX
004011a1  85f6                      TEST ESI,ESI
004011a3  7d13                      JGE LAB_004011b8
004011a5  6898734400                PUSH s_DDCreateFakeFlipper:_Couldn't_cr_00447398  ; s_DDCreateFakeFlipper:_Couldn't_cr_00447398, str="DDCreateFakeFlipper: Couldn't create backbuffer.\n"
004011aa  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
004011b0  5f                        POP EDI
004011b1  8bc6                      MOV EAX,ESI
004011b3  5e                        POP ESI
004011b4  83c46c                    ADD ESP,0x6c
004011b7  c3                        RET
LAB_004011b8:
004011b8  686c734400                PUSH s_DDCreateFakeFlipper:_Using_fake_f_0044736c  ; s_DDCreateFakeFlipper:_Using_fake_f_0044736c, str="DDCreateFakeFlipper: Using fake flipper.\n"
004011bd  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
004011c3  5f                        POP EDI
004011c4  8bc6                      MOV EAX,ESI
004011c6  5e                        POP ESI
004011c7  83c46c                    ADD ESP,0x6c
004011ca  c3                        RET
