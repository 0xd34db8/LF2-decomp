; Function: ddraw_create_init (FUN_00401000)
; Entry: 0x00401000
; Size: 142 bytes

FUN_00401000:
00401000  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00401004  56                        PUSH ESI
00401005  8b742408                  MOV ESI,dword ptr [ESP + Stack[0x4]]
00401009  6a00                      PUSH 0x0
0040100b  56                        PUSH ESI
0040100c  50                        PUSH EAX
0040100d  e86ce30300                CALL DirectDrawCreate  ; DirectDrawCreate
00401012  85c0                      TEST EAX,EAX
00401014  7c2d                      JL LAB_00401043
00401016  837c241400                CMP dword ptr [ESP + Stack[0x10]],0x0
0040101b  744f                      JZ LAB_0040106c
0040101d  8b06                      MOV EAX,dword ptr [ESI]
0040101f  8b542410                  MOV EDX,dword ptr [ESP + Stack[0xc]]
00401023  8b08                      MOV ECX,dword ptr [EAX]
00401025  57                        PUSH EDI
00401026  6a11                      PUSH 0x11
00401028  52                        PUSH EDX
00401029  50                        PUSH EAX
0040102a  8b4150                    MOV EAX,dword ptr [ECX + 0x50]
0040102d  ffd0                      CALL EAX
0040102f  8bf8                      MOV EDI,EAX
00401031  85ff                      TEST EDI,EDI
00401033  7d10                      JGE LAB_00401045
00401035  6840734400                PUSH s_DDStartup:_Couldn't_set_exclusiv_00447340  ; s_DDStartup:_Couldn't_set_exclusiv_00447340, str="DDStartup: Couldn't set exclusive mode.\n"
0040103a  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
00401040  8bc7                      MOV EAX,EDI
00401042  5f                        POP EDI
LAB_00401043:
00401043  5e                        POP ESI
00401044  c3                        RET
LAB_00401045:
00401045  6818734400                PUSH s_DDStartup:_Setting_exclusive_mod_00447318  ; s_DDStartup:_Setting_exclusive_mod_00447318, str="DDStartup: Setting exclusive mode...\n"
0040104a  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
00401050  8b1590d74400              MOV EDX,dword ptr [DAT_0044d790]  ; DAT_0044d790
00401056  8b36                      MOV ESI,dword ptr [ESI]
00401058  a18cd74400                MOV EAX,[DAT_0044d78c]  ; DAT_0044d78c
0040105d  8b0e                      MOV ECX,dword ptr [ESI]
0040105f  8b4954                    MOV ECX,dword ptr [ECX + 0x54]
00401062  6a08                      PUSH 0x8
00401064  52                        PUSH EDX
00401065  50                        PUSH EAX
00401066  56                        PUSH ESI
00401067  ffd1                      CALL ECX
00401069  5f                        POP EDI
0040106a  5e                        POP ESI
0040106b  c3                        RET
LAB_0040106c:
0040106c  8b36                      MOV ESI,dword ptr [ESI]
0040106e  8b442410                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00401072  8b16                      MOV EDX,dword ptr [ESI]
00401074  8b4a50                    MOV ECX,dword ptr [EDX + 0x50]
00401077  6a08                      PUSH 0x8
00401079  50                        PUSH EAX
0040107a  56                        PUSH ESI
0040107b  ffd1                      CALL ECX
0040107d  68f0724400                PUSH s_DDStartup:_Setting_windowed_mode_004472f0  ; s_DDStartup:_Setting_windowed_mode_004472f0, str="DDStartup: Setting windowed mode...\n"
00401082  8bf0                      MOV ESI,EAX
00401084  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0040108a  8bc6                      MOV EAX,ESI
0040108c  5e                        POP ESI
0040108d  c3                        RET
