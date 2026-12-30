; Function: prng_seed (FUN_00422ac0)
; Entry: 0x00422ac0
; Size: 56 bytes

FUN_00422ac0:
00422ac0  56                        PUSH ESI
00422ac1  57                        PUSH EDI
00422ac2  8b3d98714400              MOV EDI,dword ptr [PTR_rand_00447198]  ; PTR_rand_00447198
00422ac8  33f6                      XOR ESI,ESI
00422aca  8d9b00000000              LEA EBX,[EBX]
LAB_00422ad0:
00422ad0  ffd7                      CALL EDI
00422ad2  99                        CDQ
00422ad3  b9ff000000                MOV ECX,0xff
00422ad8  f7f9                      IDIV ECX
00422ada  83c601                    ADD ESI,0x1
00422add  80c201                    ADD DL,0x1
00422ae0  81feb80b0000              CMP ESI,0xbb8
00422ae6  88968fff4400              MOV byte ptr [ESI + 0x44ff8f],DL  ; DAT_0044ff90, DAT_0044ff91
00422aec  7ce2                      JL LAB_00422ad0
00422aee  5f                        POP EDI
00422aef  c605480b450000            MOV byte ptr [DAT_00450b48],0x0  ; DAT_00450b48
00422af6  5e                        POP ESI
00422af7  c3                        RET
