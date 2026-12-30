; Function: opoint_spawn (FUN_00406a20)
; Entry: 0x00406a20
; Size: 372 bytes

FUN_00406a20:
00406a20  53                        PUSH EBX
00406a21  55                        PUSH EBP
00406a22  56                        PUSH ESI
00406a23  57                        PUSH EDI
00406a24  8bf1                      MOV ESI,ECX
00406a26  83cfff                    OR EDI,0xffffffff
00406a29  b832000000                MOV EAX,0x32
00406a2e  8bff                      MOV EDI,EDI
LAB_00406a30:
00406a30  807c060400                CMP byte ptr [ESI + EAX*0x1 + 0x4],0x0
00406a35  740c                      JZ LAB_00406a43
00406a37  83c001                    ADD EAX,0x1
00406a3a  3d90010000                CMP EAX,0x190
00406a3f  7cef                      JL LAB_00406a30
00406a41  eb02                      JMP LAB_00406a45
LAB_00406a43:
00406a43  8bf8                      MOV EDI,EAX
LAB_00406a45:
00406a45  83ffff                    CMP EDI,-0x1
00406a48  742a                      JZ LAB_00406a74
00406a4a  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
00406a50  8b8a8023d804              MOV ECX,dword ptr [EDX + 0x4d82380]
00406a56  33c0                      XOR EAX,EAX
00406a58  85c9                      TEST ECX,ECX
00406a5a  7e18                      JLE LAB_00406a74
00406a5c  8b5c2414                  MOV EBX,dword ptr [ESP + Stack[0x4]]
LAB_00406a60:
00406a60  8b2a                      MOV EBP,dword ptr [EDX]
00406a62  399df4060000              CMP dword ptr [EBP + 0x6f4],EBX
00406a68  7414                      JZ LAB_00406a7e
00406a6a  83c001                    ADD EAX,0x1
00406a6d  83c204                    ADD EDX,0x4
00406a70  3bc1                      CMP EAX,ECX
00406a72  7cec                      JL LAB_00406a60
LAB_00406a74:
00406a74  5f                        POP EDI
00406a75  5e                        POP ESI
00406a76  5d                        POP EBP
00406a77  83c8ff                    OR EAX,0xffffffff
00406a7a  5b                        POP EBX
00406a7b  c23800                    RET 0x38
LAB_00406a7e:
00406a7e  83f8ff                    CMP EAX,-0x1
00406a81  74f1                      JZ LAB_00406a74
00406a83  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00406a89  8b9cbe94010000            MOV EBX,dword ptr [ESI + EDI*0x4 + 0x194]
00406a90  8b2c81                    MOV EBP,dword ptr [ECX + EAX*0x4]
00406a93  8bcb                      MOV ECX,EBX
00406a95  e836f7ffff                CALL FUN_004061d0  ; FUN_004061d0
00406a9a  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00406aa0  89ab68030000              MOV dword ptr [EBX + 0x368],EBP
00406aa6  8b8590000000              MOV EAX,dword ptr [EBP + 0x90]
00406aac  dd5b58                    FSTP double ptr [EBX + 0x58]
00406aaf  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00406ab5  8b542418                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00406ab9  dd5b60                    FSTP double ptr [EBX + 0x60]
00406abc  89831c030000              MOV dword ptr [EBX + 0x31c],EAX
00406ac2  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00406ac8  dd5b68                    FSTP double ptr [EBX + 0x68]
00406acb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00406ad2  899154030000              MOV dword ptr [ECX + 0x354],EDX
00406ad8  db442424                  FILD dword ptr [ESP + Stack[0x14]]
00406adc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406ae3  8b4c2424                  MOV ECX,dword ptr [ESP + Stack[0x14]]
00406ae7  894810                    MOV dword ptr [EAX + 0x10],ECX
00406aea  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00406af1  8b442428                  MOV EAX,dword ptr [ESP + Stack[0x18]]
00406af5  894214                    MOV dword ptr [EDX + 0x14],EAX
00406af8  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00406aff  8b54242c                  MOV EDX,dword ptr [ESP + Stack[0x1c]]
00406b03  895118                    MOV dword ptr [ECX + 0x18],EDX
00406b06  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b0d  8b4c2420                  MOV ECX,dword ptr [ESP + Stack[0x10]]
00406b11  898864030000              MOV dword ptr [EAX + 0x364],ECX
00406b17  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b1e  dd5a58                    FSTP double ptr [EDX + 0x58]
00406b21  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b28  db442428                  FILD dword ptr [ESP + Stack[0x18]]
00406b2c  dd5860                    FSTP double ptr [EAX + 0x60]
00406b2f  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b36  db44242c                  FILD dword ptr [ESP + Stack[0x1c]]
00406b3a  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0xc]]
00406b3e  dd5968                    FSTP double ptr [ECX + 0x68]
00406b41  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b48  dd442430                  FLD double ptr [ESP + Stack[0x20]]
00406b4c  894270                    MOV dword ptr [EDX + 0x70],EAX
00406b4f  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b56  dd5940                    FSTP double ptr [ECX + 0x40]
00406b59  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b60  dd442438                  FLD double ptr [ESP + Stack[0x28]]
00406b64  dd5a48                    FSTP double ptr [EDX + 0x48]
00406b67  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b6e  dd442440                  FLD double ptr [ESP + Stack[0x30]]
00406b72  8a542448                  MOV DL,byte ptr [ESP + Stack[0x38]]
00406b76  dd5850                    FSTP double ptr [EAX + 0x50]
00406b79  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00406b80  889180000000              MOV byte ptr [ECX + 0x80],DL
00406b86  c644370401                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x1
00406b8b  8bc7                      MOV EAX,EDI
00406b8d  5f                        POP EDI
00406b8e  5e                        POP ESI
00406b8f  5d                        POP EBP
00406b90  5b                        POP EBX
00406b91  c23800                    RET 0x38
