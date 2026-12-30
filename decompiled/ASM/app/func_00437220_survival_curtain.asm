; Function: survival_curtain (FUN_00437220)
; Entry: 0x00437220
; Size: 480 bytes

FUN_00437220:
00437220  83ec0c                    SUB ESP,0xc
00437223  a12c1b4500                MOV EAX,[DAT_00451b2c]  ; DAT_00451b2c
00437228  83c001                    ADD EAX,0x1
0043722b  99                        CDQ
0043722c  890c24                    MOV dword ptr [ESP],ECX
0043722f  b90a000000                MOV ECX,0xa
00437234  f7f9                      IDIV ECX
00437236  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
0043723b  83f801                    CMP EAX,0x1
0043723e  53                        PUSH EBX
0043723f  55                        PUSH EBP
00437240  56                        PUSH ESI
00437241  57                        PUSH EDI
00437242  89152c1b4500              MOV dword ptr [DAT_00451b2c],EDX  ; DAT_00451b2c
00437248  7414                      JZ LAB_0043725e
0043724a  83f802                    CMP EAX,0x2
0043724d  740f                      JZ LAB_0043725e
0043724f  8b2d281b4500              MOV EBP,dword ptr [DAT_00451b28]  ; DAT_00451b28
00437255  85ed                      TEST EBP,EBP
00437257  751b                      JNZ LAB_00437274
00437259  8d69f7                    LEA EBP,[ECX + -0x9]
0043725c  eb10                      JMP LAB_0043726e
LAB_0043725e:
0043725e  8b2d281b4500              MOV EBP,dword ptr [DAT_00451b28]  ; DAT_00451b28
00437264  83fd01                    CMP EBP,0x1
00437267  750b                      JNZ LAB_00437274
00437269  bd02000000                MOV EBP,0x2
LAB_0043726e:
0043726e  892d281b4500              MOV dword ptr [DAT_00451b28],EBP  ; DAT_00451b28
LAB_00437274:
00437274  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
0043727a  8b9ca9b00f0000            MOV EBX,dword ptr [ECX + EBP*0x4 + 0xfb0]
00437281  b820030000                MOV EAX,0x320
00437286  2bc3                      SUB EAX,EBX
00437288  99                        CDQ
00437289  2bc2                      SUB EAX,EDX
0043728b  8b94a980170000            MOV EDX,dword ptr [ECX + EBP*0x4 + 0x1780]
00437292  8bf8                      MOV EDI,EAX
00437294  b808020000                MOV EAX,0x208
00437299  2bc2                      SUB EAX,EDX
0043729b  99                        CDQ
0043729c  2bc2                      SUB EAX,EDX
0043729e  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x4]]
004372a2  d1ff                      SAR EDI,0x1
004372a4  52                        PUSH EDX
004372a5  03df                      ADD EBX,EDI
004372a7  895c241c                  MOV dword ptr [ESP + local_4],EBX
004372ab  33db                      XOR EBX,EBX
004372ad  53                        PUSH EBX
004372ae  8bf0                      MOV ESI,EAX
004372b0  8b84a980170000            MOV EAX,dword ptr [ECX + EBP*0x4 + 0x1780]
004372b7  53                        PUSH EBX
004372b8  55                        PUSH EBP
004372b9  d1fe                      SAR ESI,0x1
004372bb  56                        PUSH ESI
004372bc  03c6                      ADD EAX,ESI
004372be  57                        PUSH EDI
004372bf  8944242c                  MOV dword ptr [ESP + local_8],EAX
004372c3  e8487d0000                CALL FUN_0043f010  ; FUN_0043f010
004372c8  bf0d000000                MOV EDI,0xd
004372cd  393d241b4500              CMP dword ptr [DAT_00451b24],EDI  ; DAT_00451b24
004372d3  7d3a                      JGE LAB_0043730f
004372d5  8305241b450001            ADD dword ptr [DAT_00451b24],0x1  ; DAT_00451b24
004372dc  8d642400                  LEA ESP,[ESP]
LAB_004372e0:
004372e0  53                        PUSH EBX
004372e1  b80d000000                MOV EAX,0xd
004372e6  2b05241b4500              SUB EAX,dword ptr [DAT_00451b24]  ; DAT_00451b24
004372ec  50                        PUSH EAX
004372ed  681a030000                PUSH 0x31a
004372f2  56                        PUSH ESI
004372f3  53                        PUSH EBX
004372f4  e867defdff                CALL FUN_00415160  ; FUN_00415160
004372f9  83c414                    ADD ESP,0x14
004372fc  83c60d                    ADD ESI,0xd
004372ff  83ef01                    SUB EDI,0x1
00437302  75dc                      JNZ LAB_004372e0
00437304  8b2d201b4500              MOV EBP,dword ptr [DAT_00451b20]  ; DAT_00451b20
0043730a  e983000000                JMP LAB_00437392
LAB_0043730f:
0043730f  8b2d201b4500              MOV EBP,dword ptr [DAT_00451b20]  ; DAT_00451b20
00437315  3beb                      CMP EBP,EBX
00437317  7534                      JNZ LAB_0043734d
00437319  8b4c2410                  MOV ECX,dword ptr [ESP + local_c]
0043731d  33c0                      XOR EAX,EAX
0043731f  81c194010000              ADD ECX,0x194
LAB_00437325:
00437325  8b11                      MOV EDX,dword ptr [ECX]
00437327  80bad100000000            CMP byte ptr [EDX + 0xd1],0x0
0043732e  7409                      JZ LAB_00437339
00437330  80baca00000000            CMP byte ptr [EDX + 0xca],0x0
00437337  740d                      JZ LAB_00437346
LAB_00437339:
00437339  83c001                    ADD EAX,0x1
0043733c  83c104                    ADD ECX,0x4
0043733f  83f808                    CMP EAX,0x8
00437342  7ce1                      JL LAB_00437325
00437344  eb4c                      JMP LAB_00437392
LAB_00437346:
00437346  bd01000000                MOV EBP,0x1
0043734b  eb3f                      JMP LAB_0043738c
LAB_0043734d:
0043734d  7e43                      JLE LAB_00437392
0043734f  90                        NOP
LAB_00437350:
00437350  53                        PUSH EBX
00437351  55                        PUSH EBP
00437352  681a030000                PUSH 0x31a
00437357  56                        PUSH ESI
00437358  53                        PUSH EBX
00437359  e802defdff                CALL FUN_00415160  ; FUN_00415160
0043735e  8b2d201b4500              MOV EBP,dword ptr [DAT_00451b20]  ; DAT_00451b20
00437364  83c414                    ADD ESP,0x14
00437367  83c60d                    ADD ESI,0xd
0043736a  83ef01                    SUB EDI,0x1
0043736d  75e1                      JNZ LAB_00437350
0043736f  83c501                    ADD EBP,0x1
00437372  83fd0d                    CMP EBP,0xd
00437375  892d201b4500              MOV dword ptr [DAT_00451b20],EBP  ; DAT_00451b20
0043737b  7c15                      JL LAB_00437392
0043737d  8305281b450001            ADD dword ptr [DAT_00451b28],0x1  ; DAT_00451b28
00437384  891d241b4500              MOV dword ptr [DAT_00451b24],EBX  ; DAT_00451b24
0043738a  33ed                      XOR EBP,EBP
LAB_0043738c:
0043738c  892d201b4500              MOV dword ptr [DAT_00451b20],EBP  ; DAT_00451b20
LAB_00437392:
00437392  be05000000                MOV ESI,0x5
00437397  39352c1b4500              CMP dword ptr [DAT_00451b2c],ESI  ; DAT_00451b2c
0043739d  7d2a                      JGE LAB_004373c9
0043739f  833d241b45000d            CMP dword ptr [DAT_00451b24],0xd  ; DAT_00451b24
004373a6  7521                      JNZ LAB_004373c9
004373a8  3beb                      CMP EBP,EBX
004373aa  751d                      JNZ LAB_004373c9
004373ac  8b4c2420                  MOV ECX,dword ptr [ESP + Stack[0x4]]
004373b0  8b542414                  MOV EDX,dword ptr [ESP + local_8]
004373b4  8b442418                  MOV EAX,dword ptr [ESP + local_4]
004373b8  51                        PUSH ECX
004373b9  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
004373bf  53                        PUSH EBX
004373c0  53                        PUSH EBX
004373c1  56                        PUSH ESI
004373c2  52                        PUSH EDX
004373c3  50                        PUSH EAX
004373c4  e8477c0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_004373c9:
004373c9  3935281b4500              CMP dword ptr [DAT_00451b28],ESI  ; DAT_00451b28
004373cf  7525                      JNZ LAB_004373f6
004373d1  8b4c2424                  MOV ECX,dword ptr [ESP + Stack[0x8]]
004373d5  c7010a000000              MOV dword ptr [ECX],0xa
004373db  8b4c2410                  MOV ECX,dword ptr [ESP + local_c]
004373df  891d281b4500              MOV dword ptr [DAT_00451b28],EBX  ; DAT_00451b28
004373e5  891d241b4500              MOV dword ptr [DAT_00451b24],EBX  ; DAT_00451b24
004373eb  e880a8ffff                CALL FUN_00431c70  ; FUN_00431c70
004373f0  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
LAB_004373f6:
004373f6  5f                        POP EDI
004373f7  5e                        POP ESI
004373f8  5d                        POP EBP
004373f9  5b                        POP EBX
004373fa  83c40c                    ADD ESP,0xc
004373fd  c20c00                    RET 0xc
