; Function: menu_bg_free (FUN_00423910)
; Entry: 0x00423910
; Size: 41 bytes

FUN_00423910:
00423910  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
00423916  85c9                      TEST ECX,ECX
00423918  741e                      JZ LAB_00423938
0042391a  e831b60100                CALL FUN_0043ef50  ; FUN_0043ef50
0042391f  a1ac114500                MOV EAX,[DAT_004511ac]  ; DAT_004511ac
00423924  50                        PUSH EAX
00423925  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0042392b  83c404                    ADD ESP,0x4
0042392e  c705ac11450000000000      MOV dword ptr [DAT_004511ac],0x0  ; DAT_004511ac
LAB_00423938:
00423938  c3                        RET
