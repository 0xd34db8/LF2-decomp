; Function: overlap (FUN_004171c0)
; Entry: 0x004171c0
; Size: 61 bytes

FUN_004171c0:
004171c0  8b4c2414                  MOV ECX,dword ptr [ESP + Stack[0x14]]
004171c4  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004171c8  8bd1                      MOV EDX,ECX
004171ca  2bd0                      SUB EDX,EAX
004171cc  3b54240c                  CMP EDX,dword ptr [ESP + Stack[0xc]]
004171d0  7d28                      JGE LAB_004171fa
004171d2  2bc1                      SUB EAX,ECX
004171d4  3b44241c                  CMP EAX,dword ptr [ESP + Stack[0x1c]]
004171d8  7d20                      JGE LAB_004171fa
004171da  8b4c2418                  MOV ECX,dword ptr [ESP + Stack[0x18]]
004171de  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004171e2  8bd1                      MOV EDX,ECX
004171e4  2bd0                      SUB EDX,EAX
004171e6  3b542410                  CMP EDX,dword ptr [ESP + Stack[0x10]]
004171ea  7d0e                      JGE LAB_004171fa
004171ec  2bc1                      SUB EAX,ECX
004171ee  3b442420                  CMP EAX,dword ptr [ESP + Stack[0x20]]
004171f2  7d06                      JGE LAB_004171fa
004171f4  b801000000                MOV EAX,0x1
004171f9  c3                        RET
LAB_004171fa:
004171fa  33c0                      XOR EAX,EAX
004171fc  c3                        RET
