; Function: ddraw_fill_surface (FUN_00401250)
; Entry: 0x00401250
; Size: 50 bytes

FUN_00401250:
00401250  83ec64                    SUB ESP,0x64
00401253  8b44246c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00401257  8d1424                    LEA EDX,[ESP]
0040125a  52                        PUSH EDX
0040125b  6800040001                PUSH 0x1000400
00401260  6a00                      PUSH 0x0
00401262  8944245c                  MOV dword ptr [ESP + local_14],EAX
00401266  8b442474                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040126a  8b08                      MOV ECX,dword ptr [EAX]
0040126c  6a00                      PUSH 0x0
0040126e  6a00                      PUSH 0x0
00401270  50                        PUSH EAX
00401271  8b4114                    MOV EAX,dword ptr [ECX + 0x14]
00401274  c744241864000000          MOV dword ptr [ESP + local_64],0x64
0040127c  ffd0                      CALL EAX
0040127e  83c464                    ADD ESP,0x64
00401281  c3                        RET
