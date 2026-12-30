; Function: hit_fa_chase (FUN_00406ba0)
; Entry: 0x00406ba0
; Size: 8445 bytes

FUN_00406ba0:
00406ba0  55                        PUSH EBP
00406ba1  8bec                      MOV EBP,ESP
00406ba3  83e4c0                    AND ESP,0xffffffc0
00406ba6  81ec74060000              SUB ESP,0x674
00406bac  d9ee                      FLDZ
00406bae  53                        PUSH EBX
00406baf  56                        PUSH ESI
00406bb0  57                        PUSH EDI
00406bb1  8b7d08                    MOV EDI,dword ptr [EBP + Stack[0x4]]
00406bb4  8bf1                      MOV ESI,ECX
00406bb6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00406bbd  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00406bc0  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00406bc6  69c078010000              IMUL EAX,EAX,0x178
00406bcc  8b8410d4070000            MOV EAX,dword ptr [EAX + EDX*0x1 + 0x7d4]
00406bd3  83f80b                    CMP EAX,0xb
00406bd6  89442418                  MOV dword ptr [ESP + local_6a8],EAX
00406bda  0f8549060000              JNZ LAB_00407229
00406be0  0fbe9180000000            MOVSX EDX,byte ptr [ECX + 0x80]
00406be7  ddd8                      FSTP ST0
00406be9  dd4150                    FLD double ptr [ECX + 0x50]
00406bec  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
00406bef  52                        PUSH EDX
00406bf0  8b5114                    MOV EDX,dword ptr [ECX + 0x14]
00406bf3  83ec18                    SUB ESP,0x18
00406bf6  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406bfa  dd4148                    FLD double ptr [ECX + 0x48]
00406bfd  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406c01  dd4140                    FLD double ptr [ECX + 0x40]
00406c04  dd1c24                    FSTP double ptr [ESP]
00406c07  50                        PUSH EAX
00406c08  8b4110                    MOV EAX,dword ptr [ECX + 0x10]
00406c0b  52                        PUSH EDX
00406c0c  8b9164030000              MOV EDX,dword ptr [ECX + 0x364]
00406c12  50                        PUSH EAX
00406c13  8b8154030000              MOV EAX,dword ptr [ECX + 0x354]
00406c19  52                        PUSH EDX
00406c1a  6a6d                      PUSH 0x6d
00406c1c  50                        PUSH EAX
00406c1d  68d3000000                PUSH 0xd3
00406c22  8bce                      MOV ECX,ESI
00406c24  e8f7fdffff                CALL FUN_00406a20  ; FUN_00406a20
00406c29  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406c30  0fbe8880000000            MOVSX ECX,byte ptr [EAX + 0x80]
00406c37  dd4050                    FLD double ptr [EAX + 0x50]
00406c3a  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
00406c3d  51                        PUSH ECX
00406c3e  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00406c41  83ec18                    SUB ESP,0x18
00406c44  83e964                    SUB ECX,0x64
00406c47  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406c4b  dd4048                    FLD double ptr [EAX + 0x48]
00406c4e  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406c52  dd4040                    FLD double ptr [EAX + 0x40]
00406c55  dd1c24                    FSTP double ptr [ESP]
00406c58  52                        PUSH EDX
00406c59  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00406c5c  51                        PUSH ECX
00406c5d  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
00406c63  52                        PUSH EDX
00406c64  8b9054030000              MOV EDX,dword ptr [EAX + 0x354]
00406c6a  51                        PUSH ECX
00406c6b  6a51                      PUSH 0x51
00406c6d  52                        PUSH EDX
00406c6e  68dd000000                PUSH 0xdd
00406c73  8bce                      MOV ECX,ESI
00406c75  e8a6fdffff                CALL FUN_00406a20  ; FUN_00406a20
00406c7a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406c81  dd4050                    FLD double ptr [EAX + 0x50]
00406c84  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406c87  dc25507a4400              FSUB double ptr [DAT_00447a50]  ; DAT_00447a50
00406c8d  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406c90  6a00                      PUSH 0x0
00406c92  83ec18                    SUB ESP,0x18
00406c95  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406c99  83ea03                    SUB EDX,0x3
00406c9c  dd4048                    FLD double ptr [EAX + 0x48]
00406c9f  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406ca3  dd4040                    FLD double ptr [EAX + 0x40]
00406ca6  dd1c24                    FSTP double ptr [ESP]
00406ca9  51                        PUSH ECX
00406caa  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406cad  52                        PUSH EDX
00406cae  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406cb4  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406cba  83c150                    ADD ECX,0x50
00406cbd  51                        PUSH ECX
00406cbe  52                        PUSH EDX
00406cbf  6a64                      PUSH 0x64
00406cc1  50                        PUSH EAX
00406cc2  68d4000000                PUSH 0xd4
00406cc7  8bce                      MOV ECX,ESI
00406cc9  e852fdffff                CALL FUN_00406a20  ; FUN_00406a20
00406cce  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406cd5  dd4050                    FLD double ptr [EAX + 0x50]
00406cd8  6a00                      PUSH 0x0
00406cda  83ec18                    SUB ESP,0x18
00406cdd  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406ce1  dd4048                    FLD double ptr [EAX + 0x48]
00406ce4  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406ce7  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406ceb  dd4040                    FLD double ptr [EAX + 0x40]
00406cee  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406cf1  dd1c24                    FSTP double ptr [ESP]
00406cf4  51                        PUSH ECX
00406cf5  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406cf8  83ea03                    SUB EDX,0x3
00406cfb  52                        PUSH EDX
00406cfc  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406d02  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406d08  83c164                    ADD ECX,0x64
00406d0b  51                        PUSH ECX
00406d0c  52                        PUSH EDX
00406d0d  6a64                      PUSH 0x64
00406d0f  50                        PUSH EAX
00406d10  68d4000000                PUSH 0xd4
00406d15  8bce                      MOV ECX,ESI
00406d17  e804fdffff                CALL FUN_00406a20  ; FUN_00406a20
00406d1c  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406d23  dd4050                    FLD double ptr [EAX + 0x50]
00406d26  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406d29  dc05507a4400              FADD double ptr [DAT_00447a50]  ; DAT_00447a50
00406d2f  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406d32  6a00                      PUSH 0x0
00406d34  83ec18                    SUB ESP,0x18
00406d37  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406d3b  83ea03                    SUB EDX,0x3
00406d3e  dd4048                    FLD double ptr [EAX + 0x48]
00406d41  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406d45  dd4040                    FLD double ptr [EAX + 0x40]
00406d48  dd1c24                    FSTP double ptr [ESP]
00406d4b  51                        PUSH ECX
00406d4c  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406d4f  52                        PUSH EDX
00406d50  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406d56  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406d5c  83c150                    ADD ECX,0x50
00406d5f  51                        PUSH ECX
00406d60  52                        PUSH EDX
00406d61  6a64                      PUSH 0x64
00406d63  50                        PUSH EAX
00406d64  68d4000000                PUSH 0xd4
00406d69  8bce                      MOV ECX,ESI
00406d6b  e8b0fcffff                CALL FUN_00406a20  ; FUN_00406a20
00406d70  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406d77  dd4050                    FLD double ptr [EAX + 0x50]
00406d7a  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406d7d  dc25507a4400              FSUB double ptr [DAT_00447a50]  ; DAT_00447a50
00406d83  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406d86  6a01                      PUSH 0x1
00406d88  83ec18                    SUB ESP,0x18
00406d8b  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406d8f  83ea03                    SUB EDX,0x3
00406d92  dd4048                    FLD double ptr [EAX + 0x48]
00406d95  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406d99  dd4040                    FLD double ptr [EAX + 0x40]
00406d9c  dd1c24                    FSTP double ptr [ESP]
00406d9f  51                        PUSH ECX
00406da0  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406da3  52                        PUSH EDX
00406da4  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406daa  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406db0  83e950                    SUB ECX,0x50
00406db3  51                        PUSH ECX
00406db4  52                        PUSH EDX
00406db5  6a64                      PUSH 0x64
00406db7  50                        PUSH EAX
00406db8  68d4000000                PUSH 0xd4
00406dbd  8bce                      MOV ECX,ESI
00406dbf  e85cfcffff                CALL FUN_00406a20  ; FUN_00406a20
00406dc4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406dcb  dd4050                    FLD double ptr [EAX + 0x50]
00406dce  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406dd1  6a01                      PUSH 0x1
00406dd3  83ec18                    SUB ESP,0x18
00406dd6  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406dda  dd4048                    FLD double ptr [EAX + 0x48]
00406ddd  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406de1  dd4040                    FLD double ptr [EAX + 0x40]
00406de4  dd1c24                    FSTP double ptr [ESP]
00406de7  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406dea  51                        PUSH ECX
00406deb  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406dee  83ea03                    SUB EDX,0x3
00406df1  52                        PUSH EDX
00406df2  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406df8  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406dfe  83e964                    SUB ECX,0x64
00406e01  51                        PUSH ECX
00406e02  52                        PUSH EDX
00406e03  6a64                      PUSH 0x64
00406e05  50                        PUSH EAX
00406e06  68d4000000                PUSH 0xd4
00406e0b  8bce                      MOV ECX,ESI
00406e0d  e80efcffff                CALL FUN_00406a20  ; FUN_00406a20
00406e12  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406e19  dd4050                    FLD double ptr [EAX + 0x50]
00406e1c  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406e1f  dc05507a4400              FADD double ptr [DAT_00447a50]  ; DAT_00447a50
00406e25  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406e28  6a01                      PUSH 0x1
00406e2a  83ec18                    SUB ESP,0x18
00406e2d  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406e31  83ea03                    SUB EDX,0x3
00406e34  dd4048                    FLD double ptr [EAX + 0x48]
00406e37  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406e3b  dd4040                    FLD double ptr [EAX + 0x40]
00406e3e  dd1c24                    FSTP double ptr [ESP]
00406e41  51                        PUSH ECX
00406e42  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406e45  52                        PUSH EDX
00406e46  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406e4c  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406e52  83e950                    SUB ECX,0x50
00406e55  51                        PUSH ECX
00406e56  52                        PUSH EDX
00406e57  6a64                      PUSH 0x64
00406e59  50                        PUSH EAX
00406e5a  68d4000000                PUSH 0xd4
00406e5f  8bce                      MOV ECX,ESI
00406e61  e8bafbffff                CALL FUN_00406a20  ; FUN_00406a20
00406e66  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406e6d  dd4050                    FLD double ptr [EAX + 0x50]
00406e70  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406e73  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406e76  6a01                      PUSH 0x1
00406e78  83ec18                    SUB ESP,0x18
00406e7b  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406e7f  83e905                    SUB ECX,0x5
00406e82  dd4048                    FLD double ptr [EAX + 0x48]
00406e85  83ea01                    SUB EDX,0x1
00406e88  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406e8c  dd4040                    FLD double ptr [EAX + 0x40]
00406e8f  dd1c24                    FSTP double ptr [ESP]
00406e92  51                        PUSH ECX
00406e93  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406e96  52                        PUSH EDX
00406e97  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406e9d  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406ea3  83e91e                    SUB ECX,0x1e
00406ea6  51                        PUSH ECX
00406ea7  52                        PUSH EDX
00406ea8  6a32                      PUSH 0x32
00406eaa  50                        PUSH EAX
00406eab  68d3000000                PUSH 0xd3
00406eb0  8bce                      MOV ECX,ESI
00406eb2  e869fbffff                CALL FUN_00406a20  ; FUN_00406a20
00406eb7  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406ebe  dd4050                    FLD double ptr [EAX + 0x50]
00406ec1  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406ec4  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406ec7  6a01                      PUSH 0x1
00406ec9  83ec18                    SUB ESP,0x18
00406ecc  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406ed0  83e905                    SUB ECX,0x5
00406ed3  dd4048                    FLD double ptr [EAX + 0x48]
00406ed6  83ea01                    SUB EDX,0x1
00406ed9  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406edd  dd4040                    FLD double ptr [EAX + 0x40]
00406ee0  dd1c24                    FSTP double ptr [ESP]
00406ee3  51                        PUSH ECX
00406ee4  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406ee7  52                        PUSH EDX
00406ee8  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406eee  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406ef4  83c11e                    ADD ECX,0x1e
00406ef7  51                        PUSH ECX
00406ef8  52                        PUSH EDX
00406ef9  6a32                      PUSH 0x32
00406efb  50                        PUSH EAX
00406efc  68d3000000                PUSH 0xd3
00406f01  8bce                      MOV ECX,ESI
00406f03  e818fbffff                CALL FUN_00406a20  ; FUN_00406a20
00406f08  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406f0f  dd4050                    FLD double ptr [EAX + 0x50]
00406f12  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406f15  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406f18  6a00                      PUSH 0x0
00406f1a  83ec18                    SUB ESP,0x18
00406f1d  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406f21  83c102                    ADD ECX,0x2
00406f24  dd4048                    FLD double ptr [EAX + 0x48]
00406f27  83ea01                    SUB EDX,0x1
00406f2a  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406f2e  dd4040                    FLD double ptr [EAX + 0x40]
00406f31  dd1c24                    FSTP double ptr [ESP]
00406f34  51                        PUSH ECX
00406f35  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406f38  52                        PUSH EDX
00406f39  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406f3f  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406f45  83e91e                    SUB ECX,0x1e
00406f48  51                        PUSH ECX
00406f49  52                        PUSH EDX
00406f4a  6a32                      PUSH 0x32
00406f4c  50                        PUSH EAX
00406f4d  68d3000000                PUSH 0xd3
00406f52  8bce                      MOV ECX,ESI
00406f54  e8c7faffff                CALL FUN_00406a20  ; FUN_00406a20
00406f59  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406f60  dd4050                    FLD double ptr [EAX + 0x50]
00406f63  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406f66  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406f69  6a00                      PUSH 0x0
00406f6b  83ec18                    SUB ESP,0x18
00406f6e  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406f72  83c102                    ADD ECX,0x2
00406f75  dd4048                    FLD double ptr [EAX + 0x48]
00406f78  83ea01                    SUB EDX,0x1
00406f7b  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406f7f  dd4040                    FLD double ptr [EAX + 0x40]
00406f82  dd1c24                    FSTP double ptr [ESP]
00406f85  51                        PUSH ECX
00406f86  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406f89  52                        PUSH EDX
00406f8a  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406f90  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406f96  83c11e                    ADD ECX,0x1e
00406f99  51                        PUSH ECX
00406f9a  52                        PUSH EDX
00406f9b  6a32                      PUSH 0x32
00406f9d  50                        PUSH EAX
00406f9e  68d3000000                PUSH 0xd3
00406fa3  8bce                      MOV ECX,ESI
00406fa5  e876faffff                CALL FUN_00406a20  ; FUN_00406a20
00406faa  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406fb1  dd4050                    FLD double ptr [EAX + 0x50]
00406fb4  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00406fb7  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00406fba  6a01                      PUSH 0x1
00406fbc  83ec18                    SUB ESP,0x18
00406fbf  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00406fc3  83e909                    SUB ECX,0x9
00406fc6  dd4048                    FLD double ptr [EAX + 0x48]
00406fc9  83ea01                    SUB EDX,0x1
00406fcc  dd5c2408                  FSTP double ptr [ESP + local_6d4]
00406fd0  dd4040                    FLD double ptr [EAX + 0x40]
00406fd3  dd1c24                    FSTP double ptr [ESP]
00406fd6  51                        PUSH ECX
00406fd7  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00406fda  52                        PUSH EDX
00406fdb  51                        PUSH ECX
00406fdc  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
00406fe2  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00406fe8  52                        PUSH EDX
00406fe9  6a32                      PUSH 0x32
00406feb  50                        PUSH EAX
00406fec  68d3000000                PUSH 0xd3
00406ff1  8bce                      MOV ECX,ESI
00406ff3  e828faffff                CALL FUN_00406a20  ; FUN_00406a20
00406ff8  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00406fff  dd4050                    FLD double ptr [EAX + 0x50]
00407002  8b4818                    MOV ECX,dword ptr [EAX + 0x18]
00407005  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
00407008  6a00                      PUSH 0x0
0040700a  83ec18                    SUB ESP,0x18
0040700d  dd5c2410                  FSTP double ptr [ESP + local_6cc]
00407011  83c106                    ADD ECX,0x6
00407014  dd4048                    FLD double ptr [EAX + 0x48]
00407017  83ea01                    SUB EDX,0x1
0040701a  dd5c2408                  FSTP double ptr [ESP + local_6d4]
0040701e  dd4040                    FLD double ptr [EAX + 0x40]
00407021  dd1c24                    FSTP double ptr [ESP]
00407024  51                        PUSH ECX
00407025  8b4810                    MOV ECX,dword ptr [EAX + 0x10]
00407028  52                        PUSH EDX
00407029  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0040702f  8b8054030000              MOV EAX,dword ptr [EAX + 0x354]
00407035  51                        PUSH ECX
00407036  52                        PUSH EDX
00407037  6a32                      PUSH 0x32
00407039  50                        PUSH EAX
0040703a  68d3000000                PUSH 0xd3
0040703f  8bce                      MOV ECX,ESI
00407041  e8daf9ffff                CALL FUN_00406a20  ; FUN_00406a20
00407046  d9ee                      FLDZ
00407048  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
LAB_0040704d:
0040704d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407054  8b82f8020000              MOV EAX,dword ptr [EDX + 0x2f8]
0040705a  85c0                      TEST EAX,EAX
0040705c  c744242810270000          MOV dword ptr [ESP + local_698],0x2710
00407064  c7442420ffffffff          MOV dword ptr [ESP + local_6a0],0xffffffff
0040706c  7c18                      JL LAB_00407086
0040706e  807c300401                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x1
00407073  7511                      JNZ LAB_00407086
00407075  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
0040707c  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
00407082  89442420                  MOV dword ptr [ESP + local_6a0],EAX
LAB_00407086:
00407086  8b442418                  MOV EAX,dword ptr [ESP + local_6a8]
0040708a  83f804                    CMP EAX,0x4
0040708d  0f843c0f0000              JZ LAB_00407fcf
00407093  83f805                    CMP EAX,0x5
00407096  0f84330f0000              JZ LAB_00407fcf
0040709c  83f806                    CMP EAX,0x6
0040709f  0f842a0f0000              JZ LAB_00407fcf
004070a5  83f807                    CMP EAX,0x7
004070a8  0f84210f0000              JZ LAB_00407fcf
004070ae  8b82f8030000              MOV EAX,dword ptr [EDX + 0x3f8]
004070b4  83f8ff                    CMP EAX,-0x1
004070b7  7460                      JZ LAB_00407119
004070b9  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
004070be  7459                      JZ LAB_00407119
004070c0  8b8c8694010000            MOV ECX,dword ptr [ESI + EAX*0x4 + 0x194]
004070c7  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
004070ce  7e49                      JLE LAB_00407119
004070d0  8b848694010000            MOV EAX,dword ptr [ESI + EAX*0x4 + 0x194]
004070d7  8b5870                    MOV EBX,dword ptr [EAX + 0x70]
004070da  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004070e0  69db78010000              IMUL EBX,EBX,0x178
004070e6  83bc03ac0700000e          CMP dword ptr [EBX + EAX*0x1 + 0x7ac],0xe
004070ee  7429                      JZ LAB_00407119
004070f0  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
004070f3  50                        PUSH EAX
004070f4  e8e7c3ffff                CALL FUN_004034e0  ; FUN_004034e0
004070f9  83c404                    ADD ESP,0x4
004070fc  83f802                    CMP EAX,0x2
004070ff  7f18                      JG LAB_00407119
00407101  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
00407107  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
0040710d  740a                      JZ LAB_00407119
0040710f  394c2420                  CMP dword ptr [ESP + local_6a0],ECX
00407113  0f85b60e0000              JNZ LAB_00407fcf
LAB_00407119:
00407119  33c0                      XOR EAX,EAX
0040711b  8d8e94010000              LEA ECX,[ESI + 0x194]
00407121  8944242c                  MOV dword ptr [ESP + local_694],EAX
00407125  894c2424                  MOV dword ptr [ESP + local_69c],ECX
LAB_00407129:
00407129  3bc7                      CMP EAX,EDI
0040712b  0f84b4000000              JZ LAB_004071e5
00407131  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
00407136  0f84a9000000              JZ LAB_004071e5
0040713c  8b542424                  MOV EDX,dword ptr [ESP + local_69c]
00407140  8b1a                      MOV EBX,dword ptr [EDX]
00407142  8b8368030000              MOV EAX,dword ptr [EBX + 0x368]
00407148  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0040714f  0f8590000000              JNZ LAB_004071e5
00407155  8b8364030000              MOV EAX,dword ptr [EBX + 0x364]
0040715b  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407162  3b8264030000              CMP EAX,dword ptr [EDX + 0x364]
00407168  747b                      JZ LAB_004071e5
0040716a  39442420                  CMP dword ptr [ESP + local_6a0],EAX
0040716e  7475                      JZ LAB_004071e5
00407170  8b4c2424                  MOV ECX,dword ptr [ESP + local_69c]
00407174  8b01                      MOV EAX,dword ptr [ECX]
00407176  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00407179  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0040717f  69c978010000              IMUL ECX,ECX,0x178
00407185  83bc01ac0700000e          CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0xe
0040718d  7411                      JZ LAB_004071a0
0040718f  8b4b08                    MOV ECX,dword ptr [EBX + 0x8]
00407192  51                        PUSH ECX
00407193  e848c3ffff                CALL FUN_004034e0  ; FUN_004034e0
00407198  83c404                    ADD ESP,0x4
0040719b  83f802                    CMP EAX,0x2
0040719e  7e09                      JLE LAB_004071a9
LAB_004071a0:
004071a0  83baf8030000ff            CMP dword ptr [EDX + 0x3f8],-0x1
004071a7  753c                      JNZ LAB_004071e5
LAB_004071a9:
004071a9  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
004071b0  7e33                      JLE LAB_004071e5
004071b2  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
004071b5  2b4218                    SUB EAX,dword ptr [EDX + 0x18]
004071b8  50                        PUSH EAX
004071b9  e822c3ffff                CALL FUN_004034e0  ; FUN_004034e0
004071be  8bc8                      MOV ECX,EAX
004071c0  8b4310                    MOV EAX,dword ptr [EBX + 0x10]
004071c3  2b4210                    SUB EAX,dword ptr [EDX + 0x10]
004071c6  50                        PUSH EAX
004071c7  e814c3ffff                CALL FUN_004034e0  ; FUN_004034e0
004071cc  03c8                      ADD ECX,EAX
004071ce  83c408                    ADD ESP,0x8
004071d1  3b4c2428                  CMP ECX,dword ptr [ESP + local_698]
004071d5  7d0e                      JGE LAB_004071e5
004071d7  8b44242c                  MOV EAX,dword ptr [ESP + local_694]
004071db  8982f8030000              MOV dword ptr [EDX + 0x3f8],EAX
004071e1  894c2428                  MOV dword ptr [ESP + local_698],ECX
LAB_004071e5:
004071e5  8b44242c                  MOV EAX,dword ptr [ESP + local_694]
004071e9  8344242404                ADD dword ptr [ESP + local_69c],0x4
004071ee  83c001                    ADD EAX,0x1
004071f1  3d90010000                CMP EAX,0x190
004071f6  8944242c                  MOV dword ptr [ESP + local_694],EAX
004071fa  0f8c29ffffff              JL LAB_00407129
00407200  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407207  83baf8030000ff            CMP dword ptr [EDX + 0x3f8],-0x1
0040720e  0f85bb0d0000              JNZ LAB_00407fcf
00407214  c782fc02000000000000      MOV dword ptr [EDX + 0x2fc],0x0
LAB_0040721e:
0040721e  ddd8                      FSTP ST0
LAB_00407220:
00407220  5f                        POP EDI
00407221  5e                        POP ESI
00407222  5b                        POP EBX
00407223  8be5                      MOV ESP,EBP
00407225  5d                        POP EBP
00407226  c20400                    RET 0x4
LAB_00407229:
00407229  83f808                    CMP EAX,0x8
0040722c  0f855f040000              JNZ LAB_00407691
00407232  8d9e98010000              LEA EBX,[ESI + 0x198]
00407238  ddd8                      FSTP ST0
0040723a  895c2418                  MOV dword ptr [ESP + local_6a8],EBX
0040723e  bbfcffffff                MOV EBX,0xfffffffc
00407243  2bde                      SUB EBX,ESI
00407245  895c2438                  MOV dword ptr [ESP + local_688],EBX
00407249  bbfdffffff                MOV EBX,0xfffffffd
0040724e  2bde                      SUB EBX,ESI
00407250  895c2434                  MOV dword ptr [ESP + local_68c],EBX
00407254  bbfeffffff                MOV EBX,0xfffffffe
00407259  2bde                      SUB EBX,ESI
0040725b  895c242c                  MOV dword ptr [ESP + local_694],EBX
0040725f  83cbff                    OR EBX,0xffffffff
00407262  2bde                      SUB EBX,ESI
00407264  895c2420                  MOV dword ptr [ESP + local_6a0],EBX
00407268  bbfbffffff                MOV EBX,0xfffffffb
0040726d  33d2                      XOR EDX,EDX
0040726f  2bde                      SUB EBX,ESI
00407271  8d4605                    LEA EAX,[ESI + 0x5]
00407274  895c2424                  MOV dword ptr [ESP + local_69c],EBX
LAB_00407278:
00407278  8078ff00                  CMP byte ptr [EAX + -0x1],0x0
0040727c  7448                      JZ LAB_004072c6
0040727e  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407282  8b5bfc                    MOV EBX,dword ptr [EBX + -0x4]
00407285  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
0040728b  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00407292  7532                      JNZ LAB_004072c6
00407294  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407298  8b5bfc                    MOV EBX,dword ptr [EBX + -0x4]
0040729b  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
004072a1  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
004072a7  741d                      JZ LAB_004072c6
004072a9  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004072ad  8b5bfc                    MOV EBX,dword ptr [EBX + -0x4]
004072b0  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
004072b7  7e0d                      JLE LAB_004072c6
004072b9  8b5c2424                  MOV EBX,dword ptr [ESP + local_69c]
004072bd  03d8                      ADD EBX,EAX
004072bf  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
004072c3  83c201                    ADD EDX,0x1
LAB_004072c6:
004072c6  803800                    CMP byte ptr [EAX],0x0
004072c9  7445                      JZ LAB_00407310
004072cb  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004072cf  8b1b                      MOV EBX,dword ptr [EBX]
004072d1  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
004072d7  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
004072de  7530                      JNZ LAB_00407310
004072e0  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004072e4  8b1b                      MOV EBX,dword ptr [EBX]
004072e6  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
004072ec  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
004072f2  741c                      JZ LAB_00407310
004072f4  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004072f8  8b1b                      MOV EBX,dword ptr [EBX]
004072fa  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
00407301  7e0d                      JLE LAB_00407310
00407303  8b5c2438                  MOV EBX,dword ptr [ESP + local_688]
00407307  03d8                      ADD EBX,EAX
00407309  895c9440                  MOV dword ptr [ESP + EDX*0x4 + local_67c],EBX
0040730d  83c201                    ADD EDX,0x1
LAB_00407310:
00407310  80780100                  CMP byte ptr [EAX + 0x1],0x0
00407314  7448                      JZ LAB_0040735e
00407316  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
0040731a  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
0040731d  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00407323  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
0040732a  7532                      JNZ LAB_0040735e
0040732c  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407330  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
00407333  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
00407339  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
0040733f  741d                      JZ LAB_0040735e
00407341  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407345  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
00407348  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
0040734f  7e0d                      JLE LAB_0040735e
00407351  8b5c2434                  MOV EBX,dword ptr [ESP + local_68c]
00407355  03d8                      ADD EBX,EAX
00407357  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
0040735b  83c201                    ADD EDX,0x1
LAB_0040735e:
0040735e  80780200                  CMP byte ptr [EAX + 0x2],0x0
00407362  7448                      JZ LAB_004073ac
00407364  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407368  8b5b08                    MOV EBX,dword ptr [EBX + 0x8]
0040736b  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00407371  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00407378  7532                      JNZ LAB_004073ac
0040737a  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
0040737e  8b5b08                    MOV EBX,dword ptr [EBX + 0x8]
00407381  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
00407387  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
0040738d  741d                      JZ LAB_004073ac
0040738f  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407393  8b5b08                    MOV EBX,dword ptr [EBX + 0x8]
00407396  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
0040739d  7e0d                      JLE LAB_004073ac
0040739f  8b5c242c                  MOV EBX,dword ptr [ESP + local_694]
004073a3  03d8                      ADD EBX,EAX
004073a5  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
004073a9  83c201                    ADD EDX,0x1
LAB_004073ac:
004073ac  80780300                  CMP byte ptr [EAX + 0x3],0x0
004073b0  7448                      JZ LAB_004073fa
004073b2  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004073b6  8b5b0c                    MOV EBX,dword ptr [EBX + 0xc]
004073b9  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
004073bf  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
004073c6  7532                      JNZ LAB_004073fa
004073c8  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004073cc  8b5b0c                    MOV EBX,dword ptr [EBX + 0xc]
004073cf  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
004073d5  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
004073db  741d                      JZ LAB_004073fa
004073dd  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004073e1  8b5b0c                    MOV EBX,dword ptr [EBX + 0xc]
004073e4  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
004073eb  7e0d                      JLE LAB_004073fa
004073ed  8b5c2420                  MOV EBX,dword ptr [ESP + local_6a0]
004073f1  03d8                      ADD EBX,EAX
004073f3  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
004073f7  83c201                    ADD EDX,0x1
LAB_004073fa:
004073fa  8b5c2424                  MOV EBX,dword ptr [ESP + local_69c]
004073fe  8344241814                ADD dword ptr [ESP + local_6a8],0x14
00407403  83c005                    ADD EAX,0x5
00407406  03d8                      ADD EBX,EAX
00407408  81fb90010000              CMP EBX,0x190
0040740e  0f8c64feffff              JL LAB_00407278
00407414  83fa04                    CMP EDX,0x4
00407417  89542418                  MOV dword ptr [ESP + local_6a8],EDX
0040741b  b803000000                MOV EAX,0x3
00407420  7e0b                      JLE LAB_0040742d
00407422  8d42fd                    LEA EAX,[EDX + -0x3]
00407425  99                        CDQ
00407426  2bc2                      SUB EAX,EDX
00407428  d1f8                      SAR EAX,0x1
0040742a  83c003                    ADD EAX,0x3
LAB_0040742d:
0040742d  85c0                      TEST EAX,EAX
0040742f  0f8e4e020000              JLE LAB_00407683
00407435  89442428                  MOV dword ptr [ESP + local_698],EAX
00407439  8da42400000000            LEA ESP,[ESP]
LAB_00407440:
00407440  83cbff                    OR EBX,0xffffffff
00407443  b832000000                MOV EAX,0x32
LAB_00407448:
00407448  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
0040744d  740c                      JZ LAB_0040745b
0040744f  83c001                    ADD EAX,0x1
00407452  3d90010000                CMP EAX,0x190
00407457  7cef                      JL LAB_00407448
00407459  eb02                      JMP LAB_0040745d
LAB_0040745b:
0040745b  8bd8                      MOV EBX,EAX
LAB_0040745d:
0040745d  83fbff                    CMP EBX,-0x1
00407460  0f8412020000              JZ LAB_00407678
00407466  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0040746c  33c0                      XOR EAX,EAX
0040746e  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
00407474  0f8efe010000              JLE LAB_00407678
0040747a  894c2424                  MOV dword ptr [ESP + local_69c],ECX
LAB_0040747e:
0040747e  8b542424                  MOV EDX,dword ptr [ESP + local_69c]
00407482  8b12                      MOV EDX,dword ptr [EDX]
00407484  81baf4060000e1000000      CMP dword ptr [EDX + 0x6f4],0xe1
0040748e  7415                      JZ LAB_004074a5
00407490  8344242404                ADD dword ptr [ESP + local_69c],0x4
00407495  83c001                    ADD EAX,0x1
00407498  3b818023d804              CMP EAX,dword ptr [ECX + 0x4d82380]
0040749e  7cde                      JL LAB_0040747e
004074a0  e9d3010000                JMP LAB_00407678
LAB_004074a5:
004074a5  83f8ff                    CMP EAX,-0x1
004074a8  0f84ca010000              JZ LAB_00407678
004074ae  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
004074b1  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004074b8  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
004074bc  894c243c                  MOV dword ptr [ESP + local_684],ECX
004074c0  e80bedffff                CALL FUN_004061d0  ; FUN_004061d0
004074c5  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
004074cb  8b44243c                  MOV EAX,dword ptr [ESP + local_684]
004074cf  8b4c241c                  MOV ECX,dword ptr [ESP + local_6a4]
004074d3  898868030000              MOV dword ptr [EAX + 0x368],ECX
004074d9  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
004074df  dd5858                    FSTP double ptr [EAX + 0x58]
004074e2  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
004074e8  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
004074ee  dd5860                    FSTP double ptr [EAX + 0x60]
004074f1  6a15                      PUSH 0x15
004074f3  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
004074f9  6a03                      PUSH 0x3
004074fb  dd5868                    FSTP double ptr [EAX + 0x68]
004074fe  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407505  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
0040750b  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407512  898854030000              MOV dword ptr [EAX + 0x354],ECX
00407518  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040751f  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00407522  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407529  894810                    MOV dword ptr [EAX + 0x10],ECX
0040752c  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407533  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
00407536  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040753d  894814                    MOV dword ptr [EAX + 0x14],ECX
00407540  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407547  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
0040754a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407551  894818                    MOV dword ptr [EAX + 0x18],ECX
00407554  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040755b  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
00407561  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407568  898864030000              MOV dword ptr [EAX + 0x364],ECX
0040756e  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407575  dd4258                    FLD double ptr [EDX + 0x58]
00407578  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040757f  dd5858                    FSTP double ptr [EAX + 0x58]
00407582  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407589  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407590  dd4160                    FLD double ptr [ECX + 0x60]
00407593  dd5a60                    FSTP double ptr [EDX + 0x60]
00407596  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040759d  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004075a4  dd4068                    FLD double ptr [EAX + 0x68]
004075a7  dd5968                    FSTP double ptr [ECX + 0x68]
004075aa  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004075b1  c7427000000000            MOV dword ptr [EDX + 0x70],0x0
004075b8  e8b3fb0000                CALL FUN_00417170  ; FUN_00417170
004075bd  83e80b                    SUB EAX,0xb
004075c0  89442424                  MOV dword ptr [ESP + local_6a4],EAX
004075c4  db442424                  FILD dword ptr [ESP + local_6a4]
004075c8  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004075cf  6a18                      PUSH 0x18
004075d1  6a05                      PUSH 0x5
004075d3  dd5840                    FSTP double ptr [EAX + 0x40]
004075d6  e895fb0000                CALL FUN_00417170  ; FUN_00417170
004075db  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004075e2  8944242c                  MOV dword ptr [ESP + local_6a4],EAX
004075e6  db44242c                  FILD dword ptr [ESP + local_6a4]
004075ea  6a18                      PUSH 0x18
004075ec  6a06                      PUSH 0x6
004075ee  dc0d487a4400              FMUL double ptr [DAT_00447a48]  ; DAT_00447a48
004075f4  dc2d407a4400              FSUBR double ptr [DAT_00447a40]  ; DAT_00447a40
004075fa  dd5948                    FSTP double ptr [ECX + 0x48]
004075fd  e86efb0000                CALL FUN_00417170  ; FUN_00417170
00407602  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407609  89442434                  MOV dword ptr [ESP + local_6a4],EAX
0040760d  db442434                  FILD dword ptr [ESP + local_6a4]
00407611  83c418                    ADD ESP,0x18
00407614  dc0d487a4400              FMUL double ptr [DAT_00447a48]  ; DAT_00447a48
0040761a  dc2d407a4400              FSUBR double ptr [DAT_00447a40]  ; DAT_00447a40
00407620  dd5a50                    FSTP double ptr [EDX + 0x50]
00407623  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040762a  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407631  8a9080000000              MOV DL,byte ptr [EAX + 0x80]
00407637  889180000000              MOV byte ptr [ECX + 0x80],DL
0040763d  837c241800                CMP dword ptr [ESP + local_6a8],0x0
00407642  750f                      JNZ LAB_00407653
00407644  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
0040764b  89b8f8030000              MOV dword ptr [EAX + 0x3f8],EDI
00407651  eb20                      JMP LAB_00407673
LAB_00407653:
00407653  8b4c2418                  MOV ECX,dword ptr [ESP + local_6a8]
00407657  51                        PUSH ECX
00407658  6a07                      PUSH 0x7
0040765a  e811fb0000                CALL FUN_00417170  ; FUN_00417170
0040765f  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407666  8b448448                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x48]
0040766a  83c408                    ADD ESP,0x8
0040766d  8982f8030000              MOV dword ptr [EDX + 0x3f8],EAX
LAB_00407673:
00407673  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
LAB_00407678:
00407678  836c242801                SUB dword ptr [ESP + local_698],0x1
0040767d  0f85bdfdffff              JNZ LAB_00407440
LAB_00407683:
00407683  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
00407688  5f                        POP EDI
00407689  5e                        POP ESI
0040768a  5b                        POP EBX
0040768b  8be5                      MOV ESP,EBP
0040768d  5d                        POP EBP
0040768e  c20400                    RET 0x4
LAB_00407691:
00407691  83f80d                    CMP EAX,0xd
00407694  0f8532040000              JNZ LAB_00407acc
0040769a  8d9e98010000              LEA EBX,[ESI + 0x198]
004076a0  ddd8                      FSTP ST0
004076a2  895c2418                  MOV dword ptr [ESP + local_6a8],EBX
004076a6  bbfcffffff                MOV EBX,0xfffffffc
004076ab  2bde                      SUB EBX,ESI
004076ad  895c2438                  MOV dword ptr [ESP + local_688],EBX
004076b1  bbfdffffff                MOV EBX,0xfffffffd
004076b6  2bde                      SUB EBX,ESI
004076b8  895c2434                  MOV dword ptr [ESP + local_68c],EBX
004076bc  bbfeffffff                MOV EBX,0xfffffffe
004076c1  2bde                      SUB EBX,ESI
004076c3  895c242c                  MOV dword ptr [ESP + local_694],EBX
004076c7  83cbff                    OR EBX,0xffffffff
004076ca  2bde                      SUB EBX,ESI
004076cc  895c2420                  MOV dword ptr [ESP + local_6a0],EBX
004076d0  bbfbffffff                MOV EBX,0xfffffffb
004076d5  33d2                      XOR EDX,EDX
004076d7  2bde                      SUB EBX,ESI
004076d9  8d4605                    LEA EAX,[ESI + 0x5]
004076dc  895c2424                  MOV dword ptr [ESP + local_69c],EBX
LAB_004076e0:
004076e0  8078ff00                  CMP byte ptr [EAX + -0x1],0x0
004076e4  7448                      JZ LAB_0040772e
004076e6  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004076ea  8b5bfc                    MOV EBX,dword ptr [EBX + -0x4]
004076ed  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
004076f3  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
004076fa  7532                      JNZ LAB_0040772e
004076fc  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407700  8b5bfc                    MOV EBX,dword ptr [EBX + -0x4]
00407703  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
00407709  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
0040770f  741d                      JZ LAB_0040772e
00407711  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407715  8b5bfc                    MOV EBX,dword ptr [EBX + -0x4]
00407718  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
0040771f  7e0d                      JLE LAB_0040772e
00407721  8b5c2424                  MOV EBX,dword ptr [ESP + local_69c]
00407725  03d8                      ADD EBX,EAX
00407727  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
0040772b  83c201                    ADD EDX,0x1
LAB_0040772e:
0040772e  803800                    CMP byte ptr [EAX],0x0
00407731  7445                      JZ LAB_00407778
00407733  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407737  8b1b                      MOV EBX,dword ptr [EBX]
00407739  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
0040773f  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00407746  7530                      JNZ LAB_00407778
00407748  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
0040774c  8b1b                      MOV EBX,dword ptr [EBX]
0040774e  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
00407754  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
0040775a  741c                      JZ LAB_00407778
0040775c  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407760  8b1b                      MOV EBX,dword ptr [EBX]
00407762  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
00407769  7e0d                      JLE LAB_00407778
0040776b  8b5c2438                  MOV EBX,dword ptr [ESP + local_688]
0040776f  03d8                      ADD EBX,EAX
00407771  895c9440                  MOV dword ptr [ESP + EDX*0x4 + local_67c],EBX
00407775  83c201                    ADD EDX,0x1
LAB_00407778:
00407778  80780100                  CMP byte ptr [EAX + 0x1],0x0
0040777c  7448                      JZ LAB_004077c6
0040777e  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407782  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
00407785  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
0040778b  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
00407792  7532                      JNZ LAB_004077c6
00407794  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407798  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
0040779b  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
004077a1  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
004077a7  741d                      JZ LAB_004077c6
004077a9  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004077ad  8b5b04                    MOV EBX,dword ptr [EBX + 0x4]
004077b0  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
004077b7  7e0d                      JLE LAB_004077c6
004077b9  8b5c2434                  MOV EBX,dword ptr [ESP + local_68c]
004077bd  03d8                      ADD EBX,EAX
004077bf  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
004077c3  83c201                    ADD EDX,0x1
LAB_004077c6:
004077c6  80780200                  CMP byte ptr [EAX + 0x2],0x0
004077ca  7448                      JZ LAB_00407814
004077cc  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004077d0  8b5b08                    MOV EBX,dword ptr [EBX + 0x8]
004077d3  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
004077d9  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
004077e0  7532                      JNZ LAB_00407814
004077e2  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004077e6  8b5b08                    MOV EBX,dword ptr [EBX + 0x8]
004077e9  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
004077ef  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
004077f5  741d                      JZ LAB_00407814
004077f7  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
004077fb  8b5b08                    MOV EBX,dword ptr [EBX + 0x8]
004077fe  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
00407805  7e0d                      JLE LAB_00407814
00407807  8b5c242c                  MOV EBX,dword ptr [ESP + local_694]
0040780b  03d8                      ADD EBX,EAX
0040780d  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
00407811  83c201                    ADD EDX,0x1
LAB_00407814:
00407814  80780300                  CMP byte ptr [EAX + 0x3],0x0
00407818  7448                      JZ LAB_00407862
0040781a  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
0040781e  8b5b0c                    MOV EBX,dword ptr [EBX + 0xc]
00407821  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00407827  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
0040782e  7532                      JNZ LAB_00407862
00407830  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407834  8b5b0c                    MOV EBX,dword ptr [EBX + 0xc]
00407837  8b9b64030000              MOV EBX,dword ptr [EBX + 0x364]
0040783d  3b9964030000              CMP EBX,dword ptr [ECX + 0x364]
00407843  741d                      JZ LAB_00407862
00407845  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00407849  8b5b0c                    MOV EBX,dword ptr [EBX + 0xc]
0040784c  83bbfc02000000            CMP dword ptr [EBX + 0x2fc],0x0
00407853  7e0d                      JLE LAB_00407862
00407855  8b5c2420                  MOV EBX,dword ptr [ESP + local_6a0]
00407859  03d8                      ADD EBX,EAX
0040785b  895c9440                  MOV dword ptr [ESP + EDX*0x4 + 0x40],EBX
0040785f  83c201                    ADD EDX,0x1
LAB_00407862:
00407862  8b5c2424                  MOV EBX,dword ptr [ESP + local_69c]
00407866  8344241814                ADD dword ptr [ESP + local_6a8],0x14
0040786b  83c005                    ADD EAX,0x5
0040786e  03d8                      ADD EBX,EAX
00407870  81fb90010000              CMP EBX,0x190
00407876  0f8c64feffff              JL LAB_004076e0
0040787c  89542420                  MOV dword ptr [ESP + local_6a0],EDX
00407880  83cbff                    OR EBX,0xffffffff
00407883  b832000000                MOV EAX,0x32
LAB_00407888:
00407888  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
0040788d  740c                      JZ LAB_0040789b
0040788f  83c001                    ADD EAX,0x1
00407892  3d90010000                CMP EAX,0x190
00407897  7cef                      JL LAB_00407888
00407899  eb02                      JMP LAB_0040789d
LAB_0040789b:
0040789b  8bd8                      MOV EBX,EAX
LAB_0040789d:
0040789d  83fbff                    CMP EBX,-0x1
004078a0  0f8418020000              JZ LAB_00407abe
004078a6  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
004078ac  8b8a8023d804              MOV ECX,dword ptr [EDX + 0x4d82380]
004078b2  33c0                      XOR EAX,EAX
004078b4  85c9                      TEST ECX,ECX
004078b6  0f8e02020000              JLE LAB_00407abe
004078bc  89542428                  MOV dword ptr [ESP + local_698],EDX
LAB_004078c0:
004078c0  8b12                      MOV EDX,dword ptr [EDX]
004078c2  81baf4060000e4000000      CMP dword ptr [EDX + 0x6f4],0xe4
004078cc  7420                      JZ LAB_004078ee
004078ce  8b542428                  MOV EDX,dword ptr [ESP + local_698]
004078d2  83c001                    ADD EAX,0x1
004078d5  83c204                    ADD EDX,0x4
004078d8  3bc1                      CMP EAX,ECX
004078da  89542428                  MOV dword ptr [ESP + local_698],EDX
004078de  7ce0                      JL LAB_004078c0
004078e0  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
004078e5  5f                        POP EDI
004078e6  5e                        POP ESI
004078e7  5b                        POP EBX
004078e8  8be5                      MOV ESP,EBP
004078ea  5d                        POP EBP
004078eb  c20400                    RET 0x4
LAB_004078ee:
004078ee  83f8ff                    CMP EAX,-0x1
004078f1  0f84c7010000              JZ LAB_00407abe
004078f7  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
004078fd  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
00407900  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407907  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
0040790b  894c2428                  MOV dword ptr [ESP + local_698],ECX
0040790f  e8bce8ffff                CALL FUN_004061d0  ; FUN_004061d0
00407914  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0040791a  8b442428                  MOV EAX,dword ptr [ESP + local_698]
0040791e  8b4c241c                  MOV ECX,dword ptr [ESP + local_6a4]
00407922  898868030000              MOV dword ptr [EAX + 0x368],ECX
00407928  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
0040792e  dd5858                    FSTP double ptr [EAX + 0x58]
00407931  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00407937  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
0040793d  dd5860                    FSTP double ptr [EAX + 0x60]
00407940  6a07                      PUSH 0x7
00407942  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00407948  6a08                      PUSH 0x8
0040794a  dd5868                    FSTP double ptr [EAX + 0x68]
0040794d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407954  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
0040795a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407961  898854030000              MOV dword ptr [EAX + 0x354],ECX
00407967  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040796e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407975  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00407978  894810                    MOV dword ptr [EAX + 0x10],ECX
0040797b  e8f0f70000                CALL FUN_00417170  ; FUN_00417170
00407980  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407987  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
0040798a  8d5408fd                  LEA EDX,[EAX + ECX*0x1 + -0x3]
0040798e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407995  895014                    MOV dword ptr [EAX + 0x14],EDX
00407998  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040799f  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
004079a2  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004079a9  894218                    MOV dword ptr [EDX + 0x18],EAX
004079ac  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004079b3  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
004079b9  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004079c0  898264030000              MOV dword ptr [EDX + 0x364],EAX
004079c6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004079cd  dd4158                    FLD double ptr [ECX + 0x58]
004079d0  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
004079d7  dd5a58                    FSTP double ptr [EDX + 0x58]
004079da  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004079e1  dd4060                    FLD double ptr [EAX + 0x60]
004079e4  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
004079eb  dd5960                    FSTP double ptr [ECX + 0x60]
004079ee  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004079f5  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
004079fc  dd4268                    FLD double ptr [EDX + 0x68]
004079ff  dd5868                    FSTP double ptr [EAX + 0x68]
00407a02  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407a09  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
00407a10  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407a17  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407a1e  dd4240                    FLD double ptr [EDX + 0x40]
00407a21  6a18                      PUSH 0x18
00407a23  dd5840                    FSTP double ptr [EAX + 0x40]
00407a26  6a0b                      PUSH 0xb
00407a28  e843f70000                CALL FUN_00417170  ; FUN_00417170
00407a2d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407a34  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407a3b  8944242c                  MOV dword ptr [ESP + local_6a4],EAX
00407a3f  db44242c                  FILD dword ptr [ESP + local_6a4]
00407a43  83c410                    ADD ESP,0x10
00407a46  837c242000                CMP dword ptr [ESP + local_6a0],0x0
00407a4b  dc0d487a4400              FMUL double ptr [DAT_00447a48]  ; DAT_00447a48
00407a51  dc2d407a4400              FSUBR double ptr [DAT_00447a40]  ; DAT_00447a40
00407a57  dc4150                    FADD double ptr [ECX + 0x50]
00407a5a  dd5a50                    FSTP double ptr [EDX + 0x50]
00407a5d  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00407a64  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407a6b  8a9080000000              MOV DL,byte ptr [EAX + 0x80]
00407a71  889180000000              MOV byte ptr [ECX + 0x80],DL
00407a77  7520                      JNZ LAB_00407a99
00407a79  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407a80  89b8f8030000              MOV dword ptr [EAX + 0x3f8],EDI
00407a86  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
00407a8b  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
00407a90  5f                        POP EDI
00407a91  5e                        POP ESI
00407a92  5b                        POP EBX
00407a93  8be5                      MOV ESP,EBP
00407a95  5d                        POP EBP
00407a96  c20400                    RET 0x4
LAB_00407a99:
00407a99  8b4c2420                  MOV ECX,dword ptr [ESP + local_6a0]
00407a9d  51                        PUSH ECX
00407a9e  6a0c                      PUSH 0xc
00407aa0  e8cbf60000                CALL FUN_00417170  ; FUN_00417170
00407aa5  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407aac  8b448448                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x48]
00407ab0  8982f8030000              MOV dword ptr [EDX + 0x3f8],EAX
00407ab6  83c408                    ADD ESP,0x8
00407ab9  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
LAB_00407abe:
00407abe  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
00407ac3  5f                        POP EDI
00407ac4  5e                        POP ESI
00407ac5  5b                        POP EBX
00407ac6  8be5                      MOV ESP,EBP
00407ac8  5d                        POP EBP
00407ac9  c20400                    RET 0x4
LAB_00407acc:
00407acc  83f805                    CMP EAX,0x5
00407acf  0f8569020000              JNZ LAB_00407d3e
00407ad5  33c0                      XOR EAX,EAX
00407ad7  ddd8                      FSTP ST0
00407ad9  8d8e94010000              LEA ECX,[ESI + 0x194]
00407adf  8944242c                  MOV dword ptr [ESP + local_694],EAX
00407ae3  894c2424                  MOV dword ptr [ESP + local_69c],ECX
LAB_00407ae7:
00407ae7  807c300401                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x1
00407aec  0f8523020000              JNZ LAB_00407d15
00407af2  8b542424                  MOV EDX,dword ptr [ESP + local_69c]
00407af6  8b02                      MOV EAX,dword ptr [EDX]
00407af8  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00407afe  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00407b05  0f850a020000              JNZ LAB_00407d15
00407b0b  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407b12  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
00407b18  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
00407b1e  0f85f1010000              JNZ LAB_00407d15
00407b24  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00407b2b  0f8ee4010000              JLE LAB_00407d15
00407b31  83cbff                    OR EBX,0xffffffff
00407b34  b832000000                MOV EAX,0x32
00407b39  8da42400000000            LEA ESP,[ESP]
LAB_00407b40:
00407b40  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
00407b45  740c                      JZ LAB_00407b53
00407b47  83c001                    ADD EAX,0x1
00407b4a  3d90010000                CMP EAX,0x190
00407b4f  7cef                      JL LAB_00407b40
00407b51  eb02                      JMP LAB_00407b55
LAB_00407b53:
00407b53  8bd8                      MOV EBX,EAX
LAB_00407b55:
00407b55  83fbff                    CMP EBX,-0x1
00407b58  0f84b7010000              JZ LAB_00407d15
00407b5e  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00407b64  33c0                      XOR EAX,EAX
00407b66  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
00407b6c  0f8ea3010000              JLE LAB_00407d15
00407b72  894c2420                  MOV dword ptr [ESP + local_6a0],ECX
LAB_00407b76:
00407b76  8b542420                  MOV EDX,dword ptr [ESP + local_6a0]
00407b7a  8b12                      MOV EDX,dword ptr [EDX]
00407b7c  81baf4060000db000000      CMP dword ptr [EDX + 0x6f4],0xdb
00407b86  7415                      JZ LAB_00407b9d
00407b88  8344242004                ADD dword ptr [ESP + local_6a0],0x4
00407b8d  83c001                    ADD EAX,0x1
00407b90  3b818023d804              CMP EAX,dword ptr [ECX + 0x4d82380]
00407b96  7cde                      JL LAB_00407b76
00407b98  e978010000                JMP LAB_00407d15
LAB_00407b9d:
00407b9d  83f8ff                    CMP EAX,-0x1
00407ba0  0f846f010000              JZ LAB_00407d15
00407ba6  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
00407ba9  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407bb0  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
00407bb4  894c2428                  MOV dword ptr [ESP + local_698],ECX
00407bb8  e813e6ffff                CALL FUN_004061d0  ; FUN_004061d0
00407bbd  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00407bc3  8b442428                  MOV EAX,dword ptr [ESP + local_698]
00407bc7  8b4c241c                  MOV ECX,dword ptr [ESP + local_6a4]
00407bcb  898868030000              MOV dword ptr [EAX + 0x368],ECX
00407bd1  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
00407bd7  dd5858                    FSTP double ptr [EAX + 0x58]
00407bda  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
00407be0  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00407be6  dd5860                    FSTP double ptr [EAX + 0x60]
00407be9  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00407bef  dd5868                    FSTP double ptr [EAX + 0x68]
00407bf2  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407bf9  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
00407bff  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c06  898854030000              MOV dword ptr [EAX + 0x354],ECX
00407c0c  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c13  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00407c16  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c1d  894810                    MOV dword ptr [EAX + 0x10],ECX
00407c20  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c27  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
00407c2a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c31  894814                    MOV dword ptr [EAX + 0x14],ECX
00407c34  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c3b  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
00407c3e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c45  894818                    MOV dword ptr [EAX + 0x18],ECX
00407c48  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c4f  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
00407c55  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c5c  898864030000              MOV dword ptr [EAX + 0x364],ECX
00407c62  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c69  dd4258                    FLD double ptr [EDX + 0x58]
00407c6c  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c73  dd5858                    FSTP double ptr [EAX + 0x58]
00407c76  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c7d  dd4160                    FLD double ptr [ECX + 0x60]
00407c80  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c87  dd5a60                    FSTP double ptr [EDX + 0x60]
00407c8a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00407c91  dd4068                    FLD double ptr [EAX + 0x68]
00407c94  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407c9b  8b442424                  MOV EAX,dword ptr [ESP + local_69c]
00407c9f  dd5968                    FSTP double ptr [ECX + 0x68]
00407ca2  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407ca9  c7427000000000            MOV dword ptr [EDX + 0x70],0x0
00407cb0  8b10                      MOV EDX,dword ptr [EAX]
00407cb2  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
00407cb5  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407cbc  2b5110                    SUB EDX,dword ptr [ECX + 0x10]
00407cbf  b81f85eb51                MOV EAX,0x51eb851f
00407cc4  f7ea                      IMUL EDX
00407cc6  c1fa04                    SAR EDX,0x4
00407cc9  8bc2                      MOV EAX,EDX
00407ccb  c1e81f                    SHR EAX,0x1f
00407cce  03c2                      ADD EAX,EDX
00407cd0  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
00407cd4  db44241c                  FILD dword ptr [ESP + local_6a4]
00407cd8  dd5940                    FSTP double ptr [ECX + 0x40]
00407cdb  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407ce2  d9ee                      FLDZ
00407ce4  dd5148                    FST double ptr [ECX + 0x48]
00407ce7  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407cee  dd5a50                    FSTP double ptr [EDX + 0x50]
00407cf1  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407cf8  8b54242c                  MOV EDX,dword ptr [ESP + local_694]
00407cfc  c6808000000000            MOV byte ptr [EAX + 0x80],0x0
00407d03  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407d0a  8991f8030000              MOV dword ptr [ECX + 0x3f8],EDX
00407d10  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
LAB_00407d15:
00407d15  8b44242c                  MOV EAX,dword ptr [ESP + local_694]
00407d19  8344242404                ADD dword ptr [ESP + local_69c],0x4
00407d1e  83c001                    ADD EAX,0x1
00407d21  3d90010000                CMP EAX,0x190
00407d26  8944242c                  MOV dword ptr [ESP + local_694],EAX
00407d2a  0f8cb7fdffff              JL LAB_00407ae7
00407d30  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
00407d35  5f                        POP EDI
00407d36  5e                        POP ESI
00407d37  5b                        POP EBX
00407d38  8be5                      MOV ESP,EBP
00407d3a  5d                        POP EBP
00407d3b  c20400                    RET 0x4
LAB_00407d3e:
00407d3e  83f806                    CMP EAX,0x6
00407d41  0f84c90b0000              JZ LAB_00408910
00407d47  83f809                    CMP EAX,0x9
00407d4a  0f84c00b0000              JZ LAB_00408910
00407d50  83f807                    CMP EAX,0x7
00407d53  0f85c0010000              JNZ LAB_00407f19
00407d59  83cbff                    OR EBX,0xffffffff
00407d5c  b832000000                MOV EAX,0x32
LAB_00407d61:
00407d61  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
00407d66  740c                      JZ LAB_00407d74
00407d68  83c001                    ADD EAX,0x1
00407d6b  3d90010000                CMP EAX,0x190
00407d70  7cef                      JL LAB_00407d61
00407d72  eb02                      JMP LAB_00407d76
LAB_00407d74:
00407d74  8bd8                      MOV EBX,EAX
LAB_00407d76:
00407d76  83fbff                    CMP EBX,-0x1
00407d79  0f84cef2ffff              JZ LAB_0040704d
00407d7f  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00407d85  8b898023d804              MOV ECX,dword ptr [ECX + 0x4d82380]
00407d8b  33c0                      XOR EAX,EAX
00407d8d  85c9                      TEST ECX,ECX
00407d8f  894c241c                  MOV dword ptr [ESP + local_6a4],ECX
00407d93  0f8eb4f2ffff              JLE LAB_0040704d
00407d99  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00407d9f  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
00407da5  894c2420                  MOV dword ptr [ESP + local_6a0],ECX
LAB_00407da9:
00407da9  8b4c2420                  MOV ECX,dword ptr [ESP + local_6a0]
00407dad  8b09                      MOV ECX,dword ptr [ECX]
00407daf  3991f4060000              CMP dword ptr [ECX + 0x6f4],EDX
00407db5  7413                      JZ LAB_00407dca
00407db7  8344242004                ADD dword ptr [ESP + local_6a0],0x4
00407dbc  83c001                    ADD EAX,0x1
00407dbf  3b44241c                  CMP EAX,dword ptr [ESP + local_6a4]
00407dc3  7ce4                      JL LAB_00407da9
00407dc5  e983f2ffff                JMP LAB_0040704d
LAB_00407dca:
00407dca  83f8ff                    CMP EAX,-0x1
00407dcd  0f847af2ffff              JZ LAB_0040704d
00407dd3  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00407dd9  ddd8                      FSTP ST0
00407ddb  8b1481                    MOV EDX,dword ptr [ECX + EAX*0x4]
00407dde  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407de5  8954241c                  MOV dword ptr [ESP + local_6a4],EDX
00407de9  894c2428                  MOV dword ptr [ESP + local_698],ECX
00407ded  e8dee3ffff                CALL FUN_004061d0  ; FUN_004061d0
00407df2  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00407df8  8b442428                  MOV EAX,dword ptr [ESP + local_698]
00407dfc  8b4c241c                  MOV ECX,dword ptr [ESP + local_6a4]
00407e00  898868030000              MOV dword ptr [EAX + 0x368],ECX
00407e06  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
00407e0c  dd5858                    FSTP double ptr [EAX + 0x58]
00407e0f  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
00407e15  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00407e1b  dd5860                    FSTP double ptr [EAX + 0x60]
00407e1e  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00407e24  dd5868                    FSTP double ptr [EAX + 0x68]
00407e27  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407e2e  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
00407e34  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407e3b  898854030000              MOV dword ptr [EAX + 0x354],ECX
00407e41  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407e48  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00407e4b  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407e52  894810                    MOV dword ptr [EAX + 0x10],ECX
00407e55  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407e5c  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
00407e5f  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407e66  894814                    MOV dword ptr [EAX + 0x14],ECX
00407e69  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407e70  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
00407e73  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407e7a  894818                    MOV dword ptr [EAX + 0x18],ECX
00407e7d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407e84  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
00407e8a  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407e91  898864030000              MOV dword ptr [EAX + 0x364],ECX
00407e97  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00407e9e  dd4258                    FLD double ptr [EDX + 0x58]
00407ea1  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407ea8  dd5858                    FSTP double ptr [EAX + 0x58]
00407eab  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407eb2  dd4160                    FLD double ptr [ECX + 0x60]
00407eb5  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407ebc  dd5a60                    FSTP double ptr [EDX + 0x60]
00407ebf  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00407ec6  dd4068                    FLD double ptr [EAX + 0x68]
00407ec9  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407ed0  dd5968                    FSTP double ptr [ECX + 0x68]
00407ed3  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407eda  d9ee                      FLDZ
00407edc  c7427028000000            MOV dword ptr [EDX + 0x70],0x28
00407ee3  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407eea  dd5040                    FST double ptr [EAX + 0x40]
00407eed  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00407ef4  dd5148                    FST double ptr [ECX + 0x48]
00407ef7  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00407efe  dd5250                    FST double ptr [EDX + 0x50]
00407f01  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00407f08  c6808000000000            MOV byte ptr [EAX + 0x80],0x0
00407f0f  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
00407f14  e934f1ffff                JMP LAB_0040704d
LAB_00407f19:
00407f19  83f80a                    CMP EAX,0xa
00407f1c  0f852bf1ffff              JNZ LAB_0040704d
00407f22  ddd8                      FSTP ST0
00407f24  d9ee                      FLDZ
00407f26  dc5140                    FCOM double ptr [ECX + 0x40]
00407f29  dfe0                      FNSTSW AX
00407f2b  dd4140                    FLD double ptr [ECX + 0x40]
00407f2e  f6c441                    TEST AH,0x41
00407f31  7508                      JNZ LAB_00407f3b
00407f33  dc25387a4400              FSUB double ptr [DAT_00447a38]  ; DAT_00447a38
00407f39  eb06                      JMP LAB_00407f41
LAB_00407f3b:
00407f3b  dc05387a4400              FADD double ptr [DAT_00447a38]  ; DAT_00447a38
LAB_00407f41:
00407f41  dd5940                    FSTP double ptr [ECX + 0x40]
00407f44  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407f4b  dd05307a4400              FLD double ptr [DAT_00447a30]  ; DAT_00447a30
00407f51  dc5140                    FCOM double ptr [ECX + 0x40]
00407f54  dfe0                      FNSTSW AX
00407f56  f6c405                    TEST AH,0x5
00407f59  7a05                      JP LAB_00407f60
00407f5b  dd5940                    FSTP double ptr [ECX + 0x40]
00407f5e  eb02                      JMP LAB_00407f62
LAB_00407f60:
00407f60  ddd8                      FSTP ST0
LAB_00407f62:
00407f62  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407f69  dd05287a4400              FLD double ptr [DAT_00447a28]  ; DAT_00447a28
00407f6f  dc5140                    FCOM double ptr [ECX + 0x40]
00407f72  dfe0                      FNSTSW AX
00407f74  f6c441                    TEST AH,0x41
00407f77  7505                      JNZ LAB_00407f7e
00407f79  dd5940                    FSTP double ptr [ECX + 0x40]
00407f7c  eb02                      JMP LAB_00407f80
LAB_00407f7e:
00407f7e  ddd8                      FSTP ST0
LAB_00407f80:
00407f80  dd05407a4400              FLD double ptr [DAT_00447a40]  ; DAT_00447a40
LAB_00407f86:
00407f86  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00407f8d  dc5160                    FCOM double ptr [ECX + 0x60]
00407f90  dfe0                      FNSTSW AX
00407f92  f6c405                    TEST AH,0x5
00407f95  7a05                      JP LAB_00407f9c
00407f97  dd5960                    FSTP double ptr [ECX + 0x60]
00407f9a  eb02                      JMP LAB_00407f9e
LAB_00407f9c:
00407f9c  ddd8                      FSTP ST0
LAB_00407f9e:
00407f9e  8bb4be94010000            MOV ESI,dword ptr [ESI + EDI*0x4 + 0x194]
00407fa5  dc5e40                    FCOMP double ptr [ESI + 0x40]
00407fa8  dfe0                      FNSTSW AX
00407faa  f6c405                    TEST AH,0x5
00407fad  7a10                      JP LAB_00407fbf
00407faf  c6868000000000            MOV byte ptr [ESI + 0x80],0x0
00407fb6  5f                        POP EDI
00407fb7  5e                        POP ESI
00407fb8  5b                        POP EBX
00407fb9  8be5                      MOV ESP,EBP
00407fbb  5d                        POP EBP
00407fbc  c20400                    RET 0x4
LAB_00407fbf:
00407fbf  c6868000000001            MOV byte ptr [ESI + 0x80],0x1
00407fc6  5f                        POP EDI
00407fc7  5e                        POP ESI
00407fc8  5b                        POP EBX
00407fc9  8be5                      MOV ESP,EBP
00407fcb  5d                        POP EBP
00407fcc  c20400                    RET 0x4
LAB_00407fcf:
00407fcf  8b442418                  MOV EAX,dword ptr [ESP + local_6a8]
00407fd3  83f801                    CMP EAX,0x1
00407fd6  8b8af8030000              MOV ECX,dword ptr [EDX + 0x3f8]
00407fdc  0f85a4010000              JNZ LAB_00408186
00407fe2  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00407fe9  dd05207a4400              FLD double ptr [DAT_00447a20]  ; DAT_00447a20
00407fef  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00407ff2  3b4210                    CMP EAX,dword ptr [EDX + 0x10]
00407ff5  7e08                      JLE LAB_00407fff
00407ff7  dd4240                    FLD double ptr [EDX + 0x40]
00407ffa  d8c1                      FADD ST0,ST1
00407ffc  dd5a40                    FSTP double ptr [EDX + 0x40]
LAB_00407fff:
00407fff  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
00408006  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040800d  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
00408010  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
00408013  7d08                      JGE LAB_0040801d
00408015  dc6840                    FSUBR double ptr [EAX + 0x40]
00408018  dd5840                    FSTP double ptr [EAX + 0x40]
0040801b  eb02                      JMP LAB_0040801f
LAB_0040801d:
0040801d  ddd8                      FSTP ST0
LAB_0040801f:
0040801f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408026  dd05187a4400              FLD double ptr [DAT_00447a18]  ; DAT_00447a18
0040802c  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
0040802f  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00408036  83c207                    ADD EDX,0x7
00408039  395318                    CMP dword ptr [EBX + 0x18],EDX
0040803c  7e08                      JLE LAB_00408046
0040803e  dd4050                    FLD double ptr [EAX + 0x50]
00408041  d8c1                      FADD ST0,ST1
00408043  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00408046:
00408046  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040804d  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
00408050  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00408057  83ea07                    SUB EDX,0x7
0040805a  395318                    CMP dword ptr [EBX + 0x18],EDX
0040805d  7d08                      JGE LAB_00408067
0040805f  dc6850                    FSUBR double ptr [EAX + 0x50]
00408062  dd5850                    FSTP double ptr [EAX + 0x50]
00408065  eb02                      JMP LAB_00408069
LAB_00408067:
00408067  ddd8                      FSTP ST0
LAB_00408069:
00408069  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408070  dd4048                    FLD double ptr [EAX + 0x48]
00408073  dc35107a4400              FDIV double ptr [DAT_00447a10]  ; DAT_00447a10
00408079  dd5848                    FSTP double ptr [EAX + 0x48]
0040807c  d9e8                      FLD1
0040807e  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00408085  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0040808b  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
00408092  7553                      JNZ LAB_004080e7
00408094  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040809b  dd4260                    FLD double ptr [EDX + 0x60]
0040809e  dd05007a4400              FLD double ptr [DAT_00447a00]  ; DAT_00447a00
004080a4  dcc1                      FADD ST1,ST0
004080a6  d9c9                      FXCH
004080a8  dc5860                    FCOMP double ptr [EAX + 0x60]
004080ab  dfe0                      FNSTSW AX
004080ad  dd05f8794400              FLD double ptr [DAT_004479f8]  ; DAT_004479f8
004080b3  f6c405                    TEST AH,0x5
004080b6  7a08                      JP LAB_004080c0
004080b8  dd4260                    FLD double ptr [EDX + 0x60]
004080bb  d8c1                      FADD ST0,ST1
004080bd  dd5a60                    FSTP double ptr [EDX + 0x60]
LAB_004080c0:
004080c0  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004080c7  dd4260                    FLD double ptr [EDX + 0x60]
004080ca  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
004080d1  dec2                      FADDP ST2,ST0
004080d3  d9c9                      FXCH
004080d5  dc5860                    FCOMP double ptr [EAX + 0x60]
004080d8  dfe0                      FNSTSW AX
004080da  f6c441                    TEST AH,0x41
004080dd  7525                      JNZ LAB_00408104
004080df  dc6a60                    FSUBR double ptr [EDX + 0x60]
004080e2  dd5a60                    FSTP double ptr [EDX + 0x60]
004080e5  eb1f                      JMP LAB_00408106
LAB_004080e7:
004080e7  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004080ee  dd4160                    FLD double ptr [ECX + 0x60]
004080f1  d8da                      FCOMP ST2
004080f3  dfe0                      FNSTSW AX
004080f5  f6c441                    TEST AH,0x41
004080f8  750c                      JNZ LAB_00408106
004080fa  dd4160                    FLD double ptr [ECX + 0x60]
004080fd  d8c1                      FADD ST0,ST1
004080ff  dd5960                    FSTP double ptr [ECX + 0x60]
00408102  eb02                      JMP LAB_00408106
LAB_00408104:
00408104  ddd8                      FSTP ST0
LAB_00408106:
00408106  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040810d  dd05f0794400              FLD double ptr [DAT_004479f0]  ; DAT_004479f0
00408113  dc5140                    FCOM double ptr [ECX + 0x40]
00408116  dfe0                      FNSTSW AX
00408118  f6c405                    TEST AH,0x5
0040811b  7a05                      JP LAB_00408122
0040811d  dd5940                    FSTP double ptr [ECX + 0x40]
00408120  eb02                      JMP LAB_00408124
LAB_00408122:
00408122  ddd8                      FSTP ST0
LAB_00408124:
00408124  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040812b  dd05e8794400              FLD double ptr [DAT_004479e8]  ; DAT_004479e8
00408131  dc5140                    FCOM double ptr [ECX + 0x40]
00408134  dfe0                      FNSTSW AX
00408136  f6c441                    TEST AH,0x41
00408139  7505                      JNZ LAB_00408140
0040813b  dd5940                    FSTP double ptr [ECX + 0x40]
0040813e  eb02                      JMP LAB_00408142
LAB_00408140:
00408140  ddd8                      FSTP ST0
LAB_00408142:
00408142  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408149  dd05e0794400              FLD double ptr [DAT_004479e0]  ; DAT_004479e0
0040814f  dc5150                    FCOM double ptr [ECX + 0x50]
00408152  dfe0                      FNSTSW AX
00408154  f6c405                    TEST AH,0x5
00408157  7a05                      JP LAB_0040815e
00408159  dd5950                    FSTP double ptr [ECX + 0x50]
0040815c  eb02                      JMP LAB_00408160
LAB_0040815e:
0040815e  ddd8                      FSTP ST0
LAB_00408160:
00408160  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408167  dd05d8794400              FLD double ptr [DAT_004479d8]  ; DAT_004479d8
0040816d  dc5150                    FCOM double ptr [ECX + 0x50]
00408170  dfe0                      FNSTSW AX
00408172  f6c441                    TEST AH,0x41
00408175  7508                      JNZ LAB_0040817f
00408177  dd5950                    FSTP double ptr [ECX + 0x50]
0040817a  e907feffff                JMP LAB_00407f86
LAB_0040817f:
0040817f  ddd8                      FSTP ST0
00408181  e900feffff                JMP LAB_00407f86
LAB_00408186:
00408186  83f804                    CMP EAX,0x4
00408189  0f85bc000000              JNZ LAB_0040824b
0040818f  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00408196  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0040819d  0f8ec0000000              JLE LAB_00408263
004081a3  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
004081a6  8b5a10                    MOV EBX,dword ptr [EDX + 0x10]
004081a9  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
004081ad  83c0e2                    ADD EAX,-0x1e
004081b0  3bd8                      CMP EBX,EAX
004081b2  0f8eab000000              JLE LAB_00408263
004081b8  8b44241c                  MOV EAX,dword ptr [ESP + local_6a4]
004081bc  83c01e                    ADD EAX,0x1e
004081bf  3bd8                      CMP EBX,EAX
004081c1  0f8d9c000000              JGE LAB_00408263
004081c7  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
004081ce  8b4014                    MOV EAX,dword ptr [EAX + 0x14]
004081d1  8b5a14                    MOV EBX,dword ptr [EDX + 0x14]
004081d4  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
004081d8  83c0b0                    ADD EAX,-0x50
004081db  3bd8                      CMP EBX,EAX
004081dd  0f8e80000000              JLE LAB_00408263
004081e3  3b5c241c                  CMP EBX,dword ptr [ESP + local_6a4]
004081e7  7d7a                      JGE LAB_00408263
004081e9  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
004081f0  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
004081f3  8b5a18                    MOV EBX,dword ptr [EDX + 0x18]
004081f6  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
004081fa  83c0f6                    ADD EAX,-0xa
004081fd  3bd8                      CMP EBX,EAX
004081ff  7e62                      JLE LAB_00408263
00408201  8b44241c                  MOV EAX,dword ptr [ESP + local_6a4]
00408205  83c00a                    ADD EAX,0xa
00408208  3bd8                      CMP EBX,EAX
0040820a  7d57                      JGE LAB_00408263
0040820c  dd5240                    FST double ptr [EDX + 0x40]
0040820f  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408216  dd5248                    FST double ptr [EDX + 0x48]
00408219  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408220  dd5850                    FSTP double ptr [EAX + 0x50]
00408223  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040822a  c742703c000000            MOV dword ptr [EDX + 0x70],0x3c
00408231  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00408238  c780e400000064000000      MOV dword ptr [EAX + 0xe4],0x64
00408242  5f                        POP EDI
00408243  5e                        POP ESI
00408244  5b                        POP EBX
00408245  8be5                      MOV ESP,EBP
00408247  5d                        POP EBP
00408248  c20400                    RET 0x4
LAB_0040824b:
0040824b  83f80e                    CMP EAX,0xe
0040824e  7413                      JZ LAB_00408263
00408250  83f80c                    CMP EAX,0xc
00408253  740e                      JZ LAB_00408263
00408255  83f802                    CMP EAX,0x2
00408258  7409                      JZ LAB_00408263
0040825a  83f807                    CMP EAX,0x7
0040825d  0f85d4030000              JNZ LAB_00408637
LAB_00408263:
00408263  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0040826a  0f8ec7030000              JLE LAB_00408637
00408270  807c370401                CMP byte ptr [EDI + ESI*0x1 + 0x4],0x1
00408275  0f85bc030000              JNZ LAB_00408637
0040827b  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00408282  dd05d0794400              FLD double ptr [DAT_004479d0]  ; DAT_004479d0
00408288  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0040828b  3b4210                    CMP EAX,dword ptr [EDX + 0x10]
0040828e  7e08                      JLE LAB_00408298
00408290  dd4240                    FLD double ptr [EDX + 0x40]
00408293  d8c1                      FADD ST0,ST1
00408295  dd5a40                    FSTP double ptr [EDX + 0x40]
LAB_00408298:
00408298  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0040829f  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004082a6  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
004082a9  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
004082ac  7d08                      JGE LAB_004082b6
004082ae  dd4040                    FLD double ptr [EAX + 0x40]
004082b1  d8e1                      FSUB ST0,ST1
004082b3  dd5840                    FSTP double ptr [EAX + 0x40]
LAB_004082b6:
004082b6  837c241807                CMP dword ptr [ESP + local_6a8],0x7
004082bb  753c                      JNZ LAB_004082f9
004082bd  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
004082c4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004082cb  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
004082ce  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
004082d1  7e08                      JLE LAB_004082db
004082d3  dd4040                    FLD double ptr [EAX + 0x40]
004082d6  d8c1                      FADD ST0,ST1
004082d8  dd5840                    FSTP double ptr [EAX + 0x40]
LAB_004082db:
004082db  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
004082e2  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004082e9  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
004082ec  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
004082ef  7d08                      JGE LAB_004082f9
004082f1  dc6840                    FSUBR double ptr [EAX + 0x40]
004082f4  dd5840                    FSTP double ptr [EAX + 0x40]
004082f7  eb02                      JMP LAB_004082fb
LAB_004082f9:
004082f9  ddd8                      FSTP ST0
LAB_004082fb:
004082fb  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408302  dd05c8794400              FLD double ptr [DAT_004479c8]  ; DAT_004479c8
00408308  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
0040830b  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00408312  83c205                    ADD EDX,0x5
00408315  395318                    CMP dword ptr [EBX + 0x18],EDX
00408318  7e08                      JLE LAB_00408322
0040831a  dd4050                    FLD double ptr [EAX + 0x50]
0040831d  d8c1                      FADD ST0,ST1
0040831f  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00408322:
00408322  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408329  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
0040832c  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
00408333  83ea05                    SUB EDX,0x5
00408336  395318                    CMP dword ptr [EBX + 0x18],EDX
00408339  7d08                      JGE LAB_00408343
0040833b  dd4050                    FLD double ptr [EAX + 0x50]
0040833e  d8e1                      FSUB ST0,ST1
00408340  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00408343:
00408343  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
00408347  dd05107a4400              FLD double ptr [DAT_00447a10]  ; DAT_00447a10
0040834d  83fb02                    CMP EBX,0x2
00408350  0f84c3000000              JZ LAB_00408419
00408356  83fb04                    CMP EBX,0x4
00408359  0f84ba000000              JZ LAB_00408419
0040835f  83fb0c                    CMP EBX,0xc
00408362  0f84b1000000              JZ LAB_00408419
00408368  83fb07                    CMP EBX,0x7
0040836b  0f8550010000              JNZ LAB_004084c1
00408371  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408378  dd05c0794400              FLD double ptr [DAT_004479c0]  ; DAT_004479c0
0040837e  dc5948                    FCOMP double ptr [ECX + 0x48]
00408381  dfe0                      FNSTSW AX
00408383  f6c441                    TEST AH,0x41
00408386  750c                      JNZ LAB_00408394
00408388  dd4148                    FLD double ptr [ECX + 0x48]
0040838b  dec2                      FADDP ST2,ST0
0040838d  d9c9                      FXCH
0040838f  dd5948                    FSTP double ptr [ECX + 0x48]
00408392  eb02                      JMP LAB_00408396
LAB_00408394:
00408394  ddd9                      FSTP ST1
LAB_00408396:
00408396  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040839d  dd4048                    FLD double ptr [EAX + 0x48]
004083a0  dc4060                    FADD double ptr [EAX + 0x60]
004083a3  dd5860                    FSTP double ptr [EAX + 0x60]
004083a6  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004083ad  837814e7                  CMP dword ptr [EAX + 0x14],-0x19
004083b1  7e29                      JLE LAB_004083dc
004083b3  c740703c000000            MOV dword ptr [EAX + 0x70],0x3c
004083ba  d9c9                      FXCH
004083bc  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004083c3  dd5050                    FST double ptr [EAX + 0x50]
004083c6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004083cd  dd5140                    FST double ptr [ECX + 0x40]
004083d0  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
004083d7  dd5248                    FST double ptr [EDX + 0x48]
004083da  d9c9                      FXCH
LAB_004083dc:
004083dc  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004083e3  dd05b8794400              FLD double ptr [DAT_004479b8]  ; DAT_004479b8
004083e9  dc5140                    FCOM double ptr [ECX + 0x40]
004083ec  dfe0                      FNSTSW AX
004083ee  f6c405                    TEST AH,0x5
004083f1  7a03                      JP LAB_004083f6
004083f3  dd5140                    FST double ptr [ECX + 0x40]
LAB_004083f6:
004083f6  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004083fd  dd05b0794400              FLD double ptr [DAT_004479b0]  ; DAT_004479b0
00408403  dc5140                    FCOM double ptr [ECX + 0x40]
00408406  dfe0                      FNSTSW AX
00408408  f6c441                    TEST AH,0x41
0040840b  0f85b7000000              JNZ LAB_004084c8
00408411  dd5940                    FSTP double ptr [ECX + 0x40]
00408414  e9b1000000                JMP LAB_004084ca
LAB_00408419:
00408419  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408420  ddd9                      FSTP ST1
00408422  dd4048                    FLD double ptr [EAX + 0x48]
00408425  d8f1                      FDIV ST0,ST1
00408427  dd5848                    FSTP double ptr [EAX + 0x48]
0040842a  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00408431  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
00408437  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0040843e  7552                      JNZ LAB_00408492
00408440  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408447  dd4260                    FLD double ptr [EDX + 0x60]
0040844a  dd05a8794400              FLD double ptr [DAT_004479a8]  ; DAT_004479a8
00408450  dcc1                      FADD ST1,ST0
00408452  d9c9                      FXCH
00408454  dc5860                    FCOMP double ptr [EAX + 0x60]
00408457  dfe0                      FNSTSW AX
00408459  d9e8                      FLD1
0040845b  f6c405                    TEST AH,0x5
0040845e  7a08                      JP LAB_00408468
00408460  dd4260                    FLD double ptr [EDX + 0x60]
00408463  d8c1                      FADD ST0,ST1
00408465  dd5a60                    FSTP double ptr [EDX + 0x60]
LAB_00408468:
00408468  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
0040846f  dd4260                    FLD double ptr [EDX + 0x60]
00408472  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
00408479  dec2                      FADDP ST2,ST0
0040847b  d9c9                      FXCH
0040847d  dc5860                    FCOMP double ptr [EAX + 0x60]
00408480  dfe0                      FNSTSW AX
00408482  f6c441                    TEST AH,0x41
00408485  7533                      JNZ LAB_004084ba
00408487  dc6a60                    FSUBR double ptr [EDX + 0x60]
0040848a  dd5a60                    FSTP double ptr [EDX + 0x60]
0040848d  e94affffff                JMP LAB_004083dc
LAB_00408492:
00408492  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408499  dd4160                    FLD double ptr [ECX + 0x60]
0040849c  d8da                      FCOMP ST2
0040849e  dfe0                      FNSTSW AX
004084a0  f6c441                    TEST AH,0x41
004084a3  0f8533ffffff              JNZ LAB_004083dc
004084a9  dd4160                    FLD double ptr [ECX + 0x60]
004084ac  dc05087a4400              FADD double ptr [DAT_00447a08]  ; DAT_00447a08
004084b2  dd5960                    FSTP double ptr [ECX + 0x60]
004084b5  e922ffffff                JMP LAB_004083dc
LAB_004084ba:
004084ba  ddd8                      FSTP ST0
004084bc  e91bffffff                JMP LAB_004083dc
LAB_004084c1:
004084c1  ddd9                      FSTP ST1
004084c3  e914ffffff                JMP LAB_004083dc
LAB_004084c8:
004084c8  ddd8                      FSTP ST0
LAB_004084ca:
004084ca  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004084d1  d9c9                      FXCH
004084d3  dc5160                    FCOM double ptr [ECX + 0x60]
004084d6  dfe0                      FNSTSW AX
004084d8  f6c405                    TEST AH,0x5
004084db  7a05                      JP LAB_004084e2
004084dd  dd5960                    FSTP double ptr [ECX + 0x60]
004084e0  eb02                      JMP LAB_004084e4
LAB_004084e2:
004084e2  ddd8                      FSTP ST0
LAB_004084e4:
004084e4  83fb0e                    CMP EBX,0xe
004084e7  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004084ee  7533                      JNZ LAB_00408523
004084f0  dd05a0794400              FLD double ptr [DAT_004479a0]  ; DAT_004479a0
004084f6  dc5150                    FCOM double ptr [ECX + 0x50]
004084f9  dfe0                      FNSTSW AX
004084fb  f6c405                    TEST AH,0x5
004084fe  7a05                      JP LAB_00408505
00408500  dd5950                    FSTP double ptr [ECX + 0x50]
00408503  eb02                      JMP LAB_00408507
LAB_00408505:
00408505  ddd8                      FSTP ST0
LAB_00408507:
00408507  dd0598794400              FLD double ptr [DAT_00447998]  ; DAT_00447998
LAB_0040850d:
0040850d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408514  dc5150                    FCOM double ptr [ECX + 0x50]
00408517  dfe0                      FNSTSW AX
00408519  f6c441                    TEST AH,0x41
0040851c  752a                      JNZ LAB_00408548
0040851e  dd5950                    FSTP double ptr [ECX + 0x50]
00408521  eb27                      JMP LAB_0040854a
LAB_00408523:
00408523  dd0590794400              FLD double ptr [DAT_00447990]  ; DAT_00447990
00408529  dc5150                    FCOM double ptr [ECX + 0x50]
0040852c  dfe0                      FNSTSW AX
0040852e  f6c405                    TEST AH,0x5
00408531  7a0b                      JP LAB_0040853e
00408533  dd5950                    FSTP double ptr [ECX + 0x50]
00408536  dd0588794400              FLD double ptr [DAT_00447988]  ; DAT_00447988
0040853c  ebcf                      JMP LAB_0040850d
LAB_0040853e:
0040853e  ddd8                      FSTP ST0
00408540  dd0588794400              FLD double ptr [DAT_00447988]  ; DAT_00447988
00408546  ebc5                      JMP LAB_0040850d
LAB_00408548:
00408548  ddd8                      FSTP ST0
LAB_0040854a:
0040854a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408551  d9c9                      FXCH
00408553  dc5140                    FCOM double ptr [ECX + 0x40]
00408556  dfe0                      FNSTSW AX
00408558  f6c405                    TEST AH,0x5
0040855b  7a09                      JP LAB_00408566
0040855d  c6818000000000            MOV byte ptr [ECX + 0x80],0x0
00408564  eb07                      JMP LAB_0040856d
LAB_00408566:
00408566  c6818000000001            MOV byte ptr [ECX + 0x80],0x1
LAB_0040856d:
0040856d  8bb4be94010000            MOV ESI,dword ptr [ESI + EDI*0x4 + 0x194]
00408574  dd4640                    FLD double ptr [ESI + 0x40]
00408577  d8d1                      FCOM
00408579  dfe0                      FNSTSW AX
0040857b  ddd9                      FSTP ST1
0040857d  f6c405                    TEST AH,0x5
00408580  7a02                      JP LAB_00408584
00408582  d9e0                      FCHS
LAB_00408584:
00408584  83fb02                    CMP EBX,0x2
00408587  7568                      JNZ LAB_004085f1
00408589  d8d1                      FCOM
0040858b  dfe0                      FNSTSW AX
0040858d  ddd9                      FSTP ST1
0040858f  f6c441                    TEST AH,0x41
00408592  7527                      JNZ LAB_004085bb
LAB_00408594:
00408594  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
00408597  ddd8                      FSTP ST0
00408599  83f805                    CMP EAX,0x5
0040859c  0f847eecffff              JZ LAB_00407220
004085a2  83f806                    CMP EAX,0x6
004085a5  0f8475ecffff              JZ LAB_00407220
004085ab  c7467005000000            MOV dword ptr [ESI + 0x70],0x5
004085b2  5f                        POP EDI
004085b3  5e                        POP ESI
004085b4  5b                        POP EBX
004085b5  8be5                      MOV ESP,EBP
004085b7  5d                        POP EBP
004085b8  c20400                    RET 0x4
LAB_004085bb:
004085bb  dc1d507a4400              FCOMP double ptr [DAT_00447a50]  ; DAT_00447a50
004085c1  dfe0                      FNSTSW AX
004085c3  f6c441                    TEST AH,0x41
004085c6  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
004085c9  0f851f030000              JNZ LAB_004088ee
004085cf  83f803                    CMP EAX,0x3
004085d2  0f8448ecffff              JZ LAB_00407220
004085d8  83f804                    CMP EAX,0x4
004085db  0f843fecffff              JZ LAB_00407220
004085e1  c7467003000000            MOV dword ptr [ESI + 0x70],0x3
004085e8  5f                        POP EDI
004085e9  5e                        POP ESI
004085ea  5b                        POP EBX
004085eb  8be5                      MOV ESP,EBP
004085ed  5d                        POP EBP
004085ee  c20400                    RET 0x4
LAB_004085f1:
004085f1  83fb0e                    CMP EBX,0xe
004085f4  ddd9                      FSTP ST1
004085f6  0f8522ecffff              JNZ LAB_0040721e
004085fc  dc1d80794400              FCOMP double ptr [DAT_00447980]  ; DAT_00447980
00408602  dfe0                      FNSTSW AX
00408604  f6c405                    TEST AH,0x5
00408607  7a17                      JP LAB_00408620
00408609  837e700a                  CMP dword ptr [ESI + 0x70],0xa
0040860d  0f8d0decffff              JGE LAB_00407220
00408613  83467032                  ADD dword ptr [ESI + 0x70],0x32
00408617  5f                        POP EDI
00408618  5e                        POP ESI
00408619  5b                        POP EBX
0040861a  8be5                      MOV ESP,EBP
0040861c  5d                        POP EBP
0040861d  c20400                    RET 0x4
LAB_00408620:
00408620  837e7028                  CMP dword ptr [ESI + 0x70],0x28
00408624  0f8ef6ebffff              JLE LAB_00407220
0040862a  834670ce                  ADD dword ptr [ESI + 0x70],-0x32
0040862e  5f                        POP EDI
0040862f  5e                        POP ESI
00408630  5b                        POP EBX
00408631  8be5                      MOV ESP,EBP
00408633  5d                        POP EBP
00408634  c20400                    RET 0x4
LAB_00408637:
00408637  8b5c2418                  MOV EBX,dword ptr [ESP + local_6a8]
0040863b  83fb0e                    CMP EBX,0xe
0040863e  7414                      JZ LAB_00408654
00408640  83fb0c                    CMP EBX,0xc
00408643  740f                      JZ LAB_00408654
00408645  83fb02                    CMP EBX,0x2
00408648  740a                      JZ LAB_00408654
0040864a  83fb04                    CMP EBX,0x4
0040864d  7405                      JZ LAB_00408654
0040864f  83fb07                    CMP EBX,0x7
00408652  7518                      JNZ LAB_0040866c
LAB_00408654:
00408654  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
0040865b  0f8e1e010000              JLE LAB_0040877f
00408661  807c370400                CMP byte ptr [EDI + ESI*0x1 + 0x4],0x0
00408666  0f8413010000              JZ LAB_0040877f
LAB_0040866c:
0040866c  83fb03                    CMP EBX,0x3
0040866f  ddd8                      FSTP ST0
00408671  0f85a9ebffff              JNZ LAB_00407220
00408677  8b848e94010000            MOV EAX,dword ptr [ESI + ECX*0x4 + 0x194]
0040867e  dd05d0794400              FLD double ptr [DAT_004479d0]  ; DAT_004479d0
00408684  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00408687  3b4210                    CMP EAX,dword ptr [EDX + 0x10]
0040868a  7e08                      JLE LAB_00408694
0040868c  dd4240                    FLD double ptr [EDX + 0x40]
0040868f  d8c1                      FADD ST0,ST1
00408691  dd5a40                    FSTP double ptr [EDX + 0x40]
LAB_00408694:
00408694  8b948e94010000            MOV EDX,dword ptr [ESI + ECX*0x4 + 0x194]
0040869b  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004086a2  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
004086a5  3b5010                    CMP EDX,dword ptr [EAX + 0x10]
004086a8  7d08                      JGE LAB_004086b2
004086aa  dc6840                    FSUBR double ptr [EAX + 0x40]
004086ad  dd5840                    FSTP double ptr [EAX + 0x40]
004086b0  eb02                      JMP LAB_004086b4
LAB_004086b2:
004086b2  ddd8                      FSTP ST0
LAB_004086b4:
004086b4  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004086bb  dd0578794400              FLD double ptr [DAT_00447978]  ; DAT_00447978
004086c1  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
004086c4  8b9c8e94010000            MOV EBX,dword ptr [ESI + ECX*0x4 + 0x194]
004086cb  83c20a                    ADD EDX,0xa
004086ce  395318                    CMP dword ptr [EBX + 0x18],EDX
004086d1  7e08                      JLE LAB_004086db
004086d3  dd4050                    FLD double ptr [EAX + 0x50]
004086d6  d8c1                      FADD ST0,ST1
004086d8  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_004086db:
004086db  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
004086e2  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
004086e5  8b8c8e94010000            MOV ECX,dword ptr [ESI + ECX*0x4 + 0x194]
004086ec  83ea0a                    SUB EDX,0xa
004086ef  395118                    CMP dword ptr [ECX + 0x18],EDX
004086f2  7d08                      JGE LAB_004086fc
004086f4  dc6850                    FSUBR double ptr [EAX + 0x50]
004086f7  dd5850                    FSTP double ptr [EAX + 0x50]
004086fa  eb02                      JMP LAB_004086fe
LAB_004086fc:
004086fc  ddd8                      FSTP ST0
LAB_004086fe:
004086fe  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408705  dd0570794400              FLD double ptr [DAT_00447970]  ; DAT_00447970
0040870b  dc5140                    FCOM double ptr [ECX + 0x40]
0040870e  dfe0                      FNSTSW AX
00408710  f6c405                    TEST AH,0x5
00408713  7a05                      JP LAB_0040871a
00408715  dd5940                    FSTP double ptr [ECX + 0x40]
00408718  eb02                      JMP LAB_0040871c
LAB_0040871a:
0040871a  ddd8                      FSTP ST0
LAB_0040871c:
0040871c  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408723  dd0568794400              FLD double ptr [DAT_00447968]  ; DAT_00447968
00408729  dc5140                    FCOM double ptr [ECX + 0x40]
0040872c  dfe0                      FNSTSW AX
0040872e  f6c441                    TEST AH,0x41
00408731  7505                      JNZ LAB_00408738
00408733  dd5940                    FSTP double ptr [ECX + 0x40]
00408736  eb02                      JMP LAB_0040873a
LAB_00408738:
00408738  ddd8                      FSTP ST0
LAB_0040873a:
0040873a  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408741  dd0560794400              FLD double ptr [DAT_00447960]  ; DAT_00447960
00408747  dc5150                    FCOM double ptr [ECX + 0x50]
0040874a  dfe0                      FNSTSW AX
0040874c  f6c405                    TEST AH,0x5
0040874f  7a05                      JP LAB_00408756
00408751  dd5950                    FSTP double ptr [ECX + 0x50]
00408754  eb02                      JMP LAB_00408758
LAB_00408756:
00408756  ddd8                      FSTP ST0
LAB_00408758:
00408758  8bb4be94010000            MOV ESI,dword ptr [ESI + EDI*0x4 + 0x194]
0040875f  dd0558794400              FLD double ptr [DAT_00447958]  ; DAT_00447958
00408765  dc5650                    FCOM double ptr [ESI + 0x50]
00408768  dfe0                      FNSTSW AX
0040876a  f6c441                    TEST AH,0x41
0040876d  0f85abeaffff              JNZ LAB_0040721e
00408773  dd5e50                    FSTP double ptr [ESI + 0x50]
00408776  5f                        POP EDI
00408777  5e                        POP ESI
00408778  5b                        POP EBX
00408779  8be5                      MOV ESP,EBP
0040877b  5d                        POP EBP
0040877c  c20400                    RET 0x4
LAB_0040877f:
0040877f  dc5240                    FCOM double ptr [EDX + 0x40]
00408782  dfe0                      FNSTSW AX
00408784  dd4240                    FLD double ptr [EDX + 0x40]
00408787  f6c441                    TEST AH,0x41
0040878a  7508                      JNZ LAB_00408794
0040878c  dc25e0794400              FSUB double ptr [DAT_004479e0]  ; DAT_004479e0
00408792  eb06                      JMP LAB_0040879a
LAB_00408794:
00408794  dc05e0794400              FADD double ptr [DAT_004479e0]  ; DAT_004479e0
LAB_0040879a:
0040879a  dd5a40                    FSTP double ptr [EDX + 0x40]
0040879d  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004087a4  dd0550794400              FLD double ptr [DAT_00447950]  ; DAT_00447950
004087aa  dc5140                    FCOM double ptr [ECX + 0x40]
004087ad  dfe0                      FNSTSW AX
004087af  f6c405                    TEST AH,0x5
004087b2  7a05                      JP LAB_004087b9
004087b4  dd5940                    FSTP double ptr [ECX + 0x40]
004087b7  eb02                      JMP LAB_004087bb
LAB_004087b9:
004087b9  ddd8                      FSTP ST0
LAB_004087bb:
004087bb  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
004087c2  dd0548794400              FLD double ptr [DAT_00447948]  ; DAT_00447948
004087c8  dc5140                    FCOM double ptr [ECX + 0x40]
004087cb  dfe0                      FNSTSW AX
004087cd  f6c441                    TEST AH,0x41
004087d0  7505                      JNZ LAB_004087d7
004087d2  dd5940                    FSTP double ptr [ECX + 0x40]
004087d5  eb02                      JMP LAB_004087d9
LAB_004087d7:
004087d7  ddd8                      FSTP ST0
LAB_004087d9:
004087d9  83fb02                    CMP EBX,0x2
004087dc  0f8495000000              JZ LAB_00408877
004087e2  83fb04                    CMP EBX,0x4
004087e5  0f848c000000              JZ LAB_00408877
004087eb  83fb0e                    CMP EBX,0xe
004087ee  0f8483000000              JZ LAB_00408877
004087f4  83fb0c                    CMP EBX,0xc
004087f7  747e                      JZ LAB_00408877
004087f9  83fb07                    CMP EBX,0x7
004087fc  0f8593000000              JNZ LAB_00408895
00408802  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408809  dd05c0794400              FLD double ptr [DAT_004479c0]  ; DAT_004479c0
0040880f  dc5948                    FCOMP double ptr [ECX + 0x48]
00408812  dfe0                      FNSTSW AX
00408814  f6c441                    TEST AH,0x41
00408817  750c                      JNZ LAB_00408825
00408819  dd4148                    FLD double ptr [ECX + 0x48]
0040881c  dc05c8794400              FADD double ptr [DAT_004479c8]  ; DAT_004479c8
00408822  dd5948                    FSTP double ptr [ECX + 0x48]
LAB_00408825:
00408825  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040882c  dd4048                    FLD double ptr [EAX + 0x48]
0040882f  b9e7ffffff                MOV ECX,0xffffffe7
00408834  dc4060                    FADD double ptr [EAX + 0x60]
00408837  dd5860                    FSTP double ptr [EAX + 0x60]
0040883a  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408841  394814                    CMP dword ptr [EAX + 0x14],ECX
00408844  7e4f                      JLE LAB_00408895
00408846  c740703c000000            MOV dword ptr [EAX + 0x70],0x3c
0040884d  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408854  894a14                    MOV dword ptr [EDX + 0x14],ECX
00408857  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
0040885e  dd5050                    FST double ptr [EAX + 0x50]
00408861  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408868  dd5140                    FST double ptr [ECX + 0x40]
0040886b  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408872  dd5248                    FST double ptr [EDX + 0x48]
00408875  eb1e                      JMP LAB_00408895
LAB_00408877:
00408877  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040887e  dd05107a4400              FLD double ptr [DAT_00447a10]  ; DAT_00447a10
00408884  dc5160                    FCOM double ptr [ECX + 0x60]
00408887  dfe0                      FNSTSW AX
00408889  f6c405                    TEST AH,0x5
0040888c  7a05                      JP LAB_00408893
0040888e  dd5960                    FSTP double ptr [ECX + 0x60]
00408891  eb02                      JMP LAB_00408895
LAB_00408893:
00408893  ddd8                      FSTP ST0
LAB_00408895:
00408895  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
0040889c  dc5140                    FCOM double ptr [ECX + 0x40]
0040889f  dfe0                      FNSTSW AX
004088a1  f6c405                    TEST AH,0x5
004088a4  7a09                      JP LAB_004088af
004088a6  c6818000000000            MOV byte ptr [ECX + 0x80],0x0
004088ad  eb07                      JMP LAB_004088b6
LAB_004088af:
004088af  c6818000000001            MOV byte ptr [ECX + 0x80],0x1
LAB_004088b6:
004088b6  8bb4be94010000            MOV ESI,dword ptr [ESI + EDI*0x4 + 0x194]
004088bd  dd4640                    FLD double ptr [ESI + 0x40]
004088c0  d8d1                      FCOM
004088c2  dfe0                      FNSTSW AX
004088c4  ddd9                      FSTP ST1
004088c6  f6c405                    TEST AH,0x5
004088c9  7a02                      JP LAB_004088cd
004088cb  d9e0                      FCHS
LAB_004088cd:
004088cd  83fb02                    CMP EBX,0x2
004088d0  0f8548e9ffff              JNZ LAB_0040721e
004088d6  dd05b8794400              FLD double ptr [DAT_004479b8]  ; DAT_004479b8
004088dc  d8d9                      FCOMP
004088de  dfe0                      FNSTSW AX
004088e0  f6c405                    TEST AH,0x5
004088e3  0f8ad2fcffff              JP LAB_004085bb
004088e9  e9a6fcffff                JMP LAB_00408594
LAB_004088ee:
004088ee  83f801                    CMP EAX,0x1
004088f1  0f8429e9ffff              JZ LAB_00407220
004088f7  83f802                    CMP EAX,0x2
004088fa  0f8420e9ffff              JZ LAB_00407220
00408900  c7467001000000            MOV dword ptr [ESI + 0x70],0x1
00408907  5f                        POP EDI
00408908  5e                        POP ESI
00408909  5b                        POP EBX
0040890a  8be5                      MOV ESP,EBP
0040890c  5d                        POP EBP
0040890d  c20400                    RET 0x4
LAB_00408910:
00408910  33c9                      XOR ECX,ECX
00408912  ddd8                      FSTP ST0
00408914  83f809                    CMP EAX,0x9
00408917  894c243c                  MOV dword ptr [ESP + local_684],ECX
0040891b  7508                      JNZ LAB_00408925
0040891d  c744243c04000000          MOV dword ptr [ESP + local_684],0x4
LAB_00408925:
00408925  83f806                    CMP EAX,0x6
00408928  894c2424                  MOV dword ptr [ESP + local_69c],ECX
0040892c  c74424280a000000          MOV dword ptr [ESP + local_698],0xa
00408934  7508                      JNZ LAB_0040893e
00408936  c744242807000000          MOV dword ptr [ESP + local_698],0x7
LAB_0040893e:
0040893e  8b5c2430                  MOV EBX,dword ptr [ESP + local_690]
00408942  894c2438                  MOV dword ptr [ESP + local_688],ECX
00408946  eb08                      JMP LAB_00408950
LAB_00408950:
00408950  33c9                      XOR ECX,ECX
00408952  8d8694010000              LEA EAX,[ESI + 0x194]
00408958  894c242c                  MOV dword ptr [ESP + local_694],ECX
0040895c  89442434                  MOV dword ptr [ESP + local_68c],EAX
LAB_00408960:
00408960  807c310401                CMP byte ptr [ECX + ESI*0x1 + 0x4],0x1
00408965  0f85f1020000              JNZ LAB_00408c5c
0040896b  8b00                      MOV EAX,dword ptr [EAX]
0040896d  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00408973  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0040897a  0f85dc020000              JNZ LAB_00408c5c
00408980  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408987  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
0040898d  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
00408993  0f84c3020000              JZ LAB_00408c5c
00408999  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
004089a0  0f8eb6020000              JLE LAB_00408c5c
004089a6  8b542424                  MOV EDX,dword ptr [ESP + local_69c]
004089aa  3b54243c                  CMP EDX,dword ptr [ESP + local_684]
004089ae  7c0b                      JL LAB_004089bb
004089b0  837c243800                CMP dword ptr [ESP + local_688],0x0
004089b5  0f85a1020000              JNZ LAB_00408c5c
LAB_004089bb:
004089bb  8344242401                ADD dword ptr [ESP + local_69c],0x1
004089c0  83cbff                    OR EBX,0xffffffff
004089c3  b832000000                MOV EAX,0x32
LAB_004089c8:
004089c8  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
004089cd  740c                      JZ LAB_004089db
004089cf  83c001                    ADD EAX,0x1
004089d2  3d90010000                CMP EAX,0x190
004089d7  7cef                      JL LAB_004089c8
004089d9  eb02                      JMP LAB_004089dd
LAB_004089db:
004089db  8bd8                      MOV EBX,EAX
LAB_004089dd:
004089dd  83fbff                    CMP EBX,-0x1
004089e0  0f846c020000              JZ LAB_00408c52
004089e6  8b442418                  MOV EAX,dword ptr [ESP + local_6a8]
004089ea  83f806                    CMP EAX,0x6
004089ed  750a                      JNZ LAB_004089f9
004089ef  c744241cdc000000          MOV dword ptr [ESP + local_6a4],0xdc
004089f7  eb1a                      JMP LAB_00408a13
LAB_004089f9:
004089f9  83f809                    CMP EAX,0x9
004089fc  7515                      JNZ LAB_00408a13
004089fe  6a02                      PUSH 0x2
00408a00  6a0d                      PUSH 0xd
00408a02  e869e70000                CALL FUN_00417170  ; FUN_00417170
00408a07  83c408                    ADD ESP,0x8
00408a0a  05dd000000                ADD EAX,0xdd
00408a0f  8944241c                  MOV dword ptr [ESP + local_6a4],EAX
LAB_00408a13:
00408a13  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00408a19  8b918023d804              MOV EDX,dword ptr [ECX + 0x4d82380]
00408a1f  33c0                      XOR EAX,EAX
00408a21  85d2                      TEST EDX,EDX
00408a23  89542430                  MOV dword ptr [ESP + local_690],EDX
00408a27  0f8e25020000              JLE LAB_00408c52
00408a2d  894c2420                  MOV dword ptr [ESP + local_6a0],ECX
00408a31  8b4c241c                  MOV ECX,dword ptr [ESP + local_6a4]
00408a35  eb09                      JMP LAB_00408a40
LAB_00408a40:
00408a40  8b542420                  MOV EDX,dword ptr [ESP + local_6a0]
00408a44  8b12                      MOV EDX,dword ptr [EDX]
00408a46  398af4060000              CMP dword ptr [EDX + 0x6f4],ECX
00408a4c  7413                      JZ LAB_00408a61
00408a4e  8344242004                ADD dword ptr [ESP + local_6a0],0x4
00408a53  83c001                    ADD EAX,0x1
00408a56  3b442430                  CMP EAX,dword ptr [ESP + local_690]
00408a5a  7ce4                      JL LAB_00408a40
00408a5c  e9f1010000                JMP LAB_00408c52
LAB_00408a61:
00408a61  83f8ff                    CMP EAX,-0x1
00408a64  0f84e8010000              JZ LAB_00408c52
00408a6a  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
00408a70  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
00408a73  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00408a7a  89442430                  MOV dword ptr [ESP + local_690],EAX
00408a7e  894c2420                  MOV dword ptr [ESP + local_6a0],ECX
00408a82  e849d7ffff                CALL FUN_004061d0  ; FUN_004061d0
00408a87  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00408a8d  837c241806                CMP dword ptr [ESP + local_6a8],0x6
00408a92  8b442420                  MOV EAX,dword ptr [ESP + local_6a0]
00408a96  8b4c2430                  MOV ECX,dword ptr [ESP + local_690]
00408a9a  898868030000              MOV dword ptr [EAX + 0x368],ECX
00408aa0  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
00408aa6  dd5858                    FSTP double ptr [EAX + 0x58]
00408aa9  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00408aaf  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
00408ab5  dd5860                    FSTP double ptr [EAX + 0x60]
00408ab8  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00408abe  dd5868                    FSTP double ptr [EAX + 0x68]
00408ac1  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408ac8  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
00408ace  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408ad5  898854030000              MOV dword ptr [EAX + 0x354],ECX
00408adb  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408ae2  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00408ae5  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408aec  894810                    MOV dword ptr [EAX + 0x10],ECX
00408aef  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408af6  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
00408af9  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b00  894814                    MOV dword ptr [EAX + 0x14],ECX
00408b03  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408b0a  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
00408b0d  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b14  894818                    MOV dword ptr [EAX + 0x18],ECX
00408b17  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408b1e  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
00408b24  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b2b  898864030000              MOV dword ptr [EAX + 0x364],ECX
00408b31  8b94be94010000            MOV EDX,dword ptr [ESI + EDI*0x4 + 0x194]
00408b38  dd4258                    FLD double ptr [EDX + 0x58]
00408b3b  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b42  dd5858                    FSTP double ptr [EAX + 0x58]
00408b45  8b8cbe94010000            MOV ECX,dword ptr [ESI + EDI*0x4 + 0x194]
00408b4c  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b53  dd4160                    FLD double ptr [ECX + 0x60]
00408b56  dd5a60                    FSTP double ptr [EDX + 0x60]
00408b59  8b84be94010000            MOV EAX,dword ptr [ESI + EDI*0x4 + 0x194]
00408b60  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b67  dd4068                    FLD double ptr [EAX + 0x68]
00408b6a  dd5968                    FSTP double ptr [ECX + 0x68]
00408b6d  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b74  c7427000000000            MOV dword ptr [EDX + 0x70],0x0
00408b7b  7556                      JNZ LAB_00408bd3
00408b7d  8b442434                  MOV EAX,dword ptr [ESP + local_68c]
00408b81  8b10                      MOV EDX,dword ptr [EAX]
00408b83  8b5210                    MOV EDX,dword ptr [EDX + 0x10]
00408b86  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00408b8d  2b5110                    SUB EDX,dword ptr [ECX + 0x10]
00408b90  b81f85eb51                MOV EAX,0x51eb851f
00408b95  f7ea                      IMUL EDX
00408b97  c1fa04                    SAR EDX,0x4
00408b9a  8bc2                      MOV EAX,EDX
00408b9c  c1e81f                    SHR EAX,0x1f
00408b9f  03c2                      ADD EAX,EDX
00408ba1  89442430                  MOV dword ptr [ESP + local_690],EAX
00408ba5  6a04                      PUSH 0x4
00408ba7  6a0e                      PUSH 0xe
00408ba9  db442438                  FILD dword ptr [ESP + local_690]
00408bad  dd5940                    FSTP double ptr [ECX + 0x40]
00408bb0  e8bbe50000                CALL FUN_00417170  ; FUN_00417170
00408bb5  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00408bbc  b9fcffffff                MOV ECX,0xfffffffc
00408bc1  83c408                    ADD ESP,0x8
00408bc4  2bc8                      SUB ECX,EAX
00408bc6  894c2430                  MOV dword ptr [ESP + local_690],ECX
00408bca  db442430                  FILD dword ptr [ESP + local_690]
00408bce  dd5a48                    FSTP double ptr [EDX + 0x48]
00408bd1  eb4f                      JMP LAB_00408c22
LAB_00408bd3:
00408bd3  837c241809                CMP dword ptr [ESP + local_6a8],0x9
00408bd8  7548                      JNZ LAB_00408c22
00408bda  6a15                      PUSH 0x15
00408bdc  6a0f                      PUSH 0xf
00408bde  e88de50000                CALL FUN_00417170  ; FUN_00417170
00408be3  83e80b                    SUB EAX,0xb
00408be6  89442438                  MOV dword ptr [ESP + local_690],EAX
00408bea  db442438                  FILD dword ptr [ESP + local_690]
00408bee  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408bf5  6a28                      PUSH 0x28
00408bf7  6a10                      PUSH 0x10
00408bf9  dd5840                    FSTP double ptr [EAX + 0x40]
00408bfc  e86fe50000                CALL FUN_00417170  ; FUN_00417170
00408c01  89442440                  MOV dword ptr [ESP + local_690],EAX
00408c05  db442440                  FILD dword ptr [ESP + local_690]
00408c09  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00408c10  83c410                    ADD ESP,0x10
00408c13  dc3540794400              FDIV double ptr [DAT_00447940]  ; DAT_00447940
00408c19  dc2dd8794400              FSUBR double ptr [DAT_004479d8]  ; DAT_004479d8
00408c1f  dd5948                    FSTP double ptr [ECX + 0x48]
LAB_00408c22:
00408c22  8b949e94010000            MOV EDX,dword ptr [ESI + EBX*0x4 + 0x194]
00408c29  d9ee                      FLDZ
00408c2b  dd5a50                    FSTP double ptr [EDX + 0x50]
00408c2e  8b849e94010000            MOV EAX,dword ptr [ESI + EBX*0x4 + 0x194]
00408c35  8b54242c                  MOV EDX,dword ptr [ESP + local_694]
00408c39  c6808000000000            MOV byte ptr [EAX + 0x80],0x0
00408c40  8b8c9e94010000            MOV ECX,dword ptr [ESI + EBX*0x4 + 0x194]
00408c47  8991f8030000              MOV dword ptr [ECX + 0x3f8],EDX
00408c4d  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
LAB_00408c52:
00408c52  8b442424                  MOV EAX,dword ptr [ESP + local_69c]
00408c56  3b442428                  CMP EAX,dword ptr [ESP + local_698]
00408c5a  7d26                      JGE LAB_00408c82
LAB_00408c5c:
00408c5c  8b4c242c                  MOV ECX,dword ptr [ESP + local_694]
00408c60  8b442434                  MOV EAX,dword ptr [ESP + local_68c]
00408c64  83c101                    ADD ECX,0x1
00408c67  83c004                    ADD EAX,0x4
00408c6a  81f990010000              CMP ECX,0x190
00408c70  894c242c                  MOV dword ptr [ESP + local_694],ECX
00408c74  89442434                  MOV dword ptr [ESP + local_68c],EAX
00408c78  0f8ce2fcffff              JL LAB_00408960
00408c7e  8b442424                  MOV EAX,dword ptr [ESP + local_69c]
LAB_00408c82:
00408c82  8344243801                ADD dword ptr [ESP + local_688],0x1
00408c87  3b44243c                  CMP EAX,dword ptr [ESP + local_684]
00408c8b  7d13                      JGE LAB_00408ca0
00408c8d  85c0                      TEST EAX,EAX
00408c8f  740f                      JZ LAB_00408ca0
00408c91  83fbff                    CMP EBX,-0x1
00408c94  740a                      JZ LAB_00408ca0
00408c96  3b442428                  CMP EAX,dword ptr [ESP + local_698]
00408c9a  0f8cb0fcffff              JL LAB_00408950
LAB_00408ca0:
00408ca0  c644370400                MOV byte ptr [EDI + ESI*0x1 + 0x4],0x0
00408ca5  5f                        POP EDI
00408ca6  5e                        POP ESI
00408ca7  5b                        POP EBX
00408ca8  8be5                      MOV ESP,EBP
00408caa  5d                        POP EBP
00408cab  c20400                    RET 0x4
