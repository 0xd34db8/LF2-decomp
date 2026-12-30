; Function: bgm_close (FUN_00401d30)
; Entry: 0x00401d30
; Size: 97 bytes

FUN_00401d30:
00401d30  a14cf04400                MOV EAX,[DAT_0044f04c]  ; DAT_0044f04c
00401d35  56                        PUSH ESI
00401d36  33f6                      XOR ESI,ESI
00401d38  3bc6                      CMP EAX,ESI
00401d3a  740e                      JZ LAB_00401d4a
00401d3c  8b08                      MOV ECX,dword ptr [EAX]
00401d3e  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401d41  50                        PUSH EAX
00401d42  ffd2                      CALL EDX
00401d44  89354cf04400              MOV dword ptr [DAT_0044f04c],ESI  ; DAT_0044f04c
LAB_00401d4a:
00401d4a  a148f04400                MOV EAX,[DAT_0044f048]  ; DAT_0044f048
00401d4f  3bc6                      CMP EAX,ESI
00401d51  740e                      JZ LAB_00401d61
00401d53  8b08                      MOV ECX,dword ptr [EAX]
00401d55  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401d58  50                        PUSH EAX
00401d59  ffd2                      CALL EDX
00401d5b  893548f04400              MOV dword ptr [DAT_0044f048],ESI  ; DAT_0044f048
LAB_00401d61:
00401d61  a144f04400                MOV EAX,[DAT_0044f044]  ; DAT_0044f044
00401d66  3bc6                      CMP EAX,ESI
00401d68  740e                      JZ LAB_00401d78
00401d6a  8b08                      MOV ECX,dword ptr [EAX]
00401d6c  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401d6f  50                        PUSH EAX
00401d70  ffd2                      CALL EDX
00401d72  893544f04400              MOV dword ptr [DAT_0044f044],ESI  ; DAT_0044f044
LAB_00401d78:
00401d78  a140f04400                MOV EAX,[DAT_0044f040]  ; DAT_0044f040
00401d7d  3bc6                      CMP EAX,ESI
00401d7f  740e                      JZ LAB_00401d8f
00401d81  8b08                      MOV ECX,dword ptr [EAX]
00401d83  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401d86  50                        PUSH EAX
00401d87  ffd2                      CALL EDX
00401d89  893540f04400              MOV dword ptr [DAT_0044f040],ESI  ; DAT_0044f040
LAB_00401d8f:
00401d8f  5e                        POP ESI
00401d90  c3                        RET
