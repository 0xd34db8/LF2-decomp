; Function: ddraw_release (FUN_00401a80)
; Entry: 0x00401a80
; Size: 87 bytes

FUN_00401a80:
00401a80  833d7875450000            CMP dword ptr [DAT_00457578],0x0  ; DAT_00457578
00401a87  744d                      JZ LAB_00401ad6
00401a89  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00401a8e  85c0                      TEST EAX,EAX
00401a90  7412                      JZ LAB_00401aa4
00401a92  8b08                      MOV ECX,dword ptr [EAX]
00401a94  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401a97  50                        PUSH EAX
00401a98  ffd2                      CALL EDX
00401a9a  c7050856450000000000      MOV dword ptr [DAT_00455608],0x0  ; DAT_00455608
LAB_00401aa4:
00401aa4  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
00401aa9  85c0                      TEST EAX,EAX
00401aab  7412                      JZ LAB_00401abf
00401aad  8b08                      MOV ECX,dword ptr [EAX]
00401aaf  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401ab2  50                        PUSH EAX
00401ab3  ffd2                      CALL EDX
00401ab5  c7053456450000000000      MOV dword ptr [DAT_00455634],0x0  ; DAT_00455634
LAB_00401abf:
00401abf  a178754500                MOV EAX,[DAT_00457578]  ; DAT_00457578
00401ac4  8b08                      MOV ECX,dword ptr [EAX]
00401ac6  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401ac9  50                        PUSH EAX
00401aca  ffd2                      CALL EDX
00401acc  c7057875450000000000      MOV dword ptr [DAT_00457578],0x0  ; DAT_00457578
LAB_00401ad6:
00401ad6  c3                        RET
