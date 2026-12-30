; Function: consume_key_press (FUN_00415140)
; Entry: 0x00415140
; Size: 29 bytes

FUN_00415140:
00415140  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00415144  80b87853450064            CMP byte ptr [EAX + DAT_00455378],0x64  ; DAT_00455378
0041514b  750d                      JNZ LAB_0041515a
0041514d  c6807853450075            MOV byte ptr [EAX + DAT_00455378],0x75  ; DAT_00455378
00415154  b801000000                MOV EAX,0x1
00415159  c3                        RET
LAB_0041515a:
0041515a  33c0                      XOR EAX,EAX
0041515c  c3                        RET
