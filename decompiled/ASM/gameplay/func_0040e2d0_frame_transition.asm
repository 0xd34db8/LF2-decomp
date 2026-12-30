; Function: frame_transition (FUN_0040e2d0)
; Entry: 0x0040e2d0
; Size: 376 bytes

FUN_0040e2d0:
0040e2d0  51                        PUSH ECX
0040e2d1  53                        PUSH EBX
0040e2d2  8b5c240c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
0040e2d6  85db                      TEST EBX,EBX
0040e2d8  56                        PUSH ESI
0040e2d9  c744240800000000          MOV dword ptr [ESP + local_4],0x0
0040e2e1  7d0a                      JGE LAB_0040e2ed
0040e2e3  f7db                      NEG EBX
0040e2e5  c744240801000000          MOV dword ptr [ESP + local_4],0x1
LAB_0040e2ed:
0040e2ed  81fbe7030000              CMP EBX,0x3e7
0040e2f3  7502                      JNZ LAB_0040e2f7
0040e2f5  33db                      XOR EBX,EBX
LAB_0040e2f7:
0040e2f7  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0040e2fd  8bc3                      MOV EAX,EBX
0040e2ff  69c078010000              IMUL EAX,EAX,0x178
0040e305  80bc02a407000000          CMP byte ptr [EDX + EAX*0x1 + 0x7a4],0x0
0040e30d  8d3402                    LEA ESI,[EDX + EAX*0x1]
0040e310  0f842c010000              JZ LAB_0040e442
0040e316  833d34d0440000            CMP dword ptr [DAT_0044d034],0x0  ; DAT_0044d034
0040e31d  753a                      JNZ LAB_0040e359
0040e31f  5e                        POP ESI
0040e320  895970                    MOV dword ptr [ECX + 0x70],EBX
0040e323  c681bf00000000            MOV byte ptr [ECX + 0xbf],0x0
0040e32a  c681be00000000            MOV byte ptr [ECX + 0xbe],0x0
0040e331  c681c000000000            MOV byte ptr [ECX + 0xc0],0x0
0040e338  c681c500000000            MOV byte ptr [ECX + 0xc5],0x0
0040e33f  c681c400000000            MOV byte ptr [ECX + 0xc4],0x0
0040e346  c681c300000000            MOV byte ptr [ECX + 0xc3],0x0
0040e34d  c681c200000000            MOV byte ptr [ECX + 0xc2],0x0
0040e354  5b                        POP EBX
0040e355  59                        POP ECX
0040e356  c20400                    RET 0x4
LAB_0040e359:
0040e359  8b86f0070000              MOV EAX,dword ptr [ESI + 0x7f0]
0040e35f  57                        PUSH EDI
0040e360  99                        CDQ
0040e361  bfe8030000                MOV EDI,0x3e8
0040e366  f7ff                      IDIV EDI
0040e368  8bb908030000              MOV EDI,dword ptr [ECX + 0x308]
0040e36e  3bfa                      CMP EDI,EDX
0040e370  0f8ccb000000              JL LAB_0040e441
0040e376  8d0480                    LEA EAX,[EAX + EAX*0x4]
0040e379  55                        PUSH EBP
0040e37a  8ba9fc020000              MOV EBP,dword ptr [ECX + 0x2fc]
0040e380  03c0                      ADD EAX,EAX
0040e382  3be8                      CMP EBP,EAX
0040e384  0f8eb6000000              JLE LAB_0040e440
0040e38a  8b96f0070000              MOV EDX,dword ptr [ESI + 0x7f0]
0040e390  b8d34d6210                MOV EAX,0x10624dd3
0040e395  f7ea                      IMUL EDX
0040e397  c1fa06                    SAR EDX,0x6
0040e39a  8bc2                      MOV EAX,EDX
0040e39c  c1e81f                    SHR EAX,0x1f
0040e39f  03c2                      ADD EAX,EDX
0040e3a1  8d1480                    LEA EDX,[EAX + EAX*0x4]
0040e3a4  03d2                      ADD EDX,EDX
0040e3a6  2bea                      SUB EBP,EDX
0040e3a8  89a9fc020000              MOV dword ptr [ECX + 0x2fc],EBP
0040e3ae  8b86f0070000              MOV EAX,dword ptr [ESI + 0x7f0]
0040e3b4  99                        CDQ
0040e3b5  bde8030000                MOV EBP,0x3e8
0040e3ba  f7fd                      IDIV EBP
0040e3bc  b8d34d6210                MOV EAX,0x10624dd3
0040e3c1  2bfa                      SUB EDI,EDX
0040e3c3  89b908030000              MOV dword ptr [ECX + 0x308],EDI
0040e3c9  8b96f0070000              MOV EDX,dword ptr [ESI + 0x7f0]
0040e3cf  f7ea                      IMUL EDX
0040e3d1  c1fa06                    SAR EDX,0x6
0040e3d4  8bc2                      MOV EAX,EDX
0040e3d6  c1e81f                    SHR EAX,0x1f
0040e3d9  03c2                      ADD EAX,EDX
0040e3db  8d0480                    LEA EAX,[EAX + EAX*0x4]
0040e3de  03c0                      ADD EAX,EAX
0040e3e0  01814c030000              ADD dword ptr [ECX + 0x34c],EAX
0040e3e6  8b86f0070000              MOV EAX,dword ptr [ESI + 0x7f0]
0040e3ec  99                        CDQ
0040e3ed  8bf5                      MOV ESI,EBP
0040e3ef  f7fe                      IDIV ESI
0040e3f1  895970                    MOV dword ptr [ECX + 0x70],EBX
0040e3f4  019150030000              ADD dword ptr [ECX + 0x350],EDX
0040e3fa  837c241001                CMP dword ptr [ESP + local_4],0x1
0040e3ff  750e                      JNZ LAB_0040e40f
0040e401  b201                      MOV DL,0x1
0040e403  2a9180000000              SUB DL,byte ptr [ECX + 0x80]
0040e409  889180000000              MOV byte ptr [ECX + 0x80],DL
LAB_0040e40f:
0040e40f  c681bf00000000            MOV byte ptr [ECX + 0xbf],0x0
0040e416  c681be00000000            MOV byte ptr [ECX + 0xbe],0x0
0040e41d  c681c000000000            MOV byte ptr [ECX + 0xc0],0x0
0040e424  c681c500000000            MOV byte ptr [ECX + 0xc5],0x0
0040e42b  c681c400000000            MOV byte ptr [ECX + 0xc4],0x0
0040e432  c681c300000000            MOV byte ptr [ECX + 0xc3],0x0
0040e439  c681c200000000            MOV byte ptr [ECX + 0xc2],0x0
LAB_0040e440:
0040e440  5d                        POP EBP
LAB_0040e441:
0040e441  5f                        POP EDI
LAB_0040e442:
0040e442  5e                        POP ESI
0040e443  5b                        POP EBX
0040e444  59                        POP ECX
0040e445  c20400                    RET 0x4
