; Function: sound_load_wav (FUN_004014e0)
; Entry: 0x004014e0
; Size: 1153 bytes

FUN_004014e0:
004014e0  81ecb8010000              SUB ESP,0x1b8
004014e6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004014eb  33c4                      XOR EAX,ESP
004014ed  898424b4010000            MOV dword ptr [ESP + local_4],EAX
004014f4  833dccee440000            CMP dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
004014fb  53                        PUSH EBX
004014fc  8b9c24c0010000            MOV EBX,dword ptr [ESP + Stack[0x4]]
00401503  894c243c                  MOV dword ptr [ESP + local_180],ECX
00401507  751d                      JNZ LAB_00401526
00401509  b801000000                MOV EAX,0x1
0040150e  5b                        POP EBX
0040150f  8b8c24b4010000            MOV ECX,dword ptr [ESP + local_4]
00401516  33cc                      XOR ECX,ESP
00401518  e8953b0400                CALL __security_check_cookie  ; __security_check_cookie
0040151d  81c4b8010000              ADD ESP,0x1b8
00401523  c20400                    RET 0x4
LAB_00401526:
00401526  c70100000000              MOV dword ptr [ECX],0x0
0040152c  833dccee440000            CMP dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
00401533  751a                      JNZ LAB_0040154f
00401535  33c0                      XOR EAX,EAX
00401537  5b                        POP EBX
00401538  8b8c24b4010000            MOV ECX,dword ptr [ESP + local_4]
0040153f  33cc                      XOR ECX,ESP
00401541  e86c3b0400                CALL __security_check_cookie  ; __security_check_cookie
00401546  81c4b8010000              ADD ESP,0x1b8
0040154c  c20400                    RET 0x4
LAB_0040154f:
0040154f  56                        PUSH ESI
00401550  57                        PUSH EDI
00401551  6800000100                PUSH 0x10000
00401556  6a00                      PUSH 0x0
00401558  53                        PUSH EBX
00401559  ff1554724400              CALL dword ptr [PTR_mmioOpenA_00447254]  ; PTR_mmioOpenA_00447254
0040155f  8bf0                      MOV ESI,EAX
00401561  85f6                      TEST ESI,ESI
00401563  0f8584000000              JNZ LAB_004015ed
00401569  b906000000                MOV ECX,0x6
0040156e  beb0754400                MOV ESI,s_Could_not_Open_Wave_File_<_004475b0  ; s_Could_not_Open_Wave_File_<_004475b0, str="Could not Open Wave File <"
00401573  8dbc2494000000            LEA EDI,[ESP + 0x94]
0040157a  f3a5                      MOVSD.REP ES:EDI,ESI  ; s_Could_not_Open_Wave_File_<_004475b0, str="Could not Open Wave File <", s_d_not_Open_Wave_File_<_004475b0+4, str="d not Open Wave File <"
0040157c  66a5                      MOVSW ES:EDI,ESI  ; s_d_not_Open_Wave_File_<_004475b0+4, str="d not Open Wave File <"
0040157e  8bc3                      MOV EAX,EBX
00401580  a4                        MOVSB ES:EDI,ESI  ; s_not_Open_Wave_File_<_004475b0+6, str="not Open Wave File <"
00401581  8bd0                      MOV EDX,EAX
LAB_00401583:
00401583  8a08                      MOV CL,byte ptr [EAX]
00401585  83c001                    ADD EAX,0x1
00401588  84c9                      TEST CL,CL
0040158a  75f7                      JNZ LAB_00401583
0040158c  8dbc2494000000            LEA EDI,[ESP + 0x94]
00401593  2bc2                      SUB EAX,EDX
00401595  83c7ff                    ADD EDI,-0x1
LAB_00401598:
00401598  8a4f01                    MOV CL,byte ptr [EDI + local_130]
0040159b  83c701                    ADD EDI,0x1
0040159e  84c9                      TEST CL,CL
004015a0  75f6                      JNZ LAB_00401598
004015a2  8bc8                      MOV ECX,EAX
004015a4  c1e902                    SHR ECX,0x2
004015a7  8bf2                      MOV ESI,EDX
004015a9  f3a5                      MOVSD.REP ES:EDI,ESI
004015ab  8bc8                      MOV ECX,EAX
004015ad  83e103                    AND ECX,0x3
004015b0  f3a4                      MOVSB.REP ES:EDI,ESI
004015b2  8dbc2494000000            LEA EDI,[ESP + 0x94]
004015b9  83c7ff                    ADD EDI,-0x1
004015bc  8d642400                  LEA ESP,[ESP]
LAB_004015c0:
004015c0  8a4701                    MOV AL,byte ptr [EDI + local_130]
004015c3  83c701                    ADD EDI,0x1
004015c6  84c0                      TEST AL,AL
004015c8  75f6                      JNZ LAB_004015c0
004015ca  66a1ac754400              MOV AX,[DAT_004475ac]  ; DAT_004475ac
004015d0  6a00                      PUSH 0x0
004015d2  53                        PUSH EBX
004015d3  8d8c249c000000            LEA ECX,[ESP + 0x9c]
004015da  51                        PUSH ECX
004015db  6a00                      PUSH 0x0
004015dd  668907                    MOV word ptr [EDI],AX
004015e0  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
004015e6  33c0                      XOR EAX,EAX
004015e8  e95a030000                JMP LAB_00401947
LAB_004015ed:
004015ed  33d2                      XOR EDX,EDX
004015ef  6a20                      PUSH 0x20
004015f1  33db                      XOR EBX,EBX
004015f3  8954242c                  MOV dword ptr [ESP + local_19c],EDX
004015f7  53                        PUSH EBX
004015f8  33ff                      XOR EDI,EDI
004015fa  8d542450                  LEA EDX,[ESP + 0x50]
004015fe  33c0                      XOR EAX,EAX
00401600  33c9                      XOR ECX,ECX
00401602  52                        PUSH EDX
00401603  897c2460                  MOV dword ptr [ESP + local_170],EDI
00401607  897c2438                  MOV dword ptr [ESP + local_198],EDI
0040160b  8b3d58724400              MOV EDI,dword ptr [PTR_mmioDescend_00447258]  ; PTR_mmioDescend_00447258
00401611  56                        PUSH ESI
00401612  89442458                  MOV dword ptr [ESP + local_17c],EAX
00401616  894c245c                  MOV dword ptr [ESP + local_178],ECX
0040161a  895c2468                  MOV dword ptr [ESP + local_16c],EBX
0040161e  89442430                  MOV dword ptr [ESP + local_1a4],EAX
00401622  894c2434                  MOV dword ptr [ESP + local_1a0],ECX
00401626  895c2440                  MOV dword ptr [ESP + local_194],EBX
0040162a  c744246057415645          MOV dword ptr [ESP + local_174],0x45564157
00401632  ffd7                      CALL EDI
00401634  85c0                      TEST EAX,EAX
00401636  53                        PUSH EBX
00401637  741c                      JZ LAB_00401655
00401639  56                        PUSH ESI
0040163a  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
00401640  53                        PUSH EBX
00401641  53                        PUSH EBX
00401642  6888754400                PUSH s_Could_not_Descend_into_Wave_File_00447588  ; s_Could_not_Descend_into_Wave_File_00447588, str="Could not Descend into Wave File"
00401647  53                        PUSH EBX
00401648  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0040164e  33c0                      XOR EAX,EAX
00401650  e9f2020000                JMP LAB_00401947
LAB_00401655:
00401655  8d44244c                  LEA EAX,[ESP + 0x4c]
00401659  50                        PUSH EAX
0040165a  8d4c2428                  LEA ECX,[ESP + 0x28]
0040165e  51                        PUSH ECX
0040165f  56                        PUSH ESI
00401660  c7442430666d7420          MOV dword ptr [ESP + local_1a4],0x20746d66
00401668  ffd7                      CALL EDI
0040166a  85c0                      TEST EAX,EAX
0040166c  7421                      JZ LAB_0040168f
0040166e  6a00                      PUSH 0x0
00401670  56                        PUSH ESI
00401671  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
00401677  6a00                      PUSH 0x0
00401679  6a00                      PUSH 0x0
0040167b  685c754400                PUSH s_Could_not_Descend_into_format_of_0044755c  ; s_Could_not_Descend_into_format_of_0044755c, str="Could not Descend into format of Wave File"
00401680  6a00                      PUSH 0x0
00401682  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00401688  33c0                      XOR EAX,EAX
0040168a  e9b8020000                JMP LAB_00401947
LAB_0040168f:
0040168f  8b1d3c724400              MOV EBX,dword ptr [PTR_mmioRead_0044723c]  ; PTR_mmioRead_0044723c
00401695  6a12                      PUSH 0x12
00401697  8d542460                  LEA EDX,[ESP + 0x60]
0040169b  52                        PUSH EDX
0040169c  56                        PUSH ESI
0040169d  ffd3                      CALL EBX
0040169f  83f812                    CMP EAX,0x12
004016a2  6a00                      PUSH 0x0
004016a4  741f                      JZ LAB_004016c5
004016a6  56                        PUSH ESI
004016a7  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
004016ad  6a00                      PUSH 0x0
004016af  6a00                      PUSH 0x0
004016b1  6840754400                PUSH s_Error_reading_Wave_Format_00447540  ; s_Error_reading_Wave_Format_00447540, str="Error reading Wave Format"
004016b6  6a00                      PUSH 0x0
004016b8  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
004016be  33c0                      XOR EAX,EAX
004016c0  e982020000                JMP LAB_00401947
LAB_004016c5:
004016c5  66837c246001              CMP word ptr [ESP + local_168],0x1
004016cb  741f                      JZ LAB_004016ec
004016cd  56                        PUSH ESI
004016ce  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
004016d4  6a00                      PUSH 0x0
004016d6  6a00                      PUSH 0x0
004016d8  6828754400                PUSH s_Not_a_valid_Wave_Format_00447528  ; s_Not_a_valid_Wave_Format_00447528, str="Not a valid Wave Format"
004016dd  6a00                      PUSH 0x0
004016df  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
004016e5  33c0                      XOR EAX,EAX
004016e7  e95b020000                JMP LAB_00401947
LAB_004016ec:
004016ec  8d442424                  LEA EAX,[ESP + 0x24]
004016f0  50                        PUSH EAX
004016f1  56                        PUSH ESI
004016f2  ff1538724400              CALL dword ptr [PTR_mmioAscend_00447238]  ; PTR_mmioAscend_00447238
004016f8  85c0                      TEST EAX,EAX
004016fa  7421                      JZ LAB_0040171d
004016fc  6a00                      PUSH 0x0
004016fe  56                        PUSH ESI
004016ff  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
00401705  6a00                      PUSH 0x0
00401707  6a00                      PUSH 0x0
00401709  6814754400                PUSH s_Unable_to_Ascend_00447514  ; s_Unable_to_Ascend_00447514, str="Unable to Ascend"
0040170e  6a00                      PUSH 0x0
00401710  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00401716  33c0                      XOR EAX,EAX
00401718  e92a020000                JMP LAB_00401947
LAB_0040171d:
0040171d  6a10                      PUSH 0x10
0040171f  8d4c244c                  LEA ECX,[ESP + 0x4c]
00401723  51                        PUSH ECX
00401724  8d542428                  LEA EDX,[ESP + 0x28]
00401728  52                        PUSH EDX
00401729  56                        PUSH ESI
0040172a  c744243064617461          MOV dword ptr [ESP + local_1a4],0x61746164
00401732  ffd7                      CALL EDI
00401734  85c0                      TEST EAX,EAX
00401736  7421                      JZ LAB_00401759
00401738  6a00                      PUSH 0x0
0040173a  56                        PUSH ESI
0040173b  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
00401741  6a00                      PUSH 0x0
00401743  6a00                      PUSH 0x0
00401745  68fc744400                PUSH s_Wave_file_has_no_data_004474fc  ; s_Wave_file_has_no_data_004474fc, str="Wave file has no data"
0040174a  6a00                      PUSH 0x0
0040174c  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00401752  33c0                      XOR EAX,EAX
00401754  e9ee010000                JMP LAB_00401947
LAB_00401759:
00401759  8b442424                  MOV EAX,dword ptr [ESP + local_1a0]
0040175d  50                        PUSH EAX
0040175e  e849390400                CALL operator_new  ; operator_new
00401763  8b4c2428                  MOV ECX,dword ptr [ESP + local_1a0]
00401767  83c404                    ADD ESP,0x4
0040176a  51                        PUSH ECX
0040176b  8bf8                      MOV EDI,EAX
0040176d  57                        PUSH EDI
0040176e  56                        PUSH ESI
0040176f  ffd3                      CALL EBX
00401771  3b442424                  CMP EAX,dword ptr [ESP + local_1a0]
00401775  6a00                      PUSH 0x0
00401777  56                        PUSH ESI
00401778  741e                      JZ LAB_00401798
0040177a  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
00401780  6a00                      PUSH 0x0
00401782  6a00                      PUSH 0x0
00401784  68e0744400                PUSH s_Could_not_read_Wave_Data_004474e0  ; s_Could_not_read_Wave_Data_004474e0, str="Could not read Wave Data"
00401789  6a00                      PUSH 0x0
0040178b  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00401791  33c0                      XOR EAX,EAX
00401793  e9af010000                JMP LAB_00401947
LAB_00401798:
00401798  ff155c724400              CALL dword ptr [PTR_mmioClose_0044725c]  ; PTR_mmioClose_0044725c
0040179e  668b54245e                MOV DX,word ptr [ESP + local_166]
004017a3  668b4c2468                MOV CX,word ptr [ESP + local_15c]
004017a8  33c0                      XOR EAX,EAX
004017aa  89442434                  MOV dword ptr [ESP + local_190],EAX
004017ae  89442440                  MOV dword ptr [ESP + local_184],EAX
004017b2  89442438                  MOV dword ptr [ESP + local_18c],EAX
004017b6  8944243c                  MOV dword ptr [ESP + local_188],EAX
004017ba  8b442460                  MOV EAX,dword ptr [ESP + local_164]
004017be  89442438                  MOV dword ptr [ESP + local_18c],EAX
004017c2  668b44246a                MOV AX,word ptr [ESP + local_15a]
004017c7  6689542436                MOV word ptr [ESP + local_190+0x2],DX
004017cc  8b542464                  MOV EDX,dword ptr [ESP + local_160]
004017d0  6689442442                MOV word ptr [ESP + local_184+0x2],AX
004017d5  33c0                      XOR EAX,EAX
004017d7  8954243c                  MOV dword ptr [ESP + local_188],EDX
004017db  89842480000000            MOV dword ptr [ESP + local_144],EAX
004017e2  8d542434                  LEA EDX,[ESP + 0x34]
004017e6  89942480000000            MOV dword ptr [ESP + local_144],EDX
004017ed  6a00                      PUSH 0x0
004017ef  89442474                  MOV dword ptr [ESP + local_154],EAX
004017f3  89442478                  MOV dword ptr [ESP + local_150],EAX
004017f7  8944247c                  MOV dword ptr [ESP + local_14c],EAX
004017fb  8d542410                  LEA EDX,[ESP + 0x10]
004017ff  52                        PUSH EDX
00401800  66894c2448                MOV word ptr [ESP + local_184],CX
00401805  8b4c242c                  MOV ECX,dword ptr [ESP + local_1a0]
00401809  89842484000000            MOV dword ptr [ESP + local_148],EAX
00401810  8984248c000000            MOV dword ptr [ESP + local_140],EAX
00401817  89842490000000            MOV dword ptr [ESP + local_13c],EAX
0040181e  89842494000000            MOV dword ptr [ESP + local_138],EAX
00401825  89842498000000            MOV dword ptr [ESP + local_134],EAX
0040182c  a1ccee4400                MOV EAX,[DAT_0044eecc]  ; DAT_0044eecc
00401831  8d542478                  LEA EDX,[ESP + 0x78]
00401835  66c744243c0100            MOV word ptr [ESP + local_190],0x1
0040183c  c744247824000000          MOV dword ptr [ESP + local_154],0x24
00401844  c744247ce0000000          MOV dword ptr [ESP + local_150],0xe0
0040184c  898c2480000000            MOV dword ptr [ESP + local_14c],ECX
00401853  8b08                      MOV ECX,dword ptr [EAX]
00401855  52                        PUSH EDX
00401856  50                        PUSH EAX
00401857  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
0040185a  ffd0                      CALL EAX
0040185c  85c0                      TEST EAX,EAX
0040185e  741a                      JZ LAB_0040187a
00401860  6a00                      PUSH 0x0
00401862  6a00                      PUSH 0x0
00401864  68c0744400                PUSH s_Could_not_Create_Sound_Buffer._004474c0  ; s_Could_not_Create_Sound_Buffer._004474c0, str="Could not Create Sound Buffer."
00401869  6a00                      PUSH 0x0
0040186b  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00401871  57                        PUSH EDI
00401872  e82f380400                CALL operator_delete  ; operator_delete
00401877  83c404                    ADD ESP,0x4
LAB_0040187a:
0040187a  8b44240c                  MOV EAX,dword ptr [ESP + 0xc]
0040187e  8b08                      MOV ECX,dword ptr [EAX]
00401880  6a00                      PUSH 0x0
00401882  8d542418                  LEA EDX,[ESP + 0x18]
00401886  52                        PUSH EDX
00401887  8d542424                  LEA EDX,[ESP + 0x24]
0040188b  52                        PUSH EDX
0040188c  8d54241c                  LEA EDX,[ESP + 0x1c]
00401890  52                        PUSH EDX
00401891  8d542428                  LEA EDX,[ESP + 0x28]
00401895  52                        PUSH EDX
00401896  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
0040189a  52                        PUSH EDX
0040189b  6a00                      PUSH 0x0
0040189d  50                        PUSH EAX
0040189e  8b412c                    MOV EAX,dword ptr [ECX + 0x2c]
004018a1  ffd0                      CALL EAX
004018a3  3d96007888                CMP EAX,0x88780096
004018a8  7535                      JNZ LAB_004018df
004018aa  8b44240c                  MOV EAX,dword ptr [ESP + 0xc]
004018ae  8b08                      MOV ECX,dword ptr [EAX]
004018b0  8b5150                    MOV EDX,dword ptr [ECX + 0x50]
004018b3  50                        PUSH EAX
004018b4  ffd2                      CALL EDX
004018b6  8b44240c                  MOV EAX,dword ptr [ESP + 0xc]
004018ba  8b08                      MOV ECX,dword ptr [EAX]
004018bc  6a00                      PUSH 0x0
004018be  8d542418                  LEA EDX,[ESP + 0x18]
004018c2  52                        PUSH EDX
004018c3  8d542424                  LEA EDX,[ESP + 0x24]
004018c7  52                        PUSH EDX
004018c8  8d54241c                  LEA EDX,[ESP + 0x1c]
004018cc  52                        PUSH EDX
004018cd  8d542428                  LEA EDX,[ESP + 0x28]
004018d1  52                        PUSH EDX
004018d2  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
004018d6  52                        PUSH EDX
004018d7  6a00                      PUSH 0x0
004018d9  50                        PUSH EAX
004018da  8b412c                    MOV EAX,dword ptr [ECX + 0x2c]
004018dd  ffd0                      CALL EAX
LAB_004018df:
004018df  8b4c2410                  MOV ECX,dword ptr [ESP + 0x10]
004018e3  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
004018e7  51                        PUSH ECX
004018e8  57                        PUSH EDI
004018e9  52                        PUSH EDX
004018ea  e8d3370400                CALL memcpy  ; memcpy
004018ef  8b442428                  MOV EAX,dword ptr [ESP + 0x28]
004018f3  83c40c                    ADD ESP,0xc
004018f6  85c0                      TEST EAX,EAX
004018f8  7419                      JZ LAB_00401913
004018fa  8b4c2414                  MOV ECX,dword ptr [ESP + 0x14]
004018fe  8b542410                  MOV EDX,dword ptr [ESP + 0x10]
00401902  51                        PUSH ECX
00401903  03d7                      ADD EDX,EDI
00401905  52                        PUSH EDX
00401906  50                        PUSH EAX
00401907  e8b6370400                CALL memcpy  ; memcpy
0040190c  8b442428                  MOV EAX,dword ptr [ESP + 0x28]
00401910  83c40c                    ADD ESP,0xc
LAB_00401913:
00401913  8b742414                  MOV ESI,dword ptr [ESP + 0x14]
00401917  8b4c240c                  MOV ECX,dword ptr [ESP + 0xc]
0040191b  8b11                      MOV EDX,dword ptr [ECX]
0040191d  56                        PUSH ESI
0040191e  50                        PUSH EAX
0040191f  8b442418                  MOV EAX,dword ptr [ESP + 0x18]
00401923  50                        PUSH EAX
00401924  8b442424                  MOV EAX,dword ptr [ESP + 0x24]
00401928  50                        PUSH EAX
00401929  51                        PUSH ECX
0040192a  8b4a4c                    MOV ECX,dword ptr [EDX + 0x4c]
0040192d  ffd1                      CALL ECX
0040192f  57                        PUSH EDI
00401930  e871370400                CALL operator_delete  ; operator_delete
00401935  8b442448                  MOV EAX,dword ptr [ESP + 0x48]
00401939  8b542410                  MOV EDX,dword ptr [ESP + 0x10]
0040193d  8910                      MOV dword ptr [EAX],EDX
0040193f  83c404                    ADD ESP,0x4
00401942  b801000000                MOV EAX,0x1
LAB_00401947:
00401947  8b8c24c0010000            MOV ECX,dword ptr [ESP + local_4]
0040194e  5f                        POP EDI
0040194f  5e                        POP ESI
00401950  5b                        POP EBX
00401951  33cc                      XOR ECX,ESP
00401953  e85a370400                CALL __security_check_cookie  ; __security_check_cookie
00401958  81c4b8010000              ADD ESP,0x1b8
0040195e  c20400                    RET 0x4
