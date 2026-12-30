; Function: wpoint_process (FUN_00417f80)
; Entry: 0x00417f80
; Size: 2083 bytes

FUN_00417f80:
00417f80  83ec10                    SUB ESP,0x10
00417f83  53                        PUSH EBX
00417f84  55                        PUSH EBP
00417f85  56                        PUSH ESI
00417f86  8be9                      MOV EBP,ECX
00417f88  57                        PUSH EDI
00417f89  33db                      XOR EBX,EBX
00417f8b  33f6                      XOR ESI,ESI
00417f8d  8dbd94010000              LEA EDI,[EBP + 0x194]
LAB_00417f93:
00417f93  385c2e04                  CMP byte ptr [ESI + EBP*0x1 + 0x4],BL
00417f97  7477                      JZ LAB_00418010
00417f99  8b17                      MOV EDX,dword ptr [EDI]
00417f9b  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
00417fa1  3998f8060000              CMP dword ptr [EAX + 0x6f8],EBX
00417fa7  7567                      JNZ LAB_00418010
00417fa9  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
00417faf  8b9dd4070000              MOV EBX,dword ptr [EBP + 0x7d4]
00417fb5  8bc1                      MOV EAX,ECX
00417fb7  69c090090000              IMUL EAX,EAX,0x990
00417fbd  db8418b45dd404            FILD dword ptr [EAX + EBX*0x1 + 0x4d45db4]
00417fc4  dc5268                    FCOM double ptr [EDX + 0x68]
00417fc7  dfe0                      FNSTSW AX
00417fc9  f6c441                    TEST AH,0x41
00417fcc  750b                      JNZ LAB_00417fd9
00417fce  dd5a68                    FSTP double ptr [EDX + 0x68]
00417fd1  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
00417fd7  eb02                      JMP LAB_00417fdb
LAB_00417fd9:
00417fd9  ddd8                      FSTP ST0
LAB_00417fdb:
00417fdb  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
00417fe1  69c990090000              IMUL ECX,ECX,0x990
00417fe7  8b17                      MOV EDX,dword ptr [EDI]
00417fe9  db8401b85dd404            FILD dword ptr [ECX + EAX*0x1 + 0x4d45db8]
00417ff0  dc5268                    FCOM double ptr [EDX + 0x68]
00417ff3  dfe0                      FNSTSW AX
00417ff5  f6c405                    TEST AH,0x5
00417ff8  7a05                      JP LAB_00417fff
00417ffa  dd5a68                    FSTP double ptr [EDX + 0x68]
00417ffd  eb02                      JMP LAB_00418001
LAB_00417fff:
00417fff  ddd8                      FSTP ST0
LAB_00418001:
00418001  8b1f                      MOV EBX,dword ptr [EDI]
00418003  dd4368                    FLD double ptr [EBX + 0x68]
00418006  e8c5d00200                CALL FUN_004450d0  ; FUN_004450d0
0041800b  894318                    MOV dword ptr [EBX + 0x18],EAX
0041800e  33db                      XOR EBX,EBX
LAB_00418010:
00418010  83c601                    ADD ESI,0x1
00418013  83c704                    ADD EDI,0x4
00418016  81fe90010000              CMP ESI,0x190
0041801c  0f8c71ffffff              JL LAB_00417f93
00418022  dd0540834400              FLD double ptr [DAT_00448340]  ; DAT_00448340
00418028  33c9                      XOR ECX,ECX
0041802a  dd05407a4400              FLD double ptr [DAT_00447a40]  ; DAT_00447a40
00418030  894c241c                  MOV dword ptr [ESP + local_4],ECX
00418034  dd05d8794400              FLD double ptr [DAT_004479d8]  ; DAT_004479d8
0041803a  8db594010000              LEA ESI,[EBP + 0x194]
00418040  dd0548904400              FLD double ptr [DAT_00449048]  ; DAT_00449048
LAB_00418046:
00418046  385c2904                  CMP byte ptr [ECX + EBP*0x1 + 0x4],BL
0041804a  0f84a9010000              JZ LAB_004181f9
00418050  8b06                      MOV EAX,dword ptr [ESI]
00418052  399898000000              CMP dword ptr [EAX + 0x98],EBX
00418058  0f8d9b010000              JGE LAB_004181f9
0041805e  8bb8a0000000              MOV EDI,dword ptr [EAX + 0xa0]
00418064  81ff8f010000              CMP EDI,0x18f
0041806a  0f8728070000              JA LAB_00418798
00418070  385c2f04                  CMP byte ptr [EDI + EBP*0x1 + 0x4],BL
00418074  0f841e070000              JZ LAB_00418798
0041807a  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00418081  3b8a9c000000              CMP ECX,dword ptr [EDX + 0x9c]
00418087  0f850b070000              JNZ LAB_00418798
0041808d  8bca                      MOV ECX,EDX
0041808f  8b5170                    MOV EDX,dword ptr [ECX + 0x70]
00418092  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00418098  69d278010000              IMUL EDX,EDX,0x178
0041809e  83bc0aac07000011          CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x11
004180a6  0f8564020000              JNZ LAB_00418310
004180ac  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
004180b2  83baf40600007a            CMP dword ptr [EDX + 0x6f4],0x7a
004180b9  0f8564010000              JNZ LAB_00418223
004180bf  3998fc020000              CMP dword ptr [EAX + 0x2fc],EBX
004180c5  0f8e58010000              JLE LAB_00418223
004180cb  8380fc020000ff            ADD dword ptr [EAX + 0x2fc],-0x1
004180d2  8b06                      MOV EAX,dword ptr [ESI]
004180d4  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
004180da  99                        CDQ
004180db  b905000000                MOV ECX,0x5
004180e0  f7f9                      IDIV ECX
004180e2  85d2                      TEST EDX,EDX
004180e4  755e                      JNZ LAB_00418144
004180e6  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004180ed  83800003000002            ADD dword ptr [EAX + 0x300],0x2
004180f4  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004180fb  8380fc02000004            ADD dword ptr [EAX + 0x2fc],0x4
00418102  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418109  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
0041810f  3b9004030000              CMP EDX,dword ptr [EAX + 0x304]
00418115  7e0c                      JLE LAB_00418123
00418117  8b8804030000              MOV ECX,dword ptr [EAX + 0x304]
0041811d  898800030000              MOV dword ptr [EAX + 0x300],ECX
LAB_00418123:
00418123  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0041812a  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
00418130  3b9000030000              CMP EDX,dword ptr [EAX + 0x300]
00418136  7e0c                      JLE LAB_00418144
00418138  8b8800030000              MOV ECX,dword ptr [EAX + 0x300]
0041813e  8988fc020000              MOV dword ptr [EAX + 0x2fc],ECX
LAB_00418144:
00418144  8b16                      MOV EDX,dword ptr [ESI]
00418146  8b82fc020000              MOV EAX,dword ptr [EDX + 0x2fc]
0041814c  99                        CDQ
0041814d  b906000000                MOV ECX,0x6
00418152  f7f9                      IDIV ECX
00418154  b9f4010000                MOV ECX,0x1f4
00418159  85d2                      TEST EDX,EDX
0041815b  7525                      JNZ LAB_00418182
0041815d  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418164  83800803000005            ADD dword ptr [EAX + 0x308],0x5
0041816b  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00418172  398a08030000              CMP dword ptr [EDX + 0x308],ECX
00418178  7e08                      JLE LAB_00418182
0041817a  8bc2                      MOV EAX,EDX
0041817c  898808030000              MOV dword ptr [EAX + 0x308],ECX
LAB_00418182:
00418182  8b06                      MOV EAX,dword ptr [ESI]
00418184  3998fc020000              CMP dword ptr [EAX + 0x2fc],EBX
0041818a  0f8f98000000              JG LAB_00418228
00418190  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
00418197  d9cb                      FXCH ST3
00418199  899998000000              MOV dword ptr [ECX + 0x98],EBX
0041819f  8b16                      MOV EDX,dword ptr [ESI]
004181a1  899a98000000              MOV dword ptr [EDX + 0x98],EBX
004181a7  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004181ae  89989c000000              MOV dword ptr [EAX + 0x9c],EBX
004181b4  8b0e                      MOV ECX,dword ptr [ESI]
004181b6  8999a0000000              MOV dword ptr [ECX + 0xa0],EBX
004181bc  8b16                      MOV EDX,dword ptr [ESI]
004181be  895a70                    MOV dword ptr [EDX + 0x70],EBX
004181c1  8b06                      MOV EAX,dword ptr [ESI]
004181c3  6a07                      PUSH 0x7
004181c5  dd5048                    FST double ptr [EAX + 0x48]
004181c8  6888000000                PUSH 0x88
004181cd  e89eefffff                CALL FUN_00417170  ; FUN_00417170
004181d2  8b0e                      MOV ECX,dword ptr [ESI]
004181d4  83c408                    ADD ESP,0x8
004181d7  83e803                    SUB EAX,0x3
004181da  89442418                  MOV dword ptr [ESP + local_8],EAX
004181de  db442418                  FILD dword ptr [ESP + local_8]
004181e2  dd5940                    FSTP double ptr [ECX + 0x40]
004181e5  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
004181ec  895a70                    MOV dword ptr [EDX + 0x70],EBX
004181ef  8b06                      MOV EAX,dword ptr [ESI]
004181f1  89981c030000              MOV dword ptr [EAX + 0x31c],EBX
LAB_004181f7:
004181f7  d9cb                      FXCH ST3
LAB_004181f9:
004181f9  8b4c241c                  MOV ECX,dword ptr [ESP + local_4]
004181fd  83c101                    ADD ECX,0x1
00418200  83c604                    ADD ESI,0x4
00418203  81f990010000              CMP ECX,0x190
00418209  894c241c                  MOV dword ptr [ESP + local_4],ECX
0041820d  0f8c33feffff              JL LAB_00418046
00418213  dddb                      FSTP ST3
00418215  5f                        POP EDI
00418216  ddd9                      FSTP ST1
00418218  5e                        POP ESI
00418219  ddd8                      FSTP ST0
0041821b  5d                        POP EBP
0041821c  ddd8                      FSTP ST0
0041821e  5b                        POP EBX
0041821f  83c410                    ADD ESP,0x10
00418222  c3                        RET
LAB_00418223:
00418223  b9f4010000                MOV ECX,0x1f4
LAB_00418228:
00418228  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041822e  83baf40600007b            CMP dword ptr [EDX + 0x6f4],0x7b
00418235  0f85d5000000              JNZ LAB_00418310
0041823b  3998fc020000              CMP dword ptr [EAX + 0x2fc],EBX
00418241  0f8ec9000000              JLE LAB_00418310
00418247  8b06                      MOV EAX,dword ptr [ESI]
00418249  8380fc020000fe            ADD dword ptr [EAX + 0x2fc],-0x2
00418250  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418257  83800803000003            ADD dword ptr [EAX + 0x308],0x3
0041825e  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418265  398808030000              CMP dword ptr [EAX + 0x308],ECX
0041826b  7e08                      JLE LAB_00418275
0041826d  8bd0                      MOV EDX,EAX
0041826f  898a08030000              MOV dword ptr [EDX + 0x308],ECX
LAB_00418275:
00418275  8b06                      MOV EAX,dword ptr [ESI]
00418277  83b8f4020000ff            CMP dword ptr [EAX + 0x2f4],-0x1
0041827e  7e1a                      JLE LAB_0041829a
00418280  b996000000                MOV ECX,0x96
00418285  398808030000              CMP dword ptr [EAX + 0x308],ECX
0041828b  7e0d                      JLE LAB_0041829a
0041828d  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418294  898808030000              MOV dword ptr [EAX + 0x308],ECX
LAB_0041829a:
0041829a  8b0e                      MOV ECX,dword ptr [ESI]
0041829c  3999fc020000              CMP dword ptr [ECX + 0x2fc],EBX
004182a2  7f6c                      JG LAB_00418310
004182a4  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
004182ab  d9cb                      FXCH ST3
004182ad  899a98000000              MOV dword ptr [EDX + 0x98],EBX
004182b3  8b06                      MOV EAX,dword ptr [ESI]
004182b5  899898000000              MOV dword ptr [EAX + 0x98],EBX
004182bb  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
004182c2  89999c000000              MOV dword ptr [ECX + 0x9c],EBX
004182c8  8b16                      MOV EDX,dword ptr [ESI]
004182ca  899aa0000000              MOV dword ptr [EDX + 0xa0],EBX
004182d0  8b06                      MOV EAX,dword ptr [ESI]
004182d2  895870                    MOV dword ptr [EAX + 0x70],EBX
004182d5  8b0e                      MOV ECX,dword ptr [ESI]
004182d7  6a07                      PUSH 0x7
004182d9  dd5148                    FST double ptr [ECX + 0x48]
004182dc  6889000000                PUSH 0x89
004182e1  e88aeeffff                CALL FUN_00417170  ; FUN_00417170
004182e6  8b16                      MOV EDX,dword ptr [ESI]
004182e8  83c408                    ADD ESP,0x8
004182eb  83e803                    SUB EAX,0x3
004182ee  89442418                  MOV dword ptr [ESP + local_8],EAX
004182f2  db442418                  FILD dword ptr [ESP + local_8]
004182f6  dd5a40                    FSTP double ptr [EDX + 0x40]
004182f9  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418300  895870                    MOV dword ptr [EAX + 0x70],EBX
00418303  8b0e                      MOV ECX,dword ptr [ESI]
00418305  89991c030000              MOV dword ptr [ECX + 0x31c],EBX
0041830b  e9e7feffff                JMP LAB_004181f7
LAB_00418310:
00418310  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418317  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0041831a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418320  69d278010000              IMUL EDX,EDX,0x178
00418326  8b0e                      MOV ECX,dword ptr [ESI]
00418328  8d94027c080000            LEA EDX,[EDX + EAX*0x1 + 0x87c]
0041832f  8b420c                    MOV EAX,dword ptr [EDX + 0xc]
00418332  894170                    MOV dword ptr [ECX + 0x70],EAX
00418335  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
0041833c  8a8980000000              MOV CL,byte ptr [ECX + 0x80]
00418342  8b06                      MOV EAX,dword ptr [ESI]
00418344  888880000000              MOV byte ptr [EAX + 0x80],CL
0041834a  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418351  8b80b4000000              MOV EAX,dword ptr [EAX + 0xb4]
00418357  8b0e                      MOV ECX,dword ptr [ESI]
00418359  8981b4000000              MOV dword ptr [ECX + 0xb4],EAX
0041835f  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
00418366  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00418369  69c078010000              IMUL EAX,EAX,0x178
0041836f  389980000000              CMP byte ptr [ECX + 0x80],BL
00418375  8b9968030000              MOV EBX,dword ptr [ECX + 0x368]
0041837b  89542410                  MOV dword ptr [ESP + local_10],EDX
0041837f  7510                      JNZ LAB_00418391
00418381  03d8                      ADD EBX,EAX
00418383  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
00418386  2b83f4070000              SUB EAX,dword ptr [EBX + 0x7f4]
0041838c  034204                    ADD EAX,dword ptr [EDX + 0x4]
0041838f  eb0e                      JMP LAB_0041839f
LAB_00418391:
00418391  03d8                      ADD EBX,EAX
00418393  8b83f4070000              MOV EAX,dword ptr [EBX + 0x7f4]
00418399  2b4204                    SUB EAX,dword ptr [EDX + 0x4]
0041839c  034110                    ADD EAX,dword ptr [ECX + 0x10]
LAB_0041839f:
0041839f  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
004183a2  2b8bf8070000              SUB ECX,dword ptr [EBX + 0x7f8]
004183a8  034a08                    ADD ECX,dword ptr [EDX + 0x8]
004183ab  8b16                      MOV EDX,dword ptr [ESI]
004183ad  8b5a70                    MOV EBX,dword ptr [EDX + 0x70]
004183b0  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
004183b6  69db78010000              IMUL EBX,EBX,0x178
004183bc  8d94137c080000            LEA EDX,[EBX + EDX*0x1 + 0x87c]
004183c3  8b1e                      MOV EBX,dword ptr [ESI]
004183c5  80bb8000000000            CMP byte ptr [EBX + 0x80],0x0
004183cc  894c2418                  MOV dword ptr [ESP + local_8],ECX
004183d0  89542414                  MOV dword ptr [ESP + local_c],EDX
004183d4  754a                      JNZ LAB_00418420
004183d6  8bd3                      MOV EDX,EBX
004183d8  8b5a70                    MOV EBX,dword ptr [EDX + 0x70]
004183db  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
004183e1  69db78010000              IMUL EBX,EBX,0x178
004183e7  8b9c13f4070000            MOV EBX,dword ptr [EBX + EDX*0x1 + 0x7f4]
004183ee  8b542414                  MOV EDX,dword ptr [ESP + local_c]
004183f2  2b5a04                    SUB EBX,dword ptr [EDX + 0x4]
004183f5  03d8                      ADD EBX,EAX
004183f7  8b06                      MOV EAX,dword ptr [ESI]
004183f9  895810                    MOV dword ptr [EAX + 0x10],EBX
004183fc  8b06                      MOV EAX,dword ptr [ESI]
004183fe  8b5870                    MOV EBX,dword ptr [EAX + 0x70]
00418401  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418407  69db78010000              IMUL EBX,EBX,0x178
0041840d  8b9c03f8070000            MOV EBX,dword ptr [EBX + EAX*0x1 + 0x7f8]
00418414  2b5a08                    SUB EBX,dword ptr [EDX + 0x8]
00418417  8b06                      MOV EAX,dword ptr [ESI]
00418419  03d9                      ADD EBX,ECX
0041841b  895814                    MOV dword ptr [EAX + 0x14],EBX
0041841e  eb48                      JMP LAB_00418468
LAB_00418420:
00418420  8b0e                      MOV ECX,dword ptr [ESI]
00418422  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00418425  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041842b  69db78010000              IMUL EBX,EBX,0x178
00418431  8b5204                    MOV EDX,dword ptr [EDX + 0x4]
00418434  2b940bf4070000            SUB EDX,dword ptr [EBX + ECX*0x1 + 0x7f4]
0041843b  03d0                      ADD EDX,EAX
0041843d  8b06                      MOV EAX,dword ptr [ESI]
0041843f  895010                    MOV dword ptr [EAX + 0x10],EDX
00418442  8b06                      MOV EAX,dword ptr [ESI]
00418444  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00418447  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041844d  69c978010000              IMUL ECX,ECX,0x178
00418453  8b8c11f8070000            MOV ECX,dword ptr [ECX + EDX*0x1 + 0x7f8]
0041845a  8b542414                  MOV EDX,dword ptr [ESP + local_c]
0041845e  2b4a08                    SUB ECX,dword ptr [EDX + 0x8]
00418461  034c2418                  ADD ECX,dword ptr [ESP + local_8]
00418465  894814                    MOV dword ptr [EAX + 0x14],ECX
LAB_00418468:
00418468  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0041846f  8b0e                      MOV ECX,dword ptr [ESI]
00418471  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
00418474  895118                    MOV dword ptr [ECX + 0x18],EDX
00418477  8b4c2410                  MOV ECX,dword ptr [ESP + local_10]
0041847b  8b06                      MOV EAX,dword ptr [ESI]
0041847d  33db                      XOR EBX,EBX
0041847f  395914                    CMP dword ptr [ECX + 0x14],EBX
00418482  750c                      JNZ LAB_00418490
00418484  83401801                  ADD dword ptr [EAX + 0x18],0x1
00418488  8b06                      MOV EAX,dword ptr [ESI]
0041848a  834014ff                  ADD dword ptr [EAX + 0x14],-0x1
0041848e  eb0a                      JMP LAB_0041849a
LAB_00418490:
00418490  834018ff                  ADD dword ptr [EAX + 0x18],-0x1
00418494  8b06                      MOV EAX,dword ptr [ESI]
00418496  83401401                  ADD dword ptr [EAX + 0x14],0x1
LAB_0041849a:
0041849a  8b06                      MOV EAX,dword ptr [ESI]
0041849c  db4018                    FILD dword ptr [EAX + 0x18]
0041849f  dd5868                    FSTP double ptr [EAX + 0x68]
004184a2  8b06                      MOV EAX,dword ptr [ESI]
004184a4  db4010                    FILD dword ptr [EAX + 0x10]
004184a7  dd5858                    FSTP double ptr [EAX + 0x58]
004184aa  8b06                      MOV EAX,dword ptr [ESI]
004184ac  db4014                    FILD dword ptr [EAX + 0x14]
004184af  dd5860                    FSTP double ptr [EAX + 0x60]
004184b2  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004184b9  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004184bc  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004184c2  69d278010000              IMUL EDX,EDX,0x178
004184c8  83bc02ac0700000c          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0xc
004184d0  7424                      JZ LAB_004184f6
004184d2  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004184d9  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004184dc  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004184e2  69d278010000              IMUL EDX,EDX,0x178
004184e8  83bc02ac0700000a          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0xa
004184f0  0f8585000000              JNZ LAB_0041857b
LAB_004184f6:
004184f6  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
004184fd  899998000000              MOV dword ptr [ECX + 0x98],EBX
00418503  8b16                      MOV EDX,dword ptr [ESI]
00418505  6a10                      PUSH 0x10
00418507  688a000000                PUSH 0x8a
0041850c  899a98000000              MOV dword ptr [EDX + 0x98],EBX
00418512  e859ecffff                CALL FUN_00417170  ; FUN_00417170
00418517  8b0e                      MOV ECX,dword ptr [ESI]
00418519  894170                    MOV dword ptr [ECX + 0x70],EAX
0041851c  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00418523  83c408                    ADD ESP,0x8
00418526  837a2001                  CMP dword ptr [EDX + 0x20],0x1
0041852a  751d                      JNZ LAB_00418549
0041852c  8b0e                      MOV ECX,dword ptr [ESI]
0041852e  8bc2                      MOV EAX,EDX
00418530  dd4030                    FLD double ptr [EAX + 0x30]
00418533  dd5948                    FSTP double ptr [ECX + 0x48]
00418536  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
0041853d  dd4228                    FLD double ptr [EDX + 0x28]
00418540  8b06                      MOV EAX,dword ptr [ESI]
00418542  d8f3                      FDIV ST0,ST3
00418544  dd5840                    FSTP double ptr [EAX + 0x40]
00418547  eb1b                      JMP LAB_00418564
LAB_00418549:
00418549  8bca                      MOV ECX,EDX
0041854b  dd4148                    FLD double ptr [ECX + 0x48]
0041854e  8b16                      MOV EDX,dword ptr [ESI]
00418550  dd5a48                    FSTP double ptr [EDX + 0x48]
00418553  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
0041855a  dd4040                    FLD double ptr [EAX + 0x40]
0041855d  8b0e                      MOV ECX,dword ptr [ESI]
0041855f  d8f3                      FDIV ST0,ST3
00418561  dd5940                    FSTP double ptr [ECX + 0x40]
LAB_00418564:
00418564  8b0e                      MOV ECX,dword ptr [ESI]
00418566  d9c9                      FXCH
00418568  dc5160                    FCOM double ptr [ECX + 0x60]
0041856b  dfe0                      FNSTSW AX
0041856d  f6c405                    TEST AH,0x5
00418570  7a03                      JP LAB_00418575
00418572  dd5160                    FST double ptr [ECX + 0x60]
LAB_00418575:
00418575  8b4c2410                  MOV ECX,dword ptr [ESP + local_10]
00418579  d9c9                      FXCH
LAB_0041857b:
0041857b  395918                    CMP dword ptr [ECX + 0x18],EBX
0041857e  0f8488010000              JZ LAB_0041870c
00418584  8b16                      MOV EDX,dword ptr [ESI]
00418586  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0041858c  8b80f8060000              MOV EAX,dword ptr [EAX + 0x6f8]
00418592  83f801                    CMP EAX,0x1
00418595  740e                      JZ LAB_004185a5
00418597  83f804                    CMP EAX,0x4
0041859a  7409                      JZ LAB_004185a5
0041859c  83f806                    CMP EAX,0x6
0041859f  0f8599000000              JNZ LAB_0041863e
LAB_004185a5:
004185a5  8b16                      MOV EDX,dword ptr [ESI]
004185a7  89baf8020000              MOV dword ptr [EDX + 0x2f8],EDI
004185ad  8b06                      MOV EAX,dword ptr [ESI]
004185af  c7407028000000            MOV dword ptr [EAX + 0x70],0x28
004185b6  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
004185bd  389a80000000              CMP byte ptr [EDX + 0x80],BL
004185c3  8b06                      MOV EAX,dword ptr [ESI]
004185c5  7505                      JNZ LAB_004185cc
004185c7  db4118                    FILD dword ptr [ECX + 0x18]
004185ca  eb0d                      JMP LAB_004185d9
LAB_004185cc:
004185cc  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
004185cf  f7da                      NEG EDX
004185d1  89542418                  MOV dword ptr [ESP + local_8],EDX
004185d5  db442418                  FILD dword ptr [ESP + local_8]
LAB_004185d9:
004185d9  dd5840                    FSTP double ptr [EAX + 0x40]
004185dc  8b16                      MOV EDX,dword ptr [ESI]
004185de  db411c                    FILD dword ptr [ECX + 0x1c]
004185e1  dd5a48                    FSTP double ptr [EDX + 0x48]
004185e4  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
004185eb  899898000000              MOV dword ptr [EAX + 0x98],EBX
004185f1  8b16                      MOV EDX,dword ptr [ESI]
004185f3  899a98000000              MOV dword ptr [EDX + 0x98],EBX
004185f9  8b84bd94010000            MOV EAX,dword ptr [EBP + EDI*0x4 + 0x194]
00418600  3898cd000000              CMP byte ptr [EAX + 0xcd],BL
00418606  7426                      JZ LAB_0041862e
00418608  8bd0                      MOV EDX,EAX
0041860a  389ace000000              CMP byte ptr [EDX + 0xce],BL
00418610  7514                      JNZ LAB_00418626
00418612  8b4120                    MOV EAX,dword ptr [ECX + 0x20]
00418615  8b16                      MOV EDX,dword ptr [ESI]
00418617  f7d8                      NEG EAX
00418619  89442418                  MOV dword ptr [ESP + local_8],EAX
0041861d  db442418                  FILD dword ptr [ESP + local_8]
00418621  dd5a50                    FSTP double ptr [EDX + 0x50]
00418624  eb18                      JMP LAB_0041863e
LAB_00418626:
00418626  3898cd000000              CMP byte ptr [EAX + 0xcd],BL
0041862c  7510                      JNZ LAB_0041863e
LAB_0041862e:
0041862e  3898ce000000              CMP byte ptr [EAX + 0xce],BL
00418634  7408                      JZ LAB_0041863e
00418636  db4120                    FILD dword ptr [ECX + 0x20]
00418639  8b06                      MOV EAX,dword ptr [ESI]
0041863b  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_0041863e:
0041863e  395918                    CMP dword ptr [ECX + 0x18],EBX
00418641  0f84c5000000              JZ LAB_0041870c
00418647  8b16                      MOV EDX,dword ptr [ESI]
00418649  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0041864f  83b8f806000002            CMP dword ptr [EAX + 0x6f8],0x2
00418656  0f85b0000000              JNZ LAB_0041870c
0041865c  6a06                      PUSH 0x6
0041865e  688b000000                PUSH 0x8b
00418663  e808ebffff                CALL FUN_00417170  ; FUN_00417170
00418668  8b0e                      MOV ECX,dword ptr [ESI]
0041866a  894170                    MOV dword ptr [ECX + 0x70],EAX
0041866d  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00418674  8b0e                      MOV ECX,dword ptr [ESI]
00418676  83c408                    ADD ESP,0x8
00418679  389a80000000              CMP byte ptr [EDX + 0x80],BL
0041867f  7509                      JNZ LAB_0041868a
00418681  8b442410                  MOV EAX,dword ptr [ESP + local_10]
00418685  db4018                    FILD dword ptr [EAX + 0x18]
00418688  eb13                      JMP LAB_0041869d
LAB_0041868a:
0041868a  8b542410                  MOV EDX,dword ptr [ESP + local_10]
0041868e  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
00418691  f7d8                      NEG EAX
00418693  89442418                  MOV dword ptr [ESP + local_8],EAX
00418697  db442418                  FILD dword ptr [ESP + local_8]
0041869b  8bc2                      MOV EAX,EDX
LAB_0041869d:
0041869d  dd5940                    FSTP double ptr [ECX + 0x40]
004186a0  8b16                      MOV EDX,dword ptr [ESI]
004186a2  db401c                    FILD dword ptr [EAX + 0x1c]
004186a5  dd5a48                    FSTP double ptr [EDX + 0x48]
004186a8  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
004186af  899998000000              MOV dword ptr [ECX + 0x98],EBX
004186b5  8b16                      MOV EDX,dword ptr [ESI]
004186b7  899a98000000              MOV dword ptr [EDX + 0x98],EBX
004186bd  8b8cbd94010000            MOV ECX,dword ptr [EBP + EDI*0x4 + 0x194]
004186c4  3899cd000000              CMP byte ptr [ECX + 0xcd],BL
004186ca  741e                      JZ LAB_004186ea
004186cc  8bd1                      MOV EDX,ECX
004186ce  389ace000000              CMP byte ptr [EDX + 0xce],BL
004186d4  7514                      JNZ LAB_004186ea
004186d6  8b4020                    MOV EAX,dword ptr [EAX + 0x20]
004186d9  8b0e                      MOV ECX,dword ptr [ESI]
004186db  f7d8                      NEG EAX
004186dd  89442418                  MOV dword ptr [ESP + local_8],EAX
004186e1  db442418                  FILD dword ptr [ESP + local_8]
004186e5  dd5950                    FSTP double ptr [ECX + 0x50]
004186e8  eb1e                      JMP LAB_00418708
LAB_004186ea:
004186ea  8bc1                      MOV EAX,ECX
004186ec  3898cd000000              CMP byte ptr [EAX + 0xcd],BL
004186f2  7514                      JNZ LAB_00418708
004186f4  3898ce000000              CMP byte ptr [EAX + 0xce],BL
004186fa  740c                      JZ LAB_00418708
004186fc  8b542410                  MOV EDX,dword ptr [ESP + local_10]
00418700  db4220                    FILD dword ptr [EDX + 0x20]
00418703  8b06                      MOV EAX,dword ptr [ESI]
00418705  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00418708:
00418708  8b4c2410                  MOV ECX,dword ptr [ESP + local_10]
LAB_0041870c:
0041870c  833903                    CMP dword ptr [ECX],0x3
0041870f  0f85e4faffff              JNZ LAB_004181f9
00418715  8b0e                      MOV ECX,dword ptr [ESI]
00418717  899998000000              MOV dword ptr [ECX + 0x98],EBX
0041871d  8b94bd94010000            MOV EDX,dword ptr [EBP + EDI*0x4 + 0x194]
00418724  6a06                      PUSH 0x6
00418726  688c000000                PUSH 0x8c
0041872b  899a98000000              MOV dword ptr [EDX + 0x98],EBX
00418731  e83aeaffff                CALL FUN_00417170  ; FUN_00417170
00418736  8b0e                      MOV ECX,dword ptr [ESI]
00418738  6a07                      PUSH 0x7
0041873a  688d000000                PUSH 0x8d
0041873f  894170                    MOV dword ptr [ECX + 0x70],EAX
00418742  e829eaffff                CALL FUN_00417170  ; FUN_00417170
00418747  8b16                      MOV EDX,dword ptr [ESI]
00418749  83e803                    SUB EAX,0x3
0041874c  89442428                  MOV dword ptr [ESP + local_8],EAX
00418750  db442428                  FILD dword ptr [ESP + local_8]
00418754  6a04                      PUSH 0x4
00418756  688e000000                PUSH 0x8e
0041875b  dd5a40                    FSTP double ptr [EDX + 0x40]
0041875e  e80deaffff                CALL FUN_00417170  ; FUN_00417170
00418763  f7d8                      NEG EAX
00418765  89442430                  MOV dword ptr [ESP + local_8],EAX
00418769  db442430                  FILD dword ptr [ESP + local_8]
0041876d  8b06                      MOV EAX,dword ptr [ESI]
0041876f  6a05                      PUSH 0x5
00418771  688f000000                PUSH 0x8f
00418776  dd5848                    FSTP double ptr [EAX + 0x48]
00418779  e8f2e9ffff                CALL FUN_00417170  ; FUN_00417170
0041877e  83c420                    ADD ESP,0x20
00418781  83e802                    SUB EAX,0x2
00418784  89442418                  MOV dword ptr [ESP + local_8],EAX
00418788  db442418                  FILD dword ptr [ESP + local_8]
0041878c  8b0e                      MOV ECX,dword ptr [ESI]
0041878e  d8f1                      FDIV ST0,ST1
00418790  dd5950                    FSTP double ptr [ECX + 0x50]
00418793  e961faffff                JMP LAB_004181f9
LAB_00418798:
00418798  899898000000              MOV dword ptr [EAX + 0x98],EBX
0041879e  e956faffff                JMP LAB_004181f9
