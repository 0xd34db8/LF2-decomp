; Function: text_box (FUN_00423940)
; Entry: 0x00423940
; Size: 298 bytes

FUN_00423940:
00423940  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00423944  53                        PUSH EBX
00423945  55                        PUSH EBP
00423946  56                        PUSH ESI
00423947  8b742414                  MOV ESI,dword ptr [ESP + Stack[0x8]]
0042394b  33ed                      XOR EBP,EBP
0042394d  57                        PUSH EDI
0042394e  8b7c241c                  MOV EDI,dword ptr [ESP + Stack[0xc]]
00423952  33db                      XOR EBX,EBX
00423954  896c241c                  MOV dword ptr [ESP + Stack[0xc]],EBP
00423958  8d5001                    LEA EDX,[EAX + 0x1]
0042395b  eb03                      JMP LAB_00423960
LAB_00423960:
00423960  8a08                      MOV CL,byte ptr [EAX]
00423962  83c001                    ADD EAX,0x1
00423965  84c9                      TEST CL,CL
00423967  75f7                      JNZ LAB_00423960
00423969  2bc2                      SUB EAX,EDX
0042396b  85c0                      TEST EAX,EAX
0042396d  0f8ec9000000              JLE LAB_00423a3c
LAB_00423973:
00423973  8b4c2424                  MOV ECX,dword ptr [ESP + Stack[0x14]]
00423977  3be9                      CMP EBP,ECX
00423979  0f8dbd000000              JGE LAB_00423a3c
0042397f  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00423983  8b542414                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00423987  8a0410                    MOV AL,byte ptr [EAX + EDX*0x1]
0042398a  3c0a                      CMP AL,0xa
0042398c  7515                      JNZ LAB_004239a3
0042398e  83c1ff                    ADD ECX,-0x1
00423991  3be9                      CMP EBP,ECX
00423993  0f8da3000000              JGE LAB_00423a3c
00423999  83c710                    ADD EDI,0x10
0042399c  33db                      XOR EBX,EBX
0042399e  83c501                    ADD EBP,0x1
004239a1  eb6b                      JMP LAB_00423a0e
LAB_004239a3:
004239a3  8b4c2428                  MOV ECX,dword ptr [ESP + Stack[0x18]]
004239a7  83c301                    ADD EBX,0x1
004239aa  85c9                      TEST ECX,ECX
004239ac  750f                      JNZ LAB_004239bd
004239ae  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004239b4  51                        PUSH ECX
004239b5  8b0df4fa4400              MOV ECX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
004239bb  eb26                      JMP LAB_004239e3
LAB_004239bd:
004239bd  83f901                    CMP ECX,0x1
004239c0  750f                      JNZ LAB_004239d1
004239c2  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004239c8  51                        PUSH ECX
004239c9  8b0d88f84400              MOV ECX,dword ptr [DAT_0044f888]  ; DAT_0044f888
004239cf  eb12                      JMP LAB_004239e3
LAB_004239d1:
004239d1  83f902                    CMP ECX,0x2
004239d4  751c                      JNZ LAB_004239f2
004239d6  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004239dc  51                        PUSH ECX
004239dd  8b0dbcfc4400              MOV ECX,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
LAB_004239e3:
004239e3  6a00                      PUSH 0x0
004239e5  6a01                      PUSH 0x1
004239e7  0fbed0                    MOVSX EDX,AL
004239ea  52                        PUSH EDX
004239eb  57                        PUSH EDI
004239ec  56                        PUSH ESI
004239ed  e81eb60100                CALL FUN_0043f010  ; FUN_0043f010
LAB_004239f2:
004239f2  83c608                    ADD ESI,0x8
004239f5  3b5c2420                  CMP EBX,dword ptr [ESP + Stack[0x10]]
004239f9  7c17                      JL LAB_00423a12
004239fb  8b442424                  MOV EAX,dword ptr [ESP + Stack[0x14]]
004239ff  83c0ff                    ADD EAX,-0x1
00423a02  3be8                      CMP EBP,EAX
00423a04  7d31                      JGE LAB_00423a37
00423a06  33db                      XOR EBX,EBX
00423a08  83c501                    ADD EBP,0x1
00423a0b  83c710                    ADD EDI,0x10
LAB_00423a0e:
00423a0e  8b742418                  MOV ESI,dword ptr [ESP + Stack[0x8]]
LAB_00423a12:
00423a12  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00423a16  8344241c01                ADD dword ptr [ESP + Stack[0xc]],0x1
00423a1b  8d5001                    LEA EDX,[EAX + 0x1]
00423a1e  8bff                      MOV EDI,EDI
LAB_00423a20:
00423a20  8a08                      MOV CL,byte ptr [EAX]
00423a22  83c001                    ADD EAX,0x1
00423a25  84c9                      TEST CL,CL
00423a27  75f7                      JNZ LAB_00423a20
00423a29  2bc2                      SUB EAX,EDX
00423a2b  3944241c                  CMP dword ptr [ESP + Stack[0xc]],EAX
00423a2f  0f8c3effffff              JL LAB_00423973
00423a35  eb05                      JMP LAB_00423a3c
LAB_00423a37:
00423a37  8344241c01                ADD dword ptr [ESP + Stack[0xc]],0x1
LAB_00423a3c:
00423a3c  837c242c00                CMP dword ptr [ESP + Stack[0x1c]],0x0
00423a41  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0xc]]
00423a45  8b542414                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00423a49  c6041100                  MOV byte ptr [ECX + EDX*0x1],0x0
00423a4d  7419                      JZ LAB_00423a68
00423a4f  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00423a54  8b0df4fa4400              MOV ECX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
00423a5a  50                        PUSH EAX
00423a5b  6a00                      PUSH 0x0
00423a5d  6a01                      PUSH 0x1
00423a5f  6a5f                      PUSH 0x5f
00423a61  57                        PUSH EDI
00423a62  56                        PUSH ESI
00423a63  e8a8b50100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00423a68:
00423a68  5f                        POP EDI
00423a69  5e                        POP ESI
00423a6a  5d                        POP EBP
00423a6b  5b                        POP EBX
00423a6c  c3                        RET
