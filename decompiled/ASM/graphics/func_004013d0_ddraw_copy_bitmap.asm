; Function: ddraw_copy_bitmap (FUN_004013d0)
; Entry: 0x004013d0
; Size: 258 bytes

FUN_004013d0:
004013d0  81ec8c000000              SUB ESP,0x8c
004013d6  53                        PUSH EBX
004013d7  8b9c2498000000            MOV EBX,dword ptr [ESP + Stack[0x8]]
004013de  85db                      TEST EBX,EBX
004013e0  56                        PUSH ESI
004013e1  0f84dd000000              JZ LAB_004014c4
004013e7  8bb42498000000            MOV ESI,dword ptr [ESP + Stack[0x4]]
004013ee  85f6                      TEST ESI,ESI
004013f0  0f84ce000000              JZ LAB_004014c4
004013f6  8b06                      MOV EAX,dword ptr [ESI]
004013f8  8b486c                    MOV ECX,dword ptr [EAX + 0x6c]
004013fb  55                        PUSH EBP
004013fc  57                        PUSH EDI
004013fd  56                        PUSH ESI
004013fe  ffd1                      CALL ECX
00401400  6a00                      PUSH 0x0
00401402  ff1530704400              CALL dword ptr [PTR_CreateCompatibleDC_00447030]  ; PTR_CreateCompatibleDC_00447030
00401408  8bf8                      MOV EDI,EAX
0040140a  53                        PUSH EBX
0040140b  57                        PUSH EDI
0040140c  ff151c704400              CALL dword ptr [PTR_SelectObject_0044701c]  ; PTR_SelectObject_0044701c
00401412  8d542418                  LEA EDX,[ESP + 0x18]
00401416  52                        PUSH EDX
00401417  6a18                      PUSH 0x18
00401419  53                        PUSH EBX
0040141a  ff1520704400              CALL dword ptr [PTR_GetObjectA_00447020]  ; PTR_GetObjectA_00447020
00401420  8b9c24b0000000            MOV EBX,dword ptr [ESP + 0xb0]
00401427  85db                      TEST EBX,EBX
00401429  7504                      JNZ LAB_0040142f
0040142b  8b5c241c                  MOV EBX,dword ptr [ESP + 0x1c]
LAB_0040142f:
0040142f  8bac24b4000000            MOV EBP,dword ptr [ESP + 0xb4]
00401436  85ed                      TEST EBP,EBP
00401438  7504                      JNZ LAB_0040143e
0040143a  8b6c2420                  MOV EBP,dword ptr [ESP + 0x20]
LAB_0040143e:
0040143e  8b06                      MOV EAX,dword ptr [ESI]
00401440  8b5058                    MOV EDX,dword ptr [EAX + 0x58]
00401443  8d4c2430                  LEA ECX,[ESP + 0x30]
00401447  51                        PUSH ECX
00401448  56                        PUSH ESI
00401449  c74424386c000000          MOV dword ptr [ESP + 0x38],0x6c
00401451  c744243c06000000          MOV dword ptr [ESP + 0x3c],0x6
00401459  ffd2                      CALL EDX
0040145b  8b06                      MOV EAX,dword ptr [ESI]
0040145d  8b5044                    MOV EDX,dword ptr [EAX + 0x44]
00401460  8d4c2410                  LEA ECX,[ESP + 0x10]
00401464  51                        PUSH ECX
00401465  56                        PUSH ESI
00401466  ffd2                      CALL EDX
00401468  85c0                      TEST EAX,EAX
0040146a  89442414                  MOV dword ptr [ESP + 0x14],EAX
0040146e  753e                      JNZ LAB_004014ae
00401470  8b8424ac000000            MOV EAX,dword ptr [ESP + 0xac]
00401477  8b8c24a8000000            MOV ECX,dword ptr [ESP + 0xa8]
0040147e  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
00401482  682000cc00                PUSH 0xcc0020
00401487  55                        PUSH EBP
00401488  53                        PUSH EBX
00401489  50                        PUSH EAX
0040148a  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
0040148e  51                        PUSH ECX
0040148f  8b4c2424                  MOV ECX,dword ptr [ESP + 0x24]
00401493  57                        PUSH EDI
00401494  52                        PUSH EDX
00401495  50                        PUSH EAX
00401496  6a00                      PUSH 0x0
00401498  6a00                      PUSH 0x0
0040149a  51                        PUSH ECX
0040149b  ff1524704400              CALL dword ptr [PTR_StretchBlt_00447024]  ; PTR_StretchBlt_00447024
004014a1  8b442410                  MOV EAX,dword ptr [ESP + 0x10]
004014a5  8b16                      MOV EDX,dword ptr [ESI]
004014a7  8b4a68                    MOV ECX,dword ptr [EDX + 0x68]
004014aa  50                        PUSH EAX
004014ab  56                        PUSH ESI
004014ac  ffd1                      CALL ECX
LAB_004014ae:
004014ae  57                        PUSH EDI
004014af  ff1528704400              CALL dword ptr [PTR_DeleteDC_00447028]  ; PTR_DeleteDC_00447028
004014b5  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
004014b9  5f                        POP EDI
004014ba  5d                        POP EBP
004014bb  5e                        POP ESI
004014bc  5b                        POP EBX
004014bd  81c48c000000              ADD ESP,0x8c
004014c3  c3                        RET
LAB_004014c4:
004014c4  5e                        POP ESI
004014c5  b805400080                MOV EAX,0x80004005
004014ca  5b                        POP EBX
004014cb  81c48c000000              ADD ESP,0x8c
004014d1  c3                        RET
