; Function: fkey_f9_destroy (FUN_00416f60)
; Entry: 0x00416f60
; Size: 78 bytes

FUN_00416f60:
00416f60  ba02000000                MOV EDX,0x2
00416f65  3915280c4500              CMP dword ptr [DAT_00450c28],EDX  ; DAT_00450c28
00416f6b  7d40                      JGE LAB_00416fad
00416f6d  8b44240c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00416f71  833800                    CMP dword ptr [EAX],0x0
00416f74  8d4aff                    LEA ECX,[EDX + -0x1]
00416f77  7408                      JZ LAB_00416f81
00416f79  390d2c844500              CMP dword ptr [DAT_0045842c],ECX  ; DAT_0045842c
00416f7f  752c                      JNZ LAB_00416fad
LAB_00416f81:
00416f81  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00416f85  833800                    CMP dword ptr [EAX],0x0
00416f88  7523                      JNZ LAB_00416fad
00416f8a  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00416f8e  80480880                  OR byte ptr [EAX + 0x8],0x80
00416f92  833ddc0b450000            CMP dword ptr [DAT_00450bdc],0x0  ; DAT_00450bdc
00416f99  7512                      JNZ LAB_00416fad
00416f9b  010d240c4500              ADD dword ptr [DAT_00450c24],ECX  ; DAT_00450c24
00416fa1  8915b80b4500              MOV dword ptr [DAT_00450bb8],EDX  ; DAT_00450bb8
00416fa7  890d280c4500              MOV dword ptr [DAT_00450c28],ECX  ; DAT_00450c28
LAB_00416fad:
00416fad  c3                        RET
