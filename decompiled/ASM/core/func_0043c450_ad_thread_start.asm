; Function: ad_thread_start (FUN_0043c450)
; Entry: 0x0043c450
; Size: 70 bytes

FUN_0043c450:
0043c450  51                        PUSH ECX
0043c451  56                        PUSH ESI
0043c452  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c457  ff15a0704400              CALL dword ptr [PTR_EnterCriticalSection_004470a0]  ; PTR_EnterCriticalSection_004470a0
0043c45d  8b3524844500              MOV ESI,dword ptr [DAT_00458424]  ; DAT_00458424
0043c463  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c468  ff159c704400              CALL dword ptr [PTR_LeaveCriticalSection_0044709c]  ; PTR_LeaveCriticalSection_0044709c
0043c46e  85f6                      TEST ESI,ESI
0043c470  5e                        POP ESI
0043c471  7521                      JNZ LAB_0043c494
0043c473  8d0424                    LEA EAX,[ESP]
0043c476  50                        PUSH EAX
0043c477  6a00                      PUSH 0x0
0043c479  6a00                      PUSH 0x0
0043c47b  6840c24300                PUSH FUN_0043c240  ; FUN_0043c240
0043c480  6a00                      PUSH 0x0
0043c482  6a00                      PUSH 0x0
0043c484  ff15b0704400              CALL dword ptr [PTR_CreateThread_004470b0]  ; PTR_CreateThread_004470b0
0043c48a  85c0                      TEST EAX,EAX
0043c48c  7506                      JNZ LAB_0043c494
0043c48e  ff15a8704400              CALL dword ptr [PTR_GetLastError_004470a8]  ; PTR_GetLastError_004470a8
LAB_0043c494:
0043c494  59                        POP ECX
0043c495  c3                        RET
