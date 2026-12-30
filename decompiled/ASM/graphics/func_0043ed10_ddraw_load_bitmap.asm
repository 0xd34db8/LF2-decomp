; Function: ddraw_load_bitmap (FUN_0043ed10)
; Entry: 0x0043ed10
; Size: 320 bytes

FUN_0043ed10:
0043ed10  81ec88000000              SUB ESP,0x88
0043ed16  53                        PUSH EBX
0043ed17  8b1d88704400              MOV EBX,dword ptr [PTR_GetModuleHandleA_00447088]  ; PTR_GetModuleHandleA_00447088
0043ed1d  55                        PUSH EBP
0043ed1e  56                        PUSH ESI
0043ed1f  6810200000                PUSH 0x2010
0043ed24  50                        PUSH EAX
0043ed25  51                        PUSH ECX
0043ed26  6a00                      PUSH 0x0
0043ed28  57                        PUSH EDI
0043ed29  6a00                      PUSH 0x0
0043ed2b  ffd3                      CALL EBX
0043ed2d  8b2dc4714400              MOV EBP,dword ptr [PTR_LoadImageA_004471c4]  ; PTR_LoadImageA_004471c4
0043ed33  50                        PUSH EAX
0043ed34  ffd5                      CALL EBP
0043ed36  8bf0                      MOV ESI,EAX
0043ed38  85f6                      TEST ESI,ESI
0043ed3a  7521                      JNZ LAB_0043ed5d
0043ed3c  6800200000                PUSH 0x2000
0043ed41  50                        PUSH EAX
0043ed42  50                        PUSH EAX
0043ed43  50                        PUSH EAX
0043ed44  57                        PUSH EDI
0043ed45  50                        PUSH EAX
0043ed46  ffd3                      CALL EBX
0043ed48  50                        PUSH EAX
0043ed49  ffd5                      CALL EBP
0043ed4b  8bf0                      MOV ESI,EAX
0043ed4d  85f6                      TEST ESI,ESI
0043ed4f  750c                      JNZ LAB_0043ed5d
LAB_0043ed51:
0043ed51  5e                        POP ESI
0043ed52  5d                        POP EBP
0043ed53  33c0                      XOR EAX,EAX
0043ed55  5b                        POP EBX
0043ed56  81c488000000              ADD ESP,0x88
0043ed5c  c3                        RET
LAB_0043ed5d:
0043ed5d  8d54247c                  LEA EDX,[ESP + 0x7c]
0043ed61  52                        PUSH EDX
0043ed62  6a18                      PUSH 0x18
0043ed64  56                        PUSH ESI
0043ed65  ff1520704400              CALL dword ptr [PTR_GetObjectA_00447020]  ; PTR_GetObjectA_00447020
0043ed6b  6a6c                      PUSH 0x6c
0043ed6d  8d442414                  LEA EAX,[ESP + 0x14]
0043ed71  6a00                      PUSH 0x0
0043ed73  50                        PUSH EAX
0043ed74  e827630000                CALL memset  ; memset
0043ed79  8b84248c000000            MOV EAX,dword ptr [ESP + local_14]
0043ed80  8b8c24a8000000            MOV ECX,dword ptr [ESP + Stack[0x8]]
0043ed87  8b9424b0000000            MOV EDX,dword ptr [ESP + Stack[0x10]]
0043ed8e  8902                      MOV dword ptr [EDX],EAX
0043ed90  89442428                  MOV dword ptr [ESP + local_78],EAX
0043ed94  8b842490000000            MOV EAX,dword ptr [ESP + local_10]
0043ed9b  898c2484000000            MOV dword ptr [ESP + local_1c],ECX
0043eda2  8b8c24b4000000            MOV ECX,dword ptr [ESP + Stack[0x14]]
0043eda9  89442424                  MOV dword ptr [ESP + local_7c],EAX
0043edad  8901                      MOV dword ptr [ECX],EAX
0043edaf  8b8424ac000000            MOV EAX,dword ptr [ESP + Stack[0xc]]
0043edb6  83c40c                    ADD ESP,0xc
0043edb9  85c0                      TEST EAX,EAX
0043edbb  c74424106c000000          MOV dword ptr [ESP + local_84],0x6c
0043edc3  c744241407000000          MOV dword ptr [ESP + local_80],0x7
0043edcb  7439                      JZ LAB_0043ee06
0043edcd  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0043edd0  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0043edd3  8954245c                  MOV dword ptr [ESP + local_38],EDX
0043edd7  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
0043edda  894c2460                  MOV dword ptr [ESP + local_34],ECX
0043edde  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
0043ede1  89542464                  MOV dword ptr [ESP + local_30],EDX
0043ede5  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
0043ede8  894c2468                  MOV dword ptr [ESP + local_2c],ECX
0043edec  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
0043edef  8954246c                  MOV dword ptr [ESP + local_28],EDX
0043edf3  8b501c                    MOV EDX,dword ptr [EAX + 0x1c]
0043edf6  c744241407100000          MOV dword ptr [ESP + local_80],0x1007
0043edfe  894c2470                  MOV dword ptr [ESP + local_24],ECX
0043ee02  89542474                  MOV dword ptr [ESP + local_20],EDX
LAB_0043ee06:
0043ee06  8b842498000000            MOV EAX,dword ptr [ESP + Stack[0x4]]
0043ee0d  8b08                      MOV ECX,dword ptr [EAX]
0043ee0f  6a00                      PUSH 0x0
0043ee11  8d542410                  LEA EDX,[ESP + 0x10]
0043ee15  52                        PUSH EDX
0043ee16  8d542418                  LEA EDX,[ESP + 0x18]
0043ee1a  52                        PUSH EDX
0043ee1b  50                        PUSH EAX
0043ee1c  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
0043ee1f  ffd0                      CALL EAX
0043ee21  85c0                      TEST EAX,EAX
0043ee23  0f8528ffffff              JNZ LAB_0043ed51
0043ee29  8b4c240c                  MOV ECX,dword ptr [ESP + 0xc]
0043ee2d  50                        PUSH EAX
0043ee2e  50                        PUSH EAX
0043ee2f  50                        PUSH EAX
0043ee30  50                        PUSH EAX
0043ee31  56                        PUSH ESI
0043ee32  51                        PUSH ECX
0043ee33  e89825fcff                CALL FUN_004013d0  ; FUN_004013d0
0043ee38  83c418                    ADD ESP,0x18
0043ee3b  56                        PUSH ESI
0043ee3c  ff1518704400              CALL dword ptr [PTR_DeleteObject_00447018]  ; PTR_DeleteObject_00447018
0043ee42  8b44240c                  MOV EAX,dword ptr [ESP + 0xc]
0043ee46  5e                        POP ESI
0043ee47  5d                        POP EBP
0043ee48  5b                        POP EBX
0043ee49  81c488000000              ADD ESP,0x88
0043ee4f  c3                        RET
