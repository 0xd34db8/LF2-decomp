; Function: input_ai_dispatch (FUN_00419a60)
; Entry: 0x00419a60
; Size: 977 bytes

FUN_00419a60:
00419a60  51                        PUSH ECX
00419a61  53                        PUSH EBX
00419a62  55                        PUSH EBP
00419a63  33db                      XOR EBX,EBX
00419a65  391d840b4500              CMP dword ptr [DAT_00450b84],EBX  ; DAT_00450b84
00419a6b  56                        PUSH ESI
00419a6c  8bd1                      MOV EDX,ECX
00419a6e  57                        PUSH EDI
00419a6f  89542410                  MOV dword ptr [ESP + local_4],EDX
00419a73  0f854c030000              JNZ LAB_00419dc5
00419a79  8b4c2420                  MOV ECX,dword ptr [ESP + Stack[0xc]]
00419a7d  bd4c0b4500                MOV EBP,DAT_00450b4c  ; DAT_00450b4c
00419a82  bf40d04400                MOV EDI,DAT_0044d040  ; DAT_0044d040
00419a87  896c2420                  MOV dword ptr [ESP + Stack[0xc]],EBP  ; DAT_00450b4c
00419a8b  8d8294010000              LEA EAX,[EDX + 0x194]
00419a91  2bf9                      SUB EDI,ECX
LAB_00419a93:
00419a93  395d00                    CMP dword ptr [EBP],EBX  ; DAT_00450b4c, DAT_00450b50
00419a96  0f8e0c030000              JLE LAB_00419da8
00419a9c  395c2418                  CMP dword ptr [ESP + Stack[0x4]],EBX
00419aa0  8b30                      MOV ESI,dword ptr [EAX]
00419aa2  0fb696cd000000            MOVZX EDX,byte ptr [ESI + 0xcd]
00419aa9  8896c6000000              MOV byte ptr [ESI + 0xc6],DL
00419aaf  8b30                      MOV ESI,dword ptr [EAX]
00419ab1  0fb696ce000000            MOVZX EDX,byte ptr [ESI + 0xce]
00419ab8  8896c7000000              MOV byte ptr [ESI + 0xc7],DL
00419abe  8b30                      MOV ESI,dword ptr [EAX]
00419ac0  0fb696cf000000            MOVZX EDX,byte ptr [ESI + 0xcf]
00419ac7  8896c8000000              MOV byte ptr [ESI + 0xc8],DL
00419acd  8b30                      MOV ESI,dword ptr [EAX]
00419acf  0fb696d0000000            MOVZX EDX,byte ptr [ESI + 0xd0]
00419ad6  8896c9000000              MOV byte ptr [ESI + 0xc9],DL
00419adc  8b30                      MOV ESI,dword ptr [EAX]
00419ade  0fb696d1000000            MOVZX EDX,byte ptr [ESI + 0xd1]
00419ae5  8896ca000000              MOV byte ptr [ESI + 0xca],DL
00419aeb  8b30                      MOV ESI,dword ptr [EAX]
00419aed  0fb696d2000000            MOVZX EDX,byte ptr [ESI + 0xd2]
00419af4  8896cb000000              MOV byte ptr [ESI + 0xcb],DL
00419afa  8b30                      MOV ESI,dword ptr [EAX]
00419afc  0fb696d3000000            MOVZX EDX,byte ptr [ESI + 0xd3]
00419b03  8896cc000000              MOV byte ptr [ESI + 0xcc],DL
00419b09  0f8599020000              JNZ LAB_00419da8
00419b0f  8b10                      MOV EDX,dword ptr [EAX]
00419b11  889ad3000000              MOV byte ptr [EDX + 0xd3],BL
00419b17  8b10                      MOV EDX,dword ptr [EAX]
00419b19  889ad2000000              MOV byte ptr [EDX + 0xd2],BL
00419b1f  8b10                      MOV EDX,dword ptr [EAX]
00419b21  889ad1000000              MOV byte ptr [EDX + 0xd1],BL
00419b27  8b10                      MOV EDX,dword ptr [EAX]
00419b29  889ad0000000              MOV byte ptr [EDX + 0xd0],BL
00419b2f  8b10                      MOV EDX,dword ptr [EAX]
00419b31  889acf000000              MOV byte ptr [EDX + 0xcf],BL
00419b37  8b10                      MOV EDX,dword ptr [EAX]
00419b39  889ace000000              MOV byte ptr [EDX + 0xce],BL
00419b3f  8b10                      MOV EDX,dword ptr [EAX]
00419b41  889acd000000              MOV byte ptr [EDX + 0xcd],BL
00419b47  8b5500                    MOV EDX,dword ptr [EBP]  ; DAT_00450b4c
00419b4a  8d72ff                    LEA ESI,[EDX + -0x1]
00419b4d  83fe03                    CMP ESI,0x3
00419b50  0f87e8010000              JA LAB_00419d3e
00419b56  8d3492                    LEA ESI,[EDX + EDX*0x4]
00419b59  c1e604                    SHL ESI,0x4
00419b5c  8b9620fb4400              MOV EDX,dword ptr [ESI + DAT_0044fb20]  ; DAT_0044fb20
00419b62  3bd3                      CMP EDX,EBX
00419b64  8db620fb4400              LEA ESI,[ESI + DAT_0044fb20]  ; DAT_0044fb20
00419b6a  0f85ed000000              JNZ LAB_00419c5d
00419b70  8b5604                    MOV EDX,dword ptr [ESI + 0x4]  ; DAT_0044fb24
00419b73  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419b7a  7514                      JNZ LAB_00419b90
00419b7c  8b10                      MOV EDX,dword ptr [EAX]
00419b7e  c682cd00000001            MOV byte ptr [EDX + 0xcd],0x1
00419b85  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419b8b  7403                      JZ LAB_00419b90
00419b8d  800980                    OR byte ptr [ECX],0x80
LAB_00419b90:
00419b90  8b5608                    MOV EDX,dword ptr [ESI + 0x8]  ; DAT_0044fb28
00419b93  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419b9a  7514                      JNZ LAB_00419bb0
00419b9c  8b10                      MOV EDX,dword ptr [EAX]
00419b9e  c682ce00000001            MOV byte ptr [EDX + 0xce],0x1
00419ba5  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419bab  7403                      JZ LAB_00419bb0
00419bad  800940                    OR byte ptr [ECX],0x40
LAB_00419bb0:
00419bb0  8b560c                    MOV EDX,dword ptr [ESI + 0xc]  ; DAT_0044fb2c
00419bb3  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419bba  7514                      JNZ LAB_00419bd0
00419bbc  8b10                      MOV EDX,dword ptr [EAX]
00419bbe  c682cf00000001            MOV byte ptr [EDX + 0xcf],0x1
00419bc5  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419bcb  7403                      JZ LAB_00419bd0
00419bcd  800920                    OR byte ptr [ECX],0x20
LAB_00419bd0:
00419bd0  8b5610                    MOV EDX,dword ptr [ESI + 0x10]  ; DAT_0044fb30
00419bd3  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419bda  7514                      JNZ LAB_00419bf0
00419bdc  8b10                      MOV EDX,dword ptr [EAX]
00419bde  c682d000000001            MOV byte ptr [EDX + 0xd0],0x1
00419be5  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419beb  7403                      JZ LAB_00419bf0
00419bed  800910                    OR byte ptr [ECX],0x10
LAB_00419bf0:
00419bf0  8b5614                    MOV EDX,dword ptr [ESI + 0x14]  ; DAT_0044fb34
00419bf3  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419bfa  7514                      JNZ LAB_00419c10
00419bfc  8b10                      MOV EDX,dword ptr [EAX]
00419bfe  c682d100000001            MOV byte ptr [EDX + 0xd1],0x1
00419c05  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419c0b  7403                      JZ LAB_00419c10
00419c0d  800908                    OR byte ptr [ECX],0x8
LAB_00419c10:
00419c10  8b5618                    MOV EDX,dword ptr [ESI + 0x18]  ; DAT_0044fb38
00419c13  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419c1a  7514                      JNZ LAB_00419c30
00419c1c  8b10                      MOV EDX,dword ptr [EAX]
00419c1e  c682d200000001            MOV byte ptr [EDX + 0xd2],0x1
00419c25  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419c2b  7403                      JZ LAB_00419c30
00419c2d  800904                    OR byte ptr [ECX],0x4
LAB_00419c30:
00419c30  8b561c                    MOV EDX,dword ptr [ESI + 0x1c]  ; DAT_0044fb3c
00419c33  80ba7853450064            CMP byte ptr [EDX + DAT_00455378],0x64  ; DAT_00455378
00419c3a  0f85fe000000              JNZ LAB_00419d3e
00419c40  8b10                      MOV EDX,dword ptr [EAX]
00419c42  c682d300000001            MOV byte ptr [EDX + 0xd3],0x1
00419c49  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419c4f  0f84e9000000              JZ LAB_00419d3e
00419c55  800902                    OR byte ptr [ECX],0x2
00419c58  e9e1000000                JMP LAB_00419d3e
LAB_00419c5d:
00419c5d  0f8edb000000              JLE LAB_00419d3e
00419c63  8d5452fd                  LEA EDX,[EDX + EDX*0x2 + -0x3]
00419c67  c1e204                    SHL EDX,0x4
00419c6a  389af03f4500              CMP byte ptr [EDX + DAT_00453ff0],BL  ; DAT_00453ff0
00419c70  7414                      JZ LAB_00419c86
00419c72  8b28                      MOV EBP,dword ptr [EAX]
00419c74  c685cd00000001            MOV byte ptr [EBP + 0xcd],0x1
00419c7b  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419c81  7403                      JZ LAB_00419c86
00419c83  800980                    OR byte ptr [ECX],0x80
LAB_00419c86:
00419c86  389af13f4500              CMP byte ptr [EDX + DAT_00453ff1],BL  ; DAT_00453ff1
00419c8c  7414                      JZ LAB_00419ca2
00419c8e  8b28                      MOV EBP,dword ptr [EAX]
00419c90  c685ce00000001            MOV byte ptr [EBP + 0xce],0x1
00419c97  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419c9d  7403                      JZ LAB_00419ca2
00419c9f  800940                    OR byte ptr [ECX],0x40
LAB_00419ca2:
00419ca2  389af33f4500              CMP byte ptr [EDX + DAT_00453ff3],BL  ; DAT_00453ff3
00419ca8  7414                      JZ LAB_00419cbe
00419caa  8b28                      MOV EBP,dword ptr [EAX]
00419cac  c685cf00000001            MOV byte ptr [EBP + 0xcf],0x1
00419cb3  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419cb9  7403                      JZ LAB_00419cbe
00419cbb  800920                    OR byte ptr [ECX],0x20
LAB_00419cbe:
00419cbe  389af23f4500              CMP byte ptr [EDX + DAT_00453ff2],BL  ; DAT_00453ff2
00419cc4  7414                      JZ LAB_00419cda
00419cc6  8b28                      MOV EBP,dword ptr [EAX]
00419cc8  c685d000000001            MOV byte ptr [EBP + 0xd0],0x1
00419ccf  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419cd5  7403                      JZ LAB_00419cda
00419cd7  800910                    OR byte ptr [ECX],0x10
LAB_00419cda:
00419cda  8b6e20                    MOV EBP,dword ptr [ESI + 0x20]  ; DAT_0044fb40
00419cdd  389c2af43f4500            CMP byte ptr [EDX + EBP*0x1 + DAT_00453ff4],BL  ; DAT_00453ff4
00419ce4  7414                      JZ LAB_00419cfa
00419ce6  8b28                      MOV EBP,dword ptr [EAX]
00419ce8  c685d100000001            MOV byte ptr [EBP + 0xd1],0x1
00419cef  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419cf5  7403                      JZ LAB_00419cfa
00419cf7  800908                    OR byte ptr [ECX],0x8
LAB_00419cfa:
00419cfa  8b6e24                    MOV EBP,dword ptr [ESI + 0x24]  ; DAT_0044fb44
00419cfd  389c2af43f4500            CMP byte ptr [EDX + EBP*0x1 + DAT_00453ff4],BL  ; DAT_00453ff4
00419d04  7414                      JZ LAB_00419d1a
00419d06  8b28                      MOV EBP,dword ptr [EAX]
00419d08  c685d200000001            MOV byte ptr [EBP + 0xd2],0x1
00419d0f  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419d15  7403                      JZ LAB_00419d1a
00419d17  800904                    OR byte ptr [ECX],0x4
LAB_00419d1a:
00419d1a  8b7628                    MOV ESI,dword ptr [ESI + 0x28]  ; DAT_0044fb48
00419d1d  389c16f43f4500            CMP byte ptr [ESI + EDX*0x1 + DAT_00453ff4],BL  ; DAT_00453ff4
00419d24  7414                      JZ LAB_00419d3a
00419d26  8b10                      MOV EDX,dword ptr [EAX]
00419d28  c682d300000001            MOV byte ptr [EDX + 0xd3],0x1
00419d2f  391d800b4500              CMP dword ptr [DAT_00450b80],EBX  ; DAT_00450b80
00419d35  7403                      JZ LAB_00419d3a
00419d37  800902                    OR byte ptr [ECX],0x2
LAB_00419d3a:
00419d3a  8b6c2420                  MOV EBP,dword ptr [ESP + Stack[0xc]]
LAB_00419d3e:
00419d3e  381daff14400              CMP byte ptr [DAT_0044f1af],BL  ; DAT_0044f1af
00419d44  7e62                      JLE LAB_00419da8
00419d46  8b10                      MOV EDX,dword ptr [EAX]
00419d48  389acd000000              CMP byte ptr [EDX + 0xcd],BL
00419d4e  7404                      JZ LAB_00419d54
00419d50  800c3980                  OR byte ptr [ECX + EDI*0x1],0x80
LAB_00419d54:
00419d54  8b10                      MOV EDX,dword ptr [EAX]
00419d56  389ace000000              CMP byte ptr [EDX + 0xce],BL
00419d5c  7404                      JZ LAB_00419d62
00419d5e  800c3940                  OR byte ptr [ECX + EDI*0x1],0x40
LAB_00419d62:
00419d62  8b10                      MOV EDX,dword ptr [EAX]
00419d64  389acf000000              CMP byte ptr [EDX + 0xcf],BL
00419d6a  7404                      JZ LAB_00419d70
00419d6c  800c3920                  OR byte ptr [ECX + EDI*0x1],0x20
LAB_00419d70:
00419d70  8b10                      MOV EDX,dword ptr [EAX]
00419d72  389ad0000000              CMP byte ptr [EDX + 0xd0],BL
00419d78  7404                      JZ LAB_00419d7e
00419d7a  800c3910                  OR byte ptr [ECX + EDI*0x1],0x10
LAB_00419d7e:
00419d7e  8b10                      MOV EDX,dword ptr [EAX]
00419d80  389ad1000000              CMP byte ptr [EDX + 0xd1],BL
00419d86  7404                      JZ LAB_00419d8c
00419d88  800c3908                  OR byte ptr [ECX + EDI*0x1],0x8
LAB_00419d8c:
00419d8c  8b10                      MOV EDX,dword ptr [EAX]
00419d8e  389ad2000000              CMP byte ptr [EDX + 0xd2],BL
00419d94  7404                      JZ LAB_00419d9a
00419d96  800c3904                  OR byte ptr [ECX + EDI*0x1],0x4
LAB_00419d9a:
00419d9a  8b10                      MOV EDX,dword ptr [EAX]
00419d9c  389ad3000000              CMP byte ptr [EDX + 0xd3],BL
00419da2  7404                      JZ LAB_00419da8
00419da4  800c3902                  OR byte ptr [ECX + EDI*0x1],0x2
LAB_00419da8:
00419da8  83c504                    ADD EBP,0x4
00419dab  83c004                    ADD EAX,0x4
00419dae  83c101                    ADD ECX,0x1
00419db1  81fd6c0b4500              CMP EBP,DAT_00450b6c  ; DAT_00450b6c
00419db7  896c2420                  MOV dword ptr [ESP + Stack[0xc]],EBP  ; DAT_00450b50, DAT_00450b54
00419dbb  0f8cd2fcffff              JL LAB_00419a93
00419dc1  8b542410                  MOV EDX,dword ptr [ESP + local_4]
LAB_00419dc5:
00419dc5  8b6c241c                  MOV EBP,dword ptr [ESP + Stack[0x8]]
00419dc9  be0a000000                MOV ESI,0xa
00419dce  8dbabc010000              LEA EDI,[EDX + 0x1bc]
00419dd4  eb04                      JMP LAB_00419dda
LAB_00419dd6:
00419dd6  8b542410                  MOV EDX,dword ptr [ESP + local_4]
LAB_00419dda:
00419dda  385c3204                  CMP byte ptr [EDX + ESI*0x1 + 0x4],BL
00419dde  743b                      JZ LAB_00419e1b
00419de0  8b07                      MOV EAX,dword ptr [EDI]
00419de2  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00419de8  3999f8060000              CMP dword ptr [ECX + 0x6f8],EBX
00419dee  750b                      JNZ LAB_00419dfb
00419df0  55                        PUSH EBP
00419df1  56                        PUSH ESI
00419df2  8bca                      MOV ECX,EDX
00419df4  e8b7f6feff                CALL FUN_004094b0  ; FUN_004094b0
00419df9  eb20                      JMP LAB_00419e1b
LAB_00419dfb:
00419dfb  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
00419dfe  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00419e04  69c978010000              IMUL ECX,ECX,0x178
00419e0a  399c01d4070000            CMP dword ptr [ECX + EAX*0x1 + 0x7d4],EBX
00419e11  7e08                      JLE LAB_00419e1b
00419e13  56                        PUSH ESI
00419e14  8bca                      MOV ECX,EDX
00419e16  e885cdfeff                CALL FUN_00406ba0  ; FUN_00406ba0
LAB_00419e1b:
00419e1b  83c601                    ADD ESI,0x1
00419e1e  83c704                    ADD EDI,0x4
00419e21  81fe90010000              CMP ESI,0x190
00419e27  7cad                      JL LAB_00419dd6
00419e29  5f                        POP EDI
00419e2a  5e                        POP ESI
00419e2b  5d                        POP EBP
00419e2c  5b                        POP EBX
00419e2d  59                        POP ECX
00419e2e  c20c00                    RET 0xc
