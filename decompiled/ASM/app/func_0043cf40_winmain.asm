; Function: winmain (FUN_0043cf40)
; Entry: 0x0043cf40
; Size: 738 bytes

FUN_0043cf40:
0043cf40  83ec2c                    SUB ESP,0x2c
0043cf43  56                        PUSH ESI
0043cf44  57                        PUSH EDI
0043cf45  8b3d50724400              MOV EDI,dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
0043cf4b  c7052084450000000000      MOV dword ptr [DAT_00458420],0x0  ; DAT_00458420
0043cf55  ffd7                      CALL EDI
0043cf57  8bf0                      MOV ESI,EAX
0043cf59  56                        PUSH ESI
0043cf5a  ff15ec704400              CALL dword ptr [PTR_srand_004470ec]  ; PTR_srand_004470ec
0043cf60  83c404                    ADD ESP,0x4
0043cf63  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043cf68  ff15b4704400              CALL dword ptr [PTR_InitializeCriticalSection_004470b4]  ; PTR_InitializeCriticalSection_004470b4
0043cf6e  6a00                      PUSH 0x0
0043cf70  ff15b4724400              CALL dword ptr [PTR_CoInitialize_004472b4]  ; PTR_CoInitialize_004472b4
0043cf76  8b442444                  MOV EAX,dword ptr [ESP + Stack[0x10]]
0043cf7a  8b4c2438                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0043cf7e  50                        PUSH EAX
0043cf7f  51                        PUSH ECX
0043cf80  e83befffff                CALL FUN_0043bec0  ; FUN_0043bec0
0043cf85  83c408                    ADD ESP,0x8
0043cf88  85c0                      TEST EAX,EAX
0043cf8a  7508                      JNZ LAB_0043cf94
0043cf8c  5f                        POP EDI
0043cf8d  5e                        POP ESI
0043cf8e  83c42c                    ADD ESP,0x2c
0043cf91  c21000                    RET 0x10
LAB_0043cf94:
0043cf94  e807f5ffff                CALL FUN_0043c4a0  ; FUN_0043c4a0
0043cf99  85c0                      TEST EAX,EAX
0043cf9b  7412                      JZ LAB_0043cfaf
0043cf9d  e8def7ffff                CALL FUN_0043c780  ; FUN_0043c780
0043cfa2  85c0                      TEST EAX,EAX
0043cfa4  7409                      JZ LAB_0043cfaf
0043cfa6  e8b5fcffff                CALL FUN_0043cc60  ; FUN_0043cc60
0043cfab  85c0                      TEST EAX,EAX
0043cfad  7505                      JNZ LAB_0043cfb4
LAB_0043cfaf:
0043cfaf  e8dcf6ffff                CALL FUN_0043c690  ; FUN_0043c690
LAB_0043cfb4:
0043cfb4  53                        PUSH EBX
0043cfb5  55                        PUSH EBP
0043cfb6  6a00                      PUSH 0x0
0043cfb8  ff15ac714400              CALL dword ptr [PTR__time64_004471ac]  ; PTR__time64_004471ac
0043cfbe  8b1da8714400              MOV EBX,dword ptr [PTR__localtime64_004471a8]  ; PTR__localtime64_004471a8
0043cfc4  89542418                  MOV dword ptr [ESP + local_28],EDX
0043cfc8  8d542414                  LEA EDX,[ESP + 0x14]
0043cfcc  52                        PUSH EDX
0043cfcd  89442418                  MOV dword ptr [ESP + local_2c],EAX
0043cfd1  ffd3                      CALL EBX
0043cfd3  8b08                      MOV ECX,dword ptr [EAX]
0043cfd5  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0043cfd8  8b2d74714400              MOV EBP,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043cfde  51                        PUSH ECX
0043cfdf  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0043cfe2  52                        PUSH EDX
0043cfe3  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
0043cfe6  51                        PUSH ECX
0043cfe7  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0043cfea  52                        PUSH EDX
0043cfeb  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
0043cfee  83c101                    ADD ECX,0x1
0043cff1  51                        PUSH ECX
0043cff2  81c26c070000              ADD EDX,0x76c
0043cff8  52                        PUSH EDX
0043cff9  6814a04400                PUSH s_%04d/%02d/%02d/%02d/%02d/%02d_0044a014  ; s_%04d/%02d/%02d/%02d/%02d/%02d_0044a014, str="%04d/%02d/%02d/%02d/%02d/%02d"
0043cffe  68481d4500                PUSH DAT_00451d48  ; DAT_00451d48
0043d003  ffd5                      CALL EBP
0043d005  a188d74400                MOV EAX,[DAT_0044d788]  ; DAT_0044d788
0043d00a  69c080510100              IMUL EAX,EAX,0x15180
0043d010  99                        CDQ
0043d011  03442438                  ADD EAX,dword ptr [ESP + local_2c]
0043d015  1354243c                  ADC EDX,dword ptr [ESP + local_28]
0043d019  89442440                  MOV dword ptr [ESP + local_24],EAX
0043d01d  8d442440                  LEA EAX,[ESP + 0x40]
0043d021  50                        PUSH EAX
0043d022  89542448                  MOV dword ptr [ESP + local_20],EDX
0043d026  ffd3                      CALL EBX
0043d028  8b08                      MOV ECX,dword ptr [EAX]
0043d02a  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0043d02d  51                        PUSH ECX
0043d02e  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0043d031  52                        PUSH EDX
0043d032  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
0043d035  51                        PUSH ECX
0043d036  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0043d039  52                        PUSH EDX
0043d03a  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
0043d03d  83c101                    ADD ECX,0x1
0043d040  51                        PUSH ECX
0043d041  81c26c070000              ADD EDX,0x76c
0043d047  52                        PUSH EDX
0043d048  6814a04400                PUSH s_%04d/%02d/%02d/%02d/%02d/%02d_0044a014  ; s_%04d/%02d/%02d/%02d/%02d/%02d_0044a014, str="%04d/%02d/%02d/%02d/%02d/%02d"
0043d04d  6850834500                PUSH DAT_00458350  ; DAT_00458350
0043d052  ffd5                      CALL EBP
0043d054  83c44c                    ADD ESP,0x4c
0043d057  6844774400                PUSH DAT_00447744  ; DAT_00447744, str="bgm\\main.wma"
0043d05c  e8bf4ffcff                CALL FUN_00402020  ; FUN_00402020
0043d061  83c404                    ADD ESP,0x4
0043d064  68007f0000                PUSH 0x7f00
0043d069  6a00                      PUSH 0x0
0043d06b  ff15dc714400              CALL dword ptr [PTR_LoadCursorA_004471dc]  ; PTR_LoadCursorA_004471dc
0043d071  50                        PUSH EAX
0043d072  ff15f8714400              CALL dword ptr [PTR_SetCursor_004471f8]  ; PTR_SetCursor_004471f8
0043d078  6800010000                PUSH 0x100
0043d07d  6a75                      PUSH 0x75
0043d07f  6878534500                PUSH DAT_00455378  ; DAT_00455378
0043d084  e817800000                CALL memset  ; memset
0043d089  e882eeffff                CALL FUN_0043bf10  ; FUN_0043bf10
0043d08e  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
0043d093  50                        PUSH EAX
0043d094  e8d748fcff                CALL FUN_00401970  ; FUN_00401970
0043d099  83c410                    ADD ESP,0x10
0043d09c  85c0                      TEST EAX,EAX
0043d09e  7515                      JNZ LAB_0043d0b5
0043d0a0  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0043d0a6  6a30                      PUSH 0x30
0043d0a8  50                        PUSH EAX
0043d0a9  683ca14400                PUSH s_Could_not_initialize_Direct_Soun_0044a13c  ; s_Could_not_initialize_Direct_Soun_0044a13c, str="Could not initialize Direct Sound"
0043d0ae  51                        PUSH ECX
0043d0af  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
LAB_0043d0b5:
0043d0b5  682ca14400                PUSH s_data\m_join.wav_0044a12c  ; s_data\m_join.wav_0044a12c, str="data\\m_join.wav"
0043d0ba  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0043d0bf  e81c44fcff                CALL FUN_004014e0  ; FUN_004014e0
0043d0c4  681ca14400                PUSH s_data\m_ok.wav_0044a11c  ; s_data\m_ok.wav_0044a11c, str="data\\m_ok.wav"
0043d0c9  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043d0ce  e80d44fcff                CALL FUN_004014e0  ; FUN_004014e0
0043d0d3  6808a14400                PUSH s_data\m_cancel.wav_0044a108  ; s_data\m_cancel.wav_0044a108, str="data\\m_cancel.wav"
0043d0d8  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0043d0dd  e8fe43fcff                CALL FUN_004014e0  ; FUN_004014e0
0043d0e2  68f8a04400                PUSH s_data\m_pass.wav_0044a0f8  ; s_data\m_pass.wav_0044a0f8, str="data\\m_pass.wav"
0043d0e7  b918564500                MOV ECX,DAT_00455618  ; DAT_00455618
0043d0ec  e8ef43fcff                CALL FUN_004014e0  ; FUN_004014e0
0043d0f1  68e8a04400                PUSH s_data\m_end.wav_0044a0e8  ; s_data\m_end.wav_0044a0e8, str="data\\m_end.wav"
0043d0f6  b91c564500                MOV ECX,DAT_0045561c  ; DAT_0045561c
0043d0fb  e8e043fcff                CALL FUN_004014e0  ; FUN_004014e0
0043d100  8b2d04724400              MOV EBP,dword ptr [PTR_PeekMessageA_00447204]  ; PTR_PeekMessageA_00447204
0043d106  8b1d98704400              MOV EBX,dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
0043d10c  8d642400                  LEA ESP,[ESP]
LAB_0043d110:
0043d110  6a00                      PUSH 0x0
0043d112  6a00                      PUSH 0x0
0043d114  6a00                      PUSH 0x0
0043d116  6a00                      PUSH 0x0
0043d118  8d542430                  LEA EDX,[ESP + 0x30]
0043d11c  52                        PUSH EDX
0043d11d  ffd5                      CALL EBP
0043d11f  85c0                      TEST EAX,EAX
0043d121  7434                      JZ LAB_0043d157
0043d123  6a00                      PUSH 0x0
0043d125  6a00                      PUSH 0x0
0043d127  6a00                      PUSH 0x0
0043d129  8d44242c                  LEA EAX,[ESP + 0x2c]
0043d12d  50                        PUSH EAX
0043d12e  ff1508724400              CALL dword ptr [PTR_GetMessageA_00447208]  ; PTR_GetMessageA_00447208
0043d134  85c0                      TEST EAX,EAX
0043d136  0f84d8000000              JZ LAB_0043d214
0043d13c  8d4c2420                  LEA ECX,[ESP + 0x20]
0043d140  51                        PUSH ECX
0043d141  ff15c0714400              CALL dword ptr [PTR_TranslateMessage_004471c0]  ; PTR_TranslateMessage_004471c0
0043d147  8d542420                  LEA EDX,[ESP + 0x20]
0043d14b  52                        PUSH EDX
0043d14c  ff1510724400              CALL dword ptr [PTR_DispatchMessageA_00447210]  ; PTR_DispatchMessageA_00447210
0043d152  e998000000                JMP LAB_0043d1ef
LAB_0043d157:
0043d157  833d2cd0440000            CMP dword ptr [DAT_0044d02c],0x0  ; DAT_0044d02c
0043d15e  7440                      JZ LAB_0043d1a0
0043d160  ffd7                      CALL EDI
0043d162  2bc6                      SUB EAX,ESI
0043d164  83f821                    CMP EAX,0x21
0043d167  762a                      JBE LAB_0043d193
0043d169  ffd7                      CALL EDI
0043d16b  2bc6                      SUB EAX,ESI
0043d16d  83f864                    CMP EAX,0x64
0043d170  7607                      JBE LAB_0043d179
0043d172  ffd7                      CALL EDI
0043d174  8bf0                      MOV ESI,EAX
0043d176  83ee64                    SUB ESI,0x64
LAB_0043d179:
0043d179  a1ac1d4500                MOV EAX,[DAT_00451dac]  ; DAT_00451dac
0043d17e  50                        PUSH EAX
0043d17f  83c621                    ADD ESI,0x21
0043d182  e819180000                CALL FUN_0043e9a0  ; FUN_0043e9a0
0043d187  83c404                    ADD ESP,0x4
0043d18a  85c0                      TEST EAX,EAX
0043d18c  7d05                      JGE LAB_0043d193
0043d18e  e8fd160000                CALL FUN_0043e890  ; FUN_0043e890
LAB_0043d193:
0043d193  ffd7                      CALL EDI
0043d195  8bc8                      MOV ECX,EAX
0043d197  8bc6                      MOV EAX,ESI
0043d199  2bc1                      SUB EAX,ECX
0043d19b  83c021                    ADD EAX,0x21
0043d19e  eb3f                      JMP LAB_0043d1df
LAB_0043d1a0:
0043d1a0  ffd7                      CALL EDI
0043d1a2  2bc6                      SUB EAX,ESI
0043d1a4  83f803                    CMP EAX,0x3
0043d1a7  762b                      JBE LAB_0043d1d4
0043d1a9  ffd7                      CALL EDI
0043d1ab  2bc6                      SUB EAX,ESI
0043d1ad  83f864                    CMP EAX,0x64
0043d1b0  7607                      JBE LAB_0043d1b9
0043d1b2  ffd7                      CALL EDI
0043d1b4  8bf0                      MOV ESI,EAX
0043d1b6  83ee64                    SUB ESI,0x64
LAB_0043d1b9:
0043d1b9  8b15ac1d4500              MOV EDX,dword ptr [DAT_00451dac]  ; DAT_00451dac
0043d1bf  52                        PUSH EDX
0043d1c0  83c603                    ADD ESI,0x3
0043d1c3  e8d8170000                CALL FUN_0043e9a0  ; FUN_0043e9a0
0043d1c8  83c404                    ADD ESP,0x4
0043d1cb  85c0                      TEST EAX,EAX
0043d1cd  7d05                      JGE LAB_0043d1d4
0043d1cf  e8bc160000                CALL FUN_0043e890  ; FUN_0043e890
LAB_0043d1d4:
0043d1d4  ffd7                      CALL EDI
0043d1d6  8bc8                      MOV ECX,EAX
0043d1d8  8bc6                      MOV EAX,ESI
0043d1da  2bc1                      SUB EAX,ECX
0043d1dc  83c003                    ADD EAX,0x3
LAB_0043d1df:
0043d1df  85c0                      TEST EAX,EAX
0043d1e1  7e0c                      JLE LAB_0043d1ef
0043d1e3  83f805                    CMP EAX,0x5
0043d1e6  7e04                      JLE LAB_0043d1ec
0043d1e8  6a05                      PUSH 0x5
0043d1ea  eb01                      JMP LAB_0043d1ed
LAB_0043d1ec:
0043d1ec  50                        PUSH EAX
LAB_0043d1ed:
0043d1ed  ffd3                      CALL EBX
LAB_0043d1ef:
0043d1ef  a180854500                MOV EAX,[DAT_00458580]  ; DAT_00458580
0043d1f4  83c001                    ADD EAX,0x1
0043d1f7  83f83c                    CMP EAX,0x3c
0043d1fa  a380854500                MOV [DAT_00458580],EAX  ; DAT_00458580
0043d1ff  0f8e0bffffff              JLE LAB_0043d110
0043d205  c7058085450000000000      MOV dword ptr [DAT_00458580],0x0  ; DAT_00458580
0043d20f  e9fcfeffff                JMP LAB_0043d110
LAB_0043d214:
0043d214  8b442428                  MOV EAX,dword ptr [ESP + local_14]
0043d218  5d                        POP EBP
0043d219  5b                        POP EBX
0043d21a  5f                        POP EDI
0043d21b  5e                        POP ESI
0043d21c  83c42c                    ADD ESP,0x2c
0043d21f  c21000                    RET 0x10
