; Function: menu_bg (FUN_00423840)
; Entry: 0x00423840
; Size: 202 bytes

FUN_00423840:
00423840  6aff                      PUSH -0x1
00423842  68fb5e4400                PUSH LAB_00445efb
00423847  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0042384d  50                        PUSH EAX
0042384e  83ec18                    SUB ESP,0x18
00423851  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00423856  33c4                      XOR EAX,ESP
00423858  89442414                  MOV dword ptr [ESP + local_10],EAX
0042385c  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00423861  33c4                      XOR EAX,ESP
00423863  50                        PUSH EAX
00423864  8d44241c                  LEA EAX,[ESP + 0x1c]
00423868  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0042386e  a1a4964400                MOV EAX,[s_MENU_BACK0000_004496a4]  ; s_MENU_BACK0000_004496a4, str="MENU_BACK0000"
00423873  8b0da8964400              MOV ECX,dword ptr [s__BACK0000_004496a4+4]  ; s__BACK0000_004496a4+4, str="_BACK0000"
00423879  8b15ac964400              MOV EDX,dword ptr [s_K0000_004496a4+8]  ; s_K0000_004496a4+8, str="K0000"
0042387f  89442408                  MOV dword ptr [ESP + local_20],EAX
00423883  66a1b0964400              MOV AX,[s_0_004496a4+0xc]  ; s_0_004496a4+0xc
00423889  894c240c                  MOV dword ptr [ESP + local_1c],ECX
0042388d  89542410                  MOV dword ptr [ESP + local_18],EDX
00423891  6689442414                MOV word ptr [ESP + local_14],AX
00423896  ff1550724400              CALL dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
0042389c  33d2                      XOR EDX,EDX
0042389e  b90d000000                MOV ECX,0xd
004238a3  f7f1                      DIV ECX
004238a5  83c201                    ADD EDX,0x1
004238a8  52                        PUSH EDX
004238a9  8d54240c                  LEA EDX,[ESP + 0xc]
004238ad  6898964400                PUSH s_MENU_BACK%d_00449698  ; s_MENU_BACK%d_00449698, str="MENU_BACK%d"
004238b2  52                        PUSH EDX
004238b3  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004238b9  68501f0000                PUSH 0x1f50
004238be  e8e9170200                CALL operator_new  ; operator_new
004238c3  83c410                    ADD ESP,0x10
004238c6  89442404                  MOV dword ptr [ESP + local_24],EAX
004238ca  85c0                      TEST EAX,EAX
004238cc  c744242400000000          MOV dword ptr [ESP + local_4],0x0
004238d4  7412                      JZ LAB_004238e8
004238d6  6a00                      PUSH 0x0
004238d8  8d4c240c                  LEA ECX,[ESP + 0xc]
004238dc  51                        PUSH ECX
004238dd  6a40                      PUSH 0x40
004238df  8bc8                      MOV ECX,EAX
004238e1  e86ab50100                CALL FUN_0043ee50  ; FUN_0043ee50
004238e6  eb02                      JMP LAB_004238ea
LAB_004238e8:
004238e8  33c0                      XOR EAX,EAX
LAB_004238ea:
004238ea  a3ac114500                MOV [DAT_004511ac],EAX  ; DAT_004511ac
004238ef  8b4c241c                  MOV ECX,dword ptr [ESP + local_c]
004238f3  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
004238fa  59                        POP ECX
004238fb  8b4c2414                  MOV ECX,dword ptr [ESP + local_10]
004238ff  33cc                      XOR ECX,ESP
00423901  e8ac170200                CALL __security_check_cookie  ; __security_check_cookie
00423906  83c424                    ADD ESP,0x24
00423909  c3                        RET
