; Function: ddraw_full_configure (FUN_00401300)
; Entry: 0x00401300
; Size: 207 bytes

FUN_00401300:
00401300  53                        PUSH EBX
00401301  8b5c2408                  MOV EBX,dword ptr [ESP + Stack[0x4]]
00401305  56                        PUSH ESI
00401306  8b742410                  MOV ESI,dword ptr [ESP + Stack[0x8]]
0040130a  57                        PUSH EDI
0040130b  8b7c2418                  MOV EDI,dword ptr [ESP + Stack[0xc]]
0040130f  6a02                      PUSH 0x2
00401311  57                        PUSH EDI
00401312  56                        PUSH ESI
00401313  53                        PUSH EBX
00401314  e877fdffff                CALL FUN_00401090  ; FUN_00401090
00401319  83c410                    ADD ESP,0x10
0040131c  85c0                      TEST EAX,EAX
0040131e  7d4c                      JGE LAB_0040136c
00401320  6a01                      PUSH 0x1
00401322  57                        PUSH EDI
00401323  56                        PUSH ESI
00401324  53                        PUSH EBX
00401325  e866fdffff                CALL FUN_00401090  ; FUN_00401090
0040132a  83c410                    ADD ESP,0x10
0040132d  85c0                      TEST EAX,EAX
0040132f  7d2b                      JGE LAB_0040135c
00401331  57                        PUSH EDI
00401332  56                        PUSH ESI
00401333  53                        PUSH EBX
00401334  e8d7fdffff                CALL FUN_00401110  ; FUN_00401110
00401339  83c40c                    ADD ESP,0xc
0040133c  85c0                      TEST EAX,EAX
0040133e  7d11                      JGE LAB_00401351
00401340  6890744400                PUSH s_DDFullConfigure:_Couldn't_create_00447490  ; s_DDFullConfigure:_Couldn't_create_00447490, str="DDFullConfigure: Couldn't create fake flipper.\n"
00401345  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0040134b  5f                        POP EDI
0040134c  5e                        POP ESI
0040134d  33c0                      XOR EAX,EAX
0040134f  5b                        POP EBX
00401350  c3                        RET
LAB_00401351:
00401351  6868744400                PUSH s_DDFullConfigure:_Using_fake_flip_00447468  ; s_DDFullConfigure:_Using_fake_flip_00447468, str="DDFullConfigure: Using fake flipper.\n"
00401356  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
LAB_0040135c:
0040135c  6a00                      PUSH 0x0
0040135e  6a00                      PUSH 0x0
00401360  e87bd50300                CALL FUN_0043e8e0  ; FUN_0043e8e0
00401365  83c408                    ADD ESP,0x8
00401368  5f                        POP EDI
00401369  5e                        POP ESI
0040136a  5b                        POP EBX
0040136b  c3                        RET
LAB_0040136c:
0040136c  6a00                      PUSH 0x0
0040136e  6840400000                PUSH 0x4040
00401373  e868d50300                CALL FUN_0043e8e0  ; FUN_0043e8e0
00401378  83c408                    ADD ESP,0x8
0040137b  85c0                      TEST EAX,EAX
0040137d  7d47                      JGE LAB_004013c6
0040137f  8b06                      MOV EAX,dword ptr [ESI]
00401381  8b08                      MOV ECX,dword ptr [EAX]
00401383  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401386  50                        PUSH EAX
00401387  ffd2                      CALL EDX
00401389  6a01                      PUSH 0x1
0040138b  57                        PUSH EDI
0040138c  56                        PUSH ESI
0040138d  53                        PUSH EBX
0040138e  e8fdfcffff                CALL FUN_00401090  ; FUN_00401090
00401393  83c410                    ADD ESP,0x10
00401396  85c0                      TEST EAX,EAX
00401398  7d11                      JGE LAB_004013ab
0040139a  6838744400                PUSH s_DDFullConfigure:_Single_back_buf_00447438  ; s_DDFullConfigure:_Single_back_buf_00447438, str="DDFullConfigure: Single back buffer failed.\n"
0040139f  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
004013a5  5f                        POP EDI
004013a6  5e                        POP ESI
004013a7  33c0                      XOR EAX,EAX
004013a9  5b                        POP EBX
004013aa  c3                        RET
LAB_004013ab:
004013ab  68fc734400                PUSH s_DDFullConfigure:_Using_two_back_b_004473fc  ; s_DDFullConfigure:_Using_two_back_b_004473fc, str="DDFullConfigure: Using two back buffers, art in display.\n"
004013b0  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
004013b6  6a00                      PUSH 0x0
004013b8  6a40                      PUSH 0x40
004013ba  e821d50300                CALL FUN_0043e8e0  ; FUN_0043e8e0
004013bf  83c408                    ADD ESP,0x8
004013c2  5f                        POP EDI
004013c3  5e                        POP ESI
004013c4  5b                        POP EBX
004013c5  c3                        RET
LAB_004013c6:
004013c6  5f                        POP EDI
004013c7  5e                        POP ESI
004013c8  b801000000                MOV EAX,0x1
004013cd  5b                        POP EBX
004013ce  c3                        RET
