; Function: sound_pan_calc_1 (FUN_00416fb0)
; Entry: 0x00416fb0
; Size: 211 bytes

FUN_00416fb0:
00416fb0  56                        PUSH ESI
00416fb1  57                        PUSH EDI
00416fb2  8b7c240c                  MOV EDI,dword ptr [ESP + Stack[0x4]]
00416fb6  2b3dc40b4500              SUB EDI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
00416fbc  8d8738ffffff              LEA EAX,[EDI + 0xffffff38]
00416fc2  85c0                      TEST EAX,EAX
00416fc4  7d02                      JGE LAB_00416fc8
00416fc6  f7d8                      NEG EAX
LAB_00416fc8:
00416fc8  3dc8000000                CMP EAX,0xc8
00416fcd  7d07                      JGE LAB_00416fd6
00416fcf  be64000000                MOV ESI,0x64
00416fd4  eb26                      JMP LAB_00416ffc
LAB_00416fd6:
00416fd6  3d90010000                CMP EAX,0x190
00416fdb  7d1d                      JGE LAB_00416ffa
00416fdd  b990010000                MOV ECX,0x190
00416fe2  2bc8                      SUB ECX,EAX
00416fe4  6bc964                    IMUL ECX,ECX,0x64
00416fe7  b81f85eb51                MOV EAX,0x51eb851f
00416fec  f7e9                      IMUL ECX
00416fee  c1fa06                    SAR EDX,0x6
00416ff1  8bf2                      MOV ESI,EDX
00416ff3  c1ee1f                    SHR ESI,0x1f
00416ff6  03f2                      ADD ESI,EDX
00416ff8  eb02                      JMP LAB_00416ffc
LAB_00416ffa:
00416ffa  33f6                      XOR ESI,ESI
LAB_00416ffc:
00416ffc  8d87a8fdffff              LEA EAX,[EDI + 0xfffffda8]
00417002  85c0                      TEST EAX,EAX
00417004  7d02                      JGE LAB_00417008
00417006  f7d8                      NEG EAX
LAB_00417008:
00417008  3dc8000000                CMP EAX,0xc8
0041700d  7d07                      JGE LAB_00417016
0041700f  b864000000                MOV EAX,0x64
00417014  eb26                      JMP LAB_0041703c
LAB_00417016:
00417016  3d90010000                CMP EAX,0x190
0041701b  7d1d                      JGE LAB_0041703a
0041701d  b990010000                MOV ECX,0x190
00417022  2bc8                      SUB ECX,EAX
00417024  6bc964                    IMUL ECX,ECX,0x64
00417027  b81f85eb51                MOV EAX,0x51eb851f
0041702c  f7e9                      IMUL ECX
0041702e  c1fa06                    SAR EDX,0x6
00417031  8bc2                      MOV EAX,EDX
00417033  c1e81f                    SHR EAX,0x1f
00417036  03c2                      ADD EAX,EDX
00417038  eb02                      JMP LAB_0041703c
LAB_0041703a:
0041703a  33c0                      XOR EAX,EAX
LAB_0041703c:
0041703c  8b4c2410                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417040  833c8d8875450000          CMP dword ptr [ECX*0x4 + DAT_00457588],0x0  ; DAT_00457588
00417048  7516                      JNZ LAB_00417060
0041704a  c7048dc87b450000000000    MOV dword ptr [ECX*0x4 + DAT_00457bc8],0x0  ; DAT_00457bc8
00417055  c7048d7021450000000000    MOV dword ptr [ECX*0x4 + DAT_00452170],0x0  ; DAT_00452170
LAB_00417060:
00417060  01348dc87b4500            ADD dword ptr [ECX*0x4 + DAT_00457bc8],ESI  ; DAT_00457bc8
00417067  01048d70214500            ADD dword ptr [ECX*0x4 + DAT_00452170],EAX  ; DAT_00452170
0041706e  c7048d8875450001000000    MOV dword ptr [ECX*0x4 + DAT_00457588],0x1  ; DAT_00457588
00417079  8d0c8d70214500            LEA ECX,[ECX*0x4 + DAT_00452170]  ; DAT_00452170
00417080  5f                        POP EDI
00417081  5e                        POP ESI
00417082  c3                        RET
