; Function: replay_buffer_slot_free (FUN_0043d280)
; Entry: 0x0043d280
; Size: 29 bytes

FUN_0043d280:
0043d280  56                        PUSH ESI
0043d281  8b742408                  MOV ESI,dword ptr [ESP + Stack[0x4]]
0043d285  8b06                      MOV EAX,dword ptr [ESI]
0043d287  85c0                      TEST EAX,EAX
0043d289  7410                      JZ LAB_0043d29b
0043d28b  50                        PUSH EAX
0043d28c  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043d292  83c404                    ADD ESP,0x4
0043d295  c70600000000              MOV dword ptr [ESI],0x0
LAB_0043d29b:
0043d29b  5e                        POP ESI
0043d29c  c3                        RET
