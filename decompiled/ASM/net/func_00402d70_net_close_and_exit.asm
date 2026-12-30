; Function: net_close_and_exit (FUN_00402d70)
; Entry: 0x00402d70
; Size: 327 bytes

FUN_00402d70:
00402d70  81ec04010000              SUB ESP,0x104
00402d76  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00402d7b  33c4                      XOR EAX,ESP
00402d7d  89842400010000            MOV dword ptr [ESP + local_4],EAX
00402d84  56                        PUSH ESI
00402d85  8b35b4f14400              MOV ESI,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00402d8b  85f6                      TEST ESI,ESI
00402d8d  0f84ef000000              JZ LAB_00402e82
00402d93  833db0f1440000            CMP dword ptr [DAT_0044f1b0],0x0  ; DAT_0044f1b0
00402d9a  0f84e2000000              JZ LAB_00402e82
00402da0  6800010000                PUSH 0x100
00402da5  8d442408                  LEA EAX,[ESP + 0x8]
00402da9  6a00                      PUSH 0x0
00402dab  50                        PUSH EAX
00402dac  e8ef220400                CALL memset  ; memset
00402db1  8b0d64784400              MOV ECX,dword ptr [s_Client_want_to_EXIT._00447864]  ; s_Client_want_to_EXIT._00447864, str="Client want to EXIT."
00402db7  a16c784400                MOV EAX,[s_ant_to_EXIT._00447864+8]  ; s_ant_to_EXIT._00447864+8, str="ant to EXIT."
00402dbc  8b1568784400              MOV EDX,dword ptr [s_nt_want_to_EXIT._00447864+4]  ; s_nt_want_to_EXIT._00447864+4, str="nt want to EXIT."
00402dc2  894c2410                  MOV dword ptr [ESP + local_104],ECX
00402dc6  8b0d70784400              MOV ECX,dword ptr [s_to_EXIT._00447864+0xc]  ; s_to_EXIT._00447864+0xc, str="to EXIT."
00402dcc  89442418                  MOV dword ptr [ESP + local_fc],EAX
00402dd0  0fb60578784400            MOVZX EAX,byte ptr [s__00447864+0x14]  ; s__00447864+0x14
00402dd7  894c241c                  MOV dword ptr [ESP + local_f8],ECX
00402ddb  0fb60d08f24400            MOVZX ECX,byte ptr [DAT_0044f208]  ; DAT_0044f208
00402de2  88442424                  MOV byte ptr [ESP + local_f0],AL
00402de6  0fb6050af24400            MOVZX EAX,byte ptr [DAT_0044f20a]  ; DAT_0044f20a
00402ded  89542414                  MOV dword ptr [ESP + local_100],EDX
00402df1  8b1574784400              MOV EDX,dword ptr [s_XIT._00447864+0x10]  ; s_XIT._00447864+0x10, str="XIT."
00402df7  89542420                  MOV dword ptr [ESP + local_f4],EDX
00402dfb  8a1509f24400              MOV DL,byte ptr [DAT_0044f209]  ; DAT_0044f209
00402e01  884c2424                  MOV byte ptr [ESP + local_f0],CL
00402e05  0fb60d0bf24400            MOVZX ECX,byte ptr [DAT_0044f20b]  ; DAT_0044f20b
00402e0c  88442426                  MOV byte ptr [ESP + local_ee],AL
00402e10  8d442410                  LEA EAX,[ESP + 0x10]
00402e14  88542425                  MOV byte ptr [ESP + local_ef],DL
00402e18  83c40c                    ADD ESP,0xc
00402e1b  884c241b                  MOV byte ptr [ESP + local_ed],CL
00402e1f  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00402e22:
00402e22  8a08                      MOV CL,byte ptr [EAX]
00402e24  83c001                    ADD EAX,0x1
00402e27  84c9                      TEST CL,CL
00402e29  75f7                      JNZ LAB_00402e22
00402e2b  6a10                      PUSH 0x10
00402e2d  688cf54400                PUSH DAT_0044f58c  ; DAT_0044f58c
00402e32  6a00                      PUSH 0x0
00402e34  2bc2                      SUB EAX,EDX
00402e36  50                        PUSH EAX
00402e37  8d542414                  LEA EDX,[ESP + 0x14]
00402e3b  52                        PUSH EDX
00402e3c  56                        PUSH ESI
00402e3d  e878c50300                CALL sendto  ; sendto
00402e42  83f8ff                    CMP EAX,-0x1
00402e45  7535                      JNZ LAB_00402e7c
00402e47  6a00                      PUSH 0x0
00402e49  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402e4e  6858784400                PUSH s_sendto()_00447858  ; s_sendto()_00447858, str="sendto()"
00402e53  6a00                      PUSH 0x0
00402e55  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402e5b  a1b4f14400                MOV EAX,[DAT_0044f1b4]  ; DAT_0044f1b4
00402e60  50                        PUSH EAX
00402e61  e84ec50300                CALL closesocket  ; closesocket
00402e66  5e                        POP ESI
00402e67  8b8c2400010000            MOV ECX,dword ptr [ESP + local_4]
00402e6e  33cc                      XOR ECX,ESP
00402e70  e83d220400                CALL __security_check_cookie  ; __security_check_cookie
00402e75  81c404010000              ADD ESP,0x104
00402e7b  c3                        RET
LAB_00402e7c:
00402e7c  8b35b4f14400              MOV ESI,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
LAB_00402e82:
00402e82  56                        PUSH ESI
00402e83  e82cc50300                CALL closesocket  ; closesocket
00402e88  c705b4f1440000000000      MOV dword ptr [DAT_0044f1b4],0x0  ; DAT_0044f1b4
00402e92  c705b0f1440000000000      MOV dword ptr [DAT_0044f1b0],0x0  ; DAT_0044f1b0
00402e9c  e81fc50300                CALL WSACleanup  ; WSACleanup
00402ea1  8b8c2404010000            MOV ECX,dword ptr [ESP + local_4]
00402ea8  5e                        POP ESI
00402ea9  33cc                      XOR ECX,ESP
00402eab  e802220400                CALL __security_check_cookie  ; __security_check_cookie
00402eb0  81c404010000              ADD ESP,0x104
00402eb6  c3                        RET
