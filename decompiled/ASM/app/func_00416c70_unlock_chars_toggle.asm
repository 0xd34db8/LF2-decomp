; Function: unlock_chars_toggle (FUN_00416c70)
; Entry: 0x00416c70
; Size: 37 bytes

FUN_00416c70:
00416c70  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416c74  80480901                  OR byte ptr [EAX + 0x9],0x1
00416c78  b801000000                MOV EAX,0x1
00416c7d  2b0528844500              SUB EAX,dword ptr [DAT_00458428]  ; DAT_00458428
00416c83  6a00                      PUSH 0x0
00416c85  b918564500                MOV ECX,DAT_00455618  ; DAT_00455618
00416c8a  a328844500                MOV [DAT_00458428],EAX  ; DAT_00458428
00416c8f  e89cadfeff                CALL FUN_00401a30  ; FUN_00401a30
00416c94  c3                        RET
