; Function: control_save (FUN_00423230)
; Entry: 0x00423230
; Size: 582 bytes

FUN_00423230:
00423230  51                        PUSH ECX
00423231  53                        PUSH EBX
00423232  55                        PUSH EBP
00423233  56                        PUSH ESI
00423234  57                        PUSH EDI
00423235  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0042323a  6880964400                PUSH s_data\control.txt_00449680  ; s_data\control.txt_00449680, str="data\\control.txt"
0042323f  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
00423245  83c408                    ADD ESP,0x8
00423248  8be8                      MOV EBP,EAX
0042324a  bb70fb4400                MOV EBX,DAT_0044fb70  ; DAT_0044fb70
0042324f  90                        NOP
LAB_00423250:
00423250  8bf3                      MOV ESI,EBX
00423252  bf0b000000                MOV EDI,0xb
LAB_00423257:
00423257  8b06                      MOV EAX,dword ptr [ESI]  ; DAT_0044fb70, DAT_0044fb74, DAT_0044fbc0
00423259  50                        PUSH EAX
0042325a  687c964400                PUSH DAT_0044967c  ; DAT_0044967c, str="%d "
0042325f  55                        PUSH EBP
00423260  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
00423266  83c40c                    ADD ESP,0xc
00423269  83c604                    ADD ESI,0x4
0042326c  83ef01                    SUB EDI,0x1
0042326f  75e6                      JNZ LAB_00423257
00423271  68f07f4400                PUSH DAT_00447ff0  ; DAT_00447ff0
00423276  55                        PUSH EBP
00423277  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0042327d  83c350                    ADD EBX,0x50
00423280  83c408                    ADD ESP,0x8
00423283  81fbb0fc4400              CMP EBX,DAT_0044fcb0  ; DAT_0044fcb0
00423289  7cc5                      JL LAB_00423250
0042328b  bec0fc4400                MOV ESI,DAT_0044fcc0  ; DAT_0044fcc0
LAB_00423290:
00423290  8bc6                      MOV EAX,ESI
00423292  33c9                      XOR ECX,ECX
00423294  8d7801                    LEA EDI,[EAX + 0x1]  ; DAT_0044fcc1
LAB_00423297:
00423297  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
00423299  83c001                    ADD EAX,0x1
0042329c  84d2                      TEST DL,DL
0042329e  75f7                      JNZ LAB_00423297
004232a0  2bc7                      SUB EAX,EDI
004232a2  742c                      JZ LAB_004232d0
LAB_004232a4:
004232a4  8a040e                    MOV AL,byte ptr [ESI + ECX*0x1]  ; DAT_0044fccb, DAT_0044fccc
004232a7  3c60                      CMP AL,0x60
004232a9  7506                      JNZ LAB_004232b1
004232ab  c6040e27                  MOV byte ptr [ESI + ECX*0x1],0x27  ; DAT_0044fccb, DAT_0044fccc
004232af  eb08                      JMP LAB_004232b9
LAB_004232b1:
004232b1  3c20                      CMP AL,0x20
004232b3  7504                      JNZ LAB_004232b9
004232b5  c6040e60                  MOV byte ptr [ESI + ECX*0x1],0x60  ; DAT_0044fccc
LAB_004232b9:
004232b9  8bc6                      MOV EAX,ESI
004232bb  83c101                    ADD ECX,0x1
004232be  8d7801                    LEA EDI,[EAX + 0x1]  ; DAT_0044fccc
LAB_004232c1:
004232c1  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044fccb, DAT_0044fccc
004232c3  83c001                    ADD EAX,0x1
004232c6  84d2                      TEST DL,DL
004232c8  75f7                      JNZ LAB_004232c1
004232ca  2bc7                      SUB EAX,EDI
004232cc  3bc8                      CMP ECX,EAX
004232ce  72d4                      JC LAB_004232a4
LAB_004232d0:
004232d0  83c60b                    ADD ESI,0xb
004232d3  81feecfc4400              CMP ESI,DAT_0044fcec  ; DAT_0044fcec
004232d9  7cb5                      JL LAB_00423290
004232db  803dc0fc440000            CMP byte ptr [DAT_0044fcc0],0x0  ; DAT_0044fcc0
004232e2  7509                      JNZ LAB_004232ed
004232e4  66c705c0fc44003100        MOV word ptr [DAT_0044fcc0],0x31  ; DAT_0044fcc0
LAB_004232ed:
004232ed  803dcbfc440000            CMP byte ptr [DAT_0044fccb],0x0  ; DAT_0044fccb
004232f4  7509                      JNZ LAB_004232ff
004232f6  66c705cbfc44003200        MOV word ptr [DAT_0044fccb],0x32  ; DAT_0044fccb
LAB_004232ff:
004232ff  803dd6fc440000            CMP byte ptr [DAT_0044fcd6],0x0  ; DAT_0044fcd6
00423306  7509                      JNZ LAB_00423311
00423308  66c705d6fc44003300        MOV word ptr [DAT_0044fcd6],0x33  ; DAT_0044fcd6
LAB_00423311:
00423311  803de1fc440000            CMP byte ptr [DAT_0044fce1],0x0  ; DAT_0044fce1
00423318  7509                      JNZ LAB_00423323
0042331a  66c705e1fc44003400        MOV word ptr [DAT_0044fce1],0x34  ; DAT_0044fce1
LAB_00423323:
00423323  8b3580714400              MOV ESI,dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
00423329  68e1fc4400                PUSH DAT_0044fce1  ; DAT_0044fce1
0042332e  68d6fc4400                PUSH DAT_0044fcd6  ; DAT_0044fcd6
00423333  68cbfc4400                PUSH DAT_0044fccb  ; DAT_0044fccb
00423338  68c0fc4400                PUSH DAT_0044fcc0  ; DAT_0044fcc0
0042333d  686c964400                PUSH s_%s_%s_%s_%s_0044966c  ; s_%s_%s_%s_%s_0044966c, str="%s %s %s %s\n"
00423342  55                        PUSH EBP
00423343  ffd6                      CALL ESI
00423345  83c418                    ADD ESP,0x18
00423348  803d18fd440000            CMP byte ptr [DAT_0044fd18],0x0  ; DAT_0044fd18
0042334f  7524                      JNZ LAB_00423375
00423351  8b0d34914400              MOV ECX,dword ptr [s_<No_name>_00449134]  ; s_<No_name>_00449134, str="<No name>"
00423357  8b1538914400              MOV EDX,dword ptr [s_name>_00449134+4]  ; s_name>_00449134+4, str="name>"
0042335d  66a13c914400              MOV AX,[s_>_00449134+8]  ; s_>_00449134+8
00423363  890d18fd4400              MOV dword ptr [DAT_0044fd18],ECX  ; DAT_0044fd18
00423369  89151cfd4400              MOV dword ptr [DAT_0044fd1c],EDX  ; DAT_0044fd1c
0042336f  66a320fd4400              MOV [DAT_0044fd20],AX  ; DAT_0044fd20
LAB_00423375:
00423375  803d00f9440000            CMP byte ptr [DAT_0044f900],0x0  ; DAT_0044f900
0042337c  7524                      JNZ LAB_004233a2
0042337e  8b0d20914400              MOV ECX,dword ptr [s_<No_info>_00449120]  ; s_<No_info>_00449120, str="<No info>"
00423384  8b1524914400              MOV EDX,dword ptr [s_info>_00449120+4]  ; s_info>_00449120+4, str="info>"
0042338a  66a128914400              MOV AX,[s_>_00449120+8]  ; s_>_00449120+8
00423390  890d00f94400              MOV dword ptr [DAT_0044f900],ECX  ; DAT_0044f900
00423396  891504f94400              MOV dword ptr [DAT_0044f904],EDX  ; DAT_0044f904
0042339c  66a308f94400              MOV [DAT_0044f908],AX  ; DAT_0044f908
LAB_004233a2:
004233a2  803d90f8440000            CMP byte ptr [DAT_0044f890],0x0  ; DAT_0044f890
004233a9  7530                      JNZ LAB_004233db
004233ab  8b0d60964400              MOV ECX,dword ptr [s_<No_email>_00449660]  ; s_<No_email>_00449660, str="<No email>"
004233b1  8b1564964400              MOV EDX,dword ptr [s_email>_00449660+4]  ; s_email>_00449660+4, str="email>"
004233b7  66a168964400              MOV AX,[s_l>_00449660+8]  ; s_l>_00449660+8, str="l>"
004233bd  890d90f84400              MOV dword ptr [DAT_0044f890],ECX  ; DAT_0044f890
004233c3  8a0d6a964400              MOV CL,byte ptr [s__00449660+0xa]  ; s__00449660+0xa
004233c9  891594f84400              MOV dword ptr [DAT_0044f894],EDX  ; DAT_0044f894
004233cf  66a398f84400              MOV [DAT_0044f898],AX  ; DAT_0044f898
004233d5  880d9af84400              MOV byte ptr [DAT_0044f89a],CL  ; DAT_0044f89a
LAB_004233db:
004233db  8b15e80b4500              MOV EDX,dword ptr [DAT_00450be8]  ; DAT_00450be8
004233e1  52                        PUSH EDX
004233e2  685c964400                PUSH DAT_0044965c  ; DAT_0044965c
004233e7  55                        PUSH EBP
004233e8  ffd6                      CALL ESI
004233ea  a1e40b4500                MOV EAX,[DAT_00450be4]  ; DAT_00450be4
004233ef  50                        PUSH EAX
004233f0  685c964400                PUSH DAT_0044965c  ; DAT_0044965c
004233f5  55                        PUSH EBP
004233f6  ffd6                      CALL ESI
004233f8  6818fd4400                PUSH DAT_0044fd18  ; DAT_0044fd18
004233fd  6858964400                PUSH DAT_00449658  ; DAT_00449658
00423402  55                        PUSH EBP
00423403  ffd6                      CALL ESI
00423405  6890f84400                PUSH DAT_0044f890  ; DAT_0044f890
0042340a  6858964400                PUSH DAT_00449658  ; DAT_00449658
0042340f  55                        PUSH EBP
00423410  ffd6                      CALL ESI
00423412  6800f94400                PUSH DAT_0044f900  ; DAT_0044f900
00423417  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0042341c  55                        PUSH EBP
0042341d  ffd6                      CALL ESI
0042341f  55                        PUSH EBP
00423420  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
00423426  83c440                    ADD ESP,0x40
00423429  bec0fc4400                MOV ESI,DAT_0044fcc0  ; DAT_0044fcc0
0042342e  8bff                      MOV EDI,EDI
LAB_00423430:
00423430  8bc6                      MOV EAX,ESI
00423432  33c9                      XOR ECX,ECX
00423434  8d7801                    LEA EDI,[EAX + 0x1]  ; DAT_0044fcc1
LAB_00423437:
00423437  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fcc1, DAT_0044fccb
00423439  83c001                    ADD EAX,0x1
0042343c  84d2                      TEST DL,DL
0042343e  75f7                      JNZ LAB_00423437
00423440  2bc7                      SUB EAX,EDI
00423442  7421                      JZ LAB_00423465
LAB_00423444:
00423444  803c0e60                  CMP byte ptr [ESI + ECX*0x1],0x60  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
00423448  7504                      JNZ LAB_0042344e
0042344a  c6040e20                  MOV byte ptr [ESI + ECX*0x1],0x20  ; DAT_0044fccb, DAT_0044fccc
LAB_0042344e:
0042344e  8bc6                      MOV EAX,ESI
00423450  83c101                    ADD ECX,0x1
00423453  8d7801                    LEA EDI,[EAX + 0x1]  ; DAT_0044fcc1
LAB_00423456:
00423456  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fcc1, DAT_0044fccb
00423458  83c001                    ADD EAX,0x1
0042345b  84d2                      TEST DL,DL
0042345d  75f7                      JNZ LAB_00423456
0042345f  2bc7                      SUB EAX,EDI
00423461  3bc8                      CMP ECX,EAX
00423463  72df                      JC LAB_00423444
LAB_00423465:
00423465  83c60b                    ADD ESI,0xb
00423468  81feecfc4400              CMP ESI,DAT_0044fcec  ; DAT_0044fcec
0042346e  7cc0                      JL LAB_00423430
00423470  5f                        POP EDI
00423471  5e                        POP ESI
00423472  5d                        POP EBP
00423473  5b                        POP EBX
00423474  59                        POP ECX
00423475  c3                        RET
