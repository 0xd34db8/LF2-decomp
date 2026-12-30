; Function: bgm_stop (FUN_00402000)
; Entry: 0x00402000
; Size: 18 bytes

FUN_00402000:
00402000  a144f04400                MOV EAX,[DAT_0044f044]  ; DAT_0044f044
00402005  85c0                      TEST EAX,EAX
00402007  7408                      JZ LAB_00402011
00402009  8b08                      MOV ECX,dword ptr [EAX]
0040200b  8b511c                    MOV EDX,dword ptr [ECX + 0x1c]
0040200e  50                        PUSH EAX
0040200f  ffd2                      CALL EDX
LAB_00402011:
00402011  c3                        RET
