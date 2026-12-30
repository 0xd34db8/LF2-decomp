; Function: http_download (FUN_0043c0c0)
; Entry: 0x0043c0c0
; Size: 369 bytes

FUN_0043c0c0:
0043c0c0  81ec10040000              SUB ESP,0x410
0043c0c6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043c0cb  33c4                      XOR EAX,ESP
0043c0cd  8984240c040000            MOV dword ptr [ESP + local_4],EAX
0043c0d4  8b84241c040000            MOV EAX,dword ptr [ESP + Stack[0xc]]
0043c0db  53                        PUSH EBX
0043c0dc  8b9c241c040000            MOV EBX,dword ptr [ESP + Stack[0x8]]
0043c0e3  56                        PUSH ESI
0043c0e4  8bb4241c040000            MOV ESI,dword ptr [ESP + Stack[0x4]]
0043c0eb  57                        PUSH EDI
0043c0ec  6a00                      PUSH 0x0
0043c0ee  6a00                      PUSH 0x0
0043c0f0  6a00                      PUSH 0x0
0043c0f2  6a01                      PUSH 0x1
0043c0f4  68489f4400                PUSH s_Sample_00449f48  ; s_Sample_00449f48, str="Sample"
0043c0f9  89442420                  MOV dword ptr [ESP + local_410],EAX
0043c0fd  ff1524724400              CALL dword ptr [PTR_InternetOpenA_00447224]  ; PTR_InternetOpenA_00447224
0043c103  8bf8                      MOV EDI,EAX
0043c105  85ff                      TEST EDI,EDI
0043c107  0f840a010000              JZ LAB_0043c217
0043c10d  85f6                      TEST ESI,ESI
0043c10f  0f8402010000              JZ LAB_0043c217
0043c115  55                        PUSH EBP
0043c116  8b2d28724400              MOV EBP,dword ptr [PTR_InternetOpenUrlA_00447228]  ; PTR_InternetOpenUrlA_00447228
0043c11c  6a00                      PUSH 0x0
0043c11e  6a00                      PUSH 0x0
0043c120  6a00                      PUSH 0x0
0043c122  6a00                      PUSH 0x0
0043c124  56                        PUSH ESI
0043c125  57                        PUSH EDI
0043c126  ffd5                      CALL EBP
0043c128  8bf0                      MOV ESI,EAX
0043c12a  85f6                      TEST ESI,ESI
0043c12c  7520                      JNZ LAB_0043c14e
0043c12e  85db                      TEST EBX,EBX
0043c130  0f84dd000000              JZ LAB_0043c213
0043c136  ff15a8704400              CALL dword ptr [PTR_GetLastError_004470a8]  ; PTR_GetLastError_004470a8
0043c13c  56                        PUSH ESI
0043c13d  56                        PUSH ESI
0043c13e  56                        PUSH ESI
0043c13f  56                        PUSH ESI
0043c140  53                        PUSH EBX
0043c141  57                        PUSH EDI
0043c142  ffd5                      CALL EBP
0043c144  8bf0                      MOV ESI,EAX
0043c146  85f6                      TEST ESI,ESI
0043c148  0f84c5000000              JZ LAB_0043c213
LAB_0043c14e:
0043c14e  8b4c2410                  MOV ECX,dword ptr [ESP + local_410]
0043c152  6a00                      PUSH 0x0
0043c154  6880000000                PUSH 0x80
0043c159  6a02                      PUSH 0x2
0043c15b  6a00                      PUSH 0x0
0043c15d  6a00                      PUSH 0x0
0043c15f  6800000040                PUSH 0x40000000
0043c164  51                        PUSH ECX
0043c165  ff1594704400              CALL dword ptr [PTR_CreateFileA_00447094]  ; PTR_CreateFileA_00447094
0043c16b  8bf8                      MOV EDI,EAX
0043c16d  33c0                      XOR EAX,EAX
0043c16f  3bf8                      CMP EDI,EAX
0043c171  89442410                  MOV dword ptr [ESP + local_410],EAX
0043c175  7473                      JZ LAB_0043c1ea
0043c177  8b1d2c724400              MOV EBX,dword ptr [PTR_InternetReadFile_0044722c]  ; PTR_InternetReadFile_0044722c
0043c17d  8d542414                  LEA EDX,[ESP + 0x14]
0043c181  52                        PUSH EDX
0043c182  89442418                  MOV dword ptr [ESP + local_40c],EAX
0043c186  6800040000                PUSH 0x400
0043c18b  8d442424                  LEA EAX,[ESP + 0x24]
0043c18f  50                        PUSH EAX
0043c190  56                        PUSH ESI
0043c191  ffd3                      CALL EBX
0043c193  83f801                    CMP EAX,0x1
0043c196  754b                      JNZ LAB_0043c1e3
0043c198  8b2dac704400              MOV EBP,dword ptr [PTR_WriteFile_004470ac]  ; PTR_WriteFile_004470ac
0043c19e  8bff                      MOV EDI,EDI
LAB_0043c1a0:
0043c1a0  8b442414                  MOV EAX,dword ptr [ESP + local_40c]
0043c1a4  85c0                      TEST EAX,EAX
0043c1a6  743b                      JZ LAB_0043c1e3
0043c1a8  6a00                      PUSH 0x0
0043c1aa  8d4c241c                  LEA ECX,[ESP + 0x1c]
0043c1ae  51                        PUSH ECX
0043c1af  50                        PUSH EAX
0043c1b0  8d542428                  LEA EDX,[ESP + 0x28]
0043c1b4  52                        PUSH EDX
0043c1b5  57                        PUSH EDI
0043c1b6  c744242c00000000          MOV dword ptr [ESP + local_408],0x0
0043c1be  ffd5                      CALL EBP
0043c1c0  85c0                      TEST EAX,EAX
0043c1c2  7408                      JZ LAB_0043c1cc
0043c1c4  c744241001000000          MOV dword ptr [ESP + local_410],0x1
LAB_0043c1cc:
0043c1cc  8d442414                  LEA EAX,[ESP + 0x14]
0043c1d0  50                        PUSH EAX
0043c1d1  6800040000                PUSH 0x400
0043c1d6  8d4c2424                  LEA ECX,[ESP + 0x24]
0043c1da  51                        PUSH ECX
0043c1db  56                        PUSH ESI
0043c1dc  ffd3                      CALL EBX
0043c1de  83f801                    CMP EAX,0x1
0043c1e1  74bd                      JZ LAB_0043c1a0
LAB_0043c1e3:
0043c1e3  57                        PUSH EDI
0043c1e4  ff158c704400              CALL dword ptr [PTR_CloseHandle_0044708c]  ; PTR_CloseHandle_0044708c
LAB_0043c1ea:
0043c1ea  56                        PUSH ESI
0043c1eb  ff1520724400              CALL dword ptr [PTR_InternetCloseHandle_00447220]  ; PTR_InternetCloseHandle_00447220
0043c1f1  33c0                      XOR EAX,EAX
0043c1f3  39442410                  CMP dword ptr [ESP + local_410],EAX
0043c1f7  0f95c0                    SETNZ AL
LAB_0043c1fa:
0043c1fa  5d                        POP EBP
0043c1fb  5f                        POP EDI
0043c1fc  5e                        POP ESI
0043c1fd  5b                        POP EBX
0043c1fe  8b8c240c040000            MOV ECX,dword ptr [ESP + local_4]
0043c205  33cc                      XOR ECX,ESP
0043c207  e8a68e0000                CALL __security_check_cookie  ; __security_check_cookie
0043c20c  81c410040000              ADD ESP,0x410
0043c212  c3                        RET
LAB_0043c213:
0043c213  33c0                      XOR EAX,EAX
0043c215  ebe3                      JMP LAB_0043c1fa
LAB_0043c217:
0043c217  8b8c2418040000            MOV ECX,dword ptr [ESP + local_4]
0043c21e  5f                        POP EDI
0043c21f  5e                        POP ESI
0043c220  5b                        POP EBX
0043c221  33cc                      XOR ECX,ESP
0043c223  33c0                      XOR EAX,EAX
0043c225  e8888e0000                CALL __security_check_cookie  ; __security_check_cookie
0043c22a  81c410040000              ADD ESP,0x410
0043c230  c3                        RET
