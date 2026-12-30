; Function: battle_mode (FUN_00438b40)
; Entry: 0x00438b40
; Size: 7397 bytes

FUN_00438b40:
00438b40  6aff                      PUSH -0x1
00438b42  689c614400                PUSH LAB_0044619c
00438b47  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
00438b4d  50                        PUSH EAX
00438b4e  81ec300a0000              SUB ESP,0xa30
00438b54  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00438b59  33c4                      XOR EAX,ESP
00438b5b  8984242c0a0000            MOV dword ptr [ESP + local_10],EAX
00438b62  53                        PUSH EBX
00438b63  55                        PUSH EBP
00438b64  56                        PUSH ESI
00438b65  57                        PUSH EDI
00438b66  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00438b6b  33c4                      XOR EAX,ESP
00438b6d  50                        PUSH EAX
00438b6e  8d8424440a0000            LEA EAX,[ESP + 0xa44]
00438b75  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
00438b7b  8b8424580a0000            MOV EAX,dword ptr [ESP + Stack[0x8]]
00438b82  8b94245c0a0000            MOV EDX,dword ptr [ESP + Stack[0xc]]
00438b89  8bb424540a0000            MOV ESI,dword ptr [ESP + Stack[0x4]]
00438b90  8944241c                  MOV dword ptr [ESP + local_a34],EAX
00438b94  8b8424600a0000            MOV EAX,dword ptr [ESP + Stack[0x10]]
00438b9b  89542438                  MOV dword ptr [ESP + local_a18],EDX
00438b9f  8b9424680a0000            MOV EDX,dword ptr [ESP + Stack[0x18]]
00438ba6  894c2428                  MOV dword ptr [ESP + local_a28],ECX
00438baa  89742424                  MOV dword ptr [ESP + local_a2c],ESI
00438bae  89442434                  MOV dword ptr [ESP + local_a1c],EAX
00438bb2  89542430                  MOV dword ptr [ESP + local_a20],EDX
00438bb6  e8b58fffff                CALL FUN_00431b70  ; FUN_00431b70
00438bbb  a174d74400                MOV EAX,[DAT_0044d774]  ; DAT_0044d774
00438bc0  33ed                      XOR EBP,EBP
00438bc2  83f801                    CMP EAX,0x1
00438bc5  0f85af010000              JNZ LAB_00438d7a
00438bcb  8b1d7cd34400              MOV EBX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
00438bd1  3bdd                      CMP EBX,EBP
00438bd3  7c71                      JL LAB_00438c46
LAB_00438bd5:
00438bd5  33f6                      XOR ESI,ESI
00438bd7  85db                      TEST EBX,EBX
00438bd9  7e63                      JLE LAB_00438c3e
00438bdb  8d3cad00000000            LEA EDI,[EBP*0x4 + 0x0]
LAB_00438be2:
00438be2  8b0cb588d34400            MOV ECX,dword ptr [ESI*0x4 + DAT_0044d388]  ; DAT_0044d388, DAT_0044d38c
00438be9  b856555555                MOV EAX,0x55555556
00438bee  f7e9                      IMUL ECX
00438bf0  8bca                      MOV ECX,EDX
00438bf2  c1e91f                    SHR ECX,0x1f
00438bf5  03ca                      ADD ECX,EDX
00438bf7  8b14b568d44400            MOV EDX,dword ptr [ESI*0x4 + DAT_0044d468]  ; DAT_0044d468, DAT_0044d46c
00438bfe  b856555555                MOV EAX,0x55555556
00438c03  f7ea                      IMUL EDX
00438c05  8bc2                      MOV EAX,EDX
00438c07  c1e81f                    SHR EAX,0x1f
00438c0a  03c2                      ADD EAX,EDX
00438c0c  83f801                    CMP EAX,0x1
00438c0f  7d09                      JGE LAB_00438c1a
00438c11  85c9                      TEST ECX,ECX
00438c13  7e05                      JLE LAB_00438c1a
00438c15  b801000000                MOV EAX,0x1
LAB_00438c1a:
00438c1a  2bc8                      SUB ECX,EAX
00438c1c  8987f8d54400              MOV dword ptr [EDI + DAT_0044d5f8],EAX  ; DAT_0044d5f8, DAT_0044d5fc
00438c22  898f50d64400              MOV dword ptr [EDI + DAT_0044d650],ECX  ; DAT_0044d650, DAT_0044d654
00438c28  790a                      JNS LAB_00438c34
00438c2a  c78750d6440000000000      MOV dword ptr [EDI + 0x44d650],0x0  ; DAT_0044d654
LAB_00438c34:
00438c34  83c601                    ADD ESI,0x1
00438c37  83c704                    ADD EDI,0x4
00438c3a  3bf3                      CMP ESI,EBX
00438c3c  7ca4                      JL LAB_00438be2
LAB_00438c3e:
00438c3e  03eb                      ADD EBP,EBX
00438c40  3beb                      CMP EBP,EBX
00438c42  7e91                      JLE LAB_00438bd5
00438c44  33ed                      XOR EBP,EBP
LAB_00438c46:
00438c46  68501f0000                PUSH 0x1f50
00438c4b  e85cc40000                CALL operator_new  ; operator_new
00438c50  83c404                    ADD ESP,0x4
00438c53  8944242c                  MOV dword ptr [ESP + local_a24],EAX
00438c57  3bc5                      CMP EAX,EBP
00438c59  89ac244c0a0000            MOV dword ptr [ESP + local_4],EBP
00438c60  7411                      JZ LAB_00438c73
00438c62  55                        PUSH EBP
00438c63  68cc9d4400                PUSH s_BATTLEMODE_00449dcc  ; s_BATTLEMODE_00449dcc, str="BATTLEMODE"
00438c68  6a40                      PUSH 0x40
00438c6a  8bc8                      MOV ECX,EAX
00438c6c  e8df610000                CALL FUN_0043ee50  ; FUN_0043ee50
00438c71  eb02                      JMP LAB_00438c75
LAB_00438c73:
00438c73  33c0                      XOR EAX,EAX
LAB_00438c75:
00438c75  83ceff                    OR ESI,0xffffffff
00438c78  68501f0000                PUSH 0x1f50
00438c7d  89b424500a0000            MOV dword ptr [ESP + local_4],ESI
00438c84  a3b01b4500                MOV [DAT_00451bb0],EAX  ; DAT_00451bb0
00438c89  e81ec40000                CALL operator_new  ; operator_new
00438c8e  83c404                    ADD ESP,0x4
00438c91  8944242c                  MOV dword ptr [ESP + local_a24],EAX
00438c95  3bc5                      CMP EAX,EBP
00438c97  c784244c0a000001000000    MOV dword ptr [ESP + local_4],0x1
00438ca2  7411                      JZ LAB_00438cb5
00438ca4  55                        PUSH EBP
00438ca5  68bc9d4400                PUSH s_BATTLETROOPS_00449dbc  ; s_BATTLETROOPS_00449dbc, str="BATTLETROOPS"
00438caa  6a40                      PUSH 0x40
00438cac  8bc8                      MOV ECX,EAX
00438cae  e89d610000                CALL FUN_0043ee50  ; FUN_0043ee50
00438cb3  eb02                      JMP LAB_00438cb7
LAB_00438cb5:
00438cb5  33c0                      XOR EAX,EAX
LAB_00438cb7:
00438cb7  8b3d7cd34400              MOV EDI,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
00438cbd  33ed                      XOR EBP,EBP
00438cbf  33d2                      XOR EDX,EDX
00438cc1  3bfd                      CMP EDI,EBP
00438cc3  89b4244c0a0000            MOV dword ptr [ESP + local_4],ESI
00438cca  a3ac1b4500                MOV [DAT_00451bac],EAX  ; DAT_00451bac
00438ccf  7e59                      JLE LAB_00438d2a
00438cd1  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
00438cd5  eb09                      JMP LAB_00438ce0
LAB_00438ce0:
00438ce0  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00438ce6  33c9                      XOR ECX,ECX
00438ce8  39a88023d804              CMP dword ptr [EAX + 0x4d82380],EBP
00438cee  7e33                      JLE LAB_00438d23
00438cf0  8b349550d34400            MOV ESI,dword ptr [EDX*0x4 + DAT_0044d350]  ; DAT_0044d350, DAT_0044d354
00438cf7  eb07                      JMP LAB_00438d00
LAB_00438d00:
00438d00  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
00438d03  39b0f4060000              CMP dword ptr [EAX + 0x6f4],ESI
00438d09  7507                      JNZ LAB_00438d12
00438d0b  890495381b4500            MOV dword ptr [EDX*0x4 + DAT_00451b38],EAX  ; DAT_00451b38
LAB_00438d12:
00438d12  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00438d18  83c101                    ADD ECX,0x1
00438d1b  3b888023d804              CMP ECX,dword ptr [EAX + 0x4d82380]
00438d21  7cdd                      JL LAB_00438d00
LAB_00438d23:
00438d23  83c201                    ADD EDX,0x1
00438d26  3bd7                      CMP EDX,EDI
00438d28  7cb6                      JL LAB_00438ce0
LAB_00438d2a:
00438d2a  8b0db01b4500              MOV ECX,dword ptr [DAT_00451bb0]  ; DAT_00451bb0
00438d30  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
00438d34  896910                    MOV dword ptr [ECX + 0x10],EBP
00438d37  89a9e0070000              MOV dword ptr [ECX + 0x7e0],EBP
00438d3d  c7818017000090010000      MOV dword ptr [ECX + 0x1780],0x190
00438d47  b8c1020000                MOV EAX,0x2c1
00438d4c  8981b00f0000              MOV dword ptr [ECX + 0xfb0],EAX
00438d52  896914                    MOV dword ptr [ECX + 0x14],EBP
00438d55  c781e4070000d7010000      MOV dword ptr [ECX + 0x7e4],0x1d7
00438d5f  8981b40f0000              MOV dword ptr [ECX + 0xfb4],EAX
00438d65  c7818417000010000000      MOV dword ptr [ECX + 0x1784],0x10
00438d6f  c7410c02000000            MOV dword ptr [ECX + 0xc],0x2
00438d76  33ed                      XOR EBP,EBP
00438d78  eb0b                      JMP LAB_00438d85
LAB_00438d7a:
00438d7a  83f8ff                    CMP EAX,-0x1
00438d7d  8b0db01b4500              MOV ECX,dword ptr [DAT_00451bb0]  ; DAT_00451bb0
00438d83  7520                      JNZ LAB_00438da5
LAB_00438d85:
00438d85  c70570d7440006000000      MOV dword ptr [DAT_0044d770],0x6  ; DAT_0044d770
00438d8f  c7056cd7440002000000      MOV dword ptr [DAT_0044d76c],0x2  ; DAT_0044d76c
00438d99  892da81b4500              MOV dword ptr [DAT_00451ba8],EBP  ; DAT_00451ba8
00438d9f  892d74d74400              MOV dword ptr [DAT_0044d774],EBP  ; DAT_0044d774
LAB_00438da5:
00438da5  8b44241c                  MOV EAX,dword ptr [ESP + local_a34]
00438da9  892d681b4500              MOV dword ptr [DAT_00451b68],EBP  ; DAT_00451b68
00438daf  892d641b4500              MOV dword ptr [DAT_00451b64],EBP  ; DAT_00451b64
00438db5  892d701b4500              MOV dword ptr [DAT_00451b70],EBP  ; DAT_00451b70
00438dbb  892d6c1b4500              MOV dword ptr [DAT_00451b6c],EBP  ; DAT_00451b6c
00438dc1  8b00                      MOV EAX,dword ptr [EAX]
00438dc3  3dc8000000                CMP EAX,0xc8
00438dc8  7e42                      JLE LAB_00438e0c
00438dca  3dd2000000                CMP EAX,0xd2
00438dcf  7d42                      JGE LAB_00438e13
00438dd1  56                        PUSH ESI
00438dd2  55                        PUSH EBP
00438dd3  55                        PUSH EBP
00438dd4  55                        PUSH EBP
00438dd5  c70568d7440050000000      MOV dword ptr [DAT_0044d768],0x50  ; DAT_0044d768
00438ddf  6a50                      PUSH 0x50
LAB_00438de1:
00438de1  8b1564d74400              MOV EDX,dword ptr [DAT_0044d764]  ; DAT_0044d764
00438de7  52                        PUSH EDX
00438de8  e823620000                CALL FUN_0043f010  ; FUN_0043f010
00438ded  a168d74400                MOV EAX,[DAT_0044d768]  ; DAT_0044d768
00438df2  8b0d64d74400              MOV ECX,dword ptr [DAT_0044d764]  ; DAT_0044d764
00438df8  56                        PUSH ESI
00438df9  55                        PUSH EBP
00438dfa  55                        PUSH EBP
00438dfb  6a01                      PUSH 0x1
00438dfd  0590010000                ADD EAX,0x190
00438e02  50                        PUSH EAX
00438e03  51                        PUSH ECX
00438e04  8b0db01b4500              MOV ECX,dword ptr [DAT_00451bb0]  ; DAT_00451bb0
00438e0a  eb38                      JMP LAB_00438e44
LAB_00438e0c:
00438e0c  3dd2000000                CMP EAX,0xd2
00438e11  7c19                      JL LAB_00438e2c
LAB_00438e13:
00438e13  3ddc000000                CMP EAX,0xdc
00438e18  7d12                      JGE LAB_00438e2c
00438e1a  56                        PUSH ESI
00438e1b  55                        PUSH EBP
00438e1c  55                        PUSH EBP
00438e1d  55                        PUSH EBP
00438e1e  c70568d744003c000000      MOV dword ptr [DAT_0044d768],0x3c  ; DAT_0044d768
00438e28  6a3c                      PUSH 0x3c
00438e2a  ebb5                      JMP LAB_00438de1
LAB_00438e2c:
00438e2c  8b1564d74400              MOV EDX,dword ptr [DAT_0044d764]  ; DAT_0044d764
00438e32  56                        PUSH ESI
00438e33  55                        PUSH EBP
00438e34  55                        PUSH EBP
00438e35  6aff                      PUSH -0x1
00438e37  6a21                      PUSH 0x21
00438e39  c70568d7440021000000      MOV dword ptr [DAT_0044d768],0x21  ; DAT_0044d768
00438e43  52                        PUSH EDX
LAB_00438e44:
00438e44  e8c7610000                CALL FUN_0043f010  ; FUN_0043f010
00438e49  a164d74400                MOV EAX,[DAT_0044d764]  ; DAT_0044d764
00438e4e  8b7c2428                  MOV EDI,dword ptr [ESP + local_a28]
00438e52  8bb424640a0000            MOV ESI,dword ptr [ESP + Stack[0x14]]
00438e59  8d88b3000000              LEA ECX,[EAX + 0xb3]
00438e5f  050e020000                ADD EAX,0x20e
00438e64  a3a41b4500                MOV [DAT_00451ba4],EAX  ; DAT_00451ba4
00438e69  33c0                      XOR EAX,EAX
00438e6b  81c794010000              ADD EDI,0x194
00438e71  890da01b4500              MOV dword ptr [DAT_00451ba0],ECX  ; DAT_00451ba0
00438e77  897c243c                  MOV dword ptr [ESP + local_a14],EDI
00438e7b  8bd7                      MOV EDX,EDI
00438e7d  8d58ec                    LEA EBX,[EAX + -0x14]
LAB_00438e80:
00438e80  8b0c86                    MOV ECX,dword ptr [ESI + EAX*0x4]
00438e83  83f903                    CMP ECX,0x3
00438e86  7405                      JZ LAB_00438e8d
00438e88  83f90d                    CMP ECX,0xd
00438e8b  7520                      JNZ LAB_00438ead
LAB_00438e8d:
00438e8d  8b0a                      MOV ECX,dword ptr [EDX]
00438e8f  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
00438e95  85c9                      TEST ECX,ECX
00438e97  7e14                      JLE LAB_00438ead
00438e99  83f903                    CMP ECX,0x3
00438e9c  7d0f                      JGE LAB_00438ead
00438e9e  8b0a                      MOV ECX,dword ptr [EDX]
00438ea0  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
00438ea6  011c8d9c1b4500            ADD dword ptr [ECX*0x4 + DAT_00451b9c],EBX  ; DAT_00451b9c
LAB_00438ead:
00438ead  83c001                    ADD EAX,0x1
00438eb0  83c204                    ADD EDX,0x4
00438eb3  83f808                    CMP EAX,0x8
00438eb6  7cc8                      JL LAB_00438e80
00438eb8  8b442430                  MOV EAX,dword ptr [ESP + local_a20]
00438ebc  8b8c246c0a0000            MOV ECX,dword ptr [ESP + Stack[0x1c]]
00438ec3  2bc8                      SUB ECX,EAX
00438ec5  2bc6                      SUB EAX,ESI
00438ec7  8bef                      MOV EBP,EDI
00438ec9  8b7c2434                  MOV EDI,dword ptr [ESP + local_a1c]
00438ecd  c744241400000000          MOV dword ptr [ESP + local_a3c],0x0
00438ed5  8bde                      MOV EBX,ESI
00438ed7  894c242c                  MOV dword ptr [ESP + local_a24],ECX
00438edb  89442420                  MOV dword ptr [ESP + local_a30],EAX
00438edf  eb04                      JMP LAB_00438ee5
LAB_00438ee1:
00438ee1  8b4c242c                  MOV ECX,dword ptr [ESP + local_a24]
LAB_00438ee5:
00438ee5  8b03                      MOV EAX,dword ptr [EBX]
00438ee7  83f803                    CMP EAX,0x3
00438eea  7409                      JZ LAB_00438ef5
00438eec  83f80d                    CMP EAX,0xd
00438eef  0f85f4000000              JNZ LAB_00438fe9
LAB_00438ef5:
00438ef5  8b5500                    MOV EDX,dword ptr [EBP]
00438ef8  8b3568d74400              MOV ESI,dword ptr [DAT_0044d768]  ; DAT_0044d768
00438efe  8b8264030000              MOV EAX,dword ptr [EDX + 0x364]
00438f04  83c656                    ADD ESI,0x56
00438f07  85c0                      TEST EAX,EAX
00438f09  7e1e                      JLE LAB_00438f29
00438f0b  83f803                    CMP EAX,0x3
00438f0e  7d19                      JGE LAB_00438f29
00438f10  8bc2                      MOV EAX,EDX
00438f12  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
00438f18  8b3c859c1b4500            MOV EDI,dword ptr [EAX*0x4 + DAT_00451b9c]  ; DAT_00451b9c
00438f1f  8d5728                    LEA EDX,[EDI + 0x28]
00438f22  8914859c1b4500            MOV dword ptr [EAX*0x4 + DAT_00451b9c],EDX  ; DAT_00451b9c
LAB_00438f29:
00438f29  8b442420                  MOV EAX,dword ptr [ESP + local_a30]
00438f2d  03c3                      ADD EAX,EBX
00438f2f  833c0800                  CMP dword ptr [EAX + ECX*0x1],0x0
00438f33  742b                      JZ LAB_00438f60
00438f35  8b4c241c                  MOV ECX,dword ptr [ESP + local_a34]
00438f39  8b09                      MOV ECX,dword ptr [ECX]
00438f3b  81f9c8000000              CMP ECX,0xc8
00438f41  7e08                      JLE LAB_00438f4b
00438f43  81f9d2000000              CMP ECX,0xd2
00438f49  7c15                      JL LAB_00438f60
LAB_00438f4b:
00438f4b  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00438f51  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00438f57  52                        PUSH EDX
00438f58  6a00                      PUSH 0x0
00438f5a  6a00                      PUSH 0x0
00438f5c  6a01                      PUSH 0x1
00438f5e  eb22                      JMP LAB_00438f82
LAB_00438f60:
00438f60  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00438f66  8b10                      MOV EDX,dword ptr [EAX]
00438f68  8b442428                  MOV EAX,dword ptr [ESP + local_a28]
00438f6c  51                        PUSH ECX
00438f6d  8b88d4070000              MOV ECX,dword ptr [EAX + 0x7d4]
00438f73  8b1491                    MOV EDX,dword ptr [ECX + EDX*0x4]
00438f76  8b8a28070000              MOV ECX,dword ptr [EDX + 0x728]
00438f7c  6a00                      PUSH 0x0
00438f7e  6a00                      PUSH 0x0
00438f80  6aff                      PUSH -0x1
LAB_00438f82:
00438f82  56                        PUSH ESI
00438f83  57                        PUSH EDI
00438f84  e887600000                CALL FUN_0043f010  ; FUN_0043f010
00438f89  833b03                    CMP dword ptr [EBX],0x3
00438f8c  c684242d08000000          MOV byte ptr [ESP + local_223],0x0
00438f94  750f                      JNZ LAB_00438fa5
00438f96  8a442414                  MOV AL,byte ptr [ESP + local_a3c]
00438f9a  0431                      ADD AL,0x31
00438f9c  8884242c080000            MOV byte ptr [ESP + local_224],AL
00438fa3  eb08                      JMP LAB_00438fad
LAB_00438fa5:
00438fa5  c684242c08000043          MOV byte ptr [ESP + local_224],0x43
LAB_00438fad:
00438fad  8b4d00                    MOV ECX,dword ptr [EBP]
00438fb0  83c62d                    ADD ESI,0x2d
00438fb3  83b96403000001            CMP dword ptr [ECX + 0x364],0x1
00438fba  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00438fc0  8d570f                    LEA EDX,[EDI + 0xf]
00438fc3  56                        PUSH ESI
00438fc4  8d842430080000            LEA EAX,[ESP + 0x830]
00438fcb  52                        PUSH EDX
00438fcc  7507                      JNZ LAB_00438fd5
00438fce  684f9bff00                PUSH 0xff9b4f
00438fd3  eb05                      JMP LAB_00438fda
LAB_00438fd5:
00438fd5  68ff4f4f00                PUSH Rsrc_Bitmap_MENU_BACK12_404.ImageData[49095]  ; Rsrc_Bitmap_MENU_BACK12_404.ImageData[49095]
LAB_00438fda:
00438fda  682f478f00                PUSH 0x8f472f
00438fdf  50                        PUSH EAX
00438fe0  51                        PUSH ECX
00438fe1  e8aa82fcff                CALL FUN_00401290  ; FUN_00401290
00438fe6  83c418                    ADD ESP,0x18
LAB_00438fe9:
00438fe9  8b442414                  MOV EAX,dword ptr [ESP + local_a3c]
00438fed  83c001                    ADD EAX,0x1
00438ff0  83c304                    ADD EBX,0x4
00438ff3  83c504                    ADD EBP,0x4
00438ff6  83f808                    CMP EAX,0x8
00438ff9  89442414                  MOV dword ptr [ESP + local_a3c],EAX
00438ffd  0f8cdefeffff              JL LAB_00438ee1
00439003  8b1d74714400              MOV EBX,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00439009  33ff                      XOR EDI,EDI
0043900b  be58d74400                MOV ESI,DAT_0044d758  ; DAT_0044d758
00439010  33ed                      XOR EBP,EBP
LAB_00439012:
00439012  8b06                      MOV EAX,dword ptr [ESI]  ; DAT_0044d758, DAT_0044d75c
00439014  99                        CDQ
00439015  b964000000                MOV ECX,0x64
0043901a  f7f9                      IDIV ECX
0043901c  8bc8                      MOV ECX,EAX
0043901e  b867666666                MOV EAX,0x66666667
00439023  f7ea                      IMUL EDX
00439025  c1fa02                    SAR EDX,0x2
00439028  8bc2                      MOV EAX,EDX
0043902a  c1e81f                    SHR EAX,0x1f
0043902d  03c2                      ADD EAX,EDX
0043902f  50                        PUSH EAX
00439030  51                        PUSH ECX
00439031  8d8c2440080000            LEA ECX,[ESP + 0x840]
00439038  68b49d4400                PUSH s_x_%d.%d_00449db4  ; s_x_%d.%d_00449db4, str="x %d.%d"
0043903d  51                        PUSH ECX
0043903e  ffd3                      CALL EBX
00439040  8b1568d74400              MOV EDX,dword ptr [DAT_0044d768]  ; DAT_0044d768
00439046  a164d74400                MOV EAX,[DAT_0044d764]  ; DAT_0044d764
0043904b  81c29a000000              ADD EDX,0x9a
00439051  52                        PUSH EDX
00439052  8d8c07f0000000            LEA ECX,[EDI + EAX*0x1 + 0xf0]
00439059  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043905e  51                        PUSH ECX
0043905f  68ffffff00                PUSH 0xffffff
00439064  55                        PUSH EBP
00439065  8d942458080000            LEA EDX,[ESP + 0x858]
0043906c  52                        PUSH EDX
0043906d  50                        PUSH EAX
0043906e  e81d82fcff                CALL FUN_00401290  ; FUN_00401290
00439073  83c604                    ADD ESI,0x4
00439076  83c428                    ADD ESP,0x28
00439079  81c75b010000              ADD EDI,0x15b
0043907f  81fe60d74400              CMP ESI,DAT_0044d760  ; DAT_0044d760
00439085  7c8b                      JL LAB_00439012
00439087  a164d74400                MOV EAX,[DAT_0044d764]  ; DAT_0044d764
0043908c  8d4827                    LEA ECX,[EAX + 0x27]
0043908f  0582010000                ADD EAX,0x182
00439094  896c2418                  MOV dword ptr [ESP + local_a38],EBP
00439098  896c2414                  MOV dword ptr [ESP + local_a3c],EBP
0043909c  8b2d7cd34400              MOV EBP,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
004390a2  890da01b4500              MOV dword ptr [DAT_00451ba0],ECX  ; DAT_00451ba0
004390a8  a3a41b4500                MOV [DAT_00451ba4],EAX  ; DAT_00451ba4
004390ad  8d4900                    LEA ECX,[ECX]
LAB_004390b0:
004390b0  33db                      XOR EBX,EBX
004390b2  85ed                      TEST EBP,EBP
004390b4  0f8e07020000              JLE LAB_004392c1
004390ba  895c2420                  MOV dword ptr [ESP + local_a30],EBX
004390be  8bff                      MOV EDI,EDI
LAB_004390c0:
004390c0  83fb06                    CMP EBX,0x6
004390c3  8b3d68d74400              MOV EDI,dword ptr [DAT_0044d768]  ; DAT_0044d768
004390c9  7d17                      JGE LAB_004390e2
004390cb  8b542418                  MOV EDX,dword ptr [ESP + local_a38]
004390cf  8b3495a01b4500            MOV ESI,dword ptr [EDX*0x4 + DAT_00451ba0]  ; DAT_00451ba0
004390d6  03742420                  ADD ESI,dword ptr [ESP + local_a30]
004390da  81c7d7000000              ADD EDI,0xd7
004390e0  eb1c                      JMP LAB_004390fe
LAB_004390e2:
004390e2  8b442418                  MOV EAX,dword ptr [ESP + local_a38]
004390e6  8b0c85a01b4500            MOV ECX,dword ptr [EAX*0x4 + DAT_00451ba0]  ; DAT_00451ba0
004390ed  8b542420                  MOV EDX,dword ptr [ESP + local_a30]
004390f1  8db411f8feffff            LEA ESI,[ECX + EDX*0x1 + 0xfffffef8]
004390f8  81c732010000              ADD EDI,0x132
LAB_004390fe:
004390fe  8d45ff                    LEA EAX,[EBP + -0x1]
00439101  3bd8                      CMP EBX,EAX
00439103  7513                      JNZ LAB_00439118
00439105  8b4c2424                  MOV ECX,dword ptr [ESP + local_a2c]
00439109  51                        PUSH ECX
0043910a  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00439110  6a00                      PUSH 0x0
00439112  6a00                      PUSH 0x0
00439114  6a16                      PUSH 0x16
00439116  eb33                      JMP LAB_0043914b
LAB_00439118:
00439118  83c5fe                    ADD EBP,-0x2
0043911b  3bdd                      CMP EBX,EBP
0043911d  7513                      JNZ LAB_00439132
0043911f  8b542424                  MOV EDX,dword ptr [ESP + local_a2c]
00439123  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00439129  52                        PUSH EDX
0043912a  6a00                      PUSH 0x0
0043912c  6a00                      PUSH 0x0
0043912e  6a17                      PUSH 0x17
00439130  eb19                      JMP LAB_0043914b
LAB_00439132:
00439132  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00439137  8b0c9d381b4500            MOV ECX,dword ptr [EBX*0x4 + DAT_00451b38]  ; DAT_00451b38
0043913e  8b8928070000              MOV ECX,dword ptr [ECX + 0x728]
00439144  50                        PUSH EAX
00439145  6a00                      PUSH 0x0
00439147  6a00                      PUSH 0x0
00439149  6aff                      PUSH -0x1
LAB_0043914b:
0043914b  57                        PUSH EDI
0043914c  56                        PUSH ESI
0043914d  e8be5e0000                CALL FUN_0043f010  ; FUN_0043f010
00439152  6a00                      PUSH 0x0
00439154  6a10                      PUSH 0x10
00439156  6a22                      PUSH 0x22
00439158  8d6f2e                    LEA EBP,[EDI + 0x2e]
0043915b  8d4603                    LEA EAX,[ESI + 0x3]
0043915e  55                        PUSH EBP
0043915f  50                        PUSH EAX
00439160  e8fbbffdff                CALL FUN_00415160  ; FUN_00415160
00439165  6a00                      PUSH 0x0
00439167  6a10                      PUSH 0x10
00439169  6a22                      PUSH 0x22
0043916b  83c740                    ADD EDI,0x40
0043916e  8d4603                    LEA EAX,[ESI + 0x3]
00439171  57                        PUSH EDI
00439172  50                        PUSH EAX
00439173  e8e8bffdff                CALL FUN_00415160  ; FUN_00415160
00439178  8b157cd34400              MOV EDX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043917e  0faf542440                IMUL EDX,dword ptr [ESP + local_a38]
00439183  03d3                      ADD EDX,EBX
00439185  8b0495f8d54400            MOV EAX,dword ptr [EDX*0x4 + DAT_0044d5f8]  ; DAT_0044d5f8
0043918c  83c428                    ADD ESP,0x28
0043918f  85c0                      TEST EAX,EAX
00439191  756c                      JNZ LAB_004391ff
00439193  50                        PUSH EAX
00439194  8d842424080000            LEA EAX,[ESP + 0x824]
0043919b  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004391a0  50                        PUSH EAX
004391a1  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004391a7  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004391ad  55                        PUSH EBP
004391ae  83c60a                    ADD ESI,0xa
004391b1  56                        PUSH ESI
004391b2  68324d9a00                PUSH 0x9a4d32
004391b7  6a00                      PUSH 0x0
004391b9  8d8c243c080000            LEA ECX,[ESP + 0x83c]
004391c0  51                        PUSH ECX
004391c1  52                        PUSH EDX
004391c2  e8c980fcff                CALL FUN_00401290  ; FUN_00401290
004391c7  8d842444080000            LEA EAX,[ESP + 0x844]
004391ce  68b09d4400                PUSH DAT_00449db0  ; DAT_00449db0, str="--"
004391d3  50                        PUSH EAX
004391d4  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004391da  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004391e0  57                        PUSH EDI
004391e1  56                        PUSH ESI
004391e2  68324d9a00                PUSH 0x9a4d32
004391e7  6a00                      PUSH 0x0
004391e9  8d8c245c080000            LEA ECX,[ESP + 0x85c]
004391f0  51                        PUSH ECX
004391f1  52                        PUSH EDX
004391f2  e89980fcff                CALL FUN_00401290  ; FUN_00401290
004391f7  83c444                    ADD ESP,0x44
004391fa  e9ac000000                JMP LAB_004392ab
LAB_004391ff:
004391ff  50                        PUSH EAX
00439200  8d842424080000            LEA EAX,[ESP + 0x824]
00439207  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0043920c  50                        PUSH EAX
0043920d  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00439213  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00439219  55                        PUSH EBP
0043921a  83c60a                    ADD ESI,0xa
0043921d  56                        PUSH ESI
0043921e  68ffffff00                PUSH 0xffffff
00439223  6a00                      PUSH 0x0
00439225  8d8c243c080000            LEA ECX,[ESP + 0x83c]
0043922c  51                        PUSH ECX
0043922d  52                        PUSH EDX
0043922e  e85d80fcff                CALL FUN_00401290  ; FUN_00401290
00439233  a17cd34400                MOV EAX,[DAT_0044d37c]  ; DAT_0044d37c
00439238  8b6c243c                  MOV EBP,dword ptr [ESP + local_a38]
0043923c  0fafc5                    IMUL EAX,EBP
0043923f  03c3                      ADD EAX,EBX
00439241  8b0c8550d64400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d650]  ; DAT_0044d650
00439248  51                        PUSH ECX
00439249  8d942448080000            LEA EDX,[ESP + 0x848]
00439250  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00439255  52                        PUSH EDX
00439256  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043925c  a17cd34400                MOV EAX,[DAT_0044d37c]  ; DAT_0044d37c
00439261  0fafc5                    IMUL EAX,EBP
00439264  83c430                    ADD ESP,0x30
00439267  03c3                      ADD EAX,EBX
00439269  833c8550d6440000          CMP dword ptr [EAX*0x4 + DAT_0044d650],0x0  ; DAT_0044d650
00439271  57                        PUSH EDI
00439272  56                        PUSH ESI
00439273  7418                      JZ LAB_0043928d
00439275  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0043927b  68ffffff00                PUSH 0xffffff
00439280  6a00                      PUSH 0x0
00439282  8d8c2430080000            LEA ECX,[ESP + 0x830]
00439289  51                        PUSH ECX
0043928a  52                        PUSH EDX
0043928b  eb16                      JMP LAB_004392a3
LAB_0043928d:
0043928d  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00439293  68324d9a00                PUSH 0x9a4d32
00439298  6a00                      PUSH 0x0
0043929a  8d842430080000            LEA EAX,[ESP + 0x830]
004392a1  50                        PUSH EAX
004392a2  51                        PUSH ECX
LAB_004392a3:
004392a3  e8e87ffcff                CALL FUN_00401290  ; FUN_00401290
004392a8  83c418                    ADD ESP,0x18
LAB_004392ab:
004392ab  8b2d7cd34400              MOV EBP,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
004392b1  8344242030                ADD dword ptr [ESP + local_a30],0x30
004392b6  83c301                    ADD EBX,0x1
004392b9  3bdd                      CMP EBX,EBP
004392bb  0f8cfffdffff              JL LAB_004390c0
LAB_004392c1:
004392c1  8b5c2418                  MOV EBX,dword ptr [ESP + local_a38]
004392c5  8b049d80d34400            MOV EAX,dword ptr [EBX*0x4 + DAT_0044d380]  ; DAT_0044d380
004392cc  83f8ff                    CMP EAX,-0x1
004392cf  0f84d8000000              JZ LAB_004393ad
004392d5  85c0                      TEST EAX,EAX
004392d7  0f848d000000              JZ LAB_0043936a
004392dd  83f806                    CMP EAX,0x6
004392e0  0f8484000000              JZ LAB_0043936a
004392e6  8b7c2424                  MOV EDI,dword ptr [ESP + local_a2c]
004392ea  8b149d741b4500            MOV EDX,dword ptr [EBX*0x4 + DAT_00451b74]  ; DAT_00451b74
004392f1  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004392f7  8bb491ec0f0000            MOV ESI,dword ptr [ECX + EDX*0x4 + 0xfec]
004392fe  8b6c2414                  MOV EBP,dword ptr [ESP + local_a3c]
00439302  57                        PUSH EDI
00439303  6a00                      PUSH 0x0
00439305  6a01                      PUSH 0x1
00439307  8d5012                    LEA EDX,[EAX + 0x12]
0043930a  52                        PUSH EDX
0043930b  8b1568d74400              MOV EDX,dword ptr [DAT_0044d768]  ; DAT_0044d768
00439311  81c2c0000000              ADD EDX,0xc0
00439317  52                        PUSH EDX
00439318  8bd5                      MOV EDX,EBP
0043931a  2b9481f80f0000            SUB EDX,dword ptr [ECX + EAX*0x4 + 0xff8]
00439321  a164d74400                MOV EAX,[DAT_0044d764]  ; DAT_0044d764
00439326  2bd6                      SUB EDX,ESI
00439328  8d940259010000            LEA EDX,[EDX + EAX*0x1 + 0x159]
0043932f  52                        PUSH EDX
00439330  e8db5c0000                CALL FUN_0043f010  ; FUN_0043f010
00439335  8b049d741b4500            MOV EAX,dword ptr [EBX*0x4 + DAT_00451b74]  ; DAT_00451b74
0043933c  8b0d68d74400              MOV ECX,dword ptr [DAT_0044d768]  ; DAT_0044d768
00439342  8b1564d74400              MOV EDX,dword ptr [DAT_0044d764]  ; DAT_0044d764
00439348  57                        PUSH EDI
00439349  6a00                      PUSH 0x0
0043934b  6a01                      PUSH 0x1
0043934d  83c00f                    ADD EAX,0xf
00439350  81c1c0000000              ADD ECX,0xc0
00439356  50                        PUSH EAX
00439357  2bee                      SUB EBP,ESI
00439359  51                        PUSH ECX
0043935a  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00439360  8d842a59010000            LEA EAX,[EDX + EBP*0x1 + 0x159]
00439367  50                        PUSH EAX
00439368  eb38                      JMP LAB_004393a2
LAB_0043936a:
0043936a  8b4c2424                  MOV ECX,dword ptr [ESP + local_a2c]
0043936e  51                        PUSH ECX
0043936f  8b0d68d74400              MOV ECX,dword ptr [DAT_0044d768]  ; DAT_0044d768
00439375  6a00                      PUSH 0x0
00439377  6a01                      PUSH 0x1
00439379  8d5012                    LEA EDX,[EAX + 0x12]
0043937c  52                        PUSH EDX
0043937d  8b542424                  MOV EDX,dword ptr [ESP + local_a3c]
00439381  81c1c0000000              ADD ECX,0xc0
00439387  51                        PUSH ECX
00439388  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
0043938e  2b9481f80f0000            SUB EDX,dword ptr [ECX + EAX*0x4 + 0xff8]
00439395  a164d74400                MOV EAX,[DAT_0044d764]  ; DAT_0044d764
0043939a  8d940259010000            LEA EDX,[EDX + EAX*0x1 + 0x159]
004393a1  52                        PUSH EDX
LAB_004393a2:
004393a2  e8695c0000                CALL FUN_0043f010  ; FUN_0043f010
004393a7  8b2d7cd34400              MOV EBP,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
LAB_004393ad:
004393ad  814424145b010000          ADD dword ptr [ESP + local_a3c],0x15b
004393b5  83c301                    ADD EBX,0x1
004393b8  83fb02                    CMP EBX,0x2
004393bb  895c2418                  MOV dword ptr [ESP + local_a38],EBX
004393bf  0f8cebfcffff              JL LAB_004390b0
004393c5  8b74241c                  MOV ESI,dword ptr [ESP + local_a34]
004393c9  813ec8000000              CMP dword ptr [ESI],0xc8
004393cf  0f8590040000              JNZ LAB_00439865
004393d5  833da413450000            CMP dword ptr [DAT_004513a4],0x0  ; DAT_004513a4
004393dc  8b1570d74400              MOV EDX,dword ptr [DAT_0044d770]  ; DAT_0044d770
004393e2  7405                      JZ LAB_004393e9
004393e4  83ea01                    SUB EDX,0x1
004393e7  eb0c                      JMP LAB_004393f5
LAB_004393e9:
004393e9  833da813450000            CMP dword ptr [DAT_004513a8],0x0  ; DAT_004513a8
004393f0  7409                      JZ LAB_004393fb
004393f2  83c201                    ADD EDX,0x1
LAB_004393f5:
004393f5  891570d74400              MOV dword ptr [DAT_0044d770],EDX  ; DAT_0044d770
LAB_004393fb:
004393fb  83fa06                    CMP EDX,0x6
004393fe  7e0c                      JLE LAB_0043940c
00439400  c70570d7440000000000      MOV dword ptr [DAT_0044d770],0x0  ; DAT_0044d770
0043940a  eb19                      JMP LAB_00439425
LAB_0043940c:
0043940c  85d2                      TEST EDX,EDX
0043940e  7d0f                      JGE LAB_0043941f
00439410  c70570d7440006000000      MOV dword ptr [DAT_0044d770],0x6  ; DAT_0044d770
0043941a  e99a030000                JMP LAB_004397b9
LAB_0043941f:
0043941f  0f85bc000000              JNZ LAB_004394e1
LAB_00439425:
00439425  8b0da81b4500              MOV ECX,dword ptr [DAT_00451ba8]  ; DAT_00451ba8
0043942b  a168d74400                MOV EAX,[DAT_0044d768]  ; DAT_0044d768
00439430  69c95b010000              IMUL ECX,ECX,0x15b
00439436  8b1564d74400              MOV EDX,dword ptr [DAT_0044d764]  ; DAT_0044d764
0043943c  68ffffff00                PUSH 0xffffff
00439441  6a19                      PUSH 0x19
00439443  0596000000                ADD EAX,0x96
00439448  68d0000000                PUSH 0xd0
0043944d  50                        PUSH EAX
0043944e  8d441150                  LEA EAX,[ECX + EDX*0x1 + 0x50]
00439452  50                        PUSH EAX
00439453  e848f5ffff                CALL FUN_004389a0  ; FUN_004389a0
00439458  83c414                    ADD ESP,0x14
0043945b  833db013450000            CMP dword ptr [DAT_004513b0],0x0  ; DAT_004513b0
00439462  7509                      JNZ LAB_0043946d
00439464  833dac13450000            CMP dword ptr [DAT_004513ac],0x0  ; DAT_004513ac
0043946b  7412                      JZ LAB_0043947f
LAB_0043946d:
0043946d  b801000000                MOV EAX,0x1
00439472  2b05a81b4500              SUB EAX,dword ptr [DAT_00451ba8]  ; DAT_00451ba8
00439478  a3a81b4500                MOV [DAT_00451ba8],EAX  ; DAT_00451ba8
0043947d  eb05                      JMP LAB_00439484
LAB_0043947f:
0043947f  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
LAB_00439484:
00439484  833db413450000            CMP dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
0043948b  7420                      JZ LAB_004394ad
0043948d  83048558d7440032          ADD dword ptr [EAX*0x4 + 0x44d758],0x32  ; DAT_0044d75c, DAT_0044d758
00439495  813c8558d744002c010000    CMP dword ptr [EAX*0x4 + 0x44d758],0x12c  ; DAT_0044d75c, DAT_0044d758
004394a0  7e0b                      JLE LAB_004394ad
004394a2  c7048558d7440064000000    MOV dword ptr [EAX*0x4 + 0x44d758],0x64  ; DAT_0044d75c
LAB_004394ad:
004394ad  833db813450000            CMP dword ptr [DAT_004513b8],0x0  ; DAT_004513b8
004394b4  741d                      JZ LAB_004394d3
004394b6  83048558d74400ce          ADD dword ptr [EAX*0x4 + 0x44d758],-0x32  ; DAT_0044d75c
004394be  833c8558d7440064          CMP dword ptr [EAX*0x4 + 0x44d758],0x64  ; DAT_0044d75c
004394c6  7d0b                      JGE LAB_004394d3
004394c8  c7048558d744002c010000    MOV dword ptr [EAX*0x4 + 0x44d758],0x12c  ; DAT_0044d75c
LAB_004394d3:
004394d3  8b2d7cd34400              MOV EBP,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
004394d9  8b1570d74400              MOV EDX,dword ptr [DAT_0044d770]  ; DAT_0044d770
004394df  eb05                      JMP LAB_004394e6
LAB_004394e1:
004394e1  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
LAB_004394e6:
004394e6  85d2                      TEST EDX,EDX
004394e8  0f8ede010000              JLE LAB_004396cc
004394ee  83fa05                    CMP EDX,0x5
004394f1  0f8dd8010000              JGE LAB_004396cf
004394f7  8b3d6cd74400              MOV EDI,dword ptr [DAT_0044d76c]  ; DAT_0044d76c
004394fd  33c9                      XOR ECX,ECX
004394ff  83fa02                    CMP EDX,0x2
00439502  0f9ec1                    SETLE CL
00439505  83c104                    ADD ECX,0x4
00439508  833db013450000            CMP dword ptr [DAT_004513b0],0x0  ; DAT_004513b0
0043950f  894c2418                  MOV dword ptr [ESP + local_a38],ECX
00439513  7423                      JZ LAB_00439538
00439515  83c701                    ADD EDI,0x1
00439518  3bf9                      CMP EDI,ECX
0043951a  893d6cd74400              MOV dword ptr [DAT_0044d76c],EDI  ; DAT_0044d76c
00439520  7e16                      JLE LAB_00439538
00439522  33ff                      XOR EDI,EDI
00439524  be01000000                MOV ESI,0x1
00439529  2bf0                      SUB ESI,EAX
0043952b  8bc6                      MOV EAX,ESI
0043952d  893d6cd74400              MOV dword ptr [DAT_0044d76c],EDI  ; DAT_0044d76c
00439533  a3a81b4500                MOV [DAT_00451ba8],EAX  ; DAT_00451ba8
LAB_00439538:
00439538  833dac13450000            CMP dword ptr [DAT_004513ac],0x0  ; DAT_004513ac
0043953f  7427                      JZ LAB_00439568
00439541  3bf9                      CMP EDI,ECX
00439543  7e02                      JLE LAB_00439547
00439545  8bf9                      MOV EDI,ECX
LAB_00439547:
00439547  83ef01                    SUB EDI,0x1
0043954a  893d6cd74400              MOV dword ptr [DAT_0044d76c],EDI  ; DAT_0044d76c
00439550  7916                      JNS LAB_00439568
00439552  8bf9                      MOV EDI,ECX
00439554  b901000000                MOV ECX,0x1
00439559  2bc8                      SUB ECX,EAX
0043955b  8bc1                      MOV EAX,ECX
0043955d  893d6cd74400              MOV dword ptr [DAT_0044d76c],EDI  ; DAT_0044d76c
00439563  a3a81b4500                MOV [DAT_00451ba8],EAX  ; DAT_00451ba8
LAB_00439568:
00439568  8b1db4134500              MOV EBX,dword ptr [DAT_004513b4]  ; DAT_004513b4
0043956e  85db                      TEST EBX,EBX
00439570  7514                      JNZ LAB_00439586
00439572  391db8134500              CMP dword ptr [DAT_004513b8],EBX  ; DAT_004513b8
00439578  750c                      JNZ LAB_00439586
0043957a  391dbc134500              CMP dword ptr [DAT_004513bc],EBX  ; DAT_004513bc
00439580  0f84e3000000              JZ LAB_00439669
LAB_00439586:
00439586  83c9ff                    OR ECX,0xffffffff
00439589  83fa01                    CMP EDX,0x1
0043958c  890c8580d34400            MOV dword ptr [EAX*0x4 + DAT_0044d380],ECX  ; DAT_0044d380, DAT_0044d384
00439593  890c85741b4500            MOV dword ptr [EAX*0x4 + DAT_00451b74],ECX  ; DAT_00451b74, DAT_00451b78
0043959a  7516                      JNZ LAB_004395b2
0043959c  8bc8                      MOV ECX,EAX
0043959e  0fafcd                    IMUL ECX,EBP
004395a1  03cf                      ADD ECX,EDI
004395a3  8d0c8df8d54400            LEA ECX,[ECX*0x4 + 0x44d5f8]  ; DAT_0044d600
004395aa  8d7209                    LEA ESI,[EDX + 0x9]
004395ad  e975000000                JMP LAB_00439627
LAB_004395b2:
004395b2  83fa02                    CMP EDX,0x2
004395b5  7513                      JNZ LAB_004395ca
004395b7  8bc8                      MOV ECX,EAX
004395b9  0fafcd                    IMUL ECX,EBP
004395bc  03cf                      ADD ECX,EDI
004395be  8d0c8d50d64400            LEA ECX,[ECX*0x4 + 0x44d650]  ; DAT_0044d658
004395c5  8d721c                    LEA ESI,[EDX + 0x1c]
004395c8  eb5d                      JMP LAB_00439627
LAB_004395ca:
004395ca  83fa03                    CMP EDX,0x3
004395cd  7526                      JNZ LAB_004395f5
004395cf  8bc8                      MOV ECX,EAX
004395d1  0fafcd                    IMUL ECX,EBP
004395d4  83ff04                    CMP EDI,0x4
004395d7  7d0e                      JGE LAB_004395e7
004395d9  03cf                      ADD ECX,EDI
004395db  8d0c8d10d64400            LEA ECX,[ECX*0x4 + 0x44d610]  ; DAT_0044d618
004395e2  8d7207                    LEA ESI,[EDX + 0x7]
004395e5  eb40                      JMP LAB_00439627
LAB_004395e7:
004395e7  8d0c8d20d64400            LEA ECX,[ECX*0x4 + DAT_0044d620]  ; DAT_0044d620
004395ee  be0a000000                MOV ESI,0xa
004395f3  eb32                      JMP LAB_00439627
LAB_004395f5:
004395f5  83fa04                    CMP EDX,0x4
004395f8  7525                      JNZ LAB_0043961f
004395fa  8bc8                      MOV ECX,EAX
004395fc  0fafcd                    IMUL ECX,EBP
004395ff  3bfa                      CMP EDI,EDX
00439601  7d0e                      JGE LAB_00439611
00439603  03cf                      ADD ECX,EDI
00439605  8d0c8d68d64400            LEA ECX,[ECX*0x4 + 0x44d668]  ; DAT_0044d670
0043960c  8d721a                    LEA ESI,[EDX + 0x1a]
0043960f  eb16                      JMP LAB_00439627
LAB_00439611:
00439611  8d0c8d78d64400            LEA ECX,[ECX*0x4 + DAT_0044d678]  ; DAT_0044d678
00439618  be1e000000                MOV ESI,0x1e
0043961d  eb08                      JMP LAB_00439627
LAB_0043961f:
0043961f  8b4c2434                  MOV ECX,dword ptr [ESP + local_a1c]
00439623  8b742434                  MOV ESI,dword ptr [ESP + local_a1c]
LAB_00439627:
00439627  85db                      TEST EBX,EBX
00439629  7403                      JZ LAB_0043962e
0043962b  830101                    ADD dword ptr [ECX],0x1  ; DAT_0044d670, DAT_0044d678, DAT_0044d618, DAT_0044d620, DAT_0044d658, DAT_0044d600
LAB_0043962e:
0043962e  833dbc13450000            CMP dword ptr [DAT_004513bc],0x0  ; DAT_004513bc
00439635  7412                      JZ LAB_00439649
00439637  830105                    ADD dword ptr [ECX],0x5  ; DAT_0044d670, DAT_0044d678, DAT_0044d618, DAT_0044d620, DAT_0044d658, DAT_0044d600
0043963a  8b19                      MOV EBX,dword ptr [ECX]  ; DAT_0044d670, DAT_0044d678, DAT_0044d618, DAT_0044d620, DAT_0044d658, DAT_0044d600
0043963c  3bde                      CMP EBX,ESI
0043963e  7e09                      JLE LAB_00439649
00439640  8d6e05                    LEA EBP,[ESI + 0x5]
00439643  3bdd                      CMP EBX,EBP
00439645  7d02                      JGE LAB_00439649
00439647  8931                      MOV dword ptr [ECX],ESI  ; DAT_0044d670, DAT_0044d620, DAT_0044d600
LAB_00439649:
00439649  833db813450000            CMP dword ptr [DAT_004513b8],0x0  ; DAT_004513b8
00439650  7403                      JZ LAB_00439655
00439652  8301ff                    ADD dword ptr [ECX],-0x1  ; DAT_0044d670, DAT_0044d620, DAT_0044d600
LAB_00439655:
00439655  8b19                      MOV EBX,dword ptr [ECX]  ; DAT_0044d670, DAT_0044d620, DAT_0044d600
00439657  85db                      TEST EBX,EBX
00439659  7d04                      JGE LAB_0043965f
0043965b  8931                      MOV dword ptr [ECX],ESI
0043965d  eb0a                      JMP LAB_00439669
LAB_0043965f:
0043965f  3bde                      CMP EBX,ESI
00439661  7e06                      JLE LAB_00439669
00439663  c70100000000              MOV dword ptr [ECX],0x0
LAB_00439669:
00439669  8b742418                  MOV ESI,dword ptr [ESP + local_a38]
0043966d  3bfe                      CMP EDI,ESI
0043966f  8bcf                      MOV ECX,EDI
00439671  7e02                      JLE LAB_00439675
00439673  8bce                      MOV ECX,ESI
LAB_00439675:
00439675  8b3568d74400              MOV ESI,dword ptr [DAT_0044d768]  ; DAT_0044d768
0043967b  69c05b010000              IMUL EAX,EAX,0x15b
00439681  030564d74400              ADD EAX,dword ptr [DAT_0044d764]  ; DAT_0044d764
00439687  68ffffff00                PUSH 0xffffff
0043968c  8d0c49                    LEA ECX,[ECX + ECX*0x2]
0043968f  6a10                      PUSH 0x10
00439691  c1e104                    SHL ECX,0x4
00439694  83fa03                    CMP EDX,0x3
00439697  6a22                      PUSH 0x22
00439699  8d14d2                    LEA EDX,[EDX + EDX*0x8]
0043969c  7d0e                      JGE LAB_004396ac
0043969e  8d9456f3000000            LEA EDX,[ESI + EDX*0x2 + 0xf3]
004396a5  52                        PUSH EDX
004396a6  8d54012a                  LEA EDX,[ECX + EAX*0x1 + 0x2a]
004396aa  eb0c                      JMP LAB_004396b8
LAB_004396ac:
004396ac  8d94562a010000            LEA EDX,[ESI + EDX*0x2 + 0x12a]
004396b3  52                        PUSH EDX
004396b4  8d540142                  LEA EDX,[ECX + EAX*0x1 + 0x42]
LAB_004396b8:
004396b8  52                        PUSH EDX
004396b9  e8e2f2ffff                CALL FUN_004389a0  ; FUN_004389a0
004396be  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
004396c3  8b1570d74400              MOV EDX,dword ptr [DAT_0044d770]  ; DAT_0044d770
004396c9  83c414                    ADD ESP,0x14
LAB_004396cc:
004396cc  83fa05                    CMP EDX,0x5
LAB_004396cf:
004396cf  0f85d7000000              JNZ LAB_004397ac
004396d5  8b0d68d74400              MOV ECX,dword ptr [DAT_0044d768]  ; DAT_0044d768
004396db  69c05b010000              IMUL EAX,EAX,0x15b
004396e1  8b1564d74400              MOV EDX,dword ptr [DAT_0044d764]  ; DAT_0044d764
004396e7  68ffffff00                PUSH 0xffffff
004396ec  6a19                      PUSH 0x19
004396ee  6810010000                PUSH 0x110
004396f3  81c18c010000              ADD ECX,0x18c
004396f9  51                        PUSH ECX
004396fa  8d44102b                  LEA EAX,[EAX + EDX*0x1 + 0x2b]
004396fe  50                        PUSH EAX
004396ff  e89cf2ffff                CALL FUN_004389a0  ; FUN_004389a0
00439704  83c414                    ADD ESP,0x14
00439707  833db013450000            CMP dword ptr [DAT_004513b0],0x0  ; DAT_004513b0
0043970e  7509                      JNZ LAB_00439719
00439710  833dac13450000            CMP dword ptr [DAT_004513ac],0x0  ; DAT_004513ac
00439717  7412                      JZ LAB_0043972b
LAB_00439719:
00439719  b801000000                MOV EAX,0x1
0043971e  2b05a81b4500              SUB EAX,dword ptr [DAT_00451ba8]  ; DAT_00451ba8
00439724  a3a81b4500                MOV [DAT_00451ba8],EAX  ; DAT_00451ba8
00439729  eb05                      JMP LAB_00439730
LAB_0043972b:
0043972b  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
LAB_00439730:
00439730  833db413450000            CMP dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
00439737  746d                      JZ LAB_004397a6
00439739  8b4c241c                  MOV ECX,dword ptr [ESP + local_a34]
0043973d  c701d2000000              MOV dword ptr [ECX],0xd2
00439743  8b0d7cd34400              MOV ECX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
00439749  03c9                      ADD ECX,ECX
0043974b  85c9                      TEST ECX,ECX
0043974d  c70560d744000a000000      MOV dword ptr [DAT_0044d760],0xa  ; DAT_0044d760
00439757  c705b413450000000000      MOV dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
00439761  7e29                      JLE LAB_0043978c
00439763  8d148d00000000            LEA EDX,[ECX*0x4 + 0x0]
0043976a  8bca                      MOV ECX,EDX
0043976c  c1e902                    SHR ECX,0x2
0043976f  be50d64400                MOV ESI,DAT_0044d650  ; DAT_0044d650
00439774  bfa0d54400                MOV EDI,DAT_0044d5a0  ; DAT_0044d5a0
00439779  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044d650, DAT_0044d5a0, DAT_0044d654, DAT_0044d5a4
0043977b  8bca                      MOV ECX,EDX
0043977d  c1e902                    SHR ECX,0x2
00439780  bef8d54400                MOV ESI,DAT_0044d5f8  ; DAT_0044d5f8
00439785  bf48d54400                MOV EDI,DAT_0044d548  ; DAT_0044d548
0043978a  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044d5f8, DAT_0044d548, DAT_0044d5fc, DAT_0044d54c
LAB_0043978c:
0043978c  8b1485981b4500            MOV EDX,dword ptr [EAX*0x4 + 0x451b98]  ; DAT_00451b9c
00439793  8b0c85901b4500            MOV ECX,dword ptr [EAX*0x4 + 0x451b90]  ; DAT_00451b94
0043979a  89158c1b4500              MOV dword ptr [DAT_00451b8c],EDX  ; DAT_00451b8c
004397a0  890d881b4500              MOV dword ptr [DAT_00451b88],ECX  ; DAT_00451b88
LAB_004397a6:
004397a6  8b1570d74400              MOV EDX,dword ptr [DAT_0044d770]  ; DAT_0044d770
LAB_004397ac:
004397ac  83fa06                    CMP EDX,0x6
004397af  8b74241c                  MOV ESI,dword ptr [ESP + local_a34]
004397b3  0f85b1000000              JNZ LAB_0043986a
LAB_004397b9:
004397b9  8b1568d74400              MOV EDX,dword ptr [DAT_0044d768]  ; DAT_0044d768
004397bf  a164d74400                MOV EAX,[DAT_0044d764]  ; DAT_0044d764
004397c4  68ffffff00                PUSH 0xffffff
004397c9  6a18                      PUSH 0x18
004397cb  6a6a                      PUSH 0x6a
004397cd  81c2b9010000              ADD EDX,0x1b9
004397d3  52                        PUSH EDX
004397d4  052d010000                ADD EAX,0x12d
004397d9  50                        PUSH EAX
004397da  e8c1f1ffff                CALL FUN_004389a0  ; FUN_004389a0
004397df  83c414                    ADD ESP,0x14
004397e2  833db413450000            CMP dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
004397e9  7426                      JZ LAB_00439811
004397eb  c706ca000000              MOV dword ptr [ESI],0xca
004397f1  6a00                      PUSH 0x0
004397f3  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
004397f8  c705841b450002000000      MOV dword ptr [DAT_00451b84],0x2  ; DAT_00451b84
00439802  c705b413450000000000      MOV dword ptr [DAT_004513b4],0x0  ; DAT_004513b4
0043980c  e81f82fcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00439811:
00439811  833dac13450000            CMP dword ptr [DAT_004513ac],0x0  ; DAT_004513ac
00439818  7410                      JZ LAB_0043982a
0043981a  832d70d7440001            SUB dword ptr [DAT_0044d770],0x1  ; DAT_0044d770
00439821  33c0                      XOR EAX,EAX
00439823  a3a81b4500                MOV [DAT_00451ba8],EAX  ; DAT_00451ba8
00439828  eb20                      JMP LAB_0043984a
LAB_0043982a:
0043982a  833db013450000            CMP dword ptr [DAT_004513b0],0x0  ; DAT_004513b0
00439831  7412                      JZ LAB_00439845
00439833  b801000000                MOV EAX,0x1
00439838  290570d74400              SUB dword ptr [DAT_0044d770],EAX  ; DAT_0044d770
0043983e  a3a81b4500                MOV [DAT_00451ba8],EAX  ; DAT_00451ba8
00439843  eb05                      JMP LAB_0043984a
LAB_00439845:
00439845  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
LAB_0043984a:
0043984a  833db813450000            CMP dword ptr [DAT_004513b8],0x0  ; DAT_004513b8
00439851  7417                      JZ LAB_0043986a
00439853  8b4c2434                  MOV ECX,dword ptr [ESP + local_a1c]
00439857  c70603000000              MOV dword ptr [ESI],0x3
0043985d  c70100000000              MOV dword ptr [ECX],0x0
00439863  eb05                      JMP LAB_0043986a
LAB_00439865:
00439865  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
LAB_0043986a:
0043986a  8b0e                      MOV ECX,dword ptr [ESI]
0043986c  81f9c9000000              CMP ECX,0xc9
00439872  0f854b010000              JNZ LAB_004399c3
00439878  8b742430                  MOV ESI,dword ptr [ESP + local_a20]
0043987c  8b54243c                  MOV EDX,dword ptr [ESP + local_a14]
00439880  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
00439884  8bfe                      MOV EDI,ESI
00439886  897c2430                  MOV dword ptr [ESP + local_a20],EDI
0043988a  89542420                  MOV dword ptr [ESP + local_a30],EDX
0043988e  c744241808000000          MOV dword ptr [ESP + local_a38],0x8
00439896  eb08                      JMP LAB_004398a0
LAB_004398a0:
004398a0  8b44242c                  MOV EAX,dword ptr [ESP + local_a24]
004398a4  833c0701                  CMP dword ptr [EDI + EAX*0x1],0x1
004398a8  0f85e1000000              JNZ LAB_0043998f
004398ae  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004398b4  8ba98023d804              MOV EBP,dword ptr [ECX + 0x4d82380]
004398ba  b801000000                MOV EAX,0x1
004398bf  3be8                      CMP EBP,EAX
004398c1  c744241400000000          MOV dword ptr [ESP + local_a3c],0x0
004398c9  0f8e93000000              JLE LAB_00439962
004398cf  8b1e                      MOV EBX,dword ptr [ESI]
004398d1  8d7904                    LEA EDI,[ECX + 0x4]
LAB_004398d4:
004398d4  33c9                      XOR ECX,ECX
004398d6  3bd8                      CMP EBX,EAX
004398d8  7505                      JNZ LAB_004398df
004398da  b901000000                MOV ECX,0x1
LAB_004398df:
004398df  394604                    CMP dword ptr [ESI + 0x4],EAX
004398e2  7505                      JNZ LAB_004398e9
004398e4  b901000000                MOV ECX,0x1
LAB_004398e9:
004398e9  394608                    CMP dword ptr [ESI + 0x8],EAX
004398ec  7505                      JNZ LAB_004398f3
004398ee  b901000000                MOV ECX,0x1
LAB_004398f3:
004398f3  39460c                    CMP dword ptr [ESI + 0xc],EAX
004398f6  7505                      JNZ LAB_004398fd
004398f8  b901000000                MOV ECX,0x1
LAB_004398fd:
004398fd  394610                    CMP dword ptr [ESI + 0x10],EAX
00439900  7505                      JNZ LAB_00439907
00439902  b901000000                MOV ECX,0x1
LAB_00439907:
00439907  394614                    CMP dword ptr [ESI + 0x14],EAX
0043990a  7505                      JNZ LAB_00439911
0043990c  b901000000                MOV ECX,0x1
LAB_00439911:
00439911  394618                    CMP dword ptr [ESI + 0x18],EAX
00439914  7505                      JNZ LAB_0043991b
00439916  b901000000                MOV ECX,0x1
LAB_0043991b:
0043991b  39461c                    CMP dword ptr [ESI + 0x1c],EAX
0043991e  7505                      JNZ LAB_00439925
00439920  b901000000                MOV ECX,0x1
LAB_00439925:
00439925  8b17                      MOV EDX,dword ptr [EDI]
00439927  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0043992e  751c                      JNZ LAB_0043994c
00439930  85c9                      TEST ECX,ECX
00439932  7518                      JNZ LAB_0043994c
00439934  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
0043993b  7d0f                      JGE LAB_0043994c
0043993d  8b4c2414                  MOV ECX,dword ptr [ESP + local_a3c]
00439941  89448c50                  MOV dword ptr [ESP + ECX*0x4 + 0x50],EAX
00439945  83c101                    ADD ECX,0x1
00439948  894c2414                  MOV dword ptr [ESP + local_a3c],ECX
LAB_0043994c:
0043994c  83c001                    ADD EAX,0x1
0043994f  83c704                    ADD EDI,0x4
00439952  3bc5                      CMP EAX,EBP
00439954  0f8c7affffff              JL LAB_004398d4
0043995a  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
0043995e  8b7c2430                  MOV EDI,dword ptr [ESP + local_a20]
LAB_00439962:
00439962  8b4c2414                  MOV ECX,dword ptr [ESP + local_a3c]
00439966  51                        PUSH ECX
00439967  6822010000                PUSH 0x122
0043996c  e8ffd7fdff                CALL FUN_00417170  ; FUN_00417170
00439971  8b448458                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x58]
00439975  8b4c2428                  MOV ECX,dword ptr [ESP + local_a30]
00439979  8907                      MOV dword ptr [EDI],EAX
0043997b  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00439981  8b09                      MOV ECX,dword ptr [ECX]
00439983  8b1482                    MOV EDX,dword ptr [EDX + EAX*0x4]
00439986  83c408                    ADD ESP,0x8
00439989  899168030000              MOV dword ptr [ECX + 0x368],EDX
LAB_0043998f:
0043998f  8344242004                ADD dword ptr [ESP + local_a30],0x4
00439994  83c704                    ADD EDI,0x4
00439997  836c241801                SUB dword ptr [ESP + local_a38],0x1
0043999c  897c2430                  MOV dword ptr [ESP + local_a20],EDI
004399a0  0f85fafeffff              JNZ LAB_004398a0
004399a6  8b44241c                  MOV EAX,dword ptr [ESP + local_a34]
004399aa  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
004399ae  c700ca000000              MOV dword ptr [EAX],0xca
004399b4  c705841b450002000000      MOV dword ptr [DAT_00451b84],0x2  ; DAT_00451b84
004399be  e9d0050000                JMP LAB_00439f93
LAB_004399c3:
004399c3  81f9d2000000              CMP ECX,0xd2
004399c9  0f8cac050000              JL LAB_00439f7b
004399cf  81f9dc000000              CMP ECX,0xdc
004399d5  0f8da0050000              JGE LAB_00439f7b
004399db  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
004399df  69c013010000              IMUL EAX,EAX,0x113
004399e5  8b0dac1b4500              MOV ECX,dword ptr [DAT_00451bac]  ; DAT_00451bac
004399eb  56                        PUSH ESI
004399ec  33ed                      XOR EBP,EBP
004399ee  55                        PUSH EBP
004399ef  55                        PUSH EBP
004399f0  6aff                      PUSH -0x1
004399f2  bb9a010000                MOV EBX,0x19a
004399f7  2bd8                      SUB EBX,EAX
004399f9  6a41                      PUSH 0x41
004399fb  53                        PUSH EBX
004399fc  e80f560000                CALL FUN_0043f010  ; FUN_0043f010
00439a01  392db8134500              CMP dword ptr [DAT_004513b8],EBP  ; DAT_004513b8
00439a07  8b15a81b4500              MOV EDX,dword ptr [DAT_00451ba8]  ; DAT_00451ba8
00439a0d  7458                      JZ LAB_00439a67
00439a0f  a17cd34400                MOV EAX,[DAT_0044d37c]  ; DAT_0044d37c
00439a14  03c0                      ADD EAX,EAX
00439a16  3bc5                      CMP EAX,EBP
00439a18  7e2a                      JLE LAB_00439a44
00439a1a  03c0                      ADD EAX,EAX
00439a1c  03c0                      ADD EAX,EAX
00439a1e  8bc8                      MOV ECX,EAX
00439a20  c1e902                    SHR ECX,0x2
00439a23  bea0d54400                MOV ESI,DAT_0044d5a0  ; DAT_0044d5a0
00439a28  bf50d64400                MOV EDI,DAT_0044d650  ; DAT_0044d650
00439a2d  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044d5a0, DAT_0044d650, DAT_0044d5a4, DAT_0044d654
00439a2f  8bc8                      MOV ECX,EAX
00439a31  c1e902                    SHR ECX,0x2
00439a34  be48d54400                MOV ESI,DAT_0044d548  ; DAT_0044d548
00439a39  bff8d54400                MOV EDI,DAT_0044d5f8  ; DAT_0044d5f8
00439a3e  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044d548, DAT_0044d5f8, DAT_0044d54c, DAT_0044d5fc
00439a40  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
LAB_00439a44:
00439a44  8b0d8c1b4500              MOV ECX,dword ptr [DAT_00451b8c]  ; DAT_00451b8c
00439a4a  a1881b4500                MOV EAX,[DAT_00451b88]  ; DAT_00451b88
00439a4f  890c95981b4500            MOV dword ptr [EDX*0x4 + 0x451b98],ECX  ; DAT_00451b9c
00439a56  8b4c241c                  MOV ECX,dword ptr [ESP + local_a34]
00439a5a  890495901b4500            MOV dword ptr [EDX*0x4 + 0x451b90],EAX  ; DAT_00451b94
00439a61  c701c8000000              MOV dword ptr [ECX],0xc8
LAB_00439a67:
00439a67  8b0495981b4500            MOV EAX,dword ptr [EDX*0x4 + 0x451b98]  ; DAT_00451b9c
00439a6e  83f8ff                    CMP EAX,-0x1
00439a71  7427                      JZ LAB_00439a9a
00439a73  6bc016                    IMUL EAX,EAX,0x16
00439a76  68ffa7a700                PUSH 0xa7a7ff
00439a7b  6a13                      PUSH 0x13
00439a7d  68a1000000                PUSH 0xa1
00439a82  05a8000000                ADD EAX,0xa8
00439a87  50                        PUSH EAX
00439a88  8d532e                    LEA EDX,[EBX + 0x2e]
00439a8b  52                        PUSH EDX
00439a8c  e83ff0ffff                CALL FUN_00438ad0  ; FUN_00438ad0
00439a91  8b15a81b4500              MOV EDX,dword ptr [DAT_00451ba8]  ; DAT_00451ba8
00439a97  83c414                    ADD ESP,0x14
LAB_00439a9a:
00439a9a  8b0495901b4500            MOV EAX,dword ptr [EDX*0x4 + 0x451b90]  ; DAT_00451b94
00439aa1  83f8ff                    CMP EAX,-0x1
00439aa4  7421                      JZ LAB_00439ac7
00439aa6  6bc016                    IMUL EAX,EAX,0x16
00439aa9  68ffa7a700                PUSH 0xa7a7ff
00439aae  6a13                      PUSH 0x13
00439ab0  0530010000                ADD EAX,0x130
00439ab5  68a1000000                PUSH 0xa1
00439aba  50                        PUSH EAX
00439abb  8d432e                    LEA EAX,[EBX + 0x2e]
00439abe  50                        PUSH EAX
00439abf  e80cf0ffff                CALL FUN_00438ad0  ; FUN_00438ad0
00439ac4  83c414                    ADD ESP,0x14
LAB_00439ac7:
00439ac7  a160d74400                MOV EAX,[DAT_0044d760]  ; DAT_0044d760
00439acc  83f809                    CMP EAX,0x9
00439acf  0f873c030000              JA LAB_00439e11
00439ad5  68ffffff00                PUSH 0xffffff
00439ada  83c32c                    ADD EBX,0x2c
00439add  83f805                    CMP EAX,0x5
00439ae0  6a17                      PUSH 0x17
00439ae2  68a5000000                PUSH 0xa5
00439ae7  0f8dfd010000              JGE LAB_00439cea
00439aed  6bc016                    IMUL EAX,EAX,0x16
00439af0  0590000000                ADD EAX,0x90
00439af5  50                        PUSH EAX
00439af6  53                        PUSH EBX
00439af7  e8a4eeffff                CALL FUN_004389a0  ; FUN_004389a0
00439afc  83c414                    ADD ESP,0x14
00439aff  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00439b05  0f84c6020000              JZ LAB_00439dd1
00439b0b  8b3d60d74400              MOV EDI,dword ptr [DAT_0044d760]  ; DAT_0044d760
00439b11  8b1d7cd34400              MOV EBX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
00439b17  8b2da81b4500              MOV EBP,dword ptr [DAT_00451ba8]  ; DAT_00451ba8
00439b1d  83c7ff                    ADD EDI,-0x1
00439b20  83ff02                    CMP EDI,0x2
00439b23  0f87e2000000              JA LAB_00439c0b
00439b29  833cad901b4500ff          CMP dword ptr [EBP*0x4 + 0x451b90],-0x1  ; DAT_00451b94
00439b31  893cad981b4500            MOV dword ptr [EBP*0x4 + 0x451b98],EDI  ; DAT_00451b9c
00439b38  750b                      JNZ LAB_00439b45
00439b3a  c704ad901b450000000000    MOV dword ptr [EBP*0x4 + 0x451b90],0x0  ; DAT_00451b94
LAB_00439b45:
00439b45  8b0cad901b4500            MOV ECX,dword ptr [EBP*0x4 + 0x451b90]  ; DAT_00451b94
00439b4c  8bc5                      MOV EAX,EBP
00439b4e  0fafcb                    IMUL ECX,EBX
00439b51  83c701                    ADD EDI,0x1
00439b54  0fafc3                    IMUL EAX,EBX
00439b57  85db                      TEST EBX,EBX
00439b59  0f8e8c000000              JLE LAB_00439beb
00439b5f  8d348d00000000            LEA ESI,[ECX*0x4 + 0x0]
00439b66  8d0c8500000000            LEA ECX,[EAX*0x4 + 0x0]
00439b6d  894c242c                  MOV dword ptr [ESP + local_a24],ECX
00439b71  895c2430                  MOV dword ptr [ESP + local_a20],EBX
00439b75  eb09                      JMP LAB_00439b80
LAB_00439b80:
00439b80  8b8e88d34400              MOV ECX,dword ptr [ESI + DAT_0044d388]  ; DAT_0044d388, DAT_0044d38c
00439b86  0fafcf                    IMUL ECX,EDI
00439b89  b856555555                MOV EAX,0x55555556
00439b8e  f7e9                      IMUL ECX
00439b90  8bca                      MOV ECX,EDX
00439b92  c1e91f                    SHR ECX,0x1f
00439b95  03ca                      ADD ECX,EDX
00439b97  8b9668d44400              MOV EDX,dword ptr [ESI + DAT_0044d468]  ; DAT_0044d468, DAT_0044d46c
00439b9d  0fafd7                    IMUL EDX,EDI
00439ba0  b856555555                MOV EAX,0x55555556
00439ba5  f7ea                      IMUL EDX
00439ba7  8bc2                      MOV EAX,EDX
00439ba9  c1e81f                    SHR EAX,0x1f
00439bac  03c2                      ADD EAX,EDX
00439bae  83f801                    CMP EAX,0x1
00439bb1  7d09                      JGE LAB_00439bbc
00439bb3  85c9                      TEST ECX,ECX
00439bb5  7e05                      JLE LAB_00439bbc
00439bb7  b801000000                MOV EAX,0x1
LAB_00439bbc:
00439bbc  8b54242c                  MOV EDX,dword ptr [ESP + local_a24]
00439bc0  2bc8                      SUB ECX,EAX
00439bc2  8982f8d54400              MOV dword ptr [EDX + 0x44d5f8],EAX  ; DAT_0044d624, DAT_0044d628
00439bc8  898a50d64400              MOV dword ptr [EDX + 0x44d650],ECX  ; DAT_0044d67c, DAT_0044d680
00439bce  790a                      JNS LAB_00439bda
00439bd0  c78250d6440000000000      MOV dword ptr [EDX + 0x44d650],0x0  ; DAT_0044d680
LAB_00439bda:
00439bda  83c204                    ADD EDX,0x4
00439bdd  83c604                    ADD ESI,0x4
00439be0  836c243001                SUB dword ptr [ESP + local_a20],0x1
00439be5  8954242c                  MOV dword ptr [ESP + local_a24],EDX
00439be9  7595                      JNZ LAB_00439b80
LAB_00439beb:
00439beb  a160d74400                MOV EAX,[DAT_0044d760]  ; DAT_0044d760
00439bf0  83c0ff                    ADD EAX,-0x1
00439bf3  8904ad741b4500            MOV dword ptr [EBP*0x4 + 0x451b74],EAX  ; DAT_00451b78
00439bfa  8b04ad901b4500            MOV EAX,dword ptr [EBP*0x4 + 0x451b90]  ; DAT_00451b94
00439c01  83c001                    ADD EAX,0x1
00439c04  8904ad80d34400            MOV dword ptr [EBP*0x4 + 0x44d380],EAX  ; DAT_0044d384
LAB_00439c0b:
00439c0b  a160d74400                MOV EAX,[DAT_0044d760]  ; DAT_0044d760
00439c10  85c0                      TEST EAX,EAX
00439c12  754e                      JNZ LAB_00439c62
00439c14  83c8ff                    OR EAX,0xffffffff
00439c17  8904ad981b4500            MOV dword ptr [EBP*0x4 + 0x451b98],EAX  ; DAT_00451b9c
00439c1e  8904ad901b4500            MOV dword ptr [EBP*0x4 + 0x451b90],EAX  ; DAT_00451b94
00439c25  8bc5                      MOV EAX,EBP
00439c27  0fafc3                    IMUL EAX,EBX
00439c2a  85db                      TEST EBX,EBX
00439c2c  7e24                      JLE LAB_00439c52
00439c2e  03db                      ADD EBX,EBX
00439c30  03db                      ADD EBX,EBX
00439c32  8d3c8550d64400            LEA EDI,[EAX*0x4 + 0x44d650]  ; DAT_0044d67c
00439c39  8d1485f8d54400            LEA EDX,[EAX*0x4 + 0x44d5f8]  ; DAT_0044d624
00439c40  8bcb                      MOV ECX,EBX
00439c42  c1e902                    SHR ECX,0x2
00439c45  33c0                      XOR EAX,EAX
00439c47  f3ab                      STOSD.REP ES:EDI  ; DAT_0044d67c, DAT_0044d680
00439c49  8bcb                      MOV ECX,EBX
00439c4b  c1e902                    SHR ECX,0x2
00439c4e  8bfa                      MOV EDI,EDX
00439c50  f3ab                      STOSD.REP ES:EDI  ; DAT_0044d624, DAT_0044d628
LAB_00439c52:
00439c52  c704ad80d3440000000000    MOV dword ptr [EBP*0x4 + 0x44d380],0x0  ; DAT_0044d384
00439c5d  e96f010000                JMP LAB_00439dd1
LAB_00439c62:
00439c62  83f804                    CMP EAX,0x4
00439c65  0f8566010000              JNZ LAB_00439dd1
00439c6b  83c8ff                    OR EAX,0xffffffff
00439c6e  8bd5                      MOV EDX,EBP
00439c70  0fafd3                    IMUL EDX,EBX
00439c73  85db                      TEST EBX,EBX
00439c75  8904ad981b4500            MOV dword ptr [EBP*0x4 + 0x451b98],EAX  ; DAT_00451b9c
00439c7c  8904ad901b4500            MOV dword ptr [EBP*0x4 + 0x451b90],EAX  ; DAT_00451b94
00439c83  7e2c                      JLE LAB_00439cb1
00439c85  03db                      ADD EBX,EBX
00439c87  03db                      ADD EBX,EBX
00439c89  8bcb                      MOV ECX,EBX
00439c8b  c1e902                    SHR ECX,0x2
00439c8e  b81e000000                MOV EAX,0x1e
00439c93  8d3c9550d64400            LEA EDI,[EDX*0x4 + 0x44d650]  ; DAT_0044d67c
00439c9a  f3ab                      STOSD.REP ES:EDI  ; DAT_0044d67c, DAT_0044d680
00439c9c  8d3495f8d54400            LEA ESI,[EDX*0x4 + 0x44d5f8]  ; DAT_0044d624
00439ca3  8bcb                      MOV ECX,EBX
00439ca5  c1e902                    SHR ECX,0x2
00439ca8  b802000000                MOV EAX,0x2
00439cad  8bfe                      MOV EDI,ESI
00439caf  f3ab                      STOSD.REP ES:EDI  ; DAT_0044d624, DAT_0044d628
LAB_00439cb1:
00439cb1  b803000000                MOV EAX,0x3
00439cb6  c7049514d6440001000000    MOV dword ptr [EDX*0x4 + 0x44d614],0x1  ; DAT_0044d640
00439cc1  c704956cd644000f000000    MOV dword ptr [EDX*0x4 + 0x44d66c],0xf  ; DAT_0044d698
00439ccc  8904951cd64400            MOV dword ptr [EDX*0x4 + 0x44d61c],EAX  ; DAT_0044d648
00439cd3  89049520d64400            MOV dword ptr [EDX*0x4 + 0x44d620],EAX  ; DAT_0044d64c
00439cda  c704ad80d3440006000000    MOV dword ptr [EBP*0x4 + 0x44d380],0x6  ; DAT_0044d384
00439ce5  e9e7000000                JMP LAB_00439dd1
LAB_00439cea:
00439cea  6bc016                    IMUL EAX,EAX,0x16
00439ced  05c0000000                ADD EAX,0xc0
00439cf2  50                        PUSH EAX
00439cf3  53                        PUSH EBX
00439cf4  e8a7ecffff                CALL FUN_004389a0  ; FUN_004389a0
00439cf9  83c414                    ADD ESP,0x14
00439cfc  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00439d02  0f84c9000000              JZ LAB_00439dd1
00439d08  a1a81b4500                MOV EAX,[DAT_00451ba8]  ; DAT_00451ba8
00439d0d  833c85981b4500ff          CMP dword ptr [EAX*0x4 + 0x451b98],-0x1  ; DAT_00451b9c
00439d15  7507                      JNZ LAB_00439d1e
00439d17  892c85981b4500            MOV dword ptr [EAX*0x4 + 0x451b98],EBP  ; DAT_00451b9c
LAB_00439d1e:
00439d1e  8b0d60d74400              MOV ECX,dword ptr [DAT_0044d760]  ; DAT_0044d760
00439d24  8d51fc                    LEA EDX,[ECX + -0x4]
00439d27  89148580d34400            MOV dword ptr [EAX*0x4 + 0x44d380],EDX  ; DAT_0044d384
00439d2e  8b1485981b4500            MOV EDX,dword ptr [EAX*0x4 + 0x451b98]  ; DAT_00451b9c
00439d35  83c1fb                    ADD ECX,-0x5
00439d38  891485741b4500            MOV dword ptr [EAX*0x4 + 0x451b74],EDX  ; DAT_00451b78
00439d3f  8d7a01                    LEA EDI,[EDX + 0x1]
00439d42  8b157cd34400              MOV EDX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
00439d48  890c85901b4500            MOV dword ptr [EAX*0x4 + 0x451b90],ECX  ; DAT_00451b94
00439d4f  0fafc2                    IMUL EAX,EDX
00439d52  0fafca                    IMUL ECX,EDX
00439d55  3bd5                      CMP EDX,EBP
00439d57  0f8e74000000              JLE LAB_00439dd1
00439d5d  8d348d00000000            LEA ESI,[ECX*0x4 + 0x0]
00439d64  8d1c8500000000            LEA EBX,[EAX*0x4 + 0x0]
00439d6b  8bea                      MOV EBP,EDX
00439d6d  8d4900                    LEA ECX,[ECX]
LAB_00439d70:
00439d70  8b8e88d34400              MOV ECX,dword ptr [ESI + 0x44d388]  ; DAT_0044d464, DAT_0044d468
00439d76  0fafcf                    IMUL ECX,EDI
00439d79  b856555555                MOV EAX,0x55555556
00439d7e  f7e9                      IMUL ECX
00439d80  8bca                      MOV ECX,EDX
00439d82  c1e91f                    SHR ECX,0x1f
00439d85  03ca                      ADD ECX,EDX
00439d87  8b9668d44400              MOV EDX,dword ptr [ESI + 0x44d468]  ; DAT_0044d544, DAT_0044d548
00439d8d  0fafd7                    IMUL EDX,EDI
00439d90  b856555555                MOV EAX,0x55555556
00439d95  f7ea                      IMUL EDX
00439d97  8bc2                      MOV EAX,EDX
00439d99  c1e81f                    SHR EAX,0x1f
00439d9c  03c2                      ADD EAX,EDX
00439d9e  83f801                    CMP EAX,0x1
00439da1  7d09                      JGE LAB_00439dac
00439da3  85c9                      TEST ECX,ECX
00439da5  7e05                      JLE LAB_00439dac
00439da7  b801000000                MOV EAX,0x1
LAB_00439dac:
00439dac  2bc8                      SUB ECX,EAX
00439dae  8983f8d54400              MOV dword ptr [EBX + 0x44d5f8],EAX  ; DAT_0044d624, DAT_0044d628
00439db4  898b50d64400              MOV dword ptr [EBX + 0x44d650],ECX  ; DAT_0044d67c, DAT_0044d680
00439dba  790a                      JNS LAB_00439dc6
00439dbc  c78350d6440000000000      MOV dword ptr [EBX + 0x44d650],0x0  ; DAT_0044d67c
LAB_00439dc6:
00439dc6  83c604                    ADD ESI,0x4
00439dc9  83c304                    ADD EBX,0x4
00439dcc  83ed01                    SUB EBP,0x1
00439dcf  759f                      JNZ LAB_00439d70
LAB_00439dd1:
00439dd1  833da413450000            CMP dword ptr [DAT_004513a4],0x0  ; DAT_004513a4
00439dd8  7407                      JZ LAB_00439de1
00439dda  832d60d7440001            SUB dword ptr [DAT_0044d760],0x1  ; DAT_0044d760
LAB_00439de1:
00439de1  833da813450000            CMP dword ptr [DAT_004513a8],0x0  ; DAT_004513a8
00439de8  7407                      JZ LAB_00439df1
00439dea  830560d7440001            ADD dword ptr [DAT_0044d760],0x1  ; DAT_0044d760
LAB_00439df1:
00439df1  833d60d7440000            CMP dword ptr [DAT_0044d760],0x0  ; DAT_0044d760
00439df8  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
00439dfc  0f8d7d010000              JGE LAB_00439f7f
00439e02  c70560d744000a000000      MOV dword ptr [DAT_0044d760],0xa  ; DAT_0044d760
00439e0c  e96e010000                JMP LAB_00439f7f
LAB_00439e11:
00439e11  83f80a                    CMP EAX,0xa
00439e14  0f85b6000000              JNZ LAB_00439ed0
00439e1a  68ffffff00                PUSH 0xffffff
00439e1f  6a18                      PUSH 0x18
00439e21  6a53                      PUSH 0x53
00439e23  68b1010000                PUSH 0x1b1
00439e28  83c316                    ADD EBX,0x16
00439e2b  53                        PUSH EBX
00439e2c  e86febffff                CALL FUN_004389a0  ; FUN_004389a0
00439e31  83c414                    ADD ESP,0x14
00439e34  392db0134500              CMP dword ptr [DAT_004513b0],EBP  ; DAT_004513b0
00439e3a  7407                      JZ LAB_00439e43
00439e3c  830560d7440001            ADD dword ptr [DAT_0044d760],0x1  ; DAT_0044d760
LAB_00439e43:
00439e43  392da4134500              CMP dword ptr [DAT_004513a4],EBP  ; DAT_004513a4
00439e49  7407                      JZ LAB_00439e52
00439e4b  832d60d7440001            SUB dword ptr [DAT_0044d760],0x1  ; DAT_0044d760
LAB_00439e52:
00439e52  392da8134500              CMP dword ptr [DAT_004513a8],EBP  ; DAT_004513a8
00439e58  7406                      JZ LAB_00439e60
00439e5a  892d60d74400              MOV dword ptr [DAT_0044d760],EBP  ; DAT_0044d760
LAB_00439e60:
00439e60  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00439e66  0f8413010000              JZ LAB_00439f7f
00439e6c  8b44241c                  MOV EAX,dword ptr [ESP + local_a34]
00439e70  c700c8000000              MOV dword ptr [EAX],0xc8
LAB_00439e76:
00439e76  33ff                      XOR EDI,EDI
LAB_00439e78:
00439e78  393db4134500              CMP dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
00439e7e  7508                      JNZ LAB_00439e88
LAB_00439e80:
00439e80  393dbc134500              CMP dword ptr [DAT_004513bc],EDI  ; DAT_004513bc
00439e86  740b                      JZ LAB_00439e93
LAB_00439e88:
00439e88  57                        PUSH EDI
00439e89  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
00439e8e  e89d7bfcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00439e93:
00439e93  393db8134500              CMP dword ptr [DAT_004513b8],EDI  ; DAT_004513b8
00439e99  740b                      JZ LAB_00439ea6
00439e9b  57                        PUSH EDI
00439e9c  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00439ea1  e88a7bfcff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00439ea6:
00439ea6  8b8c24440a0000            MOV ECX,dword ptr [ESP + local_c]
00439ead  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
00439eb4  59                        POP ECX
00439eb5  5f                        POP EDI
00439eb6  5e                        POP ESI
00439eb7  5d                        POP EBP
00439eb8  5b                        POP EBX
00439eb9  8b8c242c0a0000            MOV ECX,dword ptr [ESP + local_10]
00439ec0  33cc                      XOR ECX,ESP
00439ec2  e8ebb10000                CALL __security_check_cookie  ; __security_check_cookie
00439ec7  81c43c0a0000              ADD ESP,0xa3c
00439ecd  c21c00                    RET 0x1c
LAB_00439ed0:
00439ed0  83f80b                    CMP EAX,0xb
00439ed3  0f85a6000000              JNZ LAB_00439f7f
00439ed9  68ffffff00                PUSH 0xffffff
00439ede  6a18                      PUSH 0x18
00439ee0  6a6a                      PUSH 0x6a
00439ee2  68b1010000                PUSH 0x1b1
00439ee7  83c37a                    ADD EBX,0x7a
00439eea  53                        PUSH EBX
00439eeb  e8b0eaffff                CALL FUN_004389a0  ; FUN_004389a0
00439ef0  83c414                    ADD ESP,0x14
00439ef3  392da4134500              CMP dword ptr [DAT_004513a4],EBP  ; DAT_004513a4
00439ef9  7407                      JZ LAB_00439f02
00439efb  832d60d7440002            SUB dword ptr [DAT_0044d760],0x2  ; DAT_0044d760
LAB_00439f02:
00439f02  392da8134500              CMP dword ptr [DAT_004513a8],EBP  ; DAT_004513a8
00439f08  7406                      JZ LAB_00439f10
00439f0a  892d60d74400              MOV dword ptr [DAT_0044d760],EBP  ; DAT_0044d760
LAB_00439f10:
00439f10  392dac134500              CMP dword ptr [DAT_004513ac],EBP  ; DAT_004513ac
00439f16  7407                      JZ LAB_00439f1f
00439f18  832d60d7440001            SUB dword ptr [DAT_0044d760],0x1  ; DAT_0044d760
LAB_00439f1f:
00439f1f  392db4134500              CMP dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00439f25  7458                      JZ LAB_00439f7f
00439f27  a17cd34400                MOV EAX,[DAT_0044d37c]  ; DAT_0044d37c
00439f2c  03c0                      ADD EAX,EAX
00439f2e  3bc5                      CMP EAX,EBP
00439f30  7e2c                      JLE LAB_00439f5e
00439f32  03c0                      ADD EAX,EAX
00439f34  03c0                      ADD EAX,EAX
00439f36  8bc8                      MOV ECX,EAX
00439f38  c1e902                    SHR ECX,0x2
00439f3b  bea0d54400                MOV ESI,DAT_0044d5a0  ; DAT_0044d5a0
00439f40  bf50d64400                MOV EDI,DAT_0044d650  ; DAT_0044d650
00439f45  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044d5a0, DAT_0044d650, DAT_0044d5a4, DAT_0044d654
00439f47  8bc8                      MOV ECX,EAX
00439f49  c1e902                    SHR ECX,0x2
00439f4c  be48d54400                MOV ESI,DAT_0044d548  ; DAT_0044d548
00439f51  bff8d54400                MOV EDI,DAT_0044d5f8  ; DAT_0044d5f8
00439f56  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044d548, DAT_0044d5f8, DAT_0044d54c, DAT_0044d5fc
00439f58  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
00439f5c  33ed                      XOR EBP,EBP
LAB_00439f5e:
00439f5e  8b4c241c                  MOV ECX,dword ptr [ESP + local_a34]
00439f62  c701c8000000              MOV dword ptr [ECX],0xc8
00439f68  55                        PUSH EBP
00439f69  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00439f6e  892db4134500              MOV dword ptr [DAT_004513b4],EBP  ; DAT_004513b4
00439f74  e8b77afcff                CALL FUN_00401a30  ; FUN_00401a30
00439f79  eb04                      JMP LAB_00439f7f
LAB_00439f7b:
00439f7b  8b742424                  MOV ESI,dword ptr [ESP + local_a2c]
LAB_00439f7f:
00439f7f  8b54241c                  MOV EDX,dword ptr [ESP + local_a34]
00439f83  813aca000000              CMP dword ptr [EDX],0xca
00439f89  0f85e7feffff              JNZ LAB_00439e76
00439f8f  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
LAB_00439f93:
00439f93  a1b0134500                MOV EAX,[DAT_004513b0]  ; DAT_004513b0
00439f98  8b0dac134500              MOV ECX,dword ptr [DAT_004513ac]  ; DAT_004513ac
00439f9e  8b542438                  MOV EDX,dword ptr [ESP + local_a18]
00439fa2  56                        PUSH ESI
00439fa3  50                        PUSH EAX
00439fa4  8b02                      MOV EAX,dword ptr [EDX]
00439fa6  51                        PUSH ECX
00439fa7  50                        PUSH EAX
00439fa8  e88381fcff                CALL FUN_00402130  ; FUN_00402130
00439fad  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00439fb3  83c410                    ADD ESP,0x10
00439fb6  56                        PUSH ESI
00439fb7  33ff                      XOR EDI,EDI
00439fb9  57                        PUSH EDI
00439fba  57                        PUSH EDI
00439fbb  6a08                      PUSH 0x8
00439fbd  6a03                      PUSH 0x3
00439fbf  6a03                      PUSH 0x3
00439fc1  e84a500000                CALL FUN_0043f010  ; FUN_0043f010
00439fc6  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00439fcc  56                        PUSH ESI
00439fcd  57                        PUSH EDI
00439fce  bd01000000                MOV EBP,0x1
00439fd3  55                        PUSH EBP
00439fd4  6a0f                      PUSH 0xf
00439fd6  689f000000                PUSH 0x9f
00439fdb  6a03                      PUSH 0x3
00439fdd  e82e500000                CALL FUN_0043f010  ; FUN_0043f010
00439fe2  393d841b4500              CMP dword ptr [DAT_00451b84],EDI  ; DAT_00451b84
00439fe8  7514                      JNZ LAB_00439ffe
00439fea  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00439ff0  56                        PUSH ESI
00439ff1  57                        PUSH EDI
00439ff2  57                        PUSH EDI
00439ff3  6a09                      PUSH 0x9
00439ff5  6a10                      PUSH 0x10
00439ff7  6a5c                      PUSH 0x5c
00439ff9  e812500000                CALL FUN_0043f010  ; FUN_0043f010
LAB_00439ffe:
00439ffe  392d841b4500              CMP dword ptr [DAT_00451b84],EBP  ; DAT_00451b84
0043a004  7514                      JNZ LAB_0043a01a
0043a006  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043a00c  56                        PUSH ESI
0043a00d  57                        PUSH EDI
0043a00e  57                        PUSH EDI
0043a00f  6a0a                      PUSH 0xa
0043a011  6a27                      PUSH 0x27
0043a013  6a40                      PUSH 0x40
0043a015  e8f64f0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043a01a:
0043a01a  833d841b450002            CMP dword ptr [DAT_00451b84],0x2  ; DAT_00451b84
0043a021  7514                      JNZ LAB_0043a037
0043a023  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043a029  56                        PUSH ESI
0043a02a  57                        PUSH EDI
0043a02b  57                        PUSH EDI
0043a02c  6a0b                      PUSH 0xb
0043a02e  6a40                      PUSH 0x40
0043a030  6a28                      PUSH 0x28
0043a032  e8d94f0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043a037:
0043a037  833d841b450003            CMP dword ptr [DAT_00451b84],0x3  ; DAT_00451b84
0043a03e  7514                      JNZ LAB_0043a054
0043a040  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043a046  56                        PUSH ESI
0043a047  57                        PUSH EDI
0043a048  57                        PUSH EDI
0043a049  6a0c                      PUSH 0xc
0043a04b  6a57                      PUSH 0x57
0043a04d  6a0f                      PUSH 0xf
0043a04f  e8bc4f0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043a054:
0043a054  833d841b450004            CMP dword ptr [DAT_00451b84],0x4  ; DAT_00451b84
0043a05b  7514                      JNZ LAB_0043a071
0043a05d  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043a063  56                        PUSH ESI
0043a064  57                        PUSH EDI
0043a065  57                        PUSH EDI
0043a066  6a0d                      PUSH 0xd
0043a068  6a6f                      PUSH 0x6f
0043a06a  6a25                      PUSH 0x25
0043a06c  e89f4f0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043a071:
0043a071  833d841b450005            CMP dword ptr [DAT_00451b84],0x5  ; DAT_00451b84
0043a078  7517                      JNZ LAB_0043a091
0043a07a  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0043a080  56                        PUSH ESI
0043a081  57                        PUSH EDI
0043a082  57                        PUSH EDI
0043a083  6a0e                      PUSH 0xe
0043a085  6889000000                PUSH 0x89
0043a08a  6a65                      PUSH 0x65
0043a08c  e87f4f0000                CALL FUN_0043f010  ; FUN_0043f010
LAB_0043a091:
0043a091  392d28d04400              CMP dword ptr [DAT_0044d028],EBP  ; DAT_0044d028
0043a097  750c                      JNZ LAB_0043a0a5
0043a099  b864000000                MOV EAX,0x64
0043a09e  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0043a0a3  eb05                      JMP LAB_0043a0aa
LAB_0043a0a5:
0043a0a5  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_0043a0aa:
0043a0aa  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a0b0  69c090090000              IMUL EAX,EAX,0x990
0043a0b6  6a5b                      PUSH 0x5b
0043a0b8  68ae000000                PUSH 0xae
0043a0bd  689b9bff00                PUSH 0xff9b9b
0043a0c2  8d94087c61d404            LEA EDX,[EAX + ECX*0x1 + 0x4d4617c]
0043a0c9  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043a0ce  57                        PUSH EDI
0043a0cf  52                        PUSH EDX
0043a0d0  50                        PUSH EAX
0043a0d1  e8ba71fcff                CALL FUN_00401290  ; FUN_00401290
0043a0d6  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
0043a0db  83c418                    ADD ESP,0x18
0043a0de  83f802                    CMP EAX,0x2
0043a0e1  7514                      JNZ LAB_0043a0f7
0043a0e3  6a73                      PUSH 0x73
0043a0e5  68ae000000                PUSH 0xae
0043a0ea  689b9bff00                PUSH 0xff9b9b
0043a0ef  57                        PUSH EDI
0043a0f0  68309a4400                PUSH DAT_00449a30  ; DAT_00449a30, str="Easy"
0043a0f5  eb54                      JMP LAB_0043a14b
LAB_0043a0f7:
0043a0f7  3bc5                      CMP EAX,EBP
0043a0f9  751b                      JNZ LAB_0043a116
0043a0fb  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0043a101  6a73                      PUSH 0x73
0043a103  68ae000000                PUSH 0xae
0043a108  689b9bff00                PUSH 0xff9b9b
0043a10d  57                        PUSH EDI
0043a10e  68289a4400                PUSH s_Normal_00449a28  ; s_Normal_00449a28, str="Normal"
0043a113  52                        PUSH EDX
0043a114  eb3c                      JMP LAB_0043a152
LAB_0043a116:
0043a116  3bc7                      CMP EAX,EDI
0043a118  751a                      JNZ LAB_0043a134
0043a11a  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0043a11f  6a73                      PUSH 0x73
0043a121  68ae000000                PUSH 0xae
0043a126  689b9bff00                PUSH 0xff9b9b
0043a12b  57                        PUSH EDI
0043a12c  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
0043a131  50                        PUSH EAX
0043a132  eb1e                      JMP LAB_0043a152
LAB_0043a134:
0043a134  83f8ff                    CMP EAX,-0x1
0043a137  7521                      JNZ LAB_0043a15a
0043a139  6a73                      PUSH 0x73
0043a13b  68ae000000                PUSH 0xae
0043a140  689b9bff00                PUSH 0xff9b9b
0043a145  57                        PUSH EDI
0043a146  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
LAB_0043a14b:
0043a14b  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043a151  51                        PUSH ECX
LAB_0043a152:
0043a152  e83971fcff                CALL FUN_00401290  ; FUN_00401290
0043a157  83c418                    ADD ESP,0x18
LAB_0043a15a:
0043a15a  393da4134500              CMP dword ptr [DAT_004513a4],EDI  ; DAT_004513a4
0043a160  741b                      JZ LAB_0043a17d
0043a162  a1841b4500                MOV EAX,[DAT_00451b84]  ; DAT_00451b84
0043a167  2bc5                      SUB EAX,EBP
0043a169  83f8ff                    CMP EAX,-0x1
0043a16c  a3841b4500                MOV [DAT_00451b84],EAX  ; DAT_00451b84
0043a171  750a                      JNZ LAB_0043a17d
0043a173  c705841b450005000000      MOV dword ptr [DAT_00451b84],0x5  ; DAT_00451b84
LAB_0043a17d:
0043a17d  393da8134500              CMP dword ptr [DAT_004513a8],EDI  ; DAT_004513a8
0043a183  7416                      JZ LAB_0043a19b
0043a185  a1841b4500                MOV EAX,[DAT_00451b84]  ; DAT_00451b84
0043a18a  83c001                    ADD EAX,0x1
0043a18d  99                        CDQ
0043a18e  b906000000                MOV ECX,0x6
0043a193  f7f9                      IDIV ECX
0043a195  8915841b4500              MOV dword ptr [DAT_00451b84],EDX  ; DAT_00451b84
LAB_0043a19b:
0043a19b  393db8134500              CMP dword ptr [DAT_004513b8],EDI  ; DAT_004513b8
0043a1a1  740f                      JZ LAB_0043a1b2
0043a1a3  8b54241c                  MOV EDX,dword ptr [ESP + local_a34]
0043a1a7  c702c8000000              MOV dword ptr [EDX],0xc8
0043a1ad  e9c6fcffff                JMP LAB_00439e78
LAB_0043a1b2:
0043a1b2  393db4134500              CMP dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
0043a1b8  0f84c2fcffff              JZ LAB_00439e80
0043a1be  8b157cd34400              MOV EDX,dword ptr [DAT_0044d37c]  ; DAT_0044d37c
0043a1c4  03d2                      ADD EDX,EDX
0043a1c6  33c0                      XOR EAX,EAX
0043a1c8  3bd7                      CMP EDX,EDI
0043a1ca  7e35                      JLE LAB_0043a201
0043a1cc  8d642400                  LEA ESP,[ESP]
LAB_0043a1d0:
0043a1d0  8b0c85f8d54400            MOV ECX,dword ptr [EAX*0x4 + DAT_0044d5f8]  ; DAT_0044d5f8, DAT_0044d5fc
0043a1d7  3bcf                      CMP ECX,EDI
0043a1d9  7e12                      JLE LAB_0043a1ed
0043a1db  8b348550d64400            MOV ESI,dword ptr [EAX*0x4 + DAT_0044d650]  ; DAT_0044d650, DAT_0044d654
0043a1e2  03f1                      ADD ESI,ECX
0043a1e4  893485a8d64400            MOV dword ptr [EAX*0x4 + DAT_0044d6a8],ESI  ; DAT_0044d6a8, DAT_0044d6ac
0043a1eb  eb07                      JMP LAB_0043a1f4
LAB_0043a1ed:
0043a1ed  893c85a8d64400            MOV dword ptr [EAX*0x4 + 0x44d6a8],EDI  ; DAT_0044d6ac
LAB_0043a1f4:
0043a1f4  890c8500d74400            MOV dword ptr [EAX*0x4 + DAT_0044d700],ECX  ; DAT_0044d700, DAT_0044d704
0043a1fb  03c5                      ADD EAX,EBP
0043a1fd  3bc2                      CMP EAX,EDX
0043a1ff  7ccf                      JL LAB_0043a1d0
LAB_0043a201:
0043a201  57                        PUSH EDI
0043a202  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043a207  893db4134500              MOV dword ptr [DAT_004513b4],EDI  ; DAT_004513b4
0043a20d  e81e78fcff                CALL FUN_00401a30  ; FUN_00401a30
0043a212  a1841b4500                MOV EAX,[DAT_00451b84]  ; DAT_00451b84
0043a217  3bc7                      CMP EAX,EDI
0043a219  0f854f050000              JNZ LAB_0043a76e
0043a21f  8b44241c                  MOV EAX,dword ptr [ESP + local_a34]
0043a223  8d4c2440                  LEA ECX,[ESP + 0x40]
0043a227  893db00b4500              MOV dword ptr [DAT_00450bb0],EDI  ; DAT_00450bb0
0043a22d  893db40b4500              MOV dword ptr [DAT_00450bb4],EDI  ; DAT_00450bb4
0043a233  51                        PUSH ECX
0043a234  8938                      MOV dword ptr [EAX],EDI
0043a236  ff15a4704400              CALL dword ptr [PTR_GetLocalTime_004470a4]  ; PTR_GetLocalTime_004470a4
0043a23c  0fb754244c                MOVZX EDX,word ptr [ESP + local_a04]
0043a241  0fb744244a                MOVZX EAX,word ptr [ESP + local_a06]
0043a246  0fb74c2448                MOVZX ECX,word ptr [ESP + local_a08]
0043a24b  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043a251  52                        PUSH EDX
0043a252  0fb754244a                MOVZX EDX,word ptr [ESP + local_a0a]
0043a257  50                        PUSH EAX
0043a258  0fb744244a                MOVZX EAX,word ptr [ESP + local_a0e]
0043a25d  51                        PUSH ECX
0043a25e  0fb74c244c                MOVZX ECX,word ptr [ESP + local_a10]
0043a263  52                        PUSH EDX
0043a264  50                        PUSH EAX
0043a265  51                        PUSH ECX
0043a266  8d942464080000            LEA EDX,[ESP + 0x864]
0043a26d  68909d4400                PUSH s_%4d%02d%02d_%02d%02d%02d_Battle_00449d90  ; s_%4d%02d%02d_%02d%02d%02d_Battle_00449d90, str="%4d%02d%02d_%02d%02d%02d_Battle"
0043a272  52                        PUSH EDX
0043a273  ffd6                      CALL ESI
0043a275  8d84246c080000            LEA EAX,[ESP + 0x86c]
0043a27c  50                        PUSH EAX
0043a27d  68d8994400                PUSH s_%s.lfr_004499d8  ; s_%s.lfr_004499d8, str="%s.lfr"
0043a282  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
0043a287  ffd6                      CALL ESI
0043a289  83c42c                    ADD ESP,0x2c
0043a28c  393de40b4500              CMP dword ptr [DAT_00450be4],EDI  ; DAT_00450be4
0043a292  893d6c0b4500              MOV dword ptr [DAT_00450b6c],EDI  ; DAT_00450b6c
0043a298  7406                      JZ LAB_0043a2a0
0043a29a  892d700b4500              MOV dword ptr [DAT_00450b70],EBP  ; DAT_00450b70
LAB_0043a2a0:
0043a2a0  6890010000                PUSH 0x190
0043a2a5  8d6b04                    LEA EBP,[EBX + 0x4]
0043a2a8  57                        PUSH EDI
0043a2a9  55                        PUSH EBP
0043a2aa  896c2438                  MOV dword ptr [ESP + local_a24],EBP
0043a2ae  e8edad0000                CALL memset  ; memset
0043a2b3  83c40c                    ADD ESP,0xc
0043a2b6  833d28d0440001            CMP dword ptr [DAT_0044d028],0x1  ; DAT_0044d028
0043a2bd  7541                      JNZ LAB_0043a300
0043a2bf  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a2c5  8b918423d804              MOV EDX,dword ptr [ECX + 0x4d82384]
0043a2cb  83ea02                    SUB EDX,0x2
0043a2ce  52                        PUSH EDX
0043a2cf  6823010000                PUSH 0x123
0043a2d4  e897cefdff                CALL FUN_00417170  ; FUN_00417170
0043a2d9  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0043a2de  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a2e4  8b918423d804              MOV EDX,dword ptr [ECX + 0x4d82384]
0043a2ea  83ea03                    SUB EDX,0x3
0043a2ed  83c408                    ADD ESP,0x8
0043a2f0  3bc2                      CMP EAX,EDX
0043a2f2  7511                      JNZ LAB_0043a305
0043a2f4  b863000000                MOV EAX,0x63
0043a2f9  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0043a2fe  eb05                      JMP LAB_0043a305
LAB_0043a300:
0043a300  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_0043a305:
0043a305  89442414                  MOV dword ptr [ESP + local_a3c],EAX
0043a309  b80a000000                MOV EAX,0xa
0043a30e  8d8b98010000              LEA ECX,[EBX + 0x198]
0043a314  8d7046                    LEA ESI,[EAX + 0x46]
LAB_0043a317:
0043a317  807c03fa00                CMP byte ptr [EBX + EAX*0x1 + -0x6],0x0
0043a31c  7411                      JZ LAB_0043a32f
0043a31e  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
0043a321  39ba64030000              CMP dword ptr [EDX + 0x364],EDI
0043a327  7506                      JNZ LAB_0043a32f
0043a329  898264030000              MOV dword ptr [EDX + 0x364],EAX
LAB_0043a32f:
0043a32f  807c03fb00                CMP byte ptr [EBX + EAX*0x1 + -0x5],0x0
0043a334  7415                      JZ LAB_0043a34b
0043a336  8b11                      MOV EDX,dword ptr [ECX]
0043a338  39ba64030000              CMP dword ptr [EDX + 0x364],EDI
0043a33e  750b                      JNZ LAB_0043a34b
0043a340  8d7801                    LEA EDI,[EAX + 0x1]
0043a343  89ba64030000              MOV dword ptr [EDX + 0x364],EDI
0043a349  33ff                      XOR EDI,EDI
LAB_0043a34b:
0043a34b  807c03fc00                CMP byte ptr [EBX + EAX*0x1 + -0x4],0x0
0043a350  7416                      JZ LAB_0043a368
0043a352  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0043a355  39ba64030000              CMP dword ptr [EDX + 0x364],EDI
0043a35b  750b                      JNZ LAB_0043a368
0043a35d  8d7802                    LEA EDI,[EAX + 0x2]
0043a360  89ba64030000              MOV dword ptr [EDX + 0x364],EDI
0043a366  33ff                      XOR EDI,EDI
LAB_0043a368:
0043a368  807c03fd00                CMP byte ptr [EBX + EAX*0x1 + -0x3],0x0
0043a36d  7416                      JZ LAB_0043a385
0043a36f  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0043a372  39ba64030000              CMP dword ptr [EDX + 0x364],EDI
0043a378  750b                      JNZ LAB_0043a385
0043a37a  8d7803                    LEA EDI,[EAX + 0x3]
0043a37d  89ba64030000              MOV dword ptr [EDX + 0x364],EDI
0043a383  33ff                      XOR EDI,EDI
LAB_0043a385:
0043a385  807c03fe00                CMP byte ptr [EBX + EAX*0x1 + -0x2],0x0
0043a38a  7416                      JZ LAB_0043a3a2
0043a38c  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
0043a38f  39ba64030000              CMP dword ptr [EDX + 0x364],EDI
0043a395  750b                      JNZ LAB_0043a3a2
0043a397  8d7804                    LEA EDI,[EAX + 0x4]
0043a39a  89ba64030000              MOV dword ptr [EDX + 0x364],EDI
0043a3a0  33ff                      XOR EDI,EDI
LAB_0043a3a2:
0043a3a2  83c114                    ADD ECX,0x14
0043a3a5  83c005                    ADD EAX,0x5
0043a3a8  83ee01                    SUB ESI,0x1
0043a3ab  0f8566ffffff              JNZ LAB_0043a317
0043a3b1  893d240c4500              MOV dword ptr [DAT_00450c24],EDI  ; DAT_00450c24
0043a3b7  893d200c4500              MOV dword ptr [DAT_00450c20],EDI  ; DAT_00450c20
0043a3bd  893d1c0c4500              MOV dword ptr [DAT_00450c1c],EDI  ; DAT_00450c1c
0043a3c3  893d180c4500              MOV dword ptr [DAT_00450c18],EDI  ; DAT_00450c18
0043a3c9  893d140c4500              MOV dword ptr [DAT_00450c14],EDI  ; DAT_00450c14
0043a3cf  893d100c4500              MOV dword ptr [DAT_00450c10],EDI  ; DAT_00450c10
0043a3d5  893d0c0c4500              MOV dword ptr [DAT_00450c0c],EDI  ; DAT_00450c0c
0043a3db  893d080c4500              MOV dword ptr [DAT_00450c08],EDI  ; DAT_00450c08
0043a3e1  893d040c4500              MOV dword ptr [DAT_00450c04],EDI  ; DAT_00450c04
0043a3e7  893d280c4500              MOV dword ptr [DAT_00450c28],EDI  ; DAT_00450c28
0043a3ed  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a3f3  39b98423d804              CMP dword ptr [ECX + 0x4d82384],EDI
0043a3f9  7e1c                      JLE LAB_0043a417
0043a3fb  eb03                      JMP LAB_0043a400
LAB_0043a400:
0043a400  56                        PUSH ESI
0043a401  e8da1cfdff                CALL FUN_0040c0e0  ; FUN_0040c0e0
0043a406  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a40c  83c601                    ADD ESI,0x1
0043a40f  3bb18423d804              CMP ESI,dword ptr [ECX + 0x4d82384]
0043a415  7ce9                      JL LAB_0043a400
LAB_0043a417:
0043a417  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
0043a41c  83f863                    CMP EAX,0x63
0043a41f  740c                      JZ LAB_0043a42d
0043a421  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a427  50                        PUSH EAX
0043a428  e8031cfdff                CALL FUN_0040c030  ; FUN_0040c030
LAB_0043a42d:
0043a42d  8b74243c                  MOV ESI,dword ptr [ESP + local_a14]
0043a431  33c9                      XOR ECX,ECX
0043a433  b806000000                MOV EAX,0x6
0043a438  2bc3                      SUB EAX,EBX
0043a43a  894c2420                  MOV dword ptr [ESP + local_a30],ECX
0043a43e  896c2418                  MOV dword ptr [ESP + local_a38],EBP
0043a442  89442434                  MOV dword ptr [ESP + local_a1c],EAX
0043a446  eb08                      JMP LAB_0043a450
LAB_0043a450:
0043a450  8b8424640a0000            MOV EAX,dword ptr [ESP + Stack[0x14]]
0043a457  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
0043a45a  83f80a                    CMP EAX,0xa
0043a45d  0f8e41010000              JLE LAB_0043a5a4
0043a463  8b06                      MOV EAX,dword ptr [ESI]
0043a465  8b7e28                    MOV EDI,dword ptr [ESI + 0x28]
0043a468  8b9864030000              MOV EBX,dword ptr [EAX + 0x364]
0043a46e  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0043a474  8bcf                      MOV ECX,EDI
0043a476  e855bdfcff                CALL FUN_004061d0  ; FUN_004061d0
0043a47b  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
0043a481  89af68030000              MOV dword ptr [EDI + 0x368],EBP
0043a487  8b8d90000000              MOV ECX,dword ptr [EBP + 0x90]
0043a48d  dd5f58                    FSTP double ptr [EDI + 0x58]
0043a490  d9ee                      FLDZ
0043a492  898f1c030000              MOV dword ptr [EDI + 0x31c],ECX
0043a498  8b4c2420                  MOV ECX,dword ptr [ESP + local_a30]
0043a49c  dd5f60                    FSTP double ptr [EDI + 0x60]
0043a49f  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0043a4a5  dd5f68                    FSTP double ptr [EDI + 0x68]
0043a4a8  8b5628                    MOV EDX,dword ptr [ESI + 0x28]
0043a4ab  899a64030000              MOV dword ptr [EDX + 0x364],EBX
0043a4b1  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0043a4b4  899844030000              MOV dword ptr [EAX + 0x344],EBX
0043a4ba  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
0043a4be  c6440b0e01                MOV byte ptr [EBX + ECX*0x1 + 0xe],0x1
0043a4c3  8b5628                    MOV EDX,dword ptr [ESI + 0x28]
0043a4c6  c742084b000000            MOV dword ptr [EDX + 0x8],0x4b
0043a4cd  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0043a4d0  83b86403000001            CMP dword ptr [EAX + 0x364],0x1
0043a4d7  7509                      JNZ LAB_0043a4e2
0043a4d9  c7401064000000            MOV dword ptr [EAX + 0x10],0x64
0043a4e0  eb1d                      JMP LAB_0043a4ff
LAB_0043a4e2:
0043a4e2  8b4c2414                  MOV ECX,dword ptr [ESP + local_a3c]
0043a4e6  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043a4ec  69c990090000              IMUL ECX,ECX,0x990
0043a4f2  8b8c11b05dd404            MOV ECX,dword ptr [ECX + EDX*0x1 + 0x4d45db0]
0043a4f9  83e964                    SUB ECX,0x64
0043a4fc  894810                    MOV dword ptr [EAX + 0x10],ECX
LAB_0043a4ff:
0043a4ff  8b7c2414                  MOV EDI,dword ptr [ESP + local_a3c]
0043a503  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043a509  69ff90090000              IMUL EDI,EDI,0x990
0043a50f  8b8c3ab85dd404            MOV ECX,dword ptr [EDX + EDI*0x1 + 0x4d45db8]
0043a516  2b8c3ab45dd404            SUB ECX,dword ptr [EDX + EDI*0x1 + 0x4d45db4]
0043a51d  8d043a                    LEA EAX,[EDX + EDI*0x1]
0043a520  51                        PUSH ECX
0043a521  6825010000                PUSH 0x125
0043a526  e845ccfdff                CALL FUN_00417170  ; FUN_00417170
0043a52b  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043a531  03843ab45dd404            ADD EAX,dword ptr [EDX + EDI*0x1 + 0x4d45db4]
0043a538  8b4e28                    MOV ECX,dword ptr [ESI + 0x28]
0043a53b  894118                    MOV dword ptr [ECX + 0x18],EAX
0043a53e  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0043a541  83c408                    ADD ESP,0x8
0043a544  db4010                    FILD dword ptr [EAX + 0x10]
0043a547  dd5858                    FSTP double ptr [EAX + 0x58]
0043a54a  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0043a54d  db4018                    FILD dword ptr [EAX + 0x18]
0043a550  dd5868                    FSTP double ptr [EAX + 0x68]
0043a553  8b5628                    MOV EDX,dword ptr [ESI + 0x28]
0043a556  8b442438                  MOV EAX,dword ptr [ESP + local_a18]
0043a55a  c78208030000c8000000      MOV dword ptr [EDX + 0x308],0xc8
0043a564  833801                    CMP dword ptr [EAX],0x1
0043a567  750d                      JNZ LAB_0043a576
0043a569  8b4e28                    MOV ECX,dword ptr [ESI + 0x28]
0043a56c  c78108030000f4010000      MOV dword ptr [ECX + 0x308],0x1f4
LAB_0043a576:
0043a576  8b442434                  MOV EAX,dword ptr [ESP + local_a1c]
0043a57a  8b542418                  MOV EDX,dword ptr [ESP + local_a38]
0043a57e  8b4e28                    MOV ECX,dword ptr [ESI + 0x28]
0043a581  03d0                      ADD EDX,EAX
0043a583  899154030000              MOV dword ptr [ECX + 0x354],EDX
0043a589  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0043a58c  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043a592  8b0c9554d74400            MOV ECX,dword ptr [EDX*0x4 + DAT_0044d754]  ; DAT_0044d754
0043a599  898840030000              MOV dword ptr [EAX + 0x340],ECX
0043a59f  e946010000                JMP LAB_0043a6ea
LAB_0043a5a4:
0043a5a4  3bc7                      CMP EAX,EDI
0043a5a6  0f8e44010000              JLE LAB_0043a6f0
0043a5ac  8b3e                      MOV EDI,dword ptr [ESI]
0043a5ae  8b9f64030000              MOV EBX,dword ptr [EDI + 0x364]
0043a5b4  8baf68030000              MOV EBP,dword ptr [EDI + 0x368]
0043a5ba  8bcf                      MOV ECX,EDI
0043a5bc  e80fbcfcff                CALL FUN_004061d0  ; FUN_004061d0
0043a5c1  dd05c8994400              FLD double ptr [DAT_004499c8]  ; DAT_004499c8
0043a5c7  89af68030000              MOV dword ptr [EDI + 0x368],EBP
0043a5cd  8b9590000000              MOV EDX,dword ptr [EBP + 0x90]
0043a5d3  dd5f58                    FSTP double ptr [EDI + 0x58]
0043a5d6  dd05c0994400              FLD double ptr [DAT_004499c0]  ; DAT_004499c0
0043a5dc  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
0043a5e2  8b542418                  MOV EDX,dword ptr [ESP + local_a38]
0043a5e6  dd5f60                    FSTP double ptr [EDI + 0x60]
0043a5e9  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0043a5ef  dd5f68                    FSTP double ptr [EDI + 0x68]
0043a5f2  8b06                      MOV EAX,dword ptr [ESI]
0043a5f4  899864030000              MOV dword ptr [EAX + 0x364],EBX
0043a5fa  8b0e                      MOV ECX,dword ptr [ESI]
0043a5fc  899944030000              MOV dword ptr [ECX + 0x344],EBX
0043a602  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
0043a606  c60201                    MOV byte ptr [EDX],0x1
0043a609  8b06                      MOV EAX,dword ptr [ESI]
0043a60b  c740084b000000            MOV dword ptr [EAX + 0x8],0x4b
0043a612  8b06                      MOV EAX,dword ptr [ESI]
0043a614  83b86403000001            CMP dword ptr [EAX + 0x364],0x1
0043a61b  7509                      JNZ LAB_0043a626
0043a61d  c7401064000000            MOV dword ptr [EAX + 0x10],0x64
0043a624  eb1d                      JMP LAB_0043a643
LAB_0043a626:
0043a626  8b4c2414                  MOV ECX,dword ptr [ESP + local_a3c]
0043a62a  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043a630  69c990090000              IMUL ECX,ECX,0x990
0043a636  8b8c11b05dd404            MOV ECX,dword ptr [ECX + EDX*0x1 + 0x4d45db0]
0043a63d  83e964                    SUB ECX,0x64
0043a640  894810                    MOV dword ptr [EAX + 0x10],ECX
LAB_0043a643:
0043a643  8b7c2414                  MOV EDI,dword ptr [ESP + local_a3c]
0043a647  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043a64d  69ff90090000              IMUL EDI,EDI,0x990
0043a653  8b8c3ab85dd404            MOV ECX,dword ptr [EDX + EDI*0x1 + 0x4d45db8]
0043a65a  2b8c3ab45dd404            SUB ECX,dword ptr [EDX + EDI*0x1 + 0x4d45db4]
0043a661  8d043a                    LEA EAX,[EDX + EDI*0x1]
0043a664  51                        PUSH ECX
0043a665  6827010000                PUSH 0x127
0043a66a  e801cbfdff                CALL FUN_00417170  ; FUN_00417170
0043a66f  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0043a675  03843ab45dd404            ADD EAX,dword ptr [EDX + EDI*0x1 + 0x4d45db4]
0043a67c  8b0e                      MOV ECX,dword ptr [ESI]
0043a67e  894118                    MOV dword ptr [ECX + 0x18],EAX
0043a681  8b16                      MOV EDX,dword ptr [ESI]
0043a683  c7421400000000            MOV dword ptr [EDX + 0x14],0x0
0043a68a  8b06                      MOV EAX,dword ptr [ESI]
0043a68c  8b542440                  MOV EDX,dword ptr [ESP + local_a18]
0043a690  db4010                    FILD dword ptr [EAX + 0x10]
0043a693  83c408                    ADD ESP,0x8
0043a696  dd5858                    FSTP double ptr [EAX + 0x58]
0043a699  8b06                      MOV EAX,dword ptr [ESI]
0043a69b  db4018                    FILD dword ptr [EAX + 0x18]
0043a69e  dd5868                    FSTP double ptr [EAX + 0x68]
0043a6a1  8b06                      MOV EAX,dword ptr [ESI]
0043a6a3  d9ee                      FLDZ
0043a6a5  dd5860                    FSTP double ptr [EAX + 0x60]
0043a6a8  8b0e                      MOV ECX,dword ptr [ESI]
0043a6aa  c78108030000c8000000      MOV dword ptr [ECX + 0x308],0xc8
0043a6b4  833a01                    CMP dword ptr [EDX],0x1
0043a6b7  750c                      JNZ LAB_0043a6c5
0043a6b9  8b06                      MOV EAX,dword ptr [ESI]
0043a6bb  c78008030000f4010000      MOV dword ptr [EAX + 0x308],0x1f4
LAB_0043a6c5:
0043a6c5  8b0e                      MOV ECX,dword ptr [ESI]
0043a6c7  8b542420                  MOV EDX,dword ptr [ESP + local_a30]
0043a6cb  8b5c2428                  MOV EBX,dword ptr [ESP + local_a28]
0043a6cf  899154030000              MOV dword ptr [ECX + 0x354],EDX
0043a6d5  8b06                      MOV EAX,dword ptr [ESI]
0043a6d7  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
0043a6dd  8b148d54d74400            MOV EDX,dword ptr [ECX*0x4 + DAT_0044d754]  ; DAT_0044d754
0043a6e4  899040030000              MOV dword ptr [EAX + 0x340],EDX
LAB_0043a6ea:
0043a6ea  8b6c242c                  MOV EBP,dword ptr [ESP + local_a24]
0043a6ee  33ff                      XOR EDI,EDI
LAB_0043a6f0:
0043a6f0  8b4c2420                  MOV ECX,dword ptr [ESP + local_a30]
0043a6f4  8344241801                ADD dword ptr [ESP + local_a38],0x1
0043a6f9  83c101                    ADD ECX,0x1
0043a6fc  83c604                    ADD ESI,0x4
0043a6ff  83f908                    CMP ECX,0x8
0043a702  894c2420                  MOV dword ptr [ESP + local_a30],ECX
0043a706  0f8c44fdffff              JL LAB_0043a450
0043a70c  33c0                      XOR EAX,EAX
0043a70e  c70534d0440001000000      MOV dword ptr [DAT_0044d034],0x1  ; DAT_0044d034
0043a718  a3bc0b4500                MOV [DAT_00450bbc],EAX  ; DAT_00450bbc
0043a71d  a3dc0b4500                MOV [DAT_00450bdc],EAX  ; DAT_00450bdc
0043a722  e8897efcff                CALL FUN_004025b0  ; FUN_004025b0
0043a727  be14000000                MOV ESI,0x14
0043a72c  8dbbe4010000              LEA EDI,[EBX + 0x1e4]
LAB_0043a732:
0043a732  803c2e00                  CMP byte ptr [ESI + EBP*0x1],0x0
0043a736  7507                      JNZ LAB_0043a73f
0043a738  8b0f                      MOV ECX,dword ptr [EDI]
0043a73a  e891bafcff                CALL FUN_004061d0  ; FUN_004061d0
LAB_0043a73f:
0043a73f  83c601                    ADD ESI,0x1
0043a742  83c704                    ADD EDI,0x4
0043a745  81fe90010000              CMP ESI,0x190
0043a74b  7ce5                      JL LAB_0043a732
0043a74d  8bcb                      MOV ECX,EBX
0043a74f  e81c75ffff                CALL FUN_00431c70  ; FUN_00431c70
0043a754  8b44243c                  MOV EAX,dword ptr [ESP + local_a14]
0043a758  8b4c2438                  MOV ECX,dword ptr [ESP + local_a18]
0043a75c  8b11                      MOV EDX,dword ptr [ECX]
0043a75e  50                        PUSH EAX
0043a75f  55                        PUSH EBP
0043a760  52                        PUSH EDX
0043a761  e85a2b0000                CALL FUN_0043d2c0  ; FUN_0043d2c0
0043a766  83c40c                    ADD ESP,0xc
0043a769  e908f7ffff                JMP LAB_00439e76
LAB_0043a76e:
0043a76e  3bc5                      CMP EAX,EBP
0043a770  7512                      JNZ LAB_0043a784
0043a772  8b442434                  MOV EAX,dword ptr [ESP + local_a1c]
0043a776  8b4c241c                  MOV ECX,dword ptr [ESP + local_a34]
0043a77a  8938                      MOV dword ptr [EAX],EDI
0043a77c  c70103000000              MOV dword ptr [ECX],0x3
0043a782  eb6c                      JMP LAB_0043a7f0
LAB_0043a784:
0043a784  83f802                    CMP EAX,0x2
0043a787  750f                      JNZ LAB_0043a798
0043a789  8b54241c                  MOV EDX,dword ptr [ESP + local_a34]
0043a78d  c702c9000000              MOV dword ptr [EDX],0xc9
0043a793  e9e0f6ffff                JMP LAB_00439e78
LAB_0043a798:
0043a798  83f803                    CMP EAX,0x3
0043a79b  7568                      JNZ LAB_0043a805
0043a79d  57                        PUSH EDI
0043a79e  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043a7a3  e88872fcff                CALL FUN_00401a30  ; FUN_00401a30
0043a7a8  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
0043a7ad  83f864                    CMP EAX,0x64
0043a7b0  893d28d04400              MOV dword ptr [DAT_0044d028],EDI  ; DAT_0044d028
0043a7b6  750f                      JNZ LAB_0043a7c7
0043a7b8  c70524d0440063000000      MOV dword ptr [DAT_0044d024],0x63  ; DAT_0044d024
0043a7c2  e9b1f6ffff                JMP LAB_00439e78
LAB_0043a7c7:
0043a7c7  83f863                    CMP EAX,0x63
0043a7ca  750b                      JNZ LAB_0043a7d7
0043a7cc  893d24d04400              MOV dword ptr [DAT_0044d024],EDI  ; DAT_0044d024
0043a7d2  e9a1f6ffff                JMP LAB_00439e78
LAB_0043a7d7:
0043a7d7  03c5                      ADD EAX,EBP
0043a7d9  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0043a7de  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0043a7e4  3b818423d804              CMP EAX,dword ptr [ECX + 0x4d82384]
0043a7ea  0f8588f6ffff              JNZ LAB_00439e78
LAB_0043a7f0:
0043a7f0  c70524d0440064000000      MOV dword ptr [DAT_0044d024],0x64  ; DAT_0044d024
0043a7fa  892d28d04400              MOV dword ptr [DAT_0044d028],EBP  ; DAT_0044d028
0043a800  e973f6ffff                JMP LAB_00439e78
LAB_0043a805:
0043a805  83f804                    CMP EAX,0x4
0043a808  7522                      JNZ LAB_0043a82c
0043a80a  292d300c4500              SUB dword ptr [DAT_00450c30],EBP  ; DAT_00450c30
0043a810  790a                      JNS LAB_0043a81c
0043a812  c705300c450002000000      MOV dword ptr [DAT_00450c30],0x2  ; DAT_00450c30
LAB_0043a81c:
0043a81c  57                        PUSH EDI
0043a81d  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0043a822  e80972fcff                CALL FUN_00401a30  ; FUN_00401a30
0043a827  e94cf6ffff                JMP LAB_00439e78
LAB_0043a82c:
0043a82c  83f805                    CMP EAX,0x5
0043a82f  0f8543f6ffff              JNZ LAB_00439e78
0043a835  8b54241c                  MOV EDX,dword ptr [ESP + local_a34]
0043a839  8bcb                      MOV ECX,EBX
0043a83b  c7020a000000              MOV dword ptr [EDX],0xa
0043a841  e82a74ffff                CALL FUN_00431c70  ; FUN_00431c70
0043a846  893d80754500              MOV dword ptr [DAT_00457580],EDI  ; DAT_00457580
0043a84c  e927f6ffff                JMP LAB_00439e78
