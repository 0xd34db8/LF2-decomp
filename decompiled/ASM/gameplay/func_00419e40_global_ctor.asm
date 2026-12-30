; Function: global_ctor (FUN_00419e40)
; Entry: 0x00419e40
; Size: 32 bytes

FUN_00419e40:
00419e40  56                        PUSH ESI
00419e41  8bf1                      MOV ESI,ECX
00419e43  6890010000                PUSH 0x190
00419e48  8d4604                    LEA EAX,[ESI + 0x4]
00419e4b  6a00                      PUSH 0x0
00419e4d  50                        PUSH EAX
00419e4e  c70600000000              MOV dword ptr [ESI],0x0
00419e54  e847b20200                CALL memset  ; memset
00419e59  83c40c                    ADD ESP,0xc
00419e5c  8bc6                      MOV EAX,ESI
00419e5e  5e                        POP ESI
00419e5f  c3                        RET
