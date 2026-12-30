; Function: object_frame_advance (FUN_0040d960)
; Entry: 0x0040d960
; Size: 1219 bytes

FUN_0040d960:
0040d960  56                        PUSH ESI
0040d961  57                        PUSH EDI
0040d962  8bf1                      MOV ESI,ECX
0040d964  33ff                      XOR EDI,EDI
0040d966  39beb4000000              CMP dword ptr [ESI + 0xb4],EDI
0040d96c  ba03000000                MOV EDX,0x3
0040d971  7412                      JZ LAB_0040d985
0040d973  8b8668030000              MOV EAX,dword ptr [ESI + 0x368]
0040d979  3990f8060000              CMP dword ptr [EAX + 0x6f8],EDX
0040d97f  0f8599040000              JNZ LAB_0040de1e
LAB_0040d985:
0040d985  8b86ec000000              MOV EAX,dword ptr [ESI + 0xec]
0040d98b  3bc7                      CMP EAX,EDI
0040d98d  7e09                      JLE LAB_0040d998
0040d98f  83c0ff                    ADD EAX,-0x1
0040d992  8986ec000000              MOV dword ptr [ESI + 0xec],EAX
LAB_0040d998:
0040d998  39be98000000              CMP dword ptr [ESI + 0x98],EDI
0040d99e  0f8c7a040000              JL LAB_0040de1e
0040d9a4  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040d9a7  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040d9ad  69c078010000              IMUL EAX,EAX,0x178
0040d9b3  03c1                      ADD EAX,ECX
0040d9b5  83b82c08000002            CMP dword ptr [EAX + 0x82c],0x2
0040d9bc  0f845c040000              JZ LAB_0040de1e
0040d9c2  3991f8060000              CMP dword ptr [ECX + 0x6f8],EDX
0040d9c8  7531                      JNZ LAB_0040d9fb
0040d9ca  8b80c8070000              MOV EAX,dword ptr [EAX + 0x7c8]
0040d9d0  3bc7                      CMP EAX,EDI
0040d9d2  7e27                      JLE LAB_0040d9fb
0040d9d4  2986fc020000              SUB dword ptr [ESI + 0x2fc],EAX
0040d9da  39befc020000              CMP dword ptr [ESI + 0x2fc],EDI
0040d9e0  7f19                      JG LAB_0040d9fb
0040d9e2  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040d9e5  69d278010000              IMUL EDX,EDX,0x178
0040d9eb  89befc020000              MOV dword ptr [ESI + 0x2fc],EDI
0040d9f1  8b840acc070000            MOV EAX,dword ptr [EDX + ECX*0x1 + 0x7cc]
0040d9f8  894670                    MOV dword ptr [ESI + 0x70],EAX
LAB_0040d9fb:
0040d9fb  8b4608                    MOV EAX,dword ptr [ESI + 0x8]
0040d9fe  3bc7                      CMP EAX,EDI
0040da00  7e06                      JLE LAB_0040da08
0040da02  83c0ff                    ADD EAX,-0x1
0040da05  894608                    MOV dword ptr [ESI + 0x8],EAX
LAB_0040da08:
0040da08  8b4608                    MOV EAX,dword ptr [ESI + 0x8]
0040da0b  3bc7                      CMP EAX,EDI
0040da0d  7d06                      JGE LAB_0040da15
0040da0f  83c001                    ADD EAX,0x1
0040da12  894608                    MOV dword ptr [ESI + 0x8],EAX
LAB_0040da15:
0040da15  8b86b0000000              MOV EAX,dword ptr [ESI + 0xb0]
0040da1b  3bc7                      CMP EAX,EDI
0040da1d  7e09                      JLE LAB_0040da28
0040da1f  83c0ff                    ADD EAX,-0x1
0040da22  8986b0000000              MOV dword ptr [ESI + 0xb0],EAX
LAB_0040da28:
0040da28  8b86b8000000              MOV EAX,dword ptr [ESI + 0xb8]
0040da2e  3bc7                      CMP EAX,EDI
0040da30  7e09                      JLE LAB_0040da3b
0040da32  83c0ff                    ADD EAX,-0x1
0040da35  8986b8000000              MOV dword ptr [ESI + 0xb8],EAX
LAB_0040da3b:
0040da3b  8a86ea000000              MOV AL,byte ptr [ESI + 0xea]
0040da41  84c0                      TEST AL,AL
0040da43  7e08                      JLE LAB_0040da4d
0040da45  2c01                      SUB AL,0x1
0040da47  8886ea000000              MOV byte ptr [ESI + 0xea],AL
LAB_0040da4d:
0040da4d  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040da50  3b4674                    CMP EAX,dword ptr [ESI + 0x74]
0040da53  7424                      JZ LAB_0040da79
0040da55  69c078010000              IMUL EAX,EAX,0x178
0040da5b  8b840818090000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x918]
0040da62  3bc7                      CMP EAX,EDI
0040da64  7c0d                      JL LAB_0040da73
0040da66  8b4e10                    MOV ECX,dword ptr [ESI + 0x10]
0040da69  50                        PUSH EAX
0040da6a  51                        PUSH ECX
0040da6b  e840950000                CALL FUN_00416fb0  ; FUN_00416fb0
0040da70  83c408                    ADD ESP,0x8
LAB_0040da73:
0040da73  89be88000000              MOV dword ptr [ESI + 0x88],EDI
LAB_0040da79:
0040da79  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040da7f  83868800000001            ADD dword ptr [ESI + 0x88],0x1
0040da86  39b9f8060000              CMP dword ptr [ECX + 0x6f8],EDI
0040da8c  7c1e                      JL LAB_0040daac
0040da8e  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040da91  69d278010000              IMUL EDX,EDX,0x178
0040da97  39bc0aac070000            CMP dword ptr [EDX + ECX*0x1 + 0x7ac],EDI
0040da9e  750c                      JNZ LAB_0040daac
0040daa0  397e14                    CMP dword ptr [ESI + 0x14],EDI
0040daa3  7d07                      JGE LAB_0040daac
0040daa5  c74670d4000000            MOV dword ptr [ESI + 0x70],0xd4
LAB_0040daac:
0040daac  83b9f806000002            CMP dword ptr [ECX + 0x6f8],0x2
0040dab3  55                        PUSH EBP
0040dab4  bad0070000                MOV EDX,0x7d0
0040dab9  bd14000000                MOV EBP,0x14
0040dabe  753a                      JNZ LAB_0040dafa
0040dac0  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040dac3  69c078010000              IMUL EAX,EAX,0x178
0040dac9  399408ac070000            CMP dword ptr [EAX + ECX*0x1 + 0x7ac],EDX
0040dad0  7528                      JNZ LAB_0040dafa
0040dad2  397e14                    CMP dword ptr [ESI + 0x14],EDI
0040dad5  7523                      JNZ LAB_0040dafa
0040dad7  dd0520794400              FLD double ptr [DAT_00447920]  ; DAT_00447920
0040dadd  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040dae0  dfe0                      FNSTSW AX
0040dae2  f6c441                    TEST AH,0x41
0040dae5  7513                      JNZ LAB_0040dafa
0040dae7  dd05e8824400              FLD double ptr [DAT_004482e8]  ; DAT_004482e8
0040daed  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040daf0  dfe0                      FNSTSW AX
0040daf2  f6c405                    TEST AH,0x5
0040daf5  7a03                      JP LAB_0040dafa
0040daf7  896e70                    MOV dword ptr [ESI + 0x70],EBP
LAB_0040dafa:
0040dafa  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040dafd  69c078010000              IMUL EAX,EAX,0x178
0040db03  bf0e000000                MOV EDI,0xe
0040db08  39bc08ac070000            CMP dword ptr [EAX + ECX*0x1 + 0x7ac],EDI
0040db0f  7538                      JNZ LAB_0040db49
0040db11  83befc02000000            CMP dword ptr [ESI + 0x2fc],0x0
0040db18  7f2f                      JG LAB_0040db49
0040db1a  83bef402000000            CMP dword ptr [ESI + 0x2f4],0x0
0040db21  7d0f                      JGE LAB_0040db32
0040db23  83be6403000005            CMP dword ptr [ESI + 0x364],0x5
0040db2a  7406                      JZ LAB_0040db32
0040db2c  396c2414                  CMP dword ptr [ESP + Stack[0x8]],EBP
0040db30  7c0d                      JL LAB_0040db3f
LAB_0040db32:
0040db32  837e0800                  CMP dword ptr [ESI + 0x8],0x0
0040db36  7f07                      JG LAB_0040db3f
0040db38  c746081e000000            MOV dword ptr [ESI + 0x8],0x1e
LAB_0040db3f:
0040db3f  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
LAB_0040db49:
0040db49  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040db4c  69c078010000              IMUL EAX,EAX,0x178
0040db52  399408ac070000            CMP dword ptr [EAX + ECX*0x1 + 0x7ac],EDX
0040db59  751c                      JNZ LAB_0040db77
0040db5b  d9ee                      FLDZ
0040db5d  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040db60  dfe0                      FNSTSW AX
0040db62  f6c405                    TEST AH,0x5
0040db65  7a09                      JP LAB_0040db70
0040db67  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
0040db6e  eb07                      JMP LAB_0040db77
LAB_0040db70:
0040db70  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
LAB_0040db77:
0040db77  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040db7a  8b8688000000              MOV EAX,dword ptr [ESI + 0x88]
0040db80  69d278010000              IMUL EDX,EDX,0x178
0040db86  3b840ab0070000            CMP EAX,dword ptr [EDX + ECX*0x1 + 0x7b0]
0040db8d  0f8e60020000              JLE LAB_0040ddf3
0040db93  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040db96  69d278010000              IMUL EDX,EDX,0x178
0040db9c  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
0040dba6  8b840ab4070000            MOV EAX,dword ptr [EDX + ECX*0x1 + 0x7b4]
0040dbad  85c0                      TEST EAX,EAX
0040dbaf  0f843e020000              JZ LAB_0040ddf3
0040dbb5  894670                    MOV dword ptr [ESI + 0x70],EAX
0040dbb8  7d16                      JGE LAB_0040dbd0
0040dbba  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040dbbd  b001                      MOV AL,0x1
0040dbbf  2a8680000000              SUB AL,byte ptr [ESI + 0x80]
0040dbc5  f7da                      NEG EDX
0040dbc7  888680000000              MOV byte ptr [ESI + 0x80],AL
0040dbcd  895670                    MOV dword ptr [ESI + 0x70],EDX
LAB_0040dbd0:
0040dbd0  33ed                      XOR EBP,EBP
0040dbd2  817e70e7030000            CMP dword ptr [ESI + 0x70],0x3e7
0040dbd9  751e                      JNZ LAB_0040dbf9
0040dbdb  396e14                    CMP dword ptr [ESI + 0x14],EBP
0040dbde  7416                      JZ LAB_0040dbf6
0040dbe0  39a9f8060000              CMP dword ptr [ECX + 0x6f8],EBP
0040dbe6  750e                      JNZ LAB_0040dbf6
0040dbe8  bd01000000                MOV EBP,0x1
0040dbed  c74670d4000000            MOV dword ptr [ESI + 0x70],0xd4
0040dbf4  eb03                      JMP LAB_0040dbf9
LAB_0040dbf6:
0040dbf6  896e70                    MOV dword ptr [ESI + 0x70],EBP
LAB_0040dbf9:
0040dbf9  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040dbfc  85c0                      TEST EAX,EAX
0040dbfe  0f8c19020000              JL LAB_0040de1d
0040dc04  3d90010000                CMP EAX,0x190
0040dc09  0f8d0e020000              JGE LAB_0040de1d
0040dc0f  8b5674                    MOV EDX,dword ptr [ESI + 0x74]
0040dc12  69d278010000              IMUL EDX,EDX,0x178
0040dc18  39bc0aac070000            CMP dword ptr [EDX + ECX*0x1 + 0x7ac],EDI
0040dc1f  7571                      JNZ LAB_0040dc92
0040dc21  69c078010000              IMUL EAX,EAX,0x178
0040dc27  83bc08ac0700000d          CMP dword ptr [EAX + ECX*0x1 + 0x7ac],0xd
0040dc2f  7461                      JZ LAB_0040dc92
0040dc31  8b8664030000              MOV EAX,dword ptr [ESI + 0x364]
0040dc37  83f805                    CMP EAX,0x5
0040dc3a  7409                      JZ LAB_0040dc45
0040dc3c  83be4403000000            CMP dword ptr [ESI + 0x344],0x0
0040dc43  7409                      JZ LAB_0040dc4e
LAB_0040dc45:
0040dc45  833d300c450002            CMP dword ptr [DAT_00450c30],0x2  ; DAT_00450c30
0040dc4c  7444                      JZ LAB_0040dc92
LAB_0040dc4e:
0040dc4e  8b542410                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0040dc52  83fa01                    CMP EDX,0x1
0040dc55  7405                      JZ LAB_0040dc5c
0040dc57  83fa04                    CMP EDX,0x4
0040dc5a  752f                      JNZ LAB_0040dc8b
LAB_0040dc5c:
0040dc5c  83f805                    CMP EAX,0x5
0040dc5f  7409                      JZ LAB_0040dc6a
0040dc61  83be4403000000            CMP dword ptr [ESI + 0x344],0x0
0040dc68  7421                      JZ LAB_0040dc8b
LAB_0040dc6a:
0040dc6a  8bb9f4060000              MOV EDI,dword ptr [ECX + 0x6f4]
0040dc70  b867666666                MOV EAX,0x66666667
0040dc75  f7ef                      IMUL EDI
0040dc77  c1fa02                    SAR EDX,0x2
0040dc7a  8bc2                      MOV EAX,EDX
0040dc7c  c1e81f                    SHR EAX,0x1f
0040dc7f  03c2                      ADD EAX,EDX
0040dc81  83f803                    CMP EAX,0x3
0040dc84  7505                      JNZ LAB_0040dc8b
0040dc86  83ff26                    CMP EDI,0x26
0040dc89  7507                      JNZ LAB_0040dc92
LAB_0040dc8b:
0040dc8b  c746080f000000            MOV dword ptr [ESI + 0x8],0xf
LAB_0040dc92:
0040dc92  817e70d4000000            CMP dword ptr [ESI + 0x70],0xd4
0040dc99  7564                      JNZ LAB_0040dcff
0040dc9b  85ed                      TEST EBP,EBP
0040dc9d  7560                      JNZ LAB_0040dcff
0040dc9f  8a86d0000000              MOV AL,byte ptr [ESI + 0xd0]
0040dca5  dd4150                    FLD double ptr [ECX + 0x50]
0040dca8  3c01                      CMP AL,0x1
0040dcaa  dd5e48                    FSTP double ptr [ESI + 0x48]
0040dcad  750e                      JNZ LAB_0040dcbd
0040dcaf  80becf00000000            CMP byte ptr [ESI + 0xcf],0x0
0040dcb6  7505                      JNZ LAB_0040dcbd
0040dcb8  dd4158                    FLD double ptr [ECX + 0x58]
0040dcbb  eb12                      JMP LAB_0040dccf
LAB_0040dcbd:
0040dcbd  80becf00000001            CMP byte ptr [ESI + 0xcf],0x1
0040dcc4  750c                      JNZ LAB_0040dcd2
0040dcc6  84c0                      TEST AL,AL
0040dcc8  7508                      JNZ LAB_0040dcd2
0040dcca  dd4158                    FLD double ptr [ECX + 0x58]
0040dccd  d9e0                      FCHS
LAB_0040dccf:
0040dccf  dd5e40                    FSTP double ptr [ESI + 0x40]
LAB_0040dcd2:
0040dcd2  8a86cd000000              MOV AL,byte ptr [ESI + 0xcd]
0040dcd8  84c0                      TEST AL,AL
0040dcda  7414                      JZ LAB_0040dcf0
0040dcdc  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
0040dce3  7507                      JNZ LAB_0040dcec
0040dce5  dd4160                    FLD double ptr [ECX + 0x60]
0040dce8  d9e0                      FCHS
0040dcea  eb10                      JMP LAB_0040dcfc
LAB_0040dcec:
0040dcec  84c0                      TEST AL,AL
0040dcee  750f                      JNZ LAB_0040dcff
LAB_0040dcf0:
0040dcf0  80bece00000000            CMP byte ptr [ESI + 0xce],0x0
0040dcf7  7406                      JZ LAB_0040dcff
0040dcf9  dd4160                    FLD double ptr [ECX + 0x60]
LAB_0040dcfc:
0040dcfc  dd5e50                    FSTP double ptr [ESI + 0x50]
LAB_0040dcff:
0040dcff  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040dd02  3d90010000                CMP EAX,0x190
0040dd07  7d1e                      JGE LAB_0040dd27
0040dd09  69c078010000              IMUL EAX,EAX,0x178
0040dd0f  8b840818090000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x918]
0040dd16  85c0                      TEST EAX,EAX
0040dd18  7c0d                      JL LAB_0040dd27
0040dd1a  8b4e10                    MOV ECX,dword ptr [ESI + 0x10]
0040dd1d  50                        PUSH EAX
0040dd1e  51                        PUSH ECX
0040dd1f  e88c920000                CALL FUN_00416fb0  ; FUN_00416fb0
0040dd24  83c408                    ADD ESP,0x8
LAB_0040dd27:
0040dd27  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040dd2a  8bbe68030000              MOV EDI,dword ptr [ESI + 0x368]
0040dd30  69d278010000              IMUL EDX,EDX,0x178
0040dd36  8b8c3af0070000            MOV ECX,dword ptr [EDX + EDI*0x1 + 0x7f0]
0040dd3d  85c9                      TEST ECX,ECX
0040dd3f  8d043a                    LEA EAX,[EDX + EDI*0x1]
0040dd42  0f8dab000000              JGE LAB_0040ddf3
0040dd48  833d34d0440000            CMP dword ptr [DAT_0044d034],0x0  ; DAT_0044d034
0040dd4f  0f849e000000              JZ LAB_0040ddf3
0040dd55  8b9608030000              MOV EDX,dword ptr [ESI + 0x308]
0040dd5b  3bd1                      CMP EDX,ECX
0040dd5d  7c22                      JL LAB_0040dd81
0040dd5f  8bc1                      MOV EAX,ECX
0040dd61  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
0040dd64  69c978010000              IMUL ECX,ECX,0x178
0040dd6a  03c2                      ADD EAX,EDX
0040dd6c  898608030000              MOV dword ptr [ESI + 0x308],EAX
0040dd72  8b9439f0070000            MOV EDX,dword ptr [ECX + EDI*0x1 + 0x7f0]
0040dd79  299650030000              SUB dword ptr [ESI + 0x350],EDX
0040dd7f  eb09                      JMP LAB_0040dd8a
LAB_0040dd81:
0040dd81  8b80cc070000              MOV EAX,dword ptr [EAX + 0x7cc]
0040dd87  894670                    MOV dword ptr [ESI + 0x70],EAX
LAB_0040dd8a:
0040dd8a  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
0040dd8d  69c978010000              IMUL ECX,ECX,0x178
0040dd93  8b8439cc070000            MOV EAX,dword ptr [ECX + EDI*0x1 + 0x7cc]
0040dd9a  85c0                      TEST EAX,EAX
0040dd9c  7e55                      JLE LAB_0040ddf3
0040dd9e  8a8ecf000000              MOV CL,byte ptr [ESI + 0xcf]
0040dda4  80f901                    CMP CL,0x1
0040dda7  751b                      JNZ LAB_0040ddc4
0040dda9  80bed000000000            CMP byte ptr [ESI + 0xd0],0x0
0040ddb0  7512                      JNZ LAB_0040ddc4
0040ddb2  837e1400                  CMP dword ptr [ESI + 0x14],0x0
0040ddb6  750c                      JNZ LAB_0040ddc4
0040ddb8  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
0040ddbf  7503                      JNZ LAB_0040ddc4
0040ddc1  894670                    MOV dword ptr [ESI + 0x70],EAX
LAB_0040ddc4:
0040ddc4  84c9                      TEST CL,CL
0040ddc6  752b                      JNZ LAB_0040ddf3
0040ddc8  80bed000000001            CMP byte ptr [ESI + 0xd0],0x1
0040ddcf  7522                      JNZ LAB_0040ddf3
0040ddd1  837e1400                  CMP dword ptr [ESI + 0x14],0x0
0040ddd5  751c                      JNZ LAB_0040ddf3
0040ddd7  80be8000000001            CMP byte ptr [ESI + 0x80],0x1
0040ddde  7513                      JNZ LAB_0040ddf3
0040dde0  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040dde3  69d278010000              IMUL EDX,EDX,0x178
0040dde9  8b843acc070000            MOV EAX,dword ptr [EDX + EDI*0x1 + 0x7cc]
0040ddf0  894670                    MOV dword ptr [ESI + 0x70],EAX
LAB_0040ddf3:
0040ddf3  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040ddf6  83f86e                    CMP EAX,0x6e
0040ddf9  7405                      JZ LAB_0040de00
0040ddfb  83f872                    CMP EAX,0x72
0040ddfe  7507                      JNZ LAB_0040de07
LAB_0040de00:
0040de00  c686c100000003            MOV byte ptr [ESI + 0xc1],0x3
LAB_0040de07:
0040de07  817e70ca000000            CMP dword ptr [ESI + 0x70],0xca
0040de0e  7507                      JNZ LAB_0040de17
0040de10  c7460814000000            MOV dword ptr [ESI + 0x8],0x14
LAB_0040de17:
0040de17  8b4e70                    MOV ECX,dword ptr [ESI + 0x70]
0040de1a  894e74                    MOV dword ptr [ESI + 0x74],ECX
LAB_0040de1d:
0040de1d  5d                        POP EBP
LAB_0040de1e:
0040de1e  5f                        POP EDI
0040de1f  5e                        POP ESI
0040de20  c20800                    RET 0x8
