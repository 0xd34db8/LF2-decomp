; Function: window_destroy (FUN_00401ae0)
; Entry: 0x00401ae0
; Size: 22 bytes

FUN_00401ae0:
00401ae0  e89bffffff                CALL FUN_00401a80  ; FUN_00401a80
00401ae5  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
00401aea  85c0                      TEST EAX,EAX
00401aec  7407                      JZ LAB_00401af5
00401aee  50                        PUSH EAX
00401aef  ff15cc714400              CALL dword ptr [PTR_DestroyWindow_004471cc]  ; PTR_DestroyWindow_004471cc
LAB_00401af5:
00401af5  c3                        RET
