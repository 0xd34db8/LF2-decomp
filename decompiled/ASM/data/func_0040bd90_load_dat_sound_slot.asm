; Function: load_dat_sound_slot (FUN_0040bd90)
; Entry: 0x0040bd90
; Size: 216 bytes

FUN_0040bd90:
0040bd90  53                        PUSH EBX
0040bd91  8b1d38844500              MOV EBX,dword ptr [DAT_00458438]  ; DAT_00458438
0040bd97  55                        PUSH EBP
0040bd98  8b6c240c                  MOV EBP,dword ptr [ESP + Stack[0x4]]
0040bd9c  56                        PUSH ESI
0040bd9d  33f6                      XOR ESI,ESI
0040bd9f  85db                      TEST EBX,EBX
0040bda1  7e53                      JLE LAB_0040bdf6
0040bda3  57                        PUSH EDI
0040bda4  bf38564500                MOV EDI,DAT_00455638  ; DAT_00455638
0040bda9  8da42400000000            LEA ESP,[ESP]
LAB_0040bdb0:
0040bdb0  8bcf                      MOV ECX,EDI
0040bdb2  8bc5                      MOV EAX,EBP
LAB_0040bdb4:
0040bdb4  8a10                      MOV DL,byte ptr [EAX]
0040bdb6  3a11                      CMP DL,byte ptr [ECX]  ; DAT_00455638, DAT_0045564c, DAT_0045564e
0040bdb8  751a                      JNZ LAB_0040bdd4
0040bdba  84d2                      TEST DL,DL
0040bdbc  7412                      JZ LAB_0040bdd0
0040bdbe  8a5001                    MOV DL,byte ptr [EAX + 0x1]
0040bdc1  3a5101                    CMP DL,byte ptr [ECX + 0x1]  ; DAT_00455639, DAT_0045564d
0040bdc4  750e                      JNZ LAB_0040bdd4
0040bdc6  83c002                    ADD EAX,0x2
0040bdc9  83c102                    ADD ECX,0x2
0040bdcc  84d2                      TEST DL,DL
0040bdce  75e4                      JNZ LAB_0040bdb4
LAB_0040bdd0:
0040bdd0  33c0                      XOR EAX,EAX
0040bdd2  eb05                      JMP LAB_0040bdd9
LAB_0040bdd4:
0040bdd4  1bc0                      SBB EAX,EAX
0040bdd6  83d8ff                    SBB EAX,-0x1
LAB_0040bdd9:
0040bdd9  85c0                      TEST EAX,EAX
0040bddb  740c                      JZ LAB_0040bde9
0040bddd  83c601                    ADD ESI,0x1
0040bde0  83c714                    ADD EDI,0x14
0040bde3  3bf3                      CMP ESI,EBX
0040bde5  7cc9                      JL LAB_0040bdb0
0040bde7  eb0c                      JMP LAB_0040bdf5
LAB_0040bde9:
0040bde9  8b442418                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0040bded  8930                      MOV dword ptr [EAX],ESI
0040bdef  8b1d38844500              MOV EBX,dword ptr [DAT_00458438]  ; DAT_00458438
LAB_0040bdf5:
0040bdf5  5f                        POP EDI
LAB_0040bdf6:
0040bdf6  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0040bdfa  8338ff                    CMP dword ptr [EAX],-0x1
0040bdfd  7566                      JNZ LAB_0040be65
0040bdff  8918                      MOV dword ptr [EAX],EBX
0040be01  833dccee440000            CMP dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
0040be08  742d                      JZ LAB_0040be37
0040be0a  8b0d38844500              MOV ECX,dword ptr [DAT_00458438]  ; DAT_00458438
0040be10  55                        PUSH EBP
0040be11  8d0c8d48294500            LEA ECX,[ECX*0x4 + DAT_00452948]  ; DAT_00452948
0040be18  e8c356ffff                CALL FUN_004014e0  ; FUN_004014e0
0040be1d  8b0d38844500              MOV ECX,dword ptr [DAT_00458438]  ; DAT_00458438
0040be23  8b048d48294500            MOV EAX,dword ptr [ECX*0x4 + DAT_00452948]  ; DAT_00452948
0040be2a  8b10                      MOV EDX,dword ptr [EAX]
0040be2c  68f0d8ffff                PUSH 0xffffd8f0
0040be31  50                        PUSH EAX
0040be32  8b423c                    MOV EAX,dword ptr [EDX + 0x3c]
0040be35  ffd0                      CALL EAX
LAB_0040be37:
0040be37  8b3538844500              MOV ESI,dword ptr [DAT_00458438]  ; DAT_00458438
0040be3d  8d0cb6                    LEA ECX,[ESI + ESI*0x4]
0040be40  8d148d38564500            LEA EDX,[ECX*0x4 + DAT_00455638]  ; DAT_00455638
0040be47  8bc5                      MOV EAX,EBP
0040be49  2bd5                      SUB EDX,EBP
0040be4b  eb03                      JMP LAB_0040be50
LAB_0040be50:
0040be50  8a08                      MOV CL,byte ptr [EAX]
0040be52  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0040be55  83c001                    ADD EAX,0x1
0040be58  84c9                      TEST CL,CL
0040be5a  75f4                      JNZ LAB_0040be50
0040be5c  83c601                    ADD ESI,0x1
0040be5f  893538844500              MOV dword ptr [DAT_00458438],ESI  ; DAT_00458438
LAB_0040be65:
0040be65  5e                        POP ESI
0040be66  5d                        POP EBP
0040be67  5b                        POP EBX
0040be68  c20800                    RET 0x8
