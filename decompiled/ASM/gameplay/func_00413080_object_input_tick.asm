; Function: object_input_tick (FUN_00413080)
; Entry: 0x00413080
; Size: 4942 bytes

FUN_00413080:
00413080  51                        PUSH ECX
00413081  53                        PUSH EBX
00413082  55                        PUSH EBP
00413083  56                        PUSH ESI
00413084  8bf1                      MOV ESI,ECX
00413086  8a86c2000000              MOV AL,byte ptr [ESI + 0xc2]
0041308c  33ed                      XOR EBP,EBP
0041308e  84c0                      TEST AL,AL
00413090  57                        PUSH EDI
00413091  7e08                      JLE LAB_0041309b
00413093  2c01                      SUB AL,0x1
00413095  8886c2000000              MOV byte ptr [ESI + 0xc2],AL
LAB_0041309b:
0041309b  8a86c3000000              MOV AL,byte ptr [ESI + 0xc3]
004130a1  84c0                      TEST AL,AL
004130a3  7e08                      JLE LAB_004130ad
004130a5  2c01                      SUB AL,0x1
004130a7  8886c3000000              MOV byte ptr [ESI + 0xc3],AL
LAB_004130ad:
004130ad  8a86c4000000              MOV AL,byte ptr [ESI + 0xc4]
004130b3  84c0                      TEST AL,AL
004130b5  7e08                      JLE LAB_004130bf
004130b7  2c01                      SUB AL,0x1
004130b9  8886c4000000              MOV byte ptr [ESI + 0xc4],AL
LAB_004130bf:
004130bf  8a86c5000000              MOV AL,byte ptr [ESI + 0xc5]
004130c5  84c0                      TEST AL,AL
004130c7  7e08                      JLE LAB_004130d1
004130c9  2c01                      SUB AL,0x1
004130cb  8886c5000000              MOV byte ptr [ESI + 0xc5],AL
LAB_004130d1:
004130d1  8a86bf000000              MOV AL,byte ptr [ESI + 0xbf]
004130d7  84c0                      TEST AL,AL
004130d9  7e08                      JLE LAB_004130e3
004130db  2c01                      SUB AL,0x1
004130dd  8886bf000000              MOV byte ptr [ESI + 0xbf],AL
LAB_004130e3:
004130e3  8a86be000000              MOV AL,byte ptr [ESI + 0xbe]
004130e9  84c0                      TEST AL,AL
004130eb  7e08                      JLE LAB_004130f5
004130ed  2c01                      SUB AL,0x1
004130ef  8886be000000              MOV byte ptr [ESI + 0xbe],AL
LAB_004130f5:
004130f5  8a86c0000000              MOV AL,byte ptr [ESI + 0xc0]
004130fb  84c0                      TEST AL,AL
004130fd  7e08                      JLE LAB_00413107
004130ff  2c01                      SUB AL,0x1
00413101  8886c0000000              MOV byte ptr [ESI + 0xc0],AL
LAB_00413107:
00413107  8a86c1000000              MOV AL,byte ptr [ESI + 0xc1]
0041310d  84c0                      TEST AL,AL
0041310f  7e08                      JLE LAB_00413119
00413111  2c01                      SUB AL,0x1
00413113  8886c1000000              MOV byte ptr [ESI + 0xc1],AL
LAB_00413119:
00413119  80bec900000000            CMP byte ptr [ESI + 0xc9],0x0
00413120  7517                      JNZ LAB_00413139
00413122  80bed000000001            CMP byte ptr [ESI + 0xd0],0x1
00413129  750e                      JNZ LAB_00413139
0041312b  6a06                      PUSH 0x6
0041312d  c686c200000005            MOV byte ptr [ESI + 0xc2],0x5
00413134  e817b3ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_00413139:
00413139  80bec800000000            CMP byte ptr [ESI + 0xc8],0x0
00413140  7519                      JNZ LAB_0041315b
00413142  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
00413149  7510                      JNZ LAB_0041315b
0041314b  6a04                      PUSH 0x4
0041314d  8bce                      MOV ECX,ESI
0041314f  c686c300000005            MOV byte ptr [ESI + 0xc3],0x5
00413156  e8f5b2ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_0041315b:
0041315b  80bec600000000            CMP byte ptr [ESI + 0xc6],0x0
00413162  7519                      JNZ LAB_0041317d
00413164  80becd00000001            CMP byte ptr [ESI + 0xcd],0x1
0041316b  7510                      JNZ LAB_0041317d
0041316d  6a08                      PUSH 0x8
0041316f  8bce                      MOV ECX,ESI
00413171  c686c400000005            MOV byte ptr [ESI + 0xc4],0x5
00413178  e8d3b2ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_0041317d:
0041317d  80bec700000000            CMP byte ptr [ESI + 0xc7],0x0
00413184  7519                      JNZ LAB_0041319f
00413186  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
0041318d  7510                      JNZ LAB_0041319f
0041318f  6a02                      PUSH 0x2
00413191  8bce                      MOV ECX,ESI
00413193  c686c500000005            MOV byte ptr [ESI + 0xc5],0x5
0041319a  e8b1b2ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_0041319f:
0041319f  80becc00000000            CMP byte ptr [ESI + 0xcc],0x0
004131a6  bb09000000                MOV EBX,0x9
004131ab  7518                      JNZ LAB_004131c5
004131ad  80bed300000001            CMP byte ptr [ESI + 0xd3],0x1
004131b4  750f                      JNZ LAB_004131c5
004131b6  53                        PUSH EBX
004131b7  8bce                      MOV ECX,ESI
004131b9  c686c000000005            MOV byte ptr [ESI + 0xc0],0x5
004131c0  e88bb2ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_004131c5:
004131c5  80becb00000000            CMP byte ptr [ESI + 0xcb],0x0
004131cc  7518                      JNZ LAB_004131e6
004131ce  80bed200000001            CMP byte ptr [ESI + 0xd2],0x1
004131d5  750f                      JNZ LAB_004131e6
004131d7  55                        PUSH EBP
004131d8  8bce                      MOV ECX,ESI
004131da  c686bf00000005            MOV byte ptr [ESI + 0xbf],0x5
004131e1  e86ab2ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_004131e6:
004131e6  80beca00000000            CMP byte ptr [ESI + 0xca],0x0
004131ed  7519                      JNZ LAB_00413208
004131ef  80bed100000001            CMP byte ptr [ESI + 0xd1],0x1
004131f6  7510                      JNZ LAB_00413208
004131f8  6a05                      PUSH 0x5
004131fa  8bce                      MOV ECX,ESI
004131fc  c686be00000005            MOV byte ptr [ESI + 0xbe],0x5
00413203  e848b2ffff                CALL FUN_0040e450  ; FUN_0040e450
LAB_00413208:
00413208  8bce                      MOV ECX,ESI
0041320a  e8f1f5ffff                CALL FUN_00412800  ; FUN_00412800
0041320f  8bce                      MOV ECX,ESI
00413211  e8daf6ffff                CALL FUN_004128f0  ; FUN_004128f0
00413216  8bce                      MOV ECX,ESI
00413218  e8c3f7ffff                CALL FUN_004129e0  ; FUN_004129e0
0041321d  8bce                      MOV ECX,ESI
0041321f  e89cf8ffff                CALL FUN_00412ac0  ; FUN_00412ac0
00413224  8bce                      MOV ECX,ESI
00413226  e875f9ffff                CALL FUN_00412ba0  ; FUN_00412ba0
0041322b  8bce                      MOV ECX,ESI
0041322d  e85efaffff                CALL FUN_00412c90  ; FUN_00412c90
00413232  8bce                      MOV ECX,ESI
00413234  e847fbffff                CALL FUN_00412d80  ; FUN_00412d80
00413239  8bce                      MOV ECX,ESI
0041323b  e820fcffff                CALL FUN_00412e60  ; FUN_00412e60
00413240  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00413244  50                        PUSH EAX
00413245  8bce                      MOV ECX,ESI
00413247  e8f4fcffff                CALL FUN_00412f40  ; FUN_00412f40
0041324c  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
0041324f  8b9668030000              MOV EDX,dword ptr [ESI + 0x368]
00413255  69c978010000              IMUL ECX,ECX,0x178
0041325b  8d0411                    LEA EAX,[ECX + EDX*0x1]
0041325e  8b88c8070000              MOV ECX,dword ptr [EAX + 0x7c8]
00413264  3bcd                      CMP ECX,EBP
00413266  7427                      JZ LAB_0041328f
00413268  8a96be000000              MOV DL,byte ptr [ESI + 0xbe]
0041326e  3a96c0000000              CMP DL,byte ptr [ESI + 0xc0]
00413274  7e19                      JLE LAB_0041328f
00413276  3a96bf000000              CMP DL,byte ptr [ESI + 0xbf]
0041327c  7e11                      JLE LAB_0041328f
0041327e  51                        PUSH ECX
0041327f  8bce                      MOV ECX,ESI
00413281  e84ab0ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
00413286  c686be00000000            MOV byte ptr [ESI + 0xbe],0x0
0041328d  eb60                      JMP LAB_004132ef
LAB_0041328f:
0041328f  8b88cc070000              MOV ECX,dword ptr [EAX + 0x7cc]
00413295  3bcd                      CMP ECX,EBP
00413297  7427                      JZ LAB_004132c0
00413299  8a96c0000000              MOV DL,byte ptr [ESI + 0xc0]
0041329f  3a96be000000              CMP DL,byte ptr [ESI + 0xbe]
004132a5  7e19                      JLE LAB_004132c0
004132a7  3a96bf000000              CMP DL,byte ptr [ESI + 0xbf]
004132ad  7e11                      JLE LAB_004132c0
004132af  51                        PUSH ECX
004132b0  8bce                      MOV ECX,ESI
004132b2  e819b0ffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
004132b7  c686c000000000            MOV byte ptr [ESI + 0xc0],0x0
004132be  eb2f                      JMP LAB_004132ef
LAB_004132c0:
004132c0  8b80d0070000              MOV EAX,dword ptr [EAX + 0x7d0]
004132c6  3bc5                      CMP EAX,EBP
004132c8  7425                      JZ LAB_004132ef
004132ca  8a8ebf000000              MOV CL,byte ptr [ESI + 0xbf]
004132d0  3a8ebe000000              CMP CL,byte ptr [ESI + 0xbe]
004132d6  7e17                      JLE LAB_004132ef
004132d8  3a8ec0000000              CMP CL,byte ptr [ESI + 0xc0]
004132de  7e0f                      JLE LAB_004132ef
004132e0  50                        PUSH EAX
004132e1  8bce                      MOV ECX,ESI
004132e3  e8e8afffff                CALL FUN_0040e2d0  ; FUN_0040e2d0
004132e8  c686bf00000000            MOV byte ptr [ESI + 0xbf],0x0
LAB_004132ef:
004132ef  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
004132f2  83f86e                    CMP EAX,0x6e
004132f5  7525                      JNZ LAB_0041331c
004132f7  80bed000000001            CMP byte ptr [ESI + 0xd0],0x1
004132fe  7507                      JNZ LAB_00413307
00413300  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
LAB_00413307:
00413307  83f86e                    CMP EAX,0x6e
0041330a  7510                      JNZ LAB_0041331c
0041330c  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
00413313  7507                      JNZ LAB_0041331c
00413315  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
LAB_0041331c:
0041331c  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00413322  69c078010000              IMUL EAX,EAX,0x178
00413328  81bc08ac0700002d010000    CMP dword ptr [EAX + ECX*0x1 + 0x7ac],0x12d
00413333  8d9408ac070000            LEA EDX,[EAX + ECX*0x1 + 0x7ac]
0041333a  7538                      JNZ LAB_00413374
0041333c  8a86cd000000              MOV AL,byte ptr [ESI + 0xcd]
00413342  3c01                      CMP AL,0x1
00413344  7516                      JNZ LAB_0041335c
00413346  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
0041334d  750d                      JNZ LAB_0041335c
0041334f  396e14                    CMP dword ptr [ESI + 0x14],EBP
00413352  7508                      JNZ LAB_0041335c
00413354  dd4128                    FLD double ptr [ECX + 0x28]
00413357  d9e0                      FCHS
00413359  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_0041335c:
0041335c  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
00413363  750f                      JNZ LAB_00413374
00413365  84c0                      TEST AL,AL
00413367  750b                      JNZ LAB_00413374
00413369  396e14                    CMP dword ptr [ESI + 0x14],EBP
0041336c  7506                      JNZ LAB_00413374
0041336e  dd4128                    FLD double ptr [ECX + 0x28]
00413371  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_00413374:
00413374  833a13                    CMP dword ptr [EDX],0x13
00413377  7538                      JNZ LAB_004133b1
00413379  8a86cd000000              MOV AL,byte ptr [ESI + 0xcd]
0041337f  3c01                      CMP AL,0x1
00413381  7516                      JNZ LAB_00413399
00413383  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
0041338a  750d                      JNZ LAB_00413399
0041338c  396e14                    CMP dword ptr [ESI + 0x14],EBP
0041338f  7508                      JNZ LAB_00413399
00413391  dd4128                    FLD double ptr [ECX + 0x28]
00413394  d9e0                      FCHS
00413396  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_00413399:
00413399  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
004133a0  750f                      JNZ LAB_004133b1
004133a2  84c0                      TEST AL,AL
004133a4  750b                      JNZ LAB_004133b1
004133a6  396e14                    CMP dword ptr [ESI + 0x14],EBP
004133a9  7506                      JNZ LAB_004133b1
004133ab  dd4128                    FLD double ptr [ECX + 0x28]
004133ae  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_004133b1:
004133b1  8bbe98000000              MOV EDI,dword ptr [ESI + 0x98]
004133b7  dd05107a4400              FLD double ptr [DAT_00447a10]  ; DAT_00447a10
004133bd  83ff02                    CMP EDI,0x2
004133c0  0f84a1030000              JZ LAB_00413767
004133c6  8b02                      MOV EAX,dword ptr [EDX]
004133c8  3bc5                      CMP EAX,EBP
004133ca  7409                      JZ LAB_004133d5
004133cc  83f801                    CMP EAX,0x1
004133cf  0f8592030000              JNZ LAB_00413767
LAB_004133d5:
004133d5  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
004133d8  3bc5                      CMP EAX,EBP
004133da  7e06                      JLE LAB_004133e2
004133dc  83c0ff                    ADD EAX,-0x1
004133df  894604                    MOV dword ptr [ESI + 0x4],EAX
LAB_004133e2:
004133e2  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
004133e5  3bc5                      CMP EAX,EBP
004133e7  7d06                      JGE LAB_004133ef
004133e9  83c001                    ADD EAX,0x1
004133ec  894604                    MOV dword ptr [ESI + 0x4],EAX
LAB_004133ef:
004133ef  80bed000000001            CMP byte ptr [ESI + 0xd0],0x1
004133f6  7578                      JNZ LAB_00413470
004133f8  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
004133ff  756f                      JNZ LAB_00413470
00413401  396e14                    CMP dword ptr [ESI + 0x14],EBP
00413404  756a                      JNZ LAB_00413470
00413406  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
0041340d  7503                      JNZ LAB_00413412
0041340f  896e04                    MOV dword ptr [ESI + 0x4],EBP
LAB_00413412:
00413412  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
00413419  8b01                      MOV EAX,dword ptr [ECX]
0041341b  8d2c40                    LEA EBP,[EAX + EAX*0x2]
0041341e  8b06                      MOV EAX,dword ptr [ESI]
00413420  83c001                    ADD EAX,0x1
00413423  99                        CDQ
00413424  03ed                      ADD EBP,EBP
00413426  f7fd                      IDIV EBP
00413428  8bc2                      MOV EAX,EDX
0041342a  8906                      MOV dword ptr [ESI],EAX
0041342c  8b11                      MOV EDX,dword ptr [ECX]
0041342e  03d2                      ADD EDX,EDX
00413430  03d2                      ADD EDX,EDX
00413432  3bc2                      CMP EAX,EDX
00413434  99                        CDQ
00413435  7d0a                      JGE LAB_00413441
00413437  f739                      IDIV dword ptr [ECX]
00413439  83c005                    ADD EAX,0x5
0041343c  894670                    MOV dword ptr [ESI + 0x70],EAX
0041343f  eb0c                      JMP LAB_0041344d
LAB_00413441:
00413441  f739                      IDIV dword ptr [ECX]
00413443  ba0b000000                MOV EDX,0xb
00413448  2bd0                      SUB EDX,EAX
0041344a  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_0041344d:
0041344d  80bec900000000            CMP byte ptr [ESI + 0xc9],0x0
00413454  dd4108                    FLD double ptr [ECX + 0x8]
00413457  dd5e40                    FSTP double ptr [ESI + 0x40]
0041345a  7504                      JNZ LAB_00413460
0041345c  8346040a                  ADD dword ptr [ESI + 0x4],0xa
LAB_00413460:
00413460  33ed                      XOR EBP,EBP
00413462  837e040b                  CMP dword ptr [ESI + 0x4],0xb
00413466  7c08                      JL LAB_00413470
00413468  895e70                    MOV dword ptr [ESI + 0x70],EBX
0041346b  892e                      MOV dword ptr [ESI],EBP
0041346d  896e04                    MOV dword ptr [ESI + 0x4],EBP
LAB_00413470:
00413470  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
00413477  757a                      JNZ LAB_004134f3
00413479  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
00413480  7571                      JNZ LAB_004134f3
00413482  396e14                    CMP dword ptr [ESI + 0x14],EBP
00413485  756c                      JNZ LAB_004134f3
00413487  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0041348e  7503                      JNZ LAB_00413493
00413490  896e04                    MOV dword ptr [ESI + 0x4],EBP
LAB_00413493:
00413493  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
0041349a  8b01                      MOV EAX,dword ptr [ECX]
0041349c  8d2c40                    LEA EBP,[EAX + EAX*0x2]
0041349f  8b06                      MOV EAX,dword ptr [ESI]
004134a1  83c001                    ADD EAX,0x1
004134a4  99                        CDQ
004134a5  03ed                      ADD EBP,EBP
004134a7  f7fd                      IDIV EBP
004134a9  8bc2                      MOV EAX,EDX
004134ab  8906                      MOV dword ptr [ESI],EAX
004134ad  8b11                      MOV EDX,dword ptr [ECX]
004134af  03d2                      ADD EDX,EDX
004134b1  03d2                      ADD EDX,EDX
004134b3  3bc2                      CMP EAX,EDX
004134b5  99                        CDQ
004134b6  7d0a                      JGE LAB_004134c2
004134b8  f739                      IDIV dword ptr [ECX]
004134ba  83c005                    ADD EAX,0x5
004134bd  894670                    MOV dword ptr [ESI + 0x70],EAX
004134c0  eb0c                      JMP LAB_004134ce
LAB_004134c2:
004134c2  f739                      IDIV dword ptr [ECX]
004134c4  ba0b000000                MOV EDX,0xb
004134c9  2bd0                      SUB EDX,EAX
004134cb  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_004134ce:
004134ce  80bec800000000            CMP byte ptr [ESI + 0xc8],0x0
004134d5  dd4108                    FLD double ptr [ECX + 0x8]
004134d8  d9e0                      FCHS
004134da  dd5e40                    FSTP double ptr [ESI + 0x40]
004134dd  7504                      JNZ LAB_004134e3
004134df  834604f6                  ADD dword ptr [ESI + 0x4],-0xa
LAB_004134e3:
004134e3  33ed                      XOR EBP,EBP
004134e5  837e04f5                  CMP dword ptr [ESI + 0x4],-0xb
004134e9  7f08                      JG LAB_004134f3
004134eb  895e70                    MOV dword ptr [ESI + 0x70],EBX
004134ee  892e                      MOV dword ptr [ESI],EBP
004134f0  896e04                    MOV dword ptr [ESI + 0x4],EBP
LAB_004134f3:
004134f3  80becd00000001            CMP byte ptr [ESI + 0xcd],0x1
004134fa  7571                      JNZ LAB_0041356d
004134fc  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413503  7568                      JNZ LAB_0041356d
00413505  396e14                    CMP dword ptr [ESI + 0x14],EBP
00413508  7563                      JNZ LAB_0041356d
0041350a  8a86cf000000              MOV AL,byte ptr [ESI + 0xcf]
00413510  84c0                      TEST AL,AL
00413512  750c                      JNZ LAB_00413520
00413514  3886d0000000              CMP byte ptr [ESI + 0xd0],AL
0041351a  740d                      JZ LAB_00413529
0041351c  84c0                      TEST AL,AL
0041351e  743d                      JZ LAB_0041355d
LAB_00413520:
00413520  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
00413527  7434                      JZ LAB_0041355d
LAB_00413529:
00413529  8b01                      MOV EAX,dword ptr [ECX]
0041352b  8d1c40                    LEA EBX,[EAX + EAX*0x2]
0041352e  8b06                      MOV EAX,dword ptr [ESI]
00413530  83c001                    ADD EAX,0x1
00413533  99                        CDQ
00413534  03db                      ADD EBX,EBX
00413536  f7fb                      IDIV EBX
00413538  8bc2                      MOV EAX,EDX
0041353a  8906                      MOV dword ptr [ESI],EAX
0041353c  8b11                      MOV EDX,dword ptr [ECX]
0041353e  03d2                      ADD EDX,EDX
00413540  03d2                      ADD EDX,EDX
00413542  3bc2                      CMP EAX,EDX
00413544  99                        CDQ
00413545  7d0a                      JGE LAB_00413551
00413547  f739                      IDIV dword ptr [ECX]
00413549  83c005                    ADD EAX,0x5
0041354c  894670                    MOV dword ptr [ESI + 0x70],EAX
0041354f  eb0c                      JMP LAB_0041355d
LAB_00413551:
00413551  f739                      IDIV dword ptr [ECX]
00413553  ba0b000000                MOV EDX,0xb
00413558  2bd0                      SUB EDX,EAX
0041355a  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_0041355d:
0041355d  dd4110                    FLD double ptr [ECX + 0x10]
00413560  d9e0                      FCHS
00413562  dd5e50                    FSTP double ptr [ESI + 0x50]
00413565  dd4640                    FLD double ptr [ESI + 0x40]
00413568  d8f1                      FDIV ST0,ST1
0041356a  dd5e40                    FSTP double ptr [ESI + 0x40]
LAB_0041356d:
0041356d  8a9ece000000              MOV BL,byte ptr [ESI + 0xce]
00413573  80fb01                    CMP BL,0x1
00413576  757f                      JNZ LAB_004135f7
00413578  80becd00000000            CMP byte ptr [ESI + 0xcd],0x0
0041357f  7576                      JNZ LAB_004135f7
00413581  396e14                    CMP dword ptr [ESI + 0x14],EBP
00413584  7571                      JNZ LAB_004135f7
00413586  8a86cf000000              MOV AL,byte ptr [ESI + 0xcf]
0041358c  84c0                      TEST AL,AL
0041358e  750c                      JNZ LAB_0041359c
00413590  3886d0000000              CMP byte ptr [ESI + 0xd0],AL
00413596  740d                      JZ LAB_004135a5
00413598  84c0                      TEST AL,AL
0041359a  744b                      JZ LAB_004135e7
LAB_0041359c:
0041359c  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
004135a3  7442                      JZ LAB_004135e7
LAB_004135a5:
004135a5  8b01                      MOV EAX,dword ptr [ECX]
004135a7  8d2c40                    LEA EBP,[EAX + EAX*0x2]
004135aa  8b06                      MOV EAX,dword ptr [ESI]
004135ac  83c001                    ADD EAX,0x1
004135af  99                        CDQ
004135b0  03ed                      ADD EBP,EBP
004135b2  f7fd                      IDIV EBP
004135b4  8bc2                      MOV EAX,EDX
004135b6  8906                      MOV dword ptr [ESI],EAX
004135b8  8b11                      MOV EDX,dword ptr [ECX]
004135ba  03d2                      ADD EDX,EDX
004135bc  03d2                      ADD EDX,EDX
004135be  3bc2                      CMP EAX,EDX
004135c0  99                        CDQ
004135c1  7d18                      JGE LAB_004135db
004135c3  f739                      IDIV dword ptr [ECX]
004135c5  83c005                    ADD EAX,0x5
004135c8  894670                    MOV dword ptr [ESI + 0x70],EAX
004135cb  dd4110                    FLD double ptr [ECX + 0x10]
004135ce  dd5e50                    FSTP double ptr [ESI + 0x50]
004135d1  33ed                      XOR EBP,EBP
004135d3  dc7e40                    FDIVR double ptr [ESI + 0x40]
004135d6  dd5e40                    FSTP double ptr [ESI + 0x40]
004135d9  eb1e                      JMP LAB_004135f9
LAB_004135db:
004135db  f739                      IDIV dword ptr [ECX]
004135dd  ba0b000000                MOV EDX,0xb
004135e2  2bd0                      SUB EDX,EAX
004135e4  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_004135e7:
004135e7  dd4110                    FLD double ptr [ECX + 0x10]
004135ea  33ed                      XOR EBP,EBP
004135ec  dd5e50                    FSTP double ptr [ESI + 0x50]
004135ef  dc7e40                    FDIVR double ptr [ESI + 0x40]
004135f2  dd5e40                    FSTP double ptr [ESI + 0x40]
004135f5  eb02                      JMP LAB_004135f9
LAB_004135f7:
004135f7  ddd8                      FSTP ST0
LAB_004135f9:
004135f9  80bed100000001            CMP byte ptr [ESI + 0xd1],0x1
00413600  0f850e010000              JNZ LAB_00413714
00413606  80bebe00000000            CMP byte ptr [ESI + 0xbe],0x0
0041360d  0f8e01010000              JLE LAB_00413714
00413613  3bfd                      CMP EDI,EBP
00413615  896e04                    MOV dword ptr [ESI + 0x4],EBP
00413618  89ae88000000              MOV dword ptr [ESI + 0x88],EBP
0041361e  7573                      JNZ LAB_00413693
00413620  80beea00000000            CMP byte ptr [ESI + 0xea],0x0
00413627  7e0c                      JLE LAB_00413635
00413629  c7467046000000            MOV dword ptr [ESI + 0x70],0x46
00413630  e9df000000                JMP LAB_00413714
LAB_00413635:
00413635  6a02                      PUSH 0x2
00413637  6882000000                PUSH 0x82
0041363c  e82f3b0000                CALL FUN_00417170  ; FUN_00417170
00413641  83c00c                    ADD EAX,0xc
00413644  8d0480                    LEA EAX,[EAX + EAX*0x4]
00413647  83c408                    ADD ESP,0x8
0041364a  894670                    MOV dword ptr [ESI + 0x70],EAX
0041364d  392d34d04400              CMP dword ptr [DAT_0044d034],EBP  ; DAT_0044d034
00413653  0f84bb000000              JZ LAB_00413714
00413659  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0041365f  69c078010000              IMUL EAX,EAX,0x178
00413665  8b9408f0070000            MOV EDX,dword ptr [EAX + ECX*0x1 + 0x7f0]
0041366c  299608030000              SUB dword ptr [ESI + 0x308],EDX
00413672  8d8408f0070000            LEA EAX,[EAX + ECX*0x1 + 0x7f0]
00413679  790b                      JNS LAB_00413686
0041367b  89ae08030000              MOV dword ptr [ESI + 0x308],EBP
00413681  e98e000000                JMP LAB_00413714
LAB_00413686:
00413686  8b00                      MOV EAX,dword ptr [EAX]
00413688  018650030000              ADD dword ptr [ESI + 0x350],EAX
0041368e  e981000000                JMP LAB_00413714
LAB_00413693:
00413693  8bc7                      MOV EAX,EDI
00413695  99                        CDQ
00413696  b964000000                MOV ECX,0x64
0041369b  f7f9                      IDIV ECX
0041369d  83fa01                    CMP EDX,0x1
004136a0  7558                      JNZ LAB_004136fa
004136a2  83ff65                    CMP EDI,0x65
004136a5  7539                      JNZ LAB_004136e0
004136a7  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
004136ae  754f                      JNZ LAB_004136ff
004136b0  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
004136b7  7546                      JNZ LAB_004136ff
004136b9  80becd00000000            CMP byte ptr [ESI + 0xcd],0x0
004136c0  753d                      JNZ LAB_004136ff
004136c2  84db                      TEST BL,BL
004136c4  7539                      JNZ LAB_004136ff
004136c6  6a02                      PUSH 0x2
004136c8  6883000000                PUSH 0x83
004136cd  e89e3a0000                CALL FUN_00417170  ; FUN_00417170
004136d2  83c408                    ADD ESP,0x8
004136d5  83c004                    ADD EAX,0x4
004136d8  8d1480                    LEA EDX,[EAX + EAX*0x4]
004136db  895670                    MOV dword ptr [ESI + 0x70],EDX
004136de  eb34                      JMP LAB_00413714
LAB_004136e0:
004136e0  6a02                      PUSH 0x2
004136e2  6884000000                PUSH 0x84
004136e7  e8843a0000                CALL FUN_00417170  ; FUN_00417170
004136ec  83c408                    ADD ESP,0x8
004136ef  83c004                    ADD EAX,0x4
004136f2  8d0480                    LEA EAX,[EAX + EAX*0x4]
004136f5  894670                    MOV dword ptr [ESI + 0x70],EAX
004136f8  eb1a                      JMP LAB_00413714
LAB_004136fa:
004136fa  83ff04                    CMP EDI,0x4
004136fd  7509                      JNZ LAB_00413708
LAB_004136ff:
004136ff  c746702d000000            MOV dword ptr [ESI + 0x70],0x2d
00413706  eb0c                      JMP LAB_00413714
LAB_00413708:
00413708  83ff06                    CMP EDI,0x6
0041370b  7507                      JNZ LAB_00413714
0041370d  c7467037000000            MOV dword ptr [ESI + 0x70],0x37
LAB_00413714:
00413714  80bed200000001            CMP byte ptr [ESI + 0xd2],0x1
0041371b  7519                      JNZ LAB_00413736
0041371d  80bebf00000000            CMP byte ptr [ESI + 0xbf],0x0
00413724  7e10                      JLE LAB_00413736
00413726  89ae88000000              MOV dword ptr [ESI + 0x88],EBP
0041372c  896e04                    MOV dword ptr [ESI + 0x4],EBP
0041372f  c74670d2000000            MOV dword ptr [ESI + 0x70],0xd2
LAB_00413736:
00413736  80bed300000001            CMP byte ptr [ESI + 0xd3],0x1
0041373d  7522                      JNZ LAB_00413761
0041373f  80bec100000000            CMP byte ptr [ESI + 0xc1],0x0
00413746  7519                      JNZ LAB_00413761
00413748  80bec000000000            CMP byte ptr [ESI + 0xc0],0x0
0041374f  7e10                      JLE LAB_00413761
00413751  896e04                    MOV dword ptr [ESI + 0x4],EBP
00413754  89ae88000000              MOV dword ptr [ESI + 0x88],EBP
0041375a  c746706e000000            MOV dword ptr [ESI + 0x70],0x6e
LAB_00413761:
00413761  dd05107a4400              FLD double ptr [DAT_00447a10]  ; DAT_00447a10
LAB_00413767:
00413767  8bae98000000              MOV EBP,dword ptr [ESI + 0x98]
0041376d  83fd02                    CMP EBP,0x2
00413770  bb10000000                MOV EBX,0x10
00413775  0f858c020000              JNZ LAB_00413a07
0041377b  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0041377e  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00413784  8bc2                      MOV EAX,EDX
00413786  69c078010000              IMUL EAX,EAX,0x178
0041378c  8b8408ac070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7ac]
00413793  85c0                      TEST EAX,EAX
00413795  7409                      JZ LAB_004137a0
00413797  83f801                    CMP EAX,0x1
0041379a  0f8567020000              JNZ LAB_00413a07
LAB_004137a0:
004137a0  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
004137a3  85c0                      TEST EAX,EAX
004137a5  7e06                      JLE LAB_004137ad
004137a7  83c0ff                    ADD EAX,-0x1
004137aa  894604                    MOV dword ptr [ESI + 0x4],EAX
LAB_004137ad:
004137ad  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
004137b0  85c0                      TEST EAX,EAX
004137b2  7d06                      JGE LAB_004137ba
004137b4  83c001                    ADD EAX,0x1
004137b7  894604                    MOV dword ptr [ESI + 0x4],EAX
LAB_004137ba:
004137ba  83fa0c                    CMP EDX,0xc
004137bd  7d07                      JGE LAB_004137c6
004137bf  c746700c000000            MOV dword ptr [ESI + 0x70],0xc
LAB_004137c6:
004137c6  8a86d0000000              MOV AL,byte ptr [ESI + 0xd0]
004137cc  3c01                      CMP AL,0x1
004137ce  8844241c                  MOV byte ptr [ESP + Stack[0x8]],AL
004137d2  0f8582000000              JNZ LAB_0041385a
004137d8  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
004137df  7579                      JNZ LAB_0041385a
004137e1  837e1400                  CMP dword ptr [ESI + 0x14],0x0
004137e5  7573                      JNZ LAB_0041385a
004137e7  388680000000              CMP byte ptr [ESI + 0x80],AL
004137ed  7507                      JNZ LAB_004137f6
004137ef  c7460400000000            MOV dword ptr [ESI + 0x4],0x0
LAB_004137f6:
004137f6  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
004137fd  8b01                      MOV EAX,dword ptr [ECX]
004137ff  8d3c40                    LEA EDI,[EAX + EAX*0x2]
00413802  8b06                      MOV EAX,dword ptr [ESI]
00413804  83c001                    ADD EAX,0x1
00413807  99                        CDQ
00413808  03ff                      ADD EDI,EDI
0041380a  f7ff                      IDIV EDI
0041380c  8bc2                      MOV EAX,EDX
0041380e  8906                      MOV dword ptr [ESI],EAX
00413810  8b11                      MOV EDX,dword ptr [ECX]
00413812  03d2                      ADD EDX,EDX
00413814  03d2                      ADD EDX,EDX
00413816  3bc2                      CMP EAX,EDX
00413818  99                        CDQ
00413819  7d0a                      JGE LAB_00413825
0041381b  f739                      IDIV dword ptr [ECX]
0041381d  83c00c                    ADD EAX,0xc
00413820  894670                    MOV dword ptr [ESI + 0x70],EAX
00413823  eb0c                      JMP LAB_00413831
LAB_00413825:
00413825  f739                      IDIV dword ptr [ECX]
00413827  ba12000000                MOV EDX,0x12
0041382c  2bd0                      SUB EDX,EAX
0041382e  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_00413831:
00413831  80bec900000000            CMP byte ptr [ESI + 0xc9],0x0
00413838  dd4130                    FLD double ptr [ECX + 0x30]
0041383b  dd5e40                    FSTP double ptr [ESI + 0x40]
0041383e  7504                      JNZ LAB_00413844
00413840  8346040a                  ADD dword ptr [ESI + 0x4],0xa
LAB_00413844:
00413844  837e040b                  CMP dword ptr [ESI + 0x4],0xb
00413848  7c10                      JL LAB_0041385a
0041384a  895e70                    MOV dword ptr [ESI + 0x70],EBX
0041384d  c70600000000              MOV dword ptr [ESI],0x0
00413853  c7460400000000            MOV dword ptr [ESI + 0x4],0x0
LAB_0041385a:
0041385a  807c241c00                CMP byte ptr [ESP + Stack[0x8]],0x0
0041385f  0f8585000000              JNZ LAB_004138ea
00413865  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
0041386c  757c                      JNZ LAB_004138ea
0041386e  837e1400                  CMP dword ptr [ESI + 0x14],0x0
00413872  7576                      JNZ LAB_004138ea
00413874  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0041387b  7507                      JNZ LAB_00413884
0041387d  c7460400000000            MOV dword ptr [ESI + 0x4],0x0
LAB_00413884:
00413884  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
0041388b  8b01                      MOV EAX,dword ptr [ECX]
0041388d  8d3c40                    LEA EDI,[EAX + EAX*0x2]
00413890  8b06                      MOV EAX,dword ptr [ESI]
00413892  83c001                    ADD EAX,0x1
00413895  99                        CDQ
00413896  03ff                      ADD EDI,EDI
00413898  f7ff                      IDIV EDI
0041389a  8bc2                      MOV EAX,EDX
0041389c  8906                      MOV dword ptr [ESI],EAX
0041389e  8b11                      MOV EDX,dword ptr [ECX]
004138a0  03d2                      ADD EDX,EDX
004138a2  03d2                      ADD EDX,EDX
004138a4  3bc2                      CMP EAX,EDX
004138a6  99                        CDQ
004138a7  7d0a                      JGE LAB_004138b3
004138a9  f739                      IDIV dword ptr [ECX]
004138ab  83c00c                    ADD EAX,0xc
004138ae  894670                    MOV dword ptr [ESI + 0x70],EAX
004138b1  eb0c                      JMP LAB_004138bf
LAB_004138b3:
004138b3  f739                      IDIV dword ptr [ECX]
004138b5  ba12000000                MOV EDX,0x12
004138ba  2bd0                      SUB EDX,EAX
004138bc  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_004138bf:
004138bf  80bec800000000            CMP byte ptr [ESI + 0xc8],0x0
004138c6  dd4130                    FLD double ptr [ECX + 0x30]
004138c9  d9e0                      FCHS
004138cb  dd5e40                    FSTP double ptr [ESI + 0x40]
004138ce  7504                      JNZ LAB_004138d4
004138d0  834604f6                  ADD dword ptr [ESI + 0x4],-0xa
LAB_004138d4:
004138d4  837e04f5                  CMP dword ptr [ESI + 0x4],-0xb
004138d8  7f10                      JG LAB_004138ea
004138da  895e70                    MOV dword ptr [ESI + 0x70],EBX
004138dd  c70600000000              MOV dword ptr [ESI],0x0
004138e3  c7460400000000            MOV dword ptr [ESI + 0x4],0x0
LAB_004138ea:
004138ea  8a9ecd000000              MOV BL,byte ptr [ESI + 0xcd]
004138f0  80fb01                    CMP BL,0x1
004138f3  756e                      JNZ LAB_00413963
004138f5  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
004138fc  7565                      JNZ LAB_00413963
004138fe  837e1400                  CMP dword ptr [ESI + 0x14],0x0
00413902  755f                      JNZ LAB_00413963
00413904  8a86cf000000              MOV AL,byte ptr [ESI + 0xcf]
0041390a  84c0                      TEST AL,AL
0041390c  750a                      JNZ LAB_00413918
0041390e  3844241c                  CMP byte ptr [ESP + Stack[0x8]],AL
00413912  740b                      JZ LAB_0041391f
00413914  84c0                      TEST AL,AL
00413916  743b                      JZ LAB_00413953
LAB_00413918:
00413918  807c241c00                CMP byte ptr [ESP + Stack[0x8]],0x0
0041391d  7434                      JZ LAB_00413953
LAB_0041391f:
0041391f  8b01                      MOV EAX,dword ptr [ECX]
00413921  8d3c40                    LEA EDI,[EAX + EAX*0x2]
00413924  8b06                      MOV EAX,dword ptr [ESI]
00413926  83c001                    ADD EAX,0x1
00413929  99                        CDQ
0041392a  03ff                      ADD EDI,EDI
0041392c  f7ff                      IDIV EDI
0041392e  8bc2                      MOV EAX,EDX
00413930  8906                      MOV dword ptr [ESI],EAX
00413932  8b11                      MOV EDX,dword ptr [ECX]
00413934  03d2                      ADD EDX,EDX
00413936  03d2                      ADD EDX,EDX
00413938  3bc2                      CMP EAX,EDX
0041393a  99                        CDQ
0041393b  7d0a                      JGE LAB_00413947
0041393d  f739                      IDIV dword ptr [ECX]
0041393f  83c00c                    ADD EAX,0xc
00413942  894670                    MOV dword ptr [ESI + 0x70],EAX
00413945  eb0c                      JMP LAB_00413953
LAB_00413947:
00413947  f739                      IDIV dword ptr [ECX]
00413949  ba12000000                MOV EDX,0x12
0041394e  2bd0                      SUB EDX,EAX
00413950  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_00413953:
00413953  dd4138                    FLD double ptr [ECX + 0x38]
00413956  d9e0                      FCHS
00413958  dd5e50                    FSTP double ptr [ESI + 0x50]
0041395b  dd4640                    FLD double ptr [ESI + 0x40]
0041395e  d8f1                      FDIV ST0,ST1
00413960  dd5e40                    FSTP double ptr [ESI + 0x40]
LAB_00413963:
00413963  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
0041396a  7573                      JNZ LAB_004139df
0041396c  84db                      TEST BL,BL
0041396e  756f                      JNZ LAB_004139df
00413970  837e1400                  CMP dword ptr [ESI + 0x14],0x0
00413974  7569                      JNZ LAB_004139df
00413976  8a86cf000000              MOV AL,byte ptr [ESI + 0xcf]
0041397c  84c0                      TEST AL,AL
0041397e  750a                      JNZ LAB_0041398a
00413980  3844241c                  CMP byte ptr [ESP + Stack[0x8]],AL
00413984  740b                      JZ LAB_00413991
00413986  84c0                      TEST AL,AL
00413988  7447                      JZ LAB_004139d1
LAB_0041398a:
0041398a  807c241c00                CMP byte ptr [ESP + Stack[0x8]],0x0
0041398f  7440                      JZ LAB_004139d1
LAB_00413991:
00413991  8b01                      MOV EAX,dword ptr [ECX]
00413993  8d3c40                    LEA EDI,[EAX + EAX*0x2]
00413996  8b06                      MOV EAX,dword ptr [ESI]
00413998  83c001                    ADD EAX,0x1
0041399b  99                        CDQ
0041399c  03ff                      ADD EDI,EDI
0041399e  f7ff                      IDIV EDI
004139a0  8bc2                      MOV EAX,EDX
004139a2  8906                      MOV dword ptr [ESI],EAX
004139a4  8b11                      MOV EDX,dword ptr [ECX]
004139a6  03d2                      ADD EDX,EDX
004139a8  03d2                      ADD EDX,EDX
004139aa  3bc2                      CMP EAX,EDX
004139ac  99                        CDQ
004139ad  7d16                      JGE LAB_004139c5
004139af  f739                      IDIV dword ptr [ECX]
004139b1  83c00c                    ADD EAX,0xc
004139b4  894670                    MOV dword ptr [ESI + 0x70],EAX
004139b7  dd4138                    FLD double ptr [ECX + 0x38]
004139ba  dd5e50                    FSTP double ptr [ESI + 0x50]
004139bd  dc7e40                    FDIVR double ptr [ESI + 0x40]
004139c0  dd5e40                    FSTP double ptr [ESI + 0x40]
004139c3  eb1c                      JMP LAB_004139e1
LAB_004139c5:
004139c5  f739                      IDIV dword ptr [ECX]
004139c7  ba12000000                MOV EDX,0x12
004139cc  2bd0                      SUB EDX,EAX
004139ce  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_004139d1:
004139d1  dd4138                    FLD double ptr [ECX + 0x38]
004139d4  dd5e50                    FSTP double ptr [ESI + 0x50]
004139d7  dc7e40                    FDIVR double ptr [ESI + 0x40]
004139da  dd5e40                    FSTP double ptr [ESI + 0x40]
004139dd  eb02                      JMP LAB_004139e1
LAB_004139df:
004139df  ddd8                      FSTP ST0
LAB_004139e1:
004139e1  80bed100000001            CMP byte ptr [ESI + 0xd1],0x1
004139e8  751f                      JNZ LAB_00413a09
004139ea  80bebe00000000            CMP byte ptr [ESI + 0xbe],0x0
004139f1  7e16                      JLE LAB_00413a09
004139f3  33c0                      XOR EAX,EAX
004139f5  894604                    MOV dword ptr [ESI + 0x4],EAX
004139f8  898688000000              MOV dword ptr [ESI + 0x88],EAX
004139fe  c7467032000000            MOV dword ptr [ESI + 0x70],0x32
00413a05  eb02                      JMP LAB_00413a09
LAB_00413a07:
00413a07  ddd8                      FSTP ST0
LAB_00413a09:
00413a09  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00413a0c  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00413a12  69c078010000              IMUL EAX,EAX,0x178
00413a18  83bc08ac07000004          CMP dword ptr [EAX + ECX*0x1 + 0x7ac],0x4
00413a20  bf34000000                MOV EDI,0x34
00413a25  0f85e8000000              JNZ LAB_00413b13
00413a2b  837e1400                  CMP dword ptr [ESI + 0x14],0x0
00413a2f  0f8dde000000              JGE LAB_00413b13
00413a35  8a86d0000000              MOV AL,byte ptr [ESI + 0xd0]
00413a3b  3c01                      CMP AL,0x1
00413a3d  8844241c                  MOV byte ptr [ESP + Stack[0x8]],AL
00413a41  7510                      JNZ LAB_00413a53
00413a43  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
00413a4a  7507                      JNZ LAB_00413a53
00413a4c  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
LAB_00413a53:
00413a53  8a9ecf000000              MOV BL,byte ptr [ESI + 0xcf]
00413a59  80fb01                    CMP BL,0x1
00413a5c  750a                      JNZ LAB_00413a68
00413a5e  84c0                      TEST AL,AL
00413a60  7506                      JNZ LAB_00413a68
00413a62  889e80000000              MOV byte ptr [ESI + 0x80],BL
LAB_00413a68:
00413a68  80bed100000000            CMP byte ptr [ESI + 0xd1],0x0
00413a6f  0f849e000000              JZ LAB_00413b13
00413a75  85ed                      TEST EBP,EBP
00413a77  753d                      JNZ LAB_00413ab6
00413a79  89ae88000000              MOV dword ptr [ESI + 0x88],EBP
00413a7f  c7467050000000            MOV dword ptr [ESI + 0x70],0x50
00413a86  392d34d04400              CMP dword ptr [DAT_0044d034],EBP  ; DAT_0044d034
00413a8c  0f8481000000              JZ LAB_00413b13
00413a92  8b91707d0000              MOV EDX,dword ptr [ECX + 0x7d70]
00413a98  299608030000              SUB dword ptr [ESI + 0x308],EDX
00413a9e  7908                      JNS LAB_00413aa8
00413aa0  89ae08030000              MOV dword ptr [ESI + 0x308],EBP
00413aa6  eb6b                      JMP LAB_00413b13
LAB_00413aa8:
00413aa8  8b81707d0000              MOV EAX,dword ptr [ECX + 0x7d70]
00413aae  018650030000              ADD dword ptr [ESI + 0x350],EAX
00413ab4  eb5d                      JMP LAB_00413b13
LAB_00413ab6:
00413ab6  8bc5                      MOV EAX,EBP
00413ab8  99                        CDQ
00413ab9  bd64000000                MOV EBP,0x64
00413abe  f7fd                      IDIV EBP
00413ac0  83fa01                    CMP EDX,0x1
00413ac3  753b                      JNZ LAB_00413b00
00413ac5  84db                      TEST BL,BL
00413ac7  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
00413ad1  7525                      JNZ LAB_00413af8
00413ad3  385c241c                  CMP byte ptr [ESP + Stack[0x8]],BL
00413ad7  751f                      JNZ LAB_00413af8
00413ad9  389ecd000000              CMP byte ptr [ESI + 0xcd],BL
00413adf  7517                      JNZ LAB_00413af8
00413ae1  389ece000000              CMP byte ptr [ESI + 0xce],BL
00413ae7  750f                      JNZ LAB_00413af8
00413ae9  8bae98000000              MOV EBP,dword ptr [ESI + 0x98]
00413aef  c746701e000000            MOV dword ptr [ESI + 0x70],0x1e
00413af6  eb1b                      JMP LAB_00413b13
LAB_00413af8:
00413af8  8bae98000000              MOV EBP,dword ptr [ESI + 0x98]
00413afe  eb10                      JMP LAB_00413b10
LAB_00413b00:
00413b00  8bae98000000              MOV EBP,dword ptr [ESI + 0x98]
00413b06  83fd04                    CMP EBP,0x4
00413b09  7405                      JZ LAB_00413b10
00413b0b  83fd06                    CMP EBP,0x6
00413b0e  7503                      JNZ LAB_00413b13
LAB_00413b10:
00413b10  897e70                    MOV dword ptr [ESI + 0x70],EDI
LAB_00413b13:
00413b13  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
00413b16  dd05f8794400              FLD double ptr [DAT_004479f8]  ; DAT_004479f8
00413b1c  69d278010000              IMUL EDX,EDX,0x178
00413b22  83bc0aac07000002          CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x2
00413b2a  0f8540020000              JNZ LAB_00413d70
00413b30  83fd02                    CMP EBP,0x2
00413b33  0f8437020000              JZ LAB_00413d70
00413b39  8b06                      MOV EAX,dword ptr [ESI]
00413b3b  33ff                      XOR EDI,EDI
00413b3d  89be88000000              MOV dword ptr [ESI + 0x88],EDI
00413b43  8b5918                    MOV EBX,dword ptr [ECX + 0x18]
00413b46  83c001                    ADD EAX,0x1
00413b49  03db                      ADD EBX,EBX
00413b4b  99                        CDQ
00413b4c  03db                      ADD EBX,EBX
00413b4e  f7fb                      IDIV EBX
00413b50  8bc2                      MOV EAX,EDX
00413b52  8906                      MOV dword ptr [ESI],EAX
00413b54  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00413b57  8d1452                    LEA EDX,[EDX + EDX*0x2]
00413b5a  3bc2                      CMP EAX,EDX
00413b5c  7d0c                      JGE LAB_00413b6a
00413b5e  99                        CDQ
00413b5f  f77918                    IDIV dword ptr [ECX + 0x18]
00413b62  83c009                    ADD EAX,0x9
00413b65  894670                    MOV dword ptr [ESI + 0x70],EAX
00413b68  eb07                      JMP LAB_00413b71
LAB_00413b6a:
00413b6a  c746700a000000            MOV dword ptr [ESI + 0x70],0xa
LAB_00413b71:
00413b71  8a8680000000              MOV AL,byte ptr [ESI + 0x80]
00413b77  84c0                      TEST AL,AL
00413b79  bada000000                MOV EDX,0xda
00413b7e  7512                      JNZ LAB_00413b92
00413b80  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
00413b87  dd4120                    FLD double ptr [ECX + 0x20]
00413b8a  dd5e40                    FSTP double ptr [ESI + 0x40]
00413b8d  7503                      JNZ LAB_00413b92
00413b8f  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_00413b92:
00413b92  3c01                      CMP AL,0x1
00413b94  7513                      JNZ LAB_00413ba9
00413b96  3886d0000000              CMP byte ptr [ESI + 0xd0],AL
00413b9c  dd4120                    FLD double ptr [ECX + 0x20]
00413b9f  d9e0                      FCHS
00413ba1  dd5e40                    FSTP double ptr [ESI + 0x40]
00413ba4  7503                      JNZ LAB_00413ba9
00413ba6  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_00413ba9:
00413ba9  8a9ecd000000              MOV BL,byte ptr [ESI + 0xcd]
00413baf  80fb01                    CMP BL,0x1
00413bb2  751e                      JNZ LAB_00413bd2
00413bb4  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413bbb  7515                      JNZ LAB_00413bd2
00413bbd  397e14                    CMP dword ptr [ESI + 0x14],EDI
00413bc0  7510                      JNZ LAB_00413bd2
00413bc2  dd4128                    FLD double ptr [ECX + 0x28]
00413bc5  d9e0                      FCHS
00413bc7  dd5e50                    FSTP double ptr [ESI + 0x50]
00413bca  dd4640                    FLD double ptr [ESI + 0x40]
00413bcd  d8f1                      FDIV ST0,ST1
00413bcf  dd5e40                    FSTP double ptr [ESI + 0x40]
LAB_00413bd2:
00413bd2  84db                      TEST BL,BL
00413bd4  751c                      JNZ LAB_00413bf2
00413bd6  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
00413bdd  7513                      JNZ LAB_00413bf2
00413bdf  397e14                    CMP dword ptr [ESI + 0x14],EDI
00413be2  750e                      JNZ LAB_00413bf2
00413be4  dd4128                    FLD double ptr [ECX + 0x28]
00413be7  dd5e50                    FSTP double ptr [ESI + 0x50]
00413bea  dc7e40                    FDIVR double ptr [ESI + 0x40]
00413bed  dd5e40                    FSTP double ptr [ESI + 0x40]
00413bf0  eb02                      JMP LAB_00413bf4
LAB_00413bf2:
00413bf2  ddd8                      FSTP ST0
LAB_00413bf4:
00413bf4  80bed100000001            CMP byte ptr [ESI + 0xd1],0x1
00413bfb  0f85cc000000              JNZ LAB_00413ccd
00413c01  80bebe00000000            CMP byte ptr [ESI + 0xbe],0x0
00413c08  0f8ebf000000              JLE LAB_00413ccd
00413c0e  3bef                      CMP EBP,EDI
00413c10  7547                      JNZ LAB_00413c59
00413c12  393d34d04400              CMP dword ptr [DAT_0044d034],EDI  ; DAT_0044d034
00413c18  750c                      JNZ LAB_00413c26
00413c1a  c7467055000000            MOV dword ptr [ESI + 0x70],0x55
00413c21  e9a7000000                JMP LAB_00413ccd
LAB_00413c26:
00413c26  8b8608030000              MOV EAX,dword ptr [ESI + 0x308]
00413c2c  3b81c8840000              CMP EAX,dword ptr [ECX + 0x84c8]
00413c32  0f8c95000000              JL LAB_00413ccd
00413c38  2b81c8840000              SUB EAX,dword ptr [ECX + 0x84c8]
00413c3e  898608030000              MOV dword ptr [ESI + 0x308],EAX
00413c44  8b81c8840000              MOV EAX,dword ptr [ECX + 0x84c8]
00413c4a  018650030000              ADD dword ptr [ESI + 0x350],EAX
00413c50  c7467055000000            MOV dword ptr [ESI + 0x70],0x55
00413c57  eb74                      JMP LAB_00413ccd
LAB_00413c59:
00413c59  8bc5                      MOV EAX,EBP
00413c5b  99                        CDQ
00413c5c  bd64000000                MOV EBP,0x64
00413c61  f7fd                      IDIV EBP
00413c63  83fa01                    CMP EDX,0x1
00413c66  7527                      JNZ LAB_00413c8f
00413c68  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
00413c6f  7555                      JNZ LAB_00413cc6
00413c71  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
00413c78  754c                      JNZ LAB_00413cc6
00413c7a  84db                      TEST BL,BL
00413c7c  7548                      JNZ LAB_00413cc6
00413c7e  389ece000000              CMP byte ptr [ESI + 0xce],BL
00413c84  7540                      JNZ LAB_00413cc6
00413c86  c7467023000000            MOV dword ptr [ESI + 0x70],0x23
00413c8d  eb3e                      JMP LAB_00413ccd
LAB_00413c8f:
00413c8f  8b8698000000              MOV EAX,dword ptr [ESI + 0x98]
00413c95  83f804                    CMP EAX,0x4
00413c98  742c                      JZ LAB_00413cc6
00413c9a  83f806                    CMP EAX,0x6
00413c9d  752e                      JNZ LAB_00413ccd
00413c9f  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
00413ca6  751e                      JNZ LAB_00413cc6
00413ca8  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
00413caf  7515                      JNZ LAB_00413cc6
00413cb1  84db                      TEST BL,BL
00413cb3  7511                      JNZ LAB_00413cc6
00413cb5  389ece000000              CMP byte ptr [ESI + 0xce],BL
00413cbb  7509                      JNZ LAB_00413cc6
00413cbd  c7467037000000            MOV dword ptr [ESI + 0x70],0x37
00413cc4  eb07                      JMP LAB_00413ccd
LAB_00413cc6:
00413cc6  c746702d000000            MOV dword ptr [ESI + 0x70],0x2d
LAB_00413ccd:
00413ccd  80bed300000001            CMP byte ptr [ESI + 0xd3],0x1
00413cd4  7510                      JNZ LAB_00413ce6
00413cd6  80bec000000000            CMP byte ptr [ESI + 0xc0],0x0
00413cdd  7e07                      JLE LAB_00413ce6
00413cdf  c7467066000000            MOV dword ptr [ESI + 0x70],0x66
LAB_00413ce6:
00413ce6  80bed200000001            CMP byte ptr [ESI + 0xd2],0x1
00413ced  0f8581000000              JNZ LAB_00413d74
00413cf3  80bebf00000000            CMP byte ptr [ESI + 0xbf],0x0
00413cfa  7e78                      JLE LAB_00413d74
00413cfc  8b4e10                    MOV ECX,dword ptr [ESI + 0x10]
00413cff  6a07                      PUSH 0x7
00413d01  51                        PUSH ECX
00413d02  e889330000                CALL FUN_00417090  ; FUN_00417090
00413d07  0fbe9680000000            MOVSX EDX,byte ptr [ESI + 0x80]
00413d0e  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00413d14  03d2                      ADD EDX,EDX
00413d16  b801000000                MOV EAX,0x1
00413d1b  2bc2                      SUB EAX,EDX
00413d1d  89442424                  MOV dword ptr [ESP + Stack[0x8]],EAX
00413d21  8a86cd000000              MOV AL,byte ptr [ESI + 0xcd]
00413d27  897e04                    MOV dword ptr [ESI + 0x4],EDI
00413d2a  db442424                  FILD dword ptr [ESP + Stack[0x8]]
00413d2e  c74670d5000000            MOV dword ptr [ESI + 0x70],0xd5
00413d35  83c408                    ADD ESP,0x8
00413d38  84c0                      TEST AL,AL
00413d3a  dc4970                    FMUL double ptr [ECX + 0x70]
00413d3d  dd5e40                    FSTP double ptr [ESI + 0x40]
00413d40  dd4168                    FLD double ptr [ECX + 0x68]
00413d43  dd5e48                    FSTP double ptr [ESI + 0x48]
00413d46  7417                      JZ LAB_00413d5f
00413d48  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413d4f  750a                      JNZ LAB_00413d5b
00413d51  dd4178                    FLD double ptr [ECX + 0x78]
00413d54  d9e0                      FCHS
00413d56  dd5e50                    FSTP double ptr [ESI + 0x50]
00413d59  eb19                      JMP LAB_00413d74
LAB_00413d5b:
00413d5b  84c0                      TEST AL,AL
00413d5d  7515                      JNZ LAB_00413d74
LAB_00413d5f:
00413d5f  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413d66  740c                      JZ LAB_00413d74
00413d68  dd4178                    FLD double ptr [ECX + 0x78]
00413d6b  dd5e50                    FSTP double ptr [ESI + 0x50]
00413d6e  eb04                      JMP LAB_00413d74
LAB_00413d70:
00413d70  ddd8                      FSTP ST0
00413d72  33ff                      XOR EDI,EDI
LAB_00413d74:
00413d74  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
00413d77  69d278010000              IMUL EDX,EDX,0x178
00413d7d  b802000000                MOV EAX,0x2
00413d82  39840aac070000            CMP dword ptr [EDX + ECX*0x1 + 0x7ac],EAX
00413d89  0f85e6000000              JNZ LAB_00413e75
00413d8f  398698000000              CMP dword ptr [ESI + 0x98],EAX
00413d95  0f85da000000              JNZ LAB_00413e75
00413d9b  8b06                      MOV EAX,dword ptr [ESI]
00413d9d  89be88000000              MOV dword ptr [ESI + 0x88],EDI
00413da3  8b5918                    MOV EBX,dword ptr [ECX + 0x18]
00413da6  83c001                    ADD EAX,0x1
00413da9  03db                      ADD EBX,EBX
00413dab  99                        CDQ
00413dac  03db                      ADD EBX,EBX
00413dae  f7fb                      IDIV EBX
00413db0  8bc2                      MOV EAX,EDX
00413db2  8906                      MOV dword ptr [ESI],EAX
00413db4  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00413db7  8d1452                    LEA EDX,[EDX + EDX*0x2]
00413dba  3bc2                      CMP EAX,EDX
00413dbc  7d0c                      JGE LAB_00413dca
00413dbe  99                        CDQ
00413dbf  f77918                    IDIV dword ptr [ECX + 0x18]
00413dc2  83c010                    ADD EAX,0x10
00413dc5  894670                    MOV dword ptr [ESI + 0x70],EAX
00413dc8  eb07                      JMP LAB_00413dd1
LAB_00413dca:
00413dca  c7467011000000            MOV dword ptr [ESI + 0x70],0x11
LAB_00413dd1:
00413dd1  8a8680000000              MOV AL,byte ptr [ESI + 0x80]
00413dd7  84c0                      TEST AL,AL
00413dd9  7516                      JNZ LAB_00413df1
00413ddb  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
00413de2  dd4140                    FLD double ptr [ECX + 0x40]
00413de5  dd5e40                    FSTP double ptr [ESI + 0x40]
00413de8  7507                      JNZ LAB_00413df1
00413dea  c7467013000000            MOV dword ptr [ESI + 0x70],0x13
LAB_00413df1:
00413df1  3c01                      CMP AL,0x1
00413df3  7517                      JNZ LAB_00413e0c
00413df5  3886d0000000              CMP byte ptr [ESI + 0xd0],AL
00413dfb  dd4140                    FLD double ptr [ECX + 0x40]
00413dfe  d9e0                      FCHS
00413e00  dd5e40                    FSTP double ptr [ESI + 0x40]
00413e03  7507                      JNZ LAB_00413e0c
00413e05  c7467013000000            MOV dword ptr [ESI + 0x70],0x13
LAB_00413e0c:
00413e0c  8a86cd000000              MOV AL,byte ptr [ESI + 0xcd]
00413e12  3c01                      CMP AL,0x1
00413e14  7522                      JNZ LAB_00413e38
00413e16  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413e1d  7519                      JNZ LAB_00413e38
00413e1f  397e14                    CMP dword ptr [ESI + 0x14],EDI
00413e22  7514                      JNZ LAB_00413e38
00413e24  dd4148                    FLD double ptr [ECX + 0x48]
00413e27  d9e0                      FCHS
00413e29  dd5e50                    FSTP double ptr [ESI + 0x50]
00413e2c  dd4640                    FLD double ptr [ESI + 0x40]
00413e2f  dc35f8794400              FDIV double ptr [DAT_004479f8]  ; DAT_004479f8
00413e35  dd5e40                    FSTP double ptr [ESI + 0x40]
LAB_00413e38:
00413e38  84c0                      TEST AL,AL
00413e3a  7520                      JNZ LAB_00413e5c
00413e3c  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
00413e43  7517                      JNZ LAB_00413e5c
00413e45  397e14                    CMP dword ptr [ESI + 0x14],EDI
00413e48  7512                      JNZ LAB_00413e5c
00413e4a  dd4148                    FLD double ptr [ECX + 0x48]
00413e4d  dd5e50                    FSTP double ptr [ESI + 0x50]
00413e50  dd4640                    FLD double ptr [ESI + 0x40]
00413e53  dc35f8794400              FDIV double ptr [DAT_004479f8]  ; DAT_004479f8
00413e59  dd5e40                    FSTP double ptr [ESI + 0x40]
LAB_00413e5c:
00413e5c  80bed100000001            CMP byte ptr [ESI + 0xd1],0x1
00413e63  7510                      JNZ LAB_00413e75
00413e65  80bebe00000000            CMP byte ptr [ESI + 0xbe],0x0
00413e6c  7e07                      JLE LAB_00413e75
00413e6e  c7467032000000            MOV dword ptr [ESI + 0x70],0x32
LAB_00413e75:
00413e75  817e70d7000000            CMP dword ptr [ESI + 0x70],0xd7
00413e7c  bdd6000000                MOV EBP,0xd6
00413e81  0f8506010000              JNZ LAB_00413f8d
00413e87  80bed300000001            CMP byte ptr [ESI + 0xd3],0x1
00413e8e  7510                      JNZ LAB_00413ea0
00413e90  80bec000000000            CMP byte ptr [ESI + 0xc0],0x0
00413e97  7e07                      JLE LAB_00413ea0
00413e99  c7467066000000            MOV dword ptr [ESI + 0x70],0x66
LAB_00413ea0:
00413ea0  80bed200000000            CMP byte ptr [ESI + 0xd2],0x0
00413ea7  0f84b3000000              JZ LAB_00413f60
00413ead  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
00413eb4  7510                      JNZ LAB_00413ec6
00413eb6  dd0520894400              FLD double ptr [DAT_00448920]  ; DAT_00448920
00413ebc  dc5e40                    FCOMP double ptr [ESI + 0x40]
00413ebf  dfe0                      FNSTSW AX
00413ec1  f6c405                    TEST AH,0x5
00413ec4  7a3c                      JP LAB_00413f02
LAB_00413ec6:
00413ec6  80bebf00000000            CMP byte ptr [ESI + 0xbf],0x0
00413ecd  7e33                      JLE LAB_00413f02
00413ecf  8b4610                    MOV EAX,dword ptr [ESI + 0x10]
00413ed2  6a07                      PUSH 0x7
00413ed4  50                        PUSH EAX
00413ed5  e8b6310000                CALL FUN_00417090  ; FUN_00417090
00413eda  0fbe8e80000000            MOVSX ECX,byte ptr [ESI + 0x80]
00413ee1  83c408                    ADD ESP,0x8
00413ee4  81c1d5000000              ADD ECX,0xd5
00413eea  894e70                    MOV dword ptr [ESI + 0x70],ECX
00413eed  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00413ef3  897e04                    MOV dword ptr [ESI + 0x4],EDI
00413ef6  dd4170                    FLD double ptr [ECX + 0x70]
00413ef9  dd5e40                    FSTP double ptr [ESI + 0x40]
00413efc  dd4168                    FLD double ptr [ECX + 0x68]
00413eff  dd5e48                    FSTP double ptr [ESI + 0x48]
LAB_00413f02:
00413f02  80bed200000000            CMP byte ptr [ESI + 0xd2],0x0
00413f09  7455                      JZ LAB_00413f60
00413f0b  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
00413f12  7510                      JNZ LAB_00413f24
00413f14  dd0518894400              FLD double ptr [DAT_00448918]  ; DAT_00448918
00413f1a  dc5e40                    FCOMP double ptr [ESI + 0x40]
00413f1d  dfe0                      FNSTSW AX
00413f1f  f6c441                    TEST AH,0x41
00413f22  753c                      JNZ LAB_00413f60
LAB_00413f24:
00413f24  80bebf00000000            CMP byte ptr [ESI + 0xbf],0x0
00413f2b  7e33                      JLE LAB_00413f60
00413f2d  8b5610                    MOV EDX,dword ptr [ESI + 0x10]
00413f30  6a07                      PUSH 0x7
00413f32  52                        PUSH EDX
00413f33  e858310000                CALL FUN_00417090  ; FUN_00417090
00413f38  0fbe8680000000            MOVSX EAX,byte ptr [ESI + 0x80]
00413f3f  8bcd                      MOV ECX,EBP
00413f41  83c408                    ADD ESP,0x8
00413f44  2bc8                      SUB ECX,EAX
00413f46  894e70                    MOV dword ptr [ESI + 0x70],ECX
00413f49  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
00413f4f  897e04                    MOV dword ptr [ESI + 0x4],EDI
00413f52  dd4170                    FLD double ptr [ECX + 0x70]
00413f55  d9e0                      FCHS
00413f57  dd5e40                    FSTP double ptr [ESI + 0x40]
00413f5a  dd4168                    FLD double ptr [ECX + 0x68]
00413f5d  dd5e48                    FSTP double ptr [ESI + 0x48]
LAB_00413f60:
00413f60  8a86cd000000              MOV AL,byte ptr [ESI + 0xcd]
00413f66  84c0                      TEST AL,AL
00413f68  7414                      JZ LAB_00413f7e
00413f6a  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413f71  7507                      JNZ LAB_00413f7a
00413f73  dd4178                    FLD double ptr [ECX + 0x78]
00413f76  d9e0                      FCHS
00413f78  eb10                      JMP LAB_00413f8a
LAB_00413f7a:
00413f7a  84c0                      TEST AL,AL
00413f7c  750f                      JNZ LAB_00413f8d
LAB_00413f7e:
00413f7e  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
00413f85  7406                      JZ LAB_00413f8d
00413f87  dd4178                    FLD double ptr [ECX + 0x78]
LAB_00413f8a:
00413f8a  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_00413f8d:
00413f8d  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00413f90  d9ee                      FLDZ
00413f92  3db6000000                CMP EAX,0xb6
00413f97  d9e8                      FLD1
00413f99  740b                      JZ LAB_00413fa6
00413f9b  3dbc000000                CMP EAX,0xbc
00413fa0  0f85da000000              JNZ LAB_00414080
LAB_00413fa6:
00413fa6  39be20030000              CMP dword ptr [ESI + 0x320],EDI
00413fac  0f8cce000000              JL LAB_00414080
00413fb2  80bed200000001            CMP byte ptr [ESI + 0xd2],0x1
00413fb9  0f85c1000000              JNZ LAB_00414080
00413fbf  80bebf00000000            CMP byte ptr [ESI + 0xbf],0x0
00413fc6  0f8eb4000000              JLE LAB_00414080
00413fcc  39befc020000              CMP dword ptr [ESI + 0x2fc],EDI
00413fd2  0f8ea8000000              JLE LAB_00414080
00413fd8  8a9680000000              MOV DL,byte ptr [ESI + 0x80]
00413fde  84d2                      TEST DL,DL
00413fe0  750e                      JNZ LAB_00413ff0
00413fe2  d9c9                      FXCH
00413fe4  dc5640                    FCOM double ptr [ESI + 0x40]
00413fe7  dfe0                      FNSTSW AX
00413fe9  f6c401                    TEST AH,0x1
00413fec  7413                      JZ LAB_00414001
00413fee  d9c9                      FXCH
LAB_00413ff0:
00413ff0  80fa01                    CMP DL,0x1
00413ff3  7517                      JNZ LAB_0041400c
00413ff5  d9c9                      FXCH
00413ff7  dc5640                    FCOM double ptr [ESI + 0x40]
00413ffa  dfe0                      FNSTSW AX
00413ffc  f6c441                    TEST AH,0x41
00413fff  7a09                      JP LAB_0041400a
LAB_00414001:
00414001  c7467064000000            MOV dword ptr [ESI + 0x70],0x64
00414008  eb0b                      JMP LAB_00414015
LAB_0041400a:
0041400a  d9c9                      FXCH
LAB_0041400c:
0041400c  c746706c000000            MOV dword ptr [ESI + 0x70],0x6c
00414013  d9c9                      FXCH
LAB_00414015:
00414015  89be88000000              MOV dword ptr [ESI + 0x88],EDI
0041401b  dd8180000000              FLD double ptr [ECX + 0x80]
00414021  dc5e48                    FCOMP double ptr [ESI + 0x48]
00414024  dfe0                      FNSTSW AX
00414026  f6c405                    TEST AH,0x5
00414029  7a09                      JP LAB_00414034
0041402b  dd8180000000              FLD double ptr [ECX + 0x80]
00414031  dd5e48                    FSTP double ptr [ESI + 0x48]
LAB_00414034:
00414034  d9c9                      FXCH
00414036  dc5640                    FCOM double ptr [ESI + 0x40]
00414039  dfe0                      FNSTSW AX
0041403b  f6c441                    TEST AH,0x41
0041403e  7527                      JNZ LAB_00414067
00414040  dd0510894400              FLD double ptr [DAT_00448910]  ; DAT_00448910
00414046  dc5e40                    FCOMP double ptr [ESI + 0x40]
00414049  dfe0                      FNSTSW AX
0041404b  f6c405                    TEST AH,0x5
0041404e  7a17                      JP LAB_00414067
00414050  80fa01                    CMP DL,0x1
00414053  dd8188000000              FLD double ptr [ECX + 0x88]
00414059  7505                      JNZ LAB_00414060
0041405b  dd5e40                    FSTP double ptr [ESI + 0x40]
0041405e  eb20                      JMP LAB_00414080
LAB_00414060:
00414060  d9e0                      FCHS
00414062  dd5e40                    FSTP double ptr [ESI + 0x40]
00414065  eb19                      JMP LAB_00414080
LAB_00414067:
00414067  d9c9                      FXCH
00414069  dc5640                    FCOM double ptr [ESI + 0x40]
0041406c  dfe0                      FNSTSW AX
0041406e  dd8188000000              FLD double ptr [ECX + 0x88]
00414074  f6c405                    TEST AH,0x5
00414077  7b02                      JNP LAB_0041407b
00414079  d9e0                      FCHS
LAB_0041407b:
0041407b  dd5e40                    FSTP double ptr [ESI + 0x40]
0041407e  d9c9                      FXCH
LAB_00414080:
00414080  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00414083  8bd0                      MOV EDX,EAX
00414085  69d278010000              IMUL EDX,EDX,0x178
0041408b  83bc0aac07000005          CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x5
00414093  0f85aa010000              JNZ LAB_00414243
00414099  8a96d0000000              MOV DL,byte ptr [ESI + 0xd0]
0041409f  80fa01                    CMP DL,0x1
004140a2  8854241c                  MOV byte ptr [ESP + Stack[0x8]],DL
004140a6  7510                      JNZ LAB_004140b8
004140a8  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
004140af  7507                      JNZ LAB_004140b8
004140b1  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
LAB_004140b8:
004140b8  8a9680000000              MOV DL,byte ptr [ESI + 0x80]
004140be  84d2                      TEST DL,DL
004140c0  7518                      JNZ LAB_004140da
004140c2  3dd9000000                CMP EAX,0xd9
004140c7  7411                      JZ LAB_004140da
004140c9  d9c9                      FXCH
004140cb  dc5640                    FCOM double ptr [ESI + 0x40]
004140ce  dfe0                      FNSTSW AX
004140d0  f6c441                    TEST AH,0x41
004140d3  7503                      JNZ LAB_004140d8
004140d5  896e70                    MOV dword ptr [ESI + 0x70],EBP
LAB_004140d8:
004140d8  d9c9                      FXCH
LAB_004140da:
004140da  84d2                      TEST DL,DL
004140dc  bfd8000000                MOV EDI,0xd8
004140e1  751a                      JNZ LAB_004140fd
004140e3  397e70                    CMP dword ptr [ESI + 0x70],EDI
004140e6  7415                      JZ LAB_004140fd
004140e8  d9c9                      FXCH
004140ea  dc5640                    FCOM double ptr [ESI + 0x40]
004140ed  dfe0                      FNSTSW AX
004140ef  f6c405                    TEST AH,0x5
004140f2  7a07                      JP LAB_004140fb
004140f4  c74670d5000000            MOV dword ptr [ESI + 0x70],0xd5
LAB_004140fb:
004140fb  d9c9                      FXCH
LAB_004140fd:
004140fd  8a9ecf000000              MOV BL,byte ptr [ESI + 0xcf]
00414103  80fb01                    CMP BL,0x1
00414106  750d                      JNZ LAB_00414115
00414108  807c241c00                CMP byte ptr [ESP + Stack[0x8]],0x0
0041410d  7506                      JNZ LAB_00414115
0041410f  889e80000000              MOV byte ptr [ESI + 0x80],BL
LAB_00414115:
00414115  8a9680000000              MOV DL,byte ptr [ESI + 0x80]
0041411b  80fa01                    CMP DL,0x1
0041411e  7539                      JNZ LAB_00414159
00414120  817e70d9000000            CMP dword ptr [ESI + 0x70],0xd9
00414127  7411                      JZ LAB_0041413a
00414129  d9c9                      FXCH
0041412b  dc5640                    FCOM double ptr [ESI + 0x40]
0041412e  dfe0                      FNSTSW AX
00414130  f6c405                    TEST AH,0x5
00414133  7a03                      JP LAB_00414138
00414135  896e70                    MOV dword ptr [ESI + 0x70],EBP
LAB_00414138:
00414138  d9c9                      FXCH
LAB_0041413a:
0041413a  80fa01                    CMP DL,0x1
0041413d  751a                      JNZ LAB_00414159
0041413f  397e70                    CMP dword ptr [ESI + 0x70],EDI
00414142  7415                      JZ LAB_00414159
00414144  d9c9                      FXCH
00414146  dc5640                    FCOM double ptr [ESI + 0x40]
00414149  dfe0                      FNSTSW AX
0041414b  f6c441                    TEST AH,0x41
0041414e  7507                      JNZ LAB_00414157
00414150  c74670d5000000            MOV dword ptr [ESI + 0x70],0xd5
LAB_00414157:
00414157  d9c9                      FXCH
LAB_00414159:
00414159  d9c9                      FXCH
0041415b  dc5640                    FCOM double ptr [ESI + 0x40]
0041415e  dfe0                      FNSTSW AX
00414160  f6c405                    TEST AH,0x5
00414163  7a04                      JP LAB_00414169
00414165  84d2                      TEST DL,DL
00414167  7419                      JZ LAB_00414182
LAB_00414169:
00414169  dc5e40                    FCOMP double ptr [ESI + 0x40]
0041416c  dfe0                      FNSTSW AX
0041416e  f6c441                    TEST AH,0x41
00414171  0f85ce000000              JNZ LAB_00414245
00414177  80fa01                    CMP DL,0x1
0041417a  0f85c5000000              JNZ LAB_00414245
00414180  eb02                      JMP LAB_00414184
LAB_00414182:
00414182  ddd8                      FSTP ST0
LAB_00414184:
00414184  80bed100000000            CMP byte ptr [ESI + 0xd1],0x0
0041418b  0f84b4000000              JZ LAB_00414245
00414191  8bbe98000000              MOV EDI,dword ptr [ESI + 0x98]
00414197  85ff                      TEST EDI,EDI
00414199  7549                      JNZ LAB_004141e4
0041419b  393d34d04400              CMP dword ptr [DAT_0044d034],EDI  ; DAT_0044d034
004141a1  ddd8                      FSTP ST0
004141a3  750c                      JNZ LAB_004141b1
004141a5  c746705a000000            MOV dword ptr [ESI + 0x70],0x5a
004141ac  e996000000                JMP LAB_00414247
LAB_004141b1:
004141b1  8b8608030000              MOV EAX,dword ptr [ESI + 0x308]
004141b7  3b81208c0000              CMP EAX,dword ptr [ECX + 0x8c20]
004141bd  0f8c84000000              JL LAB_00414247
004141c3  2b81208c0000              SUB EAX,dword ptr [ECX + 0x8c20]
004141c9  898608030000              MOV dword ptr [ESI + 0x308],EAX
004141cf  8b81208c0000              MOV EAX,dword ptr [ECX + 0x8c20]
004141d5  018650030000              ADD dword ptr [ESI + 0x350],EAX
004141db  c746705a000000            MOV dword ptr [ESI + 0x70],0x5a
004141e2  eb63                      JMP LAB_00414247
LAB_004141e4:
004141e4  8bc7                      MOV EAX,EDI
004141e6  99                        CDQ
004141e7  bd64000000                MOV EBP,0x64
004141ec  f7fd                      IDIV EBP
004141ee  83fa01                    CMP EDX,0x1
004141f1  7424                      JZ LAB_00414217
004141f3  83ff04                    CMP EDI,0x4
004141f6  7405                      JZ LAB_004141fd
004141f8  83ff06                    CMP EDI,0x6
004141fb  7548                      JNZ LAB_00414245
LAB_004141fd:
004141fd  84db                      TEST BL,BL
004141ff  7516                      JNZ LAB_00414217
00414201  385c241c                  CMP byte ptr [ESP + Stack[0x8]],BL
00414205  7510                      JNZ LAB_00414217
00414207  389ecd000000              CMP byte ptr [ESI + 0xcd],BL
0041420d  7508                      JNZ LAB_00414217
0041420f  389ece000000              CMP byte ptr [ESI + 0xce],BL
00414215  742e                      JZ LAB_00414245
LAB_00414217:
00414217  83ff04                    CMP EDI,0x4
0041421a  740e                      JZ LAB_0041422a
0041421c  83ff06                    CMP EDI,0x6
0041421f  7409                      JZ LAB_0041422a
00414221  c7467028000000            MOV dword ptr [ESI + 0x70],0x28
00414228  eb07                      JMP LAB_00414231
LAB_0041422a:
0041422a  c7467034000000            MOV dword ptr [ESI + 0x70],0x34
LAB_00414231:
00414231  dc6e48                    FSUBR double ptr [ESI + 0x48]
00414234  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
0041423e  dd5e48                    FSTP double ptr [ESI + 0x48]
00414241  eb04                      JMP LAB_00414247
LAB_00414243:
00414243  ddd9                      FSTP ST1
LAB_00414245:
00414245  ddd8                      FSTP ST0
LAB_00414247:
00414247  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0041424a  69d278010000              IMUL EDX,EDX,0x178
00414250  8b8411b8070000            MOV EAX,dword ptr [ECX + EDX*0x1 + 0x7b8]
00414257  03ca                      ADD ECX,EDX
00414259  3df4010000                CMP EAX,0x1f4
0041425e  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
00414262  7e15                      JLE LAB_00414279
00414264  05dafdffff                ADD EAX,0xfffffdda
00414269  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
0041426d  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
00414271  dd5e40                    FSTP double ptr [ESI + 0x40]
00414274  e9b2000000                JMP LAB_0041432b
LAB_00414279:
00414279  85c0                      TEST EAX,EAX
0041427b  7e1e                      JLE LAB_0041429b
0041427d  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
00414281  dc5640                    FCOM double ptr [ESI + 0x40]
00414284  dfe0                      FNSTSW AX
00414286  f6c441                    TEST AH,0x41
00414289  750e                      JNZ LAB_00414299
0041428b  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
00414292  7505                      JNZ LAB_00414299
00414294  dd5e40                    FSTP double ptr [ESI + 0x40]
00414297  eb02                      JMP LAB_0041429b
LAB_00414299:
00414299  ddd8                      FSTP ST0
LAB_0041429b:
0041429b  8b81b8070000              MOV EAX,dword ptr [ECX + 0x7b8]
004142a1  85c0                      TEST EAX,EAX
004142a3  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
004142a7  7e24                      JLE LAB_004142cd
004142a9  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
004142ad  dd4640                    FLD double ptr [ESI + 0x40]
004142b0  d9e0                      FCHS
004142b2  d8d9                      FCOMP
004142b4  dfe0                      FNSTSW AX
004142b6  f6c405                    TEST AH,0x5
004142b9  7a10                      JP LAB_004142cb
004142bb  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
004142c2  7507                      JNZ LAB_004142cb
004142c4  d9e0                      FCHS
004142c6  dd5e40                    FSTP double ptr [ESI + 0x40]
004142c9  eb02                      JMP LAB_004142cd
LAB_004142cb:
004142cb  ddd8                      FSTP ST0
LAB_004142cd:
004142cd  8b81b8070000              MOV EAX,dword ptr [ECX + 0x7b8]
004142d3  85c0                      TEST EAX,EAX
004142d5  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
004142d9  7d1e                      JGE LAB_004142f9
004142db  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
004142df  dc5640                    FCOM double ptr [ESI + 0x40]
004142e2  dfe0                      FNSTSW AX
004142e4  f6c405                    TEST AH,0x5
004142e7  7a0e                      JP LAB_004142f7
004142e9  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
004142f0  7505                      JNZ LAB_004142f7
004142f2  dd5e40                    FSTP double ptr [ESI + 0x40]
004142f5  eb02                      JMP LAB_004142f9
LAB_004142f7:
004142f7  ddd8                      FSTP ST0
LAB_004142f9:
004142f9  8b81b8070000              MOV EAX,dword ptr [ECX + 0x7b8]
004142ff  85c0                      TEST EAX,EAX
00414301  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
00414305  7d24                      JGE LAB_0041432b
00414307  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
0041430b  dd4640                    FLD double ptr [ESI + 0x40]
0041430e  d9e0                      FCHS
00414310  d8d9                      FCOMP
00414312  dfe0                      FNSTSW AX
00414314  f6c441                    TEST AH,0x41
00414317  7510                      JNZ LAB_00414329
00414319  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
00414320  7507                      JNZ LAB_00414329
00414322  d9e0                      FCHS
00414324  dd5e40                    FSTP double ptr [ESI + 0x40]
00414327  eb02                      JMP LAB_0041432b
LAB_00414329:
00414329  ddd8                      FSTP ST0
LAB_0041432b:
0041432b  8b81bc070000              MOV EAX,dword ptr [ECX + 0x7bc]
00414331  85c0                      TEST EAX,EAX
00414333  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
00414337  7420                      JZ LAB_00414359
00414339  3df4010000                CMP EAX,0x1f4
0041433e  7e0f                      JLE LAB_0041434f
00414340  05dafdffff                ADD EAX,0xfffffdda
00414345  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
00414349  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
0041434d  eb07                      JMP LAB_00414356
LAB_0041434f:
0041434f  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
00414353  dc4648                    FADD double ptr [ESI + 0x48]
LAB_00414356:
00414356  dd5e48                    FSTP double ptr [ESI + 0x48]
LAB_00414359:
00414359  8b81c0070000              MOV EAX,dword ptr [ECX + 0x7c0]
0041435f  85c0                      TEST EAX,EAX
00414361  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
00414365  745f                      JZ LAB_004143c6
00414367  3df4010000                CMP EAX,0x1f4
0041436c  7e18                      JLE LAB_00414386
0041436e  05dafdffff                ADD EAX,0xfffffdda
00414373  8944241c                  MOV dword ptr [ESP + Stack[0x8]],EAX
00414377  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
0041437b  5f                        POP EDI
0041437c  dd5e50                    FSTP double ptr [ESI + 0x50]
0041437f  5e                        POP ESI
00414380  5d                        POP EBP
00414381  5b                        POP EBX
00414382  59                        POP ECX
00414383  c20800                    RET 0x8
LAB_00414386:
00414386  80becd00000001            CMP byte ptr [ESI + 0xcd],0x1
0041438d  7517                      JNZ LAB_004143a6
0041438f  8a86c4000000              MOV AL,byte ptr [ESI + 0xc4]
00414395  3a86c5000000              CMP AL,byte ptr [ESI + 0xc5]
0041439b  7c09                      JL LAB_004143a6
0041439d  db44241c                  FILD dword ptr [ESP + Stack[0x8]]
004143a1  d9e0                      FCHS
004143a3  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_004143a6:
004143a6  80bece00000001            CMP byte ptr [ESI + 0xce],0x1
004143ad  7517                      JNZ LAB_004143c6
004143af  8a96c4000000              MOV DL,byte ptr [ESI + 0xc4]
004143b5  3a96c5000000              CMP DL,byte ptr [ESI + 0xc5]
004143bb  7f09                      JG LAB_004143c6
004143bd  db81c0070000              FILD dword ptr [ECX + 0x7c0]
004143c3  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_004143c6:
004143c6  5f                        POP EDI
004143c7  5e                        POP ESI
004143c8  5d                        POP EBP
004143c9  5b                        POP EBX
004143ca  59                        POP ECX
004143cb  c20800                    RET 0x8
