; Function: net_lobby_input_ctor (FUN_004031b0)
; Entry: 0x004031b0
; Size: 19 bytes

FUN_004031b0:
004031b0  8bc1                      MOV EAX,ECX  ; DAT_00458440
004031b2  33c9                      XOR ECX,ECX
004031b4  8908                      MOV dword ptr [EAX],ECX  ; DAT_00458440
004031b6  898830010000              MOV dword ptr [EAX + 0x130],ECX  ; DAT_00458570
004031bc  898834010000              MOV dword ptr [EAX + 0x134],ECX  ; DAT_00458574
004031c2  c3                        RET
