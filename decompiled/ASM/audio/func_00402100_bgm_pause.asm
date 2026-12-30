; Function: bgm_pause (FUN_00402100)
; Entry: 0x00402100
; Size: 44 bytes

FUN_00402100:
00402100  833d4cf0440000            CMP dword ptr [DAT_0044f04c],0x0  ; DAT_0044f04c
00402107  7422                      JZ LAB_0040212b
00402109  a144f04400                MOV EAX,[DAT_0044f044]  ; DAT_0044f044
0040210e  8b08                      MOV ECX,dword ptr [EAX]
00402110  8b5124                    MOV EDX,dword ptr [ECX + 0x24]
00402113  50                        PUSH EAX
00402114  ffd2                      CALL EDX
00402116  d9ee                      FLDZ
00402118  a14cf04400                MOV EAX,[DAT_0044f04c]  ; DAT_0044f04c
0040211d  8b08                      MOV ECX,dword ptr [EAX]
0040211f  8b5120                    MOV EDX,dword ptr [ECX + 0x20]
00402122  83ec08                    SUB ESP,0x8
00402125  dd1c24                    FSTP double ptr [ESP]
00402128  50                        PUSH EAX
00402129  ffd2                      CALL EDX
LAB_0040212b:
0040212b  c3                        RET
