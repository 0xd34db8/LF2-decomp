; Function: broadphase_overlap (FUN_00417200)
; Entry: 0x00417200
; Size: 509 bytes

FUN_00417200:
00417200  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00417204  8b948194010000            MOV EDX,dword ptr [ECX + EAX*0x4 + 0x194]
0041720b  83ec10                    SUB ESP,0x10
0041720e  55                        PUSH EBP
0041720f  56                        PUSH ESI
00417210  8b7270                    MOV ESI,dword ptr [EDX + 0x70]
00417213  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
00417219  69f678010000              IMUL ESI,ESI,0x178
0041721f  83bc16cc08000000          CMP dword ptr [ESI + EDX*0x1 + 0x8cc],0x0
00417227  0f84c6010000              JZ LAB_004173f3
0041722d  8b6c2420                  MOV EBP,dword ptr [ESP + Stack[0x8]]
00417231  8b94a994010000            MOV EDX,dword ptr [ECX + EBP*0x4 + 0x194]
00417238  8b7270                    MOV ESI,dword ptr [EDX + 0x70]
0041723b  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
00417241  83c606                    ADD ESI,0x6
00417244  69f678010000              IMUL ESI,ESI,0x178
0041724a  833c1600                  CMP dword ptr [ESI + EDX*0x1],0x0
0041724e  0f849f010000              JZ LAB_004173f3
00417254  8b948194010000            MOV EDX,dword ptr [ECX + EAX*0x4 + 0x194]
0041725b  83baec00000000            CMP dword ptr [EDX + 0xec],0x0
00417262  0f8f8b010000              JG LAB_004173f3
00417268  8b94a994010000            MOV EDX,dword ptr [ECX + EBP*0x4 + 0x194]
0041726f  80bc02f000000000          CMP byte ptr [EDX + EAX*0x1 + 0xf0],0x0
00417277  0f8f76010000              JG LAB_004173f3
0041727d  8b848194010000            MOV EAX,dword ptr [ECX + EAX*0x4 + 0x194]
00417284  8b507c                    MOV EDX,dword ptr [EAX + 0x7c]
00417287  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041728d  69d278010000              IMUL EDX,EDX,0x178
00417293  8bb4a994010000            MOV ESI,dword ptr [ECX + EBP*0x4 + 0x194]
0041729a  03c2                      ADD EAX,EDX
0041729c  8b90e0080000              MOV EDX,dword ptr [EAX + 0x8e0]
004172a2  89542420                  MOV dword ptr [ESP + Stack[0x8]],EDX
004172a6  8b90e4080000              MOV EDX,dword ptr [EAX + 0x8e4]
004172ac  8954240c                  MOV dword ptr [ESP + local_c],EDX
004172b0  8b567c                    MOV EDX,dword ptr [ESI + 0x7c]
004172b3  69d278010000              IMUL EDX,EDX,0x178
004172b9  53                        PUSH EBX
004172ba  57                        PUSH EDI
004172bb  8bb8dc080000              MOV EDI,dword ptr [EAX + 0x8dc]
004172c1  8b80e8080000              MOV EAX,dword ptr [EAX + 0x8e8]
004172c7  8944241c                  MOV dword ptr [ESP + local_4],EAX
004172cb  8b8668030000              MOV EAX,dword ptr [ESI + 0x368]
004172d1  8b9c02ec080000            MOV EBX,dword ptr [EDX + EAX*0x1 + 0x8ec]
004172d8  03d0                      ADD EDX,EAX
004172da  80be8000000000            CMP byte ptr [ESI + 0x80],0x0
004172e1  8b82f0080000              MOV EAX,dword ptr [EDX + 0x8f0]
004172e7  89442410                  MOV dword ptr [ESP + local_10],EAX
004172eb  8b82f4080000              MOV EAX,dword ptr [EDX + 0x8f4]
004172f1  8b92f8080000              MOV EDX,dword ptr [EDX + 0x8f8]
004172f7  89442418                  MOV dword ptr [ESP + local_8],EAX
004172fb  752f                      JNZ LAB_0041732c
004172fd  8bee                      MOV EBP,ESI
004172ff  8b457c                    MOV EAX,dword ptr [EBP + 0x7c]
00417302  8bb568030000              MOV ESI,dword ptr [EBP + 0x368]
00417308  69c078010000              IMUL EAX,EAX,0x178
0041730e  03c6                      ADD EAX,ESI
00417310  8b7510                    MOV ESI,dword ptr [EBP + 0x10]
00417313  2bb0f4070000              SUB ESI,dword ptr [EAX + 0x7f4]
00417319  03de                      ADD EBX,ESI
0041731b  8b7514                    MOV ESI,dword ptr [EBP + 0x14]
0041731e  2bb0f8070000              SUB ESI,dword ptr [EAX + 0x7f8]
00417324  8b6c2410                  MOV EBP,dword ptr [ESP + local_10]
00417328  03ee                      ADD EBP,ESI
0041732a  eb31                      JMP LAB_0041735d
LAB_0041732c:
0041732c  8b467c                    MOV EAX,dword ptr [ESI + 0x7c]
0041732f  8bae68030000              MOV EBP,dword ptr [ESI + 0x368]
00417335  69c078010000              IMUL EAX,EAX,0x178
0041733b  03e8                      ADD EBP,EAX
0041733d  8b85f4070000              MOV EAX,dword ptr [EBP + 0x7f4]
00417343  034610                    ADD EAX,dword ptr [ESI + 0x10]
00417346  2b442418                  SUB EAX,dword ptr [ESP + local_8]
0041734a  2bc3                      SUB EAX,EBX
0041734c  8bd8                      MOV EBX,EAX
0041734e  8b4614                    MOV EAX,dword ptr [ESI + 0x14]
00417351  2b85f8070000              SUB EAX,dword ptr [EBP + 0x7f8]
00417357  8b6c2410                  MOV EBP,dword ptr [ESP + local_10]
0041735b  03e8                      ADD EBP,EAX
LAB_0041735d:
0041735d  8b442424                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00417361  8b848194010000            MOV EAX,dword ptr [ECX + EAX*0x4 + 0x194]
00417368  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0041736f  8b442424                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00417373  8b8c8194010000            MOV ECX,dword ptr [ECX + EAX*0x4 + 0x194]
0041737a  8b417c                    MOV EAX,dword ptr [ECX + 0x7c]
0041737d  8bb168030000              MOV ESI,dword ptr [ECX + 0x368]
00417383  751e                      JNZ LAB_004173a3
00417385  69c078010000              IMUL EAX,EAX,0x178
0041738b  03c6                      ADD EAX,ESI
0041738d  8b7110                    MOV ESI,dword ptr [ECX + 0x10]
00417390  2bb0f4070000              SUB ESI,dword ptr [EAX + 0x7f4]
00417396  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
00417399  03fe                      ADD EDI,ESI
0041739b  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
004173a1  eb22                      JMP LAB_004173c5
LAB_004173a3:
004173a3  69c078010000              IMUL EAX,EAX,0x178
004173a9  03f0                      ADD ESI,EAX
004173ab  8b86f4070000              MOV EAX,dword ptr [ESI + 0x7f4]
004173b1  034110                    ADD EAX,dword ptr [ECX + 0x10]
004173b4  8b4914                    MOV ECX,dword ptr [ECX + 0x14]
004173b7  2b442414                  SUB EAX,dword ptr [ESP + local_c]
004173bb  2bc7                      SUB EAX,EDI
004173bd  2b8ef8070000              SUB ECX,dword ptr [ESI + 0x7f8]
004173c3  8bf8                      MOV EDI,EAX
LAB_004173c5:
004173c5  014c2428                  ADD dword ptr [ESP + Stack[0x8]],ECX
004173c9  8b44241c                  MOV EAX,dword ptr [ESP + local_4]
004173cd  8b4c2414                  MOV ECX,dword ptr [ESP + local_c]
004173d1  50                        PUSH EAX
004173d2  8b44242c                  MOV EAX,dword ptr [ESP + Stack[0x8]]
004173d6  51                        PUSH ECX
004173d7  8b4c2420                  MOV ECX,dword ptr [ESP + local_8]
004173db  50                        PUSH EAX
004173dc  57                        PUSH EDI
004173dd  52                        PUSH EDX
004173de  51                        PUSH ECX
004173df  55                        PUSH EBP
004173e0  53                        PUSH EBX
004173e1  e8dafdffff                CALL FUN_004171c0  ; FUN_004171c0
004173e6  83c420                    ADD ESP,0x20
004173e9  5f                        POP EDI
004173ea  5b                        POP EBX
004173eb  5e                        POP ESI
004173ec  5d                        POP EBP
004173ed  83c410                    ADD ESP,0x10
004173f0  c20800                    RET 0x8
LAB_004173f3:
004173f3  5e                        POP ESI
004173f4  33c0                      XOR EAX,EAX
004173f6  5d                        POP EBP
004173f7  83c410                    ADD ESP,0x10
004173fa  c20800                    RET 0x8
