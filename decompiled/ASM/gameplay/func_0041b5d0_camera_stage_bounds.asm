; Function: camera_stage_bounds (FUN_0041b5d0)
; Entry: 0x0041b5d0
; Size: 1722 bytes

FUN_0041b5d0:
0041b5d0  83ec14                    SUB ESP,0x14
0041b5d3  d9e8                      FLD1
0041b5d5  53                        PUSH EBX
0041b5d6  dd0550914400              FLD double ptr [DAT_00449150]  ; DAT_00449150
0041b5dc  55                        PUSH EBP
0041b5dd  dd0548914400              FLD double ptr [DAT_00449148]  ; DAT_00449148
0041b5e3  8bd1                      MOV EDX,ECX
0041b5e5  dd0540914400              FLD double ptr [DAT_00449140]  ; DAT_00449140
0041b5eb  33db                      XOR EBX,EBX
0041b5ed  d9ee                      FLDZ
0041b5ef  56                        PUSH ESI
0041b5f0  8b3524d04400              MOV ESI,dword ptr [DAT_0044d024]  ; DAT_0044d024
0041b5f6  dd05007a4400              FLD double ptr [DAT_00447a00]  ; DAT_00447a00
0041b5fc  b8fcffffff                MOV EAX,0xfffffffc
0041b601  2bc2                      SUB EAX,EDX
0041b603  57                        PUSH EDI
0041b604  89542414                  MOV dword ptr [ESP + local_10],EDX
0041b608  895c2420                  MOV dword ptr [ESP + local_4],EBX
0041b60c  895c2410                  MOV dword ptr [ESP + local_14],EBX
0041b610  8974241c                  MOV dword ptr [ESP + local_8],ESI
0041b614  8d6a04                    LEA EBP,[EDX + 0x4]
0041b617  8dba94010000              LEA EDI,[EDX + 0x194]
0041b61d  89442418                  MOV dword ptr [ESP + local_c],EAX
LAB_0041b621:
0041b621  807d0000                  CMP byte ptr [EBP],0x0
0041b625  0f84a3020000              JZ LAB_0041b8ce
0041b62b  8b0f                      MOV ECX,dword ptr [EDI]
0041b62d  69f690090000              IMUL ESI,ESI,0x990
0041b633  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0041b639  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0041b640  8b82d4070000              MOV EAX,dword ptr [EDX + 0x7d4]
0041b646  db8406b45dd404            FILD dword ptr [ESI + EAX*0x1 + 0x4d45db4]
0041b64d  752f                      JNZ LAB_0041b67e
0041b64f  dc5168                    FCOM double ptr [ECX + 0x68]
0041b652  dfe0                      FNSTSW AX
0041b654  f6c441                    TEST AH,0x41
0041b657  7505                      JNZ LAB_0041b65e
0041b659  dd5968                    FSTP double ptr [ECX + 0x68]
0041b65c  eb02                      JMP LAB_0041b660
LAB_0041b65e:
0041b65e  ddd8                      FSTP ST0
LAB_0041b660:
0041b660  8b92d4070000              MOV EDX,dword ptr [EDX + 0x7d4]
0041b666  db8416b85dd404            FILD dword ptr [ESI + EDX*0x1 + 0x4d45db8]
LAB_0041b66d:
0041b66d  8b0f                      MOV ECX,dword ptr [EDI]
0041b66f  dc5168                    FCOM double ptr [ECX + 0x68]
0041b672  dfe0                      FNSTSW AX
0041b674  f6c405                    TEST AH,0x5
0041b677  7a38                      JP LAB_0041b6b1
0041b679  dd5968                    FSTP double ptr [ECX + 0x68]
0041b67c  eb35                      JMP LAB_0041b6b3
LAB_0041b67e:
0041b67e  d8e6                      FSUB ST0,ST6
0041b680  dc5168                    FCOM double ptr [ECX + 0x68]
0041b683  dfe0                      FNSTSW AX
0041b685  f6c441                    TEST AH,0x41
0041b688  7514                      JNZ LAB_0041b69e
0041b68a  dd5968                    FSTP double ptr [ECX + 0x68]
0041b68d  8b92d4070000              MOV EDX,dword ptr [EDX + 0x7d4]
0041b693  db8416b85dd404            FILD dword ptr [ESI + EDX*0x1 + 0x4d45db8]
0041b69a  d8c6                      FADD ST0,ST6
0041b69c  ebcf                      JMP LAB_0041b66d
LAB_0041b69e:
0041b69e  8b92d4070000              MOV EDX,dword ptr [EDX + 0x7d4]
0041b6a4  ddd8                      FSTP ST0
0041b6a6  db8416b85dd404            FILD dword ptr [ESI + EDX*0x1 + 0x4d45db8]
0041b6ad  d8c6                      FADD ST0,ST6
0041b6af  ebbc                      JMP LAB_0041b66d
LAB_0041b6b1:
0041b6b1  ddd8                      FSTP ST0
LAB_0041b6b3:
0041b6b3  8b1f                      MOV EBX,dword ptr [EDI]
0041b6b5  dd4368                    FLD double ptr [EBX + 0x68]
0041b6b8  e8139a0200                CALL FUN_004450d0  ; FUN_004450d0
0041b6bd  894318                    MOV dword ptr [EBX + 0x18],EAX
0041b6c0  8b0f                      MOV ECX,dword ptr [EDI]
0041b6c2  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0041b6c8  8b90f8060000              MOV EDX,dword ptr [EAX + 0x6f8]
0041b6ce  83fa03                    CMP EDX,0x3
0041b6d1  7540                      JNZ LAB_0041b713
0041b6d3  d9cc                      FXCH ST4
0041b6d5  dc5158                    FCOM double ptr [ECX + 0x58]
0041b6d8  dfe0                      FNSTSW AX
0041b6da  f6c441                    TEST AH,0x41
0041b6dd  7504                      JNZ LAB_0041b6e3
0041b6df  c6450000                  MOV byte ptr [EBP],0x0
LAB_0041b6e3:
0041b6e3  8b4c2414                  MOV ECX,dword ptr [ESP + local_10]
0041b6e7  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
0041b6ed  db8416b05dd404            FILD dword ptr [ESI + EDX*0x1 + 0x4d45db0]
0041b6f4  8b07                      MOV EAX,dword ptr [EDI]
0041b6f6  dc0528794400              FADD double ptr [DAT_00447928]  ; DAT_00447928
0041b6fc  dc5858                    FCOMP double ptr [EAX + 0x58]
0041b6ff  dfe0                      FNSTSW AX
0041b701  f6c405                    TEST AH,0x5
0041b704  0f8aa5010000              JP LAB_0041b8af
0041b70a  c6450000                  MOV byte ptr [EBP],0x0
0041b70e  e99c010000                JMP LAB_0041b8af
LAB_0041b713:
0041b713  85d2                      TEST EDX,EDX
0041b715  0f85dc000000              JNZ LAB_0041b7f7
0041b71b  8b442418                  MOV EAX,dword ptr [ESP + local_c]
0041b71f  8d1428                    LEA EDX,[EAX + EBP*0x1]
0041b722  83fa14                    CMP EDX,0x14
0041b725  7c33                      JL LAB_0041b75a
0041b727  d9cb                      FXCH ST3
0041b729  dc5158                    FCOM double ptr [ECX + 0x58]
0041b72c  dfe0                      FNSTSW AX
0041b72e  f6c441                    TEST AH,0x41
0041b731  7503                      JNZ LAB_0041b736
0041b733  dd5158                    FST double ptr [ECX + 0x58]
LAB_0041b736:
0041b736  8b442414                  MOV EAX,dword ptr [ESP + local_10]
0041b73a  8b90d4070000              MOV EDX,dword ptr [EAX + 0x7d4]
0041b740  db8416b05dd404            FILD dword ptr [ESI + EDX*0x1 + 0x4d45db0]
0041b747  8b0f                      MOV ECX,dword ptr [EDI]
0041b749  d8c3                      FADD ST0,ST3
0041b74b  dc5158                    FCOM double ptr [ECX + 0x58]
0041b74e  dfe0                      FNSTSW AX
0041b750  f6c405                    TEST AH,0x5
0041b753  7a54                      JP LAB_0041b7a9
0041b755  dd5958                    FSTP double ptr [ECX + 0x58]
0041b758  eb59                      JMP LAB_0041b7b3
LAB_0041b75a:
0041b75a  83b96403000005            CMP dword ptr [ECX + 0x364],0x5
0041b761  7511                      JNZ LAB_0041b774
0041b763  d9cc                      FXCH ST4
0041b765  dc5158                    FCOM double ptr [ECX + 0x58]
0041b768  dfe0                      FNSTSW AX
0041b76a  f6c441                    TEST AH,0x41
0041b76d  7518                      JNZ LAB_0041b787
0041b76f  dd5158                    FST double ptr [ECX + 0x58]
0041b772  eb13                      JMP LAB_0041b787
LAB_0041b774:
0041b774  d9c9                      FXCH
0041b776  dc5158                    FCOM double ptr [ECX + 0x58]
0041b779  dfe0                      FNSTSW AX
0041b77b  f6c441                    TEST AH,0x41
0041b77e  7503                      JNZ LAB_0041b783
0041b780  dd5158                    FST double ptr [ECX + 0x58]
LAB_0041b783:
0041b783  d9c9                      FXCH
0041b785  d9cc                      FXCH ST4
LAB_0041b787:
0041b787  8b442414                  MOV EAX,dword ptr [ESP + local_10]
0041b78b  8b90d4070000              MOV EDX,dword ptr [EAX + 0x7d4]
0041b791  db8416b05dd404            FILD dword ptr [ESI + EDX*0x1 + 0x4d45db0]
0041b798  8b0f                      MOV ECX,dword ptr [EDI]
0041b79a  dc5158                    FCOM double ptr [ECX + 0x58]
0041b79d  dfe0                      FNSTSW AX
0041b79f  f6c405                    TEST AH,0x5
0041b7a2  7a09                      JP LAB_0041b7ad
0041b7a4  dd5958                    FSTP double ptr [ECX + 0x58]
0041b7a7  eb06                      JMP LAB_0041b7af
LAB_0041b7a9:
0041b7a9  ddd8                      FSTP ST0
0041b7ab  eb06                      JMP LAB_0041b7b3
LAB_0041b7ad:
0041b7ad  ddd8                      FSTP ST0
LAB_0041b7af:
0041b7af  d9cc                      FXCH ST4
0041b7b1  d9cb                      FXCH ST3
LAB_0041b7b3:
0041b7b3  833db40b450000            CMP dword ptr [DAT_00450bb4],0x0  ; DAT_00450bb4
0041b7ba  0f8ee7000000              JLE LAB_0041b8a7
0041b7c0  db05b40b4500              FILD dword ptr [DAT_00450bb4]  ; DAT_00450bb4
0041b7c6  8b0f                      MOV ECX,dword ptr [EDI]
0041b7c8  dc5158                    FCOM double ptr [ECX + 0x58]
0041b7cb  dfe0                      FNSTSW AX
0041b7cd  f6c405                    TEST AH,0x5
0041b7d0  0f8acf000000              JP LAB_0041b8a5
0041b7d6  83b96403000005            CMP dword ptr [ECX + 0x364],0x5
0041b7dd  0f84c2000000              JZ LAB_0041b8a5
0041b7e3  83790800                  CMP dword ptr [ECX + 0x8],0x0
0041b7e7  0f85b8000000              JNZ LAB_0041b8a5
0041b7ed  dd5958                    FSTP double ptr [ECX + 0x58]
0041b7f0  d9cb                      FXCH ST3
0041b7f2  e9b6000000                JMP LAB_0041b8ad
LAB_0041b7f7:
0041b7f7  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0041b7fd  83f87a                    CMP EAX,0x7a
0041b800  7405                      JZ LAB_0041b807
0041b802  83f87b                    CMP EAX,0x7b
0041b805  752c                      JNZ LAB_0041b833
LAB_0041b807:
0041b807  83b94403000000            CMP dword ptr [ECX + 0x344],0x0
0041b80e  7f64                      JG LAB_0041b874
0041b810  837c242c01                CMP dword ptr [ESP + Stack[0x8]],0x1
0041b815  751c                      JNZ LAB_0041b833
0041b817  8b15940b4500              MOV EDX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0041b81d  b867666666                MOV EAX,0x66666667
0041b822  f7ea                      IMUL EDX
0041b824  c1fa02                    SAR EDX,0x2
0041b827  8bc2                      MOV EAX,EDX
0041b829  c1e81f                    SHR EAX,0x1f
0041b82c  03c2                      ADD EAX,EDX
0041b82e  83f805                    CMP EAX,0x5
0041b831  7441                      JZ LAB_0041b874
LAB_0041b833:
0041b833  d9c9                      FXCH
0041b835  dc5158                    FCOM double ptr [ECX + 0x58]
0041b838  dfe0                      FNSTSW AX
0041b83a  f6c441                    TEST AH,0x41
0041b83d  750a                      JNZ LAB_0041b849
0041b83f  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041b843  7504                      JNZ LAB_0041b849
0041b845  c6450000                  MOV byte ptr [EBP],0x0
LAB_0041b849:
0041b849  8b542414                  MOV EDX,dword ptr [ESP + local_10]
0041b84d  8b82d4070000              MOV EAX,dword ptr [EDX + 0x7d4]
0041b853  db8406b05dd404            FILD dword ptr [ESI + EAX*0x1 + 0x4d45db0]
0041b85a  8b0f                      MOV ECX,dword ptr [EDI]
0041b85c  dc5958                    FCOMP double ptr [ECX + 0x58]
0041b85f  dfe0                      FNSTSW AX
0041b861  f6c405                    TEST AH,0x5
0041b864  7a0a                      JP LAB_0041b870
0041b866  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041b86a  7504                      JNZ LAB_0041b870
0041b86c  c6450000                  MOV byte ptr [EBP],0x0
LAB_0041b870:
0041b870  d9c9                      FXCH
0041b872  eb39                      JMP LAB_0041b8ad
LAB_0041b874:
0041b874  dc5158                    FCOM double ptr [ECX + 0x58]
0041b877  dfe0                      FNSTSW AX
0041b879  f6c441                    TEST AH,0x41
0041b87c  7503                      JNZ LAB_0041b881
0041b87e  dd5158                    FST double ptr [ECX + 0x58]
LAB_0041b881:
0041b881  8b542414                  MOV EDX,dword ptr [ESP + local_10]
0041b885  8b82d4070000              MOV EAX,dword ptr [EDX + 0x7d4]
0041b88b  db8406b05dd404            FILD dword ptr [ESI + EAX*0x1 + 0x4d45db0]
0041b892  8b0f                      MOV ECX,dword ptr [EDI]
0041b894  d8e1                      FSUB ST0,ST1
0041b896  dc5158                    FCOM double ptr [ECX + 0x58]
0041b899  dfe0                      FNSTSW AX
0041b89b  f6c405                    TEST AH,0x5
0041b89e  7a0b                      JP LAB_0041b8ab
0041b8a0  dd5958                    FSTP double ptr [ECX + 0x58]
0041b8a3  eb08                      JMP LAB_0041b8ad
LAB_0041b8a5:
0041b8a5  ddd8                      FSTP ST0
LAB_0041b8a7:
0041b8a7  d9cb                      FXCH ST3
0041b8a9  eb02                      JMP LAB_0041b8ad
LAB_0041b8ab:
0041b8ab  ddd8                      FSTP ST0
LAB_0041b8ad:
0041b8ad  d9cc                      FXCH ST4
LAB_0041b8af:
0041b8af  8b37                      MOV ESI,dword ptr [EDI]
0041b8b1  dd4658                    FLD double ptr [ESI + 0x58]
0041b8b4  e817980200                CALL FUN_004450d0  ; FUN_004450d0
0041b8b9  d9cc                      FXCH ST4
0041b8bb  8b542414                  MOV EDX,dword ptr [ESP + local_10]
0041b8bf  8b5c2420                  MOV EBX,dword ptr [ESP + local_4]
0041b8c3  894610                    MOV dword ptr [ESI + 0x10],EAX
0041b8c6  8b442418                  MOV EAX,dword ptr [ESP + local_c]
0041b8ca  8b74241c                  MOV ESI,dword ptr [ESP + local_8]
LAB_0041b8ce:
0041b8ce  83c501                    ADD EBP,0x1
0041b8d1  8d0c28                    LEA ECX,[EAX + EBP*0x1]
0041b8d4  83c704                    ADD EDI,0x4
0041b8d7  81f990010000              CMP ECX,0x190
0041b8dd  0f8c3efdffff              JL LAB_0041b621
0041b8e3  dddd                      FSTP ST5
0041b8e5  8d7205                    LEA ESI,[EDX + 0x5]
0041b8e8  dddc                      FSTP ST4
0041b8ea  8d8298010000              LEA EAX,[EDX + 0x198]
0041b8f0  ddda                      FSTP ST2
0041b8f2  89742420                  MOV dword ptr [ESP + local_4],ESI
0041b8f6  ddda                      FSTP ST2
0041b8f8  bf500b4500                MOV EDI,DAT_00450b50  ; DAT_00450b50
0041b8fd  ddd9                      FSTP ST1
0041b8ff  89442418                  MOV dword ptr [ESP + local_c],EAX
0041b903  ddd8                      FSTP ST0
0041b905  c744242c02000000          MOV dword ptr [ESP + Stack[0x8]],0x2
0041b90d  8d4900                    LEA ECX,[ECX]
LAB_0041b910:
0041b910  807eff00                  CMP byte ptr [ESI + -0x1],0x0
0041b914  7452                      JZ LAB_0041b968
0041b916  837ffc00                  CMP dword ptr [EDI + -0x4],0x0  ; DAT_00450b4c, DAT_00450b5c
0041b91a  7e4c                      JLE LAB_0041b968
0041b91c  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]
0041b91f  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0041b926  7e40                      JLE LAB_0041b968
0041b928  8bca                      MOV ECX,EDX
0041b92a  8b6970                    MOV EBP,dword ptr [ECX + 0x70]
0041b92d  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041b933  69ed78010000              IMUL EBP,EBP,0x178
0041b939  83bc29ac0700000e          CMP dword ptr [ECX + EBP*0x1 + 0x7ac],0xe
0041b941  741d                      JZ LAB_0041b960
0041b943  8bca                      MOV ECX,EDX
0041b945  0fbe9180000000            MOVSX EDX,byte ptr [ECX + 0x80]
0041b94c  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0041b94f  69d204010000              IMUL EDX,EDX,0x104
0041b955  2bca                      SUB ECX,EDX
0041b957  8d9c0b82000000            LEA EBX,[EBX + ECX*0x1 + 0x82]
0041b95e  eb03                      JMP LAB_0041b963
LAB_0041b960:
0041b960  035a10                    ADD EBX,dword ptr [EDX + 0x10]
LAB_0041b963:
0041b963  8344241001                ADD dword ptr [ESP + local_14],0x1
LAB_0041b968:
0041b968  803e00                    CMP byte ptr [ESI],0x0
0041b96b  7450                      JZ LAB_0041b9bd
0041b96d  833f00                    CMP dword ptr [EDI],0x0  ; DAT_00450b50, DAT_00450b60
0041b970  7e4b                      JLE LAB_0041b9bd
0041b972  8b10                      MOV EDX,dword ptr [EAX]
0041b974  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0041b97b  7e40                      JLE LAB_0041b9bd
0041b97d  8bca                      MOV ECX,EDX
0041b97f  8b6970                    MOV EBP,dword ptr [ECX + 0x70]
0041b982  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041b988  69ed78010000              IMUL EBP,EBP,0x178
0041b98e  83bc29ac0700000e          CMP dword ptr [ECX + EBP*0x1 + 0x7ac],0xe
0041b996  741d                      JZ LAB_0041b9b5
0041b998  8bca                      MOV ECX,EDX
0041b99a  0fbe9180000000            MOVSX EDX,byte ptr [ECX + 0x80]
0041b9a1  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0041b9a4  69d204010000              IMUL EDX,EDX,0x104
0041b9aa  2bca                      SUB ECX,EDX
0041b9ac  8d9c0b82000000            LEA EBX,[EBX + ECX*0x1 + 0x82]
0041b9b3  eb03                      JMP LAB_0041b9b8
LAB_0041b9b5:
0041b9b5  035a10                    ADD EBX,dword ptr [EDX + 0x10]
LAB_0041b9b8:
0041b9b8  8344241001                ADD dword ptr [ESP + local_14],0x1
LAB_0041b9bd:
0041b9bd  807e0100                  CMP byte ptr [ESI + 0x1],0x0
0041b9c1  7452                      JZ LAB_0041ba15
0041b9c3  837f0400                  CMP dword ptr [EDI + 0x4],0x0  ; DAT_00450b54, DAT_00450b64
0041b9c7  7e4c                      JLE LAB_0041ba15
0041b9c9  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0041b9cc  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0041b9d3  7e40                      JLE LAB_0041ba15
0041b9d5  8bca                      MOV ECX,EDX
0041b9d7  8b6970                    MOV EBP,dword ptr [ECX + 0x70]
0041b9da  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041b9e0  69ed78010000              IMUL EBP,EBP,0x178
0041b9e6  83bc29ac0700000e          CMP dword ptr [ECX + EBP*0x1 + 0x7ac],0xe
0041b9ee  741d                      JZ LAB_0041ba0d
0041b9f0  8bca                      MOV ECX,EDX
0041b9f2  0fbe9180000000            MOVSX EDX,byte ptr [ECX + 0x80]
0041b9f9  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0041b9fc  69d204010000              IMUL EDX,EDX,0x104
0041ba02  2bca                      SUB ECX,EDX
0041ba04  8d9c0b82000000            LEA EBX,[EBX + ECX*0x1 + 0x82]
0041ba0b  eb03                      JMP LAB_0041ba10
LAB_0041ba0d:
0041ba0d  035a10                    ADD EBX,dword ptr [EDX + 0x10]
LAB_0041ba10:
0041ba10  8344241001                ADD dword ptr [ESP + local_14],0x1
LAB_0041ba15:
0041ba15  807e0200                  CMP byte ptr [ESI + 0x2],0x0
0041ba19  7452                      JZ LAB_0041ba6d
0041ba1b  837f0800                  CMP dword ptr [EDI + 0x8],0x0  ; DAT_00450b58, DAT_00450b68
0041ba1f  7e4c                      JLE LAB_0041ba6d
0041ba21  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0041ba24  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0041ba2b  7e40                      JLE LAB_0041ba6d
0041ba2d  8bca                      MOV ECX,EDX
0041ba2f  8b6970                    MOV EBP,dword ptr [ECX + 0x70]
0041ba32  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041ba38  69ed78010000              IMUL EBP,EBP,0x178
0041ba3e  83bc29ac0700000e          CMP dword ptr [ECX + EBP*0x1 + 0x7ac],0xe
0041ba46  741d                      JZ LAB_0041ba65
0041ba48  8bca                      MOV ECX,EDX
0041ba4a  0fbe9180000000            MOVSX EDX,byte ptr [ECX + 0x80]
0041ba51  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
0041ba54  69d204010000              IMUL EDX,EDX,0x104
0041ba5a  2bca                      SUB ECX,EDX
0041ba5c  8d9c0b82000000            LEA EBX,[EBX + ECX*0x1 + 0x82]
0041ba63  eb03                      JMP LAB_0041ba68
LAB_0041ba65:
0041ba65  035a10                    ADD EBX,dword ptr [EDX + 0x10]
LAB_0041ba68:
0041ba68  8344241001                ADD dword ptr [ESP + local_14],0x1
LAB_0041ba6d:
0041ba6d  83c604                    ADD ESI,0x4
0041ba70  83c710                    ADD EDI,0x10
0041ba73  83c010                    ADD EAX,0x10
0041ba76  836c242c01                SUB dword ptr [ESP + Stack[0x8]],0x1
0041ba7b  0f858ffeffff              JNZ LAB_0041b910
0041ba81  8b7c2410                  MOV EDI,dword ptr [ESP + local_14]
0041ba85  85ff                      TEST EDI,EDI
0041ba87  0f85e9000000              JNZ LAB_0041bb76
0041ba8d  8b542420                  MOV EDX,dword ptr [ESP + local_4]
0041ba91  8b4c2418                  MOV ECX,dword ptr [ESP + local_c]
0041ba95  8d7750                    LEA ESI,[EDI + 0x50]
LAB_0041ba98:
0041ba98  807aff00                  CMP byte ptr [EDX + -0x1],0x0
0041ba9c  7421                      JZ LAB_0041babf
0041ba9e  8b41fc                    MOV EAX,dword ptr [ECX + -0x4]
0041baa1  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0041baa7  83bdf806000000            CMP dword ptr [EBP + 0x6f8],0x0
0041baae  750f                      JNZ LAB_0041babf
0041bab0  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041bab7  7e06                      JLE LAB_0041babf
0041bab9  035810                    ADD EBX,dword ptr [EAX + 0x10]
0041babc  83c701                    ADD EDI,0x1
LAB_0041babf:
0041babf  803a00                    CMP byte ptr [EDX],0x0
0041bac2  7420                      JZ LAB_0041bae4
0041bac4  8b01                      MOV EAX,dword ptr [ECX]
0041bac6  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0041bacc  83bdf806000000            CMP dword ptr [EBP + 0x6f8],0x0
0041bad3  750f                      JNZ LAB_0041bae4
0041bad5  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041badc  7e06                      JLE LAB_0041bae4
0041bade  035810                    ADD EBX,dword ptr [EAX + 0x10]
0041bae1  83c701                    ADD EDI,0x1
LAB_0041bae4:
0041bae4  807a0100                  CMP byte ptr [EDX + 0x1],0x0
0041bae8  7421                      JZ LAB_0041bb0b
0041baea  8b4104                    MOV EAX,dword ptr [ECX + 0x4]
0041baed  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0041baf3  83bdf806000000            CMP dword ptr [EBP + 0x6f8],0x0
0041bafa  750f                      JNZ LAB_0041bb0b
0041bafc  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041bb03  7e06                      JLE LAB_0041bb0b
0041bb05  035810                    ADD EBX,dword ptr [EAX + 0x10]
0041bb08  83c701                    ADD EDI,0x1
LAB_0041bb0b:
0041bb0b  807a0200                  CMP byte ptr [EDX + 0x2],0x0
0041bb0f  7421                      JZ LAB_0041bb32
0041bb11  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
0041bb14  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0041bb1a  83bdf806000000            CMP dword ptr [EBP + 0x6f8],0x0
0041bb21  750f                      JNZ LAB_0041bb32
0041bb23  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041bb2a  7e06                      JLE LAB_0041bb32
0041bb2c  035810                    ADD EBX,dword ptr [EAX + 0x10]
0041bb2f  83c701                    ADD EDI,0x1
LAB_0041bb32:
0041bb32  807a0300                  CMP byte ptr [EDX + 0x3],0x0
0041bb36  7421                      JZ LAB_0041bb59
0041bb38  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
0041bb3b  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0041bb41  83bdf806000000            CMP dword ptr [EBP + 0x6f8],0x0
0041bb48  750f                      JNZ LAB_0041bb59
0041bb4a  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041bb51  7e06                      JLE LAB_0041bb59
0041bb53  035810                    ADD EBX,dword ptr [EAX + 0x10]
0041bb56  83c701                    ADD EDI,0x1
LAB_0041bb59:
0041bb59  83c114                    ADD ECX,0x14
0041bb5c  83c205                    ADD EDX,0x5
0041bb5f  83ee01                    SUB ESI,0x1
0041bb62  0f8530ffffff              JNZ LAB_0041ba98
0041bb68  85ff                      TEST EDI,EDI
0041bb6a  750a                      JNZ LAB_0041bb76
0041bb6c  bb20030000                MOV EBX,0x320
0041bb71  bf01000000                MOV EDI,0x1
LAB_0041bb76:
0041bb76  8bc3                      MOV EAX,EBX
0041bb78  99                        CDQ
0041bb79  f7ff                      IDIV EDI
0041bb7b  8bf0                      MOV ESI,EAX
0041bb7d  81ee8d010000              SUB ESI,0x18d
0041bb83  7902                      JNS LAB_0041bb87
0041bb85  33f6                      XOR ESI,ESI
LAB_0041bb87:
0041bb87  8b5c241c                  MOV EBX,dword ptr [ESP + local_8]
0041bb8b  8b6c2414                  MOV EBP,dword ptr [ESP + local_10]
0041bb8f  69db90090000              IMUL EBX,EBX,0x990
0041bb95  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
0041bb9b  8b8413b05dd404            MOV EAX,dword ptr [EBX + EDX*0x1 + 0x4d45db0]
0041bba2  05e6fcffff                ADD EAX,0xfffffce6
0041bba7  3bf0                      CMP ESI,EAX
0041bba9  7e02                      JLE LAB_0041bbad
0041bbab  8bf0                      MOV ESI,EAX
LAB_0041bbad:
0041bbad  a1b00b4500                MOV EAX,[DAT_00450bb0]  ; DAT_00450bb0
0041bbb2  85c0                      TEST EAX,EAX
0041bbb4  7406                      JZ LAB_0041bbbc
0041bbb6  3bf0                      CMP ESI,EAX
0041bbb8  7e02                      JLE LAB_0041bbbc
0041bbba  8bf0                      MOV ESI,EAX
LAB_0041bbbc:
0041bbbc  8b3dc40b4500              MOV EDI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041bbc2  8bce                      MOV ECX,ESI
0041bbc4  2bcf                      SUB ECX,EDI
0041bbc6  b893244992                MOV EAX,0x92492493
0041bbcb  f7e9                      IMUL ECX
0041bbcd  a1c80b4500                MOV EAX,[DAT_00450bc8]  ; DAT_00450bc8
0041bbd2  03d1                      ADD EDX,ECX
0041bbd4  c1fa03                    SAR EDX,0x3
0041bbd7  8bca                      MOV ECX,EDX
0041bbd9  c1e91f                    SHR ECX,0x1f
0041bbdc  03ca                      ADD ECX,EDX
0041bbde  8d1440                    LEA EDX,[EAX + EAX*0x2]
0041bbe1  8d0c51                    LEA ECX,[ECX + EDX*0x2]
0041bbe4  b893244992                MOV EAX,0x92492493
0041bbe9  f7e9                      IMUL ECX
0041bbeb  03d1                      ADD EDX,ECX
0041bbed  c1fa02                    SAR EDX,0x2
0041bbf0  8bc2                      MOV EAX,EDX
0041bbf2  c1e81f                    SHR EAX,0x1f
0041bbf5  03c2                      ADD EAX,EDX
0041bbf7  a3c80b4500                MOV [DAT_00450bc8],EAX  ; DAT_00450bc8
0041bbfc  7515                      JNZ LAB_0041bc13
0041bbfe  3bf7                      CMP ESI,EDI
0041bc00  7e07                      JLE LAB_0041bc09
0041bc02  b801000000                MOV EAX,0x1
0041bc07  eb05                      JMP LAB_0041bc0e
LAB_0041bc09:
0041bc09  7d08                      JGE LAB_0041bc13
0041bc0b  83c8ff                    OR EAX,0xffffffff
LAB_0041bc0e:
0041bc0e  a3c80b4500                MOV [DAT_00450bc8],EAX  ; DAT_00450bc8
LAB_0041bc13:
0041bc13  8b0d740b4500              MOV ECX,dword ptr [DAT_00450b74]  ; DAT_00450b74
0041bc19  8b15840b4500              MOV EDX,dword ptr [DAT_00450b84]  ; DAT_00450b84
0041bc1f  03f8                      ADD EDI,EAX
0041bc21  85c9                      TEST ECX,ECX
0041bc23  893dc40b4500              MOV dword ptr [DAT_00450bc4],EDI  ; DAT_00450bc4
0041bc29  7410                      JZ LAB_0041bc3b
0041bc2b  85d2                      TEST EDX,EDX
0041bc2d  740c                      JZ LAB_0041bc3b
0041bc2f  8b3d7c0b4500              MOV EDI,dword ptr [DAT_00450b7c]  ; DAT_00450b7c
0041bc35  893dc40b4500              MOV dword ptr [DAT_00450bc4],EDI  ; DAT_00450bc4
LAB_0041bc3b:
0041bc3b  85ff                      TEST EDI,EDI
0041bc3d  7d08                      JGE LAB_0041bc47
0041bc3f  33ff                      XOR EDI,EDI
0041bc41  893dc40b4500              MOV dword ptr [DAT_00450bc4],EDI  ; DAT_00450bc4
LAB_0041bc47:
0041bc47  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
0041bc4d  8b9c03b05dd404            MOV EBX,dword ptr [EBX + EAX*0x1 + 0x4d45db0]
0041bc54  8d83e6fcffff              LEA EAX,[EBX + 0xfffffce6]
0041bc5a  3bf8                      CMP EDI,EAX
0041bc5c  7e08                      JLE LAB_0041bc66
0041bc5e  8bf8                      MOV EDI,EAX
0041bc60  893dc40b4500              MOV dword ptr [DAT_00450bc4],EDI  ; DAT_00450bc4
LAB_0041bc66:
0041bc66  85c9                      TEST ECX,ECX
0041bc68  740a                      JZ LAB_0041bc74
0041bc6a  85d2                      TEST EDX,EDX
0041bc6c  7406                      JZ LAB_0041bc74
0041bc6e  893d7c0b4500              MOV dword ptr [DAT_00450b7c],EDI  ; DAT_00450b7c
LAB_0041bc74:
0041bc74  8b4c2428                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0041bc78  51                        PUSH ECX
0041bc79  8bcd                      MOV ECX,EBP
0041bc7b  e8d0e5ffff                CALL FUN_0041a250  ; FUN_0041a250
0041bc80  5f                        POP EDI
0041bc81  5e                        POP ESI
0041bc82  5d                        POP EBP
0041bc83  5b                        POP EBX
0041bc84  83c414                    ADD ESP,0x14
0041bc87  c20800                    RET 0x8
