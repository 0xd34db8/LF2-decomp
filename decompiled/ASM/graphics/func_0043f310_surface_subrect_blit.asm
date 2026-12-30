; Function: surface_subrect_blit (FUN_0043f310)
; Entry: 0x0043f310
; Size: 109 bytes

FUN_0043f310:
0043f310  83ec20                    SUB ESP,0x20
0043f313  8b442434                  MOV EAX,dword ptr [ESP + Stack[0x14]]
0043f317  8b542438                  MOV EDX,dword ptr [ESP + Stack[0x18]]
0043f31b  8b09                      MOV ECX,dword ptr [ECX]
0043f31d  56                        PUSH ESI
0043f31e  8b742430                  MOV ESI,dword ptr [ESP + Stack[0xc]]
0043f322  89442414                  MOV dword ptr [ESP + local_10],EAX
0043f326  03c6                      ADD EAX,ESI
0043f328  89542418                  MOV dword ptr [ESP + local_c],EDX
0043f32c  57                        PUSH EDI
0043f32d  8b7c2430                  MOV EDI,dword ptr [ESP + Stack[0x8]]
0043f331  89442420                  MOV dword ptr [ESP + local_8],EAX
0043f335  8b442438                  MOV EAX,dword ptr [ESP + Stack[0x10]]
0043f339  03d0                      ADD EDX,EAX
0043f33b  89542424                  MOV dword ptr [ESP + local_4],EDX
0043f33f  8b54242c                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0043f343  6a00                      PUSH 0x0
0043f345  8954240c                  MOV dword ptr [ESP + local_20],EDX
0043f349  03d6                      ADD EDX,ESI
0043f34b  6800000001                PUSH 0x1000000
0043f350  8d742410                  LEA ESI,[ESP + 0x10]
0043f354  56                        PUSH ESI
0043f355  51                        PUSH ECX
0043f356  897c241c                  MOV dword ptr [ESP + local_1c],EDI
0043f35a  03f8                      ADD EDI,EAX
0043f35c  8b442454                  MOV EAX,dword ptr [ESP + Stack[0x1c]]
0043f360  89542420                  MOV dword ptr [ESP + local_18],EDX
0043f364  8b10                      MOV EDX,dword ptr [EAX]
0043f366  8b5214                    MOV EDX,dword ptr [EDX + 0x14]
0043f369  8d4c2428                  LEA ECX,[ESP + 0x28]
0043f36d  51                        PUSH ECX
0043f36e  50                        PUSH EAX
0043f36f  897c242c                  MOV dword ptr [ESP + local_14],EDI
0043f373  ffd2                      CALL EDX
0043f375  5f                        POP EDI
0043f376  5e                        POP ESI
0043f377  83c420                    ADD ESP,0x20
0043f37a  c21c00                    RET 0x1c
