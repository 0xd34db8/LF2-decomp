; Function: ddraw_create_flip_surfaces (FUN_00401090)
; Entry: 0x00401090
; Size: 123 bytes

FUN_00401090:
00401090  83ec6c                    SUB ESP,0x6c
00401093  8b1590d74400              MOV EDX,dword ptr [DAT_0044d790]  ; DAT_0044d790
00401099  8b44247c                  MOV EAX,dword ptr [ESP + Stack[0x10]]
0040109d  8b0d8cd74400              MOV ECX,dword ptr [DAT_0044d78c]  ; DAT_0044d78c
004010a3  56                        PUSH ESI
004010a4  8b742478                  MOV ESI,dword ptr [ESP + Stack[0x8]]
004010a8  6a00                      PUSH 0x0
004010aa  8944241c                  MOV dword ptr [ESP + local_58],EAX
004010ae  8b442478                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004010b2  89542410                  MOV dword ptr [ESP + local_64],EDX
004010b6  56                        PUSH ESI
004010b7  8d54240c                  LEA EDX,[ESP + 0xc]
004010bb  894c2418                  MOV dword ptr [ESP + local_60],ECX
004010bf  8b08                      MOV ECX,dword ptr [EAX]
004010c1  52                        PUSH EDX
004010c2  50                        PUSH EAX
004010c3  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
004010c6  c74424146c000000          MOV dword ptr [ESP + local_6c],0x6c
004010ce  c744241821000000          MOV dword ptr [ESP + local_68],0x21
004010d6  c744247c18420000          MOV dword ptr [ESP + local_4],0x4218
004010de  ffd0                      CALL EAX
004010e0  85c0                      TEST EAX,EAX
004010e2  7c22                      JL LAB_00401106
004010e4  8b54247c                  MOV EDX,dword ptr [ESP + 0x7c]
004010e8  8b06                      MOV EAX,dword ptr [ESI]
004010ea  52                        PUSH EDX
004010eb  8d942484000000            LEA EDX,[ESP + 0x84]
004010f2  c784248400000004000000    MOV dword ptr [ESP + 0x84],0x4
004010fd  8b08                      MOV ECX,dword ptr [EAX]
004010ff  52                        PUSH EDX
00401100  50                        PUSH EAX
00401101  8b4130                    MOV EAX,dword ptr [ECX + 0x30]
00401104  ffd0                      CALL EAX
LAB_00401106:
00401106  5e                        POP ESI
00401107  83c46c                    ADD ESP,0x6c
0040110a  c3                        RET
