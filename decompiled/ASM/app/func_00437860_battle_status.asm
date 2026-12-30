; Function: battle_status (FUN_00437860)
; Entry: 0x00437860
; Size: 4410 bytes

FUN_00437860:
00437860  83ec08                    SUB ESP,0x8
00437863  53                        PUSH EBX
00437864  56                        PUSH ESI
00437865  8bd9                      MOV EBX,ECX
00437867  57                        PUSH EDI
00437868  33c0                      XOR EAX,EAX
0043786a  b990010000                MOV ECX,0x190
0043786f  bfe0144500                MOV EDI,DAT_004514e0  ; DAT_004514e0
00437874  f3ab                      STOSD.REP ES:EDI  ; DAT_004514e0, DAT_004514e4
00437876  a1a80b4500                MOV EAX,[DAT_00450ba8]  ; DAT_00450ba8
0043787b  83f803                    CMP EAX,0x3
0043787e  895c240c                  MOV dword ptr [ESP + local_8],EBX
00437882  0f8d27100000              JGE LAB_004388af
00437888  8b35940b4500              MOV ESI,dword ptr [DAT_00450b94]  ; DAT_00450b94
0043788e  55                        PUSH EBP
0043788f  8b2d6cfb4400              MOV EBP,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
00437895  83fdff                    CMP EBP,-0x1
00437898  7526                      JNZ LAB_004378c0
0043789a  b867666666                MOV EAX,0x66666667
0043789f  f7ee                      IMUL ESI
004378a1  c1fa02                    SAR EDX,0x2
004378a4  8bc2                      MOV EAX,EDX
004378a6  c1e81f                    SHR EAX,0x1f
004378a9  03c2                      ADD EAX,EDX
004378ab  8d0480                    LEA EAX,[EAX + EAX*0x4]
004378ae  03c0                      ADD EAX,EAX
004378b0  8bce                      MOV ECX,ESI
004378b2  2bc8                      SUB ECX,EAX
004378b4  750a                      JNZ LAB_004378c0
004378b6  c7054cd34400ffffffff      MOV dword ptr [DAT_0044d34c],0xffffffff  ; DAT_0044d34c
LAB_004378c0:
004378c0  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
004378c6  69f6089b1400              IMUL ESI,ESI,0x149b08
004378cc  8b9406d0070000            MOV EDX,dword ptr [ESI + EAX*0x1 + 0x7d0]
004378d3  83ea01                    SUB EDX,0x1
004378d6  3bea                      CMP EBP,EDX
004378d8  7c2a                      JL LAB_00437904
004378da  85ed                      TEST EBP,EBP
004378dc  0f8c81050000              JL LAB_00437e63
004378e2  8b0d6cfb4400              MOV ECX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
004378e8  69c9c0340000              IMUL ECX,ECX,0x34c0
004378ee  03ce                      ADD ECX,ESI
004378f0  83bc01903c0000ff          CMP dword ptr [ECX + EAX*0x1 + 0x3c90],-0x1
004378f8  0f8465050000              JZ LAB_00437e63
004378fe  8b2d6cfb4400              MOV EBP,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
LAB_00437904:
00437904  83fdff                    CMP EBP,-0x1
00437907  7417                      JZ LAB_00437920
00437909  833d341b450001            CMP dword ptr [DAT_00451b34],0x1  ; DAT_00451b34
00437910  0f854d050000              JNZ LAB_00437e63
00437916  8b5c2410                  MOV EBX,dword ptr [ESP + local_8]
0043791a  8b2d6cfb4400              MOV EBP,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
LAB_00437920:
00437920  33c0                      XOR EAX,EAX
00437922  8d9398010000              LEA EDX,[EBX + 0x198]
00437928  a3341b4500                MOV [DAT_00451b34],EAX  ; DAT_00451b34
0043792d  a3301b4500                MOV [DAT_00451b30],EAX  ; DAT_00451b30
00437932  a3ac0b4500                MOV [DAT_00450bac],EAX  ; DAT_00450bac
00437937  8d7b05                    LEA EDI,[EBX + 0x5]
0043793a  89542414                  MOV dword ptr [ESP + local_4],EDX
0043793e  c744242004000000          MOV dword ptr [ESP + Stack[0x8]],0x4
LAB_00437946:
00437946  807fff00                  CMP byte ptr [EDI + -0x1],0x0
0043794a  742b                      JZ LAB_00437977
0043794c  8b4afc                    MOV ECX,dword ptr [EDX + -0x4]
0043794f  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00437955  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0043795c  7519                      JNZ LAB_00437977
0043795e  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
00437964  83c001                    ADD EAX,0x1
00437967  83f933                    CMP ECX,0x33
0043796a  7503                      JNZ LAB_0043796f
0043796c  83c001                    ADD EAX,0x1
LAB_0043796f:
0043796f  83f934                    CMP ECX,0x34
00437972  7503                      JNZ LAB_00437977
00437974  83c002                    ADD EAX,0x2
LAB_00437977:
00437977  803f00                    CMP byte ptr [EDI],0x0
0043797a  742a                      JZ LAB_004379a6
0043797c  8b0a                      MOV ECX,dword ptr [EDX]
0043797e  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00437984  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0043798b  7519                      JNZ LAB_004379a6
0043798d  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
00437993  83c001                    ADD EAX,0x1
00437996  83f933                    CMP ECX,0x33
00437999  7503                      JNZ LAB_0043799e
0043799b  83c001                    ADD EAX,0x1
LAB_0043799e:
0043799e  83f934                    CMP ECX,0x34
004379a1  7503                      JNZ LAB_004379a6
004379a3  83c002                    ADD EAX,0x2
LAB_004379a6:
004379a6  807f0100                  CMP byte ptr [EDI + 0x1],0x0
004379aa  742b                      JZ LAB_004379d7
004379ac  8b4a04                    MOV ECX,dword ptr [EDX + 0x4]
004379af  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004379b5  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
004379bc  7519                      JNZ LAB_004379d7
004379be  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
004379c4  83c001                    ADD EAX,0x1
004379c7  83f933                    CMP ECX,0x33
004379ca  7503                      JNZ LAB_004379cf
004379cc  83c001                    ADD EAX,0x1
LAB_004379cf:
004379cf  83f934                    CMP ECX,0x34
004379d2  7503                      JNZ LAB_004379d7
004379d4  83c002                    ADD EAX,0x2
LAB_004379d7:
004379d7  807f0200                  CMP byte ptr [EDI + 0x2],0x0
004379db  742b                      JZ LAB_00437a08
004379dd  8b4a08                    MOV ECX,dword ptr [EDX + 0x8]
004379e0  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004379e6  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
004379ed  7519                      JNZ LAB_00437a08
004379ef  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
004379f5  83c001                    ADD EAX,0x1
004379f8  83f933                    CMP ECX,0x33
004379fb  7503                      JNZ LAB_00437a00
004379fd  83c001                    ADD EAX,0x1
LAB_00437a00:
00437a00  83f934                    CMP ECX,0x34
00437a03  7503                      JNZ LAB_00437a08
00437a05  83c002                    ADD EAX,0x2
LAB_00437a08:
00437a08  807f0300                  CMP byte ptr [EDI + 0x3],0x0
00437a0c  742b                      JZ LAB_00437a39
00437a0e  8b4a0c                    MOV ECX,dword ptr [EDX + 0xc]
00437a11  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00437a17  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00437a1e  7519                      JNZ LAB_00437a39
00437a20  8b89f4060000              MOV ECX,dword ptr [ECX + 0x6f4]
00437a26  83c001                    ADD EAX,0x1
00437a29  83f933                    CMP ECX,0x33
00437a2c  7503                      JNZ LAB_00437a31
00437a2e  83c001                    ADD EAX,0x1
LAB_00437a31:
00437a31  83f934                    CMP ECX,0x34
00437a34  7503                      JNZ LAB_00437a39
00437a36  83c002                    ADD EAX,0x2
LAB_00437a39:
00437a39  83c214                    ADD EDX,0x14
00437a3c  83c705                    ADD EDI,0x5
00437a3f  836c242001                SUB dword ptr [ESP + Stack[0x8]],0x1
00437a44  0f85fcfeffff              JNZ LAB_00437946
00437a4a  833d300c4500ff            CMP dword ptr [DAT_00450c30],-0x1  ; DAT_00450c30
00437a51  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00437a55  7519                      JNZ LAB_00437a70
00437a57  db442420                  FILD dword ptr [ESP + Stack[0x8]]
00437a5b  dc0da0794400              FMUL double ptr [DAT_004479a0]  ; DAT_004479a0
00437a61  dc05087a4400              FADD double ptr [DAT_00447a08]  ; DAT_00447a08
00437a67  e864d60000                CALL FUN_004450d0  ; FUN_004450d0
00437a6c  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
LAB_00437a70:
00437a70  b867666666                MOV EAX,0x66666667
00437a75  f72d940b4500              IMUL dword ptr [DAT_00450b94]  ; DAT_00450b94
00437a7b  c1fa02                    SAR EDX,0x2
00437a7e  8bc2                      MOV EAX,EDX
00437a80  c1e81f                    SHR EAX,0x1f
00437a83  b901000000                MOV ECX,0x1
00437a88  010d80f84400              ADD dword ptr [DAT_0044f880],ECX  ; DAT_0044f880
00437a8e  03c2                      ADD EAX,EDX
00437a90  83f805                    CMP EAX,0x5
00437a93  7506                      JNZ LAB_00437a9b
00437a95  890da00b4500              MOV dword ptr [DAT_00450ba0],ECX  ; DAT_00450ba0
LAB_00437a9b:
00437a9b  85ed                      TEST EBP,EBP
00437a9d  7c20                      JL LAB_00437abf
00437a9f  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00437aa5  8bd5                      MOV EDX,EBP
00437aa7  69d2c0340000              IMUL EDX,EDX,0x34c0
00437aad  03d6                      ADD EDX,ESI
00437aaf  8b8402903c0000            MOV EAX,dword ptr [EDX + EAX*0x1 + 0x3c90]
00437ab6  83f8ff                    CMP EAX,-0x1
00437ab9  7404                      JZ LAB_00437abf
00437abb  8be8                      MOV EBP,EAX
00437abd  eb02                      JMP LAB_00437ac1
LAB_00437abf:
00437abf  03e9                      ADD EBP,ECX
LAB_00437ac1:
00437ac1  8bcd                      MOV ECX,EBP
00437ac3  69c9c0340000              IMUL ECX,ECX,0x34c0
00437ac9  892d6cfb4400              MOV dword ptr [DAT_0044fb6c],EBP  ; DAT_0044fb6c
00437acf  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00437ad5  03ce                      ADD ECX,ESI
00437ad7  80bc11dc07000000          CMP byte ptr [ECX + EDX*0x1 + 0x7dc],0x0
00437adf  8d8411dc070000            LEA EAX,[ECX + EDX*0x1 + 0x7dc]
00437ae6  740f                      JZ LAB_00437af7
00437ae8  50                        PUSH EAX
00437ae9  e832a5fcff                CALL FUN_00402020  ; FUN_00402020
00437aee  8b2d6cfb4400              MOV EBP,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
00437af4  83c404                    ADD ESP,0x4
LAB_00437af7:
00437af7  8b15940b4500              MOV EDX,dword ptr [DAT_00450b94]  ; DAT_00450b94
00437afd  8bbbd4070000              MOV EDI,dword ptr [EBX + 0x7d4]
00437b03  8bca                      MOV ECX,EDX
00437b05  69c9089b1400              IMUL ECX,ECX,0x149b08
00437b0b  8bc5                      MOV EAX,EBP
00437b0d  69c0c0340000              IMUL EAX,EAX,0x34c0
00437b13  8d3408                    LEA ESI,[EAX + ECX*0x1]
00437b16  8bb43ed8070000            MOV ESI,dword ptr [ESI + EDI*0x1 + 0x7d8]
00437b1d  03c1                      ADD EAX,ECX
00437b1f  81ee1a030000              SUB ESI,0x31a
00437b25  8935b00b4500              MOV dword ptr [DAT_00450bb0],ESI  ; DAT_00450bb0
00437b2b  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00437b31  8b8408d8070000            MOV EAX,dword ptr [EAX + ECX*0x1 + 0x7d8]
00437b38  a3b40b4500                MOV [DAT_00450bb4],EAX  ; DAT_00450bb4
00437b3d  b867666666                MOV EAX,0x66666667
00437b42  f7ea                      IMUL EDX
00437b44  c1fa02                    SAR EDX,0x2
00437b47  8bca                      MOV ECX,EDX
00437b49  c1e91f                    SHR ECX,0x1f
00437b4c  03ca                      ADD ECX,EDX
00437b4e  be05000000                MOV ESI,0x5
00437b53  3bce                      CMP ECX,ESI
00437b55  0f854e020000              JNZ LAB_00437da9
00437b5b  8b442414                  MOV EAX,dword ptr [ESP + local_4]
00437b5f  dd0540914400              FLD double ptr [DAT_00449140]  ; DAT_00449140
00437b65  8d5efd                    LEA EBX,[ESI + -0x3]
00437b68  baf4010000                MOV EDX,0x1f4
00437b6d  8d7e5f                    LEA EDI,[ESI + 0x5f]
LAB_00437b70:
00437b70  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00437b73  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437b7a  7f2c                      JG LAB_00437ba8
00437b7c  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437b82  7d06                      JGE LAB_00437b8a
00437b84  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437b8a:
00437b8a  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00437b8d  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437b93  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00437b96  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437b9c  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00437b9f  897910                    MOV dword ptr [ECX + 0x10],EDI
00437ba2  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00437ba5  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437ba8:
00437ba8  8b08                      MOV ECX,dword ptr [EAX]
00437baa  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437bb1  7f28                      JG LAB_00437bdb
00437bb3  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437bb9  7d06                      JGE LAB_00437bc1
00437bbb  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437bc1:
00437bc1  8b08                      MOV ECX,dword ptr [EAX]
00437bc3  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437bc9  8b08                      MOV ECX,dword ptr [EAX]
00437bcb  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437bd1  8b08                      MOV ECX,dword ptr [EAX]
00437bd3  897910                    MOV dword ptr [ECX + 0x10],EDI
00437bd6  8b08                      MOV ECX,dword ptr [EAX]
00437bd8  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437bdb:
00437bdb  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00437bde  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437be5  7f2c                      JG LAB_00437c13
00437be7  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437bed  7d06                      JGE LAB_00437bf5
00437bef  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437bf5:
00437bf5  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00437bf8  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437bfe  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00437c01  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437c07  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00437c0a  897910                    MOV dword ptr [ECX + 0x10],EDI
00437c0d  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00437c10  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437c13:
00437c13  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00437c16  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437c1d  7f2c                      JG LAB_00437c4b
00437c1f  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437c25  7d06                      JGE LAB_00437c2d
00437c27  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437c2d:
00437c2d  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00437c30  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437c36  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00437c39  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437c3f  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00437c42  897910                    MOV dword ptr [ECX + 0x10],EDI
00437c45  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00437c48  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437c4b:
00437c4b  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00437c4e  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437c55  7f2c                      JG LAB_00437c83
00437c57  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437c5d  7d06                      JGE LAB_00437c65
00437c5f  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437c65:
00437c65  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00437c68  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437c6e  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00437c71  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437c77  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00437c7a  897910                    MOV dword ptr [ECX + 0x10],EDI
00437c7d  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00437c80  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437c83:
00437c83  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00437c86  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437c8d  7f2c                      JG LAB_00437cbb
00437c8f  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437c95  7d06                      JGE LAB_00437c9d
00437c97  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437c9d:
00437c9d  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00437ca0  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437ca6  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00437ca9  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437caf  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00437cb2  897910                    MOV dword ptr [ECX + 0x10],EDI
00437cb5  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00437cb8  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437cbb:
00437cbb  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00437cbe  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437cc5  7f2c                      JG LAB_00437cf3
00437cc7  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437ccd  7d06                      JGE LAB_00437cd5
00437ccf  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437cd5:
00437cd5  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00437cd8  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437cde  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00437ce1  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437ce7  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00437cea  897910                    MOV dword ptr [ECX + 0x10],EDI
00437ced  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00437cf0  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437cf3:
00437cf3  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00437cf6  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437cfd  7f2c                      JG LAB_00437d2b
00437cff  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437d05  7d06                      JGE LAB_00437d0d
00437d07  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437d0d:
00437d0d  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00437d10  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437d16  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00437d19  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437d1f  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00437d22  897910                    MOV dword ptr [ECX + 0x10],EDI
00437d25  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00437d28  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437d2b:
00437d2b  8b481c                    MOV ECX,dword ptr [EAX + 0x1c]
00437d2e  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437d35  7f2c                      JG LAB_00437d63
00437d37  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437d3d  7d06                      JGE LAB_00437d45
00437d3f  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437d45:
00437d45  8b481c                    MOV ECX,dword ptr [EAX + 0x1c]
00437d48  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437d4e  8b481c                    MOV ECX,dword ptr [EAX + 0x1c]
00437d51  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437d57  8b481c                    MOV ECX,dword ptr [EAX + 0x1c]
00437d5a  897910                    MOV dword ptr [ECX + 0x10],EDI
00437d5d  8b481c                    MOV ECX,dword ptr [EAX + 0x1c]
00437d60  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437d63:
00437d63  8b4820                    MOV ECX,dword ptr [EAX + 0x20]
00437d66  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
00437d6d  7f2c                      JG LAB_00437d9b
00437d6f  39b100030000              CMP dword ptr [ECX + 0x300],ESI
00437d75  7d06                      JGE LAB_00437d7d
00437d77  89b100030000              MOV dword ptr [ECX + 0x300],ESI
LAB_00437d7d:
00437d7d  8b4820                    MOV ECX,dword ptr [EAX + 0x20]
00437d80  89b1fc020000              MOV dword ptr [ECX + 0x2fc],ESI
00437d86  8b4820                    MOV ECX,dword ptr [EAX + 0x20]
00437d89  899108030000              MOV dword ptr [ECX + 0x308],EDX
00437d8f  8b4820                    MOV ECX,dword ptr [EAX + 0x20]
00437d92  897910                    MOV dword ptr [ECX + 0x10],EDI
00437d95  8b4820                    MOV ECX,dword ptr [EAX + 0x20]
00437d98  dd5158                    FST double ptr [ECX + 0x58]
LAB_00437d9b:
00437d9b  83c028                    ADD EAX,0x28
00437d9e  83eb01                    SUB EBX,0x1
00437da1  0f85c9fdffff              JNZ LAB_00437b70
00437da7  ddd8                      FSTP ST0
LAB_00437da9:
00437da9  8b5c2410                  MOV EBX,dword ptr [ESP + local_8]
00437dad  33ed                      XOR EBP,EBP
00437daf  90                        NOP
LAB_00437db0:
00437db0  a16cfb4400                MOV EAX,[DAT_0044fb6c]  ; DAT_0044fb6c
00437db5  8b35940b4500              MOV ESI,dword ptr [DAT_00450b94]  ; DAT_00450b94
00437dbb  69c0c0340000              IMUL EAX,EAX,0x34c0
00437dc1  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00437dc7  69f6089b1400              IMUL ESI,ESI,0x149b08
00437dcd  03c5                      ADD EAX,EBP
00437dcf  03f0                      ADD ESI,EAX
00437dd1  83bc16bc080000ff          CMP dword ptr [ESI + EDX*0x1 + 0x8bc],-0x1
00437dd9  8db41610080000            LEA ESI,[ESI + EDX*0x1 + 0x810]
00437de0  c70600000000              MOV dword ptr [ESI],0x0
00437de6  7e69                      JLE LAB_00437e51
00437de8  d9ee                      FLDZ
00437dea  dc9ed0000000              FCOMP double ptr [ESI + 0xd0]
00437df0  dfe0                      FNSTSW AX
00437df2  f6c405                    TEST AH,0x5
00437df5  7a30                      JP LAB_00437e27
00437df7  db442420                  FILD dword ptr [ESP + Stack[0x8]]
00437dfb  dc8ed0000000              FMUL double ptr [ESI + 0xd0]
00437e01  db86b8000000              FILD dword ptr [ESI + 0xb8]
00437e07  d8c9                      FMUL ST1
00437e09  e8c2d20000                CALL FUN_004450d0  ; FUN_004450d0
00437e0e  894604                    MOV dword ptr [ESI + 0x4],EAX
00437e11  e8bad20000                CALL FUN_004450d0  ; FUN_004450d0
00437e16  83f828                    CMP EAX,0x28
00437e19  894608                    MOV dword ptr [ESI + 0x8],EAX
00437e1c  7e19                      JLE LAB_00437e37
00437e1e  c7460828000000            MOV dword ptr [ESI + 0x8],0x28
00437e25  eb10                      JMP LAB_00437e37
LAB_00437e27:
00437e27  8b86b8000000              MOV EAX,dword ptr [ESI + 0xb8]
00437e2d  894604                    MOV dword ptr [ESI + 0x4],EAX
00437e30  c7460801000000            MOV dword ptr [ESI + 0x8],0x1
LAB_00437e37:
00437e37  33ff                      XOR EDI,EDI
00437e39  397e08                    CMP dword ptr [ESI + 0x8],EDI
00437e3c  7e13                      JLE LAB_00437e51
00437e3e  8bff                      MOV EDI,EDI
LAB_00437e40:
00437e40  57                        PUSH EDI
00437e41  56                        PUSH ESI
00437e42  8bcb                      MOV ECX,EBX
00437e44  e8b7f5ffff                CALL FUN_00437400  ; FUN_00437400
00437e49  83c701                    ADD EDI,0x1
00437e4c  3b7e08                    CMP EDI,dword ptr [ESI + 0x8]
00437e4f  7cef                      JL LAB_00437e40
LAB_00437e51:
00437e51  81c5e0000000              ADD EBP,0xe0
00437e57  81fd80340000              CMP EBP,0x3480
00437e5d  0f8c4dffffff              JL LAB_00437db0
LAB_00437e63:
00437e63  8b2d6cfb4400              MOV EBP,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
00437e69  8b5c2410                  MOV EBX,dword ptr [ESP + local_8]
00437e6d  33ff                      XOR EDI,EDI
00437e6f  83fdff                    CMP EBP,-0x1
00437e72  c705341b450001000000      MOV dword ptr [DAT_00451b34],0x1  ; DAT_00451b34
00437e7c  893d301b4500              MOV dword ptr [DAT_00451b30],EDI  ; DAT_00451b30
00437e82  0f8ed4010000              JLE LAB_0043805c
00437e88  a1940b4500                MOV EAX,[DAT_00450b94]  ; DAT_00450b94
00437e8d  69edc0340000              IMUL EBP,EBP,0x34c0
00437e93  69c0089b1400              IMUL EAX,EAX,0x149b08
00437e99  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00437e9d  8d4900                    LEA ECX,[ECX]
LAB_00437ea0:
00437ea0  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00437ea6  8d0c2f                    LEA ECX,[EDI + EBP*0x1]
00437ea9  034c2420                  ADD ECX,dword ptr [ESP + Stack[0x8]]
00437ead  83bc11bc080000ff          CMP dword ptr [ECX + EDX*0x1 + 0x8bc],-0x1
00437eb5  8d8c1110080000            LEA ECX,[ECX + EDX*0x1 + 0x810]
00437ebc  7e60                      JLE LAB_00437f1e
00437ebe  83b9d800000001            CMP dword ptr [ECX + 0xd8],0x1
00437ec5  7e57                      JLE LAB_00437f1e
00437ec7  33d2                      XOR EDX,EDX
00437ec9  395108                    CMP dword ptr [ECX + 0x8],EDX
00437ecc  7e50                      JLE LAB_00437f1e
00437ece  8d710c                    LEA ESI,[ECX + 0xc]
LAB_00437ed1:
00437ed1  8b06                      MOV EAX,dword ptr [ESI]
00437ed3  83f8ff                    CMP EAX,-0x1
00437ed6  7e3b                      JLE LAB_00437f13
00437ed8  c70485e014450001000000    MOV dword ptr [EAX*0x4 + DAT_004514e0],0x1  ; DAT_004514e0
00437ee3  807c180401                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x1
00437ee8  7529                      JNZ LAB_00437f13
00437eea  8b848394010000            MOV EAX,dword ptr [EBX + EAX*0x4 + 0x194]
00437ef1  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00437ef8  7519                      JNZ LAB_00437f13
00437efa  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00437f00  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
00437f07  750a                      JNZ LAB_00437f13
00437f09  c705301b450001000000      MOV dword ptr [DAT_00451b30],0x1  ; DAT_00451b30
LAB_00437f13:
00437f13  83c201                    ADD EDX,0x1
00437f16  83c604                    ADD ESI,0x4
00437f19  3b5108                    CMP EDX,dword ptr [ECX + 0x8]
00437f1c  7cb3                      JL LAB_00437ed1
LAB_00437f1e:
00437f1e  81c7e0000000              ADD EDI,0xe0
00437f24  81ff80340000              CMP EDI,0x3480
00437f2a  0f8c70ffffff              JL LAB_00437ea0
00437f30  8b2d940b4500              MOV EBP,dword ptr [DAT_00450b94]  ; DAT_00450b94
00437f36  c744242000000000          MOV dword ptr [ESP + Stack[0x8]],0x0
00437f3e  8bff                      MOV EDI,EDI
LAB_00437f40:
00437f40  c744241400000000          MOV dword ptr [ESP + local_4],0x0
00437f48  eb06                      JMP LAB_00437f50
LAB_00437f50:
00437f50  8b0d6cfb4400              MOV ECX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
00437f56  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00437f5c  69c9c0340000              IMUL ECX,ECX,0x34c0
00437f62  034c2414                  ADD ECX,dword ptr [ESP + local_4]
00437f66  8bd5                      MOV EDX,EBP
00437f68  69d2089b1400              IMUL EDX,EDX,0x149b08
00437f6e  03d1                      ADD EDX,ECX
00437f70  83bc02bc080000ff          CMP dword ptr [EDX + EAX*0x1 + 0x8bc],-0x1
00437f78  8db40210080000            LEA ESI,[EDX + EAX*0x1 + 0x810]
00437f7f  0f8ea9000000              JLE LAB_0043802e
00437f85  33ff                      XOR EDI,EDI
00437f87  397e08                    CMP dword ptr [ESI + 0x8],EDI
00437f8a  0f8e9e000000              JLE LAB_0043802e
00437f90  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00437f94  8d6e0c                    LEA EBP,[ESI + 0xc]
00437f97  8d4f01                    LEA ECX,[EDI + 0x1]
00437f9a  8d9b00000000              LEA EBX,[EBX]
LAB_00437fa0:
00437fa0  8b4500                    MOV EAX,dword ptr [EBP]
00437fa3  83f8ff                    CMP EAX,-0x1
00437fa6  7e72                      JLE LAB_0043801a
00437fa8  807c180400                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x0
00437fad  756b                      JNZ LAB_0043801a
00437faf  85d2                      TEST EDX,EDX
00437fb1  7540                      JNZ LAB_00437ff3
00437fb3  398ed8000000              CMP dword ptr [ESI + 0xd8],ECX
00437fb9  7523                      JNZ LAB_00437fde
00437fbb  3915301b4500              CMP dword ptr [DAT_00451b30],EDX  ; DAT_00451b30
00437fc1  7407                      JZ LAB_00437fca
00437fc3  8b06                      MOV EAX,dword ptr [ESI]
00437fc5  3b4604                    CMP EAX,dword ptr [ESI + 0x4]
00437fc8  7c0c                      JL LAB_00437fd6
LAB_00437fca:
00437fca  c74500ffffffff            MOV dword ptr [EBP],0xffffffff
00437fd1  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
00437fd4  8906                      MOV dword ptr [ESI],EAX
LAB_00437fd6:
00437fd6  398ed8000000              CMP dword ptr [ESI + 0xd8],ECX
00437fdc  743c                      JZ LAB_0043801a
LAB_00437fde:
00437fde  8b06                      MOV EAX,dword ptr [ESI]
00437fe0  3b4604                    CMP EAX,dword ptr [ESI + 0x4]
00437fe3  7c35                      JL LAB_0043801a
00437fe5  c74500ffffffff            MOV dword ptr [EBP],0xffffffff
00437fec  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
00437fef  8906                      MOV dword ptr [ESI],EAX
00437ff1  eb27                      JMP LAB_0043801a
LAB_00437ff3:
00437ff3  3bd1                      CMP EDX,ECX
00437ff5  7523                      JNZ LAB_0043801a
00437ff7  8b06                      MOV EAX,dword ptr [ESI]
00437ff9  3b4604                    CMP EAX,dword ptr [ESI + 0x4]
00437ffc  7d1c                      JGE LAB_0043801a
00437ffe  57                        PUSH EDI
00437fff  56                        PUSH ESI
00438000  8bcb                      MOV ECX,EBX
00438002  e8f9f3ffff                CALL FUN_00437400  ; FUN_00437400
00438007  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
0043800b  c705341b450000000000      MOV dword ptr [DAT_00451b34],0x0  ; DAT_00451b34
00438015  b901000000                MOV ECX,0x1
LAB_0043801a:
0043801a  03f9                      ADD EDI,ECX
0043801c  83c504                    ADD EBP,0x4
0043801f  3b7e08                    CMP EDI,dword ptr [ESI + 0x8]
00438022  0f8c78ffffff              JL LAB_00437fa0
00438028  8b2d940b4500              MOV EBP,dword ptr [DAT_00450b94]  ; DAT_00450b94
LAB_0043802e:
0043802e  8b442414                  MOV EAX,dword ptr [ESP + local_4]
00438032  05e0000000                ADD EAX,0xe0
00438037  3d80340000                CMP EAX,0x3480
0043803c  89442414                  MOV dword ptr [ESP + local_4],EAX
00438040  0f8c0affffff              JL LAB_00437f50
00438046  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0043804a  83c001                    ADD EAX,0x1
0043804d  83f802                    CMP EAX,0x2
00438050  89442420                  MOV dword ptr [ESP + Stack[0x8]],EAX
00438054  0f8ce6feffff              JL LAB_00437f40
0043805a  eb06                      JMP LAB_00438062
LAB_0043805c:
0043805c  8b2d940b4500              MOV EBP,dword ptr [DAT_00450b94]  ; DAT_00450b94
LAB_00438062:
00438062  b814000000                MOV EAX,0x14
00438067  8dbbe4010000              LEA EDI,[EBX + 0x1e4]
0043806d  8d4900                    LEA ECX,[ECX]
LAB_00438070:
00438070  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
00438075  8b74241c                  MOV ESI,dword ptr [ESP + Stack[0x4]]
00438079  8b0d9c0b4500              MOV ECX,dword ptr [DAT_00450b9c]  ; DAT_00450b9c
0043807f  741e                      JZ LAB_0043809f
00438081  8b17                      MOV EDX,dword ptr [EDI]
00438083  8b9a68030000              MOV EBX,dword ptr [EDX + 0x368]
00438089  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00438090  7509                      JNZ LAB_0043809b
00438092  83ba6403000005            CMP dword ptr [EDX + 0x364],0x5
00438099  7472                      JZ LAB_0043810d
LAB_0043809b:
0043809b  8b5c2410                  MOV EBX,dword ptr [ESP + local_8]
LAB_0043809f:
0043809f  83c001                    ADD EAX,0x1
004380a2  83c704                    ADD EDI,0x4
004380a5  3d90010000                CMP EAX,0x190
004380aa  7cc4                      JL LAB_00438070
004380ac  ba01000000                MOV EDX,0x1
004380b1  3915341b4500              CMP dword ptr [DAT_00451b34],EDX  ; DAT_00451b34
004380b7  7562                      JNZ LAB_0043811b
004380b9  85c9                      TEST ECX,ECX
004380bb  7560                      JNZ LAB_0043811d
004380bd  390dac0b4500              CMP dword ptr [DAT_00450bac],ECX  ; DAT_00450bac
004380c3  0f8548020000              JNZ LAB_00438311
004380c9  8bc5                      MOV EAX,EBP
004380cb  69c0089b1400              IMUL EAX,EAX,0x149b08
004380d1  b9a9000000                MOV ECX,0xa9
004380d6  890d9c0b4500              MOV dword ptr [DAT_00450b9c],ECX  ; DAT_00450b9c
004380dc  8bbbd4070000              MOV EDI,dword ptr [EBX + 0x7d4]
004380e2  8bbc38d0070000            MOV EDI,dword ptr [EAX + EDI*0x1 + 0x7d0]
004380e9  a16cfb4400                MOV EAX,[DAT_0044fb6c]  ; DAT_0044fb6c
004380ee  2bfa                      SUB EDI,EDX
004380f0  3bc7                      CMP EAX,EDI
004380f2  0f853e010000              JNZ LAB_00438236
004380f8  8915ac0b4500              MOV dword ptr [DAT_00450bac],EDX  ; DAT_00450bac
004380fe  c705b40b450000000000      MOV dword ptr [DAT_00450bb4],0x0  ; DAT_00450bb4
00438108  e929010000                JMP LAB_00438236
LAB_0043810d:
0043810d  8b5c2410                  MOV EBX,dword ptr [ESP + local_8]
00438111  c705341b450000000000      MOV dword ptr [DAT_00451b34],0x0  ; DAT_00451b34
LAB_0043811b:
0043811b  85c9                      TEST ECX,ECX
LAB_0043811d:
0043811d  0f8ef4000000              JLE LAB_00438217
00438123  83f964                    CMP ECX,0x64
00438126  0f8dee000000              JGE LAB_0043821a
0043812c  b867666666                MOV EAX,0x66666667
00438131  f7ed                      IMUL EBP
00438133  c1fa02                    SAR EDX,0x2
00438136  8bca                      MOV ECX,EDX
00438138  c1e91f                    SHR ECX,0x1f
0043813b  56                        PUSH ESI
0043813c  03ca                      ADD ECX,EDX
0043813e  83f905                    CMP ECX,0x5
00438141  6a00                      PUSH 0x0
00438143  6a01                      PUSH 0x1
00438145  0f8da0000000              JGE LAB_004381eb
0043814b  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00438151  6a19                      PUSH 0x19
00438153  682b010000                PUSH 0x12b
00438158  6809010000                PUSH 0x109
0043815d  e8ae6e0000                CALL FUN_0043f010  ; FUN_0043f010
00438162  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00438168  56                        PUSH ESI
00438169  6a00                      PUSH 0x0
0043816b  6a01                      PUSH 0x1
0043816d  6a24                      PUSH 0x24
0043816f  682b010000                PUSH 0x12b
00438174  68ea010000                PUSH 0x1ea
00438179  e8926e0000                CALL FUN_0043f010  ; FUN_0043f010
0043817e  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
00438184  b867666666                MOV EAX,0x66666667
00438189  f7e9                      IMUL ECX
0043818b  56                        PUSH ESI
0043818c  c1fa02                    SAR EDX,0x2
0043818f  6a00                      PUSH 0x0
00438191  8bc2                      MOV EAX,EDX
00438193  6a01                      PUSH 0x1
00438195  c1e81f                    SHR EAX,0x1f
00438198  8d4c021b                  LEA ECX,[EDX + EAX*0x1 + 0x1b]
0043819c  51                        PUSH ECX
0043819d  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004381a3  682b010000                PUSH 0x12b
004381a8  68cc010000                PUSH 0x1cc
004381ad  e85e6e0000                CALL FUN_0043f010  ; FUN_0043f010
004381b2  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
004381b8  b867666666                MOV EAX,0x66666667
004381bd  f7e9                      IMUL ECX
004381bf  c1fa02                    SAR EDX,0x2
004381c2  8bc2                      MOV EAX,EDX
004381c4  c1e81f                    SHR EAX,0x1f
004381c7  03c2                      ADD EAX,EDX
004381c9  56                        PUSH ESI
004381ca  8d1480                    LEA EDX,[EAX + EAX*0x4]
004381cd  6a00                      PUSH 0x0
004381cf  03d2                      ADD EDX,EDX
004381d1  2bca                      SUB ECX,EDX
004381d3  6a01                      PUSH 0x1
004381d5  83c11b                    ADD ECX,0x1b
004381d8  51                        PUSH ECX
004381d9  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004381df  682b010000                PUSH 0x12b
004381e4  6808020000                PUSH 0x208
004381e9  eb12                      JMP LAB_004381fd
LAB_004381eb:
004381eb  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
004381f1  6a03                      PUSH 0x3
004381f3  682b010000                PUSH 0x12b
004381f8  68a5000000                PUSH 0xa5
LAB_004381fd:
004381fd  e80e6e0000                CALL FUN_0043f010  ; FUN_0043f010
00438202  8b0d9c0b4500              MOV ECX,dword ptr [DAT_00450b9c]  ; DAT_00450b9c
00438208  8b2d940b4500              MOV EBP,dword ptr [DAT_00450b94]  ; DAT_00450b94
0043820e  83e901                    SUB ECX,0x1
00438211  890d9c0b4500              MOV dword ptr [DAT_00450b9c],ECX  ; DAT_00450b9c
LAB_00438217:
00438217  83f964                    CMP ECX,0x64
LAB_0043821a:
0043821a  0f8ef1000000              JLE LAB_00438311
00438220  81f92c010000              CMP ECX,0x12c
00438226  0f8de5000000              JGE LAB_00438311
0043822c  a16cfb4400                MOV EAX,[DAT_0044fb6c]  ; DAT_0044fb6c
00438231  ba01000000                MOV EDX,0x1
LAB_00438236:
00438236  83f862                    CMP EAX,0x62
00438239  7736                      JA LAB_00438271
0043823b  69c0c0340000              IMUL EAX,EAX,0x34c0
00438241  8bfd                      MOV EDI,EBP
00438243  69ff089b1400              IMUL EDI,EDI,0x149b08
00438249  03c7                      ADD EAX,EDI
0043824b  8bbbd4070000              MOV EDI,dword ptr [EBX + 0x7d4]
00438251  03c7                      ADD EAX,EDI
00438253  8bb8d8070000              MOV EDI,dword ptr [EAX + 0x7d8]
00438259  3bb8983c0000              CMP EDI,dword ptr [EAX + 0x3c98]
0043825f  7510                      JNZ LAB_00438271
00438261  3915ac0b4500              CMP dword ptr [DAT_00450bac],EDX  ; DAT_00450bac
00438267  7408                      JZ LAB_00438271
00438269  33c9                      XOR ECX,ECX
0043826b  890d9c0b4500              MOV dword ptr [DAT_00450b9c],ECX  ; DAT_00450b9c
LAB_00438271:
00438271  b867666666                MOV EAX,0x66666667
00438276  f7e9                      IMUL ECX
00438278  c1fa02                    SAR EDX,0x2
0043827b  8bc2                      MOV EAX,EDX
0043827d  c1e81f                    SHR EAX,0x1f
00438280  03c2                      ADD EAX,EDX
00438282  8bd0                      MOV EDX,EAX
00438284  81e201000080              AND EDX,0x80000001
0043828a  7905                      JNS LAB_00438291
0043828c  4a                        DEC EDX
0043828d  83cafe                    OR EDX,0xfffffffe
00438290  42                        INC EDX
LAB_00438291:
00438291  83fa01                    CMP EDX,0x1
00438294  7546                      JNZ LAB_004382dc
00438296  8d0480                    LEA EAX,[EAX + EAX*0x4]
00438299  03c0                      ADD EAX,EAX
0043829b  8bd1                      MOV EDX,ECX
0043829d  2bd0                      SUB EDX,EAX
0043829f  7513                      JNZ LAB_004382b4
004382a1  81f9c8000000              CMP ECX,0xc8
004382a7  7d0b                      JGE LAB_004382b4
004382a9  52                        PUSH EDX
004382aa  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004382af  e87c97fcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_004382b4:
004382b4  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004382ba  56                        PUSH ESI
004382bb  6a00                      PUSH 0x0
004382bd  6a01                      PUSH 0x1
004382bf  6a18                      PUSH 0x18
004382c1  682b010000                PUSH 0x12b
004382c6  6894020000                PUSH 0x294
004382cb  e8406d0000                CALL FUN_0043f010  ; FUN_0043f010
004382d0  8b2d940b4500              MOV EBP,dword ptr [DAT_00450b94]  ; DAT_00450b94
004382d6  8b0d9c0b4500              MOV ECX,dword ptr [DAT_00450b9c]  ; DAT_00450b9c
LAB_004382dc:
004382dc  83e901                    SUB ECX,0x1
004382df  83f965                    CMP ECX,0x65
004382e2  890d9c0b4500              MOV dword ptr [DAT_00450b9c],ECX  ; DAT_00450b9c
004382e8  7408                      JZ LAB_004382f2
004382ea  81f9c9000000              CMP ECX,0xc9
004382f0  751f                      JNZ LAB_00438311
LAB_004382f2:
004382f2  833dac0b450001            CMP dword ptr [DAT_00450bac],0x1  ; DAT_00450bac
004382f9  750c                      JNZ LAB_00438307
004382fb  c7059c0b450018010000      MOV dword ptr [DAT_00450b9c],0x118  ; DAT_00450b9c
00438305  eb17                      JMP LAB_0043831e
LAB_00438307:
00438307  c7059c0b450000000000      MOV dword ptr [DAT_00450b9c],0x0  ; DAT_00450b9c
LAB_00438311:
00438311  833dac0b450001            CMP dword ptr [DAT_00450bac],0x1  ; DAT_00450bac
00438318  0f852a020000              JNZ LAB_00438548
LAB_0043831e:
0043831e  a1a40b4500                MOV EAX,[DAT_00450ba4]  ; DAT_00450ba4
00438323  85c0                      TEST EAX,EAX
00438325  0f8522020000              JNZ LAB_0043854d
0043832b  b867666666                MOV EAX,0x66666667
00438330  f7ed                      IMUL EBP
00438332  c1fa02                    SAR EDX,0x2
00438335  8bc2                      MOV EAX,EDX
00438337  c1e81f                    SHR EAX,0x1f
0043833a  03c2                      ADD EAX,EDX
0043833c  8d0480                    LEA EAX,[EAX + EAX*0x4]
0043833f  03c0                      ADD EAX,EAX
00438341  8bcd                      MOV ECX,EBP
00438343  2bc8                      SUB ECX,EAX
00438345  83f909                    CMP ECX,0x9
00438348  0f8489010000              JZ LAB_004384d7
0043834e  8bbbd4070000              MOV EDI,dword ptr [EBX + 0x7d4]
00438354  8bcd                      MOV ECX,EBP
00438356  69c9089b1400              IMUL ECX,ECX,0x149b08
0043835c  83bc39d8a21400ff          CMP dword ptr [ECX + EDI*0x1 + 0x14a2d8],-0x1
00438364  0f846d010000              JZ LAB_004384d7
0043836a  bd01000000                MOV EBP,0x1
0043836f  8d7305                    LEA ESI,[EBX + 0x5]
00438372  8d9398010000              LEA EDX,[EBX + 0x198]
00438378  c744241c04000000          MOV dword ptr [ESP + Stack[0x4]],0x4
LAB_00438380:
00438380  807eff00                  CMP byte ptr [ESI + -0x1],0x0
00438384  7437                      JZ LAB_004383bd
00438386  8b42fc                    MOV EAX,dword ptr [EDX + -0x4]
00438389  8b9868030000              MOV EBX,dword ptr [EAX + 0x368]
0043838f  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00438396  7525                      JNZ LAB_004383bd
00438398  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0043839f  7e1c                      JLE LAB_004383bd
004383a1  8b1d6cfb4400              MOV EBX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
004383a7  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
004383aa  69dbc0340000              IMUL EBX,EBX,0x34c0
004383b0  03d9                      ADD EBX,ECX
004383b2  3b843bd8070000            CMP EAX,dword ptr [EBX + EDI*0x1 + 0x7d8]
004383b9  7d02                      JGE LAB_004383bd
004383bb  33ed                      XOR EBP,EBP
LAB_004383bd:
004383bd  803e00                    CMP byte ptr [ESI],0x0
004383c0  7436                      JZ LAB_004383f8
004383c2  8b02                      MOV EAX,dword ptr [EDX]
004383c4  8b9868030000              MOV EBX,dword ptr [EAX + 0x368]
004383ca  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
004383d1  7525                      JNZ LAB_004383f8
004383d3  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
004383da  7e1c                      JLE LAB_004383f8
004383dc  8b1d6cfb4400              MOV EBX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
004383e2  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
004383e5  69dbc0340000              IMUL EBX,EBX,0x34c0
004383eb  03d9                      ADD EBX,ECX
004383ed  3b843bd8070000            CMP EAX,dword ptr [EBX + EDI*0x1 + 0x7d8]
004383f4  7d02                      JGE LAB_004383f8
004383f6  33ed                      XOR EBP,EBP
LAB_004383f8:
004383f8  807e0100                  CMP byte ptr [ESI + 0x1],0x0
004383fc  7437                      JZ LAB_00438435
004383fe  8b4204                    MOV EAX,dword ptr [EDX + 0x4]
00438401  8b9868030000              MOV EBX,dword ptr [EAX + 0x368]
00438407  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
0043840e  7525                      JNZ LAB_00438435
00438410  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00438417  7e1c                      JLE LAB_00438435
00438419  8b1d6cfb4400              MOV EBX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
0043841f  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00438422  69dbc0340000              IMUL EBX,EBX,0x34c0
00438428  03d9                      ADD EBX,ECX
0043842a  3b843bd8070000            CMP EAX,dword ptr [EBX + EDI*0x1 + 0x7d8]
00438431  7d02                      JGE LAB_00438435
00438433  33ed                      XOR EBP,EBP
LAB_00438435:
00438435  807e0200                  CMP byte ptr [ESI + 0x2],0x0
00438439  7437                      JZ LAB_00438472
0043843b  8b4208                    MOV EAX,dword ptr [EDX + 0x8]
0043843e  8b9868030000              MOV EBX,dword ptr [EAX + 0x368]
00438444  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
0043844b  7525                      JNZ LAB_00438472
0043844d  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00438454  7e1c                      JLE LAB_00438472
00438456  8b1d6cfb4400              MOV EBX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
0043845c  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0043845f  69dbc0340000              IMUL EBX,EBX,0x34c0
00438465  03d9                      ADD EBX,ECX
00438467  3b843bd8070000            CMP EAX,dword ptr [EBX + EDI*0x1 + 0x7d8]
0043846e  7d02                      JGE LAB_00438472
00438470  33ed                      XOR EBP,EBP
LAB_00438472:
00438472  807e0300                  CMP byte ptr [ESI + 0x3],0x0
00438476  7437                      JZ LAB_004384af
00438478  8b420c                    MOV EAX,dword ptr [EDX + 0xc]
0043847b  8b9868030000              MOV EBX,dword ptr [EAX + 0x368]
00438481  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00438488  7525                      JNZ LAB_004384af
0043848a  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00438491  7e1c                      JLE LAB_004384af
00438493  8b1d6cfb4400              MOV EBX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
00438499  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0043849c  69dbc0340000              IMUL EBX,EBX,0x34c0
004384a2  03d9                      ADD EBX,ECX
004384a4  3b843bd8070000            CMP EAX,dword ptr [EBX + EDI*0x1 + 0x7d8]
004384ab  7d02                      JGE LAB_004384af
004384ad  33ed                      XOR EBP,EBP
LAB_004384af:
004384af  83c214                    ADD EDX,0x14
004384b2  83c605                    ADD ESI,0x5
004384b5  836c241c01                SUB dword ptr [ESP + Stack[0x4]],0x1
004384ba  0f85c0feffff              JNZ LAB_00438380
004384c0  85ed                      TEST EBP,EBP
004384c2  0f844c010000              JZ LAB_00438614
004384c8  b801000000                MOV EAX,0x1
004384cd  a3a40b4500                MOV [DAT_00450ba4],EAX  ; DAT_00450ba4
004384d2  e9e9000000                JMP LAB_004385c0
LAB_004384d7:
004384d7  bf01000000                MOV EDI,0x1
004384dc  393ddc0b4500              CMP dword ptr [DAT_00450bdc],EDI  ; DAT_00450bdc
004384e2  751a                      JNZ LAB_004384fe
004384e4  893d2cd04400              MOV dword ptr [DAT_0044d02c],EDI  ; DAT_0044d02c
004384ea  e8119cfcff                CALL FUN_00402100  ; FUN_00402100
004384ef  33db                      XOR EBX,EBX
004384f1  53                        PUSH EBX
004384f2  b918564500                MOV ECX,DAT_00455618  ; DAT_00455618
004384f7  e83495fcff                CALL FUN_00401a30  ; FUN_00401a30
004384fc  eb02                      JMP LAB_00438500
LAB_004384fe:
004384fe  33db                      XOR EBX,EBX
LAB_00438500:
00438500  833ddc0b45005a            CMP dword ptr [DAT_00450bdc],0x5a  ; DAT_00450bdc
00438507  7d1a                      JGE LAB_00438523
00438509  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043850f  56                        PUSH ESI
00438510  53                        PUSH EBX
00438511  57                        PUSH EDI
00438512  6a25                      PUSH 0x25
00438514  682a010000                PUSH 0x12a
00438519  68d7000000                PUSH 0xd7
0043851e  e8ed6a0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00438523:
00438523  391da80b4500              CMP dword ptr [DAT_00450ba8],EBX  ; DAT_00450ba8
00438529  7506                      JNZ LAB_00438531
0043852b  893da80b4500              MOV dword ptr [DAT_00450ba8],EDI  ; DAT_00450ba8
LAB_00438531:
00438531  891dac0b4500              MOV dword ptr [DAT_00450bac],EBX  ; DAT_00450bac
00438537  891d9c0b4500              MOV dword ptr [DAT_00450b9c],EBX  ; DAT_00450b9c
0043853d  891da40b4500              MOV dword ptr [DAT_00450ba4],EBX  ; DAT_00450ba4
00438543  e9cc000000                JMP LAB_00438614
LAB_00438548:
00438548  a1a40b4500                MOV EAX,[DAT_00450ba4]  ; DAT_00450ba4
LAB_0043854d:
0043854d  8d48f5                    LEA ECX,[EAX + -0xb]
00438550  83f909                    CMP ECX,0x9
00438553  7762                      JA LAB_004385b7
00438555  be87000000                MOV ESI,0x87
0043855a  8d9b00000000              LEA EBX,[EBX]
LAB_00438560:
00438560  b915000000                MOV ECX,0x15
00438565  2bc8                      SUB ECX,EAX
00438567  6bc92b                    IMUL ECX,ECX,0x2b
0043856a  b867666666                MOV EAX,0x66666667
0043856f  f7e9                      IMUL ECX
00438571  c1fa02                    SAR EDX,0x2
00438574  8bc2                      MOV EAX,EDX
00438576  6a00                      PUSH 0x0
00438578  c1e81f                    SHR EAX,0x1f
0043857b  03c2                      ADD EAX,EDX
0043857d  50                        PUSH EAX
0043857e  681a030000                PUSH 0x31a
00438583  56                        PUSH ESI
00438584  6a00                      PUSH 0x0
00438586  e8d5cbfdff                CALL FUN_00415160  ; FUN_00415160
0043858b  a1a40b4500                MOV EAX,[DAT_00450ba4]  ; DAT_00450ba4
00438590  83c62b                    ADD ESI,0x2b
00438593  83c414                    ADD ESP,0x14
00438596  81fe35020000              CMP ESI,0x235
0043859c  7cc2                      JL LAB_00438560
0043859e  83c001                    ADD EAX,0x1
004385a1  83f815                    CMP EAX,0x15
004385a4  a3a40b4500                MOV [DAT_00450ba4],EAX  ; DAT_00450ba4
004385a9  750c                      JNZ LAB_004385b7
004385ab  c705a40b450000000000      MOV dword ptr [DAT_00450ba4],0x0  ; DAT_00450ba4
004385b5  eb5d                      JMP LAB_00438614
LAB_004385b7:
004385b7  85c0                      TEST EAX,EAX
004385b9  7e59                      JLE LAB_00438614
004385bb  83f80a                    CMP EAX,0xa
004385be  7f54                      JG LAB_00438614
LAB_004385c0:
004385c0  be87000000                MOV ESI,0x87
LAB_004385c5:
004385c5  6bc02b                    IMUL EAX,EAX,0x2b
004385c8  8bc8                      MOV ECX,EAX
004385ca  b867666666                MOV EAX,0x66666667
004385cf  f7e9                      IMUL ECX
004385d1  c1fa02                    SAR EDX,0x2
004385d4  8bca                      MOV ECX,EDX
004385d6  6a00                      PUSH 0x0
004385d8  c1e91f                    SHR ECX,0x1f
004385db  03ca                      ADD ECX,EDX
004385dd  51                        PUSH ECX
004385de  681a030000                PUSH 0x31a
004385e3  56                        PUSH ESI
004385e4  6a00                      PUSH 0x0
004385e6  e875cbfdff                CALL FUN_00415160  ; FUN_00415160
004385eb  a1a40b4500                MOV EAX,[DAT_00450ba4]  ; DAT_00450ba4
004385f0  83c62b                    ADD ESI,0x2b
004385f3  83c414                    ADD ESP,0x14
004385f6  81fe35020000              CMP ESI,0x235
004385fc  7cc7                      JL LAB_004385c5
004385fe  83c001                    ADD EAX,0x1
00438601  83f80b                    CMP EAX,0xb
00438604  a3a40b4500                MOV [DAT_00450ba4],EAX  ; DAT_00450ba4
00438609  7509                      JNZ LAB_00438614
0043860b  8b4c2410                  MOV ECX,dword ptr [ESP + local_8]
0043860f  e8ace9ffff                CALL FUN_00436fc0  ; FUN_00436fc0
LAB_00438614:
00438614  8b7c2410                  MOV EDI,dword ptr [ESP + local_8]
00438618  33c0                      XOR EAX,EAX
0043861a  8db794010000              LEA ESI,[EDI + 0x194]
00438620  8944241c                  MOV dword ptr [ESP + Stack[0x4]],EAX
00438624  8bd6                      MOV EDX,ESI
00438626  8d5805                    LEA EBX,[EAX + 0x5]
00438629  8da42400000000            LEA ESP,[ESP]
LAB_00438630:
00438630  807c070400                CMP byte ptr [EDI + EAX*0x1 + 0x4],0x0
00438635  7422                      JZ LAB_00438659
00438637  8b0a                      MOV ECX,dword ptr [EDX]
00438639  8ba968030000              MOV EBP,dword ptr [ECX + 0x368]
0043863f  83bdf806000000            CMP dword ptr [EBP + 0x6f8],0x0
00438646  7511                      JNZ LAB_00438659
00438648  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0043864f  7e08                      JLE LAB_00438659
00438651  399964030000              CMP dword ptr [ECX + 0x364],EBX
00438657  750d                      JNZ LAB_00438666
LAB_00438659:
00438659  83c001                    ADD EAX,0x1
0043865c  83c204                    ADD EDX,0x4
0043865f  83f814                    CMP EAX,0x14
00438662  7ccc                      JL LAB_00438630
00438664  eb08                      JMP LAB_0043866e
LAB_00438666:
00438666  c744241c01000000          MOV dword ptr [ESP + Stack[0x4]],0x1
LAB_0043866e:
0043866e  33d2                      XOR EDX,EDX
00438670  33ff                      XOR EDI,EDI
00438672  33ed                      XOR EBP,EBP
00438674  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
00438678  89542414                  MOV dword ptr [ESP + local_4],EDX
0043867c  33db                      XOR EBX,EBX
0043867e  8bff                      MOV EDI,EDI
LAB_00438680:
00438680  8b442410                  MOV EAX,dword ptr [ESP + local_8]
00438684  807c100400                CMP byte ptr [EAX + EDX*0x1 + 0x4],0x0
00438689  0f847b000000              JZ LAB_0043870a
0043868f  8b06                      MOV EAX,dword ptr [ESI]
00438691  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00438697  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0043869e  756a                      JNZ LAB_0043870a
004386a0  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
004386a7  744e                      JZ LAB_004386f7
004386a9  8b88fc020000              MOV ECX,dword ptr [EAX + 0x2fc]
004386af  85c9                      TEST ECX,ECX
004386b1  7e05                      JLE LAB_004386b8
004386b3  03f9                      ADD EDI,ECX
004386b5  83c501                    ADD EBP,0x1
LAB_004386b8:
004386b8  8b800c030000              MOV EAX,dword ptr [EAX + 0x30c]
004386be  83f801                    CMP EAX,0x1
004386c1  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
004386c5  7e15                      JLE LAB_004386dc
004386c7  83f901                    CMP ECX,0x1
004386ca  7506                      JNZ LAB_004386d2
004386cc  8d5c03ff                  LEA EBX,[EBX + EAX*0x1 + -0x1]
004386d0  eb0f                      JMP LAB_004386e1
LAB_004386d2:
004386d2  85c9                      TEST ECX,ECX
004386d4  7506                      JNZ LAB_004386dc
004386d6  85c0                      TEST EAX,EAX
004386d8  7e30                      JLE LAB_0043870a
004386da  eb09                      JMP LAB_004386e5
LAB_004386dc:
004386dc  83f901                    CMP ECX,0x1
004386df  7529                      JNZ LAB_0043870a
LAB_004386e1:
004386e1  85c0                      TEST EAX,EAX
004386e3  7d25                      JGE LAB_0043870a
LAB_004386e5:
004386e5  8b06                      MOV EAX,dword ptr [ESI]
004386e7  8b880c030000              MOV ECX,dword ptr [EAX + 0x30c]
004386ed  f7d9                      NEG ECX
004386ef  89880c030000              MOV dword ptr [EAX + 0x30c],ECX
004386f5  eb13                      JMP LAB_0043870a
LAB_004386f7:
004386f7  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
004386fd  85c0                      TEST EAX,EAX
004386ff  7e09                      JLE LAB_0043870a
00438701  01442420                  ADD dword ptr [ESP + Stack[0x8]],EAX
00438705  8344241401                ADD dword ptr [ESP + local_4],0x1
LAB_0043870a:
0043870a  83c201                    ADD EDX,0x1
0043870d  83c604                    ADD ESI,0x4
00438710  81fa90010000              CMP EDX,0x190
00438716  0f8c64ffffff              JL LAB_00438680
0043871c  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
00438722  83f932                    CMP ECX,0x32
00438725  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043872b  7d52                      JGE LAB_0043877f
0043872d  b867666666                MOV EAX,0x66666667
00438732  f7e9                      IMUL ECX
00438734  c1fa02                    SAR EDX,0x2
00438737  8bc2                      MOV EAX,EDX
00438739  c1e81f                    SHR EAX,0x1f
0043873c  03c2                      ADD EAX,EDX
0043873e  8d1480                    LEA EDX,[EAX + EAX*0x4]
00438741  03d2                      ADD EDX,EDX
00438743  2bca                      SUB ECX,EDX
00438745  83c101                    ADD ECX,0x1
00438748  51                        PUSH ECX
00438749  83c001                    ADD EAX,0x1
0043874c  50                        PUSH EAX
0043874d  68849d4400                PUSH s_STAGE_%d-%d_00449d84  ; s_STAGE_%d-%d_00449d84, str="STAGE %d-%d"
00438752  6818144500                PUSH DAT_00451418  ; DAT_00451418
00438757  ffd6                      CALL ESI
00438759  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043875e  6a6e                      PUSH 0x6e
00438760  6868010000                PUSH 0x168
00438765  68c8c8c800                PUSH 0xc8c8c8
0043876a  6a00                      PUSH 0x0
0043876c  6818144500                PUSH DAT_00451418  ; DAT_00451418
00438771  50                        PUSH EAX
00438772  e8198bfcff                CALL FUN_00401290  ; FUN_00401290
00438777  83c428                    ADD ESP,0x28
0043877a  e9a9000000                JMP LAB_00438828
LAB_0043877f:
0043877f  8b0d80f84400              MOV ECX,dword ptr [DAT_0044f880]  ; DAT_0044f880
00438785  83f9ff                    CMP ECX,-0x1
00438788  0f8e9a000000              JLE LAB_00438828
0043878e  a1a00b4500                MOV EAX,[DAT_00450ba0]  ; DAT_00450ba0
00438793  85c0                      TEST EAX,EAX
00438795  7e08                      JLE LAB_0043879f
00438797  83c001                    ADD EAX,0x1
0043879a  a3a00b4500                MOV [DAT_00450ba0],EAX  ; DAT_00450ba0
LAB_0043879f:
0043879f  83f846                    CMP EAX,0x46
004387a2  7c0a                      JL LAB_004387ae
004387a4  c705a00b450000000000      MOV dword ptr [DAT_00450ba0],0x0  ; DAT_00450ba0
LAB_004387ae:
004387ae  51                        PUSH ECX
004387af  68709d4400                PUSH s_Survival_Stage:_%d_00449d70  ; s_Survival_Stage:_%d_00449d70, str="Survival Stage: %d"
004387b4  6818144500                PUSH DAT_00451418  ; DAT_00451418
004387b9  ffd6                      CALL ESI
004387bb  8b0da00b4500              MOV ECX,dword ptr [DAT_00450ba0]  ; DAT_00450ba0
004387c1  83c40c                    ADD ESP,0xc
004387c4  85c9                      TEST ECX,ECX
004387c6  743f                      JZ LAB_00438807
004387c8  b867666666                MOV EAX,0x66666667
004387cd  f7e9                      IMUL ECX
004387cf  c1fa02                    SAR EDX,0x2
004387d2  8bca                      MOV ECX,EDX
004387d4  c1e91f                    SHR ECX,0x1f
004387d7  03ca                      ADD ECX,EDX
004387d9  81e101000080              AND ECX,0x80000001
004387df  7905                      JNS LAB_004387e6
004387e1  49                        DEC ECX
004387e2  83c9fe                    OR ECX,0xfffffffe
004387e5  41                        INC ECX
LAB_004387e6:
004387e6  83f901                    CMP ECX,0x1
004387e9  741c                      JZ LAB_00438807
004387eb  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004387f1  6a6e                      PUSH 0x6e
004387f3  6854010000                PUSH 0x154
004387f8  685a5ac800                PUSH 0xc85a5a
004387fd  6a00                      PUSH 0x0
004387ff  6818144500                PUSH DAT_00451418  ; DAT_00451418
00438804  52                        PUSH EDX
00438805  eb19                      JMP LAB_00438820
LAB_00438807:
00438807  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043880c  6a6e                      PUSH 0x6e
0043880e  6854010000                PUSH 0x154
00438813  68c8c8c800                PUSH 0xc8c8c8
00438818  6a00                      PUSH 0x0
0043881a  6818144500                PUSH DAT_00451418  ; DAT_00451418
0043881f  50                        PUSH EAX
LAB_00438820:
00438820  e86b8afcff                CALL FUN_00401290  ; FUN_00401290
00438825  83c418                    ADD ESP,0x18
LAB_00438828:
00438828  85db                      TEST EBX,EBX
0043882a  7513                      JNZ LAB_0043883f
0043882c  57                        PUSH EDI
0043882d  55                        PUSH EBP
0043882e  68589d4400                PUSH s_Man:_%3d_HP:_%4d_00449d58  ; s_Man:_%3d_HP:_%4d_00449d58, str="Man: %3d      HP: %4d"
00438833  6818144500                PUSH DAT_00451418  ; DAT_00451418
00438838  ffd6                      CALL ESI
0043883a  83c410                    ADD ESP,0x10
0043883d  eb12                      JMP LAB_00438851
LAB_0043883f:
0043883f  53                        PUSH EBX
00438840  57                        PUSH EDI
00438841  55                        PUSH EBP
00438842  68309d4400                PUSH s_Man:_%3d_HP:_%4d_Reserve:_%3d_00449d2f+1  ; s_Man:_%3d_HP:_%4d_Reserve:_%3d_00449d2f+1, str="Man: %3d      HP: %4d     Reserve: %3d"
00438847  6818144500                PUSH DAT_00451418  ; DAT_00451418
0043884c  ffd6                      CALL ESI
0043884e  83c414                    ADD ESP,0x14
LAB_00438851:
00438851  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00438857  6a6e                      PUSH 0x6e
00438859  6a0a                      PUSH 0xa
0043885b  687878ff00                PUSH 0xff7878
00438860  6a00                      PUSH 0x0
00438862  6818144500                PUSH DAT_00451418  ; DAT_00451418
00438867  51                        PUSH ECX
00438868  e8238afcff                CALL FUN_00401290  ; FUN_00401290
0043886d  8b542438                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00438871  8b44242c                  MOV EAX,dword ptr [ESP + local_4]
00438875  52                        PUSH EDX
00438876  50                        PUSH EAX
00438877  68589d4400                PUSH s_Man:_%3d_HP:_%4d_00449d58  ; s_Man:_%3d_HP:_%4d_00449d58, str="Man: %3d      HP: %4d"
0043887c  6818144500                PUSH DAT_00451418  ; DAT_00451418
00438881  ffd6                      CALL ESI
00438883  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00438889  6a6e                      PUSH 0x6e
0043888b  6885020000                PUSH 0x285
00438890  68ff00ff00                PUSH 0xff00ff
00438895  6a00                      PUSH 0x0
00438897  6818144500                PUSH DAT_00451418  ; DAT_00451418
0043889c  51                        PUSH ECX
0043889d  e8ee89fcff                CALL FUN_00401290  ; FUN_00401290
004388a2  83c440                    ADD ESP,0x40
004388a5  5d                        POP EBP
004388a6  5f                        POP EDI
004388a7  5e                        POP ESI
004388a8  5b                        POP EBX
004388a9  83c408                    ADD ESP,0x8
004388ac  c20800                    RET 0x8
LAB_004388af:
004388af  0f85e2000000              JNZ LAB_00438997
004388b5  a1a40b4500                MOV EAX,[DAT_00450ba4]  ; DAT_00450ba4
004388ba  83f814                    CMP EAX,0x14
004388bd  c705dc0b450000000000      MOV dword ptr [DAT_00450bdc],0x0  ; DAT_00450bdc
004388c7  0f87ca000000              JA LAB_00438997
004388cd  83f80a                    CMP EAX,0xa
004388d0  7d3e                      JGE LAB_00438910
004388d2  6bc02b                    IMUL EAX,EAX,0x2b
004388d5  8bc8                      MOV ECX,EAX
004388d7  b867666666                MOV EAX,0x66666667
004388dc  f7e9                      IMUL ECX
004388de  c1fa02                    SAR EDX,0x2
004388e1  8bfa                      MOV EDI,EDX
004388e3  c1ef1f                    SHR EDI,0x1f
004388e6  03fa                      ADD EDI,EDX
004388e8  be87000000                MOV ESI,0x87
004388ed  8d4900                    LEA ECX,[ECX]
LAB_004388f0:
004388f0  6a00                      PUSH 0x0
004388f2  57                        PUSH EDI
004388f3  681a030000                PUSH 0x31a
004388f8  56                        PUSH ESI
004388f9  6a00                      PUSH 0x0
004388fb  e860c8fdff                CALL FUN_00415160  ; FUN_00415160
00438900  83c62b                    ADD ESI,0x2b
00438903  83c414                    ADD ESP,0x14
00438906  81fe35020000              CMP ESI,0x235
0043890c  7ce2                      JL LAB_004388f0
0043890e  eb18                      JMP LAB_00438928
LAB_00438910:
00438910  6a00                      PUSH 0x0
00438912  68b8010000                PUSH 0x1b8
00438917  681a030000                PUSH 0x31a
0043891c  6a6d                      PUSH 0x6d
0043891e  6a00                      PUSH 0x0
00438920  e83bc8fdff                CALL FUN_00415160  ; FUN_00415160
00438925  83c414                    ADD ESP,0x14
LAB_00438928:
00438928  a1a40b4500                MOV EAX,[DAT_00450ba4]  ; DAT_00450ba4
0043892d  83c001                    ADD EAX,0x1
00438930  83f815                    CMP EAX,0x15
00438933  a3a40b4500                MOV [DAT_00450ba4],EAX  ; DAT_00450ba4
00438938  755d                      JNZ LAB_00438997
0043893a  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
00438940  b867666666                MOV EAX,0x66666667
00438945  f7e9                      IMUL ECX
00438947  c1fa02                    SAR EDX,0x2
0043894a  8bc2                      MOV EAX,EDX
0043894c  c1e81f                    SHR EAX,0x1f
0043894f  03c2                      ADD EAX,EDX
00438951  83f804                    CMP EAX,0x4
00438954  7429                      JZ LAB_0043897f
00438956  8d548005                  LEA EDX,[EAX + EAX*0x4 + 0x5]
0043895a  03d2                      ADD EDX,EDX
0043895c  8915940b4500              MOV dword ptr [DAT_00450b94],EDX  ; DAT_00450b94
00438962  c705980b450001000000      MOV dword ptr [DAT_00450b98],0x1  ; DAT_00450b98
LAB_0043896c:
0043896c  5f                        POP EDI
0043896d  5e                        POP ESI
0043896e  c705dc0b45005e010000      MOV dword ptr [DAT_00450bdc],0x15e  ; DAT_00450bdc
00438978  5b                        POP EBX
00438979  83c408                    ADD ESP,0x8
0043897c  c20800                    RET 0x8
LAB_0043897f:
0043897f  833d880b450000            CMP dword ptr [DAT_00450b88],0x0  ; DAT_00450b88
00438986  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0043898a  7405                      JZ LAB_00438991
0043898c  83380a                    CMP dword ptr [EAX],0xa
0043898f  75db                      JNZ LAB_0043896c
LAB_00438991:
00438991  c7002c010000              MOV dword ptr [EAX],0x12c
LAB_00438997:
00438997  5f                        POP EDI
00438998  5e                        POP ESI
00438999  5b                        POP EBX
0043899a  83c408                    ADD ESP,0x8
0043899d  c20800                    RET 0x8
