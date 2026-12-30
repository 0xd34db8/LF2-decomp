; Function: zlib_compress (FUN_0043f4b0)
; Entry: 0x0043f4b0
; Size: 30 bytes

FUN_0043f4b0:
0043f4b0  8b442410                  MOV EAX,dword ptr [ESP + Stack[0x10]]
0043f4b4  8b4c240c                  MOV ECX,dword ptr [ESP + Stack[0xc]]
0043f4b8  8b542408                  MOV EDX,dword ptr [ESP + Stack[0x8]]
0043f4bc  6aff                      PUSH -0x1
0043f4be  50                        PUSH EAX
0043f4bf  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0043f4c3  51                        PUSH ECX
0043f4c4  52                        PUSH EDX
0043f4c5  50                        PUSH EAX
0043f4c6  e835ffffff                CALL FUN_0043f400  ; FUN_0043f400
0043f4cb  c21000                    RET 0x10
