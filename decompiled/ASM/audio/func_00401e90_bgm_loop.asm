; Function: bgm_loop (FUN_00401e90)
; Entry: 0x00401e90
; Size: 145 bytes

FUN_00401e90:
00401e90  55                        PUSH EBP
00401e91  8bec                      MOV EBP,ESP
00401e93  83e4c0                    AND ESP,0xffffffc0
00401e96  a148f04400                MOV EAX,[DAT_0044f048]  ; DAT_0044f048
00401e9b  8b08                      MOV ECX,dword ptr [EAX]
00401e9d  83ec40                    SUB ESP,0x40
00401ea0  6a00                      PUSH 0x0
00401ea2  8d54243c                  LEA EDX,[ESP + 0x3c]
00401ea6  52                        PUSH EDX
00401ea7  8d542444                  LEA EDX,[ESP + 0x44]
00401eab  52                        PUSH EDX
00401eac  8d542440                  LEA EDX,[ESP + 0x40]
00401eb0  52                        PUSH EDX
00401eb1  50                        PUSH EAX
00401eb2  8b4120                    MOV EAX,dword ptr [ECX + 0x20]
00401eb5  ffd0                      CALL EAX
00401eb7  3d04400080                CMP EAX,0x80004004
00401ebc  745f                      JZ LAB_00401f1d
LAB_00401ebe:
00401ebe  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
00401ec2  83e801                    SUB EAX,0x1
00401ec5  7515                      JNZ LAB_00401edc
00401ec7  a14cf04400                MOV EAX,[DAT_0044f04c]  ; DAT_0044f04c
00401ecc  d9ee                      FLDZ
00401ece  8b08                      MOV ECX,dword ptr [EAX]
00401ed0  8b5120                    MOV EDX,dword ptr [ECX + 0x20]
00401ed3  83ec08                    SUB ESP,0x8
00401ed6  dd1c24                    FSTP double ptr [ESP]
00401ed9  50                        PUSH EAX
00401eda  ffd2                      CALL EDX
LAB_00401edc:
00401edc  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
00401ee0  a148f04400                MOV EAX,[DAT_0044f048]  ; DAT_0044f048
00401ee5  8b08                      MOV ECX,dword ptr [EAX]
00401ee7  52                        PUSH EDX
00401ee8  8b542440                  MOV EDX,dword ptr [ESP + 0x40]
00401eec  52                        PUSH EDX
00401eed  8b54243c                  MOV EDX,dword ptr [ESP + 0x3c]
00401ef1  52                        PUSH EDX
00401ef2  50                        PUSH EAX
00401ef3  8b4130                    MOV EAX,dword ptr [ECX + 0x30]
00401ef6  ffd0                      CALL EAX
00401ef8  a148f04400                MOV EAX,[DAT_0044f048]  ; DAT_0044f048
00401efd  8b08                      MOV ECX,dword ptr [EAX]
00401eff  6a00                      PUSH 0x0
00401f01  8d54243c                  LEA EDX,[ESP + 0x3c]
00401f05  52                        PUSH EDX
00401f06  8d542444                  LEA EDX,[ESP + 0x44]
00401f0a  52                        PUSH EDX
00401f0b  8d542440                  LEA EDX,[ESP + 0x40]
00401f0f  52                        PUSH EDX
00401f10  50                        PUSH EAX
00401f11  8b4120                    MOV EAX,dword ptr [ECX + 0x20]
00401f14  ffd0                      CALL EAX
00401f16  3d04400080                CMP EAX,0x80004004
00401f1b  75a1                      JNZ LAB_00401ebe
LAB_00401f1d:
00401f1d  8be5                      MOV ESP,EBP
00401f1f  5d                        POP EBP
00401f20  c3                        RET
