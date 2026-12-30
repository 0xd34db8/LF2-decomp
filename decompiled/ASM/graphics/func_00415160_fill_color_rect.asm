; Function: fill_color_rect (FUN_00415160)
; Entry: 0x00415160
; Size: 99 bytes

FUN_00415160:
00415160  83ec74                    SUB ESP,0x74
00415163  8b442478                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00415167  8b942480000000            MOV EDX,dword ptr [ESP + Stack[0xc]]
0041516e  8b4c247c                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00415172  890424                    MOV dword ptr [ESP],EAX
00415175  03c2                      ADD EAX,EDX
00415177  894c2404                  MOV dword ptr [ESP + local_70],ECX
0041517b  89442408                  MOV dword ptr [ESP + local_6c],EAX
0041517f  8b842484000000            MOV EAX,dword ptr [ESP + Stack[0x10]]
00415186  03c8                      ADD ECX,EAX
00415188  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041518d  894c240c                  MOV dword ptr [ESP + local_68],ECX
00415191  8b8c2488000000            MOV ECX,dword ptr [ESP + Stack[0x14]]
00415198  894c2460                  MOV dword ptr [ESP + local_14],ECX
0041519c  8d4c2410                  LEA ECX,[ESP + 0x10]
004151a0  51                        PUSH ECX
004151a1  6800040001                PUSH 0x1000400
004151a6  6a00                      PUSH 0x0
004151a8  6a00                      PUSH 0x0
004151aa  8d4c2410                  LEA ECX,[ESP + 0x10]
004151ae  c744242064000000          MOV dword ptr [ESP + local_64],0x64
004151b6  8b10                      MOV EDX,dword ptr [EAX]
004151b8  8b5214                    MOV EDX,dword ptr [EDX + 0x14]
004151bb  51                        PUSH ECX
004151bc  50                        PUSH EAX
004151bd  ffd2                      CALL EDX
004151bf  83c474                    ADD ESP,0x74
004151c2  c3                        RET
