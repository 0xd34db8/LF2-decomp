; Function: sound_pan_calc_2 (FUN_00417090)
; Entry: 0x00417090
; Size: 211 bytes

FUN_00417090:
00417090  56                        PUSH ESI
00417091  57                        PUSH EDI
00417092  8b7c240c                  MOV EDI,dword ptr [ESP + Stack[0x4]]
00417096  2b3dc40b4500              SUB EDI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041709c  8d8738ffffff              LEA EAX,[EDI + 0xffffff38]
004170a2  85c0                      TEST EAX,EAX
004170a4  7d02                      JGE LAB_004170a8
004170a6  f7d8                      NEG EAX
LAB_004170a8:
004170a8  3dc8000000                CMP EAX,0xc8
004170ad  7d07                      JGE LAB_004170b6
004170af  be64000000                MOV ESI,0x64
004170b4  eb26                      JMP LAB_004170dc
LAB_004170b6:
004170b6  3d90010000                CMP EAX,0x190
004170bb  7d1d                      JGE LAB_004170da
004170bd  b990010000                MOV ECX,0x190
004170c2  2bc8                      SUB ECX,EAX
004170c4  6bc964                    IMUL ECX,ECX,0x64
004170c7  b81f85eb51                MOV EAX,0x51eb851f
004170cc  f7e9                      IMUL ECX
004170ce  c1fa06                    SAR EDX,0x6
004170d1  8bf2                      MOV ESI,EDX
004170d3  c1ee1f                    SHR ESI,0x1f
004170d6  03f2                      ADD ESI,EDX
004170d8  eb02                      JMP LAB_004170dc
LAB_004170da:
004170da  33f6                      XOR ESI,ESI
LAB_004170dc:
004170dc  8d87a8fdffff              LEA EAX,[EDI + 0xfffffda8]
004170e2  85c0                      TEST EAX,EAX
004170e4  7d02                      JGE LAB_004170e8
004170e6  f7d8                      NEG EAX
LAB_004170e8:
004170e8  3dc8000000                CMP EAX,0xc8
004170ed  7d07                      JGE LAB_004170f6
004170ef  b864000000                MOV EAX,0x64
004170f4  eb26                      JMP LAB_0041711c
LAB_004170f6:
004170f6  3d90010000                CMP EAX,0x190
004170fb  7d1d                      JGE LAB_0041711a
004170fd  b990010000                MOV ECX,0x190
00417102  2bc8                      SUB ECX,EAX
00417104  6bc964                    IMUL ECX,ECX,0x64
00417107  b81f85eb51                MOV EAX,0x51eb851f
0041710c  f7e9                      IMUL ECX
0041710e  c1fa06                    SAR EDX,0x6
00417111  8bc2                      MOV EAX,EDX
00417113  c1e81f                    SHR EAX,0x1f
00417116  03c2                      ADD EAX,EDX
00417118  eb02                      JMP LAB_0041711c
LAB_0041711a:
0041711a  33c0                      XOR EAX,EAX
LAB_0041711c:
0041711c  8b4c2410                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00417120  833c8d103e450000          CMP dword ptr [ECX*0x4 + DAT_00453e10],0x0  ; DAT_00453e10
00417128  7516                      JNZ LAB_00417140
0041712a  c7048de827450000000000    MOV dword ptr [ECX*0x4 + DAT_004527e8],0x0  ; DAT_004527e8
00417135  c7048dc854450000000000    MOV dword ptr [ECX*0x4 + DAT_004554c8],0x0  ; DAT_004554c8
LAB_00417140:
00417140  01348de8274500            ADD dword ptr [ECX*0x4 + DAT_004527e8],ESI  ; DAT_004527e8
00417147  01048dc8544500            ADD dword ptr [ECX*0x4 + DAT_004554c8],EAX  ; DAT_004554c8
0041714e  c7048d103e450001000000    MOV dword ptr [ECX*0x4 + DAT_00453e10],0x1  ; DAT_00453e10
00417159  8d0c8dc8544500            LEA ECX,[ECX*0x4 + DAT_004554c8]  ; DAT_004554c8
00417160  5f                        POP EDI
00417161  5e                        POP ESI
00417162  c3                        RET
