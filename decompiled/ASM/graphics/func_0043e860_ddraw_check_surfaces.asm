; Function: ddraw_check_surfaces (FUN_0043e860)
; Entry: 0x0043e860
; Size: 44 bytes

FUN_0043e860:
0043e860  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
0043e865  85c0                      TEST EAX,EAX
0043e867  7408                      JZ LAB_0043e871
0043e869  8b08                      MOV ECX,dword ptr [EAX]
0043e86b  8b516c                    MOV EDX,dword ptr [ECX + 0x6c]
0043e86e  50                        PUSH EAX
0043e86f  ffd2                      CALL EDX
LAB_0043e871:
0043e871  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043e876  8b08                      MOV ECX,dword ptr [EAX]
0043e878  8b516c                    MOV EDX,dword ptr [ECX + 0x6c]
0043e87b  50                        PUSH EAX
0043e87c  ffd2                      CALL EDX
0043e87e  85c0                      TEST EAX,EAX
0043e880  7d07                      JGE LAB_0043e889
0043e882  3d4c027688                CMP EAX,0x8876024c
0043e887  7502                      JNZ LAB_0043e88b
LAB_0043e889:
0043e889  33c0                      XOR EAX,EAX
LAB_0043e88b:
0043e88b  c3                        RET
