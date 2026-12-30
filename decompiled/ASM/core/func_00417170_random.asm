; Function: random (FUN_00417170)
; Entry: 0x00417170
; Size: 77 bytes

FUN_00417170:
00417170  56                        PUSH ESI
00417171  8b74240c                  MOV ESI,dword ptr [ESP + Stack[0x8]]
00417175  85f6                      TEST ESI,ESI
00417177  7f04                      JG LAB_0041717d
00417179  33c0                      XOR EAX,EAX
0041717b  5e                        POP ESI
0041717c  c3                        RET
LAB_0041717d:
0041717d  a1340c4500                MOV EAX,[DAT_00450c34]  ; DAT_00450c34
00417182  83c001                    ADD EAX,0x1
00417185  99                        CDQ
00417186  b9d2040000                MOV ECX,0x4d2
0041718b  f7f9                      IDIV ECX
0041718d  a1cc0b4500                MOV EAX,[DAT_00450bcc]  ; DAT_00450bcc
00417192  83c001                    ADD EAX,0x1
00417195  57                        PUSH EDI
00417196  bfb80b0000                MOV EDI,0xbb8
0041719b  8bca                      MOV ECX,EDX
0041719d  99                        CDQ
0041719e  f7ff                      IDIV EDI
004171a0  5f                        POP EDI
004171a1  890d340c4500              MOV dword ptr [DAT_00450c34],ECX  ; DAT_00450c34
004171a7  0fb68290ff4400            MOVZX EAX,byte ptr [EDX + DAT_0044ff90]  ; DAT_0044ff90
004171ae  03c1                      ADD EAX,ECX
004171b0  8915cc0b4500              MOV dword ptr [DAT_00450bcc],EDX  ; DAT_00450bcc
004171b6  99                        CDQ
004171b7  f7fe                      IDIV ESI
004171b9  5e                        POP ESI
004171ba  8bc2                      MOV EAX,EDX
004171bc  c3                        RET
