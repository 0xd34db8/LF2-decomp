; Function: abs (FUN_004034e0)
; Entry: 0x004034e0
; Size: 11 bytes

FUN_004034e0:
004034e0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004034e4  85c0                      TEST EAX,EAX
004034e6  7d02                      JGE LAB_004034ea
004034e8  f7d8                      NEG EAX
LAB_004034ea:
004034ea  c3                        RET
