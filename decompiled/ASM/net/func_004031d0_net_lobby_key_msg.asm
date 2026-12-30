; Function: net_lobby_key_msg (FUN_004031d0)
; Entry: 0x004031d0
; Size: 145 bytes

FUN_004031d0:
004031d0  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
004031d4  83f820                    CMP EAX,0x20
004031d7  750d                      JNZ LAB_004031e6
004031d9  8b8130010000              MOV EAX,dword ptr [ECX + 0x130]
004031df  c644080420                MOV byte ptr [EAX + ECX*0x1 + 0x4],0x20
004031e4  eb2e                      JMP LAB_00403214
LAB_004031e6:
004031e6  3dbe000000                CMP EAX,0xbe
004031eb  750d                      JNZ LAB_004031fa
004031ed  8b9130010000              MOV EDX,dword ptr [ECX + 0x130]
004031f3  c6440a042e                MOV byte ptr [EDX + ECX*0x1 + 0x4],0x2e
004031f8  eb1a                      JMP LAB_00403214
LAB_004031fa:
004031fa  8d50be                    LEA EDX,[EAX + -0x42]
004031fd  83fa17                    CMP EDX,0x17
00403200  7608                      JBE LAB_0040320a
00403202  8d50d0                    LEA EDX,[EAX + -0x30]
00403205  83fa09                    CMP EDX,0x9
00403208  7729                      JA LAB_00403233
LAB_0040320a:
0040320a  8b9130010000              MOV EDX,dword ptr [ECX + 0x130]
00403210  88440a04                  MOV byte ptr [EDX + ECX*0x1 + 0x4],AL
LAB_00403214:
00403214  b801000000                MOV EAX,0x1
00403219  018134010000              ADD dword ptr [ECX + 0x134],EAX
0040321f  018130010000              ADD dword ptr [ECX + 0x130],EAX
00403225  8b8130010000              MOV EAX,dword ptr [ECX + 0x130]
0040322b  c644080400                MOV byte ptr [EAX + ECX*0x1 + 0x4],0x0
00403230  c20400                    RET 0x4
LAB_00403233:
00403233  83f808                    CMP EAX,0x8
00403236  751b                      JNZ LAB_00403253
00403238  8b8130010000              MOV EAX,dword ptr [ECX + 0x130]
0040323e  85c0                      TEST EAX,EAX
00403240  7e1c                      JLE LAB_0040325e
00403242  83c0ff                    ADD EAX,-0x1
00403245  898130010000              MOV dword ptr [ECX + 0x130],EAX
0040324b  c644080400                MOV byte ptr [EAX + ECX*0x1 + 0x4],0x0
00403250  c20400                    RET 0x4
LAB_00403253:
00403253  83f80d                    CMP EAX,0xd
00403256  7506                      JNZ LAB_0040325e
00403258  c70100000000              MOV dword ptr [ECX],0x0
LAB_0040325e:
0040325e  c20400                    RET 0x4
