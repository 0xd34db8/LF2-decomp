; Function: unlock_fkeys_toggle (FUN_00416ca0)
; Entry: 0x00416ca0
; Size: 37 bytes

FUN_00416ca0:
00416ca0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416ca4  80480902                  OR byte ptr [EAX + 0x9],0x2
00416ca8  b801000000                MOV EAX,0x1
00416cad  2b052c844500              SUB EAX,dword ptr [DAT_0045842c]  ; DAT_0045842c
00416cb3  6a00                      PUSH 0x0
00416cb5  b91c564500                MOV ECX,DAT_0045561c  ; DAT_0045561c
00416cba  a32c844500                MOV [DAT_0045842c],EAX  ; DAT_0045842c
00416cbf  e86cadfeff                CALL FUN_00401a30  ; FUN_00401a30
00416cc4  c3                        RET
