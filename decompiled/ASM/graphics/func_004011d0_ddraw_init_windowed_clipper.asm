; Function: ddraw_init_windowed_clipper (FUN_004011d0)
; Entry: 0x004011d0
; Size: 118 bytes

FUN_004011d0:
004011d0  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
004011d4  53                        PUSH EBX
004011d5  8b5c240c                  MOV EBX,dword ptr [ESP + Stack[0x8]]
004011d9  57                        PUSH EDI
004011da  8b7c240c                  MOV EDI,dword ptr [ESP + Stack[0x4]]
004011de  50                        PUSH EAX
004011df  53                        PUSH EBX
004011e0  57                        PUSH EDI
004011e1  e82affffff                CALL FUN_00401110  ; FUN_00401110
004011e6  83c40c                    ADD ESP,0xc
004011e9  85c0                      TEST EAX,EAX
004011eb  7c56                      JL LAB_00401243
004011ed  8b0f                      MOV ECX,dword ptr [EDI]
004011ef  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
004011f2  56                        PUSH ESI
004011f3  8b74241c                  MOV ESI,dword ptr [ESP + Stack[0x10]]
004011f7  6a00                      PUSH 0x0
004011f9  56                        PUSH ESI
004011fa  6a00                      PUSH 0x0
004011fc  57                        PUSH EDI
004011fd  ffd2                      CALL EDX
004011ff  85c0                      TEST EAX,EAX
00401201  7c3f                      JL LAB_00401242
00401203  8b542424                  MOV EDX,dword ptr [ESP + 0x24]
00401207  8b06                      MOV EAX,dword ptr [ESI]
00401209  8b08                      MOV ECX,dword ptr [EAX]
0040120b  52                        PUSH EDX
0040120c  6a00                      PUSH 0x0
0040120e  50                        PUSH EAX
0040120f  8b4120                    MOV EAX,dword ptr [ECX + 0x20]
00401212  ffd0                      CALL EAX
00401214  85c0                      TEST EAX,EAX
00401216  7c2a                      JL LAB_00401242
00401218  8b03                      MOV EAX,dword ptr [EBX]
0040121a  8b16                      MOV EDX,dword ptr [ESI]
0040121c  8b08                      MOV ECX,dword ptr [EAX]
0040121e  52                        PUSH EDX
0040121f  50                        PUSH EAX
00401220  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00401223  ffd0                      CALL EAX
00401225  8b36                      MOV ESI,dword ptr [ESI]
00401227  8b0e                      MOV ECX,dword ptr [ESI]
00401229  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0040122c  56                        PUSH ESI
0040122d  ffd2                      CALL EDX
0040122f  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
00401234  6a05                      PUSH 0x5
00401236  50                        PUSH EAX
00401237  ff150c724400              CALL dword ptr [PTR_ShowWindow_0044720c]  ; PTR_ShowWindow_0044720c
0040123d  b801000000                MOV EAX,0x1
LAB_00401242:
00401242  5e                        POP ESI
LAB_00401243:
00401243  5f                        POP EDI
00401244  5b                        POP EBX
00401245  c3                        RET
