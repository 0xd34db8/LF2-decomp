; Function: present_backbuffer (FUN_0043e940)
; Entry: 0x0043e940
; Size: 95 bytes

FUN_0043e940:
0043e940  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0043e944  83e801                    SUB EAX,0x1
0043e947  743f                      JZ LAB_0043e988
0043e949  83e801                    SUB EAX,0x1
0043e94c  7428                      JZ LAB_0043e976
0043e94e  83e801                    SUB EAX,0x1
0043e951  7547                      JNZ LAB_0043e99a
0043e953  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0043e959  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
0043e95e  8b08                      MOV ECX,dword ptr [EAX]
0043e960  6a00                      PUSH 0x0
0043e962  6800000001                PUSH 0x1000000
0043e967  6a00                      PUSH 0x0
0043e969  52                        PUSH EDX
0043e96a  68cc3c4500                PUSH DAT_00453ccc  ; DAT_00453ccc
0043e96f  50                        PUSH EAX
0043e970  8b4114                    MOV EAX,dword ptr [ECX + 0x14]
0043e973  ffd0                      CALL EAX
0043e975  c3                        RET
LAB_0043e976:
0043e976  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
0043e97b  8b08                      MOV ECX,dword ptr [EAX]
0043e97d  8b512c                    MOV EDX,dword ptr [ECX + 0x2c]
0043e980  6a01                      PUSH 0x1
0043e982  6a00                      PUSH 0x0
0043e984  50                        PUSH EAX
0043e985  ffd2                      CALL EDX
0043e987  c3                        RET
LAB_0043e988:
0043e988  a10c3e4500                MOV EAX,[DAT_00453e0c]  ; DAT_00453e0c
0043e98d  8b08                      MOV ECX,dword ptr [EAX]
0043e98f  8b512c                    MOV EDX,dword ptr [ECX + 0x2c]
0043e992  6a01                      PUSH 0x1
0043e994  6a00                      PUSH 0x0
0043e996  50                        PUSH EAX
0043e997  ffd2                      CALL EDX
0043e999  c3                        RET
LAB_0043e99a:
0043e99a  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0043e99e  c3                        RET
