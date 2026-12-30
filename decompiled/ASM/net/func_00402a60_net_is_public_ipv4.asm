; Function: net_is_public_ipv4 (FUN_00402a60)
; Entry: 0x00402a60
; Size: 112 bytes

FUN_00402a60:
00402a60  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00402a64  803831                    CMP byte ptr [EAX],0x31
00402a67  7561                      JNZ LAB_00402aca
00402a69  8a4801                    MOV CL,byte ptr [EAX + 0x1]
00402a6c  80f930                    CMP CL,0x30
00402a6f  b22e                      MOV DL,0x2e
00402a71  7508                      JNZ LAB_00402a7b
00402a73  385002                    CMP byte ptr [EAX + 0x2],DL
00402a76  7503                      JNZ LAB_00402a7b
LAB_00402a78:
00402a78  33c0                      XOR EAX,EAX
00402a7a  c3                        RET
LAB_00402a7b:
00402a7b  80f939                    CMP CL,0x39
00402a7e  751d                      JNZ LAB_00402a9d
00402a80  80780232                  CMP byte ptr [EAX + 0x2],0x32
00402a84  7517                      JNZ LAB_00402a9d
00402a86  385003                    CMP byte ptr [EAX + 0x3],DL
00402a89  7512                      JNZ LAB_00402a9d
00402a8b  80780431                  CMP byte ptr [EAX + 0x4],0x31
00402a8f  750c                      JNZ LAB_00402a9d
00402a91  80780536                  CMP byte ptr [EAX + 0x5],0x36
00402a95  7506                      JNZ LAB_00402a9d
00402a97  80780638                  CMP byte ptr [EAX + 0x6],0x38
00402a9b  74db                      JZ LAB_00402a78
LAB_00402a9d:
00402a9d  80f936                    CMP CL,0x36
00402aa0  751d                      JNZ LAB_00402abf
00402aa2  80780239                  CMP byte ptr [EAX + 0x2],0x39
00402aa6  7517                      JNZ LAB_00402abf
00402aa8  385003                    CMP byte ptr [EAX + 0x3],DL
00402aab  7512                      JNZ LAB_00402abf
00402aad  80780432                  CMP byte ptr [EAX + 0x4],0x32
00402ab1  750c                      JNZ LAB_00402abf
00402ab3  80780535                  CMP byte ptr [EAX + 0x5],0x35
00402ab7  7506                      JNZ LAB_00402abf
00402ab9  80780634                  CMP byte ptr [EAX + 0x6],0x34
00402abd  74b9                      JZ LAB_00402a78
LAB_00402abf:
00402abf  80f932                    CMP CL,0x32
00402ac2  7506                      JNZ LAB_00402aca
00402ac4  80780237                  CMP byte ptr [EAX + 0x2],0x37
00402ac8  74ae                      JZ LAB_00402a78
LAB_00402aca:
00402aca  b801000000                MOV EAX,0x1
00402acf  c3                        RET
