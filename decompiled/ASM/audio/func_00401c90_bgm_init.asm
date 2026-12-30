; Function: bgm_init (FUN_00401c90)
; Entry: 0x00401c90
; Size: 151 bytes

FUN_00401c90:
00401c90  6840f04400                PUSH DAT_0044f040  ; DAT_0044f040
00401c95  6854a24400                PUSH DAT_0044a254  ; DAT_0044a254
00401c9a  6a01                      PUSH 0x1
00401c9c  6a00                      PUSH 0x0
00401c9e  68a4a24400                PUSH DAT_0044a2a4  ; DAT_0044a2a4
00401ca3  ff15b8724400              CALL dword ptr [PTR_CoCreateInstance_004472b8]  ; PTR_CoCreateInstance_004472b8
00401ca9  85c0                      TEST EAX,EAX
00401cab  7d04                      JGE LAB_00401cb1
00401cad  83c8ff                    OR EAX,0xffffffff
00401cb0  c3                        RET
LAB_00401cb1:
00401cb1  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401cb6  8b08                      MOV ECX,dword ptr [EAX]
00401cb8  8b11                      MOV EDX,dword ptr [ECX]
00401cba  6844f04400                PUSH DAT_0044f044  ; DAT_0044f044
00401cbf  6894a24400                PUSH DAT_0044a294  ; DAT_0044a294
00401cc4  50                        PUSH EAX
00401cc5  ffd2                      CALL EDX
00401cc7  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401ccc  8b08                      MOV ECX,dword ptr [EAX]
00401cce  8b11                      MOV EDX,dword ptr [ECX]
00401cd0  6848f04400                PUSH DAT_0044f048  ; DAT_0044f048
00401cd5  6884a24400                PUSH DAT_0044a284  ; DAT_0044a284
00401cda  50                        PUSH EAX
00401cdb  ffd2                      CALL EDX
00401cdd  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401ce2  8b08                      MOV ECX,dword ptr [EAX]
00401ce4  8b11                      MOV EDX,dword ptr [ECX]
00401ce6  684cf04400                PUSH DAT_0044f04c  ; DAT_0044f04c
00401ceb  6874a24400                PUSH DAT_0044a274  ; DAT_0044a274
00401cf0  50                        PUSH EAX
00401cf1  ffd2                      CALL EDX
00401cf3  a148f04400                MOV EAX,[DAT_0044f048]  ; DAT_0044f048
00401cf8  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
00401cfe  8b08                      MOV ECX,dword ptr [EAX]
00401d00  6a00                      PUSH 0x0
00401d02  6800040000                PUSH 0x400
00401d07  52                        PUSH EDX
00401d08  50                        PUSH EAX
00401d09  8b4134                    MOV EAX,dword ptr [ECX + 0x34]
00401d0c  ffd0                      CALL EAX
00401d0e  a148f04400                MOV EAX,[DAT_0044f048]  ; DAT_0044f048
00401d13  8b08                      MOV ECX,dword ptr [EAX]
00401d15  8b5138                    MOV EDX,dword ptr [ECX + 0x38]
00401d18  6a00                      PUSH 0x0
00401d1a  50                        PUSH EAX
00401d1b  ffd2                      CALL EDX
00401d1d  c60504ef440000            MOV byte ptr [DAT_0044ef04],0x0  ; DAT_0044ef04
00401d24  33c0                      XOR EAX,EAX
00401d26  c3                        RET
