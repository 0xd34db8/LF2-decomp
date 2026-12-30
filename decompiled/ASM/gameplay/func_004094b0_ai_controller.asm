; Function: ai_controller (FUN_004094b0)
; Entry: 0x004094b0
; Size: 10035 bytes

FUN_004094b0:
004094b0  83ec50                    SUB ESP,0x50
004094b3  53                        PUSH EBX
004094b4  8b5c245c                  MOV EBX,dword ptr [ESP + Stack[0x8]]
004094b8  55                        PUSH EBP
004094b9  bd01000000                MOV EBP,0x1
004094be  3bdd                      CMP EBX,EBP
004094c0  56                        PUSH ESI
004094c1  8bf1                      MOV ESI,ECX
004094c3  0f854d010000              JNZ LAB_00409616
004094c9  392dac0b4500              CMP dword ptr [DAT_00450bac],EBP  ; DAT_00450bac
004094cf  0f8541010000              JNZ LAB_00409616
004094d5  8b442460                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004094d9  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004094e0  0fb691cd000000            MOVZX EDX,byte ptr [ECX + 0xcd]
004094e7  8891c6000000              MOV byte ptr [ECX + 0xc6],DL
004094ed  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004094f4  0fb691ce000000            MOVZX EDX,byte ptr [ECX + 0xce]
004094fb  8891c7000000              MOV byte ptr [ECX + 0xc7],DL
00409501  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00409508  0fb691cf000000            MOVZX EDX,byte ptr [ECX + 0xcf]
0040950f  8891c8000000              MOV byte ptr [ECX + 0xc8],DL
00409515  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0040951c  0fb691d0000000            MOVZX EDX,byte ptr [ECX + 0xd0]
00409523  8891c9000000              MOV byte ptr [ECX + 0xc9],DL
00409529  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00409530  0fb691d1000000            MOVZX EDX,byte ptr [ECX + 0xd1]
00409537  8891ca000000              MOV byte ptr [ECX + 0xca],DL
0040953d  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00409544  0fb691d2000000            MOVZX EDX,byte ptr [ECX + 0xd2]
0040954b  8891cb000000              MOV byte ptr [ECX + 0xcb],DL
00409551  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00409558  0fb691d3000000            MOVZX EDX,byte ptr [ECX + 0xd3]
0040955f  8891cc000000              MOV byte ptr [ECX + 0xcc],DL
00409565  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0040956c  c681d300000000            MOV byte ptr [ECX + 0xd3],0x0
00409573  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
0040957a  c682d200000000            MOV byte ptr [EDX + 0xd2],0x0
00409581  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
00409588  c681d100000000            MOV byte ptr [ECX + 0xd1],0x0
0040958f  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
00409596  c682ce00000000            MOV byte ptr [EDX + 0xce],0x0
0040959d  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004095a4  c681cd00000000            MOV byte ptr [ECX + 0xcd],0x0
004095ab  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
004095b2  c682cf00000000            MOV byte ptr [EDX + 0xcf],0x0
004095b9  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004095c0  c681d000000000            MOV byte ptr [ECX + 0xd0],0x0
004095c7  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
004095ce  c682d000000001            MOV byte ptr [EDX + 0xd0],0x1
004095d5  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004095dc  c681c900000000            MOV byte ptr [ECX + 0xc9],0x0
004095e3  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
004095ea  39aaf4030000              CMP dword ptr [EDX + 0x3f4],EBP
004095f0  0f85e4250000              JNZ LAB_0040bbda
004095f6  8bca                      MOV ECX,EDX
004095f8  c681ca00000000            MOV byte ptr [ECX + 0xca],0x0
004095ff  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
00409606  5e                        POP ESI
00409607  5d                        POP EBP
00409608  c682d100000001            MOV byte ptr [EDX + 0xd1],0x1
0040960f  5b                        POP EBX
00409610  83c450                    ADD ESP,0x50
00409613  c20800                    RET 0x8
LAB_00409616:
00409616  57                        PUSH EDI
00409617  8b7c2464                  MOV EDI,dword ptr [ESP + Stack[0x4]]
0040961b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409622  81b8fc03000018fcffff      CMP dword ptr [EAX + 0x3fc],0xfffffc18
0040962c  0f8ef6020000              JLE LAB_00409928
00409632  0fb688cd000000            MOVZX ECX,byte ptr [EAX + 0xcd]
00409639  8888c6000000              MOV byte ptr [EAX + 0xc6],CL
0040963f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409646  0fb690ce000000            MOVZX EDX,byte ptr [EAX + 0xce]
0040964d  8890c7000000              MOV byte ptr [EAX + 0xc7],DL
00409653  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040965a  0fb688cf000000            MOVZX ECX,byte ptr [EAX + 0xcf]
00409661  8888c8000000              MOV byte ptr [EAX + 0xc8],CL
00409667  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040966e  0fb690d0000000            MOVZX EDX,byte ptr [EAX + 0xd0]
00409675  8890c9000000              MOV byte ptr [EAX + 0xc9],DL
0040967b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409682  0fb688d1000000            MOVZX ECX,byte ptr [EAX + 0xd1]
00409689  8888ca000000              MOV byte ptr [EAX + 0xca],CL
0040968f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409696  0fb690d2000000            MOVZX EDX,byte ptr [EAX + 0xd2]
0040969d  8890cb000000              MOV byte ptr [EAX + 0xcb],DL
004096a3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004096aa  0fb688d3000000            MOVZX ECX,byte ptr [EAX + 0xd3]
004096b1  8888cc000000              MOV byte ptr [EAX + 0xcc],CL
004096b7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004096be  c682d300000000            MOV byte ptr [EDX + 0xd3],0x0
004096c5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004096cc  c680d200000000            MOV byte ptr [EAX + 0xd2],0x0
004096d3  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004096da  c681d100000000            MOV byte ptr [ECX + 0xd1],0x0
004096e1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004096e8  c682ce00000000            MOV byte ptr [EDX + 0xce],0x0
004096ef  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004096f6  c680cd00000000            MOV byte ptr [EAX + 0xcd],0x0
004096fd  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409704  c681cf00000000            MOV byte ptr [ECX + 0xcf],0x0
0040970b  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00409712  c682d000000000            MOV byte ptr [EDX + 0xd0],0x0
00409719  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409720  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00409723  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00409729  69c978010000              IMUL ECX,ECX,0x178
0040972f  8b9c11ac070000            MOV EBX,dword ptr [ECX + EDX*0x1 + 0x7ac]
00409736  8b88fc030000              MOV ECX,dword ptr [EAX + 0x3fc]
0040973c  83c106                    ADD ECX,0x6
0040973f  394810                    CMP dword ptr [EAX + 0x10],ECX
00409742  0f8e82000000              JLE LAB_004097ca
00409748  8bd0                      MOV EDX,EAX
0040974a  c682cf00000001            MOV byte ptr [EDX + 0xcf],0x1
00409751  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409758  8b88fc030000              MOV ECX,dword ptr [EAX + 0x3fc]
0040975e  81c1fa000000              ADD ECX,0xfa
00409764  394810                    CMP dword ptr [EAX + 0x10],ECX
00409767  7e26                      JLE LAB_0040978f
00409769  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040976f  83c203                    ADD EDX,0x3
00409772  52                        PUSH EDX
00409773  6a11                      PUSH 0x11
00409775  e8f6d90000                CALL FUN_00417170  ; FUN_00417170
0040977a  83c408                    ADD ESP,0x8
0040977d  85c0                      TEST EAX,EAX
0040977f  750e                      JNZ LAB_0040978f
00409781  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409788  c680c800000000            MOV byte ptr [EAX + 0xc8],0x0
LAB_0040978f:
0040978f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409796  8b88fc030000              MOV ECX,dword ptr [EAX + 0x3fc]
0040979c  83c164                    ADD ECX,0x64
0040979f  394810                    CMP dword ptr [EAX + 0x10],ECX
004097a2  0f8da6000000              JGE LAB_0040984e
004097a8  83fb02                    CMP EBX,0x2
004097ab  0f859d000000              JNZ LAB_0040984e
004097b1  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
004097b8  0f8590000000              JNZ LAB_0040984e
004097be  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
004097c5  e984000000                JMP LAB_0040984e
LAB_004097ca:
004097ca  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004097d1  8b90fc030000              MOV EDX,dword ptr [EAX + 0x3fc]
004097d7  83ea06                    SUB EDX,0x6
004097da  395010                    CMP dword ptr [EAX + 0x10],EDX
004097dd  7d6f                      JGE LAB_0040984e
004097df  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
004097e6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004097ed  8b88fc030000              MOV ECX,dword ptr [EAX + 0x3fc]
004097f3  81e9fa000000              SUB ECX,0xfa
004097f9  394810                    CMP dword ptr [EAX + 0x10],ECX
004097fc  7d26                      JGE LAB_00409824
004097fe  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
00409804  83c203                    ADD EDX,0x3
00409807  52                        PUSH EDX
00409808  6a12                      PUSH 0x12
0040980a  e861d90000                CALL FUN_00417170  ; FUN_00417170
0040980f  83c408                    ADD ESP,0x8
00409812  85c0                      TEST EAX,EAX
00409814  750e                      JNZ LAB_00409824
00409816  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040981d  c680c900000000            MOV byte ptr [EAX + 0xc9],0x0
LAB_00409824:
00409824  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040982b  8b88fc030000              MOV ECX,dword ptr [EAX + 0x3fc]
00409831  83e964                    SUB ECX,0x64
00409834  394810                    CMP dword ptr [EAX + 0x10],ECX
00409837  7e15                      JLE LAB_0040984e
00409839  83fb02                    CMP EBX,0x2
0040983c  7510                      JNZ LAB_0040984e
0040983e  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
00409845  7507                      JNZ LAB_0040984e
00409847  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
LAB_0040984e:
0040984e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409855  8b9000040000              MOV EDX,dword ptr [EAX + 0x400]
0040985b  83ea03                    SUB EDX,0x3
0040985e  395018                    CMP dword ptr [EAX + 0x18],EDX
00409861  7d09                      JGE LAB_0040986c
00409863  c680ce00000001            MOV byte ptr [EAX + 0xce],0x1
0040986a  eb1c                      JMP LAB_00409888
LAB_0040986c:
0040986c  8b8800040000              MOV ECX,dword ptr [EAX + 0x400]
00409872  83c103                    ADD ECX,0x3
00409875  394818                    CMP dword ptr [EAX + 0x18],ECX
00409878  7e0e                      JLE LAB_00409888
0040987a  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00409881  c682cd00000001            MOV byte ptr [EDX + 0xcd],0x1
LAB_00409888:
00409888  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040988f  39a8f4030000              CMP dword ptr [EAX + 0x3f4],EBP
00409895  7408                      JZ LAB_0040989f
00409897  39a8f0030000              CMP dword ptr [EAX + 0x3f0],EBP
0040989d  751c                      JNZ LAB_004098bb
LAB_0040989f:
0040989f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004098a6  c680ca00000000            MOV byte ptr [EAX + 0xca],0x0
004098ad  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004098b4  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
LAB_004098bb:
004098bb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004098c2  8b9000040000              MOV EDX,dword ptr [EAX + 0x400]
004098c8  2b5018                    SUB EDX,dword ptr [EAX + 0x18]
004098cb  52                        PUSH EDX
004098cc  e80f9cffff                CALL FUN_004034e0  ; FUN_004034e0
004098d1  83c404                    ADD ESP,0x4
004098d4  83f85a                    CMP EAX,0x5a
004098d7  0f8ffc220000              JG LAB_0040bbd9
004098dd  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004098e4  8b88fc030000              MOV ECX,dword ptr [EAX + 0x3fc]
004098ea  2b4810                    SUB ECX,dword ptr [EAX + 0x10]
004098ed  51                        PUSH ECX
004098ee  e8ed9bffff                CALL FUN_004034e0  ; FUN_004034e0
004098f3  83c404                    ADD ESP,0x4
004098f6  83f85a                    CMP EAX,0x5a
004098f9  0f8fda220000              JG LAB_0040bbd9
004098ff  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00409906  b818fcffff                MOV EAX,0xfffffc18
0040990b  8982fc030000              MOV dword ptr [EDX + 0x3fc],EAX
00409911  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409918  5f                        POP EDI
00409919  5e                        POP ESI
0040991a  5d                        POP EBP
0040991b  898100040000              MOV dword ptr [ECX + 0x400],EAX
00409921  5b                        POP EBX
00409922  83c450                    ADD ESP,0x50
00409925  c20800                    RET 0x8
LAB_00409928:
00409928  a1b40b4500                MOV EAX,[DAT_00450bb4]  ; DAT_00450bb4
0040992d  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
00409933  33d2                      XOR EDX,EDX
00409935  3bc2                      CMP EAX,EDX
00409937  7f1a                      JG LAB_00409953
00409939  8baed4070000              MOV EBP,dword ptr [ESI + 0x7d4]
0040993f  8bc1                      MOV EAX,ECX
00409941  69c090090000              IMUL EAX,EAX,0x990
00409947  8b8428b05dd404            MOV EAX,dword ptr [EAX + EBP*0x1 + 0x4d45db0]
0040994e  bd01000000                MOV EBP,0x1
LAB_00409953:
00409953  392d2c0c4500              CMP dword ptr [DAT_00450c2c],EBP  ; DAT_00450c2c
00409959  a304f64400                MOV [DAT_0044f604],EAX  ; DAT_0044f604
0040995e  7436                      JZ LAB_00409996
00409960  3bdd                      CMP EBX,EBP
00409962  7524                      JNZ LAB_00409988
00409964  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040996b  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00409972  7414                      JZ LAB_00409988
00409974  83ff14                    CMP EDI,0x14
00409977  7c1d                      JL LAB_00409996
00409979  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040997f  83b8f40600001e            CMP dword ptr [EAX + 0x6f4],0x1e
00409986  7c0e                      JL LAB_00409996
LAB_00409988:
00409988  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
0040998d  3bc2                      CMP EAX,EDX
0040998f  a30cf64400                MOV [DAT_0044f60c],EAX  ; DAT_0044f60c
00409994  7d07                      JGE LAB_0040999d
LAB_00409996:
00409996  33c0                      XOR EAX,EAX
00409998  a30cf64400                MOV [DAT_0044f60c],EAX  ; DAT_0044f60c
LAB_0040999d:
0040999d  8d2c40                    LEA EBP,[EAX + EAX*0x2]
004099a0  892d1cf64400              MOV dword ptr [DAT_0044f61c],EBP  ; DAT_0044f61c
004099a6  8d2c80                    LEA EBP,[EAX + EAX*0x4]
004099a9  892d18f64400              MOV dword ptr [DAT_0044f618],EBP  ; DAT_0044f618
004099af  8be8                      MOV EBP,EAX
004099b1  c1e504                    SHL EBP,0x4
004099b4  2be8                      SUB EBP,EAX
004099b6  8d0480                    LEA EAX,[EAX + EAX*0x4]
004099b9  03c0                      ADD EAX,EAX
004099bb  03c0                      ADD EAX,EAX
004099bd  83fb01                    CMP EBX,0x1
004099c0  a310f64400                MOV [DAT_0044f610],EAX  ; DAT_0044f610
004099c5  b810270000                MOV EAX,0x2710
004099ca  892d14f64400              MOV dword ptr [DAT_0044f614],EBP  ; DAT_0044f614
004099d0  89442438                  MOV dword ptr [ESP + local_28],EAX
004099d4  89442448                  MOV dword ptr [ESP + local_18],EAX
004099d8  89442450                  MOV dword ptr [ESP + local_10],EAX
004099dc  c7442464ffffffff          MOV dword ptr [ESP + Stack[0x4]],0xffffffff
004099e4  894c245c                  MOV dword ptr [ESP + local_4],ECX
004099e8  89542434                  MOV dword ptr [ESP + local_2c],EDX
004099ec  89542410                  MOV dword ptr [ESP + local_50],EDX
004099f0  8954241c                  MOV dword ptr [ESP + local_44],EDX
004099f4  89542418                  MOV dword ptr [ESP + local_48],EDX
004099f8  8954242c                  MOV dword ptr [ESP + local_34],EDX
004099fc  891508f64400              MOV dword ptr [DAT_0044f608],EDX  ; DAT_0044f608
00409a02  7409                      JZ LAB_00409a0d
00409a04  83fb04                    CMP EBX,0x4
00409a07  0f8598050000              JNZ LAB_00409fa5
LAB_00409a0d:
00409a0d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409a14  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
00409a1a  83f805                    CMP EAX,0x5
00409a1d  89442414                  MOV dword ptr [ESP + local_4c],EAX
00409a21  0f847e050000              JZ LAB_00409fa5
00409a27  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00409a2e  8b8d04030000              MOV ECX,dword ptr [EBP + 0x304]
00409a34  03c9                      ADD ECX,ECX
00409a36  03c9                      ADD ECX,ECX
00409a38  b867666666                MOV EAX,0x66666667
00409a3d  f7e9                      IMUL ECX
00409a3f  d1fa                      SAR EDX,0x1
00409a41  8bca                      MOV ECX,EDX
00409a43  c1e91f                    SHR ECX,0x1f
00409a46  03ca                      ADD ECX,EDX
00409a48  398dfc020000              CMP dword ptr [EBP + 0x2fc],ECX
00409a4e  c744241c01000000          MOV dword ptr [ESP + local_44],0x1
00409a56  7f16                      JG LAB_00409a6e
00409a58  8bc5                      MOV EAX,EBP
00409a5a  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
00409a60  81ea82000000              SUB EDX,0x82
00409a66  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
00409a6c  7e08                      JLE LAB_00409a76
LAB_00409a6e:
00409a6e  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409a76:
00409a76  33ed                      XOR EBP,EBP
00409a78  8d8698010000              LEA EAX,[ESI + 0x198]
00409a7e  8bff                      MOV EDI,EDI
LAB_00409a80:
00409a80  3bef                      CMP EBP,EDI
00409a82  744b                      JZ LAB_00409acf
00409a84  807c2e0400                CMP byte ptr [ESI + EBP*0x1 + 0x4],0x0
00409a89  7444                      JZ LAB_00409acf
00409a8b  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00409a8e  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409a94  85d2                      TEST EDX,EDX
00409a96  7e37                      JLE LAB_00409acf
00409a98  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409a9e  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409aa5  7528                      JNZ LAB_00409acf
00409aa7  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409aab  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409ab1  751c                      JNZ LAB_00409acf
00409ab3  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409aba  3b91fc020000              CMP EDX,dword ptr [ECX + 0x2fc]
00409ac0  7d08                      JGE LAB_00409aca
00409ac2  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409aca:
00409aca  8344241001                ADD dword ptr [ESP + local_50],0x1
LAB_00409acf:
00409acf  8d4d01                    LEA ECX,[EBP + 0x1]
00409ad2  3bcf                      CMP ECX,EDI
00409ad4  744a                      JZ LAB_00409b20
00409ad6  807c2e0500                CMP byte ptr [ESI + EBP*0x1 + 0x5],0x0
00409adb  7443                      JZ LAB_00409b20
00409add  8b08                      MOV ECX,dword ptr [EAX]
00409adf  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409ae5  85d2                      TEST EDX,EDX
00409ae7  7e37                      JLE LAB_00409b20
00409ae9  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409aef  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409af6  7528                      JNZ LAB_00409b20
00409af8  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409afc  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409b02  751c                      JNZ LAB_00409b20
00409b04  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409b0b  3b91fc020000              CMP EDX,dword ptr [ECX + 0x2fc]
00409b11  7d08                      JGE LAB_00409b1b
00409b13  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409b1b:
00409b1b  8344241001                ADD dword ptr [ESP + local_50],0x1
LAB_00409b20:
00409b20  8d4d02                    LEA ECX,[EBP + 0x2]
00409b23  3bcf                      CMP ECX,EDI
00409b25  744b                      JZ LAB_00409b72
00409b27  807c2e0600                CMP byte ptr [ESI + EBP*0x1 + 0x6],0x0
00409b2c  7444                      JZ LAB_00409b72
00409b2e  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00409b31  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409b37  85d2                      TEST EDX,EDX
00409b39  7e37                      JLE LAB_00409b72
00409b3b  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409b41  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409b48  7528                      JNZ LAB_00409b72
00409b4a  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409b4e  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409b54  751c                      JNZ LAB_00409b72
00409b56  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409b5d  3b91fc020000              CMP EDX,dword ptr [ECX + 0x2fc]
00409b63  7d08                      JGE LAB_00409b6d
00409b65  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409b6d:
00409b6d  8344241001                ADD dword ptr [ESP + local_50],0x1
LAB_00409b72:
00409b72  8d5503                    LEA EDX,[EBP + 0x3]
00409b75  3bd7                      CMP EDX,EDI
00409b77  744b                      JZ LAB_00409bc4
00409b79  807c2e0700                CMP byte ptr [ESI + EBP*0x1 + 0x7],0x0
00409b7e  7444                      JZ LAB_00409bc4
00409b80  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00409b83  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409b89  85d2                      TEST EDX,EDX
00409b8b  7e37                      JLE LAB_00409bc4
00409b8d  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409b93  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409b9a  7528                      JNZ LAB_00409bc4
00409b9c  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409ba0  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409ba6  751c                      JNZ LAB_00409bc4
00409ba8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409baf  3b91fc020000              CMP EDX,dword ptr [ECX + 0x2fc]
00409bb5  7d08                      JGE LAB_00409bbf
00409bb7  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409bbf:
00409bbf  8344241001                ADD dword ptr [ESP + local_50],0x1
LAB_00409bc4:
00409bc4  8d4d04                    LEA ECX,[EBP + 0x4]
00409bc7  3bcf                      CMP ECX,EDI
00409bc9  744b                      JZ LAB_00409c16
00409bcb  807c2e0800                CMP byte ptr [ESI + EBP*0x1 + 0x8],0x0
00409bd0  7444                      JZ LAB_00409c16
00409bd2  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00409bd5  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409bdb  85d2                      TEST EDX,EDX
00409bdd  7e37                      JLE LAB_00409c16
00409bdf  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409be5  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409bec  7528                      JNZ LAB_00409c16
00409bee  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409bf2  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409bf8  751c                      JNZ LAB_00409c16
00409bfa  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409c01  3b91fc020000              CMP EDX,dword ptr [ECX + 0x2fc]
00409c07  7d08                      JGE LAB_00409c11
00409c09  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409c11:
00409c11  8344241001                ADD dword ptr [ESP + local_50],0x1
LAB_00409c16:
00409c16  83c505                    ADD EBP,0x5
00409c19  83c014                    ADD EAX,0x14
00409c1c  81fd90010000              CMP EBP,0x190
00409c22  0f8c58feffff              JL LAB_00409a80
00409c28  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409c2f  8b89fc020000              MOV ECX,dword ptr [ECX + 0x2fc]
00409c35  33ed                      XOR EBP,EBP
00409c37  81f9ae010000              CMP ECX,0x1ae
00409c3d  896c2418                  MOV dword ptr [ESP + local_48],EBP
00409c41  894c2428                  MOV dword ptr [ESP + local_38],ECX
00409c45  7f1b                      JG LAB_00409c62
00409c47  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409c4e  8b9104030000              MOV EDX,dword ptr [ECX + 0x304]
00409c54  81ea82000000              SUB EDX,0x82
00409c5a  3991fc020000              CMP dword ptr [ECX + 0x2fc],EDX
00409c60  7e08                      JLE LAB_00409c6a
LAB_00409c62:
00409c62  c744241801000000          MOV dword ptr [ESP + local_48],0x1
LAB_00409c6a:
00409c6a  8d8698010000              LEA EAX,[ESI + 0x198]
LAB_00409c70:
00409c70  3bef                      CMP EBP,EDI
00409c72  7445                      JZ LAB_00409cb9
00409c74  807c2e0400                CMP byte ptr [ESI + EBP*0x1 + 0x4],0x0
00409c79  743e                      JZ LAB_00409cb9
00409c7b  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00409c7e  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409c84  85d2                      TEST EDX,EDX
00409c86  7e31                      JLE LAB_00409cb9
00409c88  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409c8e  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409c95  7522                      JNZ LAB_00409cb9
00409c97  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409c9b  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409ca1  7516                      JNZ LAB_00409cb9
00409ca3  8b4c2428                  MOV ECX,dword ptr [ESP + local_38]
00409ca7  81c138ffffff              ADD ECX,0xffffff38
00409cad  3bd1                      CMP EDX,ECX
00409caf  7d08                      JGE LAB_00409cb9
00409cb1  c744241801000000          MOV dword ptr [ESP + local_48],0x1
LAB_00409cb9:
00409cb9  8d5501                    LEA EDX,[EBP + 0x1]
00409cbc  3bd7                      CMP EDX,EDI
00409cbe  7444                      JZ LAB_00409d04
00409cc0  807c2e0500                CMP byte ptr [ESI + EBP*0x1 + 0x5],0x0
00409cc5  743d                      JZ LAB_00409d04
00409cc7  8b08                      MOV ECX,dword ptr [EAX]
00409cc9  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409ccf  85d2                      TEST EDX,EDX
00409cd1  7e31                      JLE LAB_00409d04
00409cd3  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409cd9  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409ce0  7522                      JNZ LAB_00409d04
00409ce2  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409ce6  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409cec  7516                      JNZ LAB_00409d04
00409cee  8b4c2428                  MOV ECX,dword ptr [ESP + local_38]
00409cf2  81c138ffffff              ADD ECX,0xffffff38
00409cf8  3bd1                      CMP EDX,ECX
00409cfa  7d08                      JGE LAB_00409d04
00409cfc  c744241801000000          MOV dword ptr [ESP + local_48],0x1
LAB_00409d04:
00409d04  8d4d02                    LEA ECX,[EBP + 0x2]
00409d07  3bcf                      CMP ECX,EDI
00409d09  7445                      JZ LAB_00409d50
00409d0b  807c2e0600                CMP byte ptr [ESI + EBP*0x1 + 0x6],0x0
00409d10  743e                      JZ LAB_00409d50
00409d12  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00409d15  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409d1b  85d2                      TEST EDX,EDX
00409d1d  7e31                      JLE LAB_00409d50
00409d1f  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409d25  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409d2c  7522                      JNZ LAB_00409d50
00409d2e  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409d32  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409d38  7516                      JNZ LAB_00409d50
00409d3a  8b4c2428                  MOV ECX,dword ptr [ESP + local_38]
00409d3e  81c138ffffff              ADD ECX,0xffffff38
00409d44  3bd1                      CMP EDX,ECX
00409d46  7d08                      JGE LAB_00409d50
00409d48  c744241801000000          MOV dword ptr [ESP + local_48],0x1
LAB_00409d50:
00409d50  8d5503                    LEA EDX,[EBP + 0x3]
00409d53  3bd7                      CMP EDX,EDI
00409d55  7445                      JZ LAB_00409d9c
00409d57  807c2e0700                CMP byte ptr [ESI + EBP*0x1 + 0x7],0x0
00409d5c  743e                      JZ LAB_00409d9c
00409d5e  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00409d61  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409d67  85d2                      TEST EDX,EDX
00409d69  7e31                      JLE LAB_00409d9c
00409d6b  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409d71  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409d78  7522                      JNZ LAB_00409d9c
00409d7a  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409d7e  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409d84  7516                      JNZ LAB_00409d9c
00409d86  8b4c2428                  MOV ECX,dword ptr [ESP + local_38]
00409d8a  81c138ffffff              ADD ECX,0xffffff38
00409d90  3bd1                      CMP EDX,ECX
00409d92  7d08                      JGE LAB_00409d9c
00409d94  c744241801000000          MOV dword ptr [ESP + local_48],0x1
LAB_00409d9c:
00409d9c  8d5504                    LEA EDX,[EBP + 0x4]
00409d9f  3bd7                      CMP EDX,EDI
00409da1  7445                      JZ LAB_00409de8
00409da3  807c2e0800                CMP byte ptr [ESI + EBP*0x1 + 0x8],0x0
00409da8  743e                      JZ LAB_00409de8
00409daa  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00409dad  8b91fc020000              MOV EDX,dword ptr [ECX + 0x2fc]
00409db3  85d2                      TEST EDX,EDX
00409db5  7e31                      JLE LAB_00409de8
00409db7  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
00409dbd  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00409dc4  7522                      JNZ LAB_00409de8
00409dc6  8b5c2414                  MOV EBX,dword ptr [ESP + local_4c]
00409dca  399964030000              CMP dword ptr [ECX + 0x364],EBX
00409dd0  7516                      JNZ LAB_00409de8
00409dd2  8b4c2428                  MOV ECX,dword ptr [ESP + local_38]
00409dd6  81c138ffffff              ADD ECX,0xffffff38
00409ddc  3bd1                      CMP EDX,ECX
00409dde  7d08                      JGE LAB_00409de8
00409de0  c744241801000000          MOV dword ptr [ESP + local_48],0x1
LAB_00409de8:
00409de8  83c505                    ADD EBP,0x5
00409deb  83c014                    ADD EAX,0x14
00409dee  81fd90010000              CMP EBP,0x190
00409df4  0f8c76feffff              JL LAB_00409c70
00409dfa  837c246801                CMP dword ptr [ESP + Stack[0x8]],0x1
00409dff  0f8591010000              JNZ LAB_00409f96
00409e05  83cdff                    OR EBP,0xffffffff
00409e08  33db                      XOR EBX,EBX
00409e0a  8d8698010000              LEA EAX,[ESI + 0x198]
LAB_00409e10:
00409e10  3bdf                      CMP EBX,EDI
00409e12  7433                      JZ LAB_00409e47
00409e14  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
00409e19  742c                      JZ LAB_00409e47
00409e1b  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]
00409e1e  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00409e25  7e20                      JLE LAB_00409e47
00409e27  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
00409e2d  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00409e34  7511                      JNZ LAB_00409e47
00409e36  396a10                    CMP dword ptr [EDX + 0x10],EBP
00409e39  7e0c                      JLE LAB_00409e47
00409e3b  8bca                      MOV ECX,EDX
00409e3d  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00409e40  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00409e43  89542428                  MOV dword ptr [ESP + local_38],EDX
LAB_00409e47:
00409e47  8d4b01                    LEA ECX,[EBX + 0x1]
00409e4a  3bcf                      CMP ECX,EDI
00409e4c  7432                      JZ LAB_00409e80
00409e4e  807c330500                CMP byte ptr [EBX + ESI*0x1 + 0x5],0x0
00409e53  742b                      JZ LAB_00409e80
00409e55  8b10                      MOV EDX,dword ptr [EAX]
00409e57  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00409e5e  7e20                      JLE LAB_00409e80
00409e60  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
00409e66  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00409e6d  7511                      JNZ LAB_00409e80
00409e6f  396a10                    CMP dword ptr [EDX + 0x10],EBP
00409e72  7e0c                      JLE LAB_00409e80
00409e74  8bca                      MOV ECX,EDX
00409e76  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00409e79  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00409e7c  89542428                  MOV dword ptr [ESP + local_38],EDX
LAB_00409e80:
00409e80  8d4b02                    LEA ECX,[EBX + 0x2]
00409e83  3bcf                      CMP ECX,EDI
00409e85  7433                      JZ LAB_00409eba
00409e87  807c330600                CMP byte ptr [EBX + ESI*0x1 + 0x6],0x0
00409e8c  742c                      JZ LAB_00409eba
00409e8e  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
00409e91  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00409e98  7e20                      JLE LAB_00409eba
00409e9a  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
00409ea0  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00409ea7  7511                      JNZ LAB_00409eba
00409ea9  396a10                    CMP dword ptr [EDX + 0x10],EBP
00409eac  7e0c                      JLE LAB_00409eba
00409eae  8bca                      MOV ECX,EDX
00409eb0  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00409eb3  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00409eb6  89542428                  MOV dword ptr [ESP + local_38],EDX
LAB_00409eba:
00409eba  8d4b03                    LEA ECX,[EBX + 0x3]
00409ebd  3bcf                      CMP ECX,EDI
00409ebf  7433                      JZ LAB_00409ef4
00409ec1  807c330700                CMP byte ptr [EBX + ESI*0x1 + 0x7],0x0
00409ec6  742c                      JZ LAB_00409ef4
00409ec8  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
00409ecb  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00409ed2  7e20                      JLE LAB_00409ef4
00409ed4  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
00409eda  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00409ee1  7511                      JNZ LAB_00409ef4
00409ee3  396a10                    CMP dword ptr [EDX + 0x10],EBP
00409ee6  7e0c                      JLE LAB_00409ef4
00409ee8  8bca                      MOV ECX,EDX
00409eea  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00409eed  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00409ef0  89542428                  MOV dword ptr [ESP + local_38],EDX
LAB_00409ef4:
00409ef4  8d4b04                    LEA ECX,[EBX + 0x4]
00409ef7  3bcf                      CMP ECX,EDI
00409ef9  7433                      JZ LAB_00409f2e
00409efb  807c330800                CMP byte ptr [EBX + ESI*0x1 + 0x8],0x0
00409f00  742c                      JZ LAB_00409f2e
00409f02  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
00409f05  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00409f0c  7e20                      JLE LAB_00409f2e
00409f0e  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
00409f14  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00409f1b  7511                      JNZ LAB_00409f2e
00409f1d  396a10                    CMP dword ptr [EDX + 0x10],EBP
00409f20  7e0c                      JLE LAB_00409f2e
00409f22  8bca                      MOV ECX,EDX
00409f24  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
00409f27  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00409f2a  89542428                  MOV dword ptr [ESP + local_38],EDX
LAB_00409f2e:
00409f2e  83c305                    ADD EBX,0x5
00409f31  83c014                    ADD EAX,0x14
00409f34  83fb0a                    CMP EBX,0xa
00409f37  0f8cd3feffff              JL LAB_00409e10
00409f3d  83fdff                    CMP EBP,-0x1
00409f40  7e54                      JLE LAB_00409f96
00409f42  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409f49  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00409f4c  3bcd                      CMP ECX,EBP
00409f4e  7e2a                      JLE LAB_00409f7a
00409f50  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
00409f53  2b442428                  SUB EAX,dword ptr [ESP + local_38]
00409f57  50                        PUSH EAX
00409f58  e88395ffff                CALL FUN_004034e0  ; FUN_004034e0
00409f5d  99                        CDQ
00409f5e  2bc2                      SUB EAX,EDX
00409f60  d1f8                      SAR EAX,0x1
00409f62  2bc5                      SUB EAX,EBP
00409f64  03c1                      ADD EAX,ECX
00409f66  83c404                    ADD ESP,0x4
00409f69  3dc8000000                CMP EAX,0xc8
00409f6e  7e0a                      JLE LAB_00409f7a
00409f70  c70508f6440001000000      MOV dword ptr [DAT_0044f608],0x1  ; DAT_0044f608
LAB_00409f7a:
00409f7a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00409f81  81c590010000              ADD EBP,0x190
00409f87  396910                    CMP dword ptr [ECX + 0x10],EBP
00409f8a  7e0a                      JLE LAB_00409f96
00409f8c  c70508f6440002000000      MOV dword ptr [DAT_0044f608],0x2  ; DAT_0044f608
LAB_00409f96:
00409f96  837c241000                CMP dword ptr [ESP + local_50],0x0
00409f9b  7508                      JNZ LAB_00409fa5
00409f9d  c744241c00000000          MOV dword ptr [ESP + local_44],0x0
LAB_00409fa5:
00409fa5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00409fac  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
00409fb3  b901000000                MOV ECX,0x1
00409fb8  7e08                      JLE LAB_00409fc2
00409fba  894c2418                  MOV dword ptr [ESP + local_48],ECX
00409fbe  894c242c                  MOV dword ptr [ESP + local_34],ECX
LAB_00409fc2:
00409fc2  81b808030000fa000000      CMP dword ptr [EAX + 0x308],0xfa
00409fcc  7e04                      JLE LAB_00409fd2
00409fce  894c242c                  MOV dword ptr [ESP + local_34],ECX
LAB_00409fd2:
00409fd2  8b6c2468                  MOV EBP,dword ptr [ESP + Stack[0x8]]
00409fd6  3be9                      CMP EBP,ECX
00409fd8  750c                      JNZ LAB_00409fe6
00409fda  398864030000              CMP dword ptr [EAX + 0x364],ECX
00409fe0  7504                      JNZ LAB_00409fe6
00409fe2  894c242c                  MOV dword ptr [ESP + local_34],ECX
LAB_00409fe6:
00409fe6  83ff14                    CMP EDI,0x14
00409fe9  7c09                      JL LAB_00409ff4
00409feb  83fd04                    CMP EBP,0x4
00409fee  7504                      JNZ LAB_00409ff4
00409ff0  894c242c                  MOV dword ptr [ESP + local_34],ECX
LAB_00409ff4:
00409ff4  d9ee                      FLDZ
00409ff6  8d8694010000              LEA EAX,[ESI + 0x194]
00409ffc  33db                      XOR EBX,EBX
00409ffe  89442430                  MOV dword ptr [ESP + local_30],EAX
LAB_0040a002:
0040a002  3bdf                      CMP EBX,EDI
0040a004  0f8428010000              JZ LAB_0040a132
0040a00a  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
0040a00f  0f841d010000              JZ LAB_0040a132
0040a015  8b442430                  MOV EAX,dword ptr [ESP + local_30]
0040a019  8b10                      MOV EDX,dword ptr [EAX]
0040a01b  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
0040a021  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0040a028  7457                      JZ LAB_0040a081
0040a02a  8bc2                      MOV EAX,EDX
0040a02c  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0040a02f  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a035  69c978010000              IMUL ECX,ECX,0x178
0040a03b  81bc01ac070000b80b0000    CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0xbb8
0040a046  0f85e6000000              JNZ LAB_0040a132
0040a04c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a053  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
0040a056  8b6810                    MOV EBP,dword ptr [EAX + 0x10]
0040a059  3bcd                      CMP ECX,EBP
0040a05b  7e0c                      JLE LAB_0040a069
0040a05d  dc5240                    FCOM double ptr [EDX + 0x40]
0040a060  dfe0                      FNSTSW AX
0040a062  f6c441                    TEST AH,0x41
0040a065  7416                      JZ LAB_0040a07d
0040a067  3bcd                      CMP ECX,EBP
LAB_0040a069:
0040a069  0f8dbf000000              JGE LAB_0040a12e
0040a06f  dc5240                    FCOM double ptr [EDX + 0x40]
0040a072  dfe0                      FNSTSW AX
0040a074  f6c405                    TEST AH,0x5
0040a077  0f8ab1000000              JP LAB_0040a12e
LAB_0040a07d:
0040a07d  8b6c2468                  MOV EBP,dword ptr [ESP + Stack[0x8]]
LAB_0040a081:
0040a081  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a088  8b8264030000              MOV EAX,dword ptr [EDX + 0x364]
0040a08e  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0040a094  3bc1                      CMP EAX,ECX
0040a096  740a                      JZ LAB_0040a0a2
0040a098  83fd01                    CMP EBP,0x1
0040a09b  751b                      JNZ LAB_0040a0b8
0040a09d  83f905                    CMP ECX,0x5
0040a0a0  7416                      JZ LAB_0040a0b8
LAB_0040a0a2:
0040a0a2  83f805                    CMP EAX,0x5
0040a0a5  0f8587000000              JNZ LAB_0040a132
0040a0ab  83fd01                    CMP EBP,0x1
0040a0ae  0f857e000000              JNZ LAB_0040a132
0040a0b4  3bc1                      CMP EAX,ECX
0040a0b6  747a                      JZ LAB_0040a132
LAB_0040a0b8:
0040a0b8  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0040a0bf  7e71                      JLE LAB_0040a132
0040a0c1  8b442430                  MOV EAX,dword ptr [ESP + local_30]
0040a0c5  8b00                      MOV EAX,dword ptr [EAX]
0040a0c7  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0040a0ca  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a0d0  69c978010000              IMUL ECX,ECX,0x178
0040a0d6  83bc01ac0700000e          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0xe
0040a0de  7452                      JZ LAB_0040a132
0040a0e0  8b4a08                    MOV ECX,dword ptr [EDX + 0x8]
0040a0e3  51                        PUSH ECX
0040a0e4  e8f793ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a0e9  83c404                    ADD ESP,0x4
0040a0ec  83f802                    CMP EAX,0x2
0040a0ef  7f41                      JG LAB_0040a132
0040a0f1  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
0040a0f4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a0fb  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
0040a0fe  50                        PUSH EAX
0040a0ff  e8dc93ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a104  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040a107  8bc8                      MOV ECX,EAX
0040a109  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a110  2b5010                    SUB EDX,dword ptr [EAX + 0x10]
0040a113  52                        PUSH EDX
0040a114  e8c793ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a119  03c8                      ADD ECX,EAX
0040a11b  83c408                    ADD ESP,0x8
0040a11e  3b4c2438                  CMP ECX,dword ptr [ESP + local_28]
0040a122  7d0e                      JGE LAB_0040a132
0040a124  895c2464                  MOV dword ptr [ESP + Stack[0x4]],EBX
0040a128  894c2438                  MOV dword ptr [ESP + local_28],ECX
0040a12c  eb04                      JMP LAB_0040a132
LAB_0040a12e:
0040a12e  8b6c2468                  MOV EBP,dword ptr [ESP + Stack[0x8]]
LAB_0040a132:
0040a132  8344243004                ADD dword ptr [ESP + local_30],0x4
0040a137  83c301                    ADD EBX,0x1
0040a13a  81fb90010000              CMP EBX,0x190
0040a140  0f8cbcfeffff              JL LAB_0040a002
0040a146  8b6c2464                  MOV EBP,dword ptr [ESP + Stack[0x4]]
0040a14a  ddd8                      FSTP ST0
0040a14c  33c9                      XOR ECX,ECX
0040a14e  3be9                      CMP EBP,ECX
0040a150  895c244c                  MOV dword ptr [ESP + local_14],EBX
0040a154  7c2a                      JL LAB_0040a180
0040a156  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040a15d  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
0040a160  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a167  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040a16a  50                        PUSH EAX
0040a16b  e87093ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a170  83c404                    ADD ESP,0x4
0040a173  83f80f                    CMP EAX,0xf
0040a176  7d08                      JGE LAB_0040a180
0040a178  c744243401000000          MOV dword ptr [ESP + local_2c],0x1
LAB_0040a180:
0040a180  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a187  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0040a18a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a190  69d278010000              IMUL EDX,EDX,0x178
0040a196  83bc02ac07000009          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x9
0040a19e  0f84fa000000              JZ LAB_0040a29e
0040a1a4  8d8694010000              LEA EAX,[ESI + 0x194]
0040a1aa  33ed                      XOR EBP,EBP
0040a1ac  89442440                  MOV dword ptr [ESP + local_20],EAX
LAB_0040a1b0:
0040a1b0  3bef                      CMP EBP,EDI
0040a1b2  0f84c2000000              JZ LAB_0040a27a
0040a1b8  807c2e0400                CMP byte ptr [ESI + EBP*0x1 + 0x4],0x0
0040a1bd  0f84b7000000              JZ LAB_0040a27a
0040a1c3  8b08                      MOV ECX,dword ptr [EAX]
0040a1c5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a1cc  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0040a1d2  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
0040a1d8  3bc2                      CMP EAX,EDX
0040a1da  740c                      JZ LAB_0040a1e8
0040a1dc  837c246801                CMP dword ptr [ESP + Stack[0x8]],0x1
0040a1e1  751d                      JNZ LAB_0040a200
0040a1e3  83fa05                    CMP EDX,0x5
0040a1e6  7418                      JZ LAB_0040a200
LAB_0040a1e8:
0040a1e8  83f805                    CMP EAX,0x5
0040a1eb  0f8589000000              JNZ LAB_0040a27a
0040a1f1  837c246801                CMP dword ptr [ESP + Stack[0x8]],0x1
0040a1f6  0f857e000000              JNZ LAB_0040a27a
0040a1fc  3bc2                      CMP EAX,EDX
0040a1fe  747a                      JZ LAB_0040a27a
LAB_0040a200:
0040a200  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0040a207  7e71                      JLE LAB_0040a27a
0040a209  8b442440                  MOV EAX,dword ptr [ESP + local_20]
0040a20d  8b00                      MOV EAX,dword ptr [EAX]
0040a20f  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0040a212  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a218  69d278010000              IMUL EDX,EDX,0x178
0040a21e  83bc02ac0700000e          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0xe
0040a226  7411                      JZ LAB_0040a239
0040a228  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0040a22b  52                        PUSH EDX
0040a22c  e8af92ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a231  83c404                    ADD ESP,0x4
0040a234  83f802                    CMP EAX,0x2
0040a237  7e41                      JLE LAB_0040a27a
LAB_0040a239:
0040a239  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040a23c  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a243  2b4318                    SUB EAX,dword ptr [EBX + 0x18]
0040a246  50                        PUSH EAX
0040a247  e89492ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a24c  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040a24f  2b4b10                    SUB ECX,dword ptr [EBX + 0x10]
0040a252  8bd0                      MOV EDX,EAX
0040a254  51                        PUSH ECX
0040a255  e88692ffff                CALL FUN_004034e0  ; FUN_004034e0
0040a25a  8d0c10                    LEA ECX,[EAX + EDX*0x1]
0040a25d  83c408                    ADD ESP,0x8
0040a260  3b4c2448                  CMP ECX,dword ptr [ESP + local_18]
0040a264  7d14                      JGE LAB_0040a27a
0040a266  83fa28                    CMP EDX,0x28
0040a269  7d0f                      JGE LAB_0040a27a
0040a26b  3dfa000000                CMP EAX,0xfa
0040a270  7d08                      JGE LAB_0040a27a
0040a272  896c2464                  MOV dword ptr [ESP + Stack[0x4]],EBP
0040a276  894c2448                  MOV dword ptr [ESP + local_18],ECX
LAB_0040a27a:
0040a27a  8b442440                  MOV EAX,dword ptr [ESP + local_20]
0040a27e  83c501                    ADD EBP,0x1
0040a281  83c004                    ADD EAX,0x4
0040a284  81fd90010000              CMP EBP,0x190
0040a28a  89442440                  MOV dword ptr [ESP + local_20],EAX
0040a28e  0f8c1cffffff              JL LAB_0040a1b0
0040a294  896c244c                  MOV dword ptr [ESP + local_14],EBP
0040a298  8b6c2464                  MOV EBP,dword ptr [ESP + Stack[0x4]]
0040a29c  33c9                      XOR ECX,ECX
LAB_0040a29e:
0040a29e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a2a5  8b8260030000              MOV EAX,dword ptr [EDX + 0x360]
0040a2ab  83f8ff                    CMP EAX,-0x1
0040a2ae  7e6f                      JLE LAB_0040a31f
0040a2b0  3d90010000                CMP EAX,0x190
0040a2b5  7d68                      JGE LAB_0040a31f
0040a2b7  807c300401                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x1
0040a2bc  754c                      JNZ LAB_0040a30a
0040a2be  8b948694010000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x194]
0040a2c5  398afc020000              CMP dword ptr [EDX + 0x2fc],ECX
0040a2cb  7e3d                      JLE LAB_0040a30a
0040a2cd  6a1e                      PUSH 0x1e
0040a2cf  6a13                      PUSH 0x13
0040a2d1  e89ace0000                CALL FUN_00417170  ; FUN_00417170
0040a2d6  83c408                    ADD ESP,0x8
0040a2d9  85c0                      TEST EAX,EAX
0040a2db  7e2d                      JLE LAB_0040a30a
0040a2dd  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a2e4  8b8060030000              MOV EAX,dword ptr [EAX + 0x360]
0040a2ea  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0040a2f1  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0040a2f7  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0040a2fe  750a                      JNZ LAB_0040a30a
0040a300  89442464                  MOV dword ptr [ESP + Stack[0x4]],EAX
0040a304  8be8                      MOV EBP,EAX
0040a306  33c9                      XOR ECX,ECX
0040a308  eb1b                      JMP LAB_0040a325
LAB_0040a30a:
0040a30a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a311  8b6c2464                  MOV EBP,dword ptr [ESP + Stack[0x4]]
0040a315  89a860030000              MOV dword ptr [EAX + 0x360],EBP
0040a31b  33c9                      XOR ECX,ECX
0040a31d  eb06                      JMP LAB_0040a325
LAB_0040a31f:
0040a31f  89aa60030000              MOV dword ptr [EDX + 0x360],EBP
LAB_0040a325:
0040a325  3be9                      CMP EBP,ECX
0040a327  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a32e  0fb690cd000000            MOVZX EDX,byte ptr [EAX + 0xcd]
0040a335  8890c6000000              MOV byte ptr [EAX + 0xc6],DL
0040a33b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a342  0fb690ce000000            MOVZX EDX,byte ptr [EAX + 0xce]
0040a349  8890c7000000              MOV byte ptr [EAX + 0xc7],DL
0040a34f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a356  0fb690cf000000            MOVZX EDX,byte ptr [EAX + 0xcf]
0040a35d  8890c8000000              MOV byte ptr [EAX + 0xc8],DL
0040a363  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a36a  0fb690d0000000            MOVZX EDX,byte ptr [EAX + 0xd0]
0040a371  8890c9000000              MOV byte ptr [EAX + 0xc9],DL
0040a377  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a37e  0fb690d1000000            MOVZX EDX,byte ptr [EAX + 0xd1]
0040a385  8890ca000000              MOV byte ptr [EAX + 0xca],DL
0040a38b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a392  0fb690d2000000            MOVZX EDX,byte ptr [EAX + 0xd2]
0040a399  8890cb000000              MOV byte ptr [EAX + 0xcb],DL
0040a39f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a3a6  0fb690d3000000            MOVZX EDX,byte ptr [EAX + 0xd3]
0040a3ad  8890cc000000              MOV byte ptr [EAX + 0xcc],DL
0040a3b3  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a3ba  c680d300000000            MOV byte ptr [EAX + 0xd3],0x0
0040a3c1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a3c8  c682d200000000            MOV byte ptr [EDX + 0xd2],0x0
0040a3cf  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a3d6  c680d100000000            MOV byte ptr [EAX + 0xd1],0x0
0040a3dd  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a3e4  c682ce00000000            MOV byte ptr [EDX + 0xce],0x0
0040a3eb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a3f2  c680cd00000000            MOV byte ptr [EAX + 0xcd],0x0
0040a3f9  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a400  c682cf00000000            MOV byte ptr [EDX + 0xcf],0x0
0040a407  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a40e  896c2458                  MOV dword ptr [ESP + local_8],EBP
0040a412  c680d000000000            MOV byte ptr [EAX + 0xd0],0x0
0040a419  894c2440                  MOV dword ptr [ESP + local_20],ECX
0040a41d  894c2414                  MOV dword ptr [ESP + local_4c],ECX
0040a421  894c2420                  MOV dword ptr [ESP + local_40],ECX
0040a425  894c243c                  MOV dword ptr [ESP + local_24],ECX
0040a429  894c2430                  MOV dword ptr [ESP + local_30],ECX
0040a42d  894c2448                  MOV dword ptr [ESP + local_18],ECX
0040a431  894c2444                  MOV dword ptr [ESP + local_1c],ECX
0040a435  0f8c7a130000              JL LAB_0040b7b5
0040a43b  8d8ee4010000              LEA ECX,[ESI + 0x1e4]
0040a441  c744242814000000          MOV dword ptr [ESP + local_38],0x14
0040a449  894c2424                  MOV dword ptr [ESP + local_3c],ECX
0040a44d  8d4900                    LEA ECX,[ECX]
LAB_0040a450:
0040a450  8b542428                  MOV EDX,dword ptr [ESP + local_38]
0040a454  807c160400                CMP byte ptr [ESI + EDX*0x1 + 0x4],0x0
0040a459  0f8496040000              JZ LAB_0040a8f5
0040a45f  8b442424                  MOV EAX,dword ptr [ESP + local_3c]
0040a463  8b08                      MOV ECX,dword ptr [EAX]
0040a465  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0040a46b  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0040a471  3dc8000000                CMP EAX,0xc8
0040a476  89442410                  MOV dword ptr [ESP + local_50],EAX
0040a47a  0f8561010000              JNZ LAB_0040a5e1
0040a480  8b5170                    MOV EDX,dword ptr [ECX + 0x70]
0040a483  b867666666                MOV EAX,0x66666667
0040a488  f7ea                      IMUL EDX
0040a48a  c1fa02                    SAR EDX,0x2
0040a48d  8bc2                      MOV EAX,EDX
0040a48f  c1e81f                    SHR EAX,0x1f
0040a492  03c2                      ADD EAX,EDX
0040a494  83f806                    CMP EAX,0x6
0040a497  7519                      JNZ LAB_0040a4b2
0040a499  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040a4a0  8b9164030000              MOV EDX,dword ptr [ECX + 0x364]
0040a4a6  3b9564030000              CMP EDX,dword ptr [EBP + 0x364]
0040a4ac  0f85ae000000              JNZ LAB_0040a560
LAB_0040a4b2:
0040a4b2  83f805                    CMP EAX,0x5
0040a4b5  0f8526010000              JNZ LAB_0040a5e1
0040a4bb  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040a4c2  8b8568030000              MOV EAX,dword ptr [EBP + 0x368]
0040a4c8  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0040a4ce  83f802                    CMP EAX,0x2
0040a4d1  7409                      JZ LAB_0040a4dc
0040a4d3  83f822                    CMP EAX,0x22
0040a4d6  0f8505010000              JNZ LAB_0040a5e1
LAB_0040a4dc:
0040a4dc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a4e3  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
0040a4e9  83ea46                    SUB EDX,0x46
0040a4ec  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
0040a4f2  7d18                      JGE LAB_0040a50c
0040a4f4  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
0040a4fa  81eac8000000              SUB EDX,0xc8
0040a500  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
0040a506  0f8cd5000000              JL LAB_0040a5e1
LAB_0040a50c:
0040a50c  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a513  8b8304030000              MOV EAX,dword ptr [EBX + 0x304]
0040a519  8d1440                    LEA EDX,[EAX + EAX*0x2]
0040a51c  b867666666                MOV EAX,0x66666667
0040a521  f7ea                      IMUL EDX
0040a523  d1fa                      SAR EDX,0x1
0040a525  8bc2                      MOV EAX,EDX
0040a527  c1e81f                    SHR EAX,0x1f
0040a52a  03c2                      ADD EAX,EDX
0040a52c  3983fc020000              CMP dword ptr [EBX + 0x2fc],EAX
0040a532  7d1a                      JGE LAB_0040a54e
0040a534  8bc3                      MOV EAX,EBX
0040a536  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
0040a53c  81eac8000000              SUB EDX,0xc8
0040a542  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
0040a548  0f8d93000000              JGE LAB_0040a5e1
LAB_0040a54e:
0040a54e  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0040a554  3b8564030000              CMP EAX,dword ptr [EBP + 0x364]
0040a55a  0f8581000000              JNZ LAB_0040a5e1
LAB_0040a560:
0040a560  8b5918                    MOV EBX,dword ptr [ECX + 0x18]
0040a563  8b4518                    MOV EAX,dword ptr [EBP + 0x18]
0040a566  8bd3                      MOV EDX,EBX
0040a568  2bd0                      SUB EDX,EAX
0040a56a  52                        PUSH EDX
0040a56b  c744244c01000000          MOV dword ptr [ESP + local_18],0x1
0040a573  89442458                  MOV dword ptr [ESP + local_c],EAX
0040a577  e8648fffff                CALL FUN_004034e0  ; FUN_004034e0
0040a57c  8bd0                      MOV EDX,EAX
0040a57e  83c404                    ADD ESP,0x4
0040a581  83fa19                    CMP EDX,0x19
0040a584  7d5b                      JGE LAB_0040a5e1
0040a586  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040a589  8b6d10                    MOV EBP,dword ptr [EBP + 0x10]
0040a58c  2bc5                      SUB EAX,EBP
0040a58e  50                        PUSH EAX
0040a58f  e84c8fffff                CALL FUN_004034e0  ; FUN_004034e0
0040a594  83c404                    ADD ESP,0x4
0040a597  3d96000000                CMP EAX,0x96
0040a59c  7d43                      JGE LAB_0040a5e1
0040a59e  83fa14                    CMP EDX,0x14
0040a5a1  c744243001000000          MOV dword ptr [ESP + local_30],0x1
0040a5a9  7d36                      JGE LAB_0040a5e1
0040a5ab  3db4000000                CMP EAX,0xb4
0040a5b0  7d18                      JGE LAB_0040a5ca
0040a5b2  3b5c2454                  CMP EBX,dword ptr [ESP + local_c]
0040a5b6  7e0a                      JLE LAB_0040a5c2
0040a5b8  c744243c01000000          MOV dword ptr [ESP + local_24],0x1
0040a5c0  eb08                      JMP LAB_0040a5ca
LAB_0040a5c2:
0040a5c2  c744244001000000          MOV dword ptr [ESP + local_20],0x1
LAB_0040a5ca:
0040a5ca  396910                    CMP dword ptr [ECX + 0x10],EBP
0040a5cd  7e0a                      JLE LAB_0040a5d9
0040a5cf  c744242001000000          MOV dword ptr [ESP + local_40],0x1
0040a5d7  eb08                      JMP LAB_0040a5e1
LAB_0040a5d9:
0040a5d9  c744241401000000          MOV dword ptr [ESP + local_4c],0x1
LAB_0040a5e1:
0040a5e1  8b542410                  MOV EDX,dword ptr [ESP + local_50]
0040a5e5  81fad3000000              CMP EDX,0xd3
0040a5eb  751f                      JNZ LAB_0040a60c
0040a5ed  8b442424                  MOV EAX,dword ptr [ESP + local_3c]
0040a5f1  8b00                      MOV EAX,dword ptr [EAX]
0040a5f3  8b5870                    MOV EBX,dword ptr [EAX + 0x70]
0040a5f6  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a5fc  69db78010000              IMUL EBX,EBX,0x178
0040a602  83bc03ac07000012          CMP dword ptr [EBX + EAX*0x1 + 0x7ac],0x12
0040a60a  7425                      JZ LAB_0040a631
LAB_0040a60c:
0040a60c  81fad4000000              CMP EDX,0xd4
0040a612  0f8598000000              JNZ LAB_0040a6b0
0040a618  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
0040a61b  3d96000000                CMP EAX,0x96
0040a620  0f8c8a000000              JL LAB_0040a6b0
0040a626  3daa000000                CMP EAX,0xaa
0040a62b  0f8f7f000000              JG LAB_0040a6b0
LAB_0040a631:
0040a631  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
0040a634  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a63b  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040a63e  8beb                      MOV EBP,EBX
0040a640  2be8                      SUB EBP,EAX
0040a642  55                        PUSH EBP
0040a643  e8988effff                CALL FUN_004034e0  ; FUN_004034e0
0040a648  83c404                    ADD ESP,0x4
0040a64b  83f850                    CMP EAX,0x50
0040a64e  7d29                      JGE LAB_0040a679
0040a650  8b6a18                    MOV EBP,dword ptr [EDX + 0x18]
0040a653  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040a656  83c514                    ADD EBP,0x14
0040a659  3bc5                      CMP EAX,EBP
0040a65b  7e0a                      JLE LAB_0040a667
0040a65d  c744243c01000000          MOV dword ptr [ESP + local_24],0x1
0040a665  eb12                      JMP LAB_0040a679
LAB_0040a667:
0040a667  8b6a18                    MOV EBP,dword ptr [EDX + 0x18]
0040a66a  83c5ec                    ADD EBP,-0x14
0040a66d  3bc5                      CMP EAX,EBP
0040a66f  7d08                      JGE LAB_0040a679
0040a671  c744244001000000          MOV dword ptr [ESP + local_20],0x1
LAB_0040a679:
0040a679  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040a67c  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040a67f  50                        PUSH EAX
0040a680  e85b8effff                CALL FUN_004034e0  ; FUN_004034e0
0040a685  83c404                    ADD ESP,0x4
0040a688  83f814                    CMP EAX,0x14
0040a68b  7d23                      JGE LAB_0040a6b0
0040a68d  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040a690  8d5064                    LEA EDX,[EAX + 0x64]
0040a693  3bda                      CMP EBX,EDX
0040a695  7e0a                      JLE LAB_0040a6a1
0040a697  c744242001000000          MOV dword ptr [ESP + local_40],0x1
0040a69f  eb0f                      JMP LAB_0040a6b0
LAB_0040a6a1:
0040a6a1  83c09c                    ADD EAX,-0x64
0040a6a4  3bd8                      CMP EBX,EAX
0040a6a6  7d08                      JGE LAB_0040a6b0
0040a6a8  c744241401000000          MOV dword ptr [ESP + local_4c],0x1
LAB_0040a6b0:
0040a6b0  8b442444                  MOV EAX,dword ptr [ESP + local_1c]
0040a6b4  85c0                      TEST EAX,EAX
0040a6b6  0f850f010000              JNZ LAB_0040a7cb
0040a6bc  39442434                  CMP dword ptr [ESP + local_2c],EAX
0040a6c0  0f850e010000              JNZ LAB_0040a7d4
0040a6c6  39442448                  CMP dword ptr [ESP + local_18],EAX
0040a6ca  0f8504010000              JNZ LAB_0040a7d4
0040a6d0  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040a6d7  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040a6da  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
0040a6dd  50                        PUSH EAX
0040a6de  e8fd8dffff                CALL FUN_004034e0  ; FUN_004034e0
0040a6e3  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040a6e6  2b5510                    SUB EDX,dword ptr [EBP + 0x10]
0040a6e9  8bd8                      MOV EBX,EAX
0040a6eb  52                        PUSH EDX
0040a6ec  e8ef8dffff                CALL FUN_004034e0  ; FUN_004034e0
0040a6f1  83c408                    ADD ESP,0x8
0040a6f4  03d8                      ADD EBX,EAX
0040a6f6  83bd9800000000            CMP dword ptr [EBP + 0x98],0x0
0040a6fd  0f85d1000000              JNZ LAB_0040a7d4
0040a703  8b442438                  MOV EAX,dword ptr [ESP + local_28]
0040a707  8d1400                    LEA EDX,[EAX + EAX*0x1]
0040a70a  3bda                      CMP EBX,EDX
0040a70c  0f8dc2000000              JGE LAB_0040a7d4
0040a712  3b5c2450                  CMP EBX,dword ptr [ESP + local_10]
0040a716  0f8db8000000              JGE LAB_0040a7d4
0040a71c  b81f85eb51                MOV EAX,0x51eb851f
0040a721  f76c2410                  IMUL dword ptr [ESP + local_50]
0040a725  c1fa05                    SAR EDX,0x5
0040a728  8bc2                      MOV EAX,EDX
0040a72a  c1e81f                    SHR EAX,0x1f
0040a72d  03c2                      ADD EAX,EDX
0040a72f  83f801                    CMP EAX,0x1
0040a732  740e                      JZ LAB_0040a742
0040a734  817c2410d5000000          CMP dword ptr [ESP + local_50],0xd5
0040a73c  0f8592000000              JNZ LAB_0040a7d4
LAB_0040a742:
0040a742  83b99800000000            CMP dword ptr [ECX + 0x98],0x0
0040a749  0f8585000000              JNZ LAB_0040a7d4
0040a74f  8b542424                  MOV EDX,dword ptr [ESP + local_3c]
0040a753  8b02                      MOV EAX,dword ptr [EDX]
0040a755  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0040a758  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a75e  69d278010000              IMUL EDX,EDX,0x178
0040a764  81bc02ac070000ec030000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x3ec
0040a76f  7422                      JZ LAB_0040a793
0040a771  8b542424                  MOV EDX,dword ptr [ESP + local_3c]
0040a775  8b02                      MOV EAX,dword ptr [EDX]
0040a777  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0040a77a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a780  69d278010000              IMUL EDX,EDX,0x178
0040a786  81bc02ac070000d4070000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x7d4
0040a791  7541                      JNZ LAB_0040a7d4
LAB_0040a793:
0040a793  837c241800                CMP dword ptr [ESP + local_48],0x0
0040a798  8b442410                  MOV EAX,dword ptr [ESP + local_50]
0040a79c  7405                      JZ LAB_0040a7a3
0040a79e  83f87a                    CMP EAX,0x7a
0040a7a1  7431                      JZ LAB_0040a7d4
LAB_0040a7a3:
0040a7a3  837c242c00                CMP dword ptr [ESP + local_34],0x0
0040a7a8  7405                      JZ LAB_0040a7af
0040a7aa  83f87b                    CMP EAX,0x7b
0040a7ad  7425                      JZ LAB_0040a7d4
LAB_0040a7af:
0040a7af  83bd0404000001            CMP dword ptr [EBP + 0x404],0x1
0040a7b6  7505                      JNZ LAB_0040a7bd
0040a7b8  83f87a                    CMP EAX,0x7a
0040a7bb  7517                      JNZ LAB_0040a7d4
LAB_0040a7bd:
0040a7bd  8b542428                  MOV EDX,dword ptr [ESP + local_38]
0040a7c1  89542464                  MOV dword ptr [ESP + Stack[0x4]],EDX
0040a7c5  895c2450                  MOV dword ptr [ESP + local_10],EBX
0040a7c9  eb09                      JMP LAB_0040a7d4
LAB_0040a7cb:
0040a7cb  83f801                    CMP EAX,0x1
0040a7ce  0f8f21010000              JG LAB_0040a8f5
LAB_0040a7d4:
0040a7d4  817c2410c8000000          CMP dword ptr [ESP + local_50],0xc8
0040a7dc  0f85c3000000              JNZ LAB_0040a8a5
0040a7e2  8b5170                    MOV EDX,dword ptr [ECX + 0x70]
0040a7e5  b867666666                MOV EAX,0x66666667
0040a7ea  f7ea                      IMUL EDX
0040a7ec  c1fa02                    SAR EDX,0x2
0040a7ef  8bc2                      MOV EAX,EDX
0040a7f1  c1e81f                    SHR EAX,0x1f
0040a7f4  03c2                      ADD EAX,EDX
0040a7f6  83f805                    CMP EAX,0x5
0040a7f9  0f85a6000000              JNZ LAB_0040a8a5
0040a7ff  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040a806  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040a809  2b5510                    SUB EDX,dword ptr [EBP + 0x10]
0040a80c  52                        PUSH EDX
0040a80d  e8ce8cffff                CALL FUN_004034e0  ; FUN_004034e0
0040a812  83c404                    ADD ESP,0x4
0040a815  3d2c010000                CMP EAX,0x12c
0040a81a  0f8d85000000              JGE LAB_0040a8a5
0040a820  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040a823  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
0040a826  50                        PUSH EAX
0040a827  e8b48cffff                CALL FUN_004034e0  ; FUN_004034e0
0040a82c  83c404                    ADD ESP,0x4
0040a82f  83f85a                    CMP EAX,0x5a
0040a832  7d71                      JGE LAB_0040a8a5
0040a834  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0040a83a  3b8d64030000              CMP ECX,dword ptr [EBP + 0x364]
0040a840  7563                      JNZ LAB_0040a8a5
0040a842  8bc5                      MOV EAX,EBP
0040a844  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
0040a84a  83ea46                    SUB EDX,0x46
0040a84d  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
0040a853  7d0c                      JGE LAB_0040a861
0040a855  81bdfc0200008c000000      CMP dword ptr [EBP + 0x2fc],0x8c
0040a85f  7c34                      JL LAB_0040a895
LAB_0040a861:
0040a861  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a868  8b8100030000              MOV EAX,dword ptr [ECX + 0x300]
0040a86e  8d1440                    LEA EDX,[EAX + EAX*0x2]
0040a871  b867666666                MOV EAX,0x66666667
0040a876  f7ea                      IMUL EDX
0040a878  d1fa                      SAR EDX,0x1
0040a87a  8bc2                      MOV EAX,EDX
0040a87c  c1e81f                    SHR EAX,0x1f
0040a87f  03c2                      ADD EAX,EDX
0040a881  3981fc020000              CMP dword ptr [ECX + 0x2fc],EAX
0040a887  7d14                      JGE LAB_0040a89d
0040a889  81bdfc0200008c000000      CMP dword ptr [EBP + 0x2fc],0x8c
0040a893  7c08                      JL LAB_0040a89d
LAB_0040a895:
0040a895  8b4c2428                  MOV ECX,dword ptr [ESP + local_38]
0040a899  894c2464                  MOV dword ptr [ESP + Stack[0x4]],ECX
LAB_0040a89d:
0040a89d  c744244401000000          MOV dword ptr [ESP + local_1c],0x1
LAB_0040a8a5:
0040a8a5  b901000000                MOV ECX,0x1
0040a8aa  394c241c                  CMP dword ptr [ESP + local_44],ECX
0040a8ae  7545                      JNZ LAB_0040a8f5
0040a8b0  837c24107a                CMP dword ptr [ESP + local_50],0x7a
0040a8b5  753e                      JNZ LAB_0040a8f5
0040a8b7  8b542424                  MOV EDX,dword ptr [ESP + local_3c]
0040a8bb  8b02                      MOV EAX,dword ptr [EDX]
0040a8bd  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0040a8c0  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040a8c6  69d278010000              IMUL EDX,EDX,0x178
0040a8cc  81bc02ac070000ec030000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x3ec
0040a8d7  751c                      JNZ LAB_0040a8f5
0040a8d9  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a8e0  83ba9800000000            CMP dword ptr [EDX + 0x98],0x0
0040a8e7  750c                      JNZ LAB_0040a8f5
0040a8e9  8b442428                  MOV EAX,dword ptr [ESP + local_38]
0040a8ed  89442464                  MOV dword ptr [ESP + Stack[0x4]],EAX
0040a8f1  894c2444                  MOV dword ptr [ESP + local_1c],ECX
LAB_0040a8f5:
0040a8f5  8b442428                  MOV EAX,dword ptr [ESP + local_38]
0040a8f9  8344242404                ADD dword ptr [ESP + local_3c],0x4
0040a8fe  83c001                    ADD EAX,0x1
0040a901  3d90010000                CMP EAX,0x190
0040a906  89442428                  MOV dword ptr [ESP + local_38],EAX
0040a90a  0f8c40fbffff              JL LAB_0040a450
0040a910  837c244801                CMP dword ptr [ESP + local_18],0x1
0040a915  750a                      JNZ LAB_0040a921
0040a917  8b6c2458                  MOV EBP,dword ptr [ESP + local_8]
0040a91b  896c2464                  MOV dword ptr [ESP + Stack[0x4]],EBP
0040a91f  eb04                      JMP LAB_0040a925
LAB_0040a921:
0040a921  8b6c2464                  MOV EBP,dword ptr [ESP + Stack[0x4]]
LAB_0040a925:
0040a925  85ed                      TEST EBP,EBP
0040a927  0f8c880e0000              JL LAB_0040b7b5
0040a92d  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
0040a934  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0040a937  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0040a93d  69c978010000              IMUL ECX,ECX,0x178
0040a943  8b9c11ac070000            MOV EBX,dword ptr [ECX + EDX*0x1 + 0x7ac]
0040a94a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a951  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0040a954  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0040a95a  69c978010000              IMUL ECX,ECX,0x178
0040a960  8b8411ac070000            MOV EAX,dword ptr [ECX + EDX*0x1 + 0x7ac]
0040a967  8b0d18f64400              MOV ECX,dword ptr [DAT_0044f618]  ; DAT_0044f618
0040a96d  83c108                    ADD ECX,0x8
0040a970  51                        PUSH ECX
0040a971  6a14                      PUSH 0x14
0040a973  896c2454                  MOV dword ptr [ESP + local_14],EBP
0040a977  895c2424                  MOV dword ptr [ESP + local_44],EBX
0040a97b  89442418                  MOV dword ptr [ESP + local_50],EAX
0040a97f  e8ecc70000                CALL FUN_00417170  ; FUN_00417170
0040a984  83c408                    ADD ESP,0x8
0040a987  85c0                      TEST EAX,EAX
0040a989  b901000000                MOV ECX,0x1
0040a98e  7542                      JNZ LAB_0040a9d2
0040a990  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a997  3988e8030000              CMP dword ptr [EAX + 0x3e8],ECX
0040a99d  7418                      JZ LAB_0040a9b7
0040a99f  3988ec030000              CMP dword ptr [EAX + 0x3ec],ECX
0040a9a5  7410                      JZ LAB_0040a9b7
0040a9a7  3988f0030000              CMP dword ptr [EAX + 0x3f0],ECX
0040a9ad  7408                      JZ LAB_0040a9b7
0040a9af  3988f4030000              CMP dword ptr [EAX + 0x3f4],ECX
0040a9b5  751b                      JNZ LAB_0040a9d2
LAB_0040a9b7:
0040a9b7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a9be  c682ca00000000            MOV byte ptr [EDX + 0xca],0x0
0040a9c5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040a9cc  8888d1000000              MOV byte ptr [EAX + 0xd1],CL
LAB_0040a9d2:
0040a9d2  81fbb80b0000              CMP EBX,0xbb8
0040a9d8  0f85de000000              JNZ LAB_0040aabc
0040a9de  837c241007                CMP dword ptr [ESP + local_50],0x7
0040a9e3  7479                      JZ LAB_0040aa5e
0040a9e5  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040a9eb  51                        PUSH ECX
0040a9ec  6a15                      PUSH 0x15
0040a9ee  e87dc70000                CALL FUN_00417170  ; FUN_00417170
0040a9f3  83c408                    ADD ESP,0x8
0040a9f6  85c0                      TEST EAX,EAX
0040a9f8  7564                      JNZ LAB_0040aa5e
0040a9fa  8b9cae94010000            MOV EBX,dword ptr [ESI + EBP*0x4 + 0x194]
0040aa01  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aa08  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
0040aa0b  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040aa0e  3bca                      CMP ECX,EDX
0040aa10  7e18                      JLE LAB_0040aa2a
0040aa12  8d82c8000000              LEA EAX,[EDX + 0xc8]
0040aa18  3bc8                      CMP ECX,EAX
0040aa1a  7d0c                      JGE LAB_0040aa28
0040aa1c  d9ee                      FLDZ
0040aa1e  dc5b40                    FCOMP double ptr [EBX + 0x40]
0040aa21  dfe0                      FNSTSW AX
0040aa23  f6c441                    TEST AH,0x41
0040aa26  741a                      JZ LAB_0040aa42
LAB_0040aa28:
0040aa28  3bca                      CMP ECX,EDX
LAB_0040aa2a:
0040aa2a  7d32                      JGE LAB_0040aa5e
0040aa2c  81c238ffffff              ADD EDX,0xffffff38
0040aa32  3bca                      CMP ECX,EDX
0040aa34  7e28                      JLE LAB_0040aa5e
0040aa36  d9ee                      FLDZ
0040aa38  dc5b40                    FCOMP double ptr [EBX + 0x40]
0040aa3b  dfe0                      FNSTSW AX
0040aa3d  f6c405                    TEST AH,0x5
0040aa40  7a1c                      JP LAB_0040aa5e
LAB_0040aa42:
0040aa42  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aa49  c681cc00000000            MOV byte ptr [ECX + 0xcc],0x0
0040aa50  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aa57  c682d300000001            MOV byte ptr [EDX + 0xd3],0x1
LAB_0040aa5e:
0040aa5e  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040aa65  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aa6c  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040aa6f  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
0040aa72  7e10                      JLE LAB_0040aa84
0040aa74  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040aa7b  7507                      JNZ LAB_0040aa84
0040aa7d  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
LAB_0040aa84:
0040aa84  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
0040aa8b  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
0040aa92  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0040aa95  3b4f10                    CMP ECX,dword ptr [EDI + 0x10]
0040aa98  0f8d3b110000              JGE LAB_0040bbd9
0040aa9e  80bf8000000000            CMP byte ptr [EDI + 0x80],0x0
0040aaa5  0f852e110000              JNZ LAB_0040bbd9
0040aaab  c687cf00000001            MOV byte ptr [EDI + 0xcf],0x1
0040aab2  5f                        POP EDI
0040aab3  5e                        POP ESI
0040aab4  5d                        POP EBP
0040aab5  5b                        POP EBX
0040aab6  83c450                    ADD ESP,0x50
0040aab9  c20800                    RET 0x8
LAB_0040aabc:
0040aabc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aac3  398804040000              CMP dword ptr [EAX + 0x404],ECX
0040aac9  0f857a010000              JNZ LAB_0040ac49
0040aacf  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0040aad6  7e49                      JLE LAB_0040ab21
0040aad8  8b909c000000              MOV EDX,dword ptr [EAX + 0x9c]
0040aade  8b8c9694010000            MOV ECX,dword ptr [ESI + EDX*0x4 + 0x194]
0040aae5  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0040aaeb  8b8af4060000              MOV ECX,dword ptr [EDX + 0x6f4]
0040aaf1  83f97a                    CMP ECX,0x7a
0040aaf4  7405                      JZ LAB_0040aafb
0040aaf6  83f97b                    CMP ECX,0x7b
0040aaf9  7526                      JNZ LAB_0040ab21
LAB_0040aafb:
0040aafb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ab02  c680ca00000000            MOV byte ptr [EAX + 0xca],0x0
0040ab09  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ab10  5f                        POP EDI
0040ab11  5e                        POP ESI
0040ab12  5d                        POP EBP
0040ab13  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
0040ab1a  5b                        POP EBX
0040ab1b  83c450                    ADD ESP,0x50
0040ab1e  c20800                    RET 0x8
LAB_0040ab21:
0040ab21  b918fcffff                MOV ECX,0xfffffc18
0040ab26  3988fc030000              CMP dword ptr [EAX + 0x3fc],ECX
0040ab2c  7444                      JZ LAB_0040ab72
0040ab2e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ab35  8b9000040000              MOV EDX,dword ptr [EAX + 0x400]
0040ab3b  2b5018                    SUB EDX,dword ptr [EAX + 0x18]
0040ab3e  52                        PUSH EDX
0040ab3f  e89c89ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ab44  83c404                    ADD ESP,0x4
0040ab47  83f85a                    CMP EAX,0x5a
0040ab4a  0f8ff9000000              JG LAB_0040ac49
0040ab50  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ab57  8b90fc030000              MOV EDX,dword ptr [EAX + 0x3fc]
0040ab5d  2b5010                    SUB EDX,dword ptr [EAX + 0x10]
0040ab60  52                        PUSH EDX
0040ab61  e87a89ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ab66  83c404                    ADD ESP,0x4
0040ab69  83f85a                    CMP EAX,0x5a
0040ab6c  0f8fd7000000              JG LAB_0040ac49
LAB_0040ab72:
0040ab72  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ab79  8b9000040000              MOV EDX,dword ptr [EAX + 0x400]
0040ab7f  2b5018                    SUB EDX,dword ptr [EAX + 0x18]
0040ab82  52                        PUSH EDX
0040ab83  e85889ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ab88  83c404                    ADD ESP,0x4
0040ab8b  83f85a                    CMP EAX,0x5a
0040ab8e  7f38                      JG LAB_0040abc8
0040ab90  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ab97  8b90fc030000              MOV EDX,dword ptr [EAX + 0x3fc]
0040ab9d  2b5010                    SUB EDX,dword ptr [EAX + 0x10]
0040aba0  52                        PUSH EDX
0040aba1  e83a89ffff                CALL FUN_004034e0  ; FUN_004034e0
0040aba6  83c404                    ADD ESP,0x4
0040aba9  83f85a                    CMP EAX,0x5a
0040abac  7f1a                      JG LAB_0040abc8
0040abae  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040abb5  8988fc030000              MOV dword ptr [EAX + 0x3fc],ECX
0040abbb  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040abc2  898a00040000              MOV dword ptr [EDX + 0x400],ECX
LAB_0040abc8:
0040abc8  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040abcf  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040abd6  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040abd9  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
0040abdc  7e10                      JLE LAB_0040abee
0040abde  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040abe5  7507                      JNZ LAB_0040abee
0040abe7  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
LAB_0040abee:
0040abee  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040abf5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040abfc  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040abff  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
0040ac02  7d10                      JGE LAB_0040ac14
0040ac04  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0040ac0b  7507                      JNZ LAB_0040ac14
0040ac0d  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
LAB_0040ac14:
0040ac14  837c241002                CMP dword ptr [ESP + local_50],0x2
0040ac19  752e                      JNZ LAB_0040ac49
0040ac1b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ac22  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040ac29  7507                      JNZ LAB_0040ac32
0040ac2b  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
LAB_0040ac32:
0040ac32  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ac39  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0040ac40  7507                      JNZ LAB_0040ac49
0040ac42  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
LAB_0040ac49:
0040ac49  81fbec030000              CMP EBX,0x3ec
0040ac4f  0f84320d0000              JZ LAB_0040b987
0040ac55  81fbd4070000              CMP EBX,0x7d4
0040ac5b  0f84260d0000              JZ LAB_0040b987
0040ac61  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ac68  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040ac6f  7433                      JZ LAB_0040aca4
0040ac71  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040ac78  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040ac7b  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040ac7e  50                        PUSH EAX
0040ac7f  e85c88ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ac84  83c404                    ADD ESP,0x4
0040ac87  3d96000000                CMP EAX,0x96
0040ac8c  7f3b                      JG LAB_0040acc9
0040ac8e  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040ac91  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040ac94  50                        PUSH EAX
0040ac95  e84688ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ac9a  83c404                    ADD ESP,0x4
0040ac9d  3df0000000                CMP EAX,0xf0
0040aca2  7f25                      JG LAB_0040acc9
LAB_0040aca4:
0040aca4  83fb0e                    CMP EBX,0xe
0040aca7  0f849e0b0000              JZ LAB_0040b84b
0040acad  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040acb4  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
0040acb7  50                        PUSH EAX
0040acb8  e82388ffff                CALL FUN_004034e0  ; FUN_004034e0
0040acbd  83c404                    ADD ESP,0x4
0040acc0  83f802                    CMP EAX,0x2
0040acc3  0f8f820b0000              JG LAB_0040b84b
LAB_0040acc9:
0040acc9  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0040accf  81b8f4060000c8000000      CMP dword ptr [EAX + 0x6f4],0xc8
0040acd9  755f                      JNZ LAB_0040ad3a
0040acdb  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040acde  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040ace1  8d5807                    LEA EBX,[EAX + 0x7]
0040ace4  3bd3                      CMP EDX,EBX
0040ace6  7e09                      JLE LAB_0040acf1
0040ace8  c681d000000001            MOV byte ptr [ECX + 0xd0],0x1
0040acef  eb0e                      JMP LAB_0040acff
LAB_0040acf1:
0040acf1  83c0f9                    ADD EAX,-0x7
0040acf4  3bd0                      CMP EDX,EAX
0040acf6  7d07                      JGE LAB_0040acff
0040acf8  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
LAB_0040acff:
0040acff  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
0040ad06  8b4718                    MOV EAX,dword ptr [EDI + 0x18]
0040ad09  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040ad10  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0040ad13  8d5002                    LEA EDX,[EAX + 0x2]
0040ad16  3bca                      CMP ECX,EDX
0040ad18  0f8f580c0000              JG LAB_0040b976
0040ad1e  83c0fe                    ADD EAX,-0x2
0040ad21  3bc8                      CMP ECX,EAX
0040ad23  0f8db00e0000              JGE LAB_0040bbd9
LAB_0040ad29:
0040ad29  c687cd00000001            MOV byte ptr [EDI + 0xcd],0x1
0040ad30  5f                        POP EDI
0040ad31  5e                        POP ESI
0040ad32  5d                        POP EBP
0040ad33  5b                        POP EBX
0040ad34  83c450                    ADD ESP,0x50
0040ad37  c20800                    RET 0x8
LAB_0040ad3a:
0040ad3a  8b442434                  MOV EAX,dword ptr [ESP + local_2c]
0040ad3e  8b4c2438                  MOV ECX,dword ptr [ESP + local_28]
0040ad42  8b542430                  MOV EDX,dword ptr [ESP + local_30]
0040ad46  50                        PUSH EAX
0040ad47  8b442414                  MOV EAX,dword ptr [ESP + local_50]
0040ad4b  51                        PUSH ECX
0040ad4c  52                        PUSH EDX
0040ad4d  53                        PUSH EBX
0040ad4e  50                        PUSH EAX
0040ad4f  57                        PUSH EDI
0040ad50  55                        PUSH EBP
0040ad51  8bce                      MOV ECX,ESI
0040ad53  e8e88cffff                CALL FUN_00403a40  ; FUN_00403a40
0040ad58  85c0                      TEST EAX,EAX
0040ad5a  0f85790e0000              JNZ LAB_0040bbd9
0040ad60  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ad67  398104040000              CMP dword ptr [ECX + 0x404],EAX
0040ad6d  743b                      JZ LAB_0040adaa
0040ad6f  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040ad76  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040ad79  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040ad7c  50                        PUSH EAX
0040ad7d  e85e87ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ad82  83c404                    ADD ESP,0x4
0040ad85  3d96000000                CMP EAX,0x96
0040ad8a  0f8f3b030000              JG LAB_0040b0cb
0040ad90  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040ad93  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040ad96  50                        PUSH EAX
0040ad97  e84487ffff                CALL FUN_004034e0  ; FUN_004034e0
0040ad9c  83c404                    ADD ESP,0x4
0040ad9f  3df0000000                CMP EAX,0xf0
0040ada4  0f8f21030000              JG LAB_0040b0cb
LAB_0040adaa:
0040adaa  b801000000                MOV EAX,0x1
0040adaf  39442420                  CMP dword ptr [ESP + local_40],EAX
0040adb3  7408                      JZ LAB_0040adbd
0040adb5  390508f64400              CMP dword ptr [DAT_0044f608],EAX  ; DAT_0044f608
0040adbb  7516                      JNZ LAB_0040add3
LAB_0040adbd:
0040adbd  837c241002                CMP dword ptr [ESP + local_50],0x2
0040adc2  750f                      JNZ LAB_0040add3
0040adc4  80b98000000000            CMP byte ptr [ECX + 0x80],0x0
0040adcb  7506                      JNZ LAB_0040add3
0040adcd  8881cf000000              MOV byte ptr [ECX + 0xcf],AL
LAB_0040add3:
0040add3  39442414                  CMP dword ptr [ESP + local_4c],EAX
0040add7  751e                      JNZ LAB_0040adf7
0040add9  837c241002                CMP dword ptr [ESP + local_50],0x2
0040adde  7517                      JNZ LAB_0040adf7
0040ade0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ade7  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040adee  7507                      JNZ LAB_0040adf7
0040adf0  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
LAB_0040adf7:
0040adf7  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040adfe  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0040ae04  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
0040ae0a  83f904                    CMP ECX,0x4
0040ae0d  0f843a010000              JZ LAB_0040af4d
0040ae13  83f905                    CMP ECX,0x5
0040ae16  0f8431010000              JZ LAB_0040af4d
0040ae1c  83f91f                    CMP ECX,0x1f
0040ae1f  0f8428010000              JZ LAB_0040af4d
0040ae25  8b88fc020000              MOV ECX,dword ptr [EAX + 0x2fc]
0040ae2b  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040ae32  8d1c09                    LEA EBX,[ECX + ECX*0x1]
0040ae35  399afc020000              CMP dword ptr [EDX + 0x2fc],EBX
0040ae3b  7f0e                      JG LAB_0040ae4b
0040ae3d  83f964                    CMP ECX,0x64
0040ae40  7f31                      JG LAB_0040ae73
0040ae42  83b80403000064            CMP dword ptr [EAX + 0x304],0x64
0040ae49  7e28                      JLE LAB_0040ae73
LAB_0040ae4b:
0040ae4b  837c246801                CMP dword ptr [ESP + Stack[0x8]],0x1
0040ae50  7521                      JNZ LAB_0040ae73
0040ae52  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
0040ae58  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0040ae5f  7512                      JNZ LAB_0040ae73
0040ae61  83ff14                    CMP EDI,0x14
0040ae64  7c0d                      JL LAB_0040ae73
0040ae66  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
0040ae6d  0f85da000000              JNZ LAB_0040af4d
LAB_0040ae73:
0040ae73  837c241013                CMP dword ptr [ESP + local_50],0x13
0040ae78  0f84af010000              JZ LAB_0040b02d
0040ae7e  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0040ae81  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040ae84  8d593c                    LEA EBX,[ECX + 0x3c]
0040ae87  3bd3                      CMP EDX,EBX
0040ae89  7f0d                      JG LAB_0040ae98
0040ae8b  3bd1                      CMP EDX,ECX
0040ae8d  7e4f                      JLE LAB_0040aede
0040ae8f  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040ae96  7546                      JNZ LAB_0040aede
LAB_0040ae98:
0040ae98  837c242000                CMP dword ptr [ESP + local_40],0x0
0040ae9d  753f                      JNZ LAB_0040aede
0040ae9f  833d08f6440000            CMP dword ptr [DAT_0044f608],0x0  ; DAT_0044f608
0040aea6  7409                      JZ LAB_0040aeb1
0040aea8  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040aeaf  752d                      JNZ LAB_0040aede
LAB_0040aeb1:
0040aeb1  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
0040aeb8  8b1510f64400              MOV EDX,dword ptr [DAT_0044f610]  ; DAT_0044f610
0040aebe  83c223                    ADD EDX,0x23
0040aec1  52                        PUSH EDX
0040aec2  6a1c                      PUSH 0x1c
0040aec4  e8a7c20000                CALL FUN_00417170  ; FUN_00417170
0040aec9  83c408                    ADD ESP,0x8
0040aecc  85c0                      TEST EAX,EAX
0040aece  750e                      JNZ LAB_0040aede
0040aed0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aed7  c680c900000000            MOV byte ptr [EAX + 0xc9],0x0
LAB_0040aede:
0040aede  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040aee5  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0040aee8  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040aeef  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040aef2  8d59c4                    LEA EBX,[ECX + -0x3c]
0040aef5  3bd3                      CMP EDX,EBX
0040aef7  7c15                      JL LAB_0040af0e
0040aef9  3bd1                      CMP EDX,ECX
0040aefb  0f8d2c010000              JGE LAB_0040b02d
0040af01  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0040af08  0f851f010000              JNZ LAB_0040b02d
LAB_0040af0e:
0040af0e  837c241400                CMP dword ptr [ESP + local_4c],0x0
0040af13  0f8514010000              JNZ LAB_0040b02d
0040af19  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
0040af20  a110f64400                MOV EAX,[DAT_0044f610]  ; DAT_0044f610
0040af25  83c023                    ADD EAX,0x23
0040af28  50                        PUSH EAX
0040af29  6a1d                      PUSH 0x1d
0040af2b  e840c20000                CALL FUN_00417170  ; FUN_00417170
0040af30  83c408                    ADD ESP,0x8
0040af33  85c0                      TEST EAX,EAX
0040af35  0f85f2000000              JNZ LAB_0040b02d
0040af3b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040af42  8881c8000000              MOV byte ptr [ECX + 0xc8],AL
0040af48  e9e0000000                JMP LAB_0040b02d
LAB_0040af4d:
0040af4d  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0040af50  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040af57  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040af5a  8d99aa000000              LEA EBX,[ECX + 0xaa]
0040af60  3bd3                      CMP EDX,EBX
0040af62  7f1e                      JG LAB_0040af82
0040af64  8d9996000000              LEA EBX,[ECX + 0x96]
0040af6a  3bd3                      CMP EDX,EBX
0040af6c  7f0b                      JG LAB_0040af79
0040af6e  837c241007                CMP dword ptr [ESP + local_50],0x7
0040af73  7548                      JNZ LAB_0040afbd
0040af75  3bd1                      CMP EDX,ECX
0040af77  7e44                      JLE LAB_0040afbd
LAB_0040af79:
0040af79  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040af80  753b                      JNZ LAB_0040afbd
LAB_0040af82:
0040af82  837c242000                CMP dword ptr [ESP + local_40],0x0
0040af87  7534                      JNZ LAB_0040afbd
0040af89  833d08f6440000            CMP dword ptr [DAT_0044f608],0x0  ; DAT_0044f608
0040af90  752b                      JNZ LAB_0040afbd
0040af92  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
0040af99  a110f64400                MOV EAX,[DAT_0044f610]  ; DAT_0044f610
0040af9e  83c023                    ADD EAX,0x23
0040afa1  50                        PUSH EAX
0040afa2  6a1a                      PUSH 0x1a
0040afa4  e8c7c10000                CALL FUN_00417170  ; FUN_00417170
0040afa9  83c408                    ADD ESP,0x8
0040afac  85c0                      TEST EAX,EAX
0040afae  750d                      JNZ LAB_0040afbd
0040afb0  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040afb7  8881c9000000              MOV byte ptr [ECX + 0xc9],AL
LAB_0040afbd:
0040afbd  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040afc4  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040afc7  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040afce  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040afd1  8d9856ffffff              LEA EBX,[EAX + 0xffffff56]
0040afd7  3bcb                      CMP ECX,EBX
0040afd9  7c1e                      JL LAB_0040aff9
0040afdb  8d986affffff              LEA EBX,[EAX + 0xffffff6a]
0040afe1  3bcb                      CMP ECX,EBX
0040afe3  7c0b                      JL LAB_0040aff0
0040afe5  837c241007                CMP dword ptr [ESP + local_50],0x7
0040afea  7541                      JNZ LAB_0040b02d
0040afec  3bc8                      CMP ECX,EAX
0040afee  7d3d                      JGE LAB_0040b02d
LAB_0040aff0:
0040aff0  80ba8000000000            CMP byte ptr [EDX + 0x80],0x0
0040aff7  7534                      JNZ LAB_0040b02d
LAB_0040aff9:
0040aff9  837c241400                CMP dword ptr [ESP + local_4c],0x0
0040affe  752d                      JNZ LAB_0040b02d
0040b000  c682cf00000001            MOV byte ptr [EDX + 0xcf],0x1
0040b007  8b1510f64400              MOV EDX,dword ptr [DAT_0044f610]  ; DAT_0044f610
0040b00d  83c223                    ADD EDX,0x23
0040b010  52                        PUSH EDX
0040b011  6a1b                      PUSH 0x1b
0040b013  e858c10000                CALL FUN_00417170  ; FUN_00417170
0040b018  83c408                    ADD ESP,0x8
0040b01b  85c0                      TEST EAX,EAX
0040b01d  750e                      JNZ LAB_0040b02d
0040b01f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b026  c680c800000000            MOV byte ptr [EAX + 0xc8],0x0
LAB_0040b02d:
0040b02d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b034  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
0040b037  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b03e  83c103                    ADD ECX,0x3
0040b041  394a18                    CMP dword ptr [EDX + 0x18],ECX
0040b044  7e07                      JLE LAB_0040b04d
0040b046  837c243000                CMP dword ptr [ESP + local_30],0x0
0040b04b  7419                      JZ LAB_0040b066
LAB_0040b04d:
0040b04d  b901000000                MOV ECX,0x1
0040b052  394c2420                  CMP dword ptr [ESP + local_40],ECX
0040b056  7406                      JZ LAB_0040b05e
0040b058  394c2414                  CMP dword ptr [ESP + local_4c],ECX
0040b05c  7522                      JNZ LAB_0040b080
LAB_0040b05e:
0040b05e  394c2440                  CMP dword ptr [ESP + local_20],ECX
0040b062  751c                      JNZ LAB_0040b080
0040b064  eb05                      JMP LAB_0040b06b
LAB_0040b066:
0040b066  b901000000                MOV ECX,0x1
LAB_0040b06b:
0040b06b  837c243c00                CMP dword ptr [ESP + local_24],0x0
0040b070  750e                      JNZ LAB_0040b080
0040b072  837c241013                CMP dword ptr [ESP + local_50],0x13
0040b077  7407                      JZ LAB_0040b080
0040b079  c680ce00000001            MOV byte ptr [EAX + 0xce],0x1
LAB_0040b080:
0040b080  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b087  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
0040b08a  8b9cae94010000            MOV EBX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b091  83ea03                    SUB EDX,0x3
0040b094  395318                    CMP dword ptr [EBX + 0x18],EDX
0040b097  7d07                      JGE LAB_0040b0a0
0040b099  837c243000                CMP dword ptr [ESP + local_30],0x0
0040b09e  7412                      JZ LAB_0040b0b2
LAB_0040b0a0:
0040b0a0  394c2420                  CMP dword ptr [ESP + local_40],ECX
0040b0a4  7406                      JZ LAB_0040b0ac
0040b0a6  394c2414                  CMP dword ptr [ESP + local_4c],ECX
0040b0aa  751b                      JNZ LAB_0040b0c7
LAB_0040b0ac:
0040b0ac  394c243c                  CMP dword ptr [ESP + local_24],ECX
0040b0b0  7515                      JNZ LAB_0040b0c7
LAB_0040b0b2:
0040b0b2  837c244000                CMP dword ptr [ESP + local_20],0x0
0040b0b7  750e                      JNZ LAB_0040b0c7
0040b0b9  837c241013                CMP dword ptr [ESP + local_50],0x13
0040b0be  7407                      JZ LAB_0040b0c7
0040b0c0  c680cd00000001            MOV byte ptr [EAX + 0xcd],0x1
LAB_0040b0c7:
0040b0c7  8b5c241c                  MOV EBX,dword ptr [ESP + local_44]
LAB_0040b0cb:
0040b0cb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b0d2  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0040b0d9  7e21                      JLE LAB_0040b0fc
0040b0db  8b4c2430                  MOV ECX,dword ptr [ESP + local_30]
0040b0df  8b542434                  MOV EDX,dword ptr [ESP + local_2c]
0040b0e3  8b442410                  MOV EAX,dword ptr [ESP + local_50]
0040b0e7  51                        PUSH ECX
0040b0e8  52                        PUSH EDX
0040b0e9  53                        PUSH EBX
0040b0ea  50                        PUSH EAX
0040b0eb  57                        PUSH EDI
0040b0ec  55                        PUSH EBP
0040b0ed  8bce                      MOV ECX,ESI
0040b0ef  e8bcdbffff                CALL FUN_00408cb0  ; FUN_00408cb0
0040b0f4  85c0                      TEST EAX,EAX
0040b0f6  0f84dd0a0000              JZ LAB_0040bbd9
LAB_0040b0fc:
0040b0fc  a10cf64400                MOV EAX,[DAT_0044f60c]  ; DAT_0044f60c
0040b101  8d0cc500000000            LEA ECX,[EAX*0x8 + 0x0]
0040b108  2bc8                      SUB ECX,EAX
0040b10a  83c10a                    ADD ECX,0xa
0040b10d  51                        PUSH ECX
0040b10e  6a1e                      PUSH 0x1e
0040b110  e85bc00000                CALL FUN_00417170  ; FUN_00417170
0040b115  83c408                    ADD ESP,0x8
0040b118  85c0                      TEST EAX,EAX
0040b11a  7566                      JNZ LAB_0040b182
0040b11c  83fb03                    CMP EBX,0x3
0040b11f  7416                      JZ LAB_0040b137
0040b121  b81f85eb51                MOV EAX,0x51eb851f
0040b126  f7eb                      IMUL EBX
0040b128  c1fa05                    SAR EDX,0x5
0040b12b  8bc2                      MOV EAX,EDX
0040b12d  c1e81f                    SHR EAX,0x1f
0040b130  03c2                      ADD EAX,EDX
0040b132  83f803                    CMP EAX,0x3
0040b135  754b                      JNZ LAB_0040b182
LAB_0040b137:
0040b137  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b13e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b145  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b148  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b14b  50                        PUSH EAX
0040b14c  e88f83ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b151  83c404                    ADD ESP,0x4
0040b154  83f809                    CMP EAX,0x9
0040b157  7d29                      JGE LAB_0040b182
0040b159  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
0040b15f  84c0                      TEST AL,AL
0040b161  750c                      JNZ LAB_0040b16f
0040b163  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
0040b166  3b5a10                    CMP EBX,dword ptr [EDX + 0x10]
0040b169  8b5c241c                  MOV EBX,dword ptr [ESP + local_44]
0040b16d  7c0c                      JL LAB_0040b17b
LAB_0040b16f:
0040b16f  3c01                      CMP AL,0x1
0040b171  750f                      JNZ LAB_0040b182
0040b173  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040b176  3b4a10                    CMP ECX,dword ptr [EDX + 0x10]
0040b179  7e07                      JLE LAB_0040b182
LAB_0040b17b:
0040b17b  c682d300000001            MOV byte ptr [EDX + 0xd3],0x1
LAB_0040b182:
0040b182  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b189  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b190  7433                      JZ LAB_0040b1c5
0040b192  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b199  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b19c  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b19f  50                        PUSH EAX
0040b1a0  e83b83ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b1a5  83c404                    ADD ESP,0x4
0040b1a8  3d96000000                CMP EAX,0x96
0040b1ad  7f55                      JG LAB_0040b204
0040b1af  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040b1b2  2b4a10                    SUB ECX,dword ptr [EDX + 0x10]
0040b1b5  51                        PUSH ECX
0040b1b6  e82583ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b1bb  83c404                    ADD ESP,0x4
0040b1be  3df0000000                CMP EAX,0xf0
0040b1c3  7f3f                      JG LAB_0040b204
LAB_0040b1c5:
0040b1c5  a10cf64400                MOV EAX,[DAT_0044f60c]  ; DAT_0044f60c
0040b1ca  8d54800a                  LEA EDX,[EAX + EAX*0x4 + 0xa]
0040b1ce  03d2                      ADD EDX,EDX
0040b1d0  52                        PUSH EDX
0040b1d1  6a1f                      PUSH 0x1f
0040b1d3  e898bf0000                CALL FUN_00417170  ; FUN_00417170
0040b1d8  83c408                    ADD ESP,0x8
0040b1db  83f803                    CMP EAX,0x3
0040b1de  7d24                      JGE LAB_0040b204
0040b1e0  6a14                      PUSH 0x14
0040b1e2  6a20                      PUSH 0x20
0040b1e4  e887bf0000                CALL FUN_00417170  ; FUN_00417170
0040b1e9  83c408                    ADD ESP,0x8
0040b1ec  83f803                    CMP EAX,0x3
0040b1ef  7d13                      JGE LAB_0040b204
0040b1f1  83fb0e                    CMP EBX,0xe
0040b1f4  740e                      JZ LAB_0040b204
0040b1f6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b1fd  c680d200000001            MOV byte ptr [EAX + 0xd2],0x1
LAB_0040b204:
0040b204  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b20b  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0040b211  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0040b217  83f804                    CMP EAX,0x4
0040b21a  740a                      JZ LAB_0040b226
0040b21c  83f805                    CMP EAX,0x5
0040b21f  7405                      JZ LAB_0040b226
0040b221  83f81f                    CMP EAX,0x1f
0040b224  7505                      JNZ LAB_0040b22b
LAB_0040b226:
0040b226  83fb10                    CMP EBX,0x10
0040b229  7574                      JNZ LAB_0040b29f
LAB_0040b22b:
0040b22b  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040b232  8b542464                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040b236  dd4540                    FLD double ptr [EBP + 0x40]
0040b239  8b9c9694010000            MOV EBX,dword ptr [ESI + EDX*0x4 + 0x194]
0040b240  e88b9e0300                CALL FUN_004450d0  ; FUN_004450d0
0040b245  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
0040b248  03c0                      ADD EAX,EAX
0040b24a  2bc8                      SUB ECX,EAX
0040b24c  2b4d10                    SUB ECX,dword ptr [EBP + 0x10]
0040b24f  51                        PUSH ECX
0040b250  e88b82ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b255  83c404                    ADD ESP,0x4
0040b258  83f850                    CMP EAX,0x50
0040b25b  7d42                      JGE LAB_0040b29f
0040b25d  8b5318                    MOV EDX,dword ptr [EBX + 0x18]
0040b260  8bc5                      MOV EAX,EBP
0040b262  2b5018                    SUB EDX,dword ptr [EAX + 0x18]
0040b265  52                        PUSH EDX
0040b266  e87582ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b26b  83c404                    ADD ESP,0x4
0040b26e  83f805                    CMP EAX,0x5
0040b271  7d2c                      JGE LAB_0040b29f
0040b273  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
0040b278  83c003                    ADD EAX,0x3
0040b27b  50                        PUSH EAX
0040b27c  6a21                      PUSH 0x21
0040b27e  e8edbe0000                CALL FUN_00417170  ; FUN_00417170
0040b283  83c408                    ADD ESP,0x8
0040b286  85c0                      TEST EAX,EAX
0040b288  7515                      JNZ LAB_0040b29f
0040b28a  837c241c0e                CMP dword ptr [ESP + local_44],0xe
0040b28f  740e                      JZ LAB_0040b29f
0040b291  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b298  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
LAB_0040b29f:
0040b29f  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040b2a6  8b8d98000000              MOV ECX,dword ptr [EBP + 0x98]
0040b2ac  85c9                      TEST ECX,ECX
0040b2ae  0f8514030000              JNZ LAB_0040b5c8
0040b2b4  837c241c10                CMP dword ptr [ESP + local_44],0x10
0040b2b9  0f85a5000000              JNZ LAB_0040b364
0040b2bf  8b9568030000              MOV EDX,dword ptr [EBP + 0x368]
0040b2c5  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0040b2cb  83f804                    CMP EAX,0x4
0040b2ce  740e                      JZ LAB_0040b2de
0040b2d0  83f805                    CMP EAX,0x5
0040b2d3  7409                      JZ LAB_0040b2de
0040b2d5  83f81f                    CMP EAX,0x1f
0040b2d8  0f8586000000              JNZ LAB_0040b364
LAB_0040b2de:
0040b2de  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b2e5  dd4340                    FLD double ptr [EBX + 0x40]
0040b2e8  e8e39d0300                CALL FUN_004450d0  ; FUN_004450d0
0040b2ed  8b542464                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040b2f1  03c0                      ADD EAX,EAX
0040b2f3  8bc8                      MOV ECX,EAX
0040b2f5  8b849694010000            MOV EAX,dword ptr [ESI + EDX*0x4 + 0x194]
0040b2fc  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0040b2ff  2bc1                      SUB EAX,ECX
0040b301  2b4310                    SUB EAX,dword ptr [EBX + 0x10]
0040b304  50                        PUSH EAX
0040b305  e8d681ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b30a  83c404                    ADD ESP,0x4
0040b30d  3d5e010000                CMP EAX,0x15e
0040b312  0f8d77040000              JGE LAB_0040b78f
0040b318  8bda                      MOV EBX,EDX
0040b31a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b321  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
0040b324  2b4d18                    SUB ECX,dword ptr [EBP + 0x18]
0040b327  51                        PUSH ECX
0040b328  e8b381ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b32d  83c404                    ADD ESP,0x4
0040b330  83f805                    CMP EAX,0x5
0040b333  0f8d56040000              JGE LAB_0040b78f
0040b339  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040b33f  83c203                    ADD EDX,0x3
0040b342  52                        PUSH EDX
0040b343  6a22                      PUSH 0x22
0040b345  e826be0000                CALL FUN_00417170  ; FUN_00417170
0040b34a  83c408                    ADD ESP,0x8
0040b34d  85c0                      TEST EAX,EAX
0040b34f  0f853a040000              JNZ LAB_0040b78f
0040b355  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b35c  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0040b35f  e92c020000                JMP LAB_0040b590
LAB_0040b364:
0040b364  85c9                      TEST ECX,ECX
0040b366  0f855c020000              JNZ LAB_0040b5c8
0040b36c  837c241c10                CMP dword ptr [ESP + local_44],0x10
0040b371  0f8451020000              JZ LAB_0040b5c8
0040b377  8b8d68030000              MOV ECX,dword ptr [EBP + 0x368]
0040b37d  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0040b383  83f804                    CMP EAX,0x4
0040b386  7413                      JZ LAB_0040b39b
0040b388  83f805                    CMP EAX,0x5
0040b38b  740e                      JZ LAB_0040b39b
0040b38d  83f81f                    CMP EAX,0x1f
0040b390  7409                      JZ LAB_0040b39b
0040b392  83f824                    CMP EAX,0x24
0040b395  0f852d020000              JNZ LAB_0040b5c8
LAB_0040b39b:
0040b39b  8b5c2464                  MOV EBX,dword ptr [ESP + Stack[0x4]]
0040b39f  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b3a6  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0040b3a9  2b5510                    SUB EDX,dword ptr [EBP + 0x10]
0040b3ac  83fa64                    CMP EDX,0x64
0040b3af  7d33                      JGE LAB_0040b3e4
0040b3b1  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
0040b3b4  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
0040b3b7  50                        PUSH EAX
0040b3b8  e82381ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b3bd  83c404                    ADD ESP,0x4
0040b3c0  83f850                    CMP EAX,0x50
0040b3c3  7d1f                      JGE LAB_0040b3e4
0040b3c5  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040b3cb  83c102                    ADD ECX,0x2
0040b3ce  51                        PUSH ECX
0040b3cf  6a23                      PUSH 0x23
0040b3d1  e89abd0000                CALL FUN_00417170  ; FUN_00417170
0040b3d6  83c408                    ADD ESP,0x8
0040b3d9  85c0                      TEST EAX,EAX
0040b3db  7507                      JNZ LAB_0040b3e4
0040b3dd  b801000000                MOV EAX,0x1
0040b3e2  eb02                      JMP LAB_0040b3e6
LAB_0040b3e4:
0040b3e4  33c0                      XOR EAX,EAX
LAB_0040b3e6:
0040b3e6  50                        PUSH EAX
0040b3e7  e8f480ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b3ec  83c404                    ADD ESP,0x4
0040b3ef  85c0                      TEST EAX,EAX
0040b3f1  0f8415010000              JZ LAB_0040b50c
0040b3f7  837c241007                CMP dword ptr [ESP + local_50],0x7
0040b3fc  0f840a010000              JZ LAB_0040b50c
0040b402  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b409  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b410  7437                      JZ LAB_0040b449
0040b412  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b419  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b41c  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b41f  50                        PUSH EAX
0040b420  e8bb80ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b425  83c404                    ADD ESP,0x4
0040b428  3d96000000                CMP EAX,0x96
0040b42d  0f8f85000000              JG LAB_0040b4b8
0040b433  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040b436  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040b439  50                        PUSH EAX
0040b43a  e8a180ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b43f  83c404                    ADD ESP,0x4
0040b442  3df0000000                CMP EAX,0xf0
0040b447  7f6f                      JG LAB_0040b4b8
LAB_0040b449:
0040b449  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b450  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040b453  3dfa000000                CMP EAX,0xfa
0040b458  8b1504f64400              MOV EDX,dword ptr [DAT_0044f604]  ; DAT_0044f604
0040b45e  7c05                      JL LAB_0040b465
0040b460  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
0040b463  7d28                      JGE LAB_0040b48d
LAB_0040b465:
0040b465  8daa06ffffff              LEA EBP,[EDX + 0xffffff06]
0040b46b  3bc5                      CMP EAX,EBP
0040b46d  7f1e                      JG LAB_0040b48d
0040b46f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b476  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
0040b47d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b484  c681c900000000            MOV byte ptr [ECX + 0xc9],0x0
0040b48b  eb2b                      JMP LAB_0040b4b8
LAB_0040b48d:
0040b48d  81c206ffffff              ADD EDX,0xffffff06
0040b493  3bc2                      CMP EAX,EDX
0040b495  7f05                      JG LAB_0040b49c
0040b497  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
0040b49a  7e1c                      JLE LAB_0040b4b8
LAB_0040b49c:
0040b49c  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b4a3  c682cf00000001            MOV byte ptr [EDX + 0xcf],0x1
0040b4aa  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b4b1  c680c800000000            MOV byte ptr [EAX + 0xc8],0x0
LAB_0040b4b8:
0040b4b8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b4bf  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b4c6  743b                      JZ LAB_0040b503
0040b4c8  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b4cf  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b4d2  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b4d5  50                        PUSH EAX
0040b4d6  e80580ffff                CALL FUN_004034e0  ; FUN_004034e0
0040b4db  83c404                    ADD ESP,0x4
0040b4de  3d96000000                CMP EAX,0x96
0040b4e3  0f8fa6020000              JG LAB_0040b78f
0040b4e9  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040b4ec  2b4a10                    SUB ECX,dword ptr [EDX + 0x10]
0040b4ef  51                        PUSH ECX
0040b4f0  e8eb7fffff                CALL FUN_004034e0  ; FUN_004034e0
0040b4f5  83c404                    ADD ESP,0x4
0040b4f8  3df0000000                CMP EAX,0xf0
0040b4fd  0f8f8c020000              JG LAB_0040b78f
LAB_0040b503:
0040b503  6a11                      PUSH 0x11
0040b505  6a24                      PUSH 0x24
0040b507  e969020000                JMP LAB_0040b775
LAB_0040b50c:
0040b50c  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
0040b513  8b442464                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040b517  dd4540                    FLD double ptr [EBP + 0x40]
0040b51a  8b9c8694010000            MOV EBX,dword ptr [ESI + EAX*0x4 + 0x194]
0040b521  e8aa9b0300                CALL FUN_004450d0  ; FUN_004450d0
0040b526  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
0040b529  03c0                      ADD EAX,EAX
0040b52b  2bc8                      SUB ECX,EAX
0040b52d  2b4d10                    SUB ECX,dword ptr [EBP + 0x10]
0040b530  51                        PUSH ECX
0040b531  e8aa7fffff                CALL FUN_004034e0  ; FUN_004034e0
0040b536  83c404                    ADD ESP,0x4
0040b539  3d2c010000                CMP EAX,0x12c
0040b53e  0f8d4b020000              JGE LAB_0040b78f
0040b544  8b5318                    MOV EDX,dword ptr [EBX + 0x18]
0040b547  2b5518                    SUB EDX,dword ptr [EBP + 0x18]
0040b54a  52                        PUSH EDX
0040b54b  e8907fffff                CALL FUN_004034e0  ; FUN_004034e0
0040b550  83c404                    ADD ESP,0x4
0040b553  83f805                    CMP EAX,0x5
0040b556  0f8d33020000              JGE LAB_0040b78f
0040b55c  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
0040b561  83c003                    ADD EAX,0x3
0040b564  50                        PUSH EAX
0040b565  6a25                      PUSH 0x25
0040b567  e804bc0000                CALL FUN_00417170  ; FUN_00417170
0040b56c  83c408                    ADD ESP,0x8
0040b56f  85c0                      TEST EAX,EAX
0040b571  0f8518020000              JNZ LAB_0040b78f
0040b577  837c241c0e                CMP dword ptr [ESP + local_44],0xe
0040b57c  0f840d020000              JZ LAB_0040b78f
0040b582  8b4c2464                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0040b586  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0040b58d  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
LAB_0040b590:
0040b590  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b597  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0040b59a  3bca                      CMP ECX,EDX
0040b59c  7e11                      JLE LAB_0040b5af
0040b59e  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0040b5a5  7415                      JZ LAB_0040b5bc
0040b5a7  3bca                      CMP ECX,EDX
0040b5a9  0f8fe0010000              JG LAB_0040b78f
LAB_0040b5af:
0040b5af  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040b5b6  0f85d3010000              JNZ LAB_0040b78f
LAB_0040b5bc:
0040b5bc  c680d100000001            MOV byte ptr [EAX + 0xd1],0x1
0040b5c3  e9c7010000                JMP LAB_0040b78f
LAB_0040b5c8:
0040b5c8  8b8dfc020000              MOV ECX,dword ptr [EBP + 0x2fc]
0040b5ce  8b5c2464                  MOV EBX,dword ptr [ESP + Stack[0x4]]
0040b5d2  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b5d9  8d1409                    LEA EDX,[ECX + ECX*0x1]
0040b5dc  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
0040b5e2  7f16                      JG LAB_0040b5fa
0040b5e4  83f964                    CMP ECX,0x64
0040b5e7  0f8fa2010000              JG LAB_0040b78f
0040b5ed  83bd0403000064            CMP dword ptr [EBP + 0x304],0x64
0040b5f4  0f8e95010000              JLE LAB_0040b78f
LAB_0040b5fa:
0040b5fa  837c246801                CMP dword ptr [ESP + Stack[0x8]],0x1
0040b5ff  0f858a010000              JNZ LAB_0040b78f
0040b605  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0040b60b  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0040b612  0f8577010000              JNZ LAB_0040b78f
0040b618  83ff14                    CMP EDI,0x14
0040b61b  0f8c6e010000              JL LAB_0040b78f
0040b621  83bd6403000005            CMP dword ptr [EBP + 0x364],0x5
0040b628  0f8461010000              JZ LAB_0040b78f
0040b62e  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0040b631  2b5510                    SUB EDX,dword ptr [EBP + 0x10]
0040b634  83fa64                    CMP EDX,0x64
0040b637  7d33                      JGE LAB_0040b66c
0040b639  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
0040b63c  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
0040b63f  50                        PUSH EAX
0040b640  e89b7effff                CALL FUN_004034e0  ; FUN_004034e0
0040b645  83c404                    ADD ESP,0x4
0040b648  83f850                    CMP EAX,0x50
0040b64b  7d1f                      JGE LAB_0040b66c
0040b64d  8b0d1cf64400              MOV ECX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040b653  83c102                    ADD ECX,0x2
0040b656  51                        PUSH ECX
0040b657  6a26                      PUSH 0x26
0040b659  e812bb0000                CALL FUN_00417170  ; FUN_00417170
0040b65e  83c408                    ADD ESP,0x8
0040b661  85c0                      TEST EAX,EAX
0040b663  7507                      JNZ LAB_0040b66c
0040b665  b801000000                MOV EAX,0x1
0040b66a  eb02                      JMP LAB_0040b66e
LAB_0040b66c:
0040b66c  33c0                      XOR EAX,EAX
LAB_0040b66e:
0040b66e  50                        PUSH EAX
0040b66f  e86c7effff                CALL FUN_004034e0  ; FUN_004034e0
0040b674  83c404                    ADD ESP,0x4
0040b677  85c0                      TEST EAX,EAX
0040b679  0f8410010000              JZ LAB_0040b78f
0040b67f  837c241007                CMP dword ptr [ESP + local_50],0x7
0040b684  0f8405010000              JZ LAB_0040b78f
0040b68a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b691  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b698  7433                      JZ LAB_0040b6cd
0040b69a  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b6a1  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b6a4  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b6a7  50                        PUSH EAX
0040b6a8  e8337effff                CALL FUN_004034e0  ; FUN_004034e0
0040b6ad  83c404                    ADD ESP,0x4
0040b6b0  3d96000000                CMP EAX,0x96
0040b6b5  7f77                      JG LAB_0040b72e
0040b6b7  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040b6ba  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040b6bd  50                        PUSH EAX
0040b6be  e81d7effff                CALL FUN_004034e0  ; FUN_004034e0
0040b6c3  83c404                    ADD ESP,0x4
0040b6c6  3df0000000                CMP EAX,0xf0
0040b6cb  7f61                      JG LAB_0040b72e
LAB_0040b6cd:
0040b6cd  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b6d4  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040b6d7  3dfa000000                CMP EAX,0xfa
0040b6dc  8b1504f64400              MOV EDX,dword ptr [DAT_0044f604]  ; DAT_0044f604
0040b6e2  7c05                      JL LAB_0040b6e9
0040b6e4  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
0040b6e7  7d21                      JGE LAB_0040b70a
LAB_0040b6e9:
0040b6e9  8daa06ffffff              LEA EBP,[EDX + 0xffffff06]
0040b6ef  3bc5                      CMP EAX,EBP
0040b6f1  7f17                      JG LAB_0040b70a
0040b6f3  c681d000000001            MOV byte ptr [ECX + 0xd0],0x1
0040b6fa  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b701  c680c900000000            MOV byte ptr [EAX + 0xc9],0x0
0040b708  eb24                      JMP LAB_0040b72e
LAB_0040b70a:
0040b70a  81c206ffffff              ADD EDX,0xffffff06
0040b710  3bc2                      CMP EAX,EDX
0040b712  7f05                      JG LAB_0040b719
0040b714  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
0040b717  7e15                      JLE LAB_0040b72e
LAB_0040b719:
0040b719  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
0040b720  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b727  c681c800000000            MOV byte ptr [ECX + 0xc8],0x0
LAB_0040b72e:
0040b72e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b735  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b73c  7433                      JZ LAB_0040b771
0040b73e  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040b745  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b748  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b74b  50                        PUSH EAX
0040b74c  e88f7dffff                CALL FUN_004034e0  ; FUN_004034e0
0040b751  83c404                    ADD ESP,0x4
0040b754  3d96000000                CMP EAX,0x96
0040b759  7f34                      JG LAB_0040b78f
0040b75b  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040b75e  2b4a10                    SUB ECX,dword ptr [EDX + 0x10]
0040b761  51                        PUSH ECX
0040b762  e8797dffff                CALL FUN_004034e0  ; FUN_004034e0
0040b767  83c404                    ADD ESP,0x4
0040b76a  3df0000000                CMP EAX,0xf0
0040b76f  7f1e                      JG LAB_0040b78f
LAB_0040b771:
0040b771  6a11                      PUSH 0x11
0040b773  6a27                      PUSH 0x27
LAB_0040b775:
0040b775  e8f6b90000                CALL FUN_00417170  ; FUN_00417170
0040b77a  83c408                    ADD ESP,0x8
0040b77d  85c0                      TEST EAX,EAX
0040b77f  750e                      JNZ LAB_0040b78f
0040b781  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b788  c682d200000001            MOV byte ptr [EDX + 0xd2],0x1
LAB_0040b78f:
0040b78f  8b442414                  MOV EAX,dword ptr [ESP + local_4c]
0040b793  8b4c2420                  MOV ECX,dword ptr [ESP + local_40]
0040b797  8b542434                  MOV EDX,dword ptr [ESP + local_2c]
0040b79b  50                        PUSH EAX
0040b79c  8b442420                  MOV EAX,dword ptr [ESP + local_44]
0040b7a0  51                        PUSH ECX
0040b7a1  8b4c2418                  MOV ECX,dword ptr [ESP + local_50]
0040b7a5  52                        PUSH EDX
0040b7a6  8b542470                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040b7aa  50                        PUSH EAX
0040b7ab  51                        PUSH ECX
0040b7ac  57                        PUSH EDI
0040b7ad  52                        PUSH EDX
0040b7ae  8bce                      MOV ECX,ESI
0040b7b0  e83b7dffff                CALL FUN_004034f0  ; FUN_004034f0
LAB_0040b7b5:
0040b7b5  837c2464ff                CMP dword ptr [ESP + Stack[0x4]],-0x1
0040b7ba  0f8519040000              JNZ LAB_0040bbd9
0040b7c0  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b7c7  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b7ce  7437                      JZ LAB_0040b807
0040b7d0  8b54244c                  MOV EDX,dword ptr [ESP + local_14]
0040b7d4  8b949694010000            MOV EDX,dword ptr [ESI + EDX*0x4 + 0x194]
0040b7db  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b7de  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b7e1  50                        PUSH EAX
0040b7e2  e8f97cffff                CALL FUN_004034e0  ; FUN_004034e0
0040b7e7  83c404                    ADD ESP,0x4
0040b7ea  3d96000000                CMP EAX,0x96
0040b7ef  7f26                      JG LAB_0040b817
0040b7f1  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040b7f4  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040b7f7  50                        PUSH EAX
0040b7f8  e8e37cffff                CALL FUN_004034e0  ; FUN_004034e0
0040b7fd  83c404                    ADD ESP,0x4
0040b800  3df0000000                CMP EAX,0xf0
0040b805  7f10                      JG LAB_0040b817
LAB_0040b807:
0040b807  833d08f6440001            CMP dword ptr [DAT_0044f608],0x1  ; DAT_0044f608
0040b80e  7507                      JNZ LAB_0040b817
0040b810  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
LAB_0040b817:
0040b817  8bb4be94010000            MOV ESI,dword ptr [ESI + EDI*0x4 + 0x194]
0040b81e  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040b824  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0040b82a  83f807                    CMP EAX,0x7
0040b82d  0f8573030000              JNZ LAB_0040bba6
0040b833  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040b836  3dff000000                CMP EAX,0xff
0040b83b  0f8c98030000              JL LAB_0040bbd9
0040b841  3d05010000                CMP EAX,0x105
0040b846  e985030000                JMP LAB_0040bbd0
LAB_0040b84b:
0040b84b  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b852  8b1d04f64400              MOV EBX,dword ptr [DAT_0044f604]  ; DAT_0044f604
0040b858  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0040b85b  83c3e2                    ADD EBX,-0x1e
0040b85e  3bd3                      CMP EDX,EBX
0040b860  7e26                      JLE LAB_0040b888
0040b862  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b869  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
0040b870  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b877  5f                        POP EDI
0040b878  5e                        POP ESI
0040b879  5d                        POP EBP
0040b87a  c681c800000000            MOV byte ptr [ECX + 0xc8],0x0
0040b881  5b                        POP EBX
0040b882  83c450                    ADD ESP,0x50
0040b885  c20800                    RET 0x8
LAB_0040b888:
0040b888  83fa1e                    CMP EDX,0x1e
0040b88b  7d26                      JGE LAB_0040b8b3
0040b88d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b894  c682d000000001            MOV byte ptr [EDX + 0xd0],0x1
0040b89b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b8a2  5f                        POP EDI
0040b8a3  5e                        POP ESI
0040b8a4  5d                        POP EBP
0040b8a5  c680c900000000            MOV byte ptr [EAX + 0xc9],0x0
0040b8ac  5b                        POP EBX
0040b8ad  83c450                    ADD ESP,0x50
0040b8b0  c20800                    RET 0x8
LAB_0040b8b3:
0040b8b3  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
0040b8b6  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
0040b8b9  50                        PUSH EAX
0040b8ba  e8217cffff                CALL FUN_004034e0  ; FUN_004034e0
0040b8bf  83c404                    ADD ESP,0x4
0040b8c2  83f82d                    CMP EAX,0x2d
0040b8c5  7e19                      JLE LAB_0040b8e0
0040b8c7  8bc2                      MOV EAX,EDX
0040b8c9  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
0040b8cc  50                        PUSH EAX
0040b8cd  e80e7cffff                CALL FUN_004034e0  ; FUN_004034e0
0040b8d2  83c404                    ADD ESP,0x4
0040b8d5  3d5e010000                CMP EAX,0x15e
0040b8da  0f8ff9020000              JG LAB_0040bbd9
LAB_0040b8e0:
0040b8e0  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
0040b8e3  7e2e                      JLE LAB_0040b913
0040b8e5  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
0040b8ec  8b0d10f64400              MOV ECX,dword ptr [DAT_0044f610]  ; DAT_0044f610
0040b8f2  83c123                    ADD ECX,0x23
0040b8f5  51                        PUSH ECX
0040b8f6  6a18                      PUSH 0x18
0040b8f8  e873b80000                CALL FUN_00417170  ; FUN_00417170
0040b8fd  83c408                    ADD ESP,0x8
0040b900  85c0                      TEST EAX,EAX
0040b902  753a                      JNZ LAB_0040b93e
0040b904  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b90b  8882c8000000              MOV byte ptr [EDX + 0xc8],AL
0040b911  eb2b                      JMP LAB_0040b93e
LAB_0040b913:
0040b913  c681d000000001            MOV byte ptr [ECX + 0xd0],0x1
0040b91a  a110f64400                MOV EAX,[DAT_0044f610]  ; DAT_0044f610
0040b91f  83c023                    ADD EAX,0x23
0040b922  50                        PUSH EAX
0040b923  6a19                      PUSH 0x19
0040b925  e846b80000                CALL FUN_00417170  ; FUN_00417170
0040b92a  83c408                    ADD ESP,0x8
0040b92d  85c0                      TEST EAX,EAX
0040b92f  750d                      JNZ LAB_0040b93e
0040b931  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b938  8881c9000000              MOV byte ptr [ECX + 0xc9],AL
LAB_0040b93e:
0040b93e  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b945  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
0040b948  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
0040b94f  3b4718                    CMP EAX,dword ptr [EDI + 0x18]
0040b952  7c22                      JL LAB_0040b976
0040b954  8b4c245c                  MOV ECX,dword ptr [ESP + local_4]
0040b958  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0040b95e  69c990090000              IMUL ECX,ECX,0x990
0040b964  8b8c11b45dd404            MOV ECX,dword ptr [ECX + EDX*0x1 + 0x4d45db4]
0040b96b  83c10a                    ADD ECX,0xa
0040b96e  3bc1                      CMP EAX,ECX
0040b970  0f8db3f3ffff              JGE LAB_0040ad29
LAB_0040b976:
0040b976  c687ce00000001            MOV byte ptr [EDI + 0xce],0x1
0040b97d  5f                        POP EDI
0040b97e  5e                        POP ESI
0040b97f  5d                        POP EBP
0040b980  5b                        POP EBX
0040b981  83c450                    ADD ESP,0x50
0040b984  c20800                    RET 0x8
LAB_0040b987:
0040b987  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040b98e  83b90404000000            CMP dword ptr [ECX + 0x404],0x0
0040b995  744d                      JZ LAB_0040b9e4
0040b997  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b99e  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040b9a1  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040b9a4  50                        PUSH EAX
0040b9a5  e8367bffff                CALL FUN_004034e0  ; FUN_004034e0
0040b9aa  83c404                    ADD ESP,0x4
0040b9ad  3d96000000                CMP EAX,0x96
0040b9b2  7f16                      JG LAB_0040b9ca
0040b9b4  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040b9b7  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
0040b9ba  50                        PUSH EAX
0040b9bb  e8207bffff                CALL FUN_004034e0  ; FUN_004034e0
0040b9c0  83c404                    ADD ESP,0x4
0040b9c3  3df0000000                CMP EAX,0xf0
0040b9c8  7e1a                      JLE LAB_0040b9e4
LAB_0040b9ca:
0040b9ca  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0040b9d0  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0040b9d6  83f87a                    CMP EAX,0x7a
0040b9d9  7409                      JZ LAB_0040b9e4
0040b9db  83f87b                    CMP EAX,0x7b
0040b9de  0f856d010000              JNZ LAB_0040bb51
LAB_0040b9e4:
0040b9e4  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
0040b9eb  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0040b9ee  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040b9f1  8d5806                    LEA EBX,[EAX + 0x6]
0040b9f4  3bd3                      CMP EDX,EBX
0040b9f6  0f8e90000000              JLE LAB_0040ba8c
0040b9fc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ba03  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
0040ba0a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040ba11  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040ba14  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ba1b  05fa000000                ADD EAX,0xfa
0040ba20  394110                    CMP dword ptr [ECX + 0x10],EAX
0040ba23  7e26                      JLE LAB_0040ba4b
0040ba25  8b151cf64400              MOV EDX,dword ptr [DAT_0044f61c]  ; DAT_0044f61c
0040ba2b  83c203                    ADD EDX,0x3
0040ba2e  52                        PUSH EDX
0040ba2f  6a16                      PUSH 0x16
0040ba31  e83ab70000                CALL FUN_00417170  ; FUN_00417170
0040ba36  83c408                    ADD ESP,0x8
0040ba39  85c0                      TEST EAX,EAX
0040ba3b  750e                      JNZ LAB_0040ba4b
0040ba3d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ba44  c680c800000000            MOV byte ptr [EAX + 0xc8],0x0
LAB_0040ba4b:
0040ba4b  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040ba52  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0040ba55  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040ba5c  83c264                    ADD EDX,0x64
0040ba5f  395010                    CMP dword ptr [EAX + 0x10],EDX
0040ba62  0f8db7000000              JGE LAB_0040bb1f
0040ba68  837c241002                CMP dword ptr [ESP + local_50],0x2
0040ba6d  0f85ac000000              JNZ LAB_0040bb1f
0040ba73  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
0040ba7a  0f859f000000              JNZ LAB_0040bb1f
0040ba80  c680d000000001            MOV byte ptr [EAX + 0xd0],0x1
0040ba87  e993000000                JMP LAB_0040bb1f
LAB_0040ba8c:
0040ba8c  83c0fa                    ADD EAX,-0x6
0040ba8f  3bd0                      CMP EDX,EAX
0040ba91  0f8d88000000              JGE LAB_0040bb1f
0040ba97  833d08f6440000            CMP dword ptr [DAT_0044f608],0x0  ; DAT_0044f608
0040ba9e  7507                      JNZ LAB_0040baa7
0040baa0  c681d000000001            MOV byte ptr [ECX + 0xd0],0x1
LAB_0040baa7:
0040baa7  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
0040baae  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0040bab1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040bab8  81e9fa000000              SUB ECX,0xfa
0040babe  394a10                    CMP dword ptr [EDX + 0x10],ECX
0040bac1  7d2c                      JGE LAB_0040baef
0040bac3  a11cf64400                MOV EAX,[DAT_0044f61c]  ; DAT_0044f61c
0040bac8  83c003                    ADD EAX,0x3
0040bacb  50                        PUSH EAX
0040bacc  6a17                      PUSH 0x17
0040bace  e89db60000                CALL FUN_00417170  ; FUN_00417170
0040bad3  83c408                    ADD ESP,0x8
0040bad6  85c0                      TEST EAX,EAX
0040bad8  7515                      JNZ LAB_0040baef
0040bada  390508f64400              CMP dword ptr [DAT_0044f608],EAX  ; DAT_0044f608
0040bae0  750d                      JNZ LAB_0040baef
0040bae2  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040bae9  8881c9000000              MOV byte ptr [ECX + 0xc9],AL
LAB_0040baef:
0040baef  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040baf6  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
0040baf9  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040bb00  83e964                    SUB ECX,0x64
0040bb03  394810                    CMP dword ptr [EAX + 0x10],ECX
0040bb06  7e17                      JLE LAB_0040bb1f
0040bb08  837c241002                CMP dword ptr [ESP + local_50],0x2
0040bb0d  7510                      JNZ LAB_0040bb1f
0040bb0f  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0040bb16  7507                      JNZ LAB_0040bb1f
0040bb18  c680cf00000001            MOV byte ptr [EAX + 0xcf],0x1
LAB_0040bb1f:
0040bb1f  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040bb26  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
0040bb29  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040bb30  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
0040bb33  8d59fd                    LEA EBX,[ECX + -0x3]
0040bb36  3bd3                      CMP EDX,EBX
0040bb38  7d09                      JGE LAB_0040bb43
0040bb3a  c680ce00000001            MOV byte ptr [EAX + 0xce],0x1
0040bb41  eb0e                      JMP LAB_0040bb51
LAB_0040bb43:
0040bb43  83c103                    ADD ECX,0x3
0040bb46  3bd1                      CMP EDX,ECX
0040bb48  7e07                      JLE LAB_0040bb51
0040bb4a  c680cd00000001            MOV byte ptr [EAX + 0xcd],0x1
LAB_0040bb51:
0040bb51  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
0040bb58  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040bb5f  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0040bb62  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
0040bb65  50                        PUSH EAX
0040bb66  e87579ffff                CALL FUN_004034e0  ; FUN_004034e0
0040bb6b  83c404                    ADD ESP,0x4
0040bb6e  83f803                    CMP EAX,0x3
0040bb71  7f66                      JG LAB_0040bbd9
0040bb73  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0040bb76  2b4a10                    SUB ECX,dword ptr [EDX + 0x10]
0040bb79  51                        PUSH ECX
0040bb7a  e86179ffff                CALL FUN_004034e0  ; FUN_004034e0
0040bb7f  83c404                    ADD ESP,0x4
0040bb82  83f806                    CMP EAX,0x6
0040bb85  7f52                      JG LAB_0040bbd9
0040bb87  c682ca00000000            MOV byte ptr [EDX + 0xca],0x0
0040bb8e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040bb95  5f                        POP EDI
0040bb96  5e                        POP ESI
0040bb97  5d                        POP EBP
0040bb98  c680d100000001            MOV byte ptr [EAX + 0xd1],0x1
0040bb9f  5b                        POP EBX
0040bba0  83c450                    ADD ESP,0x50
0040bba3  c20800                    RET 0x8
LAB_0040bba6:
0040bba6  83f809                    CMP EAX,0x9
0040bba9  7511                      JNZ LAB_0040bbbc
0040bbab  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040bbae  3d18010000                CMP EAX,0x118
0040bbb3  7c24                      JL LAB_0040bbd9
0040bbb5  3d22010000                CMP EAX,0x122
0040bbba  eb14                      JMP LAB_0040bbd0
LAB_0040bbbc:
0040bbbc  83f820                    CMP EAX,0x20
0040bbbf  7518                      JNZ LAB_0040bbd9
0040bbc1  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040bbc4  3df0000000                CMP EAX,0xf0
0040bbc9  7c0e                      JL LAB_0040bbd9
0040bbcb  3df5000000                CMP EAX,0xf5
LAB_0040bbd0:
0040bbd0  7f07                      JG LAB_0040bbd9
0040bbd2  c686d300000001            MOV byte ptr [ESI + 0xd3],0x1
LAB_0040bbd9:
0040bbd9  5f                        POP EDI
LAB_0040bbda:
0040bbda  5e                        POP ESI
0040bbdb  5d                        POP EBP
0040bbdc  5b                        POP EBX
0040bbdd  83c450                    ADD ESP,0x50
0040bbe0  c20800                    RET 0x8
