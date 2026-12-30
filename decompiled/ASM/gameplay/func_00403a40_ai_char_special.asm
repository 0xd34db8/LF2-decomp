; Function: ai_char_special (FUN_00403a40)
; Entry: 0x00403a40
; Size: 10071 bytes

FUN_00403a40:
00403a40  a118f64400                MOV EAX,[DAT_0044f618]  ; DAT_0044f618
00403a45  83ec08                    SUB ESP,0x8
00403a48  56                        PUSH ESI
00403a49  83c001                    ADD EAX,0x1
00403a4c  50                        PUSH EAX
00403a4d  6a3c                      PUSH 0x3c
00403a4f  8bf1                      MOV ESI,ECX
00403a51  e81a370100                CALL FUN_00417170  ; FUN_00417170
00403a56  83c408                    ADD ESP,0x8
00403a59  85c0                      TEST EAX,EAX
00403a5b  7e09                      JLE LAB_00403a66
00403a5d  33c0                      XOR EAX,EAX
00403a5f  5e                        POP ESI
00403a60  83c408                    ADD ESP,0x8
00403a63  c21c00                    RET 0x1c
LAB_00403a66:
00403a66  53                        PUSH EBX
00403a67  55                        PUSH EBP
00403a68  8b6c2418                  MOV EBP,dword ptr [ESP + Stack[0x4]]
00403a6c  57                        PUSH EDI
00403a6d  8b7c2420                  MOV EDI,dword ptr [ESP + Stack[0x8]]
00403a71  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403a78  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00403a7e  83baf406000002            CMP dword ptr [EDX + 0x6f4],0x2
00403a85  0f85f8030000              JNZ LAB_00403e83
00403a8b  6a0a                      PUSH 0xa
00403a8d  6a3d                      PUSH 0x3d
00403a8f  e8dc360100                CALL FUN_00417170  ; FUN_00417170
00403a94  83c408                    ADD ESP,0x8
00403a97  85c0                      TEST EAX,EAX
00403a99  756e                      JNZ LAB_00403b09
00403a9b  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
00403aa2  81bb080300005e010000      CMP dword ptr [EBX + 0x308],0x15e
00403aac  7e5b                      JLE LAB_00403b09
00403aae  8bc3                      MOV EAX,EBX
00403ab0  8b8800030000              MOV ECX,dword ptr [EAX + 0x300]
00403ab6  83e946                    SUB ECX,0x46
00403ab9  3988fc020000              CMP dword ptr [EAX + 0x2fc],ECX
00403abf  7d10                      JGE LAB_00403ad1
00403ac1  81bbfc0200008c000000      CMP dword ptr [EBX + 0x2fc],0x8c
00403acb  0f8c131b0000              JL LAB_004055e4
LAB_00403ad1:
00403ad1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403ad8  8b8100030000              MOV EAX,dword ptr [ECX + 0x300]
00403ade  8d1440                    LEA EDX,[EAX + EAX*0x2]
00403ae1  b867666666                MOV EAX,0x66666667
00403ae6  f7ea                      IMUL EDX
00403ae8  d1fa                      SAR EDX,0x1
00403aea  8bc2                      MOV EAX,EDX
00403aec  c1e81f                    SHR EAX,0x1f
00403aef  03c2                      ADD EAX,EDX
00403af1  3981fc020000              CMP dword ptr [ECX + 0x2fc],EAX
00403af7  7d10                      JGE LAB_00403b09
00403af9  81bbfc0200008c000000      CMP dword ptr [EBX + 0x2fc],0x8c
00403b03  0f8ddb1a0000              JGE LAB_004055e4
LAB_00403b09:
00403b09  817c243010270000          CMP dword ptr [ESP + Stack[0x18]],0x2710
00403b11  7d27                      JGE LAB_00403b3a
00403b13  6a1e                      PUSH 0x1e
00403b15  6a3e                      PUSH 0x3e
00403b17  e854360100                CALL FUN_00417170  ; FUN_00417170
00403b1c  83c408                    ADD ESP,0x8
00403b1f  85c0                      TEST EAX,EAX
00403b21  7517                      JNZ LAB_00403b3a
00403b23  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403b2a  81b808030000fa000000      CMP dword ptr [EAX + 0x308],0xfa
00403b34  0f8fbd170000              JG LAB_004052f7
LAB_00403b3a:
00403b3a  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00403b41  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00403b47  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
00403b4d  83f802                    CMP EAX,0x2
00403b50  0f84d8000000              JZ LAB_00403c2e
00403b56  83f809                    CMP EAX,0x9
00403b59  0f84cf000000              JZ LAB_00403c2e
00403b5f  83f80a                    CMP EAX,0xa
00403b62  0f84c6000000              JZ LAB_00403c2e
00403b68  83f80b                    CMP EAX,0xb
00403b6b  0f84bd000000              JZ LAB_00403c2e
00403b71  83f821                    CMP EAX,0x21
00403b74  0f84b4000000              JZ LAB_00403c2e
00403b7a  83f822                    CMP EAX,0x22
00403b7d  0f84ab000000              JZ LAB_00403c2e
00403b83  6a0f                      PUSH 0xf
00403b85  6a40                      PUSH 0x40
00403b87  e8e4350100                CALL FUN_00417170  ; FUN_00417170
00403b8c  83c408                    ADD ESP,0x8
00403b8f  85c0                      TEST EAX,EAX
00403b91  0f850a010000              JNZ LAB_00403ca1
00403b97  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00403b9e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403ba5  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00403ba8  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
00403bab  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00403baf  2bc3                      SUB EAX,EBX
00403bb1  50                        PUSH EAX
00403bb2  e829f9ffff                CALL FUN_004034e0  ; FUN_004034e0
00403bb7  83c404                    ADD ESP,0x4
00403bba  83f864                    CMP EAX,0x64
00403bbd  0f8ede000000              JLE LAB_00403ca1
00403bc3  3dfa000000                CMP EAX,0xfa
00403bc8  0f8dd3000000              JGE LAB_00403ca1
00403bce  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00403bd1  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00403bd4  50                        PUSH EAX
00403bd5  e806f9ffff                CALL FUN_004034e0  ; FUN_004034e0
00403bda  83c404                    ADD ESP,0x4
00403bdd  83f81e                    CMP EAX,0x1e
00403be0  0f8dbb000000              JGE LAB_00403ca1
00403be6  83b90803000064            CMP dword ptr [ECX + 0x308],0x64
00403bed  0f8eae000000              JLE LAB_00403ca1
00403bf3  81ba08030000aa000000      CMP dword ptr [EDX + 0x308],0xaa
00403bfd  0f8e9e000000              JLE LAB_00403ca1
00403c03  837c242c00                CMP dword ptr [ESP + Stack[0x14]],0x0
00403c08  0f8593000000              JNZ LAB_00403ca1
LAB_00403c0e:
00403c0e  395c2420                  CMP dword ptr [ESP + Stack[0x8]],EBX
00403c12  0f8ee9220000              JLE LAB_00405f01
00403c18  5f                        POP EDI
00403c19  5d                        POP EBP
00403c1a  5b                        POP EBX
00403c1b  c681d800000003            MOV byte ptr [ECX + 0xd8],0x3
00403c22  b801000000                MOV EAX,0x1
00403c27  5e                        POP ESI
00403c28  83c408                    ADD ESP,0x8
00403c2b  c21c00                    RET 0x1c
LAB_00403c2e:
00403c2e  6a0f                      PUSH 0xf
00403c30  6a3f                      PUSH 0x3f
00403c32  e839350100                CALL FUN_00417170  ; FUN_00417170
00403c37  83c408                    ADD ESP,0x8
00403c3a  85c0                      TEST EAX,EAX
00403c3c  7563                      JNZ LAB_00403ca1
00403c3e  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00403c45  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403c4c  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00403c4f  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
00403c52  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00403c56  2bc3                      SUB EAX,EBX
00403c58  50                        PUSH EAX
00403c59  e882f8ffff                CALL FUN_004034e0  ; FUN_004034e0
00403c5e  83c404                    ADD ESP,0x4
00403c61  83f864                    CMP EAX,0x64
00403c64  7e3b                      JLE LAB_00403ca1
00403c66  3df4010000                CMP EAX,0x1f4
00403c6b  7d34                      JGE LAB_00403ca1
00403c6d  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00403c70  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00403c73  50                        PUSH EAX
00403c74  e867f8ffff                CALL FUN_004034e0  ; FUN_004034e0
00403c79  83c404                    ADD ESP,0x4
00403c7c  83f81e                    CMP EAX,0x1e
00403c7f  7d20                      JGE LAB_00403ca1
00403c81  83b90803000064            CMP dword ptr [ECX + 0x308],0x64
00403c88  7e17                      JLE LAB_00403ca1
00403c8a  81ba08030000dc000000      CMP dword ptr [EDX + 0x308],0xdc
00403c94  7e0b                      JLE LAB_00403ca1
00403c96  837c242c00                CMP dword ptr [ESP + Stack[0x14]],0x0
00403c9b  0f846dffffff              JZ LAB_00403c0e
LAB_00403ca1:
00403ca1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403ca8  83b99800000000            CMP dword ptr [ECX + 0x98],0x0
00403caf  740a                      JZ LAB_00403cbb
00403cb1  83797009                  CMP dword ptr [ECX + 0x70],0x9
00403cb5  0f8dc8010000              JGE LAB_00403e83
LAB_00403cbb:
00403cbb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403cc2  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
00403cc8  83ea46                    SUB EDX,0x46
00403ccb  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
00403cd1  7d10                      JGE LAB_00403ce3
00403cd3  81b9fc0200008c000000      CMP dword ptr [ECX + 0x2fc],0x8c
00403cdd  0f8ca0010000              JL LAB_00403e83
LAB_00403ce3:
00403ce3  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
00403cea  8b8300030000              MOV EAX,dword ptr [EBX + 0x300]
00403cf0  8d1440                    LEA EDX,[EAX + EAX*0x2]
00403cf3  b867666666                MOV EAX,0x66666667
00403cf8  f7ea                      IMUL EDX
00403cfa  d1fa                      SAR EDX,0x1
00403cfc  8bc2                      MOV EAX,EDX
00403cfe  c1e81f                    SHR EAX,0x1f
00403d01  03c2                      ADD EAX,EDX
00403d03  3983fc020000              CMP dword ptr [EBX + 0x2fc],EAX
00403d09  7d10                      JGE LAB_00403d1b
00403d0b  81b9fc0200008c000000      CMP dword ptr [ECX + 0x2fc],0x8c
00403d15  0f8d68010000              JGE LAB_00403e83
LAB_00403d1b:
00403d1b  837c243400                CMP dword ptr [ESP + Stack[0x1c]],0x0
00403d20  0f855d010000              JNZ LAB_00403e83
00403d26  33ed                      XOR EBP,EBP
00403d28  8d9694010000              LEA EDX,[ESI + 0x194]
00403d2e  896c242c                  MOV dword ptr [ESP + Stack[0x14]],EBP
00403d32  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
LAB_00403d36:
00403d36  3bef                      CMP EBP,EDI
00403d38  0f8426010000              JZ LAB_00403e64
00403d3e  807c2e0400                CMP byte ptr [ESI + EBP*0x1 + 0x4],0x0
00403d43  0f841b010000              JZ LAB_00403e64
00403d49  8b1a                      MOV EBX,dword ptr [EDX]
00403d4b  8b8364030000              MOV EAX,dword ptr [EBX + 0x364]
00403d51  85c0                      TEST EAX,EAX
00403d53  0f840b010000              JZ LAB_00403e64
00403d59  3b8164030000              CMP EAX,dword ptr [ECX + 0x364]
00403d5f  0f85ff000000              JNZ LAB_00403e64
00403d65  8b4310                    MOV EAX,dword ptr [EBX + 0x10]
00403d68  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00403d6b  50                        PUSH EAX
00403d6c  e86ff7ffff                CALL FUN_004034e0  ; FUN_004034e0
00403d71  83c404                    ADD ESP,0x4
00403d74  3dfa000000                CMP EAX,0xfa
00403d79  89442414                  MOV dword ptr [ESP + local_4],EAX
00403d7d  0f8de1000000              JGE LAB_00403e64
00403d83  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
00403d86  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00403d89  50                        PUSH EAX
00403d8a  e851f7ffff                CALL FUN_004034e0  ; FUN_004034e0
00403d8f  83c404                    ADD ESP,0x4
00403d92  83f83c                    CMP EAX,0x3c
00403d95  89442410                  MOV dword ptr [ESP + local_8],EAX
00403d99  0f8dc5000000              JGE LAB_00403e64
00403d9f  81b9080300005e010000      CMP dword ptr [ECX + 0x308],0x15e
00403da9  0f8eb5000000              JLE LAB_00403e64
00403daf  8bd3                      MOV EDX,EBX
00403db1  8baa00030000              MOV EBP,dword ptr [EDX + 0x300]
00403db7  83ed5a                    SUB EBP,0x5a
00403dba  39aafc020000              CMP dword ptr [EDX + 0x2fc],EBP
00403dc0  7d0e                      JGE LAB_00403dd0
00403dc2  8b93fc020000              MOV EDX,dword ptr [EBX + 0x2fc]
00403dc8  81fa8c000000              CMP EDX,0x8c
00403dce  7c39                      JL LAB_00403e09
LAB_00403dd0:
00403dd0  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00403dd4  8b2a                      MOV EBP,dword ptr [EDX]
00403dd6  8b8500030000              MOV EAX,dword ptr [EBP + 0x300]
00403ddc  8d1440                    LEA EDX,[EAX + EAX*0x2]
00403ddf  b867666666                MOV EAX,0x66666667
00403de4  f7ea                      IMUL EDX
00403de6  d1fa                      SAR EDX,0x1
00403de8  8bc2                      MOV EAX,EDX
00403dea  c1e81f                    SHR EAX,0x1f
00403ded  03c2                      ADD EAX,EDX
00403def  3985fc020000              CMP dword ptr [EBP + 0x2fc],EAX
00403df5  7d69                      JGE LAB_00403e60
00403df7  8b93fc020000              MOV EDX,dword ptr [EBX + 0x2fc]
00403dfd  81fa8c000000              CMP EDX,0x8c
00403e03  7c5b                      JL LAB_00403e60
00403e05  8b442410                  MOV EAX,dword ptr [ESP + local_8]
LAB_00403e09:
00403e09  85d2                      TEST EDX,EDX
00403e0b  8b6c242c                  MOV EBP,dword ptr [ESP + Stack[0x14]]
00403e0f  7e53                      JLE LAB_00403e64
00403e11  8b542414                  MOV EDX,dword ptr [ESP + local_4]
00403e15  8d1c10                    LEA EBX,[EAX + EDX*0x1]
00403e18  b856555555                MOV EAX,0x55555556
00403e1d  f76c2430                  IMUL dword ptr [ESP + Stack[0x18]]
00403e21  8bc2                      MOV EAX,EDX
00403e23  c1e81f                    SHR EAX,0x1f
00403e26  03c2                      ADD EAX,EDX
00403e28  3bd8                      CMP EBX,EAX
00403e2a  7d38                      JGE LAB_00403e64
00403e2c  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00403e33  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00403e36  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
00403e39  0f8e28010000              JLE LAB_00403f67
00403e3f  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403e46  c681d000000001            MOV byte ptr [ECX + 0xd0],0x1
00403e4d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00403e54  c682cf00000000            MOV byte ptr [EDX + 0xcf],0x0
00403e5b  e923010000                JMP LAB_00403f83
LAB_00403e60:
00403e60  8b6c242c                  MOV EBP,dword ptr [ESP + Stack[0x14]]
LAB_00403e64:
00403e64  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00403e68  83c501                    ADD EBP,0x1
00403e6b  83c204                    ADD EDX,0x4
00403e6e  83fd14                    CMP EBP,0x14
00403e71  896c242c                  MOV dword ptr [ESP + Stack[0x14]],EBP
00403e75  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
00403e79  0f8cb7feffff              JL LAB_00403d36
00403e7f  8b6c241c                  MOV EBP,dword ptr [ESP + Stack[0x4]]
LAB_00403e83:
00403e83  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
00403e89  83b8f406000001            CMP dword ptr [EAX + 0x6f4],0x1
00403e90  8b5c2428                  MOV EBX,dword ptr [ESP + Stack[0x10]]
00403e94  0f854a030000              JNZ LAB_004041e4
00403e9a  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00403e9d  3d04010000                CMP EAX,0x104
00403ea2  0f8cae010000              JL LAB_00404056
00403ea8  3d21010000                CMP EAX,0x121
00403ead  0f8fa3010000              JG LAB_00404056
00403eb3  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00403eba  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00403ebd  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00403ec0  50                        PUSH EAX
00403ec1  e81af6ffff                CALL FUN_004034e0  ; FUN_004034e0
00403ec6  83c404                    ADD ESP,0x4
00403ec9  83f864                    CMP EAX,0x64
00403ecc  0f8d84010000              JGE LAB_00404056
00403ed2  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00403ed5  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00403ed8  50                        PUSH EAX
00403ed9  e802f6ffff                CALL FUN_004034e0  ; FUN_004034e0
00403ede  83c404                    ADD ESP,0x4
00403ee1  83f807                    CMP EAX,0x7
00403ee4  0f8d6c010000              JGE LAB_00404056
00403eea  837a1400                  CMP dword ptr [EDX + 0x14],0x0
00403eee  7516                      JNZ LAB_00403f06
00403ef0  83791400                  CMP dword ptr [ECX + 0x14],0x0
00403ef4  7510                      JNZ LAB_00403f06
00403ef6  6a03                      PUSH 0x3
00403ef8  6a41                      PUSH 0x41
00403efa  e871320100                CALL FUN_00417170  ; FUN_00417170
00403eff  83c408                    ADD ESP,0x8
00403f02  85c0                      TEST EAX,EAX
00403f04  7436                      JZ LAB_00403f3c
LAB_00403f06:
00403f06  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00403f0d  83791400                  CMP dword ptr [ECX + 0x14],0x0
00403f11  0f8dc0000000              JGE LAB_00403fd7
00403f17  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00403f1e  837a1400                  CMP dword ptr [EDX + 0x14],0x0
00403f22  0f8daf000000              JGE LAB_00403fd7
00403f28  6a07                      PUSH 0x7
00403f2a  6a42                      PUSH 0x42
00403f2c  e83f320100                CALL FUN_00417170  ; FUN_00417170
00403f31  83c408                    ADD ESP,0x8
00403f34  85c0                      TEST EAX,EAX
00403f36  0f859b000000              JNZ LAB_00403fd7
LAB_00403f3c:
00403f3c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403f43  c680d100000001            MOV byte ptr [EAX + 0xd1],0x1
00403f4a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403f51  5f                        POP EDI
00403f52  5d                        POP EBP
00403f53  5b                        POP EBX
00403f54  c681ca00000000            MOV byte ptr [ECX + 0xca],0x0
00403f5b  b801000000                MOV EAX,0x1
00403f60  5e                        POP ESI
00403f61  83c408                    ADD ESP,0x8
00403f64  c21c00                    RET 0x1c
LAB_00403f67:
00403f67  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00403f6e  c680d000000000            MOV byte ptr [EAX + 0xd0],0x0
00403f75  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00403f7c  c681cf00000001            MOV byte ptr [ECX + 0xcf],0x1
LAB_00403f83:
00403f83  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
00403f8a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00403f91  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00403f94  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
00403f97  3bc1                      CMP EAX,ECX
00403f99  7e0b                      JLE LAB_00403fa6
00403f9b  80bf8000000000            CMP byte ptr [EDI + 0x80],0x0
00403fa2  741d                      JZ LAB_00403fc1
00403fa4  3bc1                      CMP EAX,ECX
LAB_00403fa6:
00403fa6  7d09                      JGE LAB_00403fb1
00403fa8  80bf8000000001            CMP byte ptr [EDI + 0x80],0x1
00403faf  7410                      JZ LAB_00403fc1
LAB_00403fb1:
00403fb1  2bc1                      SUB EAX,ECX
00403fb3  50                        PUSH EAX
00403fb4  e827f5ffff                CALL FUN_004034e0  ; FUN_004034e0
00403fb9  83c404                    ADD ESP,0x4
00403fbc  83f805                    CMP EAX,0x5
00403fbf  7d07                      JGE LAB_00403fc8
LAB_00403fc1:
00403fc1  c687da00000003            MOV byte ptr [EDI + 0xda],0x3
LAB_00403fc8:
00403fc8  5f                        POP EDI
00403fc9  5d                        POP EBP
00403fca  5b                        POP EBX
00403fcb  b801000000                MOV EAX,0x1
00403fd0  5e                        POP ESI
00403fd1  83c408                    ADD ESP,0x8
00403fd4  c21c00                    RET 0x1c
LAB_00403fd7:
00403fd7  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00403fde  837a1400                  CMP dword ptr [EDX + 0x14],0x0
00403fe2  7d10                      JGE LAB_00403ff4
00403fe4  6a05                      PUSH 0x5
00403fe6  6a43                      PUSH 0x43
00403fe8  e883310100                CALL FUN_00417170  ; FUN_00417170
00403fed  83c408                    ADD ESP,0x8
00403ff0  85c0                      TEST EAX,EAX
00403ff2  7410                      JZ LAB_00404004
LAB_00403ff4:
00403ff4  6a1e                      PUSH 0x1e
00403ff6  6a44                      PUSH 0x44
00403ff8  e873310100                CALL FUN_00417170  ; FUN_00417170
00403ffd  83c408                    ADD ESP,0x8
00404000  85c0                      TEST EAX,EAX
00404002  7543                      JNZ LAB_00404047
LAB_00404004:
00404004  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040400b  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404012  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00404015  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00404018  3bca                      CMP ECX,EDX
0040401a  7e0b                      JLE LAB_00404027
0040401c  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
00404023  740d                      JZ LAB_00404032
00404025  3bca                      CMP ECX,EDX
LAB_00404027:
00404027  7d10                      JGE LAB_00404039
00404029  80b88000000001            CMP byte ptr [EAX + 0x80],0x1
00404030  7507                      JNZ LAB_00404039
LAB_00404032:
00404032  c680d200000001            MOV byte ptr [EAX + 0xd2],0x1
LAB_00404039:
00404039  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00404040  c682cb00000000            MOV byte ptr [EDX + 0xcb],0x0
LAB_00404047:
00404047  5f                        POP EDI
00404048  5d                        POP EBP
00404049  5b                        POP EBX
0040404a  b801000000                MOV EAX,0x1
0040404f  5e                        POP ESI
00404050  83c408                    ADD ESP,0x8
00404053  c21c00                    RET 0x1c
LAB_00404056:
00404056  6a07                      PUSH 0x7
00404058  6a45                      PUSH 0x45
0040405a  e811310100                CALL FUN_00417170  ; FUN_00417170
0040405f  83c408                    ADD ESP,0x8
00404062  85c0                      TEST EAX,EAX
00404064  0f8588000000              JNZ LAB_004040f2
0040406a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404071  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404078  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040407b  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
0040407e  50                        PUSH EAX
0040407f  e85cf4ffff                CALL FUN_004034e0  ; FUN_004034e0
00404084  83c404                    ADD ESP,0x4
00404087  3d96000000                CMP EAX,0x96
0040408c  7d64                      JGE LAB_004040f2
0040408e  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404091  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404094  52                        PUSH EDX
00404095  e846f4ffff                CALL FUN_004034e0  ; FUN_004034e0
0040409a  83c404                    ADD ESP,0x4
0040409d  83f808                    CMP EAX,0x8
004040a0  7d50                      JGE LAB_004040f2
004040a2  81b90803000096000000      CMP dword ptr [ECX + 0x308],0x96
004040ac  7e44                      JLE LAB_004040f2
004040ae  6a0a                      PUSH 0xa
004040b0  6a46                      PUSH 0x46
004040b2  e8b9300100                CALL FUN_00417170  ; FUN_00417170
004040b7  83c408                    ADD ESP,0x8
004040ba  85c0                      TEST EAX,EAX
004040bc  7509                      JNZ LAB_004040c7
004040be  83fb03                    CMP EBX,0x3
004040c1  0f85ae090000              JNZ LAB_00404a75
LAB_004040c7:
004040c7  6a03                      PUSH 0x3
004040c9  6a47                      PUSH 0x47
004040cb  e8a0300100                CALL FUN_00417170  ; FUN_00417170
004040d0  83c408                    ADD ESP,0x8
004040d3  85c0                      TEST EAX,EAX
004040d5  7e1b                      JLE LAB_004040f2
004040d7  83fb10                    CMP EBX,0x10
004040da  0f8495090000              JZ LAB_00404a75
004040e0  83fb08                    CMP EBX,0x8
004040e3  0f848c090000              JZ LAB_00404a75
004040e9  83fb0b                    CMP EBX,0xb
004040ec  0f8483090000              JZ LAB_00404a75
LAB_004040f2:
004040f2  6a07                      PUSH 0x7
004040f4  6a48                      PUSH 0x48
004040f6  e875300100                CALL FUN_00417170  ; FUN_00417170
004040fb  83c408                    ADD ESP,0x8
004040fe  85c0                      TEST EAX,EAX
00404100  0f85de000000              JNZ LAB_004041e4
00404106  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040410d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404114  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404117  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
0040411a  50                        PUSH EAX
0040411b  e8c0f3ffff                CALL FUN_004034e0  ; FUN_004034e0
00404120  83c404                    ADD ESP,0x4
00404123  83f864                    CMP EAX,0x64
00404126  0f8db8000000              JGE LAB_004041e4
0040412c  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040412f  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404132  52                        PUSH EDX
00404133  e8a8f3ffff                CALL FUN_004034e0  ; FUN_004034e0
00404138  83c404                    ADD ESP,0x4
0040413b  83f807                    CMP EAX,0x7
0040413e  0f8da0000000              JGE LAB_004041e4
00404144  8b8908030000              MOV ECX,dword ptr [ECX + 0x308]
0040414a  83f94b                    CMP ECX,0x4b
0040414d  0f8e91000000              JLE LAB_004041e4
00404153  81f996000000              CMP ECX,0x96
00404159  7e6c                      JLE LAB_004041c7
0040415b  6a0a                      PUSH 0xa
0040415d  6a49                      PUSH 0x49
0040415f  e80c300100                CALL FUN_00417170  ; FUN_00417170
00404164  83c408                    ADD ESP,0x8
00404167  85c0                      TEST EAX,EAX
00404169  7505                      JNZ LAB_00404170
0040416b  83fb03                    CMP EBX,0x3
0040416e  7515                      JNZ LAB_00404185
LAB_00404170:
00404170  6a03                      PUSH 0x3
00404172  6a4a                      PUSH 0x4a
00404174  e8f72f0100                CALL FUN_00417170  ; FUN_00417170
00404179  83c408                    ADD ESP,0x8
0040417c  85c0                      TEST EAX,EAX
0040417e  7e47                      JLE LAB_004041c7
00404180  83fb10                    CMP EBX,0x10
00404183  7542                      JNZ LAB_004041c7
LAB_00404185:
00404185  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
0040418c  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
00404193  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00404196  3b4f10                    CMP ECX,dword ptr [EDI + 0x10]
00404199  7e16                      JLE LAB_004041b1
0040419b  c687d800000003            MOV byte ptr [EDI + 0xd8],0x3
004041a2  5f                        POP EDI
004041a3  5d                        POP EBP
004041a4  5b                        POP EBX
004041a5  b801000000                MOV EAX,0x1
004041aa  5e                        POP ESI
004041ab  83c408                    ADD ESP,0x8
004041ae  c21c00                    RET 0x1c
LAB_004041b1:
004041b1  c687d900000003            MOV byte ptr [EDI + 0xd9],0x3
004041b8  5f                        POP EDI
004041b9  5d                        POP EBP
004041ba  5b                        POP EBX
004041bb  b801000000                MOV EAX,0x1
004041c0  5e                        POP ESI
004041c1  83c408                    ADD ESP,0x8
004041c4  c21c00                    RET 0x1c
LAB_004041c7:
004041c7  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004041ce  5f                        POP EDI
004041cf  5d                        POP EBP
004041d0  5b                        POP EBX
004041d1  c682d700000003            MOV byte ptr [EDX + 0xd7],0x3
004041d8  b801000000                MOV EAX,0x1
004041dd  5e                        POP ESI
004041de  83c408                    ADD ESP,0x8
004041e1  c21c00                    RET 0x1c
LAB_004041e4:
004041e4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004041eb  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
004041f1  83b8f406000004            CMP dword ptr [EAX + 0x6f4],0x4
004041f8  0f8563010000              JNZ LAB_00404361
004041fe  81b90803000068010000      CMP dword ptr [ECX + 0x308],0x168
00404208  7e73                      JLE LAB_0040427d
0040420a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404211  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404214  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404217  50                        PUSH EAX
00404218  e8c3f2ffff                CALL FUN_004034e0  ; FUN_004034e0
0040421d  83c404                    ADD ESP,0x4
00404220  83f864                    CMP EAX,0x64
00404223  7d58                      JGE LAB_0040427d
00404225  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404228  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040422b  52                        PUSH EDX
0040422c  e8aff2ffff                CALL FUN_004034e0  ; FUN_004034e0
00404231  83c404                    ADD ESP,0x4
00404234  83f846                    CMP EAX,0x46
00404237  7d44                      JGE LAB_0040427d
00404239  8b89fc020000              MOV ECX,dword ptr [ECX + 0x2fc]
0040423f  b867666666                MOV EAX,0x66666667
00404244  f7e9                      IMUL ECX
00404246  d1fa                      SAR EDX,0x1
00404248  8bc2                      MOV EAX,EDX
0040424a  c1e81f                    SHR EAX,0x1f
0040424d  8d4c020a                  LEA ECX,[EDX + EAX*0x1 + 0xa]
00404251  51                        PUSH ECX
00404252  6a4b                      PUSH 0x4b
00404254  e8172f0100                CALL FUN_00417170  ; FUN_00417170
00404259  83c408                    ADD ESP,0x8
0040425c  85c0                      TEST EAX,EAX
0040425e  751d                      JNZ LAB_0040427d
00404260  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00404267  5f                        POP EDI
00404268  5d                        POP EBP
00404269  5b                        POP EBX
0040426a  c682da00000003            MOV byte ptr [EDX + 0xda],0x3
00404271  b801000000                MOV EAX,0x1
00404276  5e                        POP ESI
00404277  83c408                    ADD ESP,0x8
0040427a  c21c00                    RET 0x1c
LAB_0040427d:
0040427d  6a2d                      PUSH 0x2d
0040427f  6a4c                      PUSH 0x4c
00404281  e8ea2e0100                CALL FUN_00417170  ; FUN_00417170
00404286  83c408                    ADD ESP,0x8
00404289  85c0                      TEST EAX,EAX
0040428b  7553                      JNZ LAB_004042e0
0040428d  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404294  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040429b  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040429e  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
004042a1  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
004042a5  2bc3                      SUB EAX,EBX
004042a7  50                        PUSH EAX
004042a8  e833f2ffff                CALL FUN_004034e0  ; FUN_004034e0
004042ad  83c404                    ADD ESP,0x4
004042b0  83f864                    CMP EAX,0x64
004042b3  7e2b                      JLE LAB_004042e0
004042b5  3d26020000                CMP EAX,0x226
004042ba  7d24                      JGE LAB_004042e0
004042bc  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
004042bf  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
004042c2  50                        PUSH EAX
004042c3  e818f2ffff                CALL FUN_004034e0  ; FUN_004034e0
004042c8  83c404                    ADD ESP,0x4
004042cb  83f814                    CMP EAX,0x14
004042ce  7d10                      JGE LAB_004042e0
004042d0  81b908030000aa000000      CMP dword ptr [ECX + 0x308],0xaa
004042da  0f8f2ef9ffff              JG LAB_00403c0e
LAB_004042e0:
004042e0  6a1e                      PUSH 0x1e
004042e2  6a4d                      PUSH 0x4d
004042e4  e8872e0100                CALL FUN_00417170  ; FUN_00417170
004042e9  83c408                    ADD ESP,0x8
004042ec  85c0                      TEST EAX,EAX
004042ee  7571                      JNZ LAB_00404361
004042f0  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004042f7  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00404301  7e5e                      JLE LAB_00404361
00404303  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040430a  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040430d  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
00404310  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00404314  2bc3                      SUB EAX,EBX
00404316  50                        PUSH EAX
00404317  e8c4f1ffff                CALL FUN_004034e0  ; FUN_004034e0
0040431c  83c404                    ADD ESP,0x4
0040431f  83f864                    CMP EAX,0x64
00404322  7e3d                      JLE LAB_00404361
00404324  3da0000000                CMP EAX,0xa0
00404329  7d36                      JGE LAB_00404361
0040432b  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040432e  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404331  52                        PUSH EDX
00404332  e8a9f1ffff                CALL FUN_004034e0  ; FUN_004034e0
00404337  83c404                    ADD ESP,0x4
0040433a  83f837                    CMP EAX,0x37
0040433d  7d22                      JGE LAB_00404361
0040433f  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00404345  84c0                      TEST AL,AL
00404347  750a                      JNZ LAB_00404353
00404349  3b5c2420                  CMP EBX,dword ptr [ESP + Stack[0x8]]
0040434d  0f8c2a1a0000              JL LAB_00405d7d
LAB_00404353:
00404353  3c01                      CMP AL,0x1
00404355  750a                      JNZ LAB_00404361
00404357  3b5c2420                  CMP EBX,dword ptr [ESP + Stack[0x8]]
0040435b  0f8f1c1a0000              JG LAB_00405d7d
LAB_00404361:
00404361  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404368  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0040436e  83b8f406000005            CMP dword ptr [EAX + 0x6f4],0x5
00404375  0f8572010000              JNZ LAB_004044ed
0040437b  81b908030000c2010000      CMP dword ptr [ECX + 0x308],0x1c2
00404385  0f8e89000000              JLE LAB_00404414
0040438b  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404392  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404395  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404398  50                        PUSH EAX
00404399  e842f1ffff                CALL FUN_004034e0  ; FUN_004034e0
0040439e  83c404                    ADD ESP,0x4
004043a1  83f864                    CMP EAX,0x64
004043a4  7e6e                      JLE LAB_00404414
004043a6  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
004043a9  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
004043ac  52                        PUSH EDX
004043ad  e82ef1ffff                CALL FUN_004034e0  ; FUN_004034e0
004043b2  83c404                    ADD ESP,0x4
004043b5  83f832                    CMP EAX,0x32
004043b8  7e5a                      JLE LAB_00404414
004043ba  6a03                      PUSH 0x3
004043bc  6a4e                      PUSH 0x4e
004043be  e8ad2d0100                CALL FUN_00417170  ; FUN_00417170
004043c3  83c408                    ADD ESP,0x8
004043c6  85c0                      TEST EAX,EAX
004043c8  754a                      JNZ LAB_00404414
004043ca  6a02                      PUSH 0x2
004043cc  6a4f                      PUSH 0x4f
004043ce  e89d2d0100                CALL FUN_00417170  ; FUN_00417170
004043d3  83c408                    ADD ESP,0x8
004043d6  85c0                      TEST EAX,EAX
004043d8  751d                      JNZ LAB_004043f7
004043da  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004043e1  5f                        POP EDI
004043e2  5d                        POP EBP
004043e3  5b                        POP EBX
004043e4  c680da00000003            MOV byte ptr [EAX + 0xda],0x3
004043eb  b801000000                MOV EAX,0x1
004043f0  5e                        POP ESI
004043f1  83c408                    ADD ESP,0x8
004043f4  c21c00                    RET 0x1c
LAB_004043f7:
004043f7  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
LAB_004043fe:
004043fe  5f                        POP EDI
004043ff  5d                        POP EBP
00404400  5b                        POP EBX
00404401  c681db00000003            MOV byte ptr [ECX + 0xdb],0x3
00404408  b801000000                MOV EAX,0x1
0040440d  5e                        POP ESI
0040440e  83c408                    ADD ESP,0x8
00404411  c21c00                    RET 0x1c
LAB_00404414:
00404414  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040441b  83b90803000046            CMP dword ptr [ECX + 0x308],0x46
00404422  7e4a                      JLE LAB_0040446e
00404424  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040442b  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040442e  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404431  50                        PUSH EAX
00404432  e8a9f0ffff                CALL FUN_004034e0  ; FUN_004034e0
00404437  83c404                    ADD ESP,0x4
0040443a  83f864                    CMP EAX,0x64
0040443d  7e2f                      JLE LAB_0040446e
0040443f  3da0000000                CMP EAX,0xa0
00404444  7d28                      JGE LAB_0040446e
00404446  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404449  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040444c  52                        PUSH EDX
0040444d  e88ef0ffff                CALL FUN_004034e0  ; FUN_004034e0
00404452  83c404                    ADD ESP,0x4
00404455  83f808                    CMP EAX,0x8
00404458  7d14                      JGE LAB_0040446e
0040445a  6a0a                      PUSH 0xa
0040445c  6a50                      PUSH 0x50
0040445e  e80d2d0100                CALL FUN_00417170  ; FUN_00417170
00404463  83c408                    ADD ESP,0x8
00404466  85c0                      TEST EAX,EAX
00404468  0f8407060000              JZ LAB_00404a75
LAB_0040446e:
0040446e  6a1e                      PUSH 0x1e
00404470  6a51                      PUSH 0x51
00404472  e8f92c0100                CALL FUN_00417170  ; FUN_00417170
00404477  83c408                    ADD ESP,0x8
0040447a  85c0                      TEST EAX,EAX
0040447c  756f                      JNZ LAB_004044ed
0040447e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404485  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
0040448f  7e5c                      JLE LAB_004044ed
00404491  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404498  8b5a10                    MOV EBX,dword ptr [EDX + 0x10]
0040449b  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
0040449e  8bc3                      MOV EAX,EBX
004044a0  2bc5                      SUB EAX,EBP
004044a2  50                        PUSH EAX
004044a3  e838f0ffff                CALL FUN_004034e0  ; FUN_004034e0
004044a8  83c404                    ADD ESP,0x4
004044ab  83f864                    CMP EAX,0x64
004044ae  7e39                      JLE LAB_004044e9
004044b0  3da0000000                CMP EAX,0xa0
004044b5  7d32                      JGE LAB_004044e9
004044b7  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
004044ba  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
004044bd  52                        PUSH EDX
004044be  e81df0ffff                CALL FUN_004034e0  ; FUN_004034e0
004044c3  83c404                    ADD ESP,0x4
004044c6  83f837                    CMP EAX,0x37
004044c9  7d1e                      JGE LAB_004044e9
004044cb  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
004044d1  84c0                      TEST AL,AL
004044d3  7508                      JNZ LAB_004044dd
004044d5  3bdd                      CMP EBX,EBP
004044d7  0f8f98190000              JG LAB_00405e75
LAB_004044dd:
004044dd  3c01                      CMP AL,0x1
004044df  7508                      JNZ LAB_004044e9
004044e1  3bdd                      CMP EBX,EBP
004044e3  0f8ca2190000              JL LAB_00405e8b
LAB_004044e9:
004044e9  8b6c241c                  MOV EBP,dword ptr [ESP + Stack[0x4]]
LAB_004044ed:
004044ed  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004044f4  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
004044fa  83b8f406000006            CMP dword ptr [EAX + 0x6f4],0x6
00404501  0f85f5000000              JNZ LAB_004045fc
00404507  bb64000000                MOV EBX,0x64
0040450c  399908030000              CMP dword ptr [ECX + 0x308],EBX
00404512  7e4a                      JLE LAB_0040455e
00404514  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040451b  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040451e  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404521  50                        PUSH EAX
00404522  e8b9efffff                CALL FUN_004034e0  ; FUN_004034e0
00404527  83c404                    ADD ESP,0x4
0040452a  83f850                    CMP EAX,0x50
0040452d  7e2f                      JLE LAB_0040455e
0040452f  3d82000000                CMP EAX,0x82
00404534  7d28                      JGE LAB_0040455e
00404536  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404539  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040453c  52                        PUSH EDX
0040453d  e89eefffff                CALL FUN_004034e0  ; FUN_004034e0
00404542  83c404                    ADD ESP,0x4
00404545  83f81e                    CMP EAX,0x1e
00404548  7d14                      JGE LAB_0040455e
0040454a  6a0a                      PUSH 0xa
0040454c  6a52                      PUSH 0x52
0040454e  e81d2c0100                CALL FUN_00417170  ; FUN_00417170
00404553  83c408                    ADD ESP,0x8
00404556  85c0                      TEST EAX,EAX
00404558  0f8417050000              JZ LAB_00404a75
LAB_0040455e:
0040455e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404565  399908030000              CMP dword ptr [ECX + 0x308],EBX
0040456b  7e43                      JLE LAB_004045b0
0040456d  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404574  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404577  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
0040457a  50                        PUSH EAX
0040457b  e860efffff                CALL FUN_004034e0  ; FUN_004034e0
00404580  83c404                    ADD ESP,0x4
00404583  83f82d                    CMP EAX,0x2d
00404586  7d28                      JGE LAB_004045b0
00404588  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040458b  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040458e  52                        PUSH EDX
0040458f  e84cefffff                CALL FUN_004034e0  ; FUN_004034e0
00404594  83c404                    ADD ESP,0x4
00404597  83f805                    CMP EAX,0x5
0040459a  7d14                      JGE LAB_004045b0
0040459c  6a03                      PUSH 0x3
0040459e  6a53                      PUSH 0x53
004045a0  e8cb2b0100                CALL FUN_00417170  ; FUN_00417170
004045a5  83c408                    ADD ESP,0x8
004045a8  85c0                      TEST EAX,EAX
004045aa  0f848e140000              JZ LAB_00405a3e
LAB_004045b0:
004045b0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004045b7  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
004045ba  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
004045c0  69c978010000              IMUL ECX,ECX,0x178
004045c6  83bc11ac07000009          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x9
004045ce  752c                      JNZ LAB_004045fc
004045d0  6a08                      PUSH 0x8
004045d2  6a54                      PUSH 0x54
004045d4  e8972b0100                CALL FUN_00417170  ; FUN_00417170
004045d9  83c408                    ADD ESP,0x8
004045dc  85c0                      TEST EAX,EAX
004045de  751c                      JNZ LAB_004045fc
004045e0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004045e7  c680d200000001            MOV byte ptr [EAX + 0xd2],0x1
004045ee  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004045f5  c681cb00000000            MOV byte ptr [ECX + 0xcb],0x0
LAB_004045fc:
004045fc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404603  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00404609  83baf406000007            CMP dword ptr [EDX + 0x6f4],0x7
00404610  0f8577030000              JNZ LAB_0040498d
00404616  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00404619  3d0b010000                CMP EAX,0x10b
0040461e  7e7e                      JLE LAB_0040469e
00404620  3d1b010000                CMP EAX,0x11b
00404625  7d77                      JGE LAB_0040469e
00404627  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x10]]
0040462b  83f80c                    CMP EAX,0xc
0040462e  0f8487040000              JZ LAB_00404abb
00404634  83f80b                    CMP EAX,0xb
00404637  0f847e040000              JZ LAB_00404abb
0040463d  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404644  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404647  8b5910                    MOV EBX,dword ptr [ECX + 0x10]
0040464a  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
0040464e  2bc3                      SUB EAX,EBX
00404650  50                        PUSH EAX
00404651  e88aeeffff                CALL FUN_004034e0  ; FUN_004034e0
00404656  83c404                    ADD ESP,0x4
00404659  3d96000000                CMP EAX,0x96
0040465e  0f8f57040000              JG LAB_00404abb
00404664  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00404667  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
0040466a  50                        PUSH EAX
0040466b  e870eeffff                CALL FUN_004034e0  ; FUN_004034e0
00404670  83c404                    ADD ESP,0x4
00404673  83f819                    CMP EAX,0x19
00404676  0f8f3f040000              JG LAB_00404abb
0040467c  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00404682  84c0                      TEST AL,AL
00404684  750a                      JNZ LAB_00404690
00404686  3b5c2420                  CMP EBX,dword ptr [ESP + Stack[0x8]]
0040468a  0f8c2b040000              JL LAB_00404abb
LAB_00404690:
00404690  3c01                      CMP AL,0x1
00404692  750a                      JNZ LAB_0040469e
00404694  3b5c2420                  CMP EBX,dword ptr [ESP + Stack[0x8]]
00404698  0f8f1d040000              JG LAB_00404abb
LAB_0040469e:
0040469e  8b5c2428                  MOV EBX,dword ptr [ESP + Stack[0x10]]
004046a2  83fb12                    CMP EBX,0x12
004046a5  0f84f9000000              JZ LAB_004047a4
004046ab  83fb0e                    CMP EBX,0xe
004046ae  0f84f0000000              JZ LAB_004047a4
004046b4  83fb0c                    CMP EBX,0xc
004046b7  0f8481000000              JZ LAB_0040473e
004046bd  83b9fc02000046            CMP dword ptr [ECX + 0x2fc],0x46
004046c4  7e78                      JLE LAB_0040473e
004046c6  81b90803000040010000      CMP dword ptr [ECX + 0x308],0x140
004046d0  7e6c                      JLE LAB_0040473e
004046d2  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
004046d9  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
004046dc  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
004046df  50                        PUSH EAX
004046e0  e8fbedffff                CALL FUN_004034e0  ; FUN_004034e0
004046e5  8bd8                      MOV EBX,EAX
004046e7  83c404                    ADD ESP,0x4
004046ea  83fb32                    CMP EBX,0x32
004046ed  7f14                      JG LAB_00404703
004046ef  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
004046f2  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
004046f5  50                        PUSH EAX
004046f6  e8e5edffff                CALL FUN_004034e0  ; FUN_004034e0
004046fb  83c404                    ADD ESP,0x4
004046fe  83f80a                    CMP EAX,0xa
00404701  7e3b                      JLE LAB_0040473e
LAB_00404703:
00404703  83fb55                    CMP EBX,0x55
00404706  7d36                      JGE LAB_0040473e
00404708  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
0040470e  3b82fc020000              CMP EAX,dword ptr [EDX + 0x2fc]
00404714  7e28                      JLE LAB_0040473e
00404716  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404719  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040471c  52                        PUSH EDX
0040471d  e8beedffff                CALL FUN_004034e0  ; FUN_004034e0
00404722  83c404                    ADD ESP,0x4
00404725  83f823                    CMP EAX,0x23
00404728  7d14                      JGE LAB_0040473e
0040472a  6a05                      PUSH 0x5
0040472c  6a55                      PUSH 0x55
0040472e  e83d2a0100                CALL FUN_00417170  ; FUN_00417170
00404733  83c408                    ADD ESP,0x8
00404736  85c0                      TEST EAX,EAX
00404738  0f8400130000              JZ LAB_00405a3e
LAB_0040473e:
0040473e  8b5c2428                  MOV EBX,dword ptr [ESP + Stack[0x10]]
00404742  83fb0c                    CMP EBX,0xc
00404745  745d                      JZ LAB_004047a4
00404747  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040474e  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00404758  7e4a                      JLE LAB_004047a4
0040475a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404761  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404764  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404767  50                        PUSH EAX
00404768  e873edffff                CALL FUN_004034e0  ; FUN_004034e0
0040476d  83c404                    ADD ESP,0x4
00404770  83f864                    CMP EAX,0x64
00404773  7e2f                      JLE LAB_004047a4
00404775  3d72010000                CMP EAX,0x172
0040477a  7d28                      JGE LAB_004047a4
0040477c  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040477f  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404782  52                        PUSH EDX
00404783  e858edffff                CALL FUN_004034e0  ; FUN_004034e0
00404788  83c404                    ADD ESP,0x4
0040478b  83f83c                    CMP EAX,0x3c
0040478e  7d14                      JGE LAB_004047a4
00404790  6a14                      PUSH 0x14
00404792  6a56                      PUSH 0x56
00404794  e8d7290100                CALL FUN_00417170  ; FUN_00417170
00404799  83c408                    ADD ESP,0x8
0040479c  85c0                      TEST EAX,EAX
0040479e  0f84d1020000              JZ LAB_00404a75
LAB_004047a4:
004047a4  6a64                      PUSH 0x64
004047a6  6a57                      PUSH 0x57
004047a8  e8c3290100                CALL FUN_00417170  ; FUN_00417170
004047ad  83c408                    ADD ESP,0x8
004047b0  85c0                      TEST EAX,EAX
004047b2  752f                      JNZ LAB_004047e3
004047b4  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
004047bb  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
004047be  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004047c5  2b5110                    SUB EDX,dword ptr [ECX + 0x10]
004047c8  52                        PUSH EDX
004047c9  e812edffff                CALL FUN_004034e0  ; FUN_004034e0
004047ce  83c404                    ADD ESP,0x4
004047d1  3df0000000                CMP EAX,0xf0
004047d6  7e0b                      JLE LAB_004047e3
004047d8  3d90010000                CMP EAX,0x190
004047dd  0f8c92020000              JL LAB_00404a75
LAB_004047e3:
004047e3  83fb12                    CMP EBX,0x12
004047e6  0f84b9000000              JZ LAB_004048a5
004047ec  83fb0e                    CMP EBX,0xe
004047ef  0f84b0000000              JZ LAB_004048a5
004047f5  83fb0c                    CMP EBX,0xc
004047f8  0f84a7000000              JZ LAB_004048a5
004047fe  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404805  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
0040480f  0f8e90000000              JLE LAB_004048a5
00404815  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
0040481c  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040481f  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404822  50                        PUSH EAX
00404823  e8b8ecffff                CALL FUN_004034e0  ; FUN_004034e0
00404828  83c404                    ADD ESP,0x4
0040482b  83f83c                    CMP EAX,0x3c
0040482e  7e75                      JLE LAB_004048a5
00404830  3d18010000                CMP EAX,0x118
00404835  7d6e                      JGE LAB_004048a5
00404837  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040483a  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040483d  52                        PUSH EDX
0040483e  e89decffff                CALL FUN_004034e0  ; FUN_004034e0
00404843  83c404                    ADD ESP,0x4
00404846  83f83c                    CMP EAX,0x3c
00404849  7d5a                      JGE LAB_004048a5
0040484b  6a0f                      PUSH 0xf
0040484d  6a58                      PUSH 0x58
0040484f  e81c290100                CALL FUN_00417170  ; FUN_00417170
00404854  83c408                    ADD ESP,0x8
00404857  85c0                      TEST EAX,EAX
00404859  754a                      JNZ LAB_004048a5
0040485b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00404862  8a8880000000              MOV CL,byte ptr [EAX + 0x80]
00404868  84c9                      TEST CL,CL
0040486a  750f                      JNZ LAB_0040487b
0040486c  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404873  8b5810                    MOV EBX,dword ptr [EAX + 0x10]
00404876  3b5a10                    CMP EBX,dword ptr [EDX + 0x10]
00404879  7c14                      JL LAB_0040488f
LAB_0040487b:
0040487b  80f901                    CMP CL,0x1
0040487e  7525                      JNZ LAB_004048a5
00404880  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404887  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0040488a  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
0040488d  7e16                      JLE LAB_004048a5
LAB_0040488f:
0040488f  5f                        POP EDI
00404890  5d                        POP EBP
00404891  5b                        POP EBX
00404892  c680db00000003            MOV byte ptr [EAX + 0xdb],0x3
00404899  b801000000                MOV EAX,0x1
0040489e  5e                        POP ESI
0040489f  83c408                    ADD ESP,0x8
004048a2  c21c00                    RET 0x1c
LAB_004048a5:
004048a5  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004048ac  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
004048af  3dff000000                CMP EAX,0xff
004048b4  0f8cd3000000              JL LAB_0040498d
004048ba  3d05010000                CMP EAX,0x105
004048bf  0f8fc8000000              JG LAB_0040498d
004048c5  8a9180000000              MOV DL,byte ptr [ECX + 0x80]
004048cb  84d2                      TEST DL,DL
004048cd  7529                      JNZ LAB_004048f8
004048cf  8b9cae94010000            MOV EBX,dword ptr [ESI + EBP*0x4 + 0x194]
004048d6  8b5b10                    MOV EBX,dword ptr [EBX + 0x10]
004048d9  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
004048dc  83c378                    ADD EBX,0x78
004048df  3bc3                      CMP EAX,EBX
004048e1  0f8fd4010000              JG LAB_00404abb
004048e7  8b1d04f64400              MOV EBX,dword ptr [DAT_0044f604]  ; DAT_0044f604
004048ed  83c3e2                    ADD EBX,-0x1e
004048f0  3bc3                      CMP EAX,EBX
004048f2  0f8fc3010000              JG LAB_00404abb
LAB_004048f8:
004048f8  80fa01                    CMP DL,0x1
004048fb  7521                      JNZ LAB_0040491e
004048fd  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404904  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
00404907  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040490a  83ea78                    SUB EDX,0x78
0040490d  3bc2                      CMP EAX,EDX
0040490f  0f8ca6010000              JL LAB_00404abb
00404915  83f81e                    CMP EAX,0x1e
00404918  0f8c9d010000              JL LAB_00404abb
LAB_0040491e:
0040491e  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404925  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00404928  8b5918                    MOV EBX,dword ptr [ECX + 0x18]
0040492b  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
0040492f  2bc3                      SUB EAX,EBX
00404931  50                        PUSH EAX
00404932  e8a9ebffff                CALL FUN_004034e0  ; FUN_004034e0
00404937  83c404                    ADD ESP,0x4
0040493a  83f846                    CMP EAX,0x46
0040493d  0f8f78010000              JG LAB_00404abb
00404943  833d08f6440001            CMP dword ptr [DAT_0044f608],0x1  ; DAT_0044f608
0040494a  0f846b010000              JZ LAB_00404abb
00404950  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00404956  84c0                      TEST AL,AL
00404958  750e                      JNZ LAB_00404968
0040495a  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040495d  3b4210                    CMP EAX,dword ptr [EDX + 0x10]
00404960  7c1a                      JL LAB_0040497c
00404962  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
LAB_00404968:
00404968  3c01                      CMP AL,0x1
0040496a  0f8535010000              JNZ LAB_00404aa5
00404970  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
00404973  3b4210                    CMP EAX,dword ptr [EDX + 0x10]
00404976  0f8e29010000              JLE LAB_00404aa5
LAB_0040497c:
0040497c  395c2420                  CMP dword ptr [ESP + Stack[0x8]],EBX
00404980  0f8e29010000              JLE LAB_00404aaf
LAB_00404986:
00404986  c681ce00000001            MOV byte ptr [ECX + 0xce],0x1
LAB_0040498d:
0040498d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404994  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0040499a  83b8f406000008            CMP dword ptr [EAX + 0x6f4],0x8
004049a1  0f855e020000              JNZ LAB_00404c05
004049a7  837c24280d                CMP dword ptr [ESP + Stack[0x10]],0xd
004049ac  0f8434010000              JZ LAB_00404ae6
004049b2  bbc8000000                MOV EBX,0xc8
004049b7  399908030000              CMP dword ptr [ECX + 0x308],EBX
004049bd  7e46                      JLE LAB_00404a05
004049bf  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
004049c6  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
004049c9  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
004049cc  50                        PUSH EAX
004049cd  e80eebffff                CALL FUN_004034e0  ; FUN_004034e0
004049d2  83c404                    ADD ESP,0x4
004049d5  3d90010000                CMP EAX,0x190
004049da  7d29                      JGE LAB_00404a05
004049dc  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
004049df  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
004049e2  52                        PUSH EDX
004049e3  e8f8eaffff                CALL FUN_004034e0  ; FUN_004034e0
004049e8  83c404                    ADD ESP,0x4
004049eb  3daa000000                CMP EAX,0xaa
004049f0  7d13                      JGE LAB_00404a05
004049f2  68fa000000                PUSH 0xfa
004049f7  6a59                      PUSH 0x59
004049f9  e872270100                CALL FUN_00417170  ; FUN_00417170
004049fe  83c408                    ADD ESP,0x8
00404a01  85c0                      TEST EAX,EAX
00404a03  7470                      JZ LAB_00404a75
LAB_00404a05:
00404a05  837c24280e                CMP dword ptr [ESP + Stack[0x10]],0xe
00404a0a  0f8495010000              JZ LAB_00404ba5
00404a10  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404a17  399908030000              CMP dword ptr [ECX + 0x308],EBX
00404a1d  0f8ec3000000              JLE LAB_00404ae6
00404a23  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404a2a  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404a2d  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404a30  50                        PUSH EAX
00404a31  e8aaeaffff                CALL FUN_004034e0  ; FUN_004034e0
00404a36  83c404                    ADD ESP,0x4
00404a39  83f83c                    CMP EAX,0x3c
00404a3c  0f8ea4000000              JLE LAB_00404ae6
00404a42  3d18010000                CMP EAX,0x118
00404a47  0f8d99000000              JGE LAB_00404ae6
00404a4d  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404a50  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404a53  52                        PUSH EDX
00404a54  e887eaffff                CALL FUN_004034e0  ; FUN_004034e0
00404a59  83c404                    ADD ESP,0x4
00404a5c  83f841                    CMP EAX,0x41
00404a5f  0f8d81000000              JGE LAB_00404ae6
00404a65  6a0f                      PUSH 0xf
00404a67  6a5a                      PUSH 0x5a
00404a69  e802270100                CALL FUN_00417170  ; FUN_00417170
00404a6e  83c408                    ADD ESP,0x8
00404a71  85c0                      TEST EAX,EAX
00404a73  7571                      JNZ LAB_00404ae6
LAB_00404a75:
00404a75  8b84ae94010000            MOV EAX,dword ptr [ESI + EBP*0x4 + 0x194]
00404a7c  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
00404a83  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00404a86  3b4f10                    CMP ECX,dword ptr [EDI + 0x10]
00404a89  0f8ee6160000              JLE LAB_00406175
00404a8f  c687d800000003            MOV byte ptr [EDI + 0xd8],0x3
00404a96  5f                        POP EDI
00404a97  5d                        POP EBP
00404a98  5b                        POP EBX
00404a99  b801000000                MOV EAX,0x1
00404a9e  5e                        POP ESI
00404a9f  83c408                    ADD ESP,0x8
00404aa2  c21c00                    RET 0x1c
LAB_00404aa5:
00404aa5  395c2420                  CMP dword ptr [ESP + Stack[0x8]],EBX
00404aa9  0f8cd7feffff              JL LAB_00404986
LAB_00404aaf:
00404aaf  c681cd00000001            MOV byte ptr [ECX + 0xcd],0x1
00404ab6  e9d2feffff                JMP LAB_0040498d
LAB_00404abb:
00404abb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404ac2  c681d300000001            MOV byte ptr [ECX + 0xd3],0x1
00404ac9  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00404ad0  5f                        POP EDI
00404ad1  5d                        POP EBP
00404ad2  5b                        POP EBX
00404ad3  c682cc00000000            MOV byte ptr [EDX + 0xcc],0x0
00404ada  b801000000                MOV EAX,0x1
00404adf  5e                        POP ESI
00404ae0  83c408                    ADD ESP,0x8
00404ae3  c21c00                    RET 0x1c
LAB_00404ae6:
00404ae6  837c24280e                CMP dword ptr [ESP + Stack[0x10]],0xe
00404aeb  0f84b4000000              JZ LAB_00404ba5
00404af1  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404af8  81b90803000040010000      CMP dword ptr [ECX + 0x308],0x140
00404b02  0f8e9d000000              JLE LAB_00404ba5
00404b08  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404b0f  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404b12  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404b15  50                        PUSH EAX
00404b16  e8c5e9ffff                CALL FUN_004034e0  ; FUN_004034e0
00404b1b  8bd8                      MOV EBX,EAX
00404b1d  83c404                    ADD ESP,0x4
00404b20  83fb32                    CMP EBX,0x32
00404b23  7f1b                      JG LAB_00404b40
00404b25  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00404b28  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00404b2b  50                        PUSH EAX
00404b2c  e8afe9ffff                CALL FUN_004034e0  ; FUN_004034e0
00404b31  83c404                    ADD ESP,0x4
00404b34  83f807                    CMP EAX,0x7
00404b37  7f07                      JG LAB_00404b40
00404b39  837c24280d                CMP dword ptr [ESP + Stack[0x10]],0xd
00404b3e  7565                      JNZ LAB_00404ba5
LAB_00404b40:
00404b40  83fb7d                    CMP EBX,0x7d
00404b43  7d60                      JGE LAB_00404ba5
00404b45  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404b48  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404b4b  52                        PUSH EDX
00404b4c  e88fe9ffff                CALL FUN_004034e0  ; FUN_004034e0
00404b51  83c404                    ADD ESP,0x4
00404b54  83f819                    CMP EAX,0x19
00404b57  7d4c                      JGE LAB_00404ba5
00404b59  6a03                      PUSH 0x3
00404b5b  6a5b                      PUSH 0x5b
00404b5d  e80e260100                CALL FUN_00417170  ; FUN_00417170
00404b62  83c408                    ADD ESP,0x8
00404b65  85c0                      TEST EAX,EAX
00404b67  753c                      JNZ LAB_00404ba5
00404b69  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00404b70  8a8880000000              MOV CL,byte ptr [EAX + 0x80]
00404b76  84c9                      TEST CL,CL
00404b78  7513                      JNZ LAB_00404b8d
00404b7a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404b81  8b5810                    MOV EBX,dword ptr [EAX + 0x10]
00404b84  3b5a10                    CMP EBX,dword ptr [EDX + 0x10]
00404b87  0f8cb80e0000              JL LAB_00405a45
LAB_00404b8d:
00404b8d  80f901                    CMP CL,0x1
00404b90  7513                      JNZ LAB_00404ba5
00404b92  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404b99  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00404b9c  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
00404b9f  0f8fa00e0000              JG LAB_00405a45
LAB_00404ba5:
00404ba5  6a32                      PUSH 0x32
00404ba7  6a5c                      PUSH 0x5c
00404ba9  e8c2250100                CALL FUN_00417170  ; FUN_00417170
00404bae  83c408                    ADD ESP,0x8
00404bb1  85c0                      TEST EAX,EAX
00404bb3  7550                      JNZ LAB_00404c05
00404bb5  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404bbc  398198000000              CMP dword ptr [ECX + 0x98],EAX
00404bc2  7541                      JNZ LAB_00404c05
00404bc4  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00404bce  7e35                      JLE LAB_00404c05
00404bd0  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404bd7  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404bda  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404bdd  50                        PUSH EAX
00404bde  e8fde8ffff                CALL FUN_004034e0  ; FUN_004034e0
00404be3  83c404                    ADD ESP,0x4
00404be6  3dc8000000                CMP EAX,0xc8
00404beb  7e18                      JLE LAB_00404c05
00404bed  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404bf0  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404bf3  52                        PUSH EDX
00404bf4  e8e7e8ffff                CALL FUN_004034e0  ; FUN_004034e0
00404bf9  83c404                    ADD ESP,0x4
00404bfc  83f832                    CMP EAX,0x32
00404bff  0f8ff9f7ffff              JG LAB_004043fe
LAB_00404c05:
00404c05  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404c0c  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
00404c12  83b8f40600000b            CMP dword ptr [EAX + 0x6f4],0xb
00404c19  0f858f010000              JNZ LAB_00404dae
00404c1f  81b90803000096000000      CMP dword ptr [ECX + 0x308],0x96
00404c29  0f8e91000000              JLE LAB_00404cc0
00404c2f  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404c36  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404c39  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404c3c  50                        PUSH EAX
00404c3d  e89ee8ffff                CALL FUN_004034e0  ; FUN_004034e0
00404c42  83c404                    ADD ESP,0x4
00404c45  3d18010000                CMP EAX,0x118
00404c4a  7d74                      JGE LAB_00404cc0
00404c4c  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404c4f  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404c52  52                        PUSH EDX
00404c53  e888e8ffff                CALL FUN_004034e0  ; FUN_004034e0
00404c58  83c404                    ADD ESP,0x4
00404c5b  83f81e                    CMP EAX,0x1e
00404c5e  7d60                      JGE LAB_00404cc0
00404c60  6a0a                      PUSH 0xa
00404c62  6a5d                      PUSH 0x5d
00404c64  e807250100                CALL FUN_00417170  ; FUN_00417170
00404c69  83c408                    ADD ESP,0x8
00404c6c  85c0                      TEST EAX,EAX
00404c6e  7550                      JNZ LAB_00404cc0
00404c70  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00404c77  8a9a80000000              MOV BL,byte ptr [EDX + 0x80]
00404c7d  84db                      TEST BL,BL
00404c7f  7511                      JNZ LAB_00404c92
00404c81  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404c88  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404c8b  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00404c8e  3bc8                      CMP ECX,EAX
00404c90  7f18                      JG LAB_00404caa
LAB_00404c92:
00404c92  80fb01                    CMP BL,0x1
00404c95  7529                      JNZ LAB_00404cc0
00404c97  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404c9e  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404ca1  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00404ca4  3bc8                      CMP ECX,EAX
00404ca6  7d18                      JGE LAB_00404cc0
00404ca8  7e07                      JLE LAB_00404cb1
LAB_00404caa:
00404caa  c682d700000003            MOV byte ptr [EDX + 0xd7],0x3
LAB_00404cb1:
00404cb1  5f                        POP EDI
00404cb2  5d                        POP EBP
00404cb3  5b                        POP EBX
00404cb4  b801000000                MOV EAX,0x1
00404cb9  5e                        POP ESI
00404cba  83c408                    ADD ESP,0x8
00404cbd  c21c00                    RET 0x1c
LAB_00404cc0:
00404cc0  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00404cc7  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00404cca  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00404cd0  69d278010000              IMUL EDX,EDX,0x178
00404cd6  81bc02d007000022010000    CMP dword ptr [EDX + EAX*0x1 + 0x7d0],0x122
00404ce1  7529                      JNZ LAB_00404d0c
00404ce3  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404cea  83791400                  CMP dword ptr [ECX + 0x14],0x0
00404cee  7d1c                      JGE LAB_00404d0c
00404cf0  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00404cf7  c682cb00000000            MOV byte ptr [EDX + 0xcb],0x0
00404cfe  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00404d05  c680d200000001            MOV byte ptr [EAX + 0xd2],0x1
LAB_00404d0c:
00404d0c  6a05                      PUSH 0x5
00404d0e  6a5e                      PUSH 0x5e
00404d10  e85b240100                CALL FUN_00417170  ; FUN_00417170
00404d15  83c408                    ADD ESP,0x8
00404d18  85c0                      TEST EAX,EAX
00404d1a  7412                      JZ LAB_00404d2e
00404d1c  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x10]]
00404d20  83f810                    CMP EAX,0x10
00404d23  7409                      JZ LAB_00404d2e
00404d25  83f808                    CMP EAX,0x8
00404d28  0f8580000000              JNZ LAB_00404dae
LAB_00404d2e:
00404d2e  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00404d32  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00404d39  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00404d40  8b5310                    MOV EDX,dword ptr [EBX + 0x10]
00404d43  dd4540                    FLD double ptr [EBP + 0x40]
00404d46  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
00404d4a  e881030400                CALL FUN_004450d0  ; FUN_004450d0
00404d4f  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
00404d52  03442420                  ADD EAX,dword ptr [ESP + Stack[0x8]]
00404d56  50                        PUSH EAX
00404d57  e884e7ffff                CALL FUN_004034e0  ; FUN_004034e0
00404d5c  83c404                    ADD ESP,0x4
00404d5f  83f864                    CMP EAX,0x64
00404d62  7d4a                      JGE LAB_00404dae
00404d64  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
00404d67  8bcd                      MOV ECX,EBP
00404d69  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00404d6c  50                        PUSH EAX
00404d6d  e86ee7ffff                CALL FUN_004034e0  ; FUN_004034e0
00404d72  83c404                    ADD ESP,0x4
00404d75  83f807                    CMP EAX,0x7
00404d78  7d34                      JGE LAB_00404dae
00404d7a  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00404d84  7e28                      JLE LAB_00404dae
00404d86  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00404d8c  84c0                      TEST AL,AL
00404d8e  750d                      JNZ LAB_00404d9d
00404d90  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00404d94  395110                    CMP dword ptr [ECX + 0x10],EDX
00404d97  0f8c44130000              JL LAB_004060e1
LAB_00404d9d:
00404d9d  3c01                      CMP AL,0x1
00404d9f  750d                      JNZ LAB_00404dae
00404da1  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00404da5  394110                    CMP dword ptr [ECX + 0x10],EAX
00404da8  0f8f33130000              JG LAB_004060e1
LAB_00404dae:
00404dae  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404db5  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00404dbb  83baf40600000a            CMP dword ptr [EDX + 0x6f4],0xa
00404dc2  0f8572030000              JNZ LAB_0040513a
00404dc8  83b90803000064            CMP dword ptr [ECX + 0x308],0x64
00404dcf  8b6c241c                  MOV EBP,dword ptr [ESP + Stack[0x4]]
00404dd3  0f8e91000000              JLE LAB_00404e6a
00404dd9  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404de0  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404de3  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404de6  50                        PUSH EAX
00404de7  e8f4e6ffff                CALL FUN_004034e0  ; FUN_004034e0
00404dec  83c404                    ADD ESP,0x4
00404def  3d18010000                CMP EAX,0x118
00404df4  7d74                      JGE LAB_00404e6a
00404df6  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404df9  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404dfc  52                        PUSH EDX
00404dfd  e8dee6ffff                CALL FUN_004034e0  ; FUN_004034e0
00404e02  83c404                    ADD ESP,0x4
00404e05  83f819                    CMP EAX,0x19
00404e08  7d60                      JGE LAB_00404e6a
00404e0a  6a0a                      PUSH 0xa
00404e0c  6a5f                      PUSH 0x5f
00404e0e  e85d230100                CALL FUN_00417170  ; FUN_00417170
00404e13  83c408                    ADD ESP,0x8
00404e16  85c0                      TEST EAX,EAX
00404e18  7550                      JNZ LAB_00404e6a
00404e1a  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00404e21  8a9a80000000              MOV BL,byte ptr [EDX + 0x80]
00404e27  84db                      TEST BL,BL
00404e29  7511                      JNZ LAB_00404e3c
00404e2b  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404e32  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404e35  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00404e38  3bc8                      CMP ECX,EAX
00404e3a  7f18                      JG LAB_00404e54
LAB_00404e3c:
00404e3c  80fb01                    CMP BL,0x1
00404e3f  7529                      JNZ LAB_00404e6a
00404e41  8b8cae94010000            MOV ECX,dword ptr [ESI + EBP*0x4 + 0x194]
00404e48  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404e4b  8b4910                    MOV ECX,dword ptr [ECX + 0x10]
00404e4e  3bc8                      CMP ECX,EAX
00404e50  7d18                      JGE LAB_00404e6a
00404e52  7e07                      JLE LAB_00404e5b
LAB_00404e54:
00404e54  c682d700000003            MOV byte ptr [EDX + 0xd7],0x3
LAB_00404e5b:
00404e5b  5f                        POP EDI
00404e5c  5d                        POP EBP
00404e5d  5b                        POP EBX
00404e5e  b801000000                MOV EAX,0x1
00404e63  5e                        POP ESI
00404e64  83c408                    ADD ESP,0x8
00404e67  c21c00                    RET 0x1c
LAB_00404e6a:
00404e6a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00404e71  8178700f010000            CMP dword ptr [EAX + 0x70],0x10f
00404e78  752a                      JNZ LAB_00404ea4
00404e7a  8b94ae94010000            MOV EDX,dword ptr [ESI + EBP*0x4 + 0x194]
00404e81  837a1400                  CMP dword ptr [EDX + 0x14],0x0
00404e85  7d1d                      JGE LAB_00404ea4
00404e87  8b5c2428                  MOV EBX,dword ptr [ESP + Stack[0x10]]
00404e8b  83fb0c                    CMP EBX,0xc
00404e8e  7518                      JNZ LAB_00404ea8
00404e90  5f                        POP EDI
00404e91  5d                        POP EBP
00404e92  c680d600000003            MOV byte ptr [EAX + 0xd6],0x3
00404e99  8d43f5                    LEA EAX,[EBX + -0xb]
00404e9c  5b                        POP EBX
00404e9d  5e                        POP ESI
00404e9e  83c408                    ADD ESP,0x8
00404ea1  c21c00                    RET 0x1c
LAB_00404ea4:
00404ea4  8b5c2428                  MOV EBX,dword ptr [ESP + Stack[0x10]]
LAB_00404ea8:
00404ea8  6a0a                      PUSH 0xa
00404eaa  6a60                      PUSH 0x60
00404eac  e8bf220100                CALL FUN_00417170  ; FUN_00417170
00404eb1  83c408                    ADD ESP,0x8
00404eb4  85c0                      TEST EAX,EAX
00404eb6  740a                      JZ LAB_00404ec2
00404eb8  83fb10                    CMP EBX,0x10
00404ebb  7405                      JZ LAB_00404ec2
00404ebd  83fb08                    CMP EBX,0x8
00404ec0  7574                      JNZ LAB_00404f36
LAB_00404ec2:
00404ec2  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00404ec6  8b9c8694010000            MOV EBX,dword ptr [ESI + EAX*0x4 + 0x194]
00404ecd  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00404ed4  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
00404ed7  dd4540                    FLD double ptr [EBP + 0x40]
00404eda  894c2420                  MOV dword ptr [ESP + Stack[0x8]],ECX
00404ede  e8ed010400                CALL FUN_004450d0  ; FUN_004450d0
00404ee3  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
00404ee6  03442420                  ADD EAX,dword ptr [ESP + Stack[0x8]]
00404eea  50                        PUSH EAX
00404eeb  e8f0e5ffff                CALL FUN_004034e0  ; FUN_004034e0
00404ef0  83c404                    ADD ESP,0x4
00404ef3  83f850                    CMP EAX,0x50
00404ef6  7d3e                      JGE LAB_00404f36
00404ef8  8b5318                    MOV EDX,dword ptr [EBX + 0x18]
00404efb  8bcd                      MOV ECX,EBP
00404efd  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404f00  52                        PUSH EDX
00404f01  e8dae5ffff                CALL FUN_004034e0  ; FUN_004034e0
00404f06  83c404                    ADD ESP,0x4
00404f09  83f807                    CMP EAX,0x7
00404f0c  7d28                      JGE LAB_00404f36
00404f0e  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00404f14  84c0                      TEST AL,AL
00404f16  750d                      JNZ LAB_00404f25
00404f18  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00404f1c  395110                    CMP dword ptr [ECX + 0x10],EDX
00404f1f  0f8cbc110000              JL LAB_004060e1
LAB_00404f25:
00404f25  3c01                      CMP AL,0x1
00404f27  750d                      JNZ LAB_00404f36
00404f29  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00404f2d  394110                    CMP dword ptr [ECX + 0x10],EAX
00404f30  0f8fab110000              JG LAB_004060e1
LAB_00404f36:
00404f36  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00404f3d  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00404f47  0f8e8a000000              JLE LAB_00404fd7
00404f4d  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00404f51  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00404f58  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00404f5b  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00404f5e  50                        PUSH EAX
00404f5f  e87ce5ffff                CALL FUN_004034e0  ; FUN_004034e0
00404f64  83c404                    ADD ESP,0x4
00404f67  83f83c                    CMP EAX,0x3c
00404f6a  7e6b                      JLE LAB_00404fd7
00404f6c  3d18010000                CMP EAX,0x118
00404f71  7d64                      JGE LAB_00404fd7
00404f73  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00404f76  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00404f79  52                        PUSH EDX
00404f7a  e861e5ffff                CALL FUN_004034e0  ; FUN_004034e0
00404f7f  83c404                    ADD ESP,0x4
00404f82  83f841                    CMP EAX,0x41
00404f85  7d50                      JGE LAB_00404fd7
00404f87  6a0f                      PUSH 0xf
00404f89  6a61                      PUSH 0x61
00404f8b  e8e0210100                CALL FUN_00417170  ; FUN_00417170
00404f90  83c408                    ADD ESP,0x8
00404f93  85c0                      TEST EAX,EAX
00404f95  0f8443040000              JZ LAB_004053de
00404f9b  6a04                      PUSH 0x4
00404f9d  6a62                      PUSH 0x62
00404f9f  e8cc210100                CALL FUN_00417170  ; FUN_00417170
00404fa4  83c408                    ADD ESP,0x8
00404fa7  85c0                      TEST EAX,EAX
00404fa9  752c                      JNZ LAB_00404fd7
00404fab  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x10]]
00404faf  83f810                    CMP EAX,0x10
00404fb2  0f8426040000              JZ LAB_004053de
00404fb8  83f808                    CMP EAX,0x8
00404fbb  0f841d040000              JZ LAB_004053de
00404fc1  83f80c                    CMP EAX,0xc
00404fc4  7511                      JNZ LAB_00404fd7
00404fc6  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00404fcd  837814d8                  CMP dword ptr [EAX + 0x14],-0x28
00404fd1  0f8c07040000              JL LAB_004053de
LAB_00404fd7:
00404fd7  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00404fde  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
00404fe4  3dfa000000                CMP EAX,0xfa
00404fe9  0f8d01010000              JGE LAB_004050f0
00404fef  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00404ff3  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
00404ffa  8b8afc020000              MOV ECX,dword ptr [EDX + 0x2fc]
00405000  83c132                    ADD ECX,0x32
00405003  3bc1                      CMP EAX,ECX
00405005  0f8de5000000              JGE LAB_004050f0
0040500b  6a14                      PUSH 0x14
0040500d  6a63                      PUSH 0x63
0040500f  e85c210100                CALL FUN_00417170  ; FUN_00417170
00405014  83c408                    ADD ESP,0x8
00405017  85c0                      TEST EAX,EAX
00405019  0f85d1000000              JNZ LAB_004050f0
0040501f  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
00405026  83bb080300004b            CMP dword ptr [EBX + 0x308],0x4b
0040502d  0f8ebd000000              JLE LAB_004050f0
00405033  8d9694010000              LEA EDX,[ESI + 0x194]
00405039  c7442420ffffffff          MOV dword ptr [ESP + Stack[0x8]],0xffffffff
00405041  33ed                      XOR EBP,EBP
00405043  8954242c                  MOV dword ptr [ESP + Stack[0x14]],EDX
LAB_00405047:
00405047  3bef                      CMP EBP,EDI
00405049  7470                      JZ LAB_004050bb
0040504b  807c2e0400                CMP byte ptr [ESI + EBP*0x1 + 0x4],0x0
00405050  7469                      JZ LAB_004050bb
00405052  8b44242c                  MOV EAX,dword ptr [ESP + Stack[0x14]]
00405056  8b10                      MOV EDX,dword ptr [EAX]
00405058  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
0040505e  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00405065  7554                      JNZ LAB_004050bb
00405067  8b8264030000              MOV EAX,dword ptr [EDX + 0x364]
0040506d  3b8364030000              CMP EAX,dword ptr [EBX + 0x364]
00405073  7546                      JNZ LAB_004050bb
00405075  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00405079  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00405080  8b8afc020000              MOV ECX,dword ptr [EDX + 0x2fc]
00405086  3b88fc020000              CMP ECX,dword ptr [EAX + 0x2fc]
0040508c  7e2d                      JLE LAB_004050bb
0040508e  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00405091  2b4318                    SUB EAX,dword ptr [EBX + 0x18]
00405094  50                        PUSH EAX
00405095  e846e4ffff                CALL FUN_004034e0  ; FUN_004034e0
0040509a  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
0040509d  2b5310                    SUB EDX,dword ptr [EBX + 0x10]
004050a0  8bc8                      MOV ECX,EAX
004050a2  52                        PUSH EDX
004050a3  e838e4ffff                CALL FUN_004034e0  ; FUN_004034e0
004050a8  03c8                      ADD ECX,EAX
004050aa  83c408                    ADD ESP,0x8
004050ad  3b4c2420                  CMP ECX,dword ptr [ESP + Stack[0x8]]
004050b1  7e08                      JLE LAB_004050bb
004050b3  896c2414                  MOV dword ptr [ESP + local_4],EBP
004050b7  894c2420                  MOV dword ptr [ESP + Stack[0x8]],ECX
LAB_004050bb:
004050bb  8344242c04                ADD dword ptr [ESP + Stack[0x14]],0x4
004050c0  83c501                    ADD EBP,0x1
004050c3  81fd90010000              CMP EBP,0x190
004050c9  0f8c78ffffff              JL LAB_00405047
004050cf  837c2414ff                CMP dword ptr [ESP + local_4],-0x1
004050d4  741a                      JZ LAB_004050f0
004050d6  817c24202c010000          CMP dword ptr [ESP + Stack[0x8]],0x12c
004050de  7e10                      JLE LAB_004050f0
004050e0  83bb9800000000            CMP dword ptr [EBX + 0x98],0x0
004050e7  7507                      JNZ LAB_004050f0
004050e9  c683db00000003            MOV byte ptr [EBX + 0xdb],0x3
LAB_004050f0:
004050f0  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004050f4  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004050fb  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00405102  8b82fc020000              MOV EAX,dword ptr [EDX + 0x2fc]
00405108  3b81fc020000              CMP EAX,dword ptr [ECX + 0x2fc]
0040510e  7e2a                      JLE LAB_0040513a
00405110  6a46                      PUSH 0x46
00405112  6a64                      PUSH 0x64
00405114  e857200100                CALL FUN_00417170  ; FUN_00417170
00405119  83c408                    ADD ESP,0x8
0040511c  85c0                      TEST EAX,EAX
0040511e  751a                      JNZ LAB_0040513a
00405120  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405127  81b808030000f4010000      CMP dword ptr [EAX + 0x308],0x1f4
00405131  7e07                      JLE LAB_0040513a
00405133  c680da00000003            MOV byte ptr [EAX + 0xda],0x3
LAB_0040513a:
0040513a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405141  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00405147  83baf406000009            CMP dword ptr [EDX + 0x6f4],0x9
0040514e  0f85b9010000              JNZ LAB_0040530d
00405154  6a0a                      PUSH 0xa
00405156  6a65                      PUSH 0x65
00405158  e813200100                CALL FUN_00417170  ; FUN_00417170
0040515d  83c408                    ADD ESP,0x8
00405160  85c0                      TEST EAX,EAX
00405162  7412                      JZ LAB_00405176
00405164  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x10]]
00405168  83f810                    CMP EAX,0x10
0040516b  7409                      JZ LAB_00405176
0040516d  83f808                    CMP EAX,0x8
00405170  0f8589000000              JNZ LAB_004051ff
LAB_00405176:
00405176  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
0040517a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00405181  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00405188  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0040518b  dd4540                    FLD double ptr [EBP + 0x40]
0040518e  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00405192  e839ff0300                CALL FUN_004450d0  ; FUN_004450d0
00405197  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
0040519a  03442420                  ADD EAX,dword ptr [ESP + Stack[0x8]]
0040519e  50                        PUSH EAX
0040519f  e83ce3ffff                CALL FUN_004034e0  ; FUN_004034e0
004051a4  83c404                    ADD ESP,0x4
004051a7  83f878                    CMP EAX,0x78
004051aa  7d57                      JGE LAB_00405203
004051ac  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004051b3  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
004051b6  8bcd                      MOV ECX,EBP
004051b8  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
004051bb  52                        PUSH EDX
004051bc  e81fe3ffff                CALL FUN_004034e0  ; FUN_004034e0
004051c1  83c404                    ADD ESP,0x4
004051c4  83f807                    CMP EAX,0x7
004051c7  7d3a                      JGE LAB_00405203
004051c9  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
004051cf  84c0                      TEST AL,AL
004051d1  7509                      JNZ LAB_004051dc
004051d3  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
004051d7  395110                    CMP dword ptr [ECX + 0x10],EDX
004051da  7c0d                      JL LAB_004051e9
LAB_004051dc:
004051dc  3c01                      CMP AL,0x1
004051de  7523                      JNZ LAB_00405203
004051e0  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004051e4  394110                    CMP dword ptr [ECX + 0x10],EAX
004051e7  7e1a                      JLE LAB_00405203
LAB_004051e9:
004051e9  5f                        POP EDI
004051ea  5d                        POP EBP
004051eb  5b                        POP EBX
004051ec  c681d700000003            MOV byte ptr [ECX + 0xd7],0x3
004051f3  b801000000                MOV EAX,0x1
004051f8  5e                        POP ESI
004051f9  83c408                    ADD ESP,0x8
004051fc  c21c00                    RET 0x1c
LAB_004051ff:
004051ff  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00405203:
00405203  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x10]]
00405207  83f812                    CMP EAX,0x12
0040520a  7467                      JZ LAB_00405273
0040520c  83f80e                    CMP EAX,0xe
0040520f  7462                      JZ LAB_00405273
00405211  83f80c                    CMP EAX,0xc
00405214  745d                      JZ LAB_00405273
00405216  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040521d  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00405227  7e4a                      JLE LAB_00405273
00405229  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405230  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405233  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00405236  50                        PUSH EAX
00405237  e8a4e2ffff                CALL FUN_004034e0  ; FUN_004034e0
0040523c  83c404                    ADD ESP,0x4
0040523f  83f84b                    CMP EAX,0x4b
00405242  7e2f                      JLE LAB_00405273
00405244  3d72010000                CMP EAX,0x172
00405249  7d28                      JGE LAB_00405273
0040524b  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040524e  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405251  52                        PUSH EDX
00405252  e889e2ffff                CALL FUN_004034e0  ; FUN_004034e0
00405257  83c404                    ADD ESP,0x4
0040525a  83f83c                    CMP EAX,0x3c
0040525d  7d14                      JGE LAB_00405273
0040525f  6a0d                      PUSH 0xd
00405261  6a66                      PUSH 0x66
00405263  e8081f0100                CALL FUN_00417170  ; FUN_00417170
00405268  83c408                    ADD ESP,0x8
0040526b  85c0                      TEST EAX,EAX
0040526d  0f846b010000              JZ LAB_004053de
LAB_00405273:
00405273  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040527a  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
00405280  99                        CDQ
00405281  83e203                    AND EDX,0x3
00405284  03c2                      ADD EAX,EDX
00405286  c1f802                    SAR EAX,0x2
00405289  83c028                    ADD EAX,0x28
0040528c  50                        PUSH EAX
0040528d  6a67                      PUSH 0x67
0040528f  e8dc1e0100                CALL FUN_00417170  ; FUN_00417170
00405294  83c408                    ADD ESP,0x8
00405297  85c0                      TEST EAX,EAX
00405299  752f                      JNZ LAB_004052ca
0040529b  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004052a2  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004052a9  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
004052ac  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
004052af  50                        PUSH EAX
004052b0  e82be2ffff                CALL FUN_004034e0  ; FUN_004034e0
004052b5  83c404                    ADD ESP,0x4
004052b8  3d96000000                CMP EAX,0x96
004052bd  7e0b                      JLE LAB_004052ca
004052bf  3d90010000                CMP EAX,0x190
004052c4  0f8c14010000              JL LAB_004053de
LAB_004052ca:
004052ca  817c243010270000          CMP dword ptr [ESP + Stack[0x18]],0x2710
004052d2  7d3d                      JGE LAB_00405311
004052d4  6a1e                      PUSH 0x1e
004052d6  6a68                      PUSH 0x68
004052d8  e8931e0100                CALL FUN_00417170  ; FUN_00417170
004052dd  83c408                    ADD ESP,0x8
004052e0  85c0                      TEST EAX,EAX
004052e2  752d                      JNZ LAB_00405311
004052e4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004052eb  81b80803000096000000      CMP dword ptr [EAX + 0x308],0x96
004052f5  7e1a                      JLE LAB_00405311
LAB_004052f7:
004052f7  5f                        POP EDI
004052f8  5d                        POP EBP
004052f9  5b                        POP EBX
004052fa  c680d600000003            MOV byte ptr [EAX + 0xd6],0x3
00405301  b801000000                MOV EAX,0x1
00405306  5e                        POP ESI
00405307  83c408                    ADD ESP,0x8
0040530a  c21c00                    RET 0x1c
LAB_0040530d:
0040530d  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00405311:
00405311  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405318  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0040531e  83b8f406000020            CMP dword ptr [EAX + 0x6f4],0x20
00405325  8b6c2428                  MOV EBP,dword ptr [ESP + Stack[0x10]]
00405329  0f8569010000              JNZ LAB_00405498
0040532f  83fd12                    CMP EBP,0x12
00405332  7457                      JZ LAB_0040538b
00405334  83fd0e                    CMP EBP,0xe
00405337  7452                      JZ LAB_0040538b
00405339  83fd0c                    CMP EBP,0xc
0040533c  744d                      JZ LAB_0040538b
0040533e  81b908030000c8000000      CMP dword ptr [ECX + 0x308],0xc8
00405348  7e41                      JLE LAB_0040538b
0040534a  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405351  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405354  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00405357  50                        PUSH EAX
00405358  e883e1ffff                CALL FUN_004034e0  ; FUN_004034e0
0040535d  83c404                    ADD ESP,0x4
00405360  3d0e010000                CMP EAX,0x10e
00405365  7d24                      JGE LAB_0040538b
00405367  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040536a  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040536d  52                        PUSH EDX
0040536e  e86de1ffff                CALL FUN_004034e0  ; FUN_004034e0
00405373  83c404                    ADD ESP,0x4
00405376  83f83c                    CMP EAX,0x3c
00405379  7d10                      JGE LAB_0040538b
0040537b  6a3c                      PUSH 0x3c
0040537d  6a69                      PUSH 0x69
0040537f  e8ec1d0100                CALL FUN_00417170  ; FUN_00417170
00405384  83c408                    ADD ESP,0x8
00405387  85c0                      TEST EAX,EAX
00405389  7453                      JZ LAB_004053de
LAB_0040538b:
0040538b  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00405392  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
00405398  99                        CDQ
00405399  83e203                    AND EDX,0x3
0040539c  03c2                      ADD EAX,EDX
0040539e  c1f802                    SAR EAX,0x2
004053a1  83c028                    ADD EAX,0x28
004053a4  50                        PUSH EAX
004053a5  6a6a                      PUSH 0x6a
004053a7  e8c41d0100                CALL FUN_00417170  ; FUN_00417170
004053ac  83c408                    ADD ESP,0x8
004053af  85c0                      TEST EAX,EAX
004053b1  755b                      JNZ LAB_0040540e
004053b3  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004053ba  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004053c1  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
004053c4  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
004053c7  50                        PUSH EAX
004053c8  e813e1ffff                CALL FUN_004034e0  ; FUN_004034e0
004053cd  83c404                    ADD ESP,0x4
004053d0  3d96000000                CMP EAX,0x96
004053d5  7e37                      JLE LAB_0040540e
004053d7  3d90010000                CMP EAX,0x190
004053dc  7d30                      JGE LAB_0040540e
LAB_004053de:
004053de  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004053e5  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
004053ec  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
004053ef  3b5710                    CMP EDX,dword ptr [EDI + 0x10]
004053f2  0f8e7d0d0000              JLE LAB_00406175
004053f8  c687d800000003            MOV byte ptr [EDI + 0xd8],0x3
004053ff  5f                        POP EDI
00405400  5d                        POP EBP
00405401  5b                        POP EBX
00405402  b801000000                MOV EAX,0x1
00405407  5e                        POP ESI
00405408  83c408                    ADD ESP,0x8
0040540b  c21c00                    RET 0x1c
LAB_0040540e:
0040540e  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00405415  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040541c  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
0040541f  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
00405422  50                        PUSH EAX
00405423  e8b8e0ffff                CALL FUN_004034e0  ; FUN_004034e0
00405428  83c404                    ADD ESP,0x4
0040542b  3d96000000                CMP EAX,0x96
00405430  7d66                      JGE LAB_00405498
00405432  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
00405435  2b4a18                    SUB ECX,dword ptr [EDX + 0x18]
00405438  51                        PUSH ECX
00405439  e8a2e0ffff                CALL FUN_004034e0  ; FUN_004034e0
0040543e  83c404                    ADD ESP,0x4
00405441  83f828                    CMP EAX,0x28
00405444  7d52                      JGE LAB_00405498
00405446  6a0f                      PUSH 0xf
00405448  6a6b                      PUSH 0x6b
0040544a  e8211d0100                CALL FUN_00417170  ; FUN_00417170
0040544f  83c408                    ADD ESP,0x8
00405452  85c0                      TEST EAX,EAX
00405454  7542                      JNZ LAB_00405498
00405456  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
0040545d  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
00405464  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405467  3b4710                    CMP EAX,dword ptr [EDI + 0x10]
0040546a  7e16                      JLE LAB_00405482
0040546c  c687d400000003            MOV byte ptr [EDI + 0xd4],0x3
00405473  5f                        POP EDI
00405474  5d                        POP EBP
00405475  5b                        POP EBX
00405476  b801000000                MOV EAX,0x1
0040547b  5e                        POP ESI
0040547c  83c408                    ADD ESP,0x8
0040547f  c21c00                    RET 0x1c
LAB_00405482:
00405482  c687d500000003            MOV byte ptr [EDI + 0xd5],0x3
00405489  5f                        POP EDI
0040548a  5d                        POP EBP
0040548b  5b                        POP EBX
0040548c  b801000000                MOV EAX,0x1
00405491  5e                        POP ESI
00405492  83c408                    ADD ESP,0x8
00405495  c21c00                    RET 0x1c
LAB_00405498:
00405498  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040549f  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
004054a5  83baf406000021            CMP dword ptr [EDX + 0x6f4],0x21
004054ac  0f859e000000              JNZ LAB_00405550
004054b2  6a05                      PUSH 0x5
004054b4  6a6c                      PUSH 0x6c
004054b6  e8b51c0100                CALL FUN_00417170  ; FUN_00417170
004054bb  83c408                    ADD ESP,0x8
004054be  85c0                      TEST EAX,EAX
004054c0  740e                      JZ LAB_004054d0
004054c2  83fd10                    CMP EBP,0x10
004054c5  7409                      JZ LAB_004054d0
004054c7  83fd08                    CMP EBP,0x8
004054ca  0f8580000000              JNZ LAB_00405550
LAB_004054d0:
004054d0  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004054d4  8b9c8694010000            MOV EBX,dword ptr [ESI + EAX*0x4 + 0x194]
004054db  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
004054e2  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
004054e5  dd4540                    FLD double ptr [EBP + 0x40]
004054e8  894c2420                  MOV dword ptr [ESP + Stack[0x8]],ECX
004054ec  e8dffb0300                CALL FUN_004450d0  ; FUN_004450d0
004054f1  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
004054f4  03442420                  ADD EAX,dword ptr [ESP + Stack[0x8]]
004054f8  50                        PUSH EAX
004054f9  e8e2dfffff                CALL FUN_004034e0  ; FUN_004034e0
004054fe  83c404                    ADD ESP,0x4
00405501  83f83c                    CMP EAX,0x3c
00405504  7d4a                      JGE LAB_00405550
00405506  8b5318                    MOV EDX,dword ptr [EBX + 0x18]
00405509  8bcd                      MOV ECX,EBP
0040550b  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
0040550e  52                        PUSH EDX
0040550f  e8ccdfffff                CALL FUN_004034e0  ; FUN_004034e0
00405514  83c404                    ADD ESP,0x4
00405517  83f807                    CMP EAX,0x7
0040551a  7d34                      JGE LAB_00405550
0040551c  81b90803000096000000      CMP dword ptr [ECX + 0x308],0x96
00405526  7e28                      JLE LAB_00405550
00405528  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
0040552e  84c0                      TEST AL,AL
00405530  750d                      JNZ LAB_0040553f
00405532  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00405536  395110                    CMP dword ptr [ECX + 0x10],EDX
00405539  0f8ca20b0000              JL LAB_004060e1
LAB_0040553f:
0040553f  3c01                      CMP AL,0x1
00405541  750d                      JNZ LAB_00405550
00405543  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00405547  394110                    CMP dword ptr [ECX + 0x10],EAX
0040554a  0f8f910b0000              JG LAB_004060e1
LAB_00405550:
00405550  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00405557  8b8d68030000              MOV ECX,dword ptr [EBP + 0x368]
0040555d  83b9f406000022            CMP dword ptr [ECX + 0x6f4],0x22
00405564  0f85f7010000              JNZ LAB_00405761
0040556a  6a0a                      PUSH 0xa
0040556c  6a6d                      PUSH 0x6d
0040556e  e8fd1b0100                CALL FUN_00417170  ; FUN_00417170
00405573  83c408                    ADD ESP,0x8
00405576  85c0                      TEST EAX,EAX
00405578  0f857c000000              JNZ LAB_004055fa
0040557e  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
00405585  81bb080300005e010000      CMP dword ptr [EBX + 0x308],0x15e
0040558f  7e69                      JLE LAB_004055fa
00405591  8bc3                      MOV EAX,EBX
00405593  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
00405599  83ea46                    SUB EDX,0x46
0040559c  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
004055a2  7d0c                      JGE LAB_004055b0
004055a4  81bbfc0200008c000000      CMP dword ptr [EBX + 0x2fc],0x8c
004055ae  7c34                      JL LAB_004055e4
LAB_004055b0:
004055b0  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004055b7  8b8100030000              MOV EAX,dword ptr [ECX + 0x300]
004055bd  8d1440                    LEA EDX,[EAX + EAX*0x2]
004055c0  b867666666                MOV EAX,0x66666667
004055c5  f7ea                      IMUL EDX
004055c7  d1fa                      SAR EDX,0x1
004055c9  8bc2                      MOV EAX,EDX
004055cb  c1e81f                    SHR EAX,0x1f
004055ce  03c2                      ADD EAX,EDX
004055d0  3981fc020000              CMP dword ptr [ECX + 0x2fc],EAX
004055d6  7d22                      JGE LAB_004055fa
004055d8  81bbfc0200008c000000      CMP dword ptr [EBX + 0x2fc],0x8c
004055e2  7c16                      JL LAB_004055fa
LAB_004055e4:
004055e4  5f                        POP EDI
004055e5  5d                        POP EBP
004055e6  c683db00000003            MOV byte ptr [EBX + 0xdb],0x3
004055ed  5b                        POP EBX
004055ee  b801000000                MOV EAX,0x1
004055f3  5e                        POP ESI
004055f4  83c408                    ADD ESP,0x8
004055f7  c21c00                    RET 0x1c
LAB_004055fa:
004055fa  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00405601  83bd9800000000            CMP dword ptr [EBP + 0x98],0x0
00405608  740a                      JZ LAB_00405614
0040560a  837d7009                  CMP dword ptr [EBP + 0x70],0x9
0040560e  0f8d4d010000              JGE LAB_00405761
LAB_00405614:
00405614  8b8500030000              MOV EAX,dword ptr [EBP + 0x300]
0040561a  8b8dfc020000              MOV ECX,dword ptr [EBP + 0x2fc]
00405620  8d50ba                    LEA EDX,[EAX + -0x46]
00405623  3bca                      CMP ECX,EDX
00405625  7d0c                      JGE LAB_00405633
00405627  81f98c000000              CMP ECX,0x8c
0040562d  0f8c2e010000              JL LAB_00405761
LAB_00405633:
00405633  8d1440                    LEA EDX,[EAX + EAX*0x2]
00405636  b867666666                MOV EAX,0x66666667
0040563b  f7ea                      IMUL EDX
0040563d  d1fa                      SAR EDX,0x1
0040563f  8bc2                      MOV EAX,EDX
00405641  c1e81f                    SHR EAX,0x1f
00405644  03c2                      ADD EAX,EDX
00405646  3bc8                      CMP ECX,EAX
00405648  7d0c                      JGE LAB_00405656
0040564a  81f98c000000              CMP ECX,0x8c
00405650  0f8d0b010000              JGE LAB_00405761
LAB_00405656:
00405656  837c243400                CMP dword ptr [ESP + Stack[0x1c]],0x0
0040565b  0f8500010000              JNZ LAB_00405761
00405661  8d8e94010000              LEA ECX,[ESI + 0x194]
00405667  c744242c00000000          MOV dword ptr [ESP + Stack[0x14]],0x0
0040566f  894c2434                  MOV dword ptr [ESP + Stack[0x1c]],ECX
LAB_00405673:
00405673  397c242c                  CMP dword ptr [ESP + Stack[0x14]],EDI
00405677  0f84cb000000              JZ LAB_00405748
0040567d  8b54242c                  MOV EDX,dword ptr [ESP + Stack[0x14]]
00405681  807c320400                CMP byte ptr [EDX + ESI*0x1 + 0x4],0x0
00405686  0f84bc000000              JZ LAB_00405748
0040568c  8b442434                  MOV EAX,dword ptr [ESP + Stack[0x1c]]
00405690  8b08                      MOV ECX,dword ptr [EAX]
00405692  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
00405698  85c0                      TEST EAX,EAX
0040569a  0f84a8000000              JZ LAB_00405748
004056a0  3b8564030000              CMP EAX,dword ptr [EBP + 0x364]
004056a6  0f859c000000              JNZ LAB_00405748
004056ac  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
004056af  2b5510                    SUB EDX,dword ptr [EBP + 0x10]
004056b2  52                        PUSH EDX
004056b3  e828deffff                CALL FUN_004034e0  ; FUN_004034e0
004056b8  83c404                    ADD ESP,0x4
004056bb  3dfa000000                CMP EAX,0xfa
004056c0  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
004056c4  0f8d7e000000              JGE LAB_00405748
004056ca  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
004056cd  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
004056d0  50                        PUSH EAX
004056d1  e80adeffff                CALL FUN_004034e0  ; FUN_004034e0
004056d6  8bd8                      MOV EBX,EAX
004056d8  83c404                    ADD ESP,0x4
004056db  83fb3c                    CMP EBX,0x3c
004056de  7d68                      JGE LAB_00405748
004056e0  81bd080300005e010000      CMP dword ptr [EBP + 0x308],0x15e
004056ea  7e5c                      JLE LAB_00405748
004056ec  8b8100030000              MOV EAX,dword ptr [ECX + 0x300]
004056f2  8b89fc020000              MOV ECX,dword ptr [ECX + 0x2fc]
004056f8  8d50a6                    LEA EDX,[EAX + -0x5a]
004056fb  3bca                      CMP ECX,EDX
004056fd  7d08                      JGE LAB_00405707
004056ff  81f98c000000              CMP ECX,0x8c
00405705  7c1f                      JL LAB_00405726
LAB_00405707:
00405707  8d1440                    LEA EDX,[EAX + EAX*0x2]
0040570a  b867666666                MOV EAX,0x66666667
0040570f  f7ea                      IMUL EDX
00405711  d1fa                      SAR EDX,0x1
00405713  8bc2                      MOV EAX,EDX
00405715  c1e81f                    SHR EAX,0x1f
00405718  03c2                      ADD EAX,EDX
0040571a  3bc8                      CMP ECX,EAX
0040571c  7d2a                      JGE LAB_00405748
0040571e  81f98c000000              CMP ECX,0x8c
00405724  7c22                      JL LAB_00405748
LAB_00405726:
00405726  85c9                      TEST ECX,ECX
00405728  7e1e                      JLE LAB_00405748
0040572a  8b4c2420                  MOV ECX,dword ptr [ESP + Stack[0x8]]
0040572e  b856555555                MOV EAX,0x55555556
00405733  f76c2430                  IMUL dword ptr [ESP + Stack[0x18]]
00405737  8bc2                      MOV EAX,EDX
00405739  c1e81f                    SHR EAX,0x1f
0040573c  03d9                      ADD EBX,ECX
0040573e  03c2                      ADD EAX,EDX
00405740  3bd8                      CMP EBX,EAX
00405742  0f8c34010000              JL LAB_0040587c
LAB_00405748:
00405748  8b44242c                  MOV EAX,dword ptr [ESP + Stack[0x14]]
0040574c  8344243404                ADD dword ptr [ESP + Stack[0x1c]],0x4
00405751  83c001                    ADD EAX,0x1
00405754  83f814                    CMP EAX,0x14
00405757  8944242c                  MOV dword ptr [ESP + Stack[0x14]],EAX
0040575b  0f8c12ffffff              JL LAB_00405673
LAB_00405761:
00405761  8b9568030000              MOV EDX,dword ptr [EBP + 0x368]
00405767  83baf406000032            CMP dword ptr [EDX + 0x6f4],0x32
0040576e  0f859f010000              JNZ LAB_00405913
00405774  6a07                      PUSH 0x7
00405776  6a6e                      PUSH 0x6e
00405778  e8f3190100                CALL FUN_00417170  ; FUN_00417170
0040577d  8b5c2424                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00405781  83c408                    ADD ESP,0x8
00405784  85c0                      TEST EAX,EAX
00405786  0f857b000000              JNZ LAB_00405807
0040578c  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405793  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040579a  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040579d  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
004057a0  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
004057a4  2bc5                      SUB EAX,EBP
004057a6  50                        PUSH EAX
004057a7  e834ddffff                CALL FUN_004034e0  ; FUN_004034e0
004057ac  83c404                    ADD ESP,0x4
004057af  3df4010000                CMP EAX,0x1f4
004057b4  7d51                      JGE LAB_00405807
004057b6  83f85a                    CMP EAX,0x5a
004057b9  7e4c                      JLE LAB_00405807
004057bb  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
004057be  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
004057c1  50                        PUSH EAX
004057c2  e819ddffff                CALL FUN_004034e0  ; FUN_004034e0
004057c7  83c404                    ADD ESP,0x4
004057ca  83f804                    CMP EAX,0x4
004057cd  7d38                      JGE LAB_00405807
004057cf  81b90803000096000000      CMP dword ptr [ECX + 0x308],0x96
004057d9  7e2c                      JLE LAB_00405807
004057db  8b5270                    MOV EDX,dword ptr [EDX + 0x70]
004057de  81fa07010000              CMP EDX,0x107
004057e4  740c                      JZ LAB_004057f2
004057e6  81fa08010000              CMP EDX,0x108
004057ec  0f857d060000              JNZ LAB_00405e6f
LAB_004057f2:
004057f2  c681ca00000000            MOV byte ptr [ECX + 0xca],0x0
004057f9  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405800  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
LAB_00405807:
00405807  6a07                      PUSH 0x7
00405809  6a6f                      PUSH 0x6f
0040580b  e860190100                CALL FUN_00417170  ; FUN_00417170
00405810  83c408                    ADD ESP,0x8
00405813  85c0                      TEST EAX,EAX
00405815  0f85fc000000              JNZ LAB_00405917
0040581b  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405822  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405829  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040582c  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
0040582f  50                        PUSH EAX
00405830  e8abdcffff                CALL FUN_004034e0  ; FUN_004034e0
00405835  83c404                    ADD ESP,0x4
00405838  83f864                    CMP EAX,0x64
0040583b  0f8dd6000000              JGE LAB_00405917
00405841  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405844  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405847  52                        PUSH EDX
00405848  e893dcffff                CALL FUN_004034e0  ; FUN_004034e0
0040584d  83c404                    ADD ESP,0x4
00405850  83f807                    CMP EAX,0x7
00405853  0f8dbe000000              JGE LAB_00405917
00405859  83b9080300004b            CMP dword ptr [ECX + 0x308],0x4b
00405860  0f8eb1000000              JLE LAB_00405917
LAB_00405866:
00405866  5f                        POP EDI
00405867  5d                        POP EBP
00405868  5b                        POP EBX
00405869  c681d700000003            MOV byte ptr [ECX + 0xd7],0x3
00405870  b801000000                MOV EAX,0x1
00405875  5e                        POP ESI
00405876  83c408                    ADD ESP,0x8
00405879  c21c00                    RET 0x1c
LAB_0040587c:
0040587c  8b4c242c                  MOV ECX,dword ptr [ESP + Stack[0x14]]
00405880  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
00405887  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040588a  3b4510                    CMP EAX,dword ptr [EBP + 0x10]
0040588d  7e17                      JLE LAB_004058a6
0040588f  c685d000000001            MOV byte ptr [EBP + 0xd0],0x1
00405896  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040589d  c681cf00000000            MOV byte ptr [ECX + 0xcf],0x0
004058a4  eb15                      JMP LAB_004058bb
LAB_004058a6:
004058a6  c685d000000000            MOV byte ptr [EBP + 0xd0],0x0
004058ad  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004058b4  c682cf00000001            MOV byte ptr [EDX + 0xcf],0x1
LAB_004058bb:
004058bb  8b44242c                  MOV EAX,dword ptr [ESP + Stack[0x14]]
004058bf  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004058c6  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
004058cd  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
004058d0  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004058d3  3bc1                      CMP EAX,ECX
004058d5  7e0b                      JLE LAB_004058e2
004058d7  80bf8000000000            CMP byte ptr [EDI + 0x80],0x0
004058de  741d                      JZ LAB_004058fd
004058e0  3bc1                      CMP EAX,ECX
LAB_004058e2:
004058e2  7d09                      JGE LAB_004058ed
004058e4  80bf8000000001            CMP byte ptr [EDI + 0x80],0x1
004058eb  7410                      JZ LAB_004058fd
LAB_004058ed:
004058ed  2bc1                      SUB EAX,ECX
004058ef  50                        PUSH EAX
004058f0  e8ebdbffff                CALL FUN_004034e0  ; FUN_004034e0
004058f5  83c404                    ADD ESP,0x4
004058f8  83f805                    CMP EAX,0x5
004058fb  7d07                      JGE LAB_00405904
LAB_004058fd:
004058fd  c687da00000003            MOV byte ptr [EDI + 0xda],0x3
LAB_00405904:
00405904  5f                        POP EDI
00405905  5d                        POP EBP
00405906  5b                        POP EBX
00405907  b801000000                MOV EAX,0x1
0040590c  5e                        POP ESI
0040590d  83c408                    ADD ESP,0x8
00405910  c21c00                    RET 0x1c
LAB_00405913:
00405913  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00405917:
00405917  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040591e  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00405924  83b9f406000023            CMP dword ptr [ECX + 0x6f4],0x23
0040592b  7560                      JNZ LAB_0040598d
0040592d  6a07                      PUSH 0x7
0040592f  6a70                      PUSH 0x70
00405931  e83a180100                CALL FUN_00417170  ; FUN_00417170
00405936  83c408                    ADD ESP,0x8
00405939  85c0                      TEST EAX,EAX
0040593b  7550                      JNZ LAB_0040598d
0040593d  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405944  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040594b  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
0040594e  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00405951  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00405955  2bc5                      SUB EAX,EBP
00405957  50                        PUSH EAX
00405958  e883dbffff                CALL FUN_004034e0  ; FUN_004034e0
0040595d  83c404                    ADD ESP,0x4
00405960  3d8a020000                CMP EAX,0x28a
00405965  7d26                      JGE LAB_0040598d
00405967  83f828                    CMP EAX,0x28
0040596a  7e21                      JLE LAB_0040598d
0040596c  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
0040596f  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405972  52                        PUSH EDX
00405973  e868dbffff                CALL FUN_004034e0  ; FUN_004034e0
00405978  83c404                    ADD ESP,0x4
0040597b  83f804                    CMP EAX,0x4
0040597e  7d0d                      JGE LAB_0040598d
00405980  83b90803000078            CMP dword ptr [ECX + 0x308],0x78
00405987  0f8fe2040000              JG LAB_00405e6f
LAB_0040598d:
0040598d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405994  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0040599a  83b9f406000024            CMP dword ptr [ECX + 0x6f4],0x24
004059a1  0f8515010000              JNZ LAB_00405abc
004059a7  81b808030000c8000000      CMP dword ptr [EAX + 0x308],0xc8
004059b1  0f8ea4000000              JLE LAB_00405a5b
004059b7  6a05                      PUSH 0x5
004059b9  6a71                      PUSH 0x71
004059bb  e8b0170100                CALL FUN_00417170  ; FUN_00417170
004059c0  83c408                    ADD ESP,0x8
004059c3  85c0                      TEST EAX,EAX
004059c5  0f8590000000              JNZ LAB_00405a5b
004059cb  33c9                      XOR ECX,ECX
004059cd  8d9e94010000              LEA EBX,[ESI + 0x194]
LAB_004059d3:
004059d3  807c0e0401                CMP byte ptr [ESI + ECX*0x1 + 0x4],0x1
004059d8  754a                      JNZ LAB_00405a24
004059da  8b03                      MOV EAX,dword ptr [EBX]
004059dc  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
004059e2  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
004059e9  7539                      JNZ LAB_00405a24
004059eb  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004059f2  8ba864030000              MOV EBP,dword ptr [EAX + 0x364]
004059f8  3baa64030000              CMP EBP,dword ptr [EDX + 0x364]
004059fe  7524                      JNZ LAB_00405a24
00405a00  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
00405a06  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
00405a0c  8daa38ffffff              LEA EBP,[EDX + 0xffffff38]
00405a12  3bc5                      CMP EAX,EBP
00405a14  7c28                      JL LAB_00405a3e
00405a16  3dc8000000                CMP EAX,0xc8
00405a1b  7d07                      JGE LAB_00405a24
00405a1d  83c29c                    ADD EDX,-0x64
00405a20  3bc2                      CMP EAX,EDX
00405a22  7c1a                      JL LAB_00405a3e
LAB_00405a24:
00405a24  83c101                    ADD ECX,0x1
00405a27  83c304                    ADD EBX,0x4
00405a2a  83f964                    CMP ECX,0x64
00405a2d  7ca4                      JL LAB_004059d3
00405a2f  5f                        POP EDI
00405a30  5d                        POP EBP
00405a31  5b                        POP EBX
00405a32  b801000000                MOV EAX,0x1
00405a37  5e                        POP ESI
00405a38  83c408                    ADD ESP,0x8
00405a3b  c21c00                    RET 0x1c
LAB_00405a3e:
00405a3e  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
LAB_00405a45:
00405a45  5f                        POP EDI
00405a46  5d                        POP EBP
00405a47  5b                        POP EBX
00405a48  c680da00000003            MOV byte ptr [EAX + 0xda],0x3
00405a4f  b801000000                MOV EAX,0x1
00405a54  5e                        POP ESI
00405a55  83c408                    ADD ESP,0x8
00405a58  c21c00                    RET 0x1c
LAB_00405a5b:
00405a5b  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405a62  81b90803000004010000      CMP dword ptr [ECX + 0x308],0x104
00405a6c  7e4e                      JLE LAB_00405abc
00405a6e  6a0a                      PUSH 0xa
00405a70  6a72                      PUSH 0x72
00405a72  e8f9160100                CALL FUN_00417170  ; FUN_00417170
00405a77  83c408                    ADD ESP,0x8
00405a7a  85c0                      TEST EAX,EAX
00405a7c  753e                      JNZ LAB_00405abc
00405a7e  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405a85  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405a8c  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405a8f  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00405a92  50                        PUSH EAX
00405a93  e848daffff                CALL FUN_004034e0  ; FUN_004034e0
00405a98  83c404                    ADD ESP,0x4
00405a9b  3d8a020000                CMP EAX,0x28a
00405aa0  7d1a                      JGE LAB_00405abc
00405aa2  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405aa5  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405aa8  52                        PUSH EDX
00405aa9  e832daffff                CALL FUN_004034e0  ; FUN_004034e0
00405aae  83c404                    ADD ESP,0x4
00405ab1  3df0000000                CMP EAX,0xf0
00405ab6  0f8c25060000              JL LAB_004060e1
LAB_00405abc:
00405abc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405ac3  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00405ac9  83b9f406000026            CMP dword ptr [ECX + 0x6f4],0x26
00405ad0  0f8547010000              JNZ LAB_00405c1d
00405ad6  81b80803000096000000      CMP dword ptr [EAX + 0x308],0x96
00405ae0  7e75                      JLE LAB_00405b57
00405ae2  6a05                      PUSH 0x5
00405ae4  6a73                      PUSH 0x73
00405ae6  e885160100                CALL FUN_00417170  ; FUN_00417170
00405aeb  83c408                    ADD ESP,0x8
00405aee  85c0                      TEST EAX,EAX
00405af0  7565                      JNZ LAB_00405b57
00405af2  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405af9  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405b00  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405b03  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00405b06  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00405b0a  2bc5                      SUB EAX,EBP
00405b0c  50                        PUSH EAX
00405b0d  e8ced9ffff                CALL FUN_004034e0  ; FUN_004034e0
00405b12  83c404                    ADD ESP,0x4
00405b15  3dfa000000                CMP EAX,0xfa
00405b1a  7d3b                      JGE LAB_00405b57
00405b1c  3d82000000                CMP EAX,0x82
00405b21  7e34                      JLE LAB_00405b57
00405b23  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405b26  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405b29  52                        PUSH EDX
00405b2a  e8b1d9ffff                CALL FUN_004034e0  ; FUN_004034e0
00405b2f  83c404                    ADD ESP,0x4
00405b32  83f80a                    CMP EAX,0xa
00405b35  7d20                      JGE LAB_00405b57
00405b37  396c2420                  CMP dword ptr [ESP + Stack[0x8]],EBP
00405b3b  0f8ec0030000              JLE LAB_00405f01
00405b41  5f                        POP EDI
00405b42  5d                        POP EBP
00405b43  5b                        POP EBX
00405b44  c681d800000003            MOV byte ptr [ECX + 0xd8],0x3
00405b4b  b801000000                MOV EAX,0x1
00405b50  5e                        POP ESI
00405b51  83c408                    ADD ESP,0x8
00405b54  c21c00                    RET 0x1c
LAB_00405b57:
00405b57  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405b5e  bdc8000000                MOV EBP,0xc8
00405b63  39a808030000              CMP dword ptr [EAX + 0x308],EBP
00405b69  7e54                      JLE LAB_00405bbf
00405b6b  6a0a                      PUSH 0xa
00405b6d  6a74                      PUSH 0x74
00405b6f  e8fc150100                CALL FUN_00417170  ; FUN_00417170
00405b74  83c408                    ADD ESP,0x8
00405b77  85c0                      TEST EAX,EAX
00405b79  7544                      JNZ LAB_00405bbf
00405b7b  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405b82  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405b89  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00405b8c  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00405b8f  50                        PUSH EAX
00405b90  e84bd9ffff                CALL FUN_004034e0  ; FUN_004034e0
00405b95  83c404                    ADD ESP,0x4
00405b98  83f80a                    CMP EAX,0xa
00405b9b  7d22                      JGE LAB_00405bbf
00405b9d  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
00405ba0  3b5110                    CMP EDX,dword ptr [ECX + 0x10]
00405ba3  0f8ee2020000              JLE LAB_00405e8b
00405ba9  5f                        POP EDI
00405baa  5d                        POP EBP
00405bab  5b                        POP EBX
00405bac  c681d400000003            MOV byte ptr [ECX + 0xd4],0x3
00405bb3  b801000000                MOV EAX,0x1
00405bb8  5e                        POP ESI
00405bb9  83c408                    ADD ESP,0x8
00405bbc  c21c00                    RET 0x1c
LAB_00405bbf:
00405bbf  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405bc6  39a808030000              CMP dword ptr [EAX + 0x308],EBP
00405bcc  7e4f                      JLE LAB_00405c1d
00405bce  6a0a                      PUSH 0xa
00405bd0  6a75                      PUSH 0x75
00405bd2  e899150100                CALL FUN_00417170  ; FUN_00417170
00405bd7  83c408                    ADD ESP,0x8
00405bda  85c0                      TEST EAX,EAX
00405bdc  753f                      JNZ LAB_00405c1d
00405bde  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405be5  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405bec  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405bef  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00405bf2  50                        PUSH EAX
00405bf3  e8e8d8ffff                CALL FUN_004034e0  ; FUN_004034e0
00405bf8  83c404                    ADD ESP,0x4
00405bfb  3bc5                      CMP EAX,EBP
00405bfd  0f8ff2010000              JG LAB_00405df5
00405c03  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405c06  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405c09  52                        PUSH EDX
00405c0a  e8d1d8ffff                CALL FUN_004034e0  ; FUN_004034e0
00405c0f  83c404                    ADD ESP,0x4
00405c12  3dfa000000                CMP EAX,0xfa
00405c17  0f8cd8010000              JL LAB_00405df5
LAB_00405c1d:
00405c1d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405c24  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00405c2a  83b9f406000027            CMP dword ptr [ECX + 0x6f4],0x27
00405c31  0f85d6000000              JNZ LAB_00405d0d
00405c37  83b80803000064            CMP dword ptr [EAX + 0x308],0x64
00405c3e  7e6b                      JLE LAB_00405cab
00405c40  6a03                      PUSH 0x3
00405c42  6a76                      PUSH 0x76
00405c44  e827150100                CALL FUN_00417170  ; FUN_00417170
00405c49  83c408                    ADD ESP,0x8
00405c4c  85c0                      TEST EAX,EAX
00405c4e  755b                      JNZ LAB_00405cab
00405c50  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00405c57  8b6810                    MOV EBP,dword ptr [EAX + 0x10]
00405c5a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405c61  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
00405c64  8bc5                      MOV EAX,EBP
00405c66  2bc2                      SUB EAX,EDX
00405c68  50                        PUSH EAX
00405c69  e872d8ffff                CALL FUN_004034e0  ; FUN_004034e0
00405c6e  83c404                    ADD ESP,0x4
00405c71  83f878                    CMP EAX,0x78
00405c74  7d35                      JGE LAB_00405cab
00405c76  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00405c7c  84c0                      TEST AL,AL
00405c7e  7504                      JNZ LAB_00405c84
00405c80  3bd5                      CMP EDX,EBP
00405c82  7c08                      JL LAB_00405c8c
LAB_00405c84:
00405c84  3c01                      CMP AL,0x1
00405c86  7523                      JNZ LAB_00405cab
00405c88  3bd5                      CMP EDX,EBP
00405c8a  7e1f                      JLE LAB_00405cab
LAB_00405c8c:
00405c8c  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00405c93  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
00405c96  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405c99  52                        PUSH EDX
00405c9a  e841d8ffff                CALL FUN_004034e0  ; FUN_004034e0
00405c9f  83c404                    ADD ESP,0x4
00405ca2  83f80a                    CMP EAX,0xa
00405ca5  0f8cbbfbffff              JL LAB_00405866
LAB_00405cab:
00405cab  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405cb2  83b80803000064            CMP dword ptr [EAX + 0x308],0x64
00405cb9  7e52                      JLE LAB_00405d0d
00405cbb  6a07                      PUSH 0x7
00405cbd  6a77                      PUSH 0x77
00405cbf  e8ac140100                CALL FUN_00417170  ; FUN_00417170
00405cc4  83c408                    ADD ESP,0x8
00405cc7  85c0                      TEST EAX,EAX
00405cc9  7542                      JNZ LAB_00405d0d
00405ccb  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405cd2  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405cd9  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405cdc  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00405cdf  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00405ce3  2bc5                      SUB EAX,EBP
00405ce5  50                        PUSH EAX
00405ce6  e8f5d7ffff                CALL FUN_004034e0  ; FUN_004034e0
00405ceb  83c404                    ADD ESP,0x4
00405cee  3dfa000000                CMP EAX,0xfa
00405cf3  7d18                      JGE LAB_00405d0d
00405cf5  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405cf8  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405cfb  52                        PUSH EDX
00405cfc  e8dfd7ffff                CALL FUN_004034e0  ; FUN_004034e0
00405d01  83c404                    ADD ESP,0x4
00405d04  83f80a                    CMP EAX,0xa
00405d07  0f8c62010000              JL LAB_00405e6f
LAB_00405d0d:
00405d0d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405d14  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00405d1a  83b9f406000034            CMP dword ptr [ECX + 0x6f4],0x34
00405d21  0f859b020000              JNZ LAB_00405fc2
00405d27  837c242803                CMP dword ptr [ESP + Stack[0x10]],0x3
00405d2c  7565                      JNZ LAB_00405d93
00405d2e  83b8080300007d            CMP dword ptr [EAX + 0x308],0x7d
00405d35  7e5c                      JLE LAB_00405d93
00405d37  6a0a                      PUSH 0xa
00405d39  6a78                      PUSH 0x78
00405d3b  e830140100                CALL FUN_00417170  ; FUN_00417170
00405d40  83c408                    ADD ESP,0x8
00405d43  85c0                      TEST EAX,EAX
00405d45  754c                      JNZ LAB_00405d93
00405d47  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405d4e  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405d55  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405d58  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00405d5b  50                        PUSH EAX
00405d5c  e87fd7ffff                CALL FUN_004034e0  ; FUN_004034e0
00405d61  83c404                    ADD ESP,0x4
00405d64  83f878                    CMP EAX,0x78
00405d67  7d2a                      JGE LAB_00405d93
00405d69  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405d6c  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405d6f  52                        PUSH EDX
00405d70  e86bd7ffff                CALL FUN_004034e0  ; FUN_004034e0
00405d75  83c404                    ADD ESP,0x4
00405d78  83f80a                    CMP EAX,0xa
00405d7b  7d16                      JGE LAB_00405d93
LAB_00405d7d:
00405d7d  5f                        POP EDI
00405d7e  5d                        POP EBP
00405d7f  5b                        POP EBX
00405d80  c681dc00000003            MOV byte ptr [ECX + 0xdc],0x3
00405d87  b801000000                MOV EAX,0x1
00405d8c  5e                        POP ESI
00405d8d  83c408                    ADD ESP,0x8
00405d90  c21c00                    RET 0x1c
LAB_00405d93:
00405d93  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405d9a  83b8080300007d            CMP dword ptr [EAX + 0x308],0x7d
00405da1  7e68                      JLE LAB_00405e0b
00405da3  6a05                      PUSH 0x5
00405da5  6a7b                      PUSH 0x7b
00405da7  e8c4130100                CALL FUN_00417170  ; FUN_00417170
00405dac  83c408                    ADD ESP,0x8
00405daf  85c0                      TEST EAX,EAX
00405db1  7558                      JNZ LAB_00405e0b
00405db3  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405dba  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405dc1  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405dc4  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00405dc7  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00405dcb  2bc5                      SUB EAX,EBP
00405dcd  50                        PUSH EAX
00405dce  e80dd7ffff                CALL FUN_004034e0  ; FUN_004034e0
00405dd3  83c404                    ADD ESP,0x4
00405dd6  83f864                    CMP EAX,0x64
00405dd9  7d30                      JGE LAB_00405e0b
00405ddb  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405dde  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405de1  52                        PUSH EDX
00405de2  e8f9d6ffff                CALL FUN_004034e0  ; FUN_004034e0
00405de7  83c404                    ADD ESP,0x4
00405dea  83f81e                    CMP EAX,0x1e
00405ded  7d1c                      JGE LAB_00405e0b
00405def  396c2420                  CMP dword ptr [ESP + Stack[0x8]],EBP
00405df3  7e07                      JLE LAB_00405dfc
LAB_00405df5:
00405df5  c681da00000003            MOV byte ptr [ECX + 0xda],0x3
LAB_00405dfc:
00405dfc  5f                        POP EDI
00405dfd  5d                        POP EBP
00405dfe  5b                        POP EBX
00405dff  b801000000                MOV EAX,0x1
00405e04  5e                        POP ESI
00405e05  83c408                    ADD ESP,0x8
00405e08  c21c00                    RET 0x1c
LAB_00405e0b:
00405e0b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405e12  83b8080300007d            CMP dword ptr [EAX + 0x308],0x7d
00405e19  0f8e82000000              JLE LAB_00405ea1
00405e1f  6a0e                      PUSH 0xe
00405e21  6a7c                      PUSH 0x7c
00405e23  e848130100                CALL FUN_00417170  ; FUN_00417170
00405e28  83c408                    ADD ESP,0x8
00405e2b  85c0                      TEST EAX,EAX
00405e2d  7572                      JNZ LAB_00405ea1
00405e2f  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405e36  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405e3d  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00405e40  8b6910                    MOV EBP,dword ptr [ECX + 0x10]
00405e43  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00405e47  2bc5                      SUB EAX,EBP
00405e49  50                        PUSH EAX
00405e4a  e891d6ffff                CALL FUN_004034e0  ; FUN_004034e0
00405e4f  83c404                    ADD ESP,0x4
00405e52  3dbc020000                CMP EAX,0x2bc
00405e57  7d48                      JGE LAB_00405ea1
00405e59  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00405e5c  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405e5f  52                        PUSH EDX
00405e60  e87bd6ffff                CALL FUN_004034e0  ; FUN_004034e0
00405e65  83c404                    ADD ESP,0x4
00405e68  3d96000000                CMP EAX,0x96
00405e6d  7d32                      JGE LAB_00405ea1
LAB_00405e6f:
00405e6f  396c2420                  CMP dword ptr [ESP + Stack[0x8]],EBP
00405e73  7e16                      JLE LAB_00405e8b
LAB_00405e75:
00405e75  5f                        POP EDI
00405e76  5d                        POP EBP
00405e77  5b                        POP EBX
00405e78  c681d400000003            MOV byte ptr [ECX + 0xd4],0x3
00405e7f  b801000000                MOV EAX,0x1
00405e84  5e                        POP ESI
00405e85  83c408                    ADD ESP,0x8
00405e88  c21c00                    RET 0x1c
LAB_00405e8b:
00405e8b  5f                        POP EDI
00405e8c  5d                        POP EBP
00405e8d  5b                        POP EBX
00405e8e  c681d500000003            MOV byte ptr [ECX + 0xd5],0x3
00405e95  b801000000                MOV EAX,0x1
00405e9a  5e                        POP ESI
00405e9b  83c408                    ADD ESP,0x8
00405e9e  c21c00                    RET 0x1c
LAB_00405ea1:
00405ea1  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00405ea8  83b8080300007d            CMP dword ptr [EAX + 0x308],0x7d
00405eaf  7e66                      JLE LAB_00405f17
00405eb1  6a05                      PUSH 0x5
00405eb3  6a7d                      PUSH 0x7d
00405eb5  e8b6120100                CALL FUN_00417170  ; FUN_00417170
00405eba  83c408                    ADD ESP,0x8
00405ebd  85c0                      TEST EAX,EAX
00405ebf  7556                      JNZ LAB_00405f17
00405ec1  8b9c9e94010000            MOV EBX,dword ptr [ESI + EBX*0x4 + 0x194]
00405ec8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405ecf  8b5318                    MOV EDX,dword ptr [EBX + 0x18]
00405ed2  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00405ed5  52                        PUSH EDX
00405ed6  e805d6ffff                CALL FUN_004034e0  ; FUN_004034e0
00405edb  83c404                    ADD ESP,0x4
00405ede  83f814                    CMP EAX,0x14
00405ee1  7d34                      JGE LAB_00405f17
00405ee3  8b4310                    MOV EAX,dword ptr [EBX + 0x10]
00405ee6  3b4110                    CMP EAX,dword ptr [ECX + 0x10]
00405ee9  7e16                      JLE LAB_00405f01
00405eeb  5f                        POP EDI
00405eec  5d                        POP EBP
00405eed  5b                        POP EBX
00405eee  c681d800000003            MOV byte ptr [ECX + 0xd8],0x3
00405ef5  b801000000                MOV EAX,0x1
00405efa  5e                        POP ESI
00405efb  83c408                    ADD ESP,0x8
00405efe  c21c00                    RET 0x1c
LAB_00405f01:
00405f01  5f                        POP EDI
00405f02  5d                        POP EBP
00405f03  5b                        POP EBX
00405f04  c681d900000003            MOV byte ptr [ECX + 0xd9],0x3
00405f0b  b801000000                MOV EAX,0x1
00405f10  5e                        POP ESI
00405f11  83c408                    ADD ESP,0x8
00405f14  c21c00                    RET 0x1c
LAB_00405f17:
00405f17  6a05                      PUSH 0x5
00405f19  6a7e                      PUSH 0x7e
00405f1b  e850120100                CALL FUN_00417170  ; FUN_00417170
00405f20  83c408                    ADD ESP,0x8
00405f23  85c0                      TEST EAX,EAX
00405f25  7412                      JZ LAB_00405f39
00405f27  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x10]]
00405f2b  83f810                    CMP EAX,0x10
00405f2e  7409                      JZ LAB_00405f39
00405f30  83f808                    CMP EAX,0x8
00405f33  0f8589000000              JNZ LAB_00405fc2
LAB_00405f39:
00405f39  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00405f3d  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00405f44  8bacbe94010000            MOV EBP,dword ptr [ESI + EDI*0x4 + 0x194]
00405f4b  8b5310                    MOV EDX,dword ptr [EBX + 0x10]
00405f4e  dd4540                    FLD double ptr [EBP + 0x40]
00405f51  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
00405f55  e876f10300                CALL FUN_004450d0  ; FUN_004450d0
00405f5a  2b4510                    SUB EAX,dword ptr [EBP + 0x10]
00405f5d  03442420                  ADD EAX,dword ptr [ESP + Stack[0x8]]
00405f61  50                        PUSH EAX
00405f62  e879d5ffff                CALL FUN_004034e0  ; FUN_004034e0
00405f67  83c404                    ADD ESP,0x4
00405f6a  83f864                    CMP EAX,0x64
00405f6d  7d53                      JGE LAB_00405fc2
00405f6f  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
00405f72  2b4518                    SUB EAX,dword ptr [EBP + 0x18]
00405f75  50                        PUSH EAX
00405f76  e865d5ffff                CALL FUN_004034e0  ; FUN_004034e0
00405f7b  83c404                    ADD ESP,0x4
00405f7e  83f807                    CMP EAX,0x7
00405f81  7d3f                      JGE LAB_00405fc2
00405f83  83bd0803000064            CMP dword ptr [EBP + 0x308],0x64
00405f8a  7d36                      JGE LAB_00405fc2
00405f8c  8a8580000000              MOV AL,byte ptr [EBP + 0x80]
00405f92  84c0                      TEST AL,AL
00405f94  7509                      JNZ LAB_00405f9f
00405f96  8b4d10                    MOV ECX,dword ptr [EBP + 0x10]
00405f99  3b4c2420                  CMP ECX,dword ptr [ESP + Stack[0x8]]
00405f9d  7c0d                      JL LAB_00405fac
LAB_00405f9f:
00405f9f  3c01                      CMP AL,0x1
00405fa1  751f                      JNZ LAB_00405fc2
00405fa3  8b4510                    MOV EAX,dword ptr [EBP + 0x10]
00405fa6  3b442420                  CMP EAX,dword ptr [ESP + Stack[0x8]]
00405faa  7e16                      JLE LAB_00405fc2
LAB_00405fac:
00405fac  5f                        POP EDI
00405fad  c685d600000003            MOV byte ptr [EBP + 0xd6],0x3
00405fb4  5d                        POP EBP
00405fb5  5b                        POP EBX
00405fb6  b801000000                MOV EAX,0x1
00405fbb  5e                        POP ESI
00405fbc  83c408                    ADD ESP,0x8
00405fbf  c21c00                    RET 0x1c
LAB_00405fc2:
00405fc2  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00405fc9  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00405fcf  83baf406000033            CMP dword ptr [EDX + 0x6f4],0x33
00405fd6  0f85af010000              JNZ LAB_0040618b
00405fdc  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00405fdf  3d09010000                CMP EAX,0x109
00405fe4  7e59                      JLE LAB_0040603f
00405fe6  3d18010000                CMP EAX,0x118
00405feb  7d52                      JGE LAB_0040603f
00405fed  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00405ff1  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00405ff8  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00405ffb  2b4118                    SUB EAX,dword ptr [ECX + 0x18]
00405ffe  50                        PUSH EAX
00405fff  e8dcd4ffff                CALL FUN_004034e0  ; FUN_004034e0
00406004  83c404                    ADD ESP,0x4
00406007  83f80d                    CMP EAX,0xd
0040600a  7f0f                      JG LAB_0040601b
0040600c  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
00406012  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
00406019  7428                      JZ LAB_00406043
LAB_0040601b:
0040601b  c681cc00000000            MOV byte ptr [ECX + 0xcc],0x0
00406022  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406029  5f                        POP EDI
0040602a  5d                        POP EBP
0040602b  5b                        POP EBX
0040602c  c680d300000001            MOV byte ptr [EAX + 0xd3],0x1
00406033  b801000000                MOV EAX,0x1
00406038  5e                        POP ESI
00406039  83c408                    ADD ESP,0x8
0040603c  c21c00                    RET 0x1c
LAB_0040603f:
0040603f  8b5c241c                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00406043:
00406043  bd2c010000                MOV EBP,0x12c
00406048  39a908030000              CMP dword ptr [ECX + 0x308],EBP
0040604e  7e4b                      JLE LAB_0040609b
00406050  6a0a                      PUSH 0xa
00406052  6a7f                      PUSH 0x7f
00406054  e817110100                CALL FUN_00417170  ; FUN_00417170
00406059  83c408                    ADD ESP,0x8
0040605c  85c0                      TEST EAX,EAX
0040605e  753b                      JNZ LAB_0040609b
00406060  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00406067  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040606e  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
00406071  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
00406074  50                        PUSH EAX
00406075  e866d4ffff                CALL FUN_004034e0  ; FUN_004034e0
0040607a  83c404                    ADD ESP,0x4
0040607d  3bc5                      CMP EAX,EBP
0040607f  7d1a                      JGE LAB_0040609b
00406081  8b5218                    MOV EDX,dword ptr [EDX + 0x18]
00406084  2b5118                    SUB EDX,dword ptr [ECX + 0x18]
00406087  52                        PUSH EDX
00406088  e853d4ffff                CALL FUN_004034e0  ; FUN_004034e0
0040608d  83c404                    ADD ESP,0x4
00406090  3dc8000000                CMP EAX,0xc8
00406095  0f8c5afdffff              JL LAB_00405df5
LAB_0040609b:
0040609b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004060a2  39a808030000              CMP dword ptr [EAX + 0x308],EBP
004060a8  7e4d                      JLE LAB_004060f7
004060aa  6a0a                      PUSH 0xa
004060ac  6880000000                PUSH 0x80
004060b1  e8ba100100                CALL FUN_00417170  ; FUN_00417170
004060b6  83c408                    ADD ESP,0x8
004060b9  85c0                      TEST EAX,EAX
004060bb  753a                      JNZ LAB_004060f7
004060bd  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004060c4  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004060cb  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
004060ce  2b4110                    SUB EAX,dword ptr [ECX + 0x10]
004060d1  50                        PUSH EAX
004060d2  e809d4ffff                CALL FUN_004034e0  ; FUN_004034e0
004060d7  83c404                    ADD ESP,0x4
004060da  3db6030000                CMP EAX,0x3b6
004060df  7d16                      JGE LAB_004060f7
LAB_004060e1:
004060e1  5f                        POP EDI
004060e2  5d                        POP EBP
004060e3  5b                        POP EBX
004060e4  c681d600000003            MOV byte ptr [ECX + 0xd6],0x3
004060eb  b801000000                MOV EAX,0x1
004060f0  5e                        POP ESI
004060f1  83c408                    ADD ESP,0x8
004060f4  c21c00                    RET 0x1c
LAB_004060f7:
004060f7  6a05                      PUSH 0x5
004060f9  6881000000                PUSH 0x81
004060fe  e86d100100                CALL FUN_00417170  ; FUN_00417170
00406103  83c408                    ADD ESP,0x8
00406106  85c0                      TEST EAX,EAX
00406108  0f857d000000              JNZ LAB_0040618b
0040610e  8bbcbe94010000            MOV EDI,dword ptr [ESI + EDI*0x4 + 0x194]
00406115  81bf08030000fa000000      CMP dword ptr [EDI + 0x308],0xfa
0040611f  7e6a                      JLE LAB_0040618b
00406121  8bb49e94010000            MOV ESI,dword ptr [ESI + EBX*0x4 + 0x194]
00406128  8b4e10                    MOV ECX,dword ptr [ESI + 0x10]
0040612b  8b5710                    MOV EDX,dword ptr [EDI + 0x10]
0040612e  8bc1                      MOV EAX,ECX
00406130  2bc2                      SUB EAX,EDX
00406132  50                        PUSH EAX
00406133  e8a8d3ffff                CALL FUN_004034e0  ; FUN_004034e0
00406138  83c404                    ADD ESP,0x4
0040613b  3db0040000                CMP EAX,0x4b0
00406140  7d49                      JGE LAB_0040618b
00406142  83f828                    CMP EAX,0x28
00406145  7e44                      JLE LAB_0040618b
00406147  8b4618                    MOV EAX,dword ptr [ESI + 0x18]
0040614a  2b4718                    SUB EAX,dword ptr [EDI + 0x18]
0040614d  50                        PUSH EAX
0040614e  e88dd3ffff                CALL FUN_004034e0  ; FUN_004034e0
00406153  83c404                    ADD ESP,0x4
00406156  83f80d                    CMP EAX,0xd
00406159  7d30                      JGE LAB_0040618b
0040615b  3bca                      CMP ECX,EDX
0040615d  7e16                      JLE LAB_00406175
0040615f  c687d800000003            MOV byte ptr [EDI + 0xd8],0x3
00406166  5f                        POP EDI
00406167  5d                        POP EBP
00406168  5b                        POP EBX
00406169  b801000000                MOV EAX,0x1
0040616e  5e                        POP ESI
0040616f  83c408                    ADD ESP,0x8
00406172  c21c00                    RET 0x1c
LAB_00406175:
00406175  c687d900000003            MOV byte ptr [EDI + 0xd9],0x3
0040617c  5f                        POP EDI
0040617d  5d                        POP EBP
0040617e  5b                        POP EBX
0040617f  b801000000                MOV EAX,0x1
00406184  5e                        POP ESI
00406185  83c408                    ADD ESP,0x8
00406188  c21c00                    RET 0x1c
LAB_0040618b:
0040618b  5f                        POP EDI
0040618c  5d                        POP EBP
0040618d  5b                        POP EBX
0040618e  33c0                      XOR EAX,EAX
00406190  5e                        POP ESI
00406191  83c408                    ADD ESP,0x8
00406194  c21c00                    RET 0x1c
