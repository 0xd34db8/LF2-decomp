; Function: ad_banner_render (FUN_00423b00)
; Entry: 0x00423b00
; Size: 2004 bytes

FUN_00423b00:
00423b00  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
00423b06  83ec08                    SUB ESP,0x8
00423b09  85d2                      TEST EDX,EDX
00423b0b  0f849e070000              JZ LAB_004242af
00423b11  833a00                    CMP dword ptr [EDX],0x0
00423b14  0f8495070000              JZ LAB_004242af
00423b1a  8b0d80d74400              MOV ECX,dword ptr [DAT_0044d780]  ; DAT_0044d780
00423b20  53                        PUSH EBX
00423b21  8b1da43d4500              MOV EBX,dword ptr [DAT_00453da4]  ; DAT_00453da4
00423b27  55                        PUSH EBP
00423b28  56                        PUSH ESI
00423b29  81c3c7000000              ADD EBX,0xc7
00423b2f  33f6                      XOR ESI,ESI
00423b31  83f9ff                    CMP ECX,-0x1
00423b34  57                        PUSH EDI
00423b35  bd4e020000                MOV EBP,0x24e
00423b3a  0f85c9000000              JNZ LAB_00423c09
00423b40  a1d0464500                MOV EAX,[DAT_004546d0]  ; DAT_004546d0
00423b45  85c0                      TEST EAX,EAX
00423b47  7e0b                      JLE LAB_00423b54
00423b49  803df84645003f            CMP byte ptr [DAT_004546f8],0x3f  ; DAT_004546f8
00423b50  7402                      JZ LAB_00423b54
00423b52  8bf0                      MOV ESI,EAX
LAB_00423b54:
00423b54  a1d4464500                MOV EAX,[DAT_004546d4]  ; DAT_004546d4
00423b59  3bf0                      CMP ESI,EAX
00423b5b  7d0b                      JGE LAB_00423b68
00423b5d  803d5c4745003f            CMP byte ptr [DAT_0045475c],0x3f  ; DAT_0045475c
00423b64  7402                      JZ LAB_00423b68
00423b66  8bf0                      MOV ESI,EAX
LAB_00423b68:
00423b68  a1d8464500                MOV EAX,[DAT_004546d8]  ; DAT_004546d8
00423b6d  3bf0                      CMP ESI,EAX
00423b6f  7d0b                      JGE LAB_00423b7c
00423b71  803dc04745003f            CMP byte ptr [DAT_004547c0],0x3f  ; DAT_004547c0
00423b78  7402                      JZ LAB_00423b7c
00423b7a  8bf0                      MOV ESI,EAX
LAB_00423b7c:
00423b7c  a1dc464500                MOV EAX,[DAT_004546dc]  ; DAT_004546dc
00423b81  3bf0                      CMP ESI,EAX
00423b83  7d0b                      JGE LAB_00423b90
00423b85  803d244845003f            CMP byte ptr [DAT_00454824],0x3f  ; DAT_00454824
00423b8c  7402                      JZ LAB_00423b90
00423b8e  8bf0                      MOV ESI,EAX
LAB_00423b90:
00423b90  a1e0464500                MOV EAX,[DAT_004546e0]  ; DAT_004546e0
00423b95  3bf0                      CMP ESI,EAX
00423b97  7d0b                      JGE LAB_00423ba4
00423b99  803d884845003f            CMP byte ptr [DAT_00454888],0x3f  ; DAT_00454888
00423ba0  7402                      JZ LAB_00423ba4
00423ba2  8bf0                      MOV ESI,EAX
LAB_00423ba4:
00423ba4  a1e4464500                MOV EAX,[DAT_004546e4]  ; DAT_004546e4
00423ba9  3bf0                      CMP ESI,EAX
00423bab  7d0b                      JGE LAB_00423bb8
00423bad  803dec4845003f            CMP byte ptr [DAT_004548ec],0x3f  ; DAT_004548ec
00423bb4  7402                      JZ LAB_00423bb8
00423bb6  8bf0                      MOV ESI,EAX
LAB_00423bb8:
00423bb8  a1e8464500                MOV EAX,[DAT_004546e8]  ; DAT_004546e8
00423bbd  3bf0                      CMP ESI,EAX
00423bbf  7d0b                      JGE LAB_00423bcc
00423bc1  803d504945003f            CMP byte ptr [DAT_00454950],0x3f  ; DAT_00454950
00423bc8  7402                      JZ LAB_00423bcc
00423bca  8bf0                      MOV ESI,EAX
LAB_00423bcc:
00423bcc  a1ec464500                MOV EAX,[DAT_004546ec]  ; DAT_004546ec
00423bd1  3bf0                      CMP ESI,EAX
00423bd3  7d0b                      JGE LAB_00423be0
00423bd5  803db44945003f            CMP byte ptr [DAT_004549b4],0x3f  ; DAT_004549b4
00423bdc  7402                      JZ LAB_00423be0
00423bde  8bf0                      MOV ESI,EAX
LAB_00423be0:
00423be0  ff1550724400              CALL dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
00423be6  33d2                      XOR EDX,EDX
00423be8  f7f6                      DIV ESI
00423bea  c7051884450000000000      MOV dword ptr [DAT_00458418],0x0  ; DAT_00458418
00423bf4  c7051c84450004000000      MOV dword ptr [DAT_0045841c],0x4  ; DAT_0045841c
00423bfe  891580d74400              MOV dword ptr [DAT_0044d780],EDX  ; DAT_0044d780
00423c04  e9b0010000                JMP LAB_00423db9
LAB_00423c09:
00423c09  b8f8464500                MOV EAX,DAT_004546f8  ; DAT_004546f8
00423c0e  8bff                      MOV EDI,EDI
LAB_00423c10:
00423c10  390cb528294500            CMP dword ptr [ESI*0x4 + DAT_00452928],ECX  ; DAT_00452928, DAT_0045292c
00423c17  7f0e                      JG LAB_00423c27
00423c19  390cb5d0464500            CMP dword ptr [ESI*0x4 + DAT_004546d0],ECX  ; DAT_004546d0, DAT_004546d4
00423c20  7e05                      JLE LAB_00423c27
00423c22  80383f                    CMP byte ptr [EAX],0x3f  ; DAT_004546f8, DAT_0045475c
00423c25  7512                      JNZ LAB_00423c39
LAB_00423c27:
00423c27  83c064                    ADD EAX,0x64
00423c2a  83c601                    ADD ESI,0x1
00423c2d  3d184a4500                CMP EAX,DAT_00454a18  ; DAT_00454a18
00423c32  7cdc                      JL LAB_00423c10
00423c34  e980010000                JMP LAB_00423db9
LAB_00423c39:
00423c39  8b3cb5503f4500            MOV EDI,dword ptr [ESI*0x4 + 0x453f50]  ; DAT_00453f54
00423c40  a11c844500                MOV EAX,[DAT_0045841c]  ; DAT_0045841c
00423c45  8d4f0a                    LEA ECX,[EDI + 0xa]
00423c48  3bc1                      CMP EAX,ECX
00423c4a  893518844500              MOV dword ptr [DAT_00458418],ESI  ; DAT_00458418
00423c50  7d08                      JGE LAB_00423c5a
00423c52  83c001                    ADD EAX,0x1
00423c55  a31c844500                MOV [DAT_0045841c],EAX  ; DAT_0045841c
LAB_00423c5a:
00423c5a  83f804                    CMP EAX,0x4
00423c5d  7d14                      JGE LAB_00423c73
00423c5f  8bc8                      MOV ECX,EAX
00423c61  c1e104                    SHL ECX,0x4
00423c64  2bc8                      SUB ECX,EAX
00423c66  03c9                      ADD ECX,ECX
00423c68  03c9                      ADD ECX,ECX
00423c6a  bd14030000                MOV EBP,0x314
00423c6f  2be9                      SUB EBP,ECX
00423c71  eb22                      JMP LAB_00423c95
LAB_00423c73:
00423c73  8d4ff6                    LEA ECX,[EDI + -0xa]
00423c76  3bc1                      CMP EAX,ECX
00423c78  7e12                      JLE LAB_00423c8c
00423c7a  3bc7                      CMP EAX,EDI
00423c7c  7d12                      JGE LAB_00423c90
00423c7e  2bc7                      SUB EAX,EDI
00423c80  8d2c80                    LEA EBP,[EAX + EAX*0x4]
00423c83  8d2cad14030000            LEA EBP,[EBP*0x4 + 0x314]
00423c8a  eb09                      JMP LAB_00423c95
LAB_00423c8c:
00423c8c  3bc7                      CMP EAX,EDI
00423c8e  7c05                      JL LAB_00423c95
LAB_00423c90:
00423c90  bd48030000                MOV EBP,0x348
LAB_00423c95:
00423c95  8b442420                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00423c99  50                        PUSH EAX
00423c9a  6a00                      PUSH 0x0
00423c9c  6a01                      PUSH 0x1
00423c9e  8d4e02                    LEA ECX,[ESI + 0x2]
00423ca1  51                        PUSH ECX
00423ca2  53                        PUSH EBX
00423ca3  55                        PUSH EBP
00423ca4  8bca                      MOV ECX,EDX
00423ca6  e865b30100                CALL FUN_0043f010  ; FUN_0043f010
00423cab  813df04645004e020000      CMP dword ptr [DAT_004546f0],0x24e  ; DAT_004546f0
00423cb5  0f8efe000000              JLE LAB_00423db9
00423cbb  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00423cc0  3bc3                      CMP EAX,EBX
00423cc2  0f8ef1000000              JLE LAB_00423db9
00423cc8  8d93c2000000              LEA EDX,[EBX + 0xc2]
00423cce  3bc2                      CMP EAX,EDX
00423cd0  0f8de3000000              JGE LAB_00423db9
00423cd6  a11c844500                MOV EAX,[DAT_0045841c]  ; DAT_0045841c
00423cdb  3bc7                      CMP EAX,EDI
00423cdd  7e0c                      JLE LAB_00423ceb
00423cdf  c7051c84450000000000      MOV dword ptr [DAT_0045841c],0x0  ; DAT_0045841c
00423ce9  eb16                      JMP LAB_00423d01
LAB_00423ceb:
00423ceb  83f804                    CMP EAX,0x4
00423cee  7e11                      JLE LAB_00423d01
00423cf0  83c7f6                    ADD EDI,-0xa
00423cf3  3bc7                      CMP EAX,EDI
00423cf5  7d0a                      JGE LAB_00423d01
00423cf7  c7051c84450005000000      MOV dword ptr [DAT_0045841c],0x5  ; DAT_0045841c
LAB_00423d01:
00423d01  8d85c2000000              LEA EAX,[EBP + 0xc2]
00423d07  3d1a030000                CMP EAX,0x31a
00423d0c  7d5b                      JGE LAB_00423d69
00423d0e  68ffffff00                PUSH 0xffffff
00423d13  6a01                      PUSH 0x1
00423d15  68c6000000                PUSH 0xc6
00423d1a  53                        PUSH EBX
00423d1b  55                        PUSH EBP
00423d1c  e83f14ffff                CALL FUN_00415160  ; FUN_00415160
00423d21  68ffffff00                PUSH 0xffffff
00423d26  6a01                      PUSH 0x1
00423d28  68c6000000                PUSH 0xc6
00423d2d  8d8bc1000000              LEA ECX,[EBX + 0xc1]
00423d33  51                        PUSH ECX
00423d34  55                        PUSH EBP
00423d35  e82614ffff                CALL FUN_00415160  ; FUN_00415160
00423d3a  68ffffff00                PUSH 0xffffff
00423d3f  68c2000000                PUSH 0xc2
00423d44  6a01                      PUSH 0x1
00423d46  53                        PUSH EBX
00423d47  55                        PUSH EBP
00423d48  e81314ffff                CALL FUN_00415160  ; FUN_00415160
00423d4d  68ffffff00                PUSH 0xffffff
00423d52  68c2000000                PUSH 0xc2
00423d57  6a01                      PUSH 0x1
00423d59  8d95c5000000              LEA EDX,[EBP + 0xc5]
00423d5f  53                        PUSH EBX
00423d60  52                        PUSH EDX
00423d61  e8fa13ffff                CALL FUN_00415160  ; FUN_00415160
00423d66  83c450                    ADD ESP,0x50
LAB_00423d69:
00423d69  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00423d70  7547                      JNZ LAB_00423db9
00423d72  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00423d76  833800                    CMP dword ptr [EAX],0x0
00423d79  753e                      JNZ LAB_00423db9
00423d7b  6a00                      PUSH 0x0
00423d7d  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00423d82  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00423d8c  e89fdcfdff                CALL FUN_00401a30  ; FUN_00401a30
00423d91  682c010000                PUSH 0x12c
00423d96  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00423d9c  6bf664                    IMUL ESI,ESI,0x64
00423d9f  6a01                      PUSH 0x1
00423da1  6a00                      PUSH 0x0
00423da3  6a00                      PUSH 0x0
00423da5  81c6f8464500              ADD ESI,DAT_004546f8  ; DAT_004546f8
00423dab  56                        PUSH ESI  ; DAT_0045475c
00423dac  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00423db1  6a00                      PUSH 0x0
00423db3  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00423db9:
00423db9  33c0                      XOR EAX,EAX
00423dbb  803df84645003f            CMP byte ptr [DAT_004546f8],0x3f  ; DAT_004546f8
00423dc2  7405                      JZ LAB_00423dc9
00423dc4  b801000000                MOV EAX,0x1
LAB_00423dc9:
00423dc9  803d5c4745003f            CMP byte ptr [DAT_0045475c],0x3f  ; DAT_0045475c
00423dd0  7403                      JZ LAB_00423dd5
00423dd2  83c001                    ADD EAX,0x1
LAB_00423dd5:
00423dd5  803dc04745003f            CMP byte ptr [DAT_004547c0],0x3f  ; DAT_004547c0
00423ddc  7403                      JZ LAB_00423de1
00423dde  83c001                    ADD EAX,0x1
LAB_00423de1:
00423de1  803d244845003f            CMP byte ptr [DAT_00454824],0x3f  ; DAT_00454824
00423de8  7403                      JZ LAB_00423ded
00423dea  83c001                    ADD EAX,0x1
LAB_00423ded:
00423ded  803d884845003f            CMP byte ptr [DAT_00454888],0x3f  ; DAT_00454888
00423df4  7403                      JZ LAB_00423df9
00423df6  83c001                    ADD EAX,0x1
LAB_00423df9:
00423df9  803dec4845003f            CMP byte ptr [DAT_004548ec],0x3f  ; DAT_004548ec
00423e00  7403                      JZ LAB_00423e05
00423e02  83c001                    ADD EAX,0x1
LAB_00423e05:
00423e05  803d504945003f            CMP byte ptr [DAT_00454950],0x3f  ; DAT_00454950
00423e0c  7403                      JZ LAB_00423e11
00423e0e  83c001                    ADD EAX,0x1
LAB_00423e11:
00423e11  803db44945003f            CMP byte ptr [DAT_004549b4],0x3f  ; DAT_004549b4
00423e18  7403                      JZ LAB_00423e1d
00423e1a  83c001                    ADD EAX,0x1
LAB_00423e1d:
00423e1d  83f801                    CMP EAX,0x1
00423e20  0f8ecf010000              JLE LAB_00423ff5
00423e26  8b0df0464500              MOV ECX,dword ptr [DAT_004546f0]  ; DAT_004546f0
00423e2c  8d85a0000000              LEA EAX,[EBP + 0xa0]
00423e32  3bc8                      CMP ECX,EAX
00423e34  0f8ec6000000              JLE LAB_00423f00
00423e3a  8b15dc3c4500              MOV EDX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00423e40  8d73ee                    LEA ESI,[EBX + -0x12]
00423e43  3bd6                      CMP EDX,ESI
00423e45  0f8eb5000000              JLE LAB_00423f00
00423e4b  8db5b3000000              LEA ESI,[EBP + 0xb3]
00423e51  3bce                      CMP ECX,ESI
00423e53  0f8da7000000              JGE LAB_00423f00
00423e59  3bd3                      CMP EDX,EBX
00423e5b  0f8f9f000000              JG LAB_00423f00
00423e61  8b0d703f4500              MOV ECX,dword ptr [DAT_00453f70]  ; DAT_00453f70
00423e67  8b151c844500              MOV EDX,dword ptr [DAT_0045841c]  ; DAT_0045841c
00423e6d  3bd1                      CMP EDX,ECX
00423e6f  7e0c                      JLE LAB_00423e7d
00423e71  c7051c84450000000000      MOV dword ptr [DAT_0045841c],0x0  ; DAT_0045841c
00423e7b  eb16                      JMP LAB_00423e93
LAB_00423e7d:
00423e7d  83fa04                    CMP EDX,0x4
00423e80  7e11                      JLE LAB_00423e93
00423e82  83c1f6                    ADD ECX,-0xa
00423e85  3bd1                      CMP EDX,ECX
00423e87  7d0a                      JGE LAB_00423e93
00423e89  c7051c84450005000000      MOV dword ptr [DAT_0045841c],0x5  ; DAT_0045841c
LAB_00423e93:
00423e93  8b7c2420                  MOV EDI,dword ptr [ESP + Stack[0x8]]
00423e97  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00423e9d  57                        PUSH EDI
00423e9e  6a00                      PUSH 0x0
00423ea0  6a01                      PUSH 0x1
00423ea2  6a0a                      PUSH 0xa
00423ea4  8d73f2                    LEA ESI,[EBX + -0xe]
00423ea7  56                        PUSH ESI
00423ea8  50                        PUSH EAX
00423ea9  e862b10100                CALL FUN_0043f010  ; FUN_0043f010
00423eae  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00423eb5  7568                      JNZ LAB_00423f1f
00423eb7  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00423ebb  833900                    CMP dword ptr [ECX],0x0
00423ebe  755f                      JNZ LAB_00423f1f
00423ec0  a118844500                MOV EAX,[DAT_00458418]  ; DAT_00458418
00423ec5  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00423ecf  90                        NOP
LAB_00423ed0:
00423ed0  83e801                    SUB EAX,0x1
00423ed3  7905                      JNS LAB_00423eda
00423ed5  b807000000                MOV EAX,0x7
LAB_00423eda:
00423eda  8b0c8528294500            MOV ECX,dword ptr [EAX*0x4 + 0x452928]  ; DAT_00452944, DAT_00452940
00423ee1  85c9                      TEST ECX,ECX
00423ee3  890d80d74400              MOV dword ptr [DAT_0044d780],ECX  ; DAT_0044d780
00423ee9  7ce5                      JL LAB_00423ed0
00423eeb  8bd0                      MOV EDX,EAX
00423eed  6bd264                    IMUL EDX,EDX,0x64
00423ef0  80baf84645003f            CMP byte ptr [EDX + 0x4546f8],0x3f  ; DAT_004549b4, DAT_00454950
00423ef7  74d7                      JZ LAB_00423ed0
00423ef9  a318844500                MOV [DAT_00458418],EAX  ; DAT_00458418
00423efe  eb1f                      JMP LAB_00423f1f
LAB_00423f00:
00423f00  8b4c2420                  MOV ECX,dword ptr [ESP + Stack[0x8]]
00423f04  51                        PUSH ECX
00423f05  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00423f0b  6a00                      PUSH 0x0
00423f0d  6a01                      PUSH 0x1
00423f0f  6a08                      PUSH 0x8
00423f11  8d73f2                    LEA ESI,[EBX + -0xe]
00423f14  56                        PUSH ESI
00423f15  50                        PUSH EAX
00423f16  e8f5b00100                CALL FUN_0043f010  ; FUN_0043f010
00423f1b  8b7c2420                  MOV EDI,dword ptr [ESP + Stack[0x8]]
LAB_00423f1f:
00423f1f  8d85b3000000              LEA EAX,[EBP + 0xb3]
00423f25  3905f0464500              CMP dword ptr [DAT_004546f0],EAX  ; DAT_004546f0
00423f2b  0f8eb0000000              JLE LAB_00423fe1
00423f31  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00423f37  8d53ee                    LEA EDX,[EBX + -0x12]
00423f3a  3bca                      CMP ECX,EDX
00423f3c  0f8e9f000000              JLE LAB_00423fe1
00423f42  3bcb                      CMP ECX,EBX
00423f44  0f8f97000000              JG LAB_00423fe1
00423f4a  8b15703f4500              MOV EDX,dword ptr [DAT_00453f70]  ; DAT_00453f70
00423f50  8b0d1c844500              MOV ECX,dword ptr [DAT_0045841c]  ; DAT_0045841c
00423f56  3bca                      CMP ECX,EDX
00423f58  7e0c                      JLE LAB_00423f66
00423f5a  c7051c84450000000000      MOV dword ptr [DAT_0045841c],0x0  ; DAT_0045841c
00423f64  eb16                      JMP LAB_00423f7c
LAB_00423f66:
00423f66  83f904                    CMP ECX,0x4
00423f69  7e11                      JLE LAB_00423f7c
00423f6b  83c2f6                    ADD EDX,-0xa
00423f6e  3bca                      CMP ECX,EDX
00423f70  7d0a                      JGE LAB_00423f7c
00423f72  c7051c84450005000000      MOV dword ptr [DAT_0045841c],0x5  ; DAT_0045841c
LAB_00423f7c:
00423f7c  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00423f82  57                        PUSH EDI
00423f83  6a00                      PUSH 0x0
00423f85  6a01                      PUSH 0x1
00423f87  6a0b                      PUSH 0xb
00423f89  56                        PUSH ESI
00423f8a  50                        PUSH EAX
00423f8b  e880b00100                CALL FUN_0043f010  ; FUN_0043f010
00423f90  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00423f97  755c                      JNZ LAB_00423ff5
00423f99  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00423f9d  833800                    CMP dword ptr [EAX],0x0
00423fa0  7553                      JNZ LAB_00423ff5
00423fa2  a118844500                MOV EAX,[DAT_00458418]  ; DAT_00458418
00423fa7  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
LAB_00423fb1:
00423fb1  83c001                    ADD EAX,0x1
00423fb4  83f808                    CMP EAX,0x8
00423fb7  7c02                      JL LAB_00423fbb
00423fb9  33c0                      XOR EAX,EAX
LAB_00423fbb:
00423fbb  8b0c8528294500            MOV ECX,dword ptr [EAX*0x4 + DAT_00452928]  ; DAT_00452928, DAT_0045292c
00423fc2  85c9                      TEST ECX,ECX
00423fc4  890d80d74400              MOV dword ptr [DAT_0044d780],ECX  ; DAT_0044d780
00423fca  7ce5                      JL LAB_00423fb1
00423fcc  8bc8                      MOV ECX,EAX
00423fce  6bc964                    IMUL ECX,ECX,0x64
00423fd1  80b9f84645003f            CMP byte ptr [ECX + DAT_004546f8],0x3f  ; DAT_004546f8, DAT_0045475c
00423fd8  74d7                      JZ LAB_00423fb1
00423fda  a318844500                MOV [DAT_00458418],EAX  ; DAT_00458418
00423fdf  eb14                      JMP LAB_00423ff5
LAB_00423fe1:
00423fe1  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00423fe7  57                        PUSH EDI
00423fe8  6a00                      PUSH 0x0
00423fea  6a01                      PUSH 0x1
00423fec  6a09                      PUSH 0x9
00423fee  56                        PUSH ESI
00423fef  50                        PUSH EAX
00423ff0  e81bb00100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00423ff5:
00423ff5  8b542420                  MOV EDX,dword ptr [ESP + Stack[0x8]]
00423ff9  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
00423fff  52                        PUSH EDX
00424000  6a00                      PUSH 0x0
00424002  6a01                      PUSH 0x1
00424004  6a0a                      PUSH 0xa
00424006  b8e7030000                MOV EAX,0x3e7
0042400b  68a6010000                PUSH 0x1a6
00424010  6a00                      PUSH 0x0
00424012  89442428                  MOV dword ptr [ESP + local_8],EAX
00424016  8944242c                  MOV dword ptr [ESP + local_4],EAX
0042401a  e8f1af0100                CALL FUN_0043f010  ; FUN_0043f010
0042401f  33ed                      XOR EBP,EBP
00424021  bb184a4500                MOV EBX,DAT_00454a18  ; DAT_00454a18
00424026  eb08                      JMP LAB_00424030
LAB_00424030:
00424030  8b34adb8834500            MOV ESI,dword ptr [EBP*0x4 + DAT_004583b8]  ; DAT_004583b8, DAT_004583bc
00424037  83fe9d                    CMP ESI,-0x63
0042403a  0f8451010000              JZ LAB_00424191
00424040  803b3f                    CMP byte ptr [EBX],0x3f  ; DAT_00454a18, DAT_00454a7c
00424043  0f8448010000              JZ LAB_00424191
00424049  39742410                  CMP dword ptr [ESP + local_8],ESI
0042404d  7e04                      JLE LAB_00424053
0042404f  89742410                  MOV dword ptr [ESP + local_8],ESI
LAB_00424053:
00424053  8b0cad083c4500            MOV ECX,dword ptr [EBP*0x4 + DAT_00453c08]  ; DAT_00453c08, DAT_00453c0c
0042405a  394c2414                  CMP dword ptr [ESP + local_4],ECX
0042405e  7e04                      JLE LAB_00424064
00424060  894c2414                  MOV dword ptr [ESP + local_4],ECX
LAB_00424064:
00424064  3935f0464500              CMP dword ptr [DAT_004546f0],ESI  ; DAT_004546f0
0042406a  0f8e21010000              JLE LAB_00424191
00424070  8b3cad703f4500            MOV EDI,dword ptr [EBP*0x4 + DAT_00453f70]  ; DAT_00453f70, DAT_00453f74
00424077  8d0437                    LEA EAX,[EDI + ESI*0x1]
0042407a  3905f0464500              CMP dword ptr [DAT_004546f0],EAX  ; DAT_004546f0
00424080  0f8d0b010000              JGE LAB_00424191
00424086  390ddc3c4500              CMP dword ptr [DAT_00453cdc],ECX  ; DAT_00453cdc
0042408c  0f8eff000000              JLE LAB_00424191
00424092  8b14ade03c4500            MOV EDX,dword ptr [EBP*0x4 + DAT_00453ce0]  ; DAT_00453ce0
00424099  03d1                      ADD EDX,ECX
0042409b  3915dc3c4500              CMP dword ptr [DAT_00453cdc],EDX  ; DAT_00453cdc
004240a1  7c13                      JL LAB_004240b6
004240a3  b8abaaaaaa                MOV EAX,0xaaaaaaab
004240a8  f7e5                      MUL EBP
004240aa  c1ea02                    SHR EDX,0x2
004240ad  83fa03                    CMP EDX,0x3
004240b0  0f85db000000              JNZ LAB_00424191
LAB_004240b6:
004240b6  68ffffff00                PUSH 0xffffff
004240bb  6a01                      PUSH 0x1
004240bd  57                        PUSH EDI
004240be  51                        PUSH ECX
004240bf  56                        PUSH ESI
004240c0  e89b10ffff                CALL FUN_00415160  ; FUN_00415160
004240c5  8b04ad703f4500            MOV EAX,dword ptr [EBP*0x4 + DAT_00453f70]  ; DAT_00453f70
004240cc  8b0cad083c4500            MOV ECX,dword ptr [EBP*0x4 + DAT_00453c08]  ; DAT_00453c08
004240d3  8b14ade03c4500            MOV EDX,dword ptr [EBP*0x4 + DAT_00453ce0]  ; DAT_00453ce0
004240da  68ffffff00                PUSH 0xffffff
004240df  6a01                      PUSH 0x1
004240e1  50                        PUSH EAX
004240e2  8d4411ff                  LEA EAX,[ECX + EDX*0x1 + -0x1]
004240e6  8b0cadb8834500            MOV ECX,dword ptr [EBP*0x4 + DAT_004583b8]  ; DAT_004583b8
004240ed  50                        PUSH EAX
004240ee  51                        PUSH ECX
004240ef  e86c10ffff                CALL FUN_00415160  ; FUN_00415160
004240f4  8b14ade03c4500            MOV EDX,dword ptr [EBP*0x4 + DAT_00453ce0]  ; DAT_00453ce0
004240fb  8b04ad083c4500            MOV EAX,dword ptr [EBP*0x4 + DAT_00453c08]  ; DAT_00453c08
00424102  8b0cadb8834500            MOV ECX,dword ptr [EBP*0x4 + DAT_004583b8]  ; DAT_004583b8
00424109  68ffffff00                PUSH 0xffffff
0042410e  52                        PUSH EDX
0042410f  6a01                      PUSH 0x1
00424111  50                        PUSH EAX
00424112  51                        PUSH ECX
00424113  e84810ffff                CALL FUN_00415160  ; FUN_00415160
00424118  8b14ade03c4500            MOV EDX,dword ptr [EBP*0x4 + DAT_00453ce0]  ; DAT_00453ce0
0042411f  8b04ad083c4500            MOV EAX,dword ptr [EBP*0x4 + DAT_00453c08]  ; DAT_00453c08
00424126  8b0cad703f4500            MOV ECX,dword ptr [EBP*0x4 + DAT_00453f70]  ; DAT_00453f70
0042412d  68ffffff00                PUSH 0xffffff
00424132  52                        PUSH EDX
00424133  8b14adb8834500            MOV EDX,dword ptr [EBP*0x4 + DAT_004583b8]  ; DAT_004583b8
0042413a  6a01                      PUSH 0x1
0042413c  50                        PUSH EAX
0042413d  8d4411ff                  LEA EAX,[ECX + EDX*0x1 + -0x1]
00424141  50                        PUSH EAX
00424142  e81910ffff                CALL FUN_00415160  ; FUN_00415160
00424147  83c450                    ADD ESP,0x50
0042414a  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00424151  753e                      JNZ LAB_00424191
00424153  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x4]]
00424157  833900                    CMP dword ptr [ECX],0x0
0042415a  7535                      JNZ LAB_00424191
0042415c  6a00                      PUSH 0x0
0042415e  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00424163  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
0042416d  e8bed8fdff                CALL FUN_00401a30  ; FUN_00401a30
00424172  682c010000                PUSH 0x12c
00424177  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
0042417d  6a01                      PUSH 0x1
0042417f  6a00                      PUSH 0x0
00424181  6a00                      PUSH 0x0
00424183  53                        PUSH EBX  ; DAT_00454a18
00424184  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00424189  6a00                      PUSH 0x0
0042418b  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00424191:
00424191  83c364                    ADD EBX,0x64
00424194  83c501                    ADD EBP,0x1
00424197  81fb78534500              CMP EBX,DAT_00455378  ; DAT_00455378
0042419d  0f8c8dfeffff              JL LAB_00424030
004241a3  8b4c2410                  MOV ECX,dword ptr [ESP + local_8]
004241a7  81f9e7030000              CMP ECX,0x3e7
004241ad  7d28                      JGE LAB_004241d7
004241af  8b442414                  MOV EAX,dword ptr [ESP + local_4]
004241b3  3de7030000                CMP EAX,0x3e7
004241b8  7d1d                      JGE LAB_004241d7
004241ba  8b742420                  MOV ESI,dword ptr [ESP + Stack[0x8]]
004241be  56                        PUSH ESI
004241bf  6a00                      PUSH 0x0
004241c1  6a01                      PUSH 0x1
004241c3  6a0c                      PUSH 0xc
004241c5  83c0f6                    ADD EAX,-0xa
004241c8  50                        PUSH EAX
004241c9  51                        PUSH ECX
004241ca  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004241d0  e83bae0100                CALL FUN_0043f010  ; FUN_0043f010
004241d5  eb04                      JMP LAB_004241db
LAB_004241d7:
004241d7  8b742420                  MOV ESI,dword ptr [ESP + Stack[0x8]]
LAB_004241db:
004241db  8b15bc544500              MOV EDX,dword ptr [DAT_004554bc]  ; DAT_004554bc
004241e1  3b153cd04400              CMP EDX,dword ptr [DAT_0044d03c]  ; DAT_0044d03c
004241e7  0f8ebe000000              JLE LAB_004242ab
004241ed  803da83d45003f            CMP byte ptr [DAT_00453da8],0x3f  ; DAT_00453da8
004241f4  0f84b1000000              JZ LAB_004242ab
004241fa  a1b4114500                MOV EAX,[DAT_004511b4]  ; DAT_004511b4
004241ff  83c001                    ADD EAX,0x1
00424202  83f83c                    CMP EAX,0x3c
00424205  a3b4114500                MOV [DAT_004511b4],EAX  ; DAT_004511b4
0042420a  bf8d010000                MOV EDI,0x18d
0042420f  bb22000000                MOV EBX,0x22
00424214  0f8c99000000              JL LAB_004242b3
0042421a  c705b411450000000000      MOV dword ptr [DAT_004511b4],0x0  ; DAT_004511b4
LAB_00424224:
00424224  56                        PUSH ESI
00424225  6a00                      PUSH 0x0
00424227  6a01                      PUSH 0x1
00424229  6a01                      PUSH 0x1
LAB_0042422b:
0042422b  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
00424231  6a00                      PUSH 0x0
00424233  6a00                      PUSH 0x0
00424235  e8d6ad0100                CALL FUN_0043f010  ; FUN_0043f010
0042423a  393df0464500              CMP dword ptr [DAT_004546f0],EDI  ; DAT_004546f0
00424240  7d69                      JGE LAB_004242ab
00424242  391ddc3c4500              CMP dword ptr [DAT_00453cdc],EBX  ; DAT_00453cdc
00424248  7d61                      JGE LAB_004242ab
0042424a  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
00424250  56                        PUSH ESI
00424251  6a00                      PUSH 0x0
00424253  6a01                      PUSH 0x1
00424255  6a01                      PUSH 0x1
00424257  6a00                      PUSH 0x0
00424259  6a00                      PUSH 0x0
0042425b  e8b0ad0100                CALL FUN_0043f010  ; FUN_0043f010
00424260  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00424267  7542                      JNZ LAB_004242ab
00424269  8b44241c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0042426d  833800                    CMP dword ptr [EAX],0x0
00424270  7539                      JNZ LAB_004242ab
00424272  6a00                      PUSH 0x0
00424274  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00424279  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00424283  e8a8d7fdff                CALL FUN_00401a30  ; FUN_00401a30
00424288  682c010000                PUSH 0x12c
0042428d  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00424293  6a01                      PUSH 0x1
00424295  6a00                      PUSH 0x0
00424297  6a00                      PUSH 0x0
00424299  68a83d4500                PUSH DAT_00453da8  ; DAT_00453da8
0042429e  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
004242a3  6a00                      PUSH 0x0
004242a5  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_004242ab:
004242ab  5f                        POP EDI
004242ac  5e                        POP ESI
004242ad  5d                        POP EBP
004242ae  5b                        POP EBX
LAB_004242af:
004242af  83c408                    ADD ESP,0x8
004242b2  c3                        RET
LAB_004242b3:
004242b3  83f81e                    CMP EAX,0x1e
004242b6  0f8c68ffffff              JL LAB_00424224
004242bc  393df0464500              CMP dword ptr [DAT_004546f0],EDI  ; DAT_004546f0
004242c2  7d0c                      JGE LAB_004242d0
004242c4  391ddc3c4500              CMP dword ptr [DAT_00453cdc],EBX  ; DAT_00453cdc
004242ca  0f8c54ffffff              JL LAB_00424224
LAB_004242d0:
004242d0  56                        PUSH ESI
004242d1  6a00                      PUSH 0x0
004242d3  6a01                      PUSH 0x1
004242d5  6a00                      PUSH 0x0
004242d7  e94fffffff                JMP LAB_0042422b
