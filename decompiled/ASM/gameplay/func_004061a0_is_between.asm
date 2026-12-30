; Function: is_between (FUN_004061a0)
; Entry: 0x004061a0
; Size: 37 bytes

FUN_004061a0:
004061a0  8b542404                  MOV EDX,dword ptr [ESP + Stack[0x4]]
004061a4  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004061a8  3bd0                      CMP EDX,EAX
004061aa  8b4c240c                  MOV ECX,dword ptr [ESP + Stack[0xc]]
004061ae  7d0a                      JGE LAB_004061ba
004061b0  3bc8                      CMP ECX,EAX
004061b2  7e08                      JLE LAB_004061bc
LAB_004061b4:
004061b4  b801000000                MOV EAX,0x1
004061b9  c3                        RET
LAB_004061ba:
004061ba  3bc8                      CMP ECX,EAX
LAB_004061bc:
004061bc  7d04                      JGE LAB_004061c2
004061be  3bc2                      CMP EAX,EDX
004061c0  7cf2                      JL LAB_004061b4
LAB_004061c2:
004061c2  33c0                      XOR EAX,EAX
004061c4  c3                        RET
