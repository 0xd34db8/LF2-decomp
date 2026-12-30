; Function: vk_to_char (FUN_00422f60)
; Entry: 0x00422f60
; Size: 707 bytes

FUN_00422f60:
00422f60  53                        PUSH EBX
00422f61  8b5c2408                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00422f65  32c0                      XOR AL,AL
00422f67  83fb20                    CMP EBX,0x20
00422f6a  7504                      JNZ LAB_00422f70
00422f6c  8ac3                      MOV AL,BL
00422f6e  5b                        POP EBX
00422f6f  c3                        RET
LAB_00422f70:
00422f70  8d4bbf                    LEA ECX,[EBX + -0x41]
00422f73  83f919                    CMP ECX,0x19
00422f76  56                        PUSH ESI
00422f77  773e                      JA LAB_00422fb7
00422f79  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00422f80  8b35e8714400              MOV ESI,dword ptr [PTR_GetKeyState_004471e8]  ; PTR_GetKeyState_004471e8
00422f86  7509                      JNZ LAB_00422f91
00422f88  6a14                      PUSH 0x14
00422f8a  ffd6                      CALL ESI
00422f8c  6685c0                    TEST AX,AX
00422f8f  7416                      JZ LAB_00422fa7
LAB_00422f91:
00422f91  6a14                      PUSH 0x14
00422f93  ffd6                      CALL ESI
00422f95  6685c0                    TEST AX,AX
00422f98  0f8e82000000              JLE LAB_00423020
00422f9e  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00422fa5  7479                      JZ LAB_00423020
LAB_00422fa7:
00422fa7  8ac3                      MOV AL,BL
LAB_00422fa9:
00422fa9  83fb21                    CMP EBX,0x21
00422fac  0f8517020000              JNZ LAB_004231c9
00422fb2  5e                        POP ESI
00422fb3  b039                      MOV AL,0x39
00422fb5  5b                        POP EBX
00422fb6  c3                        RET
LAB_00422fb7:
00422fb7  8d53a0                    LEA EDX,[EBX + -0x60]
00422fba  83fa09                    CMP EDX,0x9
00422fbd  7706                      JA LAB_00422fc5
00422fbf  8ac3                      MOV AL,BL
00422fc1  2c30                      SUB AL,0x30
00422fc3  ebe4                      JMP LAB_00422fa9
LAB_00422fc5:
00422fc5  83fb6b                    CMP EBX,0x6b
00422fc8  747e                      JZ LAB_00423048
00422fca  83fb6d                    CMP EBX,0x6d
00422fcd  0f846b010000              JZ LAB_0042313e
00422fd3  83fb6a                    CMP EBX,0x6a
00422fd6  0f8431010000              JZ LAB_0042310d
00422fdc  83fb6f                    CMP EBX,0x6f
00422fdf  0f84ce010000              JZ LAB_004231b3
00422fe5  83fb6e                    CMP EBX,0x6e
00422fe8  0f84b8010000              JZ LAB_004231a6
00422fee  8d4bbf                    LEA ECX,[EBX + -0x41]
00422ff1  83f919                    CMP ECX,0x19
00422ff4  7730                      JA LAB_00423026
00422ff6  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
00422ffd  8b35e8714400              MOV ESI,dword ptr [PTR_GetKeyState_004471e8]  ; PTR_GetKeyState_004471e8
00423003  7509                      JNZ LAB_0042300e
00423005  6a14                      PUSH 0x14
00423007  ffd6                      CALL ESI
00423009  6685c0                    TEST AX,AX
0042300c  7499                      JZ LAB_00422fa7
LAB_0042300e:
0042300e  6a14                      PUSH 0x14
00423010  ffd6                      CALL ESI
00423012  6685c0                    TEST AX,AX
00423015  7e09                      JLE LAB_00423020
00423017  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
0042301e  7587                      JNZ LAB_00422fa7
LAB_00423020:
00423020  8ac3                      MOV AL,BL
00423022  0420                      ADD AL,0x20
00423024  eb83                      JMP LAB_00422fa9
LAB_00423026:
00423026  803d8853450064            CMP byte ptr [DAT_00455388],0x64  ; DAT_00455388
0042302d  0f85f7000000              JNZ LAB_0042312a
00423033  81fbbd000000              CMP EBX,0xbd
00423039  7505                      JNZ LAB_00423040
0042303b  5e                        POP ESI
0042303c  b05f                      MOV AL,0x5f
0042303e  5b                        POP EBX
0042303f  c3                        RET
LAB_00423040:
00423040  81fbbb000000              CMP EBX,0xbb
00423046  7505                      JNZ LAB_0042304d
LAB_00423048:
00423048  5e                        POP ESI
00423049  b02b                      MOV AL,0x2b
0042304b  5b                        POP EBX
0042304c  c3                        RET
LAB_0042304d:
0042304d  81fbdb000000              CMP EBX,0xdb
00423053  7505                      JNZ LAB_0042305a
00423055  5e                        POP ESI
00423056  b07b                      MOV AL,0x7b
00423058  5b                        POP EBX
00423059  c3                        RET
LAB_0042305a:
0042305a  81fbdd000000              CMP EBX,0xdd
00423060  7505                      JNZ LAB_00423067
00423062  5e                        POP ESI
00423063  b07d                      MOV AL,0x7d
00423065  5b                        POP EBX
00423066  c3                        RET
LAB_00423067:
00423067  81fbba000000              CMP EBX,0xba
0042306d  7505                      JNZ LAB_00423074
0042306f  5e                        POP ESI
00423070  b03a                      MOV AL,0x3a
00423072  5b                        POP EBX
00423073  c3                        RET
LAB_00423074:
00423074  81fbde000000              CMP EBX,0xde
0042307a  7505                      JNZ LAB_00423081
0042307c  5e                        POP ESI
0042307d  b022                      MOV AL,0x22
0042307f  5b                        POP EBX
00423080  c3                        RET
LAB_00423081:
00423081  81fbdc000000              CMP EBX,0xdc
00423087  7505                      JNZ LAB_0042308e
00423089  5e                        POP ESI
0042308a  b07c                      MOV AL,0x7c
0042308c  5b                        POP EBX
0042308d  c3                        RET
LAB_0042308e:
0042308e  81fbbc000000              CMP EBX,0xbc
00423094  7505                      JNZ LAB_0042309b
00423096  5e                        POP ESI
00423097  b03c                      MOV AL,0x3c
00423099  5b                        POP EBX
0042309a  c3                        RET
LAB_0042309b:
0042309b  81fbbe000000              CMP EBX,0xbe
004230a1  7505                      JNZ LAB_004230a8
004230a3  5e                        POP ESI
004230a4  b03e                      MOV AL,0x3e
004230a6  5b                        POP EBX
004230a7  c3                        RET
LAB_004230a8:
004230a8  81fbbf000000              CMP EBX,0xbf
004230ae  7505                      JNZ LAB_004230b5
004230b0  5e                        POP ESI
004230b1  b03f                      MOV AL,0x3f
004230b3  5b                        POP EBX
004230b4  c3                        RET
LAB_004230b5:
004230b5  81fbc0000000              CMP EBX,0xc0
004230bb  7505                      JNZ LAB_004230c2
004230bd  5e                        POP ESI
004230be  b07e                      MOV AL,0x7e
004230c0  5b                        POP EBX
004230c1  c3                        RET
LAB_004230c2:
004230c2  83fb31                    CMP EBX,0x31
004230c5  7505                      JNZ LAB_004230cc
004230c7  5e                        POP ESI
004230c8  b021                      MOV AL,0x21
004230ca  5b                        POP EBX
004230cb  c3                        RET
LAB_004230cc:
004230cc  83fb32                    CMP EBX,0x32
004230cf  7505                      JNZ LAB_004230d6
004230d1  5e                        POP ESI
004230d2  b040                      MOV AL,0x40
004230d4  5b                        POP EBX
004230d5  c3                        RET
LAB_004230d6:
004230d6  83fb33                    CMP EBX,0x33
004230d9  7505                      JNZ LAB_004230e0
004230db  5e                        POP ESI
004230dc  b023                      MOV AL,0x23
004230de  5b                        POP EBX
004230df  c3                        RET
LAB_004230e0:
004230e0  83fb34                    CMP EBX,0x34
004230e3  7505                      JNZ LAB_004230ea
004230e5  5e                        POP ESI
004230e6  b024                      MOV AL,0x24
004230e8  5b                        POP EBX
004230e9  c3                        RET
LAB_004230ea:
004230ea  83fb35                    CMP EBX,0x35
004230ed  7505                      JNZ LAB_004230f4
004230ef  5e                        POP ESI
004230f0  b025                      MOV AL,0x25
004230f2  5b                        POP EBX
004230f3  c3                        RET
LAB_004230f4:
004230f4  83fb36                    CMP EBX,0x36
004230f7  7505                      JNZ LAB_004230fe
004230f9  5e                        POP ESI
004230fa  b05e                      MOV AL,0x5e
004230fc  5b                        POP EBX
004230fd  c3                        RET
LAB_004230fe:
004230fe  83fb37                    CMP EBX,0x37
00423101  7505                      JNZ LAB_00423108
00423103  5e                        POP ESI
00423104  b026                      MOV AL,0x26
00423106  5b                        POP EBX
00423107  c3                        RET
LAB_00423108:
00423108  83fb38                    CMP EBX,0x38
0042310b  7505                      JNZ LAB_00423112
LAB_0042310d:
0042310d  5e                        POP ESI
0042310e  b02a                      MOV AL,0x2a
00423110  5b                        POP EBX
00423111  c3                        RET
LAB_00423112:
00423112  83fb39                    CMP EBX,0x39
00423115  7505                      JNZ LAB_0042311c
00423117  5e                        POP ESI
00423118  b028                      MOV AL,0x28
0042311a  5b                        POP EBX
0042311b  c3                        RET
LAB_0042311c:
0042311c  83fb30                    CMP EBX,0x30
0042311f  0f8584feffff              JNZ LAB_00422fa9
00423125  5e                        POP ESI
00423126  b029                      MOV AL,0x29
00423128  5b                        POP EBX
00423129  c3                        RET
LAB_0042312a:
0042312a  8d53d0                    LEA EDX,[EBX + -0x30]
0042312d  83fa09                    CMP EDX,0x9
00423130  0f8671feffff              JBE LAB_00422fa7
00423136  81fbbd000000              CMP EBX,0xbd
0042313c  7505                      JNZ LAB_00423143
LAB_0042313e:
0042313e  5e                        POP ESI
0042313f  b02d                      MOV AL,0x2d
00423141  5b                        POP EBX
00423142  c3                        RET
LAB_00423143:
00423143  81fbbb000000              CMP EBX,0xbb
00423149  7505                      JNZ LAB_00423150
0042314b  5e                        POP ESI
0042314c  b03d                      MOV AL,0x3d
0042314e  5b                        POP EBX
0042314f  c3                        RET
LAB_00423150:
00423150  81fbdb000000              CMP EBX,0xdb
00423156  7505                      JNZ LAB_0042315d
00423158  5e                        POP ESI
00423159  b05b                      MOV AL,0x5b
0042315b  5b                        POP EBX
0042315c  c3                        RET
LAB_0042315d:
0042315d  81fbdd000000              CMP EBX,0xdd
00423163  7505                      JNZ LAB_0042316a
00423165  5e                        POP ESI
00423166  b05d                      MOV AL,0x5d
00423168  5b                        POP EBX
00423169  c3                        RET
LAB_0042316a:
0042316a  81fbba000000              CMP EBX,0xba
00423170  7505                      JNZ LAB_00423177
00423172  5e                        POP ESI
00423173  b03b                      MOV AL,0x3b
00423175  5b                        POP EBX
00423176  c3                        RET
LAB_00423177:
00423177  81fbde000000              CMP EBX,0xde
0042317d  7505                      JNZ LAB_00423184
0042317f  5e                        POP ESI
00423180  b027                      MOV AL,0x27
00423182  5b                        POP EBX
00423183  c3                        RET
LAB_00423184:
00423184  81fbdc000000              CMP EBX,0xdc
0042318a  7505                      JNZ LAB_00423191
0042318c  5e                        POP ESI
0042318d  b05c                      MOV AL,0x5c
0042318f  5b                        POP EBX
00423190  c3                        RET
LAB_00423191:
00423191  81fbbc000000              CMP EBX,0xbc
00423197  7505                      JNZ LAB_0042319e
00423199  5e                        POP ESI
0042319a  b02c                      MOV AL,0x2c
0042319c  5b                        POP EBX
0042319d  c3                        RET
LAB_0042319e:
0042319e  81fbbe000000              CMP EBX,0xbe
004231a4  7505                      JNZ LAB_004231ab
LAB_004231a6:
004231a6  5e                        POP ESI
004231a7  b02e                      MOV AL,0x2e
004231a9  5b                        POP EBX
004231aa  c3                        RET
LAB_004231ab:
004231ab  81fbbf000000              CMP EBX,0xbf
004231b1  7505                      JNZ LAB_004231b8
LAB_004231b3:
004231b3  5e                        POP ESI
004231b4  b02f                      MOV AL,0x2f
004231b6  5b                        POP EBX
004231b7  c3                        RET
LAB_004231b8:
004231b8  81fbc0000000              CMP EBX,0xc0
004231be  0f85e5fdffff              JNZ LAB_00422fa9
004231c4  5e                        POP ESI
004231c5  b060                      MOV AL,0x60
004231c7  5b                        POP EBX
004231c8  c3                        RET
LAB_004231c9:
004231c9  83fb22                    CMP EBX,0x22
004231cc  7505                      JNZ LAB_004231d3
004231ce  5e                        POP ESI
004231cf  b033                      MOV AL,0x33
004231d1  5b                        POP EBX
004231d2  c3                        RET
LAB_004231d3:
004231d3  83fb23                    CMP EBX,0x23
004231d6  7505                      JNZ LAB_004231dd
004231d8  5e                        POP ESI
004231d9  b031                      MOV AL,0x31
004231db  5b                        POP EBX
004231dc  c3                        RET
LAB_004231dd:
004231dd  83fb24                    CMP EBX,0x24
004231e0  7505                      JNZ LAB_004231e7
004231e2  5e                        POP ESI
004231e3  b037                      MOV AL,0x37
004231e5  5b                        POP EBX
004231e6  c3                        RET
LAB_004231e7:
004231e7  83fb25                    CMP EBX,0x25
004231ea  7505                      JNZ LAB_004231f1
004231ec  5e                        POP ESI
004231ed  b034                      MOV AL,0x34
004231ef  5b                        POP EBX
004231f0  c3                        RET
LAB_004231f1:
004231f1  83fb26                    CMP EBX,0x26
004231f4  7505                      JNZ LAB_004231fb
004231f6  5e                        POP ESI
004231f7  b038                      MOV AL,0x38
004231f9  5b                        POP EBX
004231fa  c3                        RET
LAB_004231fb:
004231fb  83fb27                    CMP EBX,0x27
004231fe  7505                      JNZ LAB_00423205
00423200  5e                        POP ESI
00423201  b036                      MOV AL,0x36
00423203  5b                        POP EBX
00423204  c3                        RET
LAB_00423205:
00423205  83fb28                    CMP EBX,0x28
00423208  7505                      JNZ LAB_0042320f
0042320a  5e                        POP ESI
0042320b  b032                      MOV AL,0x32
0042320d  5b                        POP EBX
0042320e  c3                        RET
LAB_0042320f:
0042320f  83fb0c                    CMP EBX,0xc
00423212  7505                      JNZ LAB_00423219
00423214  5e                        POP ESI
00423215  b035                      MOV AL,0x35
00423217  5b                        POP EBX
00423218  c3                        RET
LAB_00423219:
00423219  83fb2d                    CMP EBX,0x2d
0042321c  7502                      JNZ LAB_00423220
0042321e  b030                      MOV AL,0x30
LAB_00423220:
00423220  5e                        POP ESI
00423221  5b                        POP EBX
00423222  c3                        RET
