; Function: ad_info_save (FUN_0043c710)
; Entry: 0x0043c710
; Size: 111 bytes

FUN_0043c710:
0043c710  a184d74400                MOV EAX,[DAT_0044d784]  ; DAT_0044d784
0043c715  56                        PUSH ESI
0043c716  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043c71c  50                        PUSH EAX
0043c71d  6804a04400                PUSH s_data\ad%d.txt_0044a004  ; s_data\ad%d.txt_0044a004, str="data\\ad%d.txt"
0043c722  68683c4500                PUSH DAT_00453c68  ; DAT_00453c68
0043c727  ffd6                      CALL ESI
0043c729  8b0d84d74400              MOV ECX,dword ptr [DAT_0044d784]  ; DAT_0044d784
0043c72f  51                        PUSH ECX
0043c730  68509f4400                PUSH s_sprite\sys\ad%d.bmp_00449f50  ; s_sprite\sys\ad%d.bmp_00449f50, str="sprite\\sys\\ad%d.bmp"
0043c735  68403d4500                PUSH DAT_00453d40  ; DAT_00453d40
0043c73a  ffd6                      CALL ESI
0043c73c  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0043c741  6854a04400                PUSH s_data\adinfo.txt_0044a054  ; s_data\adinfo.txt_0044a054, str="data\\adinfo.txt"
0043c746  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0043c74c  8bf0                      MOV ESI,EAX
0043c74e  83c420                    ADD ESP,0x20
0043c751  85f6                      TEST ESI,ESI
0043c753  7428                      JZ LAB_0043c77d
0043c755  8b1588d74400              MOV EDX,dword ptr [DAT_0044d788]  ; DAT_0044d788
0043c75b  a184d74400                MOV EAX,[DAT_0044d784]  ; DAT_0044d784
0043c760  52                        PUSH EDX
0043c761  50                        PUSH EAX
0043c762  68b0274500                PUSH DAT_004527b0  ; DAT_004527b0
0043c767  6874a04400                PUSH s_%s_%d_%d_<end>_0044a074  ; s_%s_%d_%d_<end>_0044a074, str="%s %d %d <end>\n"
0043c76c  56                        PUSH ESI
0043c76d  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0043c773  56                        PUSH ESI
0043c774  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0043c77a  83c418                    ADD ESP,0x18
LAB_0043c77d:
0043c77d  5e                        POP ESI
0043c77e  c3                        RET
