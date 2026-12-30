; Function: win32_message_pump (FUN_0043d230)
; Entry: 0x0043d230
; Size: 71 bytes

FUN_0043d230:
0043d230  83ec1c                    SUB ESP,0x1c
0043d233  6a00                      PUSH 0x0
0043d235  6a00                      PUSH 0x0
0043d237  6a00                      PUSH 0x0
0043d239  6a00                      PUSH 0x0
0043d23b  8d442410                  LEA EAX,[ESP + 0x10]
0043d23f  50                        PUSH EAX
0043d240  ff1504724400              CALL dword ptr [PTR_PeekMessageA_00447204]  ; PTR_PeekMessageA_00447204
0043d246  85c0                      TEST EAX,EAX
0043d248  7429                      JZ LAB_0043d273
0043d24a  6a00                      PUSH 0x0
0043d24c  6a00                      PUSH 0x0
0043d24e  6a00                      PUSH 0x0
0043d250  8d4c240c                  LEA ECX,[ESP + 0xc]
0043d254  51                        PUSH ECX
0043d255  ff1508724400              CALL dword ptr [PTR_GetMessageA_00447208]  ; PTR_GetMessageA_00447208
0043d25b  85c0                      TEST EAX,EAX
0043d25d  7414                      JZ LAB_0043d273
0043d25f  8d1424                    LEA EDX,[ESP]
0043d262  52                        PUSH EDX
0043d263  ff15c0714400              CALL dword ptr [PTR_TranslateMessage_004471c0]  ; PTR_TranslateMessage_004471c0
0043d269  8d0424                    LEA EAX,[ESP]
0043d26c  50                        PUSH EAX
0043d26d  ff1510724400              CALL dword ptr [PTR_DispatchMessageA_00447210]  ; PTR_DispatchMessageA_00447210
LAB_0043d273:
0043d273  83c41c                    ADD ESP,0x1c
0043d276  c3                        RET
