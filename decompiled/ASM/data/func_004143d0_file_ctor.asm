; Function: file_ctor (FUN_004143d0)
; Entry: 0x004143d0
; Size: 99 bytes

FUN_004143d0:
004143d0  b860530200                MOV EAX,0x25360
004143d5  e8b60d0300                CALL __alloca_probe  ; __alloca_probe
004143da  53                        PUSH EBX
004143db  56                        PUSH ESI
004143dc  8bd9                      MOV EBX,ECX
004143de  57                        PUSH EDI
004143df  8db3a4070000              LEA ESI,[EBX + 0x7a4]
004143e5  bf8f010000                MOV EDI,0x18f
004143ea  8d9b00000000              LEA EBX,[EBX]
LAB_004143f0:
004143f0  8bce                      MOV ECX,ESI
004143f2  e8f977ffff                CALL FUN_0040bbf0  ; FUN_0040bbf0
004143f7  81c678010000              ADD ESI,0x178
004143fd  83ef01                    SUB EDI,0x1
00414400  79ee                      JNS LAB_004143f0
00414402  8b842478530200            MOV EAX,dword ptr [ESP + Stack[0xc]]
00414409  8b8c2474530200            MOV ECX,dword ptr [ESP + Stack[0x8]]
00414410  8b942470530200            MOV EDX,dword ptr [ESP + Stack[0x4]]
00414417  6a00                      PUSH 0x0
00414419  50                        PUSH EAX
0041441a  51                        PUSH ECX
0041441b  52                        PUSH EDX
0041441c  8d4c241c                  LEA ECX,[ESP + 0x1c]
00414420  e84babffff                CALL FUN_0040ef70  ; FUN_0040ef70
00414425  5f                        POP EDI
00414426  5e                        POP ESI
00414427  8bc3                      MOV EAX,EBX
00414429  5b                        POP EBX
0041442a  81c460530200              ADD ESP,0x25360
00414430  c20c00                    RET 0xc
