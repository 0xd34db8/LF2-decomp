; Function: battle_mode_hud (FUN_0043a860)
; Entry: 0x0043a860
; Size: 2918 bytes

FUN_0043a860:
0043a860  55                        PUSH EBP
0043a861  8bec                      MOV EBP,ESP
0043a863  83e4f8                    AND ESP,0xfffffff8
0043a866  81ec9c000000              SUB ESP,0x9c
0043a86c  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043a871  33c4                      XOR EAX,ESP
0043a873  89842498000000            MOV dword ptr [ESP + local_c],EAX
0043a87a  53                        PUSH EBX
0043a87b  33db                      XOR EBX,EBX
0043a87d  56                        PUSH ESI
0043a87e  8bf1                      MOV ESI,ECX
0043a880  8d8694010000              LEA EAX,[ESI + 0x194]
0043a886  57                        PUSH EDI
0043a887  895c2438                  MOV dword ptr [ESP + local_78],EBX
0043a88b  895c243c                  MOV dword ptr [ESP + local_74],EBX
0043a88f  895c2440                  MOV dword ptr [ESP + local_70],EBX
0043a893  895c2444                  MOV dword ptr [ESP + local_6c],EBX
0043a897  895c2448                  MOV dword ptr [ESP + local_68],EBX
0043a89b  895c244c                  MOV dword ptr [ESP + local_64],EBX
0043a89f  895c2450                  MOV dword ptr [ESP + local_60],EBX
0043a8a3  895c2454                  MOV dword ptr [ESP + local_5c],EBX
0043a8a7  895c2458                  MOV dword ptr [ESP + local_58],EBX
0043a8ab  895c245c                  MOV dword ptr [ESP + local_54],EBX
0043a8af  895c2460                  MOV dword ptr [ESP + local_50],EBX
0043a8b3  895c2464                  MOV dword ptr [ESP + local_4c],EBX
0043a8b7  895c2468                  MOV dword ptr [ESP + local_48],EBX
0043a8bb  895c246c                  MOV dword ptr [ESP + local_44],EBX
0043a8bf  895c2470                  MOV dword ptr [ESP + local_40],EBX
0043a8c3  895c2474                  MOV dword ptr [ESP + local_3c],EBX
0043a8c7  895c2478                  MOV dword ptr [ESP + local_38],EBX
0043a8cb  895c247c                  MOV dword ptr [ESP + local_34],EBX
0043a8cf  899c2480000000            MOV dword ptr [ESP + local_30],EBX
0043a8d6  899c2484000000            MOV dword ptr [ESP + local_2c],EBX
0043a8dd  899c2488000000            MOV dword ptr [ESP + local_28],EBX
0043a8e4  899c248c000000            MOV dword ptr [ESP + local_24],EBX
0043a8eb  895c2420                  MOV dword ptr [ESP + local_90],EBX
0043a8ef  895c2424                  MOV dword ptr [ESP + local_8c],EBX
0043a8f3  895c2428                  MOV dword ptr [ESP + local_88],EBX
0043a8f7  895c242c                  MOV dword ptr [ESP + local_84],EBX
0043a8fb  895c2430                  MOV dword ptr [ESP + local_80],EBX
0043a8ff  895c2434                  MOV dword ptr [ESP + local_7c],EBX
0043a903  895c2410                  MOV dword ptr [ESP + local_a0],EBX
0043a907  89442418                  MOV dword ptr [ESP + local_98],EAX
0043a90b  eb03                      JMP LAB_0043a910
LAB_0043a910:
0043a910  8b4c2410                  MOV ECX,dword ptr [ESP + local_a0]
0043a914  807c0e0400                CMP byte ptr [ESI + ECX*0x1 + 0x4],0x0
0043a919  0f84bd000000              JZ LAB_0043a9dc
0043a91f  8b542418                  MOV EDX,dword ptr [ESP + local_98]
0043a923  8b02                      MOV EAX,dword ptr [EDX]
0043a925  89442414                  MOV dword ptr [ESP + local_9c],EAX
0043a929  8b8044030000              MOV EAX,dword ptr [EAX + 0x344]
0043a92f  3bc3                      CMP EAX,EBX
0043a931  7e6e                      JLE LAB_0043a9a1
0043a933  83f803                    CMP EAX,0x3
0043a936  7d69                      JGE LAB_0043a9a1
0043a938  83f914                    CMP ECX,0x14
0043a93b  7c64                      JL LAB_0043a9a1
0043a93d  8bc2                      MOV EAX,EDX
0043a93f  8b00                      MOV EAX,dword ptr [EAX]
0043a941  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043a947  8b9044030000              MOV EDX,dword ptr [EAX + 0x344]
0043a94d  8bb9f4060000              MOV EDI,dword ptr [ECX + 0x6f4]
0043a953  8d47e2                    LEA EAX,[EDI + -0x1e]
0043a956  83ea01                    SUB EDX,0x1
0043a959  83f809                    CMP EAX,0x9
0043a95c  7705                      JA LAB_0043a963
0043a95e  83ff26                    CMP EDI,0x26
0043a961  750a                      JNZ LAB_0043a96d
LAB_0043a963:
0043a963  83ff7a                    CMP EDI,0x7a
0043a966  7405                      JZ LAB_0043a96d
0043a968  83ff7b                    CMP EDI,0x7b
0043a96b  7534                      JNZ LAB_0043a9a1
LAB_0043a96d:
0043a96d  33c9                      XOR ECX,ECX
0043a96f  391d7cd34400              CMP dword ptr [DAT_0044d37c],EBX  ; DAT_0044d37c
0043a975  7e2a                      JLE LAB_0043a9a1
LAB_0043a977:
0043a977  393c8d50d34400            CMP dword ptr [ECX*0x4 + DAT_0044d350],EDI  ; DAT_0044d350, DAT_0044d354
0043a97e  7516                      JNZ LAB_0043a996
0043a980  8bc2                      MOV EAX,EDX
0043a982  0faf057cd34400            IMUL EAX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043a989  03c1                      ADD EAX,ECX
0043a98b  8344843801                ADD dword ptr [ESP + EAX*0x4 + 0x38],0x1
0043a990  8d448438                  LEA EAX,[ESP + EAX*0x4 + 0x38]
0043a994  33db                      XOR EBX,EBX
LAB_0043a996:
0043a996  83c101                    ADD ECX,0x1
0043a999  3b0d7cd34400              CMP ECX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043a99f  7cd6                      JL LAB_0043a977
LAB_0043a9a1:
0043a9a1  8b4c2414                  MOV ECX,dword ptr [ESP + local_9c]
0043a9a5  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0043a9ab  399af8060000              CMP dword ptr [EDX + 0x6f8],EBX
0043a9b1  7529                      JNZ LAB_0043a9dc
0043a9b3  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
0043a9b9  3bc3                      CMP EAX,EBX
0043a9bb  7e1f                      JLE LAB_0043a9dc
0043a9bd  ba01000000                MOV EDX,0x1
0043a9c2  399164030000              CMP dword ptr [ECX + 0x364],EDX
0043a9c8  750a                      JNZ LAB_0043a9d4
0043a9ca  01542420                  ADD dword ptr [ESP + local_90],EDX
0043a9ce  01442428                  ADD dword ptr [ESP + local_88],EAX
0043a9d2  eb08                      JMP LAB_0043a9dc
LAB_0043a9d4:
0043a9d4  01542424                  ADD dword ptr [ESP + local_8c],EDX
0043a9d8  0144242c                  ADD dword ptr [ESP + local_84],EAX
LAB_0043a9dc:
0043a9dc  8b442410                  MOV EAX,dword ptr [ESP + local_a0]
0043a9e0  8344241804                ADD dword ptr [ESP + local_98],0x4
0043a9e5  83c001                    ADD EAX,0x1
0043a9e8  3d90010000                CMP EAX,0x190
0043a9ed  89442410                  MOV dword ptr [ESP + local_a0],EAX
0043a9f1  0f8c19ffffff              JL LAB_0043a910
0043a9f7  391d7cd34400              CMP dword ptr [DAT_0044d37c],EBX  ; DAT_0044d37c
0043a9fd  895c2410                  MOV dword ptr [ESP + local_a0],EBX
0043aa01  0f8cfb030000              JL LAB_0043ae02
0043aa07  eb07                      JMP LAB_0043aa10
LAB_0043aa10:
0043aa10  833d7cd3440000            CMP dword ptr [DAT_0044d37c],0x0  ; DAT_0044d37c
0043aa17  c744241800000000          MOV dword ptr [ESP + local_98],0x0
0043aa1f  0f8ec5030000              JLE LAB_0043adea
0043aa25  8b5c2410                  MOV EBX,dword ptr [ESP + local_a0]
0043aa29  03db                      ADD EBX,EBX
0043aa2b  03db                      ADD EBX,EBX
0043aa2d  895c2414                  MOV dword ptr [ESP + local_9c],EBX
LAB_0043aa31:
0043aa31  83bba8d6440000            CMP dword ptr [EBX + DAT_0044d6a8],0x0  ; DAT_0044d6a8, DAT_0044d6ac
0043aa38  0f8e8e030000              JLE LAB_0043adcc
0043aa3e  8b8300d74400              MOV EAX,dword ptr [EBX + DAT_0044d700]  ; DAT_0044d700, DAT_0044d704
0043aa44  3b441c38                  CMP EAX,dword ptr [ESP + EBX*0x1 + 0x38]
0043aa48  0f8e7e030000              JLE LAB_0043adcc
0043aa4e  bf14000000                MOV EDI,0x14
LAB_0043aa53:
0043aa53  807c3e0400                CMP byte ptr [ESI + EDI*0x1 + 0x4],0x0
0043aa58  7410                      JZ LAB_0043aa6a
0043aa5a  83c701                    ADD EDI,0x1
0043aa5d  81ff90010000              CMP EDI,0x190
0043aa63  7cee                      JL LAB_0043aa53
0043aa65  e962030000                JMP LAB_0043adcc
LAB_0043aa6a:
0043aa6a  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0043aa70  8b918023d804              MOV EDX,dword ptr [ECX + 0x4d82380]
0043aa76  33c0                      XOR EAX,EAX
0043aa78  85d2                      TEST EDX,EDX
0043aa7a  8954241c                  MOV dword ptr [ESP + local_94],EDX
0043aa7e  0f8e48030000              JLE LAB_0043adcc
0043aa84  8b542418                  MOV EDX,dword ptr [ESP + local_98]
0043aa88  8b149550d34400            MOV EDX,dword ptr [EDX*0x4 + DAT_0044d350]  ; DAT_0044d350
0043aa8f  90                        NOP
LAB_0043aa90:
0043aa90  8b19                      MOV EBX,dword ptr [ECX]
0043aa92  3993f4060000              CMP dword ptr [EBX + 0x6f4],EDX
0043aa98  7411                      JZ LAB_0043aaab
0043aa9a  83c001                    ADD EAX,0x1
0043aa9d  83c104                    ADD ECX,0x4
0043aaa0  3b44241c                  CMP EAX,dword ptr [ESP + local_94]
0043aaa4  7cea                      JL LAB_0043aa90
0043aaa6  e91d030000                JMP LAB_0043adc8
LAB_0043aaab:
0043aaab  c6443e0401                MOV byte ptr [ESI + EDI*0x1 + 0x4],0x1
0043aab0  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0043aab6  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
0043aab9  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
0043aac0  8bcb                      MOV ECX,EBX
0043aac2  8954241c                  MOV dword ptr [ESP + local_94],EDX
0043aac6  e805b7fcff                CALL FUN_004061d0  ; FUN_004061d0
0043aacb  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
0043aad1  8b44241c                  MOV EAX,dword ptr [ESP + local_94]
0043aad5  898368030000              MOV dword ptr [EBX + 0x368],EAX
0043aadb  8b8090000000              MOV EAX,dword ptr [EAX + 0x90]
0043aae1  dd5b58                    FSTP double ptr [EBX + 0x58]
0043aae4  d9ee                      FLDZ
0043aae6  89831c030000              MOV dword ptr [EBX + 0x31c],EAX
0043aaec  dd5b60                    FSTP double ptr [EBX + 0x60]
0043aaef  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0043aaf5  dd5b68                    FSTP double ptr [EBX + 0x68]
0043aaf8  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043aafe  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0043ab04  69c990090000              IMUL ECX,ECX,0x990
0043ab0a  8d0411                    LEA EAX,[ECX + EDX*0x1]
0043ab0d  8b88b85dd404              MOV ECX,dword ptr [EAX + 0x4d45db8]
0043ab13  2b88b45dd404              SUB ECX,dword ptr [EAX + 0x4d45db4]
0043ab19  51                        PUSH ECX
0043ab1a  6828010000                PUSH 0x128
0043ab1f  e84cc6fdff                CALL FUN_00417170  ; FUN_00417170
0043ab24  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043ab2a  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0043ab30  69d290090000              IMUL EDX,EDX,0x990
0043ab36  03840ab45dd404            ADD EAX,dword ptr [EDX + ECX*0x1 + 0x4d45db4]
0043ab3d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ab44  894218                    MOV dword ptr [EDX + 0x18],EAX
0043ab47  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ab4e  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043ab54  83c408                    ADD ESP,0x8
0043ab57  837c241000                CMP dword ptr [ESP + local_a0],0x0
0043ab5c  7518                      JNZ LAB_0043ab76
0043ab5e  8b91f8060000              MOV EDX,dword ptr [ECX + 0x6f8]
0043ab64  f7da                      NEG EDX
0043ab66  1bd2                      SBB EDX,EDX
0043ab68  81e296000000              AND EDX,0x96
0043ab6e  83c29c                    ADD EDX,-0x64
0043ab71  895010                    MOV dword ptr [EAX + 0x10],EDX
0043ab74  eb49                      JMP LAB_0043abbf
LAB_0043ab76:
0043ab76  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0043ab7d  7521                      JNZ LAB_0043aba0
0043ab7f  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043ab85  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0043ab8b  69d290090000              IMUL EDX,EDX,0x990
0043ab91  8b940ab05dd404            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x4d45db0]
0043ab98  83c264                    ADD EDX,0x64
0043ab9b  895010                    MOV dword ptr [EAX + 0x10],EDX
0043ab9e  eb1f                      JMP LAB_0043abbf
LAB_0043aba0:
0043aba0  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043aba6  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0043abac  69c990090000              IMUL ECX,ECX,0x990
0043abb2  8b8c11b05dd404            MOV ECX,dword ptr [ECX + EDX*0x1 + 0x4d45db0]
0043abb9  83e932                    SUB ECX,0x32
0043abbc  894810                    MOV dword ptr [EAX + 0x10],ECX
LAB_0043abbf:
0043abbf  837c241000                CMP dword ptr [ESP + local_a0],0x0
0043abc4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043abcb  db4010                    FILD dword ptr [EAX + 0x10]
0043abce  8b542418                  MOV EDX,dword ptr [ESP + local_98]
0043abd2  dd5858                    FSTP double ptr [EAX + 0x58]
0043abd5  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043abdc  db4018                    FILD dword ptr [EAX + 0x18]
0043abdf  dd5868                    FSTP double ptr [EAX + 0x68]
0043abe2  8b0c9550d34400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d350]  ; DAT_0044d350
0043abe9  b8f4010000                MOV EAX,0x1f4
0043abee  7538                      JNZ LAB_0043ac28
0043abf0  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043abf7  8b9a68030000              MOV EBX,dword ptr [EDX + 0x368]
0043abfd  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
0043ac04  7522                      JNZ LAB_0043ac28
0043ac06  83f925                    CMP ECX,0x25
0043ac09  c782180300008c000000      MOV dword ptr [EDX + 0x318],0x8c
0043ac13  7513                      JNZ LAB_0043ac28
0043ac15  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ac1c  c7801803000072000000      MOV dword ptr [EAX + 0x318],0x72
0043ac26  eb1b                      JMP LAB_0043ac43
LAB_0043ac28:
0043ac28  83f924                    CMP ECX,0x24
0043ac2b  7507                      JNZ LAB_0043ac34
0043ac2d  b8fa000000                MOV EAX,0xfa
0043ac32  eb46                      JMP LAB_0043ac7a
LAB_0043ac34:
0043ac34  83f925                    CMP ECX,0x25
0043ac37  740a                      JZ LAB_0043ac43
0043ac39  83f923                    CMP ECX,0x23
0043ac3c  7405                      JZ LAB_0043ac43
0043ac3e  83f920                    CMP ECX,0x20
0043ac41  7505                      JNZ LAB_0043ac48
LAB_0043ac43:
0043ac43  b8c8000000                MOV EAX,0xc8
LAB_0043ac48:
0043ac48  83f927                    CMP ECX,0x27
0043ac4b  7405                      JZ LAB_0043ac52
0043ac4d  83f921                    CMP ECX,0x21
0043ac50  7505                      JNZ LAB_0043ac57
LAB_0043ac52:
0043ac52  b896000000                MOV EAX,0x96
LAB_0043ac57:
0043ac57  83f922                    CMP ECX,0x22
0043ac5a  7505                      JNZ LAB_0043ac61
0043ac5c  8d4142                    LEA EAX,[ECX + 0x42]
0043ac5f  eb19                      JMP LAB_0043ac7a
LAB_0043ac61:
0043ac61  83f91f                    CMP ECX,0x1f
0043ac64  7405                      JZ LAB_0043ac6b
0043ac66  83f91e                    CMP ECX,0x1e
0043ac69  7505                      JNZ LAB_0043ac70
LAB_0043ac6b:
0043ac6b  b832000000                MOV EAX,0x32
LAB_0043ac70:
0043ac70  83f97a                    CMP ECX,0x7a
0043ac73  7505                      JNZ LAB_0043ac7a
0043ac75  b8c8000000                MOV EAX,0xc8
LAB_0043ac7a:
0043ac7a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ac81  c78108030000f4010000      MOV dword ptr [ECX + 0x308],0x1f4
0043ac8b  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ac92  898200030000              MOV dword ptr [EDX + 0x300],EAX
0043ac98  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ac9f  8981fc020000              MOV dword ptr [ECX + 0x2fc],EAX
0043aca5  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043acac  898204030000              MOV dword ptr [EDX + 0x304],EAX
0043acb2  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043acb9  89b854030000              MOV dword ptr [EAX + 0x354],EDI
0043acbf  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043acc6  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0043accc  8b89f8060000              MOV ECX,dword ptr [ECX + 0x6f8]
0043acd2  33d2                      XOR EDX,EDX
0043acd4  3bca                      CMP ECX,EDX
0043acd6  7450                      JZ LAB_0043ad28
0043acd8  83f905                    CMP ECX,0x5
0043acdb  744b                      JZ LAB_0043ad28
0043acdd  895008                    MOV dword ptr [EAX + 0x8],EDX
0043ace0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ace7  899064030000              MOV dword ptr [EAX + 0x364],EDX
0043aced  8b442410                  MOV EAX,dword ptr [ESP + local_a0]
0043acf1  99                        CDQ
0043acf2  f73d7cd34400              IDIV dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043acf8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0043acff  83c001                    ADD EAX,0x1
0043ad02  898144030000              MOV dword ptr [ECX + 0x344],EAX
0043ad08  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ad0f  c74214d4feffff            MOV dword ptr [EDX + 0x14],0xfffffed4
0043ad16  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
0043ad1d  db4714                    FILD dword ptr [EDI + 0x14]
0043ad20  dd5f60                    FSTP double ptr [EDI + 0x60]
0043ad23  e995000000                JMP LAB_0043adbd
LAB_0043ad28:
0043ad28  c7400814000000            MOV dword ptr [EAX + 0x8],0x14
0043ad2f  8b1524d04400              MOV EDX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043ad35  8b86d4070000              MOV EAX,dword ptr [ESI + 0x7d4]
0043ad3b  69d290090000              IMUL EDX,EDX,0x990
0043ad41  8b8402b05dd404            MOV EAX,dword ptr [EDX + EAX*0x1 + 0x4d45db0]
0043ad48  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ad4f  99                        CDQ
0043ad50  2bc2                      SUB EAX,EDX
0043ad52  d1f8                      SAR EAX,0x1
0043ad54  394110                    CMP dword ptr [ECX + 0x10],EAX
0043ad57  0f9fc0                    SETG AL
0043ad5a  888180000000              MOV byte ptr [ECX + 0x80],AL
0043ad60  8b4c2410                  MOV ECX,dword ptr [ESP + local_a0]
0043ad64  8bc1                      MOV EAX,ECX
0043ad66  99                        CDQ
0043ad67  f73d7cd34400              IDIV dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043ad6d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ad74  83c001                    ADD EAX,0x1
0043ad77  898264030000              MOV dword ptr [EDX + 0x364],EAX
0043ad7d  8bc1                      MOV EAX,ECX
0043ad7f  99                        CDQ
0043ad80  f73d7cd34400              IDIV dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043ad86  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ad8d  83c001                    ADD EAX,0x1
0043ad90  898144030000              MOV dword ptr [ECX + 0x344],EAX
0043ad96  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0043ad9d  c74214d4feffff            MOV dword ptr [EDX + 0x14],0xfffffed4
0043ada4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043adab  db4014                    FILD dword ptr [EAX + 0x14]
0043adae  dd5860                    FSTP double ptr [EAX + 0x60]
0043adb1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0043adb8  d9ee                      FLDZ
0043adba  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_0043adbd:
0043adbd  8b442414                  MOV EAX,dword ptr [ESP + local_9c]
0043adc1  8380a8d64400ff            ADD dword ptr [EAX + DAT_0044d6a8],-0x1  ; DAT_0044d6a8
LAB_0043adc8:
0043adc8  8b5c2414                  MOV EBX,dword ptr [ESP + local_9c]
LAB_0043adcc:
0043adcc  8b442418                  MOV EAX,dword ptr [ESP + local_98]
0043add0  83c001                    ADD EAX,0x1
0043add3  83c304                    ADD EBX,0x4
0043add6  3b057cd34400              CMP EAX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043addc  89442418                  MOV dword ptr [ESP + local_98],EAX
0043ade0  895c2414                  MOV dword ptr [ESP + local_9c],EBX
0043ade4  0f8c47fcffff              JL LAB_0043aa31
LAB_0043adea:
0043adea  8b442410                  MOV EAX,dword ptr [ESP + local_a0]
0043adee  8b0d7cd34400              MOV ECX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043adf4  03c1                      ADD EAX,ECX
0043adf6  3bc1                      CMP EAX,ECX
0043adf8  89442410                  MOV dword ptr [ESP + local_a0],EAX
0043adfc  0f8e0efcffff              JLE LAB_0043aa10
LAB_0043ae02:
0043ae02  a17cd34400                MOV EAX,[DAT_0044d37c]  ; DAT_0044d37c
0043ae07  8d0c8500000000            LEA ECX,[EAX*0x4 + 0x0]
0043ae0e  8d58fe                    LEA EBX,[EAX + -0x2]
0043ae11  894c241c                  MOV dword ptr [ESP + local_94],ECX
0043ae15  bfa8d64400                MOV EDI,DAT_0044d6a8  ; DAT_0044d6a8
0043ae1a  8d742430                  LEA ESI,[ESP + 0x30]
0043ae1e  c744241402000000          MOV dword ptr [ESP + local_9c],0x2
LAB_0043ae26:
0043ae26  85db                      TEST EBX,EBX
0043ae28  7e12                      JLE LAB_0043ae3c
0043ae2a  8b06                      MOV EAX,dword ptr [ESI]
0043ae2c  8bcf                      MOV ECX,EDI
0043ae2e  8bd3                      MOV EDX,EBX
LAB_0043ae30:
0043ae30  0301                      ADD EAX,dword ptr [ECX]  ; DAT_0044d6a8, DAT_0044d6ac, DAT_0044d6d4
0043ae32  83c104                    ADD ECX,0x4
0043ae35  83ea01                    SUB EDX,0x1
0043ae38  75f6                      JNZ LAB_0043ae30
0043ae3a  8906                      MOV dword ptr [ESI],EAX
LAB_0043ae3c:
0043ae3c  037c241c                  ADD EDI,dword ptr [ESP + local_94]
0043ae40  b801000000                MOV EAX,0x1
0043ae45  83c604                    ADD ESI,0x4
0043ae48  29442414                  SUB dword ptr [ESP + local_9c],EAX
0043ae4c  75d8                      JNZ LAB_0043ae26
0043ae4e  8b742434                  MOV ESI,dword ptr [ESP + local_7c]
0043ae52  a37c1b4500                MOV [DAT_00451b7c],EAX  ; DAT_00451b7c
0043ae57  8b442430                  MOV EAX,dword ptr [ESP + local_80]
0043ae5b  33c9                      XOR ECX,ECX
0043ae5d  3bc1                      CMP EAX,ECX
0043ae5f  7e0a                      JLE LAB_0043ae6b
0043ae61  3bf1                      CMP ESI,ECX
0043ae63  7e06                      JLE LAB_0043ae6b
0043ae65  890d7c1b4500              MOV dword ptr [DAT_00451b7c],ECX  ; DAT_00451b7c
LAB_0043ae6b:
0043ae6b  394c2420                  CMP dword ptr [ESP + local_90],ECX
0043ae6f  7e0c                      JLE LAB_0043ae7d
0043ae71  394c2424                  CMP dword ptr [ESP + local_8c],ECX
0043ae75  7e06                      JLE LAB_0043ae7d
0043ae77  890d7c1b4500              MOV dword ptr [DAT_00451b7c],ECX  ; DAT_00451b7c
LAB_0043ae7d:
0043ae7d  8b15641b4500              MOV EDX,dword ptr [DAT_00451b64]  ; DAT_00451b64
0043ae83  8b4c2420                  MOV ECX,dword ptr [ESP + local_90]
0043ae87  8b1d74714400              MOV EBX,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043ae8d  52                        PUSH EDX
0043ae8e  50                        PUSH EAX
0043ae8f  8b442430                  MOV EAX,dword ptr [ESP + local_88]
0043ae93  50                        PUSH EAX
0043ae94  51                        PUSH ECX
0043ae95  8d542448                  LEA EDX,[ESP + 0x48]
0043ae99  684c9e4400                PUSH s_Man:_%3d_HP:_%4d_Reserve:_%3d_Di_00449e4c  ; s_Man:_%3d_HP:_%4d_Reserve:_%3d_Di_00449e4c, str="Man: %3d     HP: %4d     Reserve: %3d     Die: %3d"
0043ae9e  52                        PUSH EDX
0043ae9f  ffd3                      CALL EBX
0043aea1  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043aea7  6a6e                      PUSH 0x6e
0043aea9  6a0a                      PUSH 0xa
0043aeab  6894b2ff00                PUSH 0xffb294
0043aeb0  6a00                      PUSH 0x0
0043aeb2  8d442460                  LEA EAX,[ESP + 0x60]
0043aeb6  50                        PUSH EAX
0043aeb7  51                        PUSH ECX
0043aeb8  e8d363fcff                CALL FUN_00401290  ; FUN_00401290
0043aebd  8b15681b4500              MOV EDX,dword ptr [DAT_00451b68]  ; DAT_00451b68
0043aec3  8b44245c                  MOV EAX,dword ptr [ESP + local_84]
0043aec7  8b4c2454                  MOV ECX,dword ptr [ESP + local_8c]
0043aecb  52                        PUSH EDX
0043aecc  56                        PUSH ESI
0043aecd  50                        PUSH EAX
0043aece  51                        PUSH ECX
0043aecf  8d542478                  LEA EDX,[ESP + 0x78]
0043aed3  684c9e4400                PUSH s_Man:_%3d_HP:_%4d_Reserve:_%3d_Di_00449e4c  ; s_Man:_%3d_HP:_%4d_Reserve:_%3d_Di_00449e4c, str="Man: %3d     HP: %4d     Reserve: %3d     Die: %3d"
0043aed8  52                        PUSH EDX
0043aed9  ffd3                      CALL EBX
0043aedb  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043aee1  83c448                    ADD ESP,0x48
0043aee4  6a6e                      PUSH 0x6e
0043aee6  68c2010000                PUSH 0x1c2
0043aeeb  68ffa6ad00                PUSH 0xada6ff
0043aef0  6a00                      PUSH 0x0
0043aef2  8d442448                  LEA EAX,[ESP + 0x48]
0043aef6  50                        PUSH EAX
0043aef7  51                        PUSH ECX
0043aef8  e89363fcff                CALL FUN_00401290  ; FUN_00401290
0043aefd  8b0d80d34400              MOV ECX,dword ptr [DAT_0044d380]  ; DAT_0044d380
0043af03  83c418                    ADD ESP,0x18
0043af06  85c9                      TEST ECX,ECX
0043af08  c605801c450000            MOV byte ptr [DAT_00451c80],0x0  ; DAT_00451c80
0043af0f  751b                      JNZ LAB_0043af2c
0043af11  8b15449e4400              MOV EDX,dword ptr [DAT_00449e44]  ; DAT_00449e44, str="Zero"
0043af17  a0489e4400                MOV AL,[DAT_00449e48]  ; DAT_00449e48
0043af1c  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043af22  a2841c4500                MOV [DAT_00451c81+3],AL  ; DAT_00451c81+3
0043af27  e968010000                JMP LAB_0043b094
LAB_0043af2c:
0043af2c  83f901                    CMP ECX,0x1
0043af2f  7527                      JNZ LAB_0043af58
0043af31  8b15389e4400              MOV EDX,dword ptr [s_Balanced_00449e38]  ; s_Balanced_00449e38, str="Balanced"
0043af37  a13c9e4400                MOV EAX,[s_nced_00449e38+4]  ; s_nced_00449e38+4, str="nced"
0043af3c  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043af42  8a15409e4400              MOV DL,byte ptr [s__00449e38+8]  ; s__00449e38+8
0043af48  a3841c4500                MOV [DAT_00451c81+3],EAX  ; DAT_00451c81+3
0043af4d  8815881c4500              MOV byte ptr [DAT_00451c88],DL  ; DAT_00451c88
0043af53  e9da000000                JMP LAB_0043b032
LAB_0043af58:
0043af58  83f902                    CMP ECX,0x2
0043af5b  7525                      JNZ LAB_0043af82
0043af5d  a12c9e4400                MOV EAX,[s_Inferior_00449e2c]  ; s_Inferior_00449e2c, str="Inferior"
0043af62  8b15309e4400              MOV EDX,dword ptr [s_rior_00449e2c+4]  ; s_rior_00449e2c+4, str="rior"
0043af68  a3801c4500                MOV [DAT_00451c80],EAX  ; DAT_00451c80
0043af6d  a0349e4400                MOV AL,[s__00449e2c+8]  ; s__00449e2c+8
0043af72  8915841c4500              MOV dword ptr [DAT_00451c81+3],EDX  ; DAT_00451c81+3
0043af78  a2881c4500                MOV [DAT_00451c88],AL  ; DAT_00451c88
0043af7d  e9b0000000                JMP LAB_0043b032
LAB_0043af82:
0043af82  83f903                    CMP ECX,0x3
0043af85  7533                      JNZ LAB_0043afba
0043af87  8b151c9e4400              MOV EDX,dword ptr [s_Ranged_attack_00449e1c]  ; s_Ranged_attack_00449e1c, str="Ranged attack"
0043af8d  a1209e4400                MOV EAX,[s_ed_attack_00449e1c+4]  ; s_ed_attack_00449e1c+4, str="ed attack"
0043af92  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043af98  8b15249e4400              MOV EDX,dword ptr [s_ttack_00449e1c+8]  ; s_ttack_00449e1c+8, str="ttack"
0043af9e  a3841c4500                MOV [DAT_00451c81+3],EAX  ; DAT_00451c81+3
0043afa3  66a1289e4400              MOV AX,[s_k_00449e1c+0xc]  ; s_k_00449e1c+0xc
0043afa9  8915881c4500              MOV dword ptr [DAT_00451c88],EDX  ; DAT_00451c88
0043afaf  66a38c1c4500              MOV [DAT_00451c8c],AX  ; DAT_00451c8c
0043afb5  e978000000                JMP LAB_0043b032
LAB_0043afba:
0043afba  83f904                    CMP ECX,0x4
0043afbd  752e                      JNZ LAB_0043afed
0043afbf  8b150c9e4400              MOV EDX,dword ptr [s_Melee_attack_00449e0c]  ; s_Melee_attack_00449e0c, str="Melee attack"
0043afc5  a1109e4400                MOV EAX,[s_e_attack_00449e0c+4]  ; s_e_attack_00449e0c+4, str="e attack"
0043afca  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043afd0  8b15149e4400              MOV EDX,dword ptr [s_tack_00449e0c+8]  ; s_tack_00449e0c+8, str="tack"
0043afd6  a3841c4500                MOV [DAT_00451c81+3],EAX  ; DAT_00451c81+3
0043afdb  a0189e4400                MOV AL,[s__00449e0c+0xc]  ; s__00449e0c+0xc
0043afe0  8915881c4500              MOV dword ptr [DAT_00451c88],EDX  ; DAT_00451c88
0043afe6  a28c1c4500                MOV [DAT_00451c8c],AL  ; DAT_00451c8c
0043afeb  eb45                      JMP LAB_0043b032
LAB_0043afed:
0043afed  83f905                    CMP ECX,0x5
0043aff0  751a                      JNZ LAB_0043b00c
0043aff2  8b15049e4400              MOV EDX,dword ptr [s_Giant_00449e04]  ; s_Giant_00449e04, str="Giant"
0043aff8  66a1089e4400              MOV AX,[s_t_00449e04+4]  ; s_t_00449e04+4
0043affe  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b004  66a3841c4500              MOV [DAT_00451c81+3],AX  ; DAT_00451c81+3
0043b00a  eb26                      JMP LAB_0043b032
LAB_0043b00c:
0043b00c  83f906                    CMP ECX,0x6
0043b00f  7518                      JNZ LAB_0043b029
0043b011  8b15fc9d4400              MOV EDX,dword ptr [DAT_00449dfc]  ; DAT_00449dfc, str="Full"
0043b017  a0009e4400                MOV AL,[DAT_00449e00]  ; DAT_00449e00
0043b01c  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b022  a2841c4500                MOV [DAT_00451c81+3],AL  ; DAT_00451c81+3
0043b027  eb6b                      JMP LAB_0043b094
LAB_0043b029:
0043b029  85c9                      TEST ECX,ECX
0043b02b  7e67                      JLE LAB_0043b094
0043b02d  83f906                    CMP ECX,0x6
0043b030  7d62                      JGE LAB_0043b094
LAB_0043b032:
0043b032  a1741b4500                MOV EAX,[DAT_00451b74]  ; DAT_00451b74
0043b037  85c0                      TEST EAX,EAX
0043b039  751a                      JNZ LAB_0043b055
0043b03b  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b040  83c7ff                    ADD EDI,-0x1
LAB_0043b043:
0043b043  8a4701                    MOV AL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b046  83c701                    ADD EDI,0x1
0043b049  84c0                      TEST AL,AL
0043b04b  75f6                      JNZ LAB_0043b043
0043b04d  8b15f89d4400              MOV EDX,dword ptr [DAT_00449df8]  ; DAT_00449df8, str="(S)"
0043b053  eb3d                      JMP LAB_0043b092
LAB_0043b055:
0043b055  83f801                    CMP EAX,0x1
0043b058  751b                      JNZ LAB_0043b075
0043b05a  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b05f  83c7ff                    ADD EDI,-0x1
LAB_0043b062:
0043b062  8a4701                    MOV AL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b065  83c701                    ADD EDI,0x1
0043b068  84c0                      TEST AL,AL
0043b06a  75f6                      JNZ LAB_0043b062
0043b06c  a1f49d4400                MOV EAX,[DAT_00449df4]  ; DAT_00449df4, str="(M)"
0043b071  8907                      MOV dword ptr [EDI],EAX  ; DAT_00451c81
0043b073  eb1f                      JMP LAB_0043b094
LAB_0043b075:
0043b075  83f802                    CMP EAX,0x2
0043b078  751a                      JNZ LAB_0043b094
0043b07a  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b07f  83c7ff                    ADD EDI,-0x1
LAB_0043b082:
0043b082  8a4701                    MOV AL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b085  83c701                    ADD EDI,0x1
0043b088  84c0                      TEST AL,AL
0043b08a  75f6                      JNZ LAB_0043b082
0043b08c  8b15f09d4400              MOV EDX,dword ptr [DAT_00449df0]  ; DAT_00449df0, str="(L)"
LAB_0043b092:
0043b092  8917                      MOV dword ptr [EDI],EDX  ; DAT_00451c81
LAB_0043b094:
0043b094  a158d74400                MOV EAX,[DAT_0044d758]  ; DAT_0044d758
0043b099  83f864                    CMP EAX,0x64
0043b09c  0f848b000000              JZ LAB_0043b12d
0043b0a2  83f9ff                    CMP ECX,-0x1
0043b0a5  7424                      JZ LAB_0043b0cb
0043b0a7  b9801c4500                MOV ECX,DAT_00451c80  ; DAT_00451c80
0043b0ac  83c1ff                    ADD ECX,-0x1
0043b0af  90                        NOP
LAB_0043b0b0:
0043b0b0  8a5101                    MOV DL,byte ptr [ECX + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b0b3  83c101                    ADD ECX,0x1
0043b0b6  84d2                      TEST DL,DL
0043b0b8  75f6                      JNZ LAB_0043b0b0
0043b0ba  8b15e89d4400              MOV EDX,dword ptr [DAT_00449de8]  ; DAT_00449de8, str="    "
0043b0c0  8911                      MOV dword ptr [ECX],EDX  ; DAT_00451c81
0043b0c2  8a15ec9d4400              MOV DL,byte ptr [DAT_00449dec]  ; DAT_00449dec
0043b0c8  885104                    MOV byte ptr [ECX + 0x4],DL  ; DAT_00451c85
LAB_0043b0cb:
0043b0cb  99                        CDQ
0043b0cc  b964000000                MOV ECX,0x64
0043b0d1  f7f9                      IDIV ECX
0043b0d3  8bc8                      MOV ECX,EAX
0043b0d5  b867666666                MOV EAX,0x66666667
0043b0da  f7ea                      IMUL EDX
0043b0dc  c1fa02                    SAR EDX,0x2
0043b0df  8bc2                      MOV EAX,EDX
0043b0e1  c1e81f                    SHR EAX,0x1f
0043b0e4  03c2                      ADD EAX,EDX
0043b0e6  50                        PUSH EAX
0043b0e7  51                        PUSH ECX
0043b0e8  68d89d4400                PUSH s_Defense:_%d.%d_00449dd8  ; s_Defense:_%d.%d_00449dd8, str="Defense: %d.%d"
0043b0ed  68b81b4500                PUSH DAT_00451bb8  ; DAT_00451bb8
0043b0f2  ffd3                      CALL EBX
0043b0f4  b8b81b4500                MOV EAX,DAT_00451bb8  ; DAT_00451bb8
0043b0f9  83c410                    ADD ESP,0x10
0043b0fc  8bc8                      MOV ECX,EAX
0043b0fe  8bff                      MOV EDI,EDI
LAB_0043b100:
0043b100  8a10                      MOV DL,byte ptr [EAX]  ; DAT_00451bb8, DAT_00451bb8+1
0043b102  83c001                    ADD EAX,0x1
0043b105  84d2                      TEST DL,DL
0043b107  75f7                      JNZ LAB_0043b100
0043b109  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b10e  2bc1                      SUB EAX,ECX
0043b110  8bf1                      MOV ESI,ECX
0043b112  83c7ff                    ADD EDI,-0x1
LAB_0043b115:
0043b115  8a4f01                    MOV CL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b118  83c701                    ADD EDI,0x1
0043b11b  84c9                      TEST CL,CL
0043b11d  75f6                      JNZ LAB_0043b115
0043b11f  8bc8                      MOV ECX,EAX
0043b121  c1e902                    SHR ECX,0x2
0043b124  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_00451bb8, DAT_00451c81
0043b126  8bc8                      MOV ECX,EAX
0043b128  83e103                    AND ECX,0x3
0043b12b  f3a4                      MOVSB.REP ES:EDI,ESI  ; DAT_00451bb8, DAT_00451c81
LAB_0043b12d:
0043b12d  6a00                      PUSH 0x0
0043b12f  6a01                      PUSH 0x1
0043b131  6a04                      PUSH 0x4
0043b133  6a40                      PUSH 0x40
0043b135  6885000000                PUSH 0x85
0043b13a  6a0a                      PUSH 0xa
0043b13c  68801c4500                PUSH DAT_00451c80  ; DAT_00451c80
0043b141  e82a89feff                CALL FUN_00423a70  ; FUN_00423a70
0043b146  8b0d84d34400              MOV ECX,dword ptr [DAT_0044d384]  ; DAT_0044d384
0043b14c  83c41c                    ADD ESP,0x1c
0043b14f  85c9                      TEST ECX,ECX
0043b151  c605801c450000            MOV byte ptr [DAT_00451c80],0x0  ; DAT_00451c80
0043b158  751b                      JNZ LAB_0043b175
0043b15a  8b15449e4400              MOV EDX,dword ptr [DAT_00449e44]  ; DAT_00449e44, str="Zero"
0043b160  a0489e4400                MOV AL,[DAT_00449e48]  ; DAT_00449e48
0043b165  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b16b  a2841c4500                MOV [DAT_00451c81+3],AL  ; DAT_00451c81+3
0043b170  e96d010000                JMP LAB_0043b2e2
LAB_0043b175:
0043b175  83f901                    CMP ECX,0x1
0043b178  7527                      JNZ LAB_0043b1a1
0043b17a  8b15389e4400              MOV EDX,dword ptr [s_Balanced_00449e38]  ; s_Balanced_00449e38, str="Balanced"
0043b180  a13c9e4400                MOV EAX,[s_nced_00449e38+4]  ; s_nced_00449e38+4, str="nced"
0043b185  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b18b  8a15409e4400              MOV DL,byte ptr [s__00449e38+8]  ; s__00449e38+8
0043b191  a3841c4500                MOV [DAT_00451c81+3],EAX  ; DAT_00451c81+3
0043b196  8815881c4500              MOV byte ptr [DAT_00451c88],DL  ; DAT_00451c88
0043b19c  e9da000000                JMP LAB_0043b27b
LAB_0043b1a1:
0043b1a1  83f902                    CMP ECX,0x2
0043b1a4  7525                      JNZ LAB_0043b1cb
0043b1a6  a12c9e4400                MOV EAX,[s_Inferior_00449e2c]  ; s_Inferior_00449e2c, str="Inferior"
0043b1ab  8b15309e4400              MOV EDX,dword ptr [s_rior_00449e2c+4]  ; s_rior_00449e2c+4, str="rior"
0043b1b1  a3801c4500                MOV [DAT_00451c80],EAX  ; DAT_00451c80
0043b1b6  a0349e4400                MOV AL,[s__00449e2c+8]  ; s__00449e2c+8
0043b1bb  8915841c4500              MOV dword ptr [DAT_00451c81+3],EDX  ; DAT_00451c81+3
0043b1c1  a2881c4500                MOV [DAT_00451c88],AL  ; DAT_00451c88
0043b1c6  e9b0000000                JMP LAB_0043b27b
LAB_0043b1cb:
0043b1cb  83f903                    CMP ECX,0x3
0043b1ce  7533                      JNZ LAB_0043b203
0043b1d0  8b151c9e4400              MOV EDX,dword ptr [s_Ranged_attack_00449e1c]  ; s_Ranged_attack_00449e1c, str="Ranged attack"
0043b1d6  a1209e4400                MOV EAX,[s_ed_attack_00449e1c+4]  ; s_ed_attack_00449e1c+4, str="ed attack"
0043b1db  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b1e1  8b15249e4400              MOV EDX,dword ptr [s_ttack_00449e1c+8]  ; s_ttack_00449e1c+8, str="ttack"
0043b1e7  a3841c4500                MOV [DAT_00451c81+3],EAX  ; DAT_00451c81+3
0043b1ec  66a1289e4400              MOV AX,[s_k_00449e1c+0xc]  ; s_k_00449e1c+0xc
0043b1f2  8915881c4500              MOV dword ptr [DAT_00451c88],EDX  ; DAT_00451c88
0043b1f8  66a38c1c4500              MOV [DAT_00451c8c],AX  ; DAT_00451c8c
0043b1fe  e978000000                JMP LAB_0043b27b
LAB_0043b203:
0043b203  83f904                    CMP ECX,0x4
0043b206  752e                      JNZ LAB_0043b236
0043b208  8b150c9e4400              MOV EDX,dword ptr [s_Melee_attack_00449e0c]  ; s_Melee_attack_00449e0c, str="Melee attack"
0043b20e  a1109e4400                MOV EAX,[s_e_attack_00449e0c+4]  ; s_e_attack_00449e0c+4, str="e attack"
0043b213  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b219  8b15149e4400              MOV EDX,dword ptr [s_tack_00449e0c+8]  ; s_tack_00449e0c+8, str="tack"
0043b21f  a3841c4500                MOV [DAT_00451c81+3],EAX  ; DAT_00451c81+3
0043b224  a0189e4400                MOV AL,[s__00449e0c+0xc]  ; s__00449e0c+0xc
0043b229  8915881c4500              MOV dword ptr [DAT_00451c88],EDX  ; DAT_00451c88
0043b22f  a28c1c4500                MOV [DAT_00451c8c],AL  ; DAT_00451c8c
0043b234  eb45                      JMP LAB_0043b27b
LAB_0043b236:
0043b236  83f905                    CMP ECX,0x5
0043b239  751a                      JNZ LAB_0043b255
0043b23b  8b15049e4400              MOV EDX,dword ptr [s_Giant_00449e04]  ; s_Giant_00449e04, str="Giant"
0043b241  66a1089e4400              MOV AX,[s_t_00449e04+4]  ; s_t_00449e04+4
0043b247  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b24d  66a3841c4500              MOV [DAT_00451c81+3],AX  ; DAT_00451c81+3
0043b253  eb26                      JMP LAB_0043b27b
LAB_0043b255:
0043b255  83f906                    CMP ECX,0x6
0043b258  7518                      JNZ LAB_0043b272
0043b25a  8b15fc9d4400              MOV EDX,dword ptr [DAT_00449dfc]  ; DAT_00449dfc, str="Full"
0043b260  a0009e4400                MOV AL,[DAT_00449e00]  ; DAT_00449e00
0043b265  8915801c4500              MOV dword ptr [DAT_00451c80],EDX  ; DAT_00451c80
0043b26b  a2841c4500                MOV [DAT_00451c81+3],AL  ; DAT_00451c81+3
0043b270  eb70                      JMP LAB_0043b2e2
LAB_0043b272:
0043b272  85c9                      TEST ECX,ECX
0043b274  7e6c                      JLE LAB_0043b2e2
0043b276  83f906                    CMP ECX,0x6
0043b279  7d67                      JGE LAB_0043b2e2
LAB_0043b27b:
0043b27b  a1781b4500                MOV EAX,[DAT_00451b78]  ; DAT_00451b78
0043b280  85c0                      TEST EAX,EAX
0043b282  751e                      JNZ LAB_0043b2a2
0043b284  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b289  83c7ff                    ADD EDI,-0x1
0043b28c  8d642400                  LEA ESP,[ESP]
LAB_0043b290:
0043b290  8a4701                    MOV AL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b293  83c701                    ADD EDI,0x1
0043b296  84c0                      TEST AL,AL
0043b298  75f6                      JNZ LAB_0043b290
0043b29a  8b15f89d4400              MOV EDX,dword ptr [DAT_00449df8]  ; DAT_00449df8, str="(S)"
0043b2a0  eb3e                      JMP LAB_0043b2e0
LAB_0043b2a2:
0043b2a2  83f801                    CMP EAX,0x1
0043b2a5  751c                      JNZ LAB_0043b2c3
0043b2a7  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b2ac  83c7ff                    ADD EDI,-0x1
0043b2af  90                        NOP
LAB_0043b2b0:
0043b2b0  8a4701                    MOV AL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b2b3  83c701                    ADD EDI,0x1
0043b2b6  84c0                      TEST AL,AL
0043b2b8  75f6                      JNZ LAB_0043b2b0
0043b2ba  a1f49d4400                MOV EAX,[DAT_00449df4]  ; DAT_00449df4, str="(M)"
0043b2bf  8907                      MOV dword ptr [EDI],EAX  ; DAT_00451c81
0043b2c1  eb1f                      JMP LAB_0043b2e2
LAB_0043b2c3:
0043b2c3  83f802                    CMP EAX,0x2
0043b2c6  751a                      JNZ LAB_0043b2e2
0043b2c8  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b2cd  83c7ff                    ADD EDI,-0x1
LAB_0043b2d0:
0043b2d0  8a4701                    MOV AL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b2d3  83c701                    ADD EDI,0x1
0043b2d6  84c0                      TEST AL,AL
0043b2d8  75f6                      JNZ LAB_0043b2d0
0043b2da  8b15f09d4400              MOV EDX,dword ptr [DAT_00449df0]  ; DAT_00449df0, str="(L)"
LAB_0043b2e0:
0043b2e0  8917                      MOV dword ptr [EDI],EDX  ; DAT_00451c81
LAB_0043b2e2:
0043b2e2  a15cd74400                MOV EAX,[DAT_0044d75c]  ; DAT_0044d75c
0043b2e7  83f864                    CMP EAX,0x64
0043b2ea  0f848d000000              JZ LAB_0043b37d
0043b2f0  83f9ff                    CMP ECX,-0x1
0043b2f3  7426                      JZ LAB_0043b31b
0043b2f5  b9801c4500                MOV ECX,DAT_00451c80  ; DAT_00451c80
0043b2fa  83c1ff                    ADD ECX,-0x1
0043b2fd  8d4900                    LEA ECX,[ECX]  ; DAT_00451c7f
LAB_0043b300:
0043b300  8a5101                    MOV DL,byte ptr [ECX + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b303  83c101                    ADD ECX,0x1
0043b306  84d2                      TEST DL,DL
0043b308  75f6                      JNZ LAB_0043b300
0043b30a  8b15e89d4400              MOV EDX,dword ptr [DAT_00449de8]  ; DAT_00449de8, str="    "
0043b310  8911                      MOV dword ptr [ECX],EDX  ; DAT_00451c81
0043b312  8a15ec9d4400              MOV DL,byte ptr [DAT_00449dec]  ; DAT_00449dec
0043b318  885104                    MOV byte ptr [ECX + 0x4],DL  ; DAT_00451c85
LAB_0043b31b:
0043b31b  99                        CDQ
0043b31c  b964000000                MOV ECX,0x64
0043b321  f7f9                      IDIV ECX
0043b323  8bc8                      MOV ECX,EAX
0043b325  b867666666                MOV EAX,0x66666667
0043b32a  f7ea                      IMUL EDX
0043b32c  c1fa02                    SAR EDX,0x2
0043b32f  8bc2                      MOV EAX,EDX
0043b331  c1e81f                    SHR EAX,0x1f
0043b334  03c2                      ADD EAX,EDX
0043b336  50                        PUSH EAX
0043b337  51                        PUSH ECX
0043b338  68d89d4400                PUSH s_Defense:_%d.%d_00449dd8  ; s_Defense:_%d.%d_00449dd8, str="Defense: %d.%d"
0043b33d  68b81b4500                PUSH DAT_00451bb8  ; DAT_00451bb8
0043b342  ffd3                      CALL EBX
0043b344  b8b81b4500                MOV EAX,DAT_00451bb8  ; DAT_00451bb8
0043b349  83c410                    ADD ESP,0x10
0043b34c  8bc8                      MOV ECX,EAX
0043b34e  8bff                      MOV EDI,EDI
LAB_0043b350:
0043b350  8a10                      MOV DL,byte ptr [EAX]  ; DAT_00451bb8, DAT_00451bb8+1
0043b352  83c001                    ADD EAX,0x1
0043b355  84d2                      TEST DL,DL
0043b357  75f7                      JNZ LAB_0043b350
0043b359  bf801c4500                MOV EDI,DAT_00451c80  ; DAT_00451c80
0043b35e  2bc1                      SUB EAX,ECX
0043b360  8bf1                      MOV ESI,ECX
0043b362  83c7ff                    ADD EDI,-0x1
LAB_0043b365:
0043b365  8a4f01                    MOV CL,byte ptr [EDI + 0x1]  ; DAT_00451c80, DAT_00451c81
0043b368  83c701                    ADD EDI,0x1
0043b36b  84c9                      TEST CL,CL
0043b36d  75f6                      JNZ LAB_0043b365
0043b36f  8bc8                      MOV ECX,EAX
0043b371  c1e902                    SHR ECX,0x2
0043b374  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_00451bb8, DAT_00451c81
0043b376  8bc8                      MOV ECX,EAX
0043b378  83e103                    AND ECX,0x3
0043b37b  f3a4                      MOVSB.REP ES:EDI,ESI  ; DAT_00451bb8, DAT_00451c81
LAB_0043b37d:
0043b37d  b8801c4500                MOV EAX,DAT_00451c80  ; DAT_00451c80
0043b382  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_00451c81
LAB_0043b385:
0043b385  8a08                      MOV CL,byte ptr [EAX]  ; DAT_00451c80, DAT_00451c81
0043b387  83c001                    ADD EAX,0x1
0043b38a  84c9                      TEST CL,CL
0043b38c  75f7                      JNZ LAB_0043b385
0043b38e  6a00                      PUSH 0x0
0043b390  6a02                      PUSH 0x2
0043b392  2bc2                      SUB EAX,EDX
0043b394  6a04                      PUSH 0x4
0043b396  6a40                      PUSH 0x40
0043b398  8d0cc500000000            LEA ECX,[EAX*0x8 + 0x0]
0043b39f  ba11030000                MOV EDX,0x311
0043b3a4  6885000000                PUSH 0x85
0043b3a9  2bd1                      SUB EDX,ECX
0043b3ab  52                        PUSH EDX
0043b3ac  68801c4500                PUSH DAT_00451c80  ; DAT_00451c80
0043b3b1  e8ba86feff                CALL FUN_00423a70  ; FUN_00423a70
0043b3b6  8b8c24c0000000            MOV ECX,dword ptr [ESP + local_c]
0043b3bd  83c41c                    ADD ESP,0x1c
0043b3c0  5f                        POP EDI
0043b3c1  5e                        POP ESI
0043b3c2  5b                        POP EBX
0043b3c3  33cc                      XOR ECX,ESP
0043b3c5  e8e89c0000                CALL __security_check_cookie  ; __security_check_cookie
0043b3ca  8be5                      MOV ESP,EBP
0043b3cc  5d                        POP EBP
0043b3cd  c20400                    RET 0x4
