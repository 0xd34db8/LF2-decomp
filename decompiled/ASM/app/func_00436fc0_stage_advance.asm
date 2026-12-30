; Function: stage_advance (FUN_00436fc0)
; Entry: 0x00436fc0
; Size: 589 bytes

FUN_00436fc0:
00436fc0  55                        PUSH EBP
00436fc1  8bec                      MOV EBP,ESP
00436fc3  83e4f8                    AND ESP,0xfffffff8
00436fc6  83ec50                    SUB ESP,0x50
00436fc9  8305940b450001            ADD dword ptr [DAT_00450b94],0x1  ; DAT_00450b94
00436fd0  53                        PUSH EBX
00436fd1  33db                      XOR EBX,EBX
00436fd3  55                        PUSH EBP
00436fd4  56                        PUSH ESI
00436fd5  83c8ff                    OR EAX,0xffffffff
00436fd8  57                        PUSH EDI
00436fd9  8bf9                      MOV EDI,ECX
00436fdb  895c2410                  MOV dword ptr [ESP + local_58],EBX
00436fdf  895c2414                  MOV dword ptr [ESP + local_54],EBX
00436fe3  895c2418                  MOV dword ptr [ESP + local_50],EBX
00436fe7  895c241c                  MOV dword ptr [ESP + local_4c],EBX
00436feb  895c2420                  MOV dword ptr [ESP + local_48],EBX
00436fef  895c2424                  MOV dword ptr [ESP + local_44],EBX
00436ff3  895c2428                  MOV dword ptr [ESP + local_40],EBX
00436ff7  895c242c                  MOV dword ptr [ESP + local_3c],EBX
00436ffb  895c2430                  MOV dword ptr [ESP + local_38],EBX
00436fff  895c2434                  MOV dword ptr [ESP + local_34],EBX
00437003  895c2438                  MOV dword ptr [ESP + local_30],EBX
00437007  895c243c                  MOV dword ptr [ESP + local_2c],EBX
0043700b  895c2440                  MOV dword ptr [ESP + local_28],EBX
0043700f  895c2444                  MOV dword ptr [ESP + local_24],EBX
00437013  895c2448                  MOV dword ptr [ESP + local_20],EBX
00437017  895c244c                  MOV dword ptr [ESP + local_1c],EBX
0043701b  895c2450                  MOV dword ptr [ESP + local_18],EBX
0043701f  895c2454                  MOV dword ptr [ESP + local_14],EBX
00437023  895c2458                  MOV dword ptr [ESP + local_10],EBX
00437027  895c245c                  MOV dword ptr [ESP + local_c],EBX
0043702b  c7059c0b450046000000      MOV dword ptr [DAT_00450b9c],0x46  ; DAT_00450b9c
00437035  891da80b4500              MOV dword ptr [DAT_00450ba8],EBX  ; DAT_00450ba8
0043703b  891dac0b4500              MOV dword ptr [DAT_00450bac],EBX  ; DAT_00450bac
00437041  a36cfb4400                MOV [DAT_0044fb6c],EAX  ; DAT_0044fb6c
00437046  a380f84400                MOV [DAT_0044f880],EAX  ; DAT_0044f880
0043704b  891dc80b4500              MOV dword ptr [DAT_00450bc8],EBX  ; DAT_00450bc8
00437051  891dc40b4500              MOV dword ptr [DAT_00450bc4],EBX  ; DAT_00450bc4
00437057  33ed                      XOR EBP,EBP
00437059  8db794010000              LEA ESI,[EDI + 0x194]
0043705f  90                        NOP
LAB_00437060:
00437060  385c2f04                  CMP byte ptr [EDI + EBP*0x1 + 0x4],BL
00437064  0f84fc000000              JZ LAB_00437166
0043706a  8b06                      MOV EAX,dword ptr [ESI]
0043706c  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00437072  3999f8060000              CMP dword ptr [ECX + 0x6f8],EBX
00437078  0f85e8000000              JNZ LAB_00437166
0043707e  6a1e                      PUSH 0x1e
00437080  680d010000                PUSH 0x10d
00437085  e8e600feff                CALL FUN_00417170  ; FUN_00417170
0043708a  8b16                      MOV EDX,dword ptr [ESI]
0043708c  83c032                    ADD EAX,0x32
0043708f  894210                    MOV dword ptr [EDX + 0x10],EAX
00437092  8b06                      MOV EAX,dword ptr [ESI]
00437094  db4010                    FILD dword ptr [EAX + 0x10]
00437097  83c408                    ADD ESP,0x8
0043709a  dd5858                    FSTP double ptr [EAX + 0x58]
0043709d  8b0d300c4500              MOV ECX,dword ptr [DAT_00450c30]  ; DAT_00450c30
004370a3  8b06                      MOV EAX,dword ptr [ESI]
004370a5  83c102                    ADD ECX,0x2
004370a8  6bc932                    IMUL ECX,ECX,0x32
004370ab  018800030000              ADD dword ptr [EAX + 0x300],ECX
004370b1  8b06                      MOV EAX,dword ptr [ESI]
004370b3  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
004370b9  3b9004030000              CMP EDX,dword ptr [EAX + 0x304]
004370bf  7e0c                      JLE LAB_004370cd
004370c1  8b8804030000              MOV ECX,dword ptr [EAX + 0x304]
004370c7  898800030000              MOV dword ptr [EAX + 0x300],ECX
LAB_004370cd:
004370cd  8b06                      MOV EAX,dword ptr [ESI]
004370cf  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
004370d5  8990fc020000              MOV dword ptr [EAX + 0x2fc],EDX
004370db  8b06                      MOV EAX,dword ptr [ESI]
004370dd  c78008030000f4010000      MOV dword ptr [EAX + 0x308],0x1f4
004370e7  8b0e                      MOV ECX,dword ptr [ESI]
004370e9  83797009                  CMP dword ptr [ECX + 0x70],0x9
004370ed  7c0b                      JL LAB_004370fa
004370ef  8bc1                      MOV EAX,ECX
004370f1  8378700b                  CMP dword ptr [EAX + 0x70],0xb
004370f5  7f03                      JG LAB_004370fa
004370f7  895870                    MOV dword ptr [EAX + 0x70],EBX
LAB_004370fa:
004370fa  8b0e                      MOV ECX,dword ptr [ESI]
004370fc  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
004370ff  83f810                    CMP EAX,0x10
00437102  7c0c                      JL LAB_00437110
00437104  83f812                    CMP EAX,0x12
00437107  7f07                      JG LAB_00437110
00437109  c741700c000000            MOV dword ptr [ECX + 0x70],0xc
LAB_00437110:
00437110  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
00437116  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
0043711c  69d290090000              IMUL EDX,EDX,0x990
00437122  8b8c10b85dd404            MOV ECX,dword ptr [EAX + EDX*0x1 + 0x4d45db8]
00437129  2b8c10b45dd404            SUB ECX,dword ptr [EAX + EDX*0x1 + 0x4d45db4]
00437130  03c2                      ADD EAX,EDX
00437132  51                        PUSH ECX
00437133  680e010000                PUSH 0x10e
00437138  e83300feff                CALL FUN_00417170  ; FUN_00417170
0043713d  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
00437143  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
00437149  69d290090000              IMUL EDX,EDX,0x990
0043714f  83c408                    ADD ESP,0x8
00437152  03840ab45dd404            ADD EAX,dword ptr [EDX + ECX*0x1 + 0x4d45db4]
00437159  8b16                      MOV EDX,dword ptr [ESI]
0043715b  894218                    MOV dword ptr [EDX + 0x18],EAX
0043715e  8b06                      MOV EAX,dword ptr [ESI]
00437160  db4018                    FILD dword ptr [EAX + 0x18]
00437163  dd5868                    FSTP double ptr [EAX + 0x68]
LAB_00437166:
00437166  83c501                    ADD EBP,0x1
00437169  83c604                    ADD ESI,0x4
0043716c  81fd90010000              CMP EBP,0x190
00437172  0f8ce8feffff              JL LAB_00437060
00437178  8d8794010000              LEA EAX,[EDI + 0x194]
0043717e  b990010000                MOV ECX,0x190
00437183  ba18fcffff                MOV EDX,0xfffffc18
00437188  eb06                      JMP LAB_00437190
LAB_00437190:
00437190  8b30                      MOV ESI,dword ptr [EAX]
00437192  8996fc030000              MOV dword ptr [ESI + 0x3fc],EDX
00437198  8b30                      MOV ESI,dword ptr [EAX]
0043719a  83c004                    ADD EAX,0x4
0043719d  83e901                    SUB ECX,0x1
004371a0  899600040000              MOV dword ptr [ESI + 0x400],EDX
004371a6  75e8                      JNZ LAB_00437190
004371a8  8d7718                    LEA ESI,[EDI + 0x18]
004371ab  8d97e4010000              LEA EDX,[EDI + 0x1e4]
004371b1  bf7c010000                MOV EDI,0x17c
004371b6  8d6902                    LEA EBP,[ECX + 0x2]
004371b9  8da42400000000            LEA ESP,[ESP]
LAB_004371c0:
004371c0  381e                      CMP byte ptr [ESI],BL
004371c2  7418                      JZ LAB_004371dc
004371c4  8b02                      MOV EAX,dword ptr [EDX]
004371c6  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004371cc  3999f8060000              CMP dword ptr [ECX + 0x6f8],EBX
004371d2  7e08                      JLE LAB_004371dc
004371d4  399898000000              CMP dword ptr [EAX + 0x98],EBX
004371da  7d22                      JGE LAB_004371fe
LAB_004371dc:
004371dc  8b0a                      MOV ECX,dword ptr [EDX]
004371de  8b81f4020000              MOV EAX,dword ptr [ECX + 0x2f4]
004371e4  3bc3                      CMP EAX,EBX
004371e6  7c18                      JL LAB_00437200
004371e8  83f814                    CMP EAX,0x14
004371eb  7d13                      JGE LAB_00437200
004371ed  396c8410                  CMP dword ptr [ESP + EAX*0x4 + 0x10],EBP
004371f1  7d0b                      JGE LAB_004371fe
004371f3  8344841001                ADD dword ptr [ESP + EAX*0x4 + 0x10],0x1
004371f8  8d448410                  LEA EAX,[ESP + EAX*0x4 + 0x10]
004371fc  eb02                      JMP LAB_00437200
LAB_004371fe:
004371fe  881e                      MOV byte ptr [ESI],BL
LAB_00437200:
00437200  83c204                    ADD EDX,0x4
00437203  83c601                    ADD ESI,0x1
00437206  83ef01                    SUB EDI,0x1
00437209  75b5                      JNZ LAB_004371c0
0043720b  5f                        POP EDI
0043720c  5e                        POP ESI
0043720d  5d                        POP EBP
0043720e  5b                        POP EBX
0043720f  8be5                      MOV ESP,EBP
00437211  5d                        POP EBP
00437212  c3                        RET
