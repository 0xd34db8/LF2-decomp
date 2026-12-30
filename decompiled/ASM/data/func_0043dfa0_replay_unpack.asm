; Function: replay_unpack (FUN_0043dfa0)
; Entry: 0x0043dfa0
; Size: 1638 bytes

FUN_0043dfa0:
0043dfa0  a0300c4500                MOV AL,[DAT_00450c30]  ; DAT_00450c30
0043dfa5  8b1528844500              MOV EDX,dword ptr [DAT_00458428]  ; DAT_00458428
0043dfab  83ec08                    SUB ESP,0x8
0043dfae  a27c874500                MOV [DAT_0045877c],AL  ; DAT_0045877c
0043dfb3  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043dfb8  53                        PUSH EBX
0043dfb9  55                        PUSH EBP
0043dfba  57                        PUSH EDI
0043dfbb  33ff                      XOR EDI,EDI
0043dfbd  893d8c0b4500              MOV dword ptr [DAT_00450b8c],EDI  ; DAT_00450b8c
0043dfc3  bb01000000                MOV EBX,0x1
0043dfc8  891d840b4500              MOV dword ptr [DAT_00450b84],EBX  ; DAT_00450b84
0043dfce  891d880b4500              MOV dword ptr [DAT_00450b88],EBX  ; DAT_00450b88
0043dfd4  8b08                      MOV ECX,dword ptr [EAX]
0043dfd6  890d300c4500              MOV dword ptr [DAT_00450c30],ECX  ; DAT_00450c30
0043dfdc  8990b80b6300              MOV dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]],EDX  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]
0043dfe2  8b0d2c844500              MOV ECX,dword ptr [DAT_0045842c]  ; DAT_0045842c
0043dfe8  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043dfed  8988bc0b6300              MOV dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]],ECX  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]
0043dff3  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043dff8  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0043dffb  891528844500              MOV dword ptr [DAT_00458428],EDX  ; DAT_00458428
0043e001  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0043e004  890d2c844500              MOV dword ptr [DAT_0045842c],ECX  ; DAT_0045842c
0043e00a  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0043e00d  8b4c2418                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0043e011  8915940b4500              MOV dword ptr [DAT_00450b94],EDX  ; DAT_00450b94
0043e017  8b8048010000              MOV EAX,dword ptr [EAX + 0x148]
0043e01d  8901                      MOV dword ptr [ECX],EAX
0043e01f  8b2dac884500              MOV EBP,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e025  81c54c010000              ADD EBP,0x14c
0043e02b  56                        PUSH ESI
0043e02c  8d642400                  LEA ESP,[ESP]
LAB_0043e030:
0043e030  8d97c0fc4400              LEA EDX,[EDI + DAT_0044fcc0]  ; DAT_0044fcc0
0043e036  8bcf                      MOV ECX,EDI
0043e038  2bca                      SUB ECX,EDX
0043e03a  8bc2                      MOV EAX,EDX
0043e03c  8db150884500              LEA ESI,[ECX + DAT_00458850]  ; DAT_00458850
LAB_0043e042:
0043e042  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
0043e044  880c06                    MOV byte ptr [ESI + EAX*0x1],CL  ; DAT_00458850, DAT_0045885b, DAT_0045885c
0043e047  03c3                      ADD EAX,EBX
0043e049  84c9                      TEST CL,CL
0043e04b  75f5                      JNZ LAB_0043e042
0043e04d  8bc5                      MOV EAX,EBP
0043e04f  2bd5                      SUB EDX,EBP
LAB_0043e051:
0043e051  8a08                      MOV CL,byte ptr [EAX]
0043e053  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0043e056  03c3                      ADD EAX,EBX
0043e058  84c9                      TEST CL,CL
0043e05a  75f5                      JNZ LAB_0043e051
0043e05c  83c70b                    ADD EDI,0xb
0043e05f  83c50b                    ADD EBP,0xb
0043e062  83ff58                    CMP EDI,0x58
0043e065  7cc9                      JL LAB_0043e030
0043e067  33c0                      XOR EAX,EAX
0043e069  8da42400000000            LEA ESP,[ESP]
LAB_0043e070:
0043e070  8a8818fd4400              MOV CL,byte ptr [EAX + DAT_0044fd18]  ; DAT_0044fd18, DAT_0044fd19
0043e076  8888e8874500              MOV byte ptr [EAX + DAT_004587e8],CL  ; DAT_004587e8, DAT_004587e9
0043e07c  03c3                      ADD EAX,EBX
0043e07e  84c9                      TEST CL,CL
0043e080  75ee                      JNZ LAB_0043e070
0043e082  8b35ac884500              MOV ESI,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e088  8d86c00b6300              LEA EAX,[ESI + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58240]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58240]
0043e08e  ba18fd4400                MOV EDX,DAT_0044fd18  ; DAT_0044fd18
0043e093  2bd0                      SUB EDX,EAX
LAB_0043e095:
0043e095  8a08                      MOV CL,byte ptr [EAX]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58240], Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58241]
0043e097  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0043e09a  03c3                      ADD EAX,EBX
0043e09c  84c9                      TEST CL,CL
0043e09e  75f5                      JNZ LAB_0043e095
0043e0a0  33c0                      XOR EAX,EAX
LAB_0043e0a2:
0043e0a2  8a8800f94400              MOV CL,byte ptr [EAX + DAT_0044f900]  ; DAT_0044f900, DAT_0044f901
0043e0a8  888888854500              MOV byte ptr [EAX + DAT_00458588],CL  ; DAT_00458588, DAT_00458589
0043e0ae  03c3                      ADD EAX,EBX
0043e0b0  84c9                      TEST CL,CL
0043e0b2  75ee                      JNZ LAB_0043e0a2
0043e0b4  8d86240c6300              LEA EAX,[ESI + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58340]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58340]
0043e0ba  ba00f94400                MOV EDX,DAT_0044f900  ; DAT_0044f900
0043e0bf  2bd0                      SUB EDX,EAX
LAB_0043e0c1:
0043e0c1  8a08                      MOV CL,byte ptr [EAX]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58340], Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58341]
0043e0c3  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0043e0c6  03c3                      ADD EAX,EBX
0043e0c8  84c9                      TEST CL,CL
0043e0ca  75f5                      JNZ LAB_0043e0c1
0043e0cc  888e170e6300              MOV byte ptr [ESI + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58839]],CL  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58839]
0043e0d2  33c0                      XOR EAX,EAX
0043e0d4  eb0a                      JMP LAB_0043e0e0
LAB_0043e0e0:
0043e0e0  8a8890f84400              MOV CL,byte ptr [EAX + DAT_0044f890]  ; DAT_0044f890, DAT_0044f891
0043e0e6  888880874500              MOV byte ptr [EAX + DAT_00458780],CL  ; DAT_00458780, DAT_00458781
0043e0ec  03c3                      ADD EAX,EBX
0043e0ee  84c9                      TEST CL,CL
0043e0f0  75ee                      JNZ LAB_0043e0e0
0043e0f2  8b35ac884500              MOV ESI,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e0f8  8d86b40d6300              LEA EAX,[ESI + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58740]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58740]
0043e0fe  ba90f84400                MOV EDX,DAT_0044f890  ; DAT_0044f890
0043e103  2bd0                      SUB EDX,EAX
LAB_0043e105:
0043e105  8a08                      MOV CL,byte ptr [EAX]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58740], Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58741]
0043e107  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0043e10a  03c3                      ADD EAX,EBX
0043e10c  84c9                      TEST CL,CL
0043e10e  75f5                      JNZ LAB_0043e105
0043e110  8b96a4010000              MOV EDX,dword ptr [ESI + 0x1a4]
0043e116  8b5c2420                  MOV EBX,dword ptr [ESP + Stack[0x8]]
0043e11a  6890010000                PUSH 0x190
0043e11f  6a00                      PUSH 0x0
0043e121  53                        PUSH EBX
0043e122  891524d04400              MOV dword ptr [DAT_0044d024],EDX  ; DAT_0044d024
0043e128  e8736f0000                CALL memset  ; memset
0043e12d  8b742430                  MOV ESI,dword ptr [ESP + Stack[0xc]]
0043e131  8b6c2434                  MOV EBP,dword ptr [ESP + Stack[0x10]]
0043e135  b838020000                MOV EAX,0x238
0043e13a  2bc6                      SUB EAX,ESI
0043e13c  83c40c                    ADD ESP,0xc
0043e13f  89442414                  MOV dword ptr [ESP + local_4],EAX
0043e143  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043e148  c744241000000000          MOV dword ptr [ESP + local_8],0x0
0043e150  33c9                      XOR ECX,ECX
LAB_0043e152:
0043e152  8b542414                  MOV EDX,dword ptr [ESP + local_4]
0043e156  8d3c32                    LEA EDI,[EDX + ESI*0x1]
0043e159  390c07                    CMP dword ptr [EDI + EAX*0x1],ECX
0043e15c  0f8484010000              JZ LAB_0043e2e6
0043e162  8b958023d804              MOV EDX,dword ptr [EBP + 0x4d82380]
0043e168  33c9                      XOR ECX,ECX
0043e16a  85d2                      TEST EDX,EDX
0043e16c  7e64                      JLE LAB_0043e1d2
0043e16e  8b5c07b8                  MOV EBX,dword ptr [EDI + EAX*0x1 + -0x48]
LAB_0043e172:
0043e172  8b6c8d00                  MOV EBP,dword ptr [EBP + ECX*0x4]
0043e176  399df4060000              CMP dword ptr [EBP + 0x6f4],EBX
0043e17c  8b6c2428                  MOV EBP,dword ptr [ESP + Stack[0x10]]
0043e180  7409                      JZ LAB_0043e18b
0043e182  83c101                    ADD ECX,0x1
0043e185  3bca                      CMP ECX,EDX
0043e187  7ce9                      JL LAB_0043e172
0043e189  eb43                      JMP LAB_0043e1ce
LAB_0043e18b:
0043e18b  8b5c8d00                  MOV EBX,dword ptr [EBP + ECX*0x4]
0043e18f  85db                      TEST EBX,EBX
0043e191  743b                      JZ LAB_0043e1ce
0043e193  8b2e                      MOV EBP,dword ptr [ESI]
0043e195  8bcd                      MOV ECX,EBP
0043e197  e83480fcff                CALL FUN_004061d0  ; FUN_004061d0
0043e19c  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
0043e1a2  899d68030000              MOV dword ptr [EBP + 0x368],EBX
0043e1a8  8b8390000000              MOV EAX,dword ptr [EBX + 0x90]
0043e1ae  dd5d58                    FSTP double ptr [EBP + 0x58]
0043e1b1  d9ee                      FLDZ
0043e1b3  89851c030000              MOV dword ptr [EBP + 0x31c],EAX
0043e1b9  dd5d60                    FSTP double ptr [EBP + 0x60]
0043e1bc  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0043e1c2  dd5d68                    FSTP double ptr [EBP + 0x68]
0043e1c5  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043e1ca  8b6c2428                  MOV EBP,dword ptr [ESP + Stack[0x10]]
LAB_0043e1ce:
0043e1ce  8b5c2420                  MOV EBX,dword ptr [ESP + Stack[0x8]]
LAB_0043e1d2:
0043e1d2  8b940770ffffff            MOV EDX,dword ptr [EDI + EAX*0x1 + 0xffffff70]
0043e1d9  8b0e                      MOV ECX,dword ptr [ESI]
0043e1db  899164030000              MOV dword ptr [ECX + 0x364],EDX
0043e1e1  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043e1e6  8a0c07                    MOV CL,byte ptr [EDI + EAX*0x1]
0043e1e9  8b542410                  MOV EDX,dword ptr [ESP + local_8]
0043e1ed  880c1a                    MOV byte ptr [EDX + EBX*0x1],CL
0043e1f0  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e1f6  8b540f48                  MOV EDX,dword ptr [EDI + ECX*0x1 + 0x48]
0043e1fa  8b06                      MOV EAX,dword ptr [ESI]
0043e1fc  895008                    MOV dword ptr [EAX + 0x8],EDX
0043e1ff  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e205  8b940f90000000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x90]
0043e20c  8b06                      MOV EAX,dword ptr [ESI]
0043e20e  895010                    MOV dword ptr [EAX + 0x10],EDX
0043e211  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e217  8b940fd8000000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0xd8]
0043e21e  8b06                      MOV EAX,dword ptr [ESI]
0043e220  895014                    MOV dword ptr [EAX + 0x14],EDX
0043e223  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e229  8b940f20010000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x120]
0043e230  8b06                      MOV EAX,dword ptr [ESI]
0043e232  895018                    MOV dword ptr [EAX + 0x18],EDX
0043e235  8b06                      MOV EAX,dword ptr [ESI]
0043e237  db4010                    FILD dword ptr [EAX + 0x10]
0043e23a  dd5858                    FSTP double ptr [EAX + 0x58]
0043e23d  8b06                      MOV EAX,dword ptr [ESI]
0043e23f  db4018                    FILD dword ptr [EAX + 0x18]
0043e242  dd5868                    FSTP double ptr [EAX + 0x68]
0043e245  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e24b  8b940f68010000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x168]
0043e252  8b06                      MOV EAX,dword ptr [ESI]
0043e254  899008030000              MOV dword ptr [EAX + 0x308],EDX
0043e25a  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e260  8b940fb0010000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x1b0]
0043e267  8b06                      MOV EAX,dword ptr [ESI]
0043e269  899054030000              MOV dword ptr [EAX + 0x354],EDX
0043e26f  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e275  8b940ff8010000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x1f8]
0043e27c  8b06                      MOV EAX,dword ptr [ESI]
0043e27e  899004030000              MOV dword ptr [EAX + 0x304],EDX
0043e284  8b06                      MOV EAX,dword ptr [ESI]
0043e286  8b8804030000              MOV ECX,dword ptr [EAX + 0x304]
0043e28c  898800030000              MOV dword ptr [EAX + 0x300],ECX
0043e292  8b06                      MOV EAX,dword ptr [ESI]
0043e294  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
0043e29a  8990fc020000              MOV dword ptr [EAX + 0x2fc],EDX
0043e2a0  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e2a6  8b940f40020000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x240]
0043e2ad  8b06                      MOV EAX,dword ptr [ESI]
0043e2af  89903c030000              MOV dword ptr [EAX + 0x33c],EDX
0043e2b5  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e2bb  8b940f88020000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x288]
0043e2c2  8b06                      MOV EAX,dword ptr [ESI]
0043e2c4  899044030000              MOV dword ptr [EAX + 0x344],EDX
0043e2ca  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043e2d0  8b06                      MOV EAX,dword ptr [ESI]
0043e2d2  8b940fd0020000            MOV EDX,dword ptr [EDI + ECX*0x1 + 0x2d0]
0043e2d9  899040030000              MOV dword ptr [EAX + 0x340],EDX
0043e2df  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0043e2e4  33c9                      XOR ECX,ECX
LAB_0043e2e6:
0043e2e6  8b542410                  MOV EDX,dword ptr [ESP + local_8]
0043e2ea  83c201                    ADD EDX,0x1
0043e2ed  83c604                    ADD ESI,0x4
0043e2f0  83fa12                    CMP EDX,0x12
0043e2f3  89542410                  MOV dword ptr [ESP + local_8],EDX
0043e2f7  0f8c55feffff              JL LAB_0043e152
0043e2fd  890d240c4500              MOV dword ptr [DAT_00450c24],ECX  ; DAT_00450c24
0043e303  890d200c4500              MOV dword ptr [DAT_00450c20],ECX  ; DAT_00450c20
0043e309  890d1c0c4500              MOV dword ptr [DAT_00450c1c],ECX  ; DAT_00450c1c
0043e30f  890d180c4500              MOV dword ptr [DAT_00450c18],ECX  ; DAT_00450c18
0043e315  890d140c4500              MOV dword ptr [DAT_00450c14],ECX  ; DAT_00450c14
0043e31b  890d100c4500              MOV dword ptr [DAT_00450c10],ECX  ; DAT_00450c10
0043e321  890d0c0c4500              MOV dword ptr [DAT_00450c0c],ECX  ; DAT_00450c0c
0043e327  890d080c4500              MOV dword ptr [DAT_00450c08],ECX  ; DAT_00450c08
0043e32d  890d040c4500              MOV dword ptr [DAT_00450c04],ECX  ; DAT_00450c04
0043e333  890d280c4500              MOV dword ptr [DAT_00450c28],ECX  ; DAT_00450c28
0043e339  33f6                      XOR ESI,ESI
0043e33b  398d8423d804              CMP dword ptr [EBP + 0x4d82384],ECX
0043e341  7e18                      JLE LAB_0043e35b
LAB_0043e343:
0043e343  56                        PUSH ESI
0043e344  8bcd                      MOV ECX,EBP
0043e346  e895ddfcff                CALL FUN_0040c0e0  ; FUN_0040c0e0
0043e34b  83c601                    ADD ESI,0x1
0043e34e  3bb58423d804              CMP ESI,dword ptr [EBP + 0x4d82384]
0043e354  7ced                      JL LAB_0043e343
0043e356  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
LAB_0043e35b:
0043e35b  8b0d24d04400              MOV ECX,dword ptr [DAT_0044d024]  ; DAT_0044d024
0043e361  83f963                    CMP ECX,0x63
0043e364  740d                      JZ LAB_0043e373
0043e366  51                        PUSH ECX
0043e367  8bcd                      MOV ECX,EBP
0043e369  e8c2dcfcff                CALL FUN_0040c030  ; FUN_0040c030
0043e36e  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
LAB_0043e373:
0043e373  8d8850050000              LEA ECX,[EAX + 0x550]
0043e379  bed0ee4400                MOV ESI,DAT_0044eed0  ; DAT_0044eed0
0043e37e  2bf1                      SUB ESI,ECX
LAB_0043e380:
0043e380  8a11                      MOV DL,byte ptr [ECX]
0043e382  88140e                    MOV byte ptr [ESI + ECX*0x1],DL
0043e385  83c101                    ADD ECX,0x1
0043e388  84d2                      TEST DL,DL
0043e38a  75f4                      JNZ LAB_0043e380
0043e38c  8d90a4070000              LEA EDX,[EAX + 0x7a4]
0043e392  33c9                      XOR ECX,ECX
LAB_0043e394:
0043e394  8b72a8                    MOV ESI,dword ptr [EDX + -0x58]
0043e397  89b1f8d54400              MOV dword ptr [ECX + DAT_0044d5f8],ESI  ; DAT_0044d5f8, DAT_0044d5fc
0043e39d  8b32                      MOV ESI,dword ptr [EDX]
0043e39f  89b150d64400              MOV dword ptr [ECX + DAT_0044d650],ESI  ; DAT_0044d650, DAT_0044d654
0043e3a5  8b7258                    MOV ESI,dword ptr [EDX + 0x58]
0043e3a8  89b1a8d64400              MOV dword ptr [ECX + DAT_0044d6a8],ESI  ; DAT_0044d6a8, DAT_0044d6ac
0043e3ae  8bb2b0000000              MOV ESI,dword ptr [EDX + 0xb0]
0043e3b4  89b100d74400              MOV dword ptr [ECX + DAT_0044d700],ESI  ; DAT_0044d700, DAT_0044d704
0043e3ba  83c104                    ADD ECX,0x4
0043e3bd  83c204                    ADD EDX,0x4
0043e3c0  83f958                    CMP ECX,0x58
0043e3c3  7ccf                      JL LAB_0043e394
0043e3c5  8b88c4080000              MOV ECX,dword ptr [EAX + 0x8c4]
0043e3cb  890dcc0b4500              MOV dword ptr [DAT_00450bcc],ECX  ; DAT_00450bcc
0043e3d1  33c9                      XOR ECX,ECX
0043e3d3  eb0b                      JMP LAB_0043e3e0
LAB_0043e3e0:
0043e3e0  8a9408c8080000            MOV DL,byte ptr [EAX + ECX*0x1 + 0x8c8]
0043e3e7  889190ff4400              MOV byte ptr [ECX + DAT_0044ff90],DL  ; DAT_0044ff90, DAT_0044ff91
0043e3ed  83c101                    ADD ECX,0x1
0043e3f0  81f9b90b0000              CMP ECX,0xbb9
0043e3f6  7ce8                      JL LAB_0043e3e0
0043e3f8  8b8888140000              MOV ECX,dword ptr [EAX + 0x1488]
0043e3fe  890d24d34400              MOV dword ptr [DAT_0044d324],ECX  ; DAT_0044d324
0043e404  8b908c140000              MOV EDX,dword ptr [EAX + 0x148c]
0043e40a  891528d34400              MOV dword ptr [DAT_0044d328],EDX  ; DAT_0044d328
0043e410  8b8890140000              MOV ECX,dword ptr [EAX + 0x1490]
0043e416  890d2cd34400              MOV dword ptr [DAT_0044d32c],ECX  ; DAT_0044d32c
0043e41c  8b9094140000              MOV EDX,dword ptr [EAX + 0x1494]
0043e422  8b74241c                  MOV ESI,dword ptr [ESP + Stack[0x4]]
0043e426  891530d34400              MOV dword ptr [DAT_0044d330],EDX  ; DAT_0044d330
0043e42c  8b8898140000              MOV ECX,dword ptr [EAX + 0x1498]
0043e432  890d34d34400              MOV dword ptr [DAT_0044d334],ECX  ; DAT_0044d334
0043e438  8b909c140000              MOV EDX,dword ptr [EAX + 0x149c]
0043e43e  891538d34400              MOV dword ptr [DAT_0044d338],EDX  ; DAT_0044d338
0043e444  8b88a0140000              MOV ECX,dword ptr [EAX + 0x14a0]
0043e44a  890d3cd34400              MOV dword ptr [DAT_0044d33c],ECX  ; DAT_0044d33c
0043e450  8b90a4140000              MOV EDX,dword ptr [EAX + 0x14a4]
0043e456  891540d34400              MOV dword ptr [DAT_0044d340],EDX  ; DAT_0044d340
0043e45c  8b88a8140000              MOV ECX,dword ptr [EAX + 0x14a8]
0043e462  890d44d34400              MOV dword ptr [DAT_0044d344],ECX  ; DAT_0044d344
0043e468  8b90ac140000              MOV EDX,dword ptr [EAX + 0x14ac]
0043e46e  891548d34400              MOV dword ptr [DAT_0044d348],EDX  ; DAT_0044d348
0043e474  8b88b0140000              MOV ECX,dword ptr [EAX + 0x14b0]
0043e47a  890d4cd34400              MOV dword ptr [DAT_0044d34c],ECX  ; DAT_0044d34c
0043e480  8b90b4140000              MOV EDX,dword ptr [EAX + 0x14b4]
0043e486  33ed                      XOR EBP,EBP
0043e488  8915900b4500              MOV dword ptr [DAT_00450b90],EDX  ; DAT_00450b90
0043e48e  c70534d0440001000000      MOV dword ptr [DAT_0044d034],0x1  ; DAT_0044d034
0043e498  892dbc0b4500              MOV dword ptr [DAT_00450bbc],EBP  ; DAT_00450bbc
0043e49e  833e01                    CMP dword ptr [ESI],0x1
0043e4a1  7405                      JZ LAB_0043e4a8
0043e4a3  e80841fcff                CALL FUN_004025b0  ; FUN_004025b0
LAB_0043e4a8:
0043e4a8  892db00b4500              MOV dword ptr [DAT_00450bb0],EBP  ; DAT_00450bb0
0043e4ae  892db40b4500              MOV dword ptr [DAT_00450bb4],EBP  ; DAT_00450bb4
0043e4b4  833e01                    CMP dword ptr [ESI],0x1
0043e4b7  7535                      JNZ LAB_0043e4ee
0043e4b9  83c8ff                    OR EAX,0xffffffff
0043e4bc  c7059c0b450046000000      MOV dword ptr [DAT_00450b9c],0x46  ; DAT_00450b9c
0043e4c6  892da80b4500              MOV dword ptr [DAT_00450ba8],EBP  ; DAT_00450ba8
0043e4cc  892dac0b4500              MOV dword ptr [DAT_00450bac],EBP  ; DAT_00450bac
0043e4d2  892da40b4500              MOV dword ptr [DAT_00450ba4],EBP  ; DAT_00450ba4
0043e4d8  a36cfb4400                MOV [DAT_0044fb6c],EAX  ; DAT_0044fb6c
0043e4dd  a380f84400                MOV [DAT_0044f880],EAX  ; DAT_0044f880
0043e4e2  892dc80b4500              MOV dword ptr [DAT_00450bc8],EBP  ; DAT_00450bc8
0043e4e8  892dc40b4500              MOV dword ptr [DAT_00450bc4],EBP  ; DAT_00450bc4
LAB_0043e4ee:
0043e4ee  8b7c2424                  MOV EDI,dword ptr [ESP + Stack[0xc]]
0043e4f2  33f6                      XOR ESI,ESI
LAB_0043e4f4:
0043e4f4  803c1e00                  CMP byte ptr [ESI + EBX*0x1],0x0
0043e4f8  7508                      JNZ LAB_0043e502
0043e4fa  8b0cb7                    MOV ECX,dword ptr [EDI + ESI*0x4]
0043e4fd  e8ce7cfcff                CALL FUN_004061d0  ; FUN_004061d0
LAB_0043e502:
0043e502  83c601                    ADD ESI,0x1
0043e505  81fe90010000              CMP ESI,0x190
0043e50b  7ce7                      JL LAB_0043e4f4
0043e50d  807b0a00                  CMP byte ptr [EBX + 0xa],0x0
0043e511  5e                        POP ESI
0043e512  7516                      JNZ LAB_0043e52a
0043e514  803b00                    CMP byte ptr [EBX],0x0
0043e517  7511                      JNZ LAB_0043e52a
0043e519  8b4728                    MOV EAX,dword ptr [EDI + 0x28]
0043e51c  8b0f                      MOV ECX,dword ptr [EDI]
0043e51e  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e524  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e52a:
0043e52a  807b0b00                  CMP byte ptr [EBX + 0xb],0x0
0043e52e  7518                      JNZ LAB_0043e548
0043e530  807b0100                  CMP byte ptr [EBX + 0x1],0x0
0043e534  7512                      JNZ LAB_0043e548
0043e536  8b472c                    MOV EAX,dword ptr [EDI + 0x2c]
0043e539  8b4f04                    MOV ECX,dword ptr [EDI + 0x4]
0043e53c  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e542  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e548:
0043e548  807b0c00                  CMP byte ptr [EBX + 0xc],0x0
0043e54c  7518                      JNZ LAB_0043e566
0043e54e  807b0200                  CMP byte ptr [EBX + 0x2],0x0
0043e552  7512                      JNZ LAB_0043e566
0043e554  8b4730                    MOV EAX,dword ptr [EDI + 0x30]
0043e557  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
0043e55a  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e560  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e566:
0043e566  807b0d00                  CMP byte ptr [EBX + 0xd],0x0
0043e56a  7518                      JNZ LAB_0043e584
0043e56c  807b0300                  CMP byte ptr [EBX + 0x3],0x0
0043e570  7512                      JNZ LAB_0043e584
0043e572  8b4734                    MOV EAX,dword ptr [EDI + 0x34]
0043e575  8b4f0c                    MOV ECX,dword ptr [EDI + 0xc]
0043e578  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e57e  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e584:
0043e584  807b0e00                  CMP byte ptr [EBX + 0xe],0x0
0043e588  7518                      JNZ LAB_0043e5a2
0043e58a  807b0400                  CMP byte ptr [EBX + 0x4],0x0
0043e58e  7512                      JNZ LAB_0043e5a2
0043e590  8b4738                    MOV EAX,dword ptr [EDI + 0x38]
0043e593  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
0043e596  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e59c  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e5a2:
0043e5a2  807b0f00                  CMP byte ptr [EBX + 0xf],0x0
0043e5a6  7518                      JNZ LAB_0043e5c0
0043e5a8  807b0500                  CMP byte ptr [EBX + 0x5],0x0
0043e5ac  7512                      JNZ LAB_0043e5c0
0043e5ae  8b473c                    MOV EAX,dword ptr [EDI + 0x3c]
0043e5b1  8b4f14                    MOV ECX,dword ptr [EDI + 0x14]
0043e5b4  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e5ba  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e5c0:
0043e5c0  807b1000                  CMP byte ptr [EBX + 0x10],0x0
0043e5c4  7518                      JNZ LAB_0043e5de
0043e5c6  807b0600                  CMP byte ptr [EBX + 0x6],0x0
0043e5ca  7512                      JNZ LAB_0043e5de
0043e5cc  8b4740                    MOV EAX,dword ptr [EDI + 0x40]
0043e5cf  8b4f18                    MOV ECX,dword ptr [EDI + 0x18]
0043e5d2  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e5d8  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e5de:
0043e5de  807b1100                  CMP byte ptr [EBX + 0x11],0x0
0043e5e2  7518                      JNZ LAB_0043e5fc
0043e5e4  807b0700                  CMP byte ptr [EBX + 0x7],0x0
0043e5e8  7512                      JNZ LAB_0043e5fc
0043e5ea  8b4744                    MOV EAX,dword ptr [EDI + 0x44]
0043e5ed  8b4f1c                    MOV ECX,dword ptr [EDI + 0x1c]
0043e5f0  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0043e5f6  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0043e5fc:
0043e5fc  5f                        POP EDI
0043e5fd  892d340c4500              MOV dword ptr [DAT_00450c34],EBP  ; DAT_00450c34
0043e603  892dd00b4500              MOV dword ptr [DAT_00450bd0],EBP  ; DAT_00450bd0
0043e609  892dd40b4500              MOV dword ptr [DAT_00450bd4],EBP  ; DAT_00450bd4
0043e60f  892dd80b4500              MOV dword ptr [DAT_00450bd8],EBP  ; DAT_00450bd8
0043e615  5d                        POP EBP
0043e616  5b                        POP EBX
0043e617  83c408                    ADD ESP,0x8
0043e61a  c3                        RET
