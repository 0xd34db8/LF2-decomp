; Function: sound_init (FUN_00401970)
; Entry: 0x00401970
; Size: 57 bytes

FUN_00401970:
00401970  6a00                      PUSH 0x0
00401972  68ccee4400                PUSH DAT_0044eecc  ; DAT_0044eecc
00401977  6a00                      PUSH 0x0
00401979  e806da0300                CALL DirectSoundCreate  ; DirectSoundCreate
0040197e  85c0                      TEST EAX,EAX
00401980  740d                      JZ LAB_0040198f
00401982  c705ccee440000000000      MOV dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
0040198c  33c0                      XOR EAX,EAX
0040198e  c3                        RET
LAB_0040198f:
0040198f  a1ccee4400                MOV EAX,[DAT_0044eecc]  ; DAT_0044eecc
00401994  8b542404                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00401998  8b08                      MOV ECX,dword ptr [EAX]
0040199a  6a01                      PUSH 0x1
0040199c  52                        PUSH EDX
0040199d  50                        PUSH EAX
0040199e  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
004019a1  ffd0                      CALL EAX
004019a3  b801000000                MOV EAX,0x1
004019a8  c3                        RET
