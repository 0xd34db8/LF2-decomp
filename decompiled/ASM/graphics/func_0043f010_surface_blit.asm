; Function: surface_blit (FUN_0043f010)
; Entry: 0x0043f010
; Size: 753 bytes

FUN_0043f010:
0043f010  81ecb8000000              SUB ESP,0xb8
0043f016  53                        PUSH EBX
0043f017  55                        PUSH EBP
0043f018  56                        PUSH ESI
0043f019  57                        PUSH EDI
0043f01a  33ff                      XOR EDI,EDI
0043f01c  39bc24dc000000            CMP dword ptr [ESP + Stack[0x14]],EDI
0043f023  8bf1                      MOV ESI,ECX
0043f025  89742410                  MOV dword ptr [ESP + local_b8],ESI
0043f029  7420                      JZ LAB_0043f04b
0043f02b  6a64                      PUSH 0x64
0043f02d  8d442468                  LEA EAX,[ESP + 0x68]
0043f031  57                        PUSH EDI
0043f032  50                        PUSH EAX
0043f033  e868600000                CALL memset  ; memset
0043f038  83c40c                    ADD ESP,0xc
0043f03b  c744246464000000          MOV dword ptr [ESP + local_64],0x64
0043f043  c744246802000000          MOV dword ptr [ESP + local_60],0x2
LAB_0043f04b:
0043f04b  397e0c                    CMP dword ptr [ESI + 0xc],EDI
0043f04e  8bac24d8000000            MOV EBP,dword ptr [ESP + Stack[0x10]]
0043f055  740f                      JZ LAB_0043f066
0043f057  8b8424d4000000            MOV EAX,dword ptr [ESP + Stack[0xc]]
0043f05e  3bc7                      CMP EAX,EDI
0043f060  0f8d1d010000              JGE LAB_0043f183
LAB_0043f066:
0043f066  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
0043f069  8b7608                    MOV ESI,dword ptr [ESI + 0x8]
0043f06c  8b8c24d0000000            MOV ECX,dword ptr [ESP + Stack[0x8]]
0043f073  8b9424cc000000            MOV EDX,dword ptr [ESP + Stack[0x4]]
0043f07a  8b1d90d74400              MOV EBX,dword ptr [DAT_0044d790]  ; DAT_0044d790
0043f080  89742420                  MOV dword ptr [ESP + local_a8],ESI
0043f084  03f1                      ADD ESI,ECX
0043f086  894c2414                  MOV dword ptr [ESP + local_b4],ECX
0043f08a  89442428                  MOV dword ptr [ESP + local_a0],EAX
0043f08e  03c2                      ADD EAX,EDX
0043f090  89542418                  MOV dword ptr [ESP + local_b0],EDX
0043f094  8d4c2424                  LEA ECX,[ESP + 0x24]
0043f098  51                        PUSH ECX
0043f099  89442434                  MOV dword ptr [ESP + local_98],EAX
0043f09d  8d542434                  LEA EDX,[ESP + 0x34]
0043f0a1  52                        PUSH EDX
0043f0a2  8d442428                  LEA EAX,[ESP + 0x28]
0043f0a6  50                        PUSH EAX
0043f0a7  8d4c2434                  LEA ECX,[ESP + 0x34]
0043f0ab  51                        PUSH ECX
0043f0ac  8d54242c                  LEA EDX,[ESP + 0x2c]
0043f0b0  52                        PUSH EDX
0043f0b1  8d442440                  LEA EAX,[ESP + 0x40]
0043f0b5  897c2440                  MOV dword ptr [ESP + local_9c],EDI
0043f0b9  897c2430                  MOV dword ptr [ESP + local_ac],EDI
0043f0bd  89742438                  MOV dword ptr [ESP + local_a4],ESI
0043f0c1  8b358cd74400              MOV ESI,dword ptr [DAT_0044d78c]  ; DAT_0044d78c
0043f0c7  50                        PUSH EAX
0043f0c8  8d7c242c                  LEA EDI,[ESP + 0x2c]
0043f0cc  8d4c2430                  LEA ECX,[ESP + 0x30]
0043f0d0  e89bfeffff                CALL FUN_0043ef70  ; FUN_0043ef70
0043f0d5  83c418                    ADD ESP,0x18
0043f0d8  85c0                      TEST EAX,EAX
0043f0da  0f8498000000              JZ LAB_0043f178
0043f0e0  83bc24dc00000000          CMP dword ptr [ESP + Stack[0x14]],0x0
0043f0e8  8b4c2418                  MOV ECX,dword ptr [ESP + local_b0]
0043f0ec  8b542414                  MOV EDX,dword ptr [ESP + local_b4]
0043f0f0  8b442430                  MOV EAX,dword ptr [ESP + local_98]
0043f0f4  894c2434                  MOV dword ptr [ESP + local_94],ECX
0043f0f8  8b4c2424                  MOV ECX,dword ptr [ESP + local_a4]
0043f0fc  89542438                  MOV dword ptr [ESP + local_90],EDX
0043f100  8b54242c                  MOV EDX,dword ptr [ESP + local_9c]
0043f104  8944243c                  MOV dword ptr [ESP + local_8c],EAX
0043f108  8b44241c                  MOV EAX,dword ptr [ESP + local_ac]
0043f10c  894c2440                  MOV dword ptr [ESP + local_88],ECX
0043f110  8b4c2428                  MOV ECX,dword ptr [ESP + local_a0]
0043f114  89542444                  MOV dword ptr [ESP + local_84],EDX
0043f118  8b542420                  MOV EDX,dword ptr [ESP + local_a8]
0043f11c  89442448                  MOV dword ptr [ESP + local_80],EAX
0043f120  8b8424e0000000            MOV EAX,dword ptr [ESP + Stack[0x18]]
0043f127  894c244c                  MOV dword ptr [ESP + local_7c],ECX
0043f12b  8b08                      MOV ECX,dword ptr [EAX]
0043f12d  89542450                  MOV dword ptr [ESP + local_78],EDX
0043f131  7419                      JZ LAB_0043f14c
0043f133  8d542464                  LEA EDX,[ESP + 0x64]
0043f137  52                        PUSH EDX
0043f138  8bd5                      MOV EDX,EBP
0043f13a  f7da                      NEG EDX
0043f13c  1bd2                      SBB EDX,EDX
0043f13e  81e200800000              AND EDX,0x8000
0043f144  81ca00080001              OR EDX,0x1000800
0043f14a  eb14                      JMP LAB_0043f160
LAB_0043f14c:
0043f14c  8bd5                      MOV EDX,EBP
0043f14e  f7da                      NEG EDX
0043f150  1bd2                      SBB EDX,EDX
0043f152  81e200800000              AND EDX,0x8000
0043f158  6a00                      PUSH 0x0
0043f15a  81ca00000001              OR EDX,0x1000000
LAB_0043f160:
0043f160  52                        PUSH EDX
0043f161  8d54244c                  LEA EDX,[ESP + 0x4c]
0043f165  52                        PUSH EDX
0043f166  8b54241c                  MOV EDX,dword ptr [ESP + local_b8]
0043f16a  8b12                      MOV EDX,dword ptr [EDX]
0043f16c  52                        PUSH EDX
0043f16d  8d542444                  LEA EDX,[ESP + 0x44]
0043f171  52                        PUSH EDX
0043f172  50                        PUSH EAX
0043f173  8b4114                    MOV EAX,dword ptr [ECX + 0x14]
0043f176  ffd0                      CALL EAX
LAB_0043f178:
0043f178  8b742410                  MOV ESI,dword ptr [ESP + local_b8]
0043f17c  8b8424d4000000            MOV EAX,dword ptr [ESP + Stack[0xc]]
LAB_0043f183:
0043f183  3b460c                    CMP EAX,dword ptr [ESI + 0xc]
0043f186  0f8d68010000              JGE LAB_0043f2f4
0043f18c  8b4c8610                  MOV ECX,dword ptr [ESI + EAX*0x4 + 0x10]
0043f190  8bbc86b00f0000            MOV EDI,dword ptr [ESI + EAX*0x4 + 0xfb0]
0043f197  8b9486e0070000            MOV EDX,dword ptr [ESI + EAX*0x4 + 0x7e0]
0043f19e  8b848680170000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x1780]
0043f1a5  8b1d90d74400              MOV EBX,dword ptr [DAT_0044d790]  ; DAT_0044d790
0043f1ab  8b358cd74400              MOV ESI,dword ptr [DAT_0044d78c]  ; DAT_0044d78c
0043f1b1  894c2424                  MOV dword ptr [ESP + local_a4],ECX
0043f1b5  03cf                      ADD ECX,EDI
0043f1b7  894c2414                  MOV dword ptr [ESP + local_b4],ECX
0043f1bb  8b8c24d0000000            MOV ECX,dword ptr [ESP + Stack[0x8]]
0043f1c2  89542430                  MOV dword ptr [ESP + local_98],EDX
0043f1c6  03d0                      ADD EDX,EAX
0043f1c8  03c1                      ADD EAX,ECX
0043f1ca  89542418                  MOV dword ptr [ESP + local_b0],EDX
0043f1ce  8b9424cc000000            MOV EDX,dword ptr [ESP + Stack[0x4]]
0043f1d5  8944242c                  MOV dword ptr [ESP + 0x2c],EAX
0043f1d9  894c2428                  MOV dword ptr [ESP + 0x28],ECX
0043f1dd  03fa                      ADD EDI,EDX
0043f1df  8d44242c                  LEA EAX,[ESP + 0x2c]
0043f1e3  50                        PUSH EAX
0043f1e4  89542424                  MOV dword ptr [ESP + 0x24],EDX
0043f1e8  8d4c2420                  LEA ECX,[ESP + 0x20]
0043f1ec  51                        PUSH ECX
0043f1ed  8d542420                  LEA EDX,[ESP + 0x20]
0043f1f1  52                        PUSH EDX
0043f1f2  8d442420                  LEA EAX,[ESP + 0x20]
0043f1f6  50                        PUSH EAX
0043f1f7  8d4c2440                  LEA ECX,[ESP + 0x40]
0043f1fb  51                        PUSH ECX
0043f1fc  8d542438                  LEA EDX,[ESP + 0x38]
0043f200  897c2430                  MOV dword ptr [ESP + 0x30],EDI
0043f204  52                        PUSH EDX
0043f205  8d7c2440                  LEA EDI,[ESP + 0x40]
0043f209  8d4c2438                  LEA ECX,[ESP + 0x38]
0043f20d  e85efdffff                CALL FUN_0043ef70  ; FUN_0043ef70
0043f212  83c418                    ADD ESP,0x18
0043f215  85c0                      TEST EAX,EAX
0043f217  0f84d7000000              JZ LAB_0043f2f4
0043f21d  83bc24dc00000000          CMP dword ptr [ESP + 0xdc],0x0
0043f225  8b442420                  MOV EAX,dword ptr [ESP + 0x20]
0043f229  8b4c2428                  MOV ECX,dword ptr [ESP + 0x28]
0043f22d  8b54241c                  MOV EDX,dword ptr [ESP + 0x1c]
0043f231  8b5c2430                  MOV EBX,dword ptr [ESP + 0x30]
0043f235  89442434                  MOV dword ptr [ESP + 0x34],EAX
0043f239  8b44242c                  MOV EAX,dword ptr [ESP + 0x2c]
0043f23d  894c2438                  MOV dword ptr [ESP + 0x38],ECX
0043f241  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
0043f245  8954243c                  MOV dword ptr [ESP + 0x3c],EDX
0043f249  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
0043f24d  89442440                  MOV dword ptr [ESP + 0x40],EAX
0043f251  8b442424                  MOV EAX,dword ptr [ESP + 0x24]
0043f255  89442454                  MOV dword ptr [ESP + 0x54],EAX
0043f259  895c2458                  MOV dword ptr [ESP + 0x58],EBX
0043f25d  894c245c                  MOV dword ptr [ESP + 0x5c],ECX
0043f261  89542460                  MOV dword ptr [ESP + 0x60],EDX
0043f265  745a                      JZ LAB_0043f2c1
0043f267  8b742410                  MOV ESI,dword ptr [ESP + 0x10]
0043f26b  8b8c24d4000000            MOV ECX,dword ptr [ESP + 0xd4]
0043f272  8b548e10                  MOV EDX,dword ptr [ESI + ECX*0x4 + 0x10]
0043f276  2bc2                      SUB EAX,EDX
0043f278  8bf8                      MOV EDI,EAX
0043f27a  8b848eb00f0000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0xfb0]
0043f281  8d0c12                    LEA ECX,[EDX + EDX*0x1]
0043f284  2b4c2414                  SUB ECX,dword ptr [ESP + 0x14]
0043f288  895c2448                  MOV dword ptr [ESP + 0x48],EBX
0043f28c  03c8                      ADD ECX,EAX
0043f28e  2bc7                      SUB EAX,EDI
0043f290  03c2                      ADD EAX,EDX
0043f292  f7dd                      NEG EBP
0043f294  1bed                      SBB EBP,EBP
0043f296  8d542464                  LEA EDX,[ESP + 0x64]
0043f29a  52                        PUSH EDX
0043f29b  81e500800000              AND EBP,0x8000
0043f2a1  81cd00080001              OR EBP,0x1000800
0043f2a7  8d542448                  LEA EDX,[ESP + 0x48]
0043f2ab  89442450                  MOV dword ptr [ESP + 0x50],EAX
0043f2af  8b44241c                  MOV EAX,dword ptr [ESP + 0x1c]
0043f2b3  55                        PUSH EBP
0043f2b4  52                        PUSH EDX
0043f2b5  8b16                      MOV EDX,dword ptr [ESI]
0043f2b7  894c2450                  MOV dword ptr [ESP + 0x50],ECX
0043f2bb  8944245c                  MOV dword ptr [ESP + 0x5c],EAX
0043f2bf  eb1e                      JMP LAB_0043f2df
LAB_0043f2c1:
0043f2c1  f7dd                      NEG EBP
0043f2c3  1bed                      SBB EBP,EBP
0043f2c5  81e500800000              AND EBP,0x8000
0043f2cb  6a00                      PUSH 0x0
0043f2cd  81cd00000001              OR EBP,0x1000000
0043f2d3  8d542458                  LEA EDX,[ESP + 0x58]
0043f2d7  55                        PUSH EBP
0043f2d8  52                        PUSH EDX
0043f2d9  8b54241c                  MOV EDX,dword ptr [ESP + 0x1c]
0043f2dd  8b12                      MOV EDX,dword ptr [EDX]
LAB_0043f2df:
0043f2df  8b8424ec000000            MOV EAX,dword ptr [ESP + 0xec]
0043f2e6  8b08                      MOV ECX,dword ptr [EAX]
0043f2e8  52                        PUSH EDX
0043f2e9  8d542444                  LEA EDX,[ESP + 0x44]
0043f2ed  52                        PUSH EDX
0043f2ee  50                        PUSH EAX
0043f2ef  8b4114                    MOV EAX,dword ptr [ECX + 0x14]
0043f2f2  ffd0                      CALL EAX
LAB_0043f2f4:
0043f2f4  5f                        POP EDI
0043f2f5  5e                        POP ESI
0043f2f6  5d                        POP EBP
0043f2f7  5b                        POP EBX
0043f2f8  81c4b8000000              ADD ESP,0xb8
0043f2fe  c21800                    RET 0x18
