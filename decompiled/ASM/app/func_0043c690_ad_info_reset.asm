; Function: ad_info_reset (FUN_0043c690)
; Entry: 0x0043c690
; Size: 121 bytes

FUN_0043c690:
0043c690  56                        PUSH ESI
0043c691  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0043c696  6854a04400                PUSH s_data\adinfo.txt_0044a054  ; s_data\adinfo.txt_0044a054, str="data\\adinfo.txt"
0043c69b  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0043c6a1  8bf0                      MOV ESI,EAX
0043c6a3  83c408                    ADD ESP,0x8
0043c6a6  85f6                      TEST ESI,ESI
0043c6a8  7416                      JZ LAB_0043c6c0
0043c6aa  6864a04400                PUSH s_now_0_4_<end>_0044a064  ; s_now_0_4_<end>_0044a064, str="now 0 4 <end>\n"
0043c6af  56                        PUSH ESI
0043c6b0  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0043c6b6  56                        PUSH ESI
0043c6b7  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0043c6bd  83c40c                    ADD ESP,0xc
LAB_0043c6c0:
0043c6c0  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043c6c6  6a00                      PUSH 0x0
0043c6c8  6804a04400                PUSH s_data\ad%d.txt_0044a004  ; s_data\ad%d.txt_0044a004, str="data\\ad%d.txt"
0043c6cd  68683c4500                PUSH DAT_00453c68  ; DAT_00453c68
0043c6d2  c705b02745006e6f7700      MOV dword ptr [DAT_004527b0],0x776f6e  ; DAT_004527b0
0043c6dc  c70584d7440000000000      MOV dword ptr [DAT_0044d784],0x0  ; DAT_0044d784
0043c6e6  c70588d7440004000000      MOV dword ptr [DAT_0044d788],0x4  ; DAT_0044d788
0043c6f0  ffd6                      CALL ESI
0043c6f2  a184d74400                MOV EAX,[DAT_0044d784]  ; DAT_0044d784
0043c6f7  50                        PUSH EAX
0043c6f8  68509f4400                PUSH s_sprite\sys\ad%d.bmp_00449f50  ; s_sprite\sys\ad%d.bmp_00449f50, str="sprite\\sys\\ad%d.bmp"
0043c6fd  68403d4500                PUSH DAT_00453d40  ; DAT_00453d40
0043c702  ffd6                      CALL ESI
0043c704  83c418                    ADD ESP,0x18
0043c707  5e                        POP ESI
0043c708  c3                        RET
