; Function: volume_adjust (FUN_00402810)
; Entry: 0x00402810
; Size: 132 bytes

FUN_00402810:
00402810  a100d04400                MOV EAX,[DAT_0044d000]  ; DAT_0044d000
00402815  03442404                  ADD EAX,dword ptr [ESP + Stack[0x4]]
00402819  83f864                    CMP EAX,0x64
0040281c  a300d04400                MOV [DAT_0044d000],EAX  ; DAT_0044d000
00402821  7e07                      JLE LAB_0040282a
00402823  b864000000                MOV EAX,0x64
00402828  eb06                      JMP LAB_00402830
LAB_0040282a:
0040282a  85c0                      TEST EAX,EAX
0040282c  7d07                      JGE LAB_00402835
0040282e  33c0                      XOR EAX,EAX
LAB_00402830:
00402830  a300d04400                MOV [DAT_0044d000],EAX  ; DAT_0044d000
LAB_00402835:
00402835  53                        PUSH EBX
00402836  56                        PUSH ESI
00402837  57                        PUSH EDI
00402838  50                        PUSH EAX
00402839  e8f2f6ffff                CALL FUN_00401f30  ; FUN_00401f30
0040283e  83c404                    ADD ESP,0x4
00402841  bf0c564500                MOV EDI,DAT_0045560c  ; DAT_0045560c
LAB_00402846:
00402846  a100d04400                MOV EAX,[DAT_0044d000]  ; DAT_0044d000
0040284b  85c0                      TEST EAX,EAX
0040284d  7e27                      JLE LAB_00402876
0040284f  8d489c                    LEA ECX,[EAX + -0x64]
00402852  8b37                      MOV ESI,dword ptr [EDI]  ; DAT_0045560c, DAT_00455610
00402854  69c9d80e0000              IMUL ECX,ECX,0xed8
0040285a  8b1e                      MOV EBX,dword ptr [ESI]
0040285c  b81f85eb51                MOV EAX,0x51eb851f
00402861  f7e9                      IMUL ECX
00402863  8b4b3c                    MOV ECX,dword ptr [EBX + 0x3c]
00402866  c1fa05                    SAR EDX,0x5
00402869  8bc2                      MOV EAX,EDX
0040286b  c1e81f                    SHR EAX,0x1f
0040286e  03c2                      ADD EAX,EDX
00402870  50                        PUSH EAX
00402871  56                        PUSH ESI
00402872  ffd1                      CALL ECX
00402874  eb0f                      JMP LAB_00402885
LAB_00402876:
00402876  8b07                      MOV EAX,dword ptr [EDI]  ; DAT_00455610
00402878  8b10                      MOV EDX,dword ptr [EAX]
0040287a  68f0d8ffff                PUSH 0xffffd8f0
0040287f  50                        PUSH EAX
00402880  8b423c                    MOV EAX,dword ptr [EDX + 0x3c]
00402883  ffd0                      CALL EAX
LAB_00402885:
00402885  83c704                    ADD EDI,0x4
00402888  81ff20564500              CMP EDI,DAT_00455620  ; DAT_00455620
0040288e  7cb6                      JL LAB_00402846
00402890  5f                        POP EDI
00402891  5e                        POP ESI
00402892  5b                        POP EBX
00402893  c3                        RET
