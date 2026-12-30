; Function: combo_timer_check (FUN_0040e170)
; Entry: 0x0040e170
; Size: 347 bytes

FUN_0040e170:
0040e170  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
0040e174  85c0                      TEST EAX,EAX
0040e176  7546                      JNZ LAB_0040e1be
0040e178  b005                      MOV AL,0x5
0040e17a  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e180  7434                      JZ LAB_0040e1b6
LAB_0040e182:
0040e182  3881bf000000              CMP byte ptr [ECX + 0xbf],AL
LAB_0040e188:
0040e188  742c                      JZ LAB_0040e1b6
0040e18a  3881c0000000              CMP byte ptr [ECX + 0xc0],AL
LAB_0040e190:
0040e190  7424                      JZ LAB_0040e1b6
0040e192  3881c3000000              CMP byte ptr [ECX + 0xc3],AL
LAB_0040e198:
0040e198  741c                      JZ LAB_0040e1b6
0040e19a  3881c4000000              CMP byte ptr [ECX + 0xc4],AL
LAB_0040e1a0:
0040e1a0  7414                      JZ LAB_0040e1b6
0040e1a2  3881c5000000              CMP byte ptr [ECX + 0xc5],AL
LAB_0040e1a8:
0040e1a8  740c                      JZ LAB_0040e1b6
0040e1aa  3881c2000000              CMP byte ptr [ECX + 0xc2],AL
LAB_0040e1b0:
0040e1b0  0f8510010000              JNZ LAB_0040e2c6
LAB_0040e1b6:
0040e1b6  b801000000                MOV EAX,0x1
0040e1bb  c20800                    RET 0x8
LAB_0040e1be:
0040e1be  83f801                    CMP EAX,0x1
0040e1c1  0f85ff000000              JNZ LAB_0040e2c6
0040e1c7  8a442404                  MOV AL,byte ptr [ESP + Stack[0x4]]
0040e1cb  3c55                      CMP AL,0x55
0040e1cd  7522                      JNZ LAB_0040e1f1
0040e1cf  b005                      MOV AL,0x5
0040e1d1  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e1d7  74dd                      JZ LAB_0040e1b6
0040e1d9  3881bf000000              CMP byte ptr [ECX + 0xbf],AL
0040e1df  74d5                      JZ LAB_0040e1b6
0040e1e1  3881c0000000              CMP byte ptr [ECX + 0xc0],AL
0040e1e7  74cd                      JZ LAB_0040e1b6
0040e1e9  3881c3000000              CMP byte ptr [ECX + 0xc3],AL
0040e1ef  ebaf                      JMP LAB_0040e1a0
LAB_0040e1f1:
0040e1f1  3c44                      CMP AL,0x44
0040e1f3  752a                      JNZ LAB_0040e21f
0040e1f5  b005                      MOV AL,0x5
0040e1f7  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e1fd  74b7                      JZ LAB_0040e1b6
0040e1ff  3881bf000000              CMP byte ptr [ECX + 0xbf],AL
0040e205  74af                      JZ LAB_0040e1b6
0040e207  3881c0000000              CMP byte ptr [ECX + 0xc0],AL
0040e20d  74a7                      JZ LAB_0040e1b6
0040e20f  3881c3000000              CMP byte ptr [ECX + 0xc3],AL
0040e215  749f                      JZ LAB_0040e1b6
0040e217  3881c4000000              CMP byte ptr [ECX + 0xc4],AL
0040e21d  eb89                      JMP LAB_0040e1a8
LAB_0040e21f:
0040e21f  3c4c                      CMP AL,0x4c
0040e221  751d                      JNZ LAB_0040e240
0040e223  b005                      MOV AL,0x5
0040e225  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e22b  7489                      JZ LAB_0040e1b6
0040e22d  3881bf000000              CMP byte ptr [ECX + 0xbf],AL
0040e233  7481                      JZ LAB_0040e1b6
0040e235  3881c0000000              CMP byte ptr [ECX + 0xc0],AL
0040e23b  e958ffffff                JMP LAB_0040e198
LAB_0040e240:
0040e240  3c52                      CMP AL,0x52
0040e242  7549                      JNZ LAB_0040e28d
0040e244  b005                      MOV AL,0x5
0040e246  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e24c  0f8464ffffff              JZ LAB_0040e1b6
0040e252  3881bf000000              CMP byte ptr [ECX + 0xbf],AL
0040e258  0f8458ffffff              JZ LAB_0040e1b6
0040e25e  3881c0000000              CMP byte ptr [ECX + 0xc0],AL
0040e264  0f844cffffff              JZ LAB_0040e1b6
0040e26a  3881c3000000              CMP byte ptr [ECX + 0xc3],AL
0040e270  0f8440ffffff              JZ LAB_0040e1b6
0040e276  3881c4000000              CMP byte ptr [ECX + 0xc4],AL
0040e27c  0f8434ffffff              JZ LAB_0040e1b6
0040e282  3881c5000000              CMP byte ptr [ECX + 0xc5],AL
0040e288  e923ffffff                JMP LAB_0040e1b0
LAB_0040e28d:
0040e28d  3c64                      CMP AL,0x64
0040e28f  7519                      JNZ LAB_0040e2aa
0040e291  b005                      MOV AL,0x5
0040e293  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e299  0f8417ffffff              JZ LAB_0040e1b6
0040e29f  3881bf000000              CMP byte ptr [ECX + 0xbf],AL
0040e2a5  e9e6feffff                JMP LAB_0040e190
LAB_0040e2aa:
0040e2aa  3c6a                      CMP AL,0x6a
0040e2ac  750d                      JNZ LAB_0040e2bb
0040e2ae  b005                      MOV AL,0x5
0040e2b0  3881be000000              CMP byte ptr [ECX + 0xbe],AL
0040e2b6  e9cdfeffff                JMP LAB_0040e188
LAB_0040e2bb:
0040e2bb  3c61                      CMP AL,0x61
0040e2bd  7507                      JNZ LAB_0040e2c6
0040e2bf  b005                      MOV AL,0x5
0040e2c1  e9bcfeffff                JMP LAB_0040e182
LAB_0040e2c6:
0040e2c6  33c0                      XOR EAX,EAX
0040e2c8  c20800                    RET 0x8
