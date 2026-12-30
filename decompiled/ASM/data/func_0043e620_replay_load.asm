; Function: replay_load (FUN_0043e620)
; Entry: 0x0043e620
; Size: 558 bytes

FUN_0043e620:
0043e620  6aff                      PUSH -0x1
0043e622  684c624400                PUSH LAB_0044624c
0043e627  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0043e62d  50                        PUSH EAX
0043e62e  81ecb4000000              SUB ESP,0xb4
0043e634  53                        PUSH EBX
0043e635  55                        PUSH EBP
0043e636  56                        PUSH ESI
0043e637  57                        PUSH EDI
0043e638  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043e63d  33c4                      XOR EAX,ESP
0043e63f  50                        PUSH EAX
0043e640  8d8424c8000000            LEA EAX,[ESP + 0xc8]
0043e647  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0043e64d  8b3db0714400              MOV EDI,dword ptr [PTR_calloc_004471b0]  ; PTR_calloc_004471b0
0043e653  68180e6300                PUSH Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]
0043e658  33ed                      XOR EBP,EBP
0043e65a  6a01                      PUSH 0x1
0043e65c  c70530d0440001000000      MOV dword ptr [DAT_0044d030],0x1  ; DAT_0044d030
0043e666  892d740b4500              MOV dword ptr [DAT_00450b74],EBP  ; DAT_00450b74
0043e66c  ffd7                      CALL EDI
0043e66e  83c408                    ADD ESP,0x8
0043e671  6a01                      PUSH 0x1
0043e673  6a40                      PUSH 0x40
0043e675  8bd8                      MOV EBX,EAX
0043e677  8b8424e0000000            MOV EAX,dword ptr [ESP + Stack[0x4]]
0043e67e  6a20                      PUSH 0x20
0043e680  50                        PUSH EAX
0043e681  8d4c2434                  LEA ECX,[ESP + 0x34]
0043e685  895c2430                  MOV dword ptr [ESP + local_b4],EBX
0043e689  ff15c8704400              CALL dword ptr [PTR_basic_ifstream<>_004470c8]  ; PTR_basic_ifstream<char,std::char_traits<char>_>_004470c8
0043e68f  396c2478                  CMP dword ptr [ESP + local_60],EBP
0043e693  89ac24d0000000            MOV dword ptr [ESP + local_8],EBP
0043e69a  8d4c2424                  LEA ECX,[ESP + 0x24]
0043e69e  752d                      JNZ LAB_0043e6cd
0043e6a0  ff15d0704400              CALL dword ptr [PTR_close_004470d0]  ; PTR_close_004470d0
0043e6a6  53                        PUSH EBX
0043e6a7  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043e6ad  83c404                    ADD ESP,0x4
0043e6b0  8d4c2424                  LEA ECX,[ESP + 0x24]
0043e6b4  c78424d0000000ffffffff    MOV dword ptr [ESP + local_8],0xffffffff
0043e6bf  ff15d4704400              CALL dword ptr [PTR_`vbase_destructor'_004470d4]  ; PTR_`vbase_destructor'_004470d4
0043e6c5  83c8ff                    OR EAX,0xffffffff
0043e6c8  e96b010000                JMP LAB_0043e838
LAB_0043e6cd:
0043e6cd  6a02                      PUSH 0x2
0043e6cf  55                        PUSH EBP
0043e6d0  ff15c0704400              CALL dword ptr [PTR_seekg_004470c0]  ; PTR_seekg_004470c0
0043e6d6  8d8c24b0000000            LEA ECX,[ESP + 0xb0]
0043e6dd  51                        PUSH ECX
0043e6de  8d4c2428                  LEA ECX,[ESP + 0x28]
0043e6e2  ff15c4704400              CALL dword ptr [PTR_tellg_004470c4]  ; PTR_tellg_004470c4
0043e6e8  8b7008                    MOV ESI,dword ptr [EAX + 0x8]
0043e6eb  0330                      ADD ESI,dword ptr [EAX]
0043e6ed  55                        PUSH EBP
0043e6ee  55                        PUSH EBP
0043e6ef  8d4c242c                  LEA ECX,[ESP + 0x2c]
0043e6f3  ff15c0704400              CALL dword ptr [PTR_seekg_004470c0]  ; PTR_seekg_004470c0
0043e6f9  81fee8030000              CMP ESI,0x3e8
0043e6ff  8d4c2424                  LEA ECX,[ESP + 0x24]
0043e703  7d2c                      JGE LAB_0043e731
0043e705  ff15d0704400              CALL dword ptr [PTR_close_004470d0]  ; PTR_close_004470d0
0043e70b  53                        PUSH EBX
0043e70c  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043e712  83c404                    ADD ESP,0x4
LAB_0043e715:
0043e715  8d4c2424                  LEA ECX,[ESP + 0x24]
0043e719  c78424d0000000ffffffff    MOV dword ptr [ESP + local_c],0xffffffff
0043e724  ff15d4704400              CALL dword ptr [PTR_`vbase_destructor'_004470d4]  ; PTR_`vbase_destructor'_004470d4
0043e72a  33c0                      XOR EAX,EAX
0043e72c  e907010000                JMP LAB_0043e838
LAB_0043e731:
0043e731  6a04                      PUSH 0x4
0043e733  8d542418                  LEA EDX,[ESP + 0x18]
0043e737  52                        PUSH EDX
0043e738  ff15cc704400              CALL dword ptr [PTR_read_004470cc]  ; PTR_read_004470cc
0043e73e  8b442414                  MOV EAX,dword ptr [ESP + local_c8]
0043e742  50                        PUSH EAX
0043e743  6a01                      PUSH 0x1
0043e745  ffd7                      CALL EDI
0043e747  8b4c241c                  MOV ECX,dword ptr [ESP + local_c8]
0043e74b  83c408                    ADD ESP,0x8
0043e74e  51                        PUSH ECX
0043e74f  8be8                      MOV EBP,EAX
0043e751  55                        PUSH EBP
0043e752  8d4c242c                  LEA ECX,[ESP + 0x2c]
0043e756  ff15cc704400              CALL dword ptr [PTR_read_004470cc]  ; PTR_read_004470cc
0043e75c  8d4c2424                  LEA ECX,[ESP + 0x24]
0043e760  ff15d0704400              CALL dword ptr [PTR_close_004470d0]  ; PTR_close_004470d0
0043e766  b8a0d74400                MOV EAX,DAT_0044d7a0  ; DAT_0044d7a0
0043e76b  33ff                      XOR EDI,EDI
0043e76d  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044d7a1
LAB_0043e770:
0043e770  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044d7a0, DAT_0044d7a1
0043e772  83c001                    ADD EAX,0x1
0043e775  84c9                      TEST CL,CL
0043e777  75f7                      JNZ LAB_0043e770
0043e779  2bc2                      SUB EAX,EDX
0043e77b  7456                      JZ LAB_0043e7d3
0043e77d  baa0d74400                MOV EDX,DAT_0044d7a0  ; DAT_0044d7a0
0043e782  2bd5                      SUB EDX,EBP
0043e784  8bcd                      MOV ECX,EBP
0043e786  8954241c                  MOV dword ptr [ESP + local_c0],EDX
0043e78a  eb08                      JMP LAB_0043e794
LAB_0043e790:
0043e790  8b54241c                  MOV EDX,dword ptr [ESP + local_c0]
LAB_0043e794:
0043e794  3b7c2414                  CMP EDI,dword ptr [ESP + local_c8]
0043e798  7339                      JNC LAB_0043e7d3
0043e79a  8a01                      MOV AL,byte ptr [ECX]
0043e79c  8a140a                    MOV DL,byte ptr [EDX + ECX*0x1]
0043e79f  0fbed8                    MOVSX EBX,AL
0043e7a2  2ac2                      SUB AL,DL
0043e7a4  0fbef2                    MOVSX ESI,DL
0043e7a7  0430                      ADD AL,0x30
0043e7a9  2bde                      SUB EBX,ESI
0043e7ab  8801                      MOV byte ptr [ECX],AL
0043e7ad  b8a0d74400                MOV EAX,DAT_0044d7a0  ; DAT_0044d7a0
0043e7b2  83c330                    ADD EBX,0x30
0043e7b5  83c701                    ADD EDI,0x1
0043e7b8  83c101                    ADD ECX,0x1
0043e7bb  8d7001                    LEA ESI,[EAX + 0x1]  ; DAT_0044d7a1
0043e7be  8bff                      MOV EDI,EDI
LAB_0043e7c0:
0043e7c0  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044d7a0, DAT_0044d7a1
0043e7c2  83c001                    ADD EAX,0x1
0043e7c5  84d2                      TEST DL,DL
0043e7c7  75f7                      JNZ LAB_0043e7c0
0043e7c9  8b5c2420                  MOV EBX,dword ptr [ESP + local_bc]
0043e7cd  2bc6                      SUB EAX,ESI
0043e7cf  3bf8                      CMP EDI,EAX
0043e7d1  72bd                      JC LAB_0043e790
LAB_0043e7d3:
0043e7d3  8b542414                  MOV EDX,dword ptr [ESP + local_c8]
0043e7d7  52                        PUSH EDX
0043e7d8  55                        PUSH EBP
0043e7d9  8d442420                  LEA EAX,[ESP + 0x20]
0043e7dd  50                        PUSH EAX
0043e7de  53                        PUSH EBX
0043e7df  c744242800126300          MOV dword ptr [ESP + local_c4],Rsrc_Bitmap_MENU_CLIP3_404.ImageData[59840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[59840]
0043e7e7  e8e40c0000                CALL FUN_0043f4d0  ; FUN_0043f4d0
0043e7ec  817c2418180e6300          CMP dword ptr [ESP + local_c4],Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58840]
0043e7f4  7414                      JZ LAB_0043e80a
LAB_0043e7f6:
0043e7f6  8b357c714400              MOV ESI,dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043e7fc  53                        PUSH EBX
0043e7fd  ffd6                      CALL ESI
0043e7ff  55                        PUSH EBP
0043e800  ffd6                      CALL ESI
0043e802  83c408                    ADD ESP,0x8
0043e805  e90bffffff                JMP LAB_0043e715
LAB_0043e80a:
0043e80a  85c0                      TEST EAX,EAX
0043e80c  75e8                      JNZ LAB_0043e7f6
0043e80e  55                        PUSH EBP
0043e80f  891dac884500              MOV dword ptr [DAT_004588ac],EBX  ; DAT_004588ac
0043e815  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043e81b  83c404                    ADD ESP,0x4
0043e81e  8d4c2424                  LEA ECX,[ESP + 0x24]
0043e822  c78424d0000000ffffffff    MOV dword ptr [ESP + local_c],0xffffffff
0043e82d  ff15d4704400              CALL dword ptr [PTR_`vbase_destructor'_004470d4]  ; PTR_`vbase_destructor'_004470d4
0043e833  b801000000                MOV EAX,0x1
LAB_0043e838:
0043e838  8b8c24c8000000            MOV ECX,dword ptr [ESP + local_10]
0043e83f  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0043e846  59                        POP ECX
0043e847  5f                        POP EDI
0043e848  5e                        POP ESI
0043e849  5d                        POP EBP
0043e84a  5b                        POP EBX
0043e84b  81c4c0000000              ADD ESP,0xc0
0043e851  c3                        RET
