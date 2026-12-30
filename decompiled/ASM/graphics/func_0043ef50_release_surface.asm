; Function: release_surface (FUN_0043ef50)
; Entry: 0x0043ef50
; Size: 25 bytes

FUN_0043ef50:
0043ef50  56                        PUSH ESI
0043ef51  8bf1                      MOV ESI,ECX
0043ef53  8b06                      MOV EAX,dword ptr [ESI]
0043ef55  85c0                      TEST EAX,EAX
0043ef57  740e                      JZ LAB_0043ef67
0043ef59  8b08                      MOV ECX,dword ptr [EAX]
0043ef5b  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0043ef5e  50                        PUSH EAX
0043ef5f  ffd2                      CALL EDX
0043ef61  c70600000000              MOV dword ptr [ESI],0x0
LAB_0043ef67:
0043ef67  5e                        POP ESI
0043ef68  c3                        RET
