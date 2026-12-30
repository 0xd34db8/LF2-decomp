; Function: battle_main_loop (FUN_0041bc90)
; Entry: 0x0041bc90
; Size: 28150 bytes

FUN_0041bc90:
0041bc90  55                        PUSH EBP
0041bc91  8bec                      MOV EBP,ESP
0041bc93  83e4c0                    AND ESP,0xffffffc0
0041bc96  6aff                      PUSH -0x1
0041bc98  68ba5e4400                PUSH LAB_00445eba
0041bc9d  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0041bca3  50                        PUSH EAX
0041bca4  81ece8050000              SUB ESP,0x5e8
0041bcaa  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0041bcaf  33c4                      XOR EAX,ESP
0041bcb1  898424b0050000            MOV dword ptr [ESP + local_84],EAX
0041bcb8  53                        PUSH EBX
0041bcb9  56                        PUSH ESI
0041bcba  57                        PUSH EDI
0041bcbb  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0041bcc0  33c4                      XOR EAX,ESP
0041bcc2  50                        PUSH EAX
0041bcc3  8d8424f8050000            LEA EAX,[ESP + 0x5f8]
0041bcca  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0041bcd0  a1900b4500                MOV EAX,[DAT_00450b90]  ; DAT_00450b90
0041bcd5  8b7508                    MOV ESI,dword ptr [EBP + Stack[0x4]]
0041bcd8  33ff                      XOR EDI,EDI
0041bcda  83c001                    ADD EAX,0x1
0041bcdd  2501000080                AND EAX,0x80000001
0041bce2  8bd9                      MOV EBX,ECX
0041bce4  89742468                  MOV dword ptr [ESP + local_5dc],ESI
0041bce8  897c2438                  MOV dword ptr [ESP + local_60c],EDI
0041bcec  7905                      JNS LAB_0041bcf3
0041bcee  48                        DEC EAX
0041bcef  83c8fe                    OR EAX,0xfffffffe
0041bcf2  40                        INC EAX
LAB_0041bcf3:
0041bcf3  a3900b4500                MOV [DAT_00450b90],EAX  ; DAT_00450b90
0041bcf8  7518                      JNZ LAB_0041bd12
0041bcfa  8b0d60fb4400              MOV ECX,dword ptr [DAT_0044fb60]  ; DAT_0044fb60
0041bd00  8b15b0fc4400              MOV EDX,dword ptr [DAT_0044fcb0]  ; DAT_0044fcb0
0041bd06  890dfc0b4500              MOV dword ptr [DAT_00450bfc],ECX  ; DAT_00450bfc
0041bd0c  891560fb4400              MOV dword ptr [DAT_0044fb60],EDX  ; DAT_0044fb60
LAB_0041bd12:
0041bd12  833dfc0b450001            CMP dword ptr [DAT_00450bfc],0x1  ; DAT_00450bfc
0041bd19  7509                      JNZ LAB_0041bd24
0041bd1b  bf01000000                MOV EDI,0x1
0041bd20  897c2438                  MOV dword ptr [ESP + local_60c],EDI
LAB_0041bd24:
0041bd24  833d840b450000            CMP dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
0041bd2b  0f849d000000              JZ LAB_0041bdce
0041bd31  803ded53450064            CMP byte ptr [DAT_004553ed],0x64  ; DAT_004553ed
0041bd38  7517                      JNZ LAB_0041bd51
0041bd3a  b801000000                MOV EAX,0x1
0041bd3f  2b0530d04400              SUB EAX,dword ptr [DAT_0044d030]  ; DAT_0044d030
0041bd45  c605ed53450075            MOV byte ptr [DAT_004553ed],0x75  ; DAT_004553ed
0041bd4c  a330d04400                MOV [DAT_0044d030],EAX  ; DAT_0044d030
LAB_0041bd51:
0041bd51  8a0d9d534500              MOV CL,byte ptr [DAT_0045539d]  ; DAT_0045539d
0041bd57  80f964                    CMP CL,0x64
0041bd5a  8a159f534500              MOV DL,byte ptr [DAT_0045539f]  ; DAT_0045539f
0041bd60  7405                      JZ LAB_0041bd67
0041bd62  80fa64                    CMP DL,0x64
0041bd65  7541                      JNZ LAB_0041bda8
LAB_0041bd67:
0041bd67  833d740b450000            CMP dword ptr [DAT_00450b74],0x0  ; DAT_00450b74
0041bd6e  7521                      JNZ LAB_0041bd91
0041bd70  8b35c40b4500              MOV ESI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041bd76  a1c80b4500                MOV EAX,[DAT_00450bc8]  ; DAT_00450bc8
0041bd7b  89357c0b4500              MOV dword ptr [DAT_00450b7c],ESI  ; DAT_00450b7c
0041bd81  8b742468                  MOV ESI,dword ptr [ESP + local_5dc]
0041bd85  c705740b450001000000      MOV dword ptr [DAT_00450b74],0x1  ; DAT_00450b74
0041bd8f  eb05                      JMP LAB_0041bd96
LAB_0041bd91:
0041bd91  a1780b4500                MOV EAX,[DAT_00450b78]  ; DAT_00450b78
LAB_0041bd96:
0041bd96  80f964                    CMP CL,0x64
0041bd99  7503                      JNZ LAB_0041bd9e
0041bd9b  83e805                    SUB EAX,0x5
LAB_0041bd9e:
0041bd9e  80fa64                    CMP DL,0x64
0041bda1  750a                      JNZ LAB_0041bdad
0041bda3  83c005                    ADD EAX,0x5
0041bda6  eb05                      JMP LAB_0041bdad
LAB_0041bda8:
0041bda8  a1780b4500                MOV EAX,[DAT_00450b78]  ; DAT_00450b78
LAB_0041bdad:
0041bdad  803da053450064            CMP byte ptr [DAT_004553a0],0x64  ; DAT_004553a0
0041bdb4  0f8560020000              JNZ LAB_0041c01a
0041bdba  c705740b450000000000      MOV dword ptr [DAT_00450b74],0x0  ; DAT_00450b74
LAB_0041bdc4:
0041bdc4  c705780b450000000000      MOV dword ptr [DAT_00450b78],0x0  ; DAT_00450b78
LAB_0041bdce:
0041bdce  833d840b450000            CMP dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
0041bdd5  c684243404000000          MOV byte ptr [ESP + local_210],0x0
0041bddd  c684243504000000          MOV byte ptr [ESP + local_20f],0x0
0041bde5  c684243604000000          MOV byte ptr [ESP + local_20e],0x0
0041bded  c684243704000000          MOV byte ptr [ESP + local_20d],0x0
0041bdf5  c684243804000000          MOV byte ptr [ESP + local_20c],0x0
0041bdfd  c684243904000000          MOV byte ptr [ESP + local_20b],0x0
0041be05  c684243a04000000          MOV byte ptr [ESP + local_20a],0x0
0041be0d  c684243b04000000          MOV byte ptr [ESP + local_209],0x0
0041be15  c684243c04000000          MOV byte ptr [ESP + local_208],0x0
0041be1d  c684243d04000000          MOV byte ptr [ESP + local_207],0x0
0041be25  c684244004000000          MOV byte ptr [ESP + local_204],0x0
0041be2d  c684244104000000          MOV byte ptr [ESP + local_203],0x0
0041be35  c684244204000000          MOV byte ptr [ESP + local_202],0x0
0041be3d  c684244304000000          MOV byte ptr [ESP + local_201],0x0
0041be45  c684244404000000          MOV byte ptr [ESP + local_200],0x0
0041be4d  c684244504000000          MOV byte ptr [ESP + local_1ff],0x0
0041be55  c684244604000000          MOV byte ptr [ESP + local_1fe],0x0
0041be5d  c684244704000000          MOV byte ptr [ESP + local_1fd],0x0
0041be65  c684244804000000          MOV byte ptr [ESP + local_1fc],0x0
0041be6d  c684244904000000          MOV byte ptr [ESP + local_1fb],0x0
0041be75  7414                      JZ LAB_0041be8b
0041be77  85ff                      TEST EDI,EDI
0041be79  7510                      JNZ LAB_0041be8b
0041be7b  8d942440040000            LEA EDX,[ESP + 0x440]
0041be82  52                        PUSH EDX
0041be83  e8c81d0200                CALL FUN_0043dc50  ; FUN_0043dc50
0041be88  83c404                    ADD ESP,0x4
LAB_0041be8b:
0041be8b  833d5cd0440001            CMP dword ptr [DAT_0044d05c],0x1  ; DAT_0044d05c
0041be92  0f85e9060000              JNZ LAB_0041c581
0041be98  8b0d8c114500              MOV ECX,dword ptr [DAT_0045118c]  ; DAT_0045118c
0041be9e  56                        PUSH ESI
0041be9f  6a00                      PUSH 0x0
0041bea1  6a00                      PUSH 0x0
0041bea3  6aff                      PUSH -0x1
0041bea5  6a00                      PUSH 0x0
0041bea7  6a00                      PUSH 0x0
0041bea9  e862310200                CALL FUN_0043f010  ; FUN_0043f010
0041beae  33c0                      XOR EAX,EAX
0041beb0  b990010000                MOV ECX,0x190
0041beb5  bf88754500                MOV EDI,DAT_00457588  ; DAT_00457588
0041beba  f3ab                      STOSD.REP ES:EDI  ; DAT_00457588, DAT_0045758c
0041bebc  b950000000                MOV ECX,0x50
0041bec1  bf103e4500                MOV EDI,DAT_00453e10  ; DAT_00453e10
0041bec6  f3ab                      STOSD.REP ES:EDI  ; DAT_00453e10, DAT_00453e14
0041bec8  6888954400                PUSH s_data\001.wav_00449588  ; s_data\001.wav_00449588, str="data\\001.wav"
0041becd  b9b01d4500                MOV ECX,DAT_00451db0  ; DAT_00451db0
0041bed2  e80956feff                CALL FUN_004014e0  ; FUN_004014e0
0041bed7  6878954400                PUSH s_data\002.wav_00449578  ; s_data\002.wav_00449578, str="data\\002.wav"
0041bedc  b9b41d4500                MOV ECX,DAT_00451db4  ; DAT_00451db4
0041bee1  e8fa55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bee6  6868954400                PUSH s_data\006.wav_00449568  ; s_data\006.wav_00449568, str="data\\006.wav"
0041beeb  b9b81d4500                MOV ECX,DAT_00451db8  ; DAT_00451db8
0041bef0  e8eb55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bef5  6858954400                PUSH s_data\010.wav_00449558  ; s_data\010.wav_00449558, str="data\\010.wav"
0041befa  b9bc1d4500                MOV ECX,DAT_00451dbc  ; DAT_00451dbc
0041beff  e8dc55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf04  6848954400                PUSH s_data\011.wav_00449548  ; s_data\011.wav_00449548, str="data\\011.wav"
0041bf09  b9c01d4500                MOV ECX,DAT_00451dc0  ; DAT_00451dc0
0041bf0e  e8cd55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf13  6838954400                PUSH s_data\004.wav_00449538  ; s_data\004.wav_00449538, str="data\\004.wav"
0041bf18  b9c41d4500                MOV ECX,DAT_00451dc4  ; DAT_00451dc4
0041bf1d  e8be55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf22  6828954400                PUSH s_data\016.wav_00449528  ; s_data\016.wav_00449528, str="data\\016.wav"
0041bf27  b9c81d4500                MOV ECX,DAT_00451dc8  ; DAT_00451dc8
0041bf2c  e8af55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf31  6818954400                PUSH s_data\017.wav_00449518  ; s_data\017.wav_00449518, str="data\\017.wav"
0041bf36  b9cc1d4500                MOV ECX,DAT_00451dcc  ; DAT_00451dcc
0041bf3b  e8a055feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf40  6808954400                PUSH s_data\020.wav_00449508  ; s_data\020.wav_00449508, str="data\\020.wav"
0041bf45  b9d01d4500                MOV ECX,DAT_00451dd0  ; DAT_00451dd0
0041bf4a  e89155feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf4f  68f8944400                PUSH s_data\021.wav_004494f8  ; s_data\021.wav_004494f8, str="data\\021.wav"
0041bf54  b9d41d4500                MOV ECX,DAT_00451dd4  ; DAT_00451dd4
0041bf59  e88255feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf5e  68e8944400                PUSH s_data\025.wav_004494e8  ; s_data\025.wav_004494e8, str="data\\025.wav"
0041bf63  b9d81d4500                MOV ECX,DAT_00451dd8  ; DAT_00451dd8
0041bf68  e87355feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf6d  68d8944400                PUSH s_data\032.wav_004494d8  ; s_data\032.wav_004494d8, str="data\\032.wav"
0041bf72  b9dc1d4500                MOV ECX,DAT_00451ddc  ; DAT_00451ddc
0041bf77  e86455feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf7c  68c8944400                PUSH s_data\033.wav_004494c8  ; s_data\033.wav_004494c8, str="data\\033.wav"
0041bf81  b9e01d4500                MOV ECX,DAT_00451de0  ; DAT_00451de0
0041bf86  e85555feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf8b  68b8944400                PUSH s_data\039.wav_004494b8  ; s_data\039.wav_004494b8, str="data\\039.wav"
0041bf90  b9e41d4500                MOV ECX,DAT_00451de4  ; DAT_00451de4
0041bf95  e84655feff                CALL FUN_004014e0  ; FUN_004014e0
0041bf9a  68a8944400                PUSH s_data\065.wav_004494a8  ; s_data\065.wav_004494a8, str="data\\065.wav"
0041bf9f  b9e81d4500                MOV ECX,DAT_00451de8  ; DAT_00451de8
0041bfa4  e83755feff                CALL FUN_004014e0  ; FUN_004014e0
0041bfa9  6898944400                PUSH s_data\066.wav_00449498  ; s_data\066.wav_00449498, str="data\\066.wav"
0041bfae  b9ec1d4500                MOV ECX,DAT_00451dec  ; DAT_00451dec
0041bfb3  e82855feff                CALL FUN_004014e0  ; FUN_004014e0
0041bfb8  6888944400                PUSH s_data\068.wav_00449488  ; s_data\068.wav_00449488, str="data\\068.wav"
0041bfbd  b9f01d4500                MOV ECX,DAT_00451df0  ; DAT_00451df0
0041bfc2  e81955feff                CALL FUN_004014e0  ; FUN_004014e0
0041bfc7  6878944400                PUSH s_data\085.wav_00449478  ; s_data\085.wav_00449478, str="data\\085.wav"
0041bfcc  b9f41d4500                MOV ECX,DAT_00451df4  ; DAT_00451df4
0041bfd1  e80a55feff                CALL FUN_004014e0  ; FUN_004014e0
0041bfd6  a148834500                MOV EAX,[DAT_00458348]  ; DAT_00458348
0041bfdb  50                        PUSH EAX
0041bfdc  c7053c84450012000000      MOV dword ptr [DAT_0045843c],0x12  ; DAT_0045843c
0041bfe6  e855290200                CALL FUN_0043e940  ; FUN_0043e940
0041bfeb  68a823d804                PUSH 0x4d823a8
0041bff0  e8b7900200                CALL operator_new  ; operator_new
0041bff5  83c408                    ADD ESP,0x8
0041bff8  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041bffc  85c0                      TEST EAX,EAX
0041bffe  c784240006000000000000    MOV dword ptr [ESP + local_44],0x0
0041c009  7445                      JZ LAB_0041c050
0041c00b  56                        PUSH ESI
0041c00c  6880894400                PUSH s_data\data.txt_00448980  ; s_data\data.txt_00448980, str="data\\data.txt"
0041c011  8bc8                      MOV ECX,EAX
0041c013  e8d862ffff                CALL FUN_004122f0  ; FUN_004122f0
0041c018  eb38                      JMP LAB_0041c052
LAB_0041c01a:
0041c01a  833d740b450000            CMP dword ptr [DAT_00450b74],0x0  ; DAT_00450b74
0041c021  0f849dfdffff              JZ LAB_0041bdc4
0041c027  01057c0b4500              ADD dword ptr [DAT_00450b7c],EAX  ; DAT_00450b7c
0041c02d  8d0c40                    LEA ECX,[EAX + EAX*0x2]
0041c030  03c9                      ADD ECX,ECX
0041c032  b893244992                MOV EAX,0x92492493
0041c037  f7e9                      IMUL ECX
0041c039  03d1                      ADD EDX,ECX
0041c03b  c1fa02                    SAR EDX,0x2
0041c03e  8bca                      MOV ECX,EDX
0041c040  c1e91f                    SHR ECX,0x1f
0041c043  03ca                      ADD ECX,EDX
0041c045  890d780b4500              MOV dword ptr [DAT_00450b78],ECX  ; DAT_00450b78
0041c04b  e97efdffff                JMP LAB_0041bdce
LAB_0041c050:
0041c050  33c0                      XOR EAX,EAX
LAB_0041c052:
0041c052  8983d4070000              MOV dword ptr [EBX + 0x7d4],EAX
0041c058  8d8394010000              LEA EAX,[EBX + 0x194]
0041c05e  c7842400060000ffffffff    MOV dword ptr [ESP + local_44],0xffffffff
0041c069  33f6                      XOR ESI,ESI
0041c06b  89442434                  MOV dword ptr [ESP + local_610],EAX
0041c06f  90                        NOP
LAB_0041c070:
0041c070  6820040000                PUSH 0x420
0041c075  e832900200                CALL operator_new  ; operator_new
0041c07a  8bf8                      MOV EDI,EAX
0041c07c  83c404                    ADD ESP,0x4
0041c07f  85ff                      TEST EDI,EDI
0041c081  7436                      JZ LAB_0041c0b9
0041c083  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041c089  8b11                      MOV EDX,dword ptr [ECX]
0041c08b  8bcf                      MOV ECX,EDI
0041c08d  89542444                  MOV dword ptr [ESP + local_600],EDX
0041c091  e83aa1feff                CALL FUN_004061d0  ; FUN_004061d0
0041c096  dd0570944400              FLD double ptr [DAT_00449470]  ; DAT_00449470
0041c09c  8b442444                  MOV EAX,dword ptr [ESP + local_600]
0041c0a0  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c0a3  d9ee                      FLDZ
0041c0a5  898768030000              MOV dword ptr [EDI + 0x368],EAX
0041c0ab  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c0ae  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c0b4  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c0b7  eb02                      JMP LAB_0041c0bb
LAB_0041c0b9:
0041c0b9  33ff                      XOR EDI,EDI
LAB_0041c0bb:
0041c0bb  8b442434                  MOV EAX,dword ptr [ESP + local_610]
0041c0bf  8938                      MOV dword ptr [EAX],EDI
0041c0c1  c644330400                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x0
0041c0c6  83c601                    ADD ESI,0x1
0041c0c9  83c004                    ADD EAX,0x4
0041c0cc  81fe90010000              CMP ESI,0x190
0041c0d2  89442434                  MOV dword ptr [ESP + local_610],EAX
0041c0d6  7c98                      JL LAB_0041c070
0041c0d8  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041c0de  8bbb94010000              MOV EDI,dword ptr [EBX + 0x194]
0041c0e4  8b31                      MOV ESI,dword ptr [ECX]
0041c0e6  8bcf                      MOV ECX,EDI
0041c0e8  e8e3a0feff                CALL FUN_004061d0  ; FUN_004061d0
0041c0ed  dd0570944400              FLD double ptr [DAT_00449470]  ; DAT_00449470
0041c0f3  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c0f9  8b9690000000              MOV EDX,dword ptr [ESI + 0x90]
0041c0ff  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c102  d9ee                      FLDZ
0041c104  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
0041c10a  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c10d  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c113  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c116  8bbb98010000              MOV EDI,dword ptr [EBX + 0x198]
0041c11c  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041c122  c6430401                  MOV byte ptr [EBX + 0x4],0x1
0041c126  8b30                      MOV ESI,dword ptr [EAX]
0041c128  8bcf                      MOV ECX,EDI
0041c12a  e8a1a0feff                CALL FUN_004061d0  ; FUN_004061d0
0041c12f  dd0568944400              FLD double ptr [DAT_00449468]  ; DAT_00449468
0041c135  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c13b  8b8e90000000              MOV ECX,dword ptr [ESI + 0x90]
0041c141  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c144  d9ee                      FLDZ
0041c146  898f1c030000              MOV dword ptr [EDI + 0x31c],ECX
0041c14c  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c14f  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c155  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c158  8bbb9c010000              MOV EDI,dword ptr [EBX + 0x19c]
0041c15e  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041c164  c6430501                  MOV byte ptr [EBX + 0x5],0x1
0041c168  8b32                      MOV ESI,dword ptr [EDX]
0041c16a  8bcf                      MOV ECX,EDI
0041c16c  e85fa0feff                CALL FUN_004061d0  ; FUN_004061d0
0041c171  dd0568944400              FLD double ptr [DAT_00449468]  ; DAT_00449468
0041c177  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c17d  8b8690000000              MOV EAX,dword ptr [ESI + 0x90]
0041c183  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c186  d9ee                      FLDZ
0041c188  89871c030000              MOV dword ptr [EDI + 0x31c],EAX
0041c18e  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c191  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c197  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c19a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041c1a0  8bbba0010000              MOV EDI,dword ptr [EBX + 0x1a0]
0041c1a6  c6430601                  MOV byte ptr [EBX + 0x6],0x1
0041c1aa  8b31                      MOV ESI,dword ptr [ECX]
0041c1ac  8bcf                      MOV ECX,EDI
0041c1ae  e81da0feff                CALL FUN_004061d0  ; FUN_004061d0
0041c1b3  dd0568944400              FLD double ptr [DAT_00449468]  ; DAT_00449468
0041c1b9  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c1bf  8b9690000000              MOV EDX,dword ptr [ESI + 0x90]
0041c1c5  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c1c8  d9ee                      FLDZ
0041c1ca  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
0041c1d0  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c1d3  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c1d9  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c1dc  8bbba4010000              MOV EDI,dword ptr [EBX + 0x1a4]
0041c1e2  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041c1e8  c6430701                  MOV byte ptr [EBX + 0x7],0x1
0041c1ec  8b30                      MOV ESI,dword ptr [EAX]
0041c1ee  8bcf                      MOV ECX,EDI
0041c1f0  e8db9ffeff                CALL FUN_004061d0  ; FUN_004061d0
0041c1f5  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0041c1fb  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c201  8b8e90000000              MOV ECX,dword ptr [ESI + 0x90]
0041c207  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c20a  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
0041c210  898f1c030000              MOV dword ptr [EDI + 0x31c],ECX
0041c216  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c219  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c21f  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c222  8bbba8010000              MOV EDI,dword ptr [EBX + 0x1a8]
0041c228  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041c22e  c6430801                  MOV byte ptr [EBX + 0x8],0x1
0041c232  8b32                      MOV ESI,dword ptr [EDX]
0041c234  8bcf                      MOV ECX,EDI
0041c236  e8959ffeff                CALL FUN_004061d0  ; FUN_004061d0
0041c23b  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c241  8b8690000000              MOV EAX,dword ptr [ESI + 0x90]
0041c247  dd0560944400              FLD double ptr [DAT_00449460]  ; DAT_00449460
0041c24d  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c250  89871c030000              MOV dword ptr [EDI + 0x31c],EAX
0041c256  d9ee                      FLDZ
0041c258  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c25b  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c261  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c264  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041c26a  8bbbac010000              MOV EDI,dword ptr [EBX + 0x1ac]
0041c270  c6430901                  MOV byte ptr [EBX + 0x9],0x1
0041c274  8b31                      MOV ESI,dword ptr [ECX]
0041c276  8bcf                      MOV ECX,EDI
0041c278  e8539ffeff                CALL FUN_004061d0  ; FUN_004061d0
0041c27d  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0041c283  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c289  8b9690000000              MOV EDX,dword ptr [ESI + 0x90]
0041c28f  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c292  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
0041c298  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
0041c29e  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c2a1  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c2a7  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c2aa  8bbbb0010000              MOV EDI,dword ptr [EBX + 0x1b0]
0041c2b0  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041c2b6  c6430a01                  MOV byte ptr [EBX + 0xa],0x1
0041c2ba  8b30                      MOV ESI,dword ptr [EAX]
0041c2bc  8bcf                      MOV ECX,EDI
0041c2be  e80d9ffeff                CALL FUN_004061d0  ; FUN_004061d0
0041c2c3  dd0560944400              FLD double ptr [DAT_00449460]  ; DAT_00449460
0041c2c9  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041c2cf  8b8e90000000              MOV ECX,dword ptr [ESI + 0x90]
0041c2d5  dd5f58                    FSTP double ptr [EDI + 0x58]
0041c2d8  d9ee                      FLDZ
0041c2da  898f1c030000              MOV dword ptr [EDI + 0x31c],ECX
0041c2e0  dd5f60                    FSTP double ptr [EDI + 0x60]
0041c2e3  68501f0000                PUSH 0x1f50
0041c2e8  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041c2ee  dd5f68                    FSTP double ptr [EDI + 0x68]
0041c2f1  c6430b01                  MOV byte ptr [EBX + 0xb],0x1
0041c2f5  e8b28d0200                CALL operator_new  ; operator_new
0041c2fa  83c404                    ADD ESP,0x4
0041c2fd  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c301  85c0                      TEST EAX,EAX
0041c303  c784240006000001000000    MOV dword ptr [ESP + local_44],0x1
0041c30e  7412                      JZ LAB_0041c322
0041c310  6a00                      PUSH 0x0
0041c312  6854944400                PUSH s_PAUSE_00449454  ; s_PAUSE_00449454, str="PAUSE"
0041c317  6a40                      PUSH 0x40
0041c319  8bc8                      MOV ECX,EAX
0041c31b  e8302b0200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c320  eb02                      JMP LAB_0041c324
LAB_0041c322:
0041c322  33c0                      XOR EAX,EAX
LAB_0041c324:
0041c324  83ceff                    OR ESI,0xffffffff
0041c327  68501f0000                PUSH 0x1f50
0041c32c  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c333  a38cff4400                MOV [DAT_0044ff8c],EAX  ; DAT_0044ff8c
0041c338  e86f8d0200                CALL operator_new  ; operator_new
0041c33d  83c404                    ADD ESP,0x4
0041c340  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c344  85c0                      TEST EAX,EAX
0041c346  c784240006000002000000    MOV dword ptr [ESP + local_44],0x2
0041c351  7412                      JZ LAB_0041c365
0041c353  6a00                      PUSH 0x0
0041c355  684c944400                PUSH DAT_0044944c  ; DAT_0044944c, str="DEMO"
0041c35a  6a40                      PUSH 0x40
0041c35c  8bc8                      MOV ECX,EAX
0041c35e  e8ed2a0200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c363  eb02                      JMP LAB_0041c367
LAB_0041c365:
0041c365  33c0                      XOR EAX,EAX
LAB_0041c367:
0041c367  68501f0000                PUSH 0x1f50
0041c36c  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c373  a3f8f84400                MOV [DAT_0044f8f8],EAX  ; DAT_0044f8f8
0041c378  e82f8d0200                CALL operator_new  ; operator_new
0041c37d  83c404                    ADD ESP,0x4
0041c380  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c384  85c0                      TEST EAX,EAX
0041c386  c784240006000003000000    MOV dword ptr [ESP + local_44],0x3
0041c391  7412                      JZ LAB_0041c3a5
0041c393  6a00                      PUSH 0x0
0041c395  683c944400                PUSH s_SCORE_BOARD1_0044943c  ; s_SCORE_BOARD1_0044943c, str="SCORE_BOARD1"
0041c39a  6a40                      PUSH 0x40
0041c39c  8bc8                      MOV ECX,EAX
0041c39e  e8ad2a0200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c3a3  eb02                      JMP LAB_0041c3a7
LAB_0041c3a5:
0041c3a5  33c0                      XOR EAX,EAX
LAB_0041c3a7:
0041c3a7  68501f0000                PUSH 0x1f50
0041c3ac  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c3b3  a3b4fc4400                MOV [DAT_0044fcb4],EAX  ; DAT_0044fcb4
0041c3b8  e8ef8c0200                CALL operator_new  ; operator_new
0041c3bd  83c404                    ADD ESP,0x4
0041c3c0  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c3c4  85c0                      TEST EAX,EAX
0041c3c6  c784240006000004000000    MOV dword ptr [ESP + local_44],0x4
0041c3d1  7412                      JZ LAB_0041c3e5
0041c3d3  6a00                      PUSH 0x0
0041c3d5  682c944400                PUSH s_SCORE_BOARD2_0044942c  ; s_SCORE_BOARD2_0044942c, str="SCORE_BOARD2"
0041c3da  6a40                      PUSH 0x40
0041c3dc  8bc8                      MOV ECX,EAX
0041c3de  e86d2a0200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c3e3  eb02                      JMP LAB_0041c3e7
LAB_0041c3e5:
0041c3e5  33c0                      XOR EAX,EAX
LAB_0041c3e7:
0041c3e7  68501f0000                PUSH 0x1f50
0041c3ec  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c3f3  a38cfd4400                MOV [DAT_0044fd8c],EAX  ; DAT_0044fd8c
0041c3f8  e8af8c0200                CALL operator_new  ; operator_new
0041c3fd  83c404                    ADD ESP,0x4
0041c400  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c404  85c0                      TEST EAX,EAX
0041c406  c784240006000005000000    MOV dword ptr [ESP + local_44],0x5
0041c411  7412                      JZ LAB_0041c425
0041c413  6a00                      PUSH 0x0
0041c415  681c944400                PUSH s_SCORE_BOARD3_0044941c  ; s_SCORE_BOARD3_0044941c, str="SCORE_BOARD3"
0041c41a  6a40                      PUSH 0x40
0041c41c  8bc8                      MOV ECX,EAX
0041c41e  e82d2a0200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c423  eb02                      JMP LAB_0041c427
LAB_0041c425:
0041c425  33c0                      XOR EAX,EAX
LAB_0041c427:
0041c427  68501f0000                PUSH 0x1f50
0041c42c  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c433  a38cf84400                MOV [DAT_0044f88c],EAX  ; DAT_0044f88c
0041c438  e86f8c0200                CALL operator_new  ; operator_new
0041c43d  83c404                    ADD ESP,0x4
0041c440  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c444  85c0                      TEST EAX,EAX
0041c446  c784240006000006000000    MOV dword ptr [ESP + local_44],0x6
0041c451  7412                      JZ LAB_0041c465
0041c453  6a00                      PUSH 0x0
0041c455  680c944400                PUSH s_SCORE_BOARD4_0044940c  ; s_SCORE_BOARD4_0044940c, str="SCORE_BOARD4"
0041c45a  6a40                      PUSH 0x40
0041c45c  8bc8                      MOV ECX,EAX
0041c45e  e8ed290200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c463  eb02                      JMP LAB_0041c467
LAB_0041c465:
0041c465  33c0                      XOR EAX,EAX
LAB_0041c467:
0041c467  68501f0000                PUSH 0x1f50
0041c46c  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c473  a37cf84400                MOV [DAT_0044f87c],EAX  ; DAT_0044f87c
0041c478  e82f8c0200                CALL operator_new  ; operator_new
0041c47d  83c404                    ADD ESP,0x4
0041c480  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c484  85c0                      TEST EAX,EAX
0041c486  c784240006000007000000    MOV dword ptr [ESP + local_44],0x7
0041c491  7412                      JZ LAB_0041c4a5
0041c493  6a00                      PUSH 0x0
0041c495  6800944400                PUSH s_WIN_ALIVE_00449400  ; s_WIN_ALIVE_00449400, str="WIN_ALIVE"
0041c49a  6a40                      PUSH 0x40
0041c49c  8bc8                      MOV ECX,EAX
0041c49e  e8ad290200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c4a3  eb02                      JMP LAB_0041c4a7
LAB_0041c4a5:
0041c4a5  33c0                      XOR EAX,EAX
LAB_0041c4a7:
0041c4a7  68501f0000                PUSH 0x1f50
0041c4ac  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c4b3  a390fd4400                MOV [DAT_0044fd90],EAX  ; DAT_0044fd90
0041c4b8  e8ef8b0200                CALL operator_new  ; operator_new
0041c4bd  83c404                    ADD ESP,0x4
0041c4c0  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c4c4  85c0                      TEST EAX,EAX
0041c4c6  c784240006000008000000    MOV dword ptr [ESP + local_44],0x8
0041c4d1  7412                      JZ LAB_0041c4e5
0041c4d3  6a00                      PUSH 0x0
0041c4d5  68f4934400                PUSH s_WIN_DEAD_004493f4  ; s_WIN_DEAD_004493f4, str="WIN_DEAD"
0041c4da  6a40                      PUSH 0x40
0041c4dc  8bc8                      MOV ECX,EAX
0041c4de  e86d290200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c4e3  eb02                      JMP LAB_0041c4e7
LAB_0041c4e5:
0041c4e5  33c0                      XOR EAX,EAX
LAB_0041c4e7:
0041c4e7  68501f0000                PUSH 0x1f50
0041c4ec  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c4f3  a394fd4400                MOV [DAT_0044fd94],EAX  ; DAT_0044fd94
0041c4f8  e8af8b0200                CALL operator_new  ; operator_new
0041c4fd  83c404                    ADD ESP,0x4
0041c500  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c504  85c0                      TEST EAX,EAX
0041c506  c784240006000009000000    MOV dword ptr [ESP + local_44],0x9
0041c511  7412                      JZ LAB_0041c525
0041c513  6a00                      PUSH 0x0
0041c515  68e8934400                PUSH s_LOSE_DEAD_004493e8  ; s_LOSE_DEAD_004493e8, str="LOSE_DEAD"
0041c51a  6a40                      PUSH 0x40
0041c51c  8bc8                      MOV ECX,EAX
0041c51e  e82d290200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c523  eb02                      JMP LAB_0041c527
LAB_0041c525:
0041c525  33c0                      XOR EAX,EAX
LAB_0041c527:
0041c527  68501f0000                PUSH 0x1f50
0041c52c  89b42404060000            MOV dword ptr [ESP + local_44],ESI
0041c533  a364fb4400                MOV [DAT_0044fb64],EAX  ; DAT_0044fb64
0041c538  e86f8b0200                CALL operator_new  ; operator_new
0041c53d  83c404                    ADD ESP,0x4
0041c540  89442450                  MOV dword ptr [ESP + local_5f4],EAX
0041c544  85c0                      TEST EAX,EAX
0041c546  c78424000600000a000000    MOV dword ptr [ESP + local_44],0xa
0041c551  7412                      JZ LAB_0041c565
0041c553  6a00                      PUSH 0x0
0041c555  68e0934400                PUSH DAT_004493e0  ; DAT_004493e0, str="BARS"
0041c55a  6a40                      PUSH 0x40
0041c55c  8bc8                      MOV ECX,EAX
0041c55e  e8ed280200                CALL FUN_0043ee50  ; FUN_0043ee50
0041c563  eb02                      JMP LAB_0041c567
LAB_0041c565:
0041c565  33c0                      XOR EAX,EAX
LAB_0041c567:
0041c567  8b7c2438                  MOV EDI,dword ptr [ESP + local_60c]
0041c56b  89b42400060000            MOV dword ptr [ESP + local_44],ESI
0041c572  a37cfd4400                MOV [DAT_0044fd7c],EAX  ; DAT_0044fd7c
0041c577  c7055cd0440000000000      MOV dword ptr [DAT_0044d05c],0x0  ; DAT_0044d05c
LAB_0041c581:
0041c581  85ff                      TEST EDI,EDI
0041c583  8b15c8934400              MOV EDX,dword ptr [DAT_004493c8]  ; DAT_004493c8
0041c589  a1cc934400                MOV EAX,[DAT_004493cc]  ; DAT_004493cc
0041c58e  8b0dd0934400              MOV ECX,dword ptr [DAT_004493d0]  ; DAT_004493d0
0041c594  891540d04400              MOV dword ptr [DAT_0044d040],EDX  ; DAT_0044d040
0041c59a  8b15d4934400              MOV EDX,dword ptr [DAT_004493d4]  ; DAT_004493d4
0041c5a0  a344d04400                MOV [DAT_0044d044],EAX  ; DAT_0044d044
0041c5a5  a1d8934400                MOV EAX,[DAT_004493d8]  ; DAT_004493d8
0041c5aa  890d48d04400              MOV dword ptr [DAT_0044d048],ECX  ; DAT_0044d048
0041c5b0  8a0ddc934400              MOV CL,byte ptr [DAT_004493dc]  ; DAT_004493dc
0041c5b6  89154cd04400              MOV dword ptr [DAT_0044d04c],EDX  ; DAT_0044d04c
0041c5bc  a350d04400                MOV [DAT_0044d050],EAX  ; DAT_0044d050
0041c5c1  880d54d04400              MOV byte ptr [DAT_0044d054],CL  ; DAT_0044d054
0041c5c7  751c                      JNZ LAB_0041c5e5
0041c5c9  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0041c5ce  8b0d900b4500              MOV ECX,dword ptr [DAT_00450b90]  ; DAT_00450b90
0041c5d4  8d942434040000            LEA EDX,[ESP + 0x434]
0041c5db  52                        PUSH EDX
0041c5dc  50                        PUSH EAX
0041c5dd  51                        PUSH ECX
0041c5de  8bcb                      MOV ECX,EBX
0041c5e0  e87bd4ffff                CALL FUN_00419a60  ; FUN_00419a60
LAB_0041c5e5:
0041c5e5  833d900b450000            CMP dword ptr [DAT_00450b90],0x0  ; DAT_00450b90
0041c5ec  0f85770e0000              JNZ LAB_0041d469
0041c5f2  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041c5f8  a1b4f14400                MOV EAX,[DAT_0044f1b4]  ; DAT_0044f1b4
0041c5fd  6a00                      PUSH 0x0
0041c5ff  6a00                      PUSH 0x0
0041c601  52                        PUSH EDX
0041c602  50                        PUSH EAX
0041c603  e88e2d0200                CALL WSAAsyncSelect  ; WSAAsyncSelect
0041c608  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041c60e  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
0041c614  6a00                      PUSH 0x0
0041c616  6a00                      PUSH 0x0
0041c618  51                        PUSH ECX
0041c619  52                        PUSH EDX
0041c61a  e8772d0200                CALL WSAAsyncSelect  ; WSAAsyncSelect
0041c61f  a1b4f14400                MOV EAX,[DAT_0044f1b4]  ; DAT_0044f1b4
0041c624  6a00                      PUSH 0x0
0041c626  687e660480                PUSH 0x8004667e
0041c62b  50                        PUSH EAX
0041c62c  e8a72d0200                CALL ioctlsocket  ; ioctlsocket
0041c631  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
0041c637  8d4c2444                  LEA ECX,[ESP + 0x44]
0041c63b  51                        PUSH ECX
0041c63c  687e660480                PUSH 0x8004667e
0041c641  52                        PUSH EDX
0041c642  c744245000000000          MOV dword ptr [ESP + local_600],0x0
0041c64a  e8892d0200                CALL ioctlsocket  ; ioctlsocket
0041c64f  803daff1440000            CMP byte ptr [DAT_0044f1af],0x0  ; DAT_0044f1af
0041c656  0f852a030000              JNZ LAB_0041c986
0041c65c  833d880b450000            CMP dword ptr [DAT_00450b88],0x0  ; DAT_00450b88
0041c663  0f85b7010000              JNZ LAB_0041c820
0041c669  803d7154450064            CMP byte ptr [DAT_00455471],0x64  ; DAT_00455471
0041c670  7517                      JNZ LAB_0041c689
0041c672  8d842434040000            LEA EAX,[ESP + 0x434]
0041c679  50                        PUSH EAX
0041c67a  c6057154450075            MOV byte ptr [DAT_00455471],0x75  ; DAT_00455471
0041c681  e8eaa5ffff                CALL FUN_00416c70  ; FUN_00416c70
0041c686  83c404                    ADD ESP,0x4
LAB_0041c689:
0041c689  803d7054450064            CMP byte ptr [DAT_00455470],0x64  ; DAT_00455470
0041c690  7517                      JNZ LAB_0041c6a9
0041c692  8d8c2434040000            LEA ECX,[ESP + 0x434]
0041c699  51                        PUSH ECX
0041c69a  c6057054450075            MOV byte ptr [DAT_00455470],0x75  ; DAT_00455470
0041c6a1  e8faa5ffff                CALL FUN_00416ca0  ; FUN_00416ca0
0041c6a6  83c404                    ADD ESP,0x4
LAB_0041c6a9:
0041c6a9  803deb53450064            CMP byte ptr [DAT_004553eb],0x64  ; DAT_004553eb
0041c6b0  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
0041c6b6  7523                      JNZ LAB_0041c6db
0041c6b8  85f6                      TEST ESI,ESI
0041c6ba  751f                      JNZ LAB_0041c6db
0041c6bc  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c6c1  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c6c6  c605eb53450075            MOV byte ptr [DAT_004553eb],0x75  ; DAT_004553eb
0041c6cd  e8fea5ffff                CALL FUN_00416cd0  ; FUN_00416cd0
0041c6d2  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
0041c6d8  83c408                    ADD ESP,0x8
LAB_0041c6db:
0041c6db  803de853450064            CMP byte ptr [DAT_004553e8],0x64  ; DAT_004553e8
0041c6e2  7518                      JNZ LAB_0041c6fc
0041c6e4  85f6                      TEST ESI,ESI
0041c6e6  7514                      JNZ LAB_0041c6fc
0041c6e8  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c6ed  c605e853450075            MOV byte ptr [DAT_004553e8],0x75  ; DAT_004553e8
0041c6f4  e8d7a6ffff                CALL FUN_00416dd0  ; FUN_00416dd0
0041c6f9  83c404                    ADD ESP,0x4
LAB_0041c6fc:
0041c6fc  803de953450064            CMP byte ptr [DAT_004553e9],0x64  ; DAT_004553e9
0041c703  7518                      JNZ LAB_0041c71d
0041c705  85f6                      TEST ESI,ESI
0041c707  7514                      JNZ LAB_0041c71d
0041c709  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c70e  c605e953450075            MOV byte ptr [DAT_004553e9],0x75  ; DAT_004553e9
0041c715  e8d6a6ffff                CALL FUN_00416df0  ; FUN_00416df0
0041c71a  83c404                    ADD ESP,0x4
LAB_0041c71d:
0041c71d  803dea53450064            CMP byte ptr [DAT_004553ea],0x64  ; DAT_004553ea
0041c724  7520                      JNZ LAB_0041c746
0041c726  85f6                      TEST ESI,ESI
0041c728  751c                      JNZ LAB_0041c746
0041c72a  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c72f  8d942438040000            LEA EDX,[ESP + 0x438]
0041c736  52                        PUSH EDX
0041c737  c605ea53450075            MOV byte ptr [DAT_004553ea],0x75  ; DAT_004553ea
0041c73e  e8cda6ffff                CALL FUN_00416e10  ; FUN_00416e10
0041c743  83c408                    ADD ESP,0x8
LAB_0041c746:
0041c746  803dec53450064            CMP byte ptr [DAT_004553ec],0x64  ; DAT_004553ec
0041c74d  7520                      JNZ LAB_0041c76f
0041c74f  85f6                      TEST ESI,ESI
0041c751  751c                      JNZ LAB_0041c76f
0041c753  8d842434040000            LEA EAX,[ESP + 0x434]
0041c75a  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c75f  50                        PUSH EAX
0041c760  c605ec53450075            MOV byte ptr [DAT_004553ec],0x75  ; DAT_004553ec
0041c767  e8c4a6ffff                CALL FUN_00416e30  ; FUN_00416e30
0041c76c  83c408                    ADD ESP,0x8
LAB_0041c76f:
0041c76f  803ded53450064            CMP byte ptr [DAT_004553ed],0x64  ; DAT_004553ed
0041c776  7521                      JNZ LAB_0041c799
0041c778  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c77d  8d8c2438040000            LEA ECX,[ESP + 0x438]
0041c784  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c789  51                        PUSH ECX
0041c78a  c605ed53450075            MOV byte ptr [DAT_004553ed],0x75  ; DAT_004553ed
0041c791  e8caa6ffff                CALL FUN_00416e60  ; FUN_00416e60
0041c796  83c40c                    ADD ESP,0xc
LAB_0041c799:
0041c799  803dee53450064            CMP byte ptr [DAT_004553ee],0x64  ; DAT_004553ee
0041c7a0  7521                      JNZ LAB_0041c7c3
0041c7a2  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c7a7  8d942438040000            LEA EDX,[ESP + 0x438]
0041c7ae  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c7b3  52                        PUSH EDX
0041c7b4  c605ee53450075            MOV byte ptr [DAT_004553ee],0x75  ; DAT_004553ee
0041c7bb  e8f0a6ffff                CALL FUN_00416eb0  ; FUN_00416eb0
0041c7c0  83c40c                    ADD ESP,0xc
LAB_0041c7c3:
0041c7c3  803def53450064            CMP byte ptr [DAT_004553ef],0x64  ; DAT_004553ef
0041c7ca  7521                      JNZ LAB_0041c7ed
0041c7cc  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c7d1  8d842438040000            LEA EAX,[ESP + 0x438]
0041c7d8  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c7dd  50                        PUSH EAX
0041c7de  c605ef53450075            MOV byte ptr [DAT_004553ef],0x75  ; DAT_004553ef
0041c7e5  e826a7ffff                CALL FUN_00416f10  ; FUN_00416f10
0041c7ea  83c40c                    ADD ESP,0xc
LAB_0041c7ed:
0041c7ed  803df053450064            CMP byte ptr [DAT_004553f0],0x64  ; DAT_004553f0
0041c7f4  0f8592010000              JNZ LAB_0041c98c
0041c7fa  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c7ff  8d8c2438040000            LEA ECX,[ESP + 0x438]
0041c806  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c80b  51                        PUSH ECX
0041c80c  c605f053450075            MOV byte ptr [DAT_004553f0],0x75  ; DAT_004553f0
0041c813  e848a7ffff                CALL FUN_00416f60  ; FUN_00416f60
0041c818  83c40c                    ADD ESP,0xc
0041c81b  e96c010000                JMP LAB_0041c98c
LAB_0041c820:
0041c820  803deb53450064            CMP byte ptr [DAT_004553eb],0x64  ; DAT_004553eb
0041c827  7519                      JNZ LAB_0041c842
0041c829  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c82e  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c833  e898a4ffff                CALL FUN_00416cd0  ; FUN_00416cd0
0041c838  83c408                    ADD ESP,0x8
0041c83b  8bcb                      MOV ECX,EBX
0041c83d  e82e540100                CALL FUN_00431c70  ; FUN_00431c70
LAB_0041c842:
0041c842  803dec53450064            CMP byte ptr [DAT_004553ec],0x64  ; DAT_004553ec
0041c849  751c                      JNZ LAB_0041c867
0041c84b  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c850  8d942438040000            LEA EDX,[ESP + 0x438]
0041c857  52                        PUSH EDX
0041c858  c605ec53450075            MOV byte ptr [DAT_004553ec],0x75  ; DAT_004553ec
0041c85f  e8cca5ffff                CALL FUN_00416e30  ; FUN_00416e30
0041c864  83c408                    ADD ESP,0x8
LAB_0041c867:
0041c867  f684244904000001          TEST byte ptr [ESP + local_1fb],0x1
0041c86f  7410                      JZ LAB_0041c881
0041c871  8d842434040000            LEA EAX,[ESP + 0x434]
0041c878  50                        PUSH EAX
0041c879  e8f2a3ffff                CALL FUN_00416c70  ; FUN_00416c70
0041c87e  83c404                    ADD ESP,0x4
LAB_0041c881:
0041c881  f684244904000002          TEST byte ptr [ESP + local_1fb],0x2
0041c889  7410                      JZ LAB_0041c89b
0041c88b  8d8c2434040000            LEA ECX,[ESP + 0x434]
0041c892  51                        PUSH ECX
0041c893  e808a4ffff                CALL FUN_00416ca0  ; FUN_00416ca0
0041c898  83c404                    ADD ESP,0x4
LAB_0041c89b:
0041c89b  803de853450064            CMP byte ptr [DAT_004553e8],0x64  ; DAT_004553e8
0041c8a2  7514                      JNZ LAB_0041c8b8
0041c8a4  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c8a9  c605e853450075            MOV byte ptr [DAT_004553e8],0x75  ; DAT_004553e8
0041c8b0  e81ba5ffff                CALL FUN_00416dd0  ; FUN_00416dd0
0041c8b5  83c404                    ADD ESP,0x4
LAB_0041c8b8:
0041c8b8  803de953450064            CMP byte ptr [DAT_004553e9],0x64  ; DAT_004553e9
0041c8bf  7514                      JNZ LAB_0041c8d5
0041c8c1  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c8c6  c605e953450075            MOV byte ptr [DAT_004553e9],0x75  ; DAT_004553e9
0041c8cd  e81ea5ffff                CALL FUN_00416df0  ; FUN_00416df0
0041c8d2  83c404                    ADD ESP,0x4
LAB_0041c8d5:
0041c8d5  8a8c2448040000            MOV CL,byte ptr [ESP + local_1fc]
0041c8dc  f6c104                    TEST CL,0x4
0041c8df  7415                      JZ LAB_0041c8f6
0041c8e1  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c8e6  8d942438040000            LEA EDX,[ESP + 0x438]
0041c8ed  52                        PUSH EDX
0041c8ee  e81da5ffff                CALL FUN_00416e10  ; FUN_00416e10
0041c8f3  83c408                    ADD ESP,0x8
LAB_0041c8f6:
0041c8f6  f6c110                    TEST CL,0x10
0041c8f9  7421                      JZ LAB_0041c91c
0041c8fb  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c900  8d842438040000            LEA EAX,[ESP + 0x438]
0041c907  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c90c  50                        PUSH EAX
0041c90d  e84ea5ffff                CALL FUN_00416e60  ; FUN_00416e60
0041c912  8a8c2454040000            MOV CL,byte ptr [ESP + local_1fc]
0041c919  83c40c                    ADD ESP,0xc
LAB_0041c91c:
0041c91c  f6c120                    TEST CL,0x20
0041c91f  7421                      JZ LAB_0041c942
0041c921  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c926  8d8c2438040000            LEA ECX,[ESP + 0x438]
0041c92d  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c932  51                        PUSH ECX
0041c933  e878a5ffff                CALL FUN_00416eb0  ; FUN_00416eb0
0041c938  8a8c2454040000            MOV CL,byte ptr [ESP + local_1fc]
0041c93f  83c40c                    ADD ESP,0xc
LAB_0041c942:
0041c942  f6c140                    TEST CL,0x40
0041c945  7421                      JZ LAB_0041c968
0041c947  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c94c  8d942438040000            LEA EDX,[ESP + 0x438]
0041c953  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c958  52                        PUSH EDX
0041c959  e8b2a5ffff                CALL FUN_00416f10  ; FUN_00416f10
0041c95e  8a8c2454040000            MOV CL,byte ptr [ESP + local_1fc]
0041c965  83c40c                    ADD ESP,0xc
LAB_0041c968:
0041c968  84c9                      TEST CL,CL
0041c96a  791a                      JNS LAB_0041c986
0041c96c  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041c971  8d842438040000            LEA EAX,[ESP + 0x438]
0041c978  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041c97d  50                        PUSH EAX
0041c97e  e8dda5ffff                CALL FUN_00416f60  ; FUN_00416f60
0041c983  83c40c                    ADD ESP,0xc
LAB_0041c986:
0041c986  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
LAB_0041c98c:
0041c98c  803daff1440001            CMP byte ptr [DAT_0044f1af],0x1  ; DAT_0044f1af
0041c993  0f8561050000              JNZ LAB_0041cefa
0041c999  803d7154450064            CMP byte ptr [DAT_00455471],0x64  ; DAT_00455471
0041c9a0  750e                      JNZ LAB_0041c9b0
0041c9a2  800d4cd0440008            OR byte ptr [DAT_0044d04c],0x8  ; DAT_0044d04c
0041c9a9  c6057154450075            MOV byte ptr [DAT_00455471],0x75  ; DAT_00455471
LAB_0041c9b0:
0041c9b0  803d7054450064            CMP byte ptr [DAT_00455470],0x64  ; DAT_00455470
0041c9b7  750e                      JNZ LAB_0041c9c7
0041c9b9  800d4cd0440010            OR byte ptr [DAT_0044d04c],0x10  ; DAT_0044d04c
0041c9c0  c6057054450075            MOV byte ptr [DAT_00455470],0x75  ; DAT_00455470
LAB_0041c9c7:
0041c9c7  803de853450064            CMP byte ptr [DAT_004553e8],0x64  ; DAT_004553e8
0041c9ce  7512                      JNZ LAB_0041c9e2
0041c9d0  85f6                      TEST ESI,ESI
0041c9d2  750e                      JNZ LAB_0041c9e2
0041c9d4  800d4ad0440002            OR byte ptr [DAT_0044d04a],0x2  ; DAT_0044d04a
0041c9db  c605e853450075            MOV byte ptr [DAT_004553e8],0x75  ; DAT_004553e8
LAB_0041c9e2:
0041c9e2  803de953450064            CMP byte ptr [DAT_004553e9],0x64  ; DAT_004553e9
0041c9e9  7512                      JNZ LAB_0041c9fd
0041c9eb  85f6                      TEST ESI,ESI
0041c9ed  750e                      JNZ LAB_0041c9fd
0041c9ef  800d4ad0440040            OR byte ptr [DAT_0044d04a],0x40  ; DAT_0044d04a
0041c9f6  c605e953450075            MOV byte ptr [DAT_004553e9],0x75  ; DAT_004553e9
LAB_0041c9fd:
0041c9fd  803dea53450064            CMP byte ptr [DAT_004553ea],0x64  ; DAT_004553ea
0041ca04  7512                      JNZ LAB_0041ca18
0041ca06  85f6                      TEST ESI,ESI
0041ca08  750e                      JNZ LAB_0041ca18
0041ca0a  800d4cd0440002            OR byte ptr [DAT_0044d04c],0x2  ; DAT_0044d04c
0041ca11  c605ea53450075            MOV byte ptr [DAT_004553ea],0x75  ; DAT_004553ea
LAB_0041ca18:
0041ca18  803deb53450064            CMP byte ptr [DAT_004553eb],0x64  ; DAT_004553eb
0041ca1f  7512                      JNZ LAB_0041ca33
0041ca21  85f6                      TEST ESI,ESI
0041ca23  750e                      JNZ LAB_0041ca33
0041ca25  800d4ad0440004            OR byte ptr [DAT_0044d04a],0x4  ; DAT_0044d04a
0041ca2c  c605eb53450075            MOV byte ptr [DAT_004553eb],0x75  ; DAT_004553eb
LAB_0041ca33:
0041ca33  803dec53450064            CMP byte ptr [DAT_004553ec],0x64  ; DAT_004553ec
0041ca3a  7512                      JNZ LAB_0041ca4e
0041ca3c  85f6                      TEST ESI,ESI
0041ca3e  750e                      JNZ LAB_0041ca4e
0041ca40  800d4ad0440008            OR byte ptr [DAT_0044d04a],0x8  ; DAT_0044d04a
0041ca47  c605ec53450075            MOV byte ptr [DAT_004553ec],0x75  ; DAT_004553ec
LAB_0041ca4e:
0041ca4e  803ded53450064            CMP byte ptr [DAT_004553ed],0x64  ; DAT_004553ed
0041ca55  7512                      JNZ LAB_0041ca69
0041ca57  85f6                      TEST ESI,ESI
0041ca59  750e                      JNZ LAB_0041ca69
0041ca5b  800d4ad0440010            OR byte ptr [DAT_0044d04a],0x10  ; DAT_0044d04a
0041ca62  c605ed53450075            MOV byte ptr [DAT_004553ed],0x75  ; DAT_004553ed
LAB_0041ca69:
0041ca69  803dee53450064            CMP byte ptr [DAT_004553ee],0x64  ; DAT_004553ee
0041ca70  7512                      JNZ LAB_0041ca84
0041ca72  85f6                      TEST ESI,ESI
0041ca74  750e                      JNZ LAB_0041ca84
0041ca76  800d4ad0440020            OR byte ptr [DAT_0044d04a],0x20  ; DAT_0044d04a
0041ca7d  c605ee53450075            MOV byte ptr [DAT_004553ee],0x75  ; DAT_004553ee
LAB_0041ca84:
0041ca84  803def53450064            CMP byte ptr [DAT_004553ef],0x64  ; DAT_004553ef
0041ca8b  7512                      JNZ LAB_0041ca9f
0041ca8d  85f6                      TEST ESI,ESI
0041ca8f  750e                      JNZ LAB_0041ca9f
0041ca91  800d4cd0440004            OR byte ptr [DAT_0044d04c],0x4  ; DAT_0044d04c
0041ca98  c605ef53450075            MOV byte ptr [DAT_004553ef],0x75  ; DAT_004553ef
LAB_0041ca9f:
0041ca9f  803df053450064            CMP byte ptr [DAT_004553f0],0x64  ; DAT_004553f0
0041caa6  7512                      JNZ LAB_0041caba
0041caa8  85f6                      TEST ESI,ESI
0041caaa  750e                      JNZ LAB_0041caba
0041caac  800d4ad0440080            OR byte ptr [DAT_0044d04a],0x80  ; DAT_0044d04a
0041cab3  c605f053450075            MOV byte ptr [DAT_004553f0],0x75  ; DAT_004553f0
LAB_0041caba:
0041caba  33c9                      XOR ECX,ECX
0041cabc  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
0041cac2  8d5305                    LEA EDX,[EBX + 0x5]
0041cac5  8d8398010000              LEA EAX,[EBX + 0x198]
0041cacb  8d7904                    LEA EDI,[ECX + 0x4]
0041cace  8bff                      MOV EDI,EDI
LAB_0041cad0:
0041cad0  807aff01                  CMP byte ptr [EDX + -0x1],0x1
0041cad4  750f                      JNZ LAB_0041cae5
0041cad6  8b70fc                    MOV ESI,dword ptr [EAX + -0x4]
0041cad9  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041cadf  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041cae5:
0041cae5  803a01                    CMP byte ptr [EDX],0x1
0041cae8  750e                      JNZ LAB_0041caf8
0041caea  8b30                      MOV ESI,dword ptr [EAX]
0041caec  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041caf2  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041caf8:
0041caf8  807a0101                  CMP byte ptr [EDX + 0x1],0x1
0041cafc  750f                      JNZ LAB_0041cb0d
0041cafe  8b7004                    MOV ESI,dword ptr [EAX + 0x4]
0041cb01  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041cb07  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041cb0d:
0041cb0d  807a0201                  CMP byte ptr [EDX + 0x2],0x1
0041cb11  750f                      JNZ LAB_0041cb22
0041cb13  8b7008                    MOV ESI,dword ptr [EAX + 0x8]
0041cb16  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041cb1c  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041cb22:
0041cb22  807a0301                  CMP byte ptr [EDX + 0x3],0x1
0041cb26  750f                      JNZ LAB_0041cb37
0041cb28  8b700c                    MOV ESI,dword ptr [EAX + 0xc]
0041cb2b  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041cb31  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041cb37:
0041cb37  83c014                    ADD EAX,0x14
0041cb3a  83c205                    ADD EDX,0x5
0041cb3d  83ef01                    SUB EDI,0x1
0041cb40  758e                      JNZ LAB_0041cad0
0041cb42  b81f85eb51                MOV EAX,0x51eb851f
0041cb47  f7e9                      IMUL ECX
0041cb49  c1fa05                    SAR EDX,0x5
0041cb4c  8bc2                      MOV EAX,EDX
0041cb4e  c1e81f                    SHR EAX,0x1f
0041cb51  03c2                      ADD EAX,EDX
0041cb53  6bc064                    IMUL EAX,EAX,0x64
0041cb56  ba01000000                MOV EDX,0x1
0041cb5b  2bd0                      SUB EDX,EAX
0041cb5d  a1f00b4500                MOV EAX,[DAT_00450bf0]  ; DAT_00450bf0
0041cb62  03ca                      ADD ECX,EDX
0041cb64  83c001                    ADD EAX,0x1
0041cb67  99                        CDQ
0041cb68  be32000000                MOV ESI,0x32
0041cb6d  f7fe                      IDIV ESI
0041cb6f  a03cd04400                MOV AL,[DAT_0044d03c]  ; DAT_0044d03c
0041cb74  a24bd04400                MOV [DAT_0044d04b],AL  ; DAT_0044d04b
0041cb79  a120f64400                MOV EAX,[DAT_0044f620]  ; DAT_0044f620
0041cb7e  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
0041cb84  880d4dd04400              MOV byte ptr [DAT_0044d04d],CL  ; DAT_0044d04d
0041cb8a  8bc8                      MOV ECX,EAX
0041cb8c  81e1ff000080              AND ECX,0x800000ff
0041cb92  8915f00b4500              MOV dword ptr [DAT_00450bf0],EDX  ; DAT_00450bf0
0041cb98  881549d04400              MOV byte ptr [DAT_0044d049],DL  ; DAT_0044d049
0041cb9e  7908                      JNS LAB_0041cba8
0041cba0  49                        DEC ECX
0041cba1  81c900ffffff              OR ECX,0xffffff00
0041cba7  41                        INC ECX
LAB_0041cba8:
0041cba8  99                        CDQ
0041cba9  81e2ff000000              AND EDX,0xff
0041cbaf  03c2                      ADD EAX,EDX
0041cbb1  c1f808                    SAR EAX,0x8
0041cbb4  25ff000080                AND EAX,0x800000ff
0041cbb9  880d4ed04400              MOV byte ptr [DAT_0044d04e],CL  ; DAT_0044d04e
0041cbbf  7907                      JNS LAB_0041cbc8
0041cbc1  48                        DEC EAX
0041cbc2  0d00ffffff                OR EAX,0xffffff00
0041cbc7  40                        INC EAX
LAB_0041cbc8:
0041cbc8  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
0041cbce  6a00                      PUSH 0x0
0041cbd0  6a16                      PUSH 0x16
0041cbd2  6840d04400                PUSH DAT_0044d040  ; DAT_0044d040
0041cbd7  52                        PUSH EDX
0041cbd8  a24fd04400                MOV [DAT_0044d04f],AL  ; DAT_0044d04f
0041cbdd  e8ea270200                CALL send  ; send
0041cbe2  a16cf44400                MOV EAX,[DAT_0044f46c]  ; DAT_0044f46c
0041cbe7  6a00                      PUSH 0x0
0041cbe9  6a16                      PUSH 0x16
0041cbeb  6898f14400                PUSH DAT_0044f198  ; DAT_0044f198
0041cbf0  50                        PUSH EAX
0041cbf1  e8d0270200                CALL recv  ; recv
0041cbf6  83f816                    CMP EAX,0x16
0041cbf9  8bf8                      MOV EDI,EAX
0041cbfb  732a                      JNC LAB_0041cc27
0041cbfd  8d4900                    LEA ECX,[ECX]
LAB_0041cc00:
0041cc00  85c0                      TEST EAX,EAX
0041cc02  7e23                      JLE LAB_0041cc27
0041cc04  a16cf44400                MOV EAX,[DAT_0044f46c]  ; DAT_0044f46c
0041cc09  6a00                      PUSH 0x0
0041cc0b  b916000000                MOV ECX,0x16
0041cc10  2bcf                      SUB ECX,EDI
0041cc12  51                        PUSH ECX
0041cc13  8d9798f14400              LEA EDX,[EDI + DAT_0044f198]  ; DAT_0044f198
0041cc19  52                        PUSH EDX
0041cc1a  50                        PUSH EAX
0041cc1b  e8a6270200                CALL recv  ; recv
0041cc20  03f8                      ADD EDI,EAX
0041cc22  83ff16                    CMP EDI,0x16
0041cc25  72d9                      JC LAB_0041cc00
LAB_0041cc27:
0041cc27  0fbe0da1f14400            MOVSX ECX,byte ptr [DAT_0044f1a1]  ; DAT_0044f1a1
0041cc2e  3b0df00b4500              CMP ECX,dword ptr [DAT_00450bf0]  ; DAT_00450bf0
0041cc34  8b3dc8714400              MOV EDI,dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0041cc3a  7436                      JZ LAB_0041cc72
0041cc3c  6a00                      PUSH 0x0
0041cc3e  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041cc43  68b4934400                PUSH s_Connection_Lost!_004493b4  ; s_Connection_Lost!_004493b4, str="Connection Lost!"
0041cc48  6a00                      PUSH 0x0
0041cc4a  ffd7                      CALL EDI
0041cc4c  e85f4dfeff                CALL FUN_004019b0  ; FUN_004019b0
0041cc51  e8da50feff                CALL FUN_00401d30  ; FUN_00401d30
0041cc56  e845060200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041cc5b  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041cc61  8b35ec714400              MOV ESI,dword ptr [PTR_PostMessageA_004471ec]  ; PTR_PostMessageA_004471ec
0041cc67  6a00                      PUSH 0x0
0041cc69  6a00                      PUSH 0x0
0041cc6b  6a10                      PUSH 0x10
0041cc6d  52                        PUSH EDX
0041cc6e  ffd6                      CALL ESI
0041cc70  eb06                      JMP LAB_0041cc78
LAB_0041cc72:
0041cc72  8b35ec714400              MOV ESI,dword ptr [PTR_PostMessageA_004471ec]  ; PTR_PostMessageA_004471ec
LAB_0041cc78:
0041cc78  0fbe05a3f14400            MOVSX EAX,byte ptr [DAT_0044f1a3]  ; DAT_0044f1a3
0041cc7f  3b053cd04400              CMP EAX,dword ptr [DAT_0044d03c]  ; DAT_0044d03c
0041cc85  742e                      JZ LAB_0041ccb5
0041cc87  6a00                      PUSH 0x0
0041cc89  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041cc8e  689c934400                PUSH s_Version_not_matched!_0044939c  ; s_Version_not_matched!_0044939c, str="Version not matched! "
0041cc93  6a00                      PUSH 0x0
0041cc95  ffd7                      CALL EDI
0041cc97  e8144dfeff                CALL FUN_004019b0  ; FUN_004019b0
0041cc9c  e88f50feff                CALL FUN_00401d30  ; FUN_00401d30
0041cca1  e8fa050200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041cca6  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041ccac  6a00                      PUSH 0x0
0041ccae  6a00                      PUSH 0x0
0041ccb0  6a10                      PUSH 0x10
0041ccb2  51                        PUSH ECX
0041ccb3  ffd6                      CALL ESI
LAB_0041ccb5:
0041ccb5  0fbe15a5f14400            MOVSX EDX,byte ptr [DAT_0044f1a5]  ; DAT_0044f1a5
0041ccbc  3b15f40b4500              CMP EDX,dword ptr [DAT_00450bf4]  ; DAT_00450bf4
0041ccc2  742d                      JZ LAB_0041ccf1
0041ccc4  6a00                      PUSH 0x0
0041ccc6  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041cccb  6884934400                PUSH s_Synchronisation_Error!_00449384  ; s_Synchronisation_Error!_00449384, str="Synchronisation Error!"
0041ccd0  6a00                      PUSH 0x0
0041ccd2  ffd7                      CALL EDI
0041ccd4  e8d74cfeff                CALL FUN_004019b0  ; FUN_004019b0
0041ccd9  e85250feff                CALL FUN_00401d30  ; FUN_00401d30
0041ccde  e8bd050200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041cce3  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
0041cce8  6a00                      PUSH 0x0
0041ccea  6a00                      PUSH 0x0
0041ccec  6a10                      PUSH 0x10
0041ccee  50                        PUSH EAX
0041ccef  ffd6                      CALL ESI
LAB_0041ccf1:
0041ccf1  a120f64400                MOV EAX,[DAT_0044f620]  ; DAT_0044f620
0041ccf6  8bc8                      MOV ECX,EAX
0041ccf8  81e1ff000080              AND ECX,0x800000ff
0041ccfe  7908                      JNS LAB_0041cd08
0041cd00  49                        DEC ECX
0041cd01  81c900ffffff              OR ECX,0xffffff00
0041cd07  41                        INC ECX
LAB_0041cd08:
0041cd08  380da6f14400              CMP byte ptr [DAT_0044f1a6],CL  ; DAT_0044f1a6
0041cd0e  7522                      JNZ LAB_0041cd32
0041cd10  99                        CDQ
0041cd11  81e2ff000000              AND EDX,0xff
0041cd17  03c2                      ADD EAX,EDX
0041cd19  c1f808                    SAR EAX,0x8
0041cd1c  25ff000080                AND EAX,0x800000ff
0041cd21  7907                      JNS LAB_0041cd2a
0041cd23  48                        DEC EAX
0041cd24  0d00ffffff                OR EAX,0xffffff00
0041cd29  40                        INC EAX
LAB_0041cd2a:
0041cd2a  3805a7f14400              CMP byte ptr [DAT_0044f1a7],AL  ; DAT_0044f1a7
0041cd30  742e                      JZ LAB_0041cd60
LAB_0041cd32:
0041cd32  6a00                      PUSH 0x0
0041cd34  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041cd39  6840934400                PUSH s_Data_Error!_You_and_your_opponen_00449340  ; s_Data_Error!_You_and_your_opponen_00449340, str="Data Error! You and your opponent have different set of data files."
0041cd3e  6a00                      PUSH 0x0
0041cd40  ffd7                      CALL EDI
0041cd42  e8694cfeff                CALL FUN_004019b0  ; FUN_004019b0
0041cd47  e8e44ffeff                CALL FUN_00401d30  ; FUN_00401d30
0041cd4c  e84f050200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041cd51  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041cd57  6a00                      PUSH 0x0
0041cd59  6a00                      PUSH 0x0
0041cd5b  6a10                      PUSH 0x10
0041cd5d  52                        PUSH EDX
0041cd5e  ffd6                      CALL ESI
LAB_0041cd60:
0041cd60  8a0da2f14400              MOV CL,byte ptr [DAT_0044f1a2]  ; DAT_0044f1a2
0041cd66  f6c102                    TEST CL,0x2
0041cd69  8a154ad04400              MOV DL,byte ptr [DAT_0044d04a]  ; DAT_0044d04a
0041cd6f  7505                      JNZ LAB_0041cd76
0041cd71  f6c202                    TEST DL,0x2
0041cd74  740d                      JZ LAB_0041cd83
LAB_0041cd76:
0041cd76  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041cd7b  e850a0ffff                CALL FUN_00416dd0  ; FUN_00416dd0
0041cd80  83c404                    ADD ESP,0x4
LAB_0041cd83:
0041cd83  f6c140                    TEST CL,0x40
0041cd86  7505                      JNZ LAB_0041cd8d
0041cd88  f6c240                    TEST DL,0x40
0041cd8b  740d                      JZ LAB_0041cd9a
LAB_0041cd8d:
0041cd8d  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041cd92  e859a0ffff                CALL FUN_00416df0  ; FUN_00416df0
0041cd97  83c404                    ADD ESP,0x4
LAB_0041cd9a:
0041cd9a  f6c104                    TEST CL,0x4
0041cd9d  7505                      JNZ LAB_0041cda4
0041cd9f  f6c204                    TEST DL,0x4
0041cda2  7412                      JZ LAB_0041cdb6
LAB_0041cda4:
0041cda4  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041cda9  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041cdae  e81d9fffff                CALL FUN_00416cd0  ; FUN_00416cd0
0041cdb3  83c408                    ADD ESP,0x8
LAB_0041cdb6:
0041cdb6  f605a2f1440008            TEST byte ptr [DAT_0044f1a2],0x8  ; DAT_0044f1a2
0041cdbd  7509                      JNZ LAB_0041cdc8
0041cdbf  f6054ad0440008            TEST byte ptr [DAT_0044d04a],0x8  ; DAT_0044d04a
0041cdc6  7415                      JZ LAB_0041cddd
LAB_0041cdc8:
0041cdc8  8d842434040000            LEA EAX,[ESP + 0x434]
0041cdcf  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041cdd4  50                        PUSH EAX
0041cdd5  e856a0ffff                CALL FUN_00416e30  ; FUN_00416e30
0041cdda  83c408                    ADD ESP,0x8
LAB_0041cddd:
0041cddd  8a0da4f14400              MOV CL,byte ptr [DAT_0044f1a4]  ; DAT_0044f1a4
0041cde3  f6c102                    TEST CL,0x2
0041cde6  8a154cd04400              MOV DL,byte ptr [DAT_0044d04c]  ; DAT_0044d04c
0041cdec  7505                      JNZ LAB_0041cdf3
0041cdee  f6c202                    TEST DL,0x2
0041cdf1  7415                      JZ LAB_0041ce08
LAB_0041cdf3:
0041cdf3  8d842434040000            LEA EAX,[ESP + 0x434]
0041cdfa  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041cdff  50                        PUSH EAX
0041ce00  e80ba0ffff                CALL FUN_00416e10  ; FUN_00416e10
0041ce05  83c408                    ADD ESP,0x8
LAB_0041ce08:
0041ce08  f6c108                    TEST CL,0x8
0041ce0b  7505                      JNZ LAB_0041ce12
0041ce0d  f6c208                    TEST DL,0x8
0041ce10  7410                      JZ LAB_0041ce22
LAB_0041ce12:
0041ce12  8d8c2434040000            LEA ECX,[ESP + 0x434]
0041ce19  51                        PUSH ECX
0041ce1a  e8519effff                CALL FUN_00416c70  ; FUN_00416c70
0041ce1f  83c404                    ADD ESP,0x4
LAB_0041ce22:
0041ce22  f605a4f1440010            TEST byte ptr [DAT_0044f1a4],0x10  ; DAT_0044f1a4
0041ce29  7509                      JNZ LAB_0041ce34
0041ce2b  f6054cd0440010            TEST byte ptr [DAT_0044d04c],0x10  ; DAT_0044d04c
0041ce32  7410                      JZ LAB_0041ce44
LAB_0041ce34:
0041ce34  8d942434040000            LEA EDX,[ESP + 0x434]
0041ce3b  52                        PUSH EDX
0041ce3c  e85f9effff                CALL FUN_00416ca0  ; FUN_00416ca0
0041ce41  83c404                    ADD ESP,0x4
LAB_0041ce44:
0041ce44  f605a2f1440010            TEST byte ptr [DAT_0044f1a2],0x10  ; DAT_0044f1a2
0041ce4b  7509                      JNZ LAB_0041ce56
0041ce4d  f6054ad0440010            TEST byte ptr [DAT_0044d04a],0x10  ; DAT_0044d04a
0041ce54  741a                      JZ LAB_0041ce70
LAB_0041ce56:
0041ce56  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041ce5b  8d842438040000            LEA EAX,[ESP + 0x438]
0041ce62  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041ce67  50                        PUSH EAX
0041ce68  e8f39fffff                CALL FUN_00416e60  ; FUN_00416e60
0041ce6d  83c40c                    ADD ESP,0xc
LAB_0041ce70:
0041ce70  f605a2f1440020            TEST byte ptr [DAT_0044f1a2],0x20  ; DAT_0044f1a2
0041ce77  7509                      JNZ LAB_0041ce82
0041ce79  f6054ad0440020            TEST byte ptr [DAT_0044d04a],0x20  ; DAT_0044d04a
0041ce80  741a                      JZ LAB_0041ce9c
LAB_0041ce82:
0041ce82  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041ce87  8d8c2438040000            LEA ECX,[ESP + 0x438]
0041ce8e  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041ce93  51                        PUSH ECX
0041ce94  e817a0ffff                CALL FUN_00416eb0  ; FUN_00416eb0
0041ce99  83c40c                    ADD ESP,0xc
LAB_0041ce9c:
0041ce9c  f605a4f1440004            TEST byte ptr [DAT_0044f1a4],0x4  ; DAT_0044f1a4
0041cea3  7509                      JNZ LAB_0041ceae
0041cea5  f6054cd0440004            TEST byte ptr [DAT_0044d04c],0x4  ; DAT_0044d04c
0041ceac  741a                      JZ LAB_0041cec8
LAB_0041ceae:
0041ceae  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041ceb3  8d942438040000            LEA EDX,[ESP + 0x438]
0041ceba  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041cebf  52                        PUSH EDX
0041cec0  e84ba0ffff                CALL FUN_00416f10  ; FUN_00416f10
0041cec5  83c40c                    ADD ESP,0xc
LAB_0041cec8:
0041cec8  f605a2f1440080            TEST byte ptr [DAT_0044f1a2],0x80  ; DAT_0044f1a2
0041cecf  7509                      JNZ LAB_0041ceda
0041ced1  f6054ad0440080            TEST byte ptr [DAT_0044d04a],0x80  ; DAT_0044d04a
0041ced8  741a                      JZ LAB_0041cef4
LAB_0041ceda:
0041ceda  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041cedf  8d842438040000            LEA EAX,[ESP + 0x438]
0041cee6  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041ceeb  50                        PUSH EAX
0041ceec  e86fa0ffff                CALL FUN_00416f60  ; FUN_00416f60
0041cef1  83c40c                    ADD ESP,0xc
LAB_0041cef4:
0041cef4  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
LAB_0041cefa:
0041cefa  803daff1440002            CMP byte ptr [DAT_0044f1af],0x2  ; DAT_0044f1af
0041cf01  0f8568050000              JNZ LAB_0041d46f
0041cf07  803d7154450064            CMP byte ptr [DAT_00455471],0x64  ; DAT_00455471
0041cf0e  750e                      JNZ LAB_0041cf1e
0041cf10  800d4cd0440008            OR byte ptr [DAT_0044d04c],0x8  ; DAT_0044d04c
0041cf17  c6057154450075            MOV byte ptr [DAT_00455471],0x75  ; DAT_00455471
LAB_0041cf1e:
0041cf1e  803d7054450064            CMP byte ptr [DAT_00455470],0x64  ; DAT_00455470
0041cf25  750e                      JNZ LAB_0041cf35
0041cf27  800d4cd0440010            OR byte ptr [DAT_0044d04c],0x10  ; DAT_0044d04c
0041cf2e  c6057054450075            MOV byte ptr [DAT_00455470],0x75  ; DAT_00455470
LAB_0041cf35:
0041cf35  803de853450064            CMP byte ptr [DAT_004553e8],0x64  ; DAT_004553e8
0041cf3c  7512                      JNZ LAB_0041cf50
0041cf3e  85f6                      TEST ESI,ESI
0041cf40  750e                      JNZ LAB_0041cf50
0041cf42  800d4ad0440002            OR byte ptr [DAT_0044d04a],0x2  ; DAT_0044d04a
0041cf49  c605e853450075            MOV byte ptr [DAT_004553e8],0x75  ; DAT_004553e8
LAB_0041cf50:
0041cf50  803de953450064            CMP byte ptr [DAT_004553e9],0x64  ; DAT_004553e9
0041cf57  7512                      JNZ LAB_0041cf6b
0041cf59  85f6                      TEST ESI,ESI
0041cf5b  750e                      JNZ LAB_0041cf6b
0041cf5d  800d4ad0440040            OR byte ptr [DAT_0044d04a],0x40  ; DAT_0044d04a
0041cf64  c605e953450075            MOV byte ptr [DAT_004553e9],0x75  ; DAT_004553e9
LAB_0041cf6b:
0041cf6b  803dea53450064            CMP byte ptr [DAT_004553ea],0x64  ; DAT_004553ea
0041cf72  7512                      JNZ LAB_0041cf86
0041cf74  85f6                      TEST ESI,ESI
0041cf76  750e                      JNZ LAB_0041cf86
0041cf78  800d4cd0440002            OR byte ptr [DAT_0044d04c],0x2  ; DAT_0044d04c
0041cf7f  c605ea53450075            MOV byte ptr [DAT_004553ea],0x75  ; DAT_004553ea
LAB_0041cf86:
0041cf86  803deb53450064            CMP byte ptr [DAT_004553eb],0x64  ; DAT_004553eb
0041cf8d  7512                      JNZ LAB_0041cfa1
0041cf8f  85f6                      TEST ESI,ESI
0041cf91  750e                      JNZ LAB_0041cfa1
0041cf93  800d4ad0440004            OR byte ptr [DAT_0044d04a],0x4  ; DAT_0044d04a
0041cf9a  c605eb53450075            MOV byte ptr [DAT_004553eb],0x75  ; DAT_004553eb
LAB_0041cfa1:
0041cfa1  803dec53450064            CMP byte ptr [DAT_004553ec],0x64  ; DAT_004553ec
0041cfa8  7512                      JNZ LAB_0041cfbc
0041cfaa  85f6                      TEST ESI,ESI
0041cfac  750e                      JNZ LAB_0041cfbc
0041cfae  800d4ad0440008            OR byte ptr [DAT_0044d04a],0x8  ; DAT_0044d04a
0041cfb5  c605ec53450075            MOV byte ptr [DAT_004553ec],0x75  ; DAT_004553ec
LAB_0041cfbc:
0041cfbc  803ded53450064            CMP byte ptr [DAT_004553ed],0x64  ; DAT_004553ed
0041cfc3  7512                      JNZ LAB_0041cfd7
0041cfc5  85f6                      TEST ESI,ESI
0041cfc7  750e                      JNZ LAB_0041cfd7
0041cfc9  800d4ad0440010            OR byte ptr [DAT_0044d04a],0x10  ; DAT_0044d04a
0041cfd0  c605ed53450075            MOV byte ptr [DAT_004553ed],0x75  ; DAT_004553ed
LAB_0041cfd7:
0041cfd7  803dee53450064            CMP byte ptr [DAT_004553ee],0x64  ; DAT_004553ee
0041cfde  7512                      JNZ LAB_0041cff2
0041cfe0  85f6                      TEST ESI,ESI
0041cfe2  750e                      JNZ LAB_0041cff2
0041cfe4  800d4ad0440020            OR byte ptr [DAT_0044d04a],0x20  ; DAT_0044d04a
0041cfeb  c605ee53450075            MOV byte ptr [DAT_004553ee],0x75  ; DAT_004553ee
LAB_0041cff2:
0041cff2  803def53450064            CMP byte ptr [DAT_004553ef],0x64  ; DAT_004553ef
0041cff9  7512                      JNZ LAB_0041d00d
0041cffb  85f6                      TEST ESI,ESI
0041cffd  750e                      JNZ LAB_0041d00d
0041cfff  800d4cd0440004            OR byte ptr [DAT_0044d04c],0x4  ; DAT_0044d04c
0041d006  c605ef53450075            MOV byte ptr [DAT_004553ef],0x75  ; DAT_004553ef
LAB_0041d00d:
0041d00d  803df053450064            CMP byte ptr [DAT_004553f0],0x64  ; DAT_004553f0
0041d014  7512                      JNZ LAB_0041d028
0041d016  85f6                      TEST ESI,ESI
0041d018  750e                      JNZ LAB_0041d028
0041d01a  800d4ad0440080            OR byte ptr [DAT_0044d04a],0x80  ; DAT_0044d04a
0041d021  c605f053450075            MOV byte ptr [DAT_004553f0],0x75  ; DAT_004553f0
LAB_0041d028:
0041d028  33c9                      XOR ECX,ECX
0041d02a  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
0041d030  8d5305                    LEA EDX,[EBX + 0x5]
0041d033  8d8398010000              LEA EAX,[EBX + 0x198]
0041d039  8d7904                    LEA EDI,[ECX + 0x4]
0041d03c  8d642400                  LEA ESP,[ESP]
LAB_0041d040:
0041d040  807aff01                  CMP byte ptr [EDX + -0x1],0x1
0041d044  750f                      JNZ LAB_0041d055
0041d046  8b70fc                    MOV ESI,dword ptr [EAX + -0x4]
0041d049  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041d04f  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041d055:
0041d055  803a01                    CMP byte ptr [EDX],0x1
0041d058  750e                      JNZ LAB_0041d068
0041d05a  8b30                      MOV ESI,dword ptr [EAX]
0041d05c  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041d062  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041d068:
0041d068  807a0101                  CMP byte ptr [EDX + 0x1],0x1
0041d06c  750f                      JNZ LAB_0041d07d
0041d06e  8b7004                    MOV ESI,dword ptr [EAX + 0x4]
0041d071  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041d077  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041d07d:
0041d07d  807a0201                  CMP byte ptr [EDX + 0x2],0x1
0041d081  750f                      JNZ LAB_0041d092
0041d083  8b7008                    MOV ESI,dword ptr [EAX + 0x8]
0041d086  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041d08c  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041d092:
0041d092  807a0301                  CMP byte ptr [EDX + 0x3],0x1
0041d096  750f                      JNZ LAB_0041d0a7
0041d098  8b700c                    MOV ESI,dword ptr [EAX + 0xc]
0041d09b  038efc020000              ADD ECX,dword ptr [ESI + 0x2fc]
0041d0a1  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
LAB_0041d0a7:
0041d0a7  83c014                    ADD EAX,0x14
0041d0aa  83c205                    ADD EDX,0x5
0041d0ad  83ef01                    SUB EDI,0x1
0041d0b0  758e                      JNZ LAB_0041d040
0041d0b2  b81f85eb51                MOV EAX,0x51eb851f
0041d0b7  f7e9                      IMUL ECX
0041d0b9  c1fa05                    SAR EDX,0x5
0041d0bc  8bc2                      MOV EAX,EDX
0041d0be  c1e81f                    SHR EAX,0x1f
0041d0c1  03c2                      ADD EAX,EDX
0041d0c3  6bc064                    IMUL EAX,EAX,0x64
0041d0c6  ba01000000                MOV EDX,0x1
0041d0cb  2bd0                      SUB EDX,EAX
0041d0cd  a1f00b4500                MOV EAX,[DAT_00450bf0]  ; DAT_00450bf0
0041d0d2  03ca                      ADD ECX,EDX
0041d0d4  83c001                    ADD EAX,0x1
0041d0d7  99                        CDQ
0041d0d8  be32000000                MOV ESI,0x32
0041d0dd  f7fe                      IDIV ESI
0041d0df  a03cd04400                MOV AL,[DAT_0044d03c]  ; DAT_0044d03c
0041d0e4  a24bd04400                MOV [DAT_0044d04b],AL  ; DAT_0044d04b
0041d0e9  a120f64400                MOV EAX,[DAT_0044f620]  ; DAT_0044f620
0041d0ee  890df40b4500              MOV dword ptr [DAT_00450bf4],ECX  ; DAT_00450bf4
0041d0f4  880d4dd04400              MOV byte ptr [DAT_0044d04d],CL  ; DAT_0044d04d
0041d0fa  8bc8                      MOV ECX,EAX
0041d0fc  81e1ff000080              AND ECX,0x800000ff
0041d102  8915f00b4500              MOV dword ptr [DAT_00450bf0],EDX  ; DAT_00450bf0
0041d108  881549d04400              MOV byte ptr [DAT_0044d049],DL  ; DAT_0044d049
0041d10e  7908                      JNS LAB_0041d118
0041d110  49                        DEC ECX
0041d111  81c900ffffff              OR ECX,0xffffff00
0041d117  41                        INC ECX
LAB_0041d118:
0041d118  99                        CDQ
0041d119  81e2ff000000              AND EDX,0xff
0041d11f  03c2                      ADD EAX,EDX
0041d121  c1f808                    SAR EAX,0x8
0041d124  25ff000080                AND EAX,0x800000ff
0041d129  880d4ed04400              MOV byte ptr [DAT_0044d04e],CL  ; DAT_0044d04e
0041d12f  7907                      JNS LAB_0041d138
0041d131  48                        DEC EAX
0041d132  0d00ffffff                OR EAX,0xffffff00
0041d137  40                        INC EAX
LAB_0041d138:
0041d138  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
0041d13e  6a00                      PUSH 0x0
0041d140  6a16                      PUSH 0x16
0041d142  6898f14400                PUSH DAT_0044f198  ; DAT_0044f198
0041d147  52                        PUSH EDX
0041d148  a24fd04400                MOV [DAT_0044d04f],AL  ; DAT_0044d04f
0041d14d  e874220200                CALL recv  ; recv
0041d152  83f816                    CMP EAX,0x16
0041d155  8bf8                      MOV EDI,EAX
0041d157  732f                      JNC LAB_0041d188
0041d159  8da42400000000            LEA ESP,[ESP]
LAB_0041d160:
0041d160  85c0                      TEST EAX,EAX
0041d162  7e24                      JLE LAB_0041d188
0041d164  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
0041d16a  6a00                      PUSH 0x0
0041d16c  b816000000                MOV EAX,0x16
0041d171  2bc7                      SUB EAX,EDI
0041d173  50                        PUSH EAX
0041d174  8d8f98f14400              LEA ECX,[EDI + DAT_0044f198]  ; DAT_0044f198
0041d17a  51                        PUSH ECX
0041d17b  52                        PUSH EDX
0041d17c  e845220200                CALL recv  ; recv
0041d181  03f8                      ADD EDI,EAX
0041d183  83ff16                    CMP EDI,0x16
0041d186  72d8                      JC LAB_0041d160
LAB_0041d188:
0041d188  a16cf44400                MOV EAX,[DAT_0044f46c]  ; DAT_0044f46c
0041d18d  6a00                      PUSH 0x0
0041d18f  6a16                      PUSH 0x16
0041d191  6840d04400                PUSH DAT_0044d040  ; DAT_0044d040
0041d196  50                        PUSH EAX
0041d197  e830220200                CALL send  ; send
0041d19c  0fbe0da1f14400            MOVSX ECX,byte ptr [DAT_0044f1a1]  ; DAT_0044f1a1
0041d1a3  3b0df00b4500              CMP ECX,dword ptr [DAT_00450bf0]  ; DAT_00450bf0
0041d1a9  8b3dc8714400              MOV EDI,dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0041d1af  7436                      JZ LAB_0041d1e7
0041d1b1  6a00                      PUSH 0x0
0041d1b3  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041d1b8  68b4934400                PUSH s_Connection_Lost!_004493b4  ; s_Connection_Lost!_004493b4, str="Connection Lost!"
0041d1bd  6a00                      PUSH 0x0
0041d1bf  ffd7                      CALL EDI
0041d1c1  e8ea47feff                CALL FUN_004019b0  ; FUN_004019b0
0041d1c6  e8654bfeff                CALL FUN_00401d30  ; FUN_00401d30
0041d1cb  e8d0000200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041d1d0  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041d1d6  8b35ec714400              MOV ESI,dword ptr [PTR_PostMessageA_004471ec]  ; PTR_PostMessageA_004471ec
0041d1dc  6a00                      PUSH 0x0
0041d1de  6a00                      PUSH 0x0
0041d1e0  6a10                      PUSH 0x10
0041d1e2  52                        PUSH EDX
0041d1e3  ffd6                      CALL ESI
0041d1e5  eb06                      JMP LAB_0041d1ed
LAB_0041d1e7:
0041d1e7  8b35ec714400              MOV ESI,dword ptr [PTR_PostMessageA_004471ec]  ; PTR_PostMessageA_004471ec
LAB_0041d1ed:
0041d1ed  0fbe05a3f14400            MOVSX EAX,byte ptr [DAT_0044f1a3]  ; DAT_0044f1a3
0041d1f4  3b053cd04400              CMP EAX,dword ptr [DAT_0044d03c]  ; DAT_0044d03c
0041d1fa  742e                      JZ LAB_0041d22a
0041d1fc  6a00                      PUSH 0x0
0041d1fe  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041d203  6824934400                PUSH s_Version_not_matched!_00449324  ; s_Version_not_matched!_00449324, str="Version not matched!"
0041d208  6a00                      PUSH 0x0
0041d20a  ffd7                      CALL EDI
0041d20c  e89f47feff                CALL FUN_004019b0  ; FUN_004019b0
0041d211  e81a4bfeff                CALL FUN_00401d30  ; FUN_00401d30
0041d216  e885000200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041d21b  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041d221  6a00                      PUSH 0x0
0041d223  6a00                      PUSH 0x0
0041d225  6a10                      PUSH 0x10
0041d227  51                        PUSH ECX
0041d228  ffd6                      CALL ESI
LAB_0041d22a:
0041d22a  0fbe15a5f14400            MOVSX EDX,byte ptr [DAT_0044f1a5]  ; DAT_0044f1a5
0041d231  3b15f40b4500              CMP EDX,dword ptr [DAT_00450bf4]  ; DAT_00450bf4
0041d237  742d                      JZ LAB_0041d266
0041d239  6a00                      PUSH 0x0
0041d23b  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041d240  6884934400                PUSH s_Synchronisation_Error!_00449384  ; s_Synchronisation_Error!_00449384, str="Synchronisation Error!"
0041d245  6a00                      PUSH 0x0
0041d247  ffd7                      CALL EDI
0041d249  e86247feff                CALL FUN_004019b0  ; FUN_004019b0
0041d24e  e8dd4afeff                CALL FUN_00401d30  ; FUN_00401d30
0041d253  e848000200                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041d258  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
0041d25d  6a00                      PUSH 0x0
0041d25f  6a00                      PUSH 0x0
0041d261  6a10                      PUSH 0x10
0041d263  50                        PUSH EAX
0041d264  ffd6                      CALL ESI
LAB_0041d266:
0041d266  a120f64400                MOV EAX,[DAT_0044f620]  ; DAT_0044f620
0041d26b  8bc8                      MOV ECX,EAX
0041d26d  81e1ff000080              AND ECX,0x800000ff
0041d273  7908                      JNS LAB_0041d27d
0041d275  49                        DEC ECX
0041d276  81c900ffffff              OR ECX,0xffffff00
0041d27c  41                        INC ECX
LAB_0041d27d:
0041d27d  380da6f14400              CMP byte ptr [DAT_0044f1a6],CL  ; DAT_0044f1a6
0041d283  7522                      JNZ LAB_0041d2a7
0041d285  99                        CDQ
0041d286  81e2ff000000              AND EDX,0xff
0041d28c  03c2                      ADD EAX,EDX
0041d28e  c1f808                    SAR EAX,0x8
0041d291  25ff000080                AND EAX,0x800000ff
0041d296  7907                      JNS LAB_0041d29f
0041d298  48                        DEC EAX
0041d299  0d00ffffff                OR EAX,0xffffff00
0041d29e  40                        INC EAX
LAB_0041d29f:
0041d29f  3805a7f14400              CMP byte ptr [DAT_0044f1a7],AL  ; DAT_0044f1a7
0041d2a5  742e                      JZ LAB_0041d2d5
LAB_0041d2a7:
0041d2a7  6a00                      PUSH 0x0
0041d2a9  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0041d2ae  6840934400                PUSH s_Data_Error!_You_and_your_opponen_00449340  ; s_Data_Error!_You_and_your_opponen_00449340, str="Data Error! You and your opponent have different set of data files."
0041d2b3  6a00                      PUSH 0x0
0041d2b5  ffd7                      CALL EDI
0041d2b7  e8f446feff                CALL FUN_004019b0  ; FUN_004019b0
0041d2bc  e86f4afeff                CALL FUN_00401d30  ; FUN_00401d30
0041d2c1  e8daff0100                CALL FUN_0043d2a0  ; FUN_0043d2a0
0041d2c6  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0041d2cc  6a00                      PUSH 0x0
0041d2ce  6a00                      PUSH 0x0
0041d2d0  6a10                      PUSH 0x10
0041d2d2  52                        PUSH EDX
0041d2d3  ffd6                      CALL ESI
LAB_0041d2d5:
0041d2d5  8a0da2f14400              MOV CL,byte ptr [DAT_0044f1a2]  ; DAT_0044f1a2
0041d2db  f6c102                    TEST CL,0x2
0041d2de  8a154ad04400              MOV DL,byte ptr [DAT_0044d04a]  ; DAT_0044d04a
0041d2e4  7505                      JNZ LAB_0041d2eb
0041d2e6  f6c202                    TEST DL,0x2
0041d2e9  740d                      JZ LAB_0041d2f8
LAB_0041d2eb:
0041d2eb  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d2f0  e8db9affff                CALL FUN_00416dd0  ; FUN_00416dd0
0041d2f5  83c404                    ADD ESP,0x4
LAB_0041d2f8:
0041d2f8  f6c140                    TEST CL,0x40
0041d2fb  7505                      JNZ LAB_0041d302
0041d2fd  f6c240                    TEST DL,0x40
0041d300  740d                      JZ LAB_0041d30f
LAB_0041d302:
0041d302  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d307  e8e49affff                CALL FUN_00416df0  ; FUN_00416df0
0041d30c  83c404                    ADD ESP,0x4
LAB_0041d30f:
0041d30f  f6c104                    TEST CL,0x4
0041d312  7505                      JNZ LAB_0041d319
0041d314  f6c204                    TEST DL,0x4
0041d317  7412                      JZ LAB_0041d32b
LAB_0041d319:
0041d319  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041d31e  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d323  e8a899ffff                CALL FUN_00416cd0  ; FUN_00416cd0
0041d328  83c408                    ADD ESP,0x8
LAB_0041d32b:
0041d32b  f605a2f1440008            TEST byte ptr [DAT_0044f1a2],0x8  ; DAT_0044f1a2
0041d332  7509                      JNZ LAB_0041d33d
0041d334  f6054ad0440008            TEST byte ptr [DAT_0044d04a],0x8  ; DAT_0044d04a
0041d33b  7415                      JZ LAB_0041d352
LAB_0041d33d:
0041d33d  8d842434040000            LEA EAX,[ESP + 0x434]
0041d344  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d349  50                        PUSH EAX
0041d34a  e8e19affff                CALL FUN_00416e30  ; FUN_00416e30
0041d34f  83c408                    ADD ESP,0x8
LAB_0041d352:
0041d352  8a0da4f14400              MOV CL,byte ptr [DAT_0044f1a4]  ; DAT_0044f1a4
0041d358  f6c102                    TEST CL,0x2
0041d35b  8a154cd04400              MOV DL,byte ptr [DAT_0044d04c]  ; DAT_0044d04c
0041d361  7505                      JNZ LAB_0041d368
0041d363  f6c202                    TEST DL,0x2
0041d366  7415                      JZ LAB_0041d37d
LAB_0041d368:
0041d368  8d842434040000            LEA EAX,[ESP + 0x434]
0041d36f  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d374  50                        PUSH EAX
0041d375  e8969affff                CALL FUN_00416e10  ; FUN_00416e10
0041d37a  83c408                    ADD ESP,0x8
LAB_0041d37d:
0041d37d  f6c108                    TEST CL,0x8
0041d380  7505                      JNZ LAB_0041d387
0041d382  f6c208                    TEST DL,0x8
0041d385  7410                      JZ LAB_0041d397
LAB_0041d387:
0041d387  8d8c2434040000            LEA ECX,[ESP + 0x434]
0041d38e  51                        PUSH ECX
0041d38f  e8dc98ffff                CALL FUN_00416c70  ; FUN_00416c70
0041d394  83c404                    ADD ESP,0x4
LAB_0041d397:
0041d397  f605a4f1440010            TEST byte ptr [DAT_0044f1a4],0x10  ; DAT_0044f1a4
0041d39e  7509                      JNZ LAB_0041d3a9
0041d3a0  f6054cd0440010            TEST byte ptr [DAT_0044d04c],0x10  ; DAT_0044d04c
0041d3a7  7410                      JZ LAB_0041d3b9
LAB_0041d3a9:
0041d3a9  8d942434040000            LEA EDX,[ESP + 0x434]
0041d3b0  52                        PUSH EDX
0041d3b1  e8ea98ffff                CALL FUN_00416ca0  ; FUN_00416ca0
0041d3b6  83c404                    ADD ESP,0x4
LAB_0041d3b9:
0041d3b9  f605a2f1440010            TEST byte ptr [DAT_0044f1a2],0x10  ; DAT_0044f1a2
0041d3c0  7509                      JNZ LAB_0041d3cb
0041d3c2  f6054ad0440010            TEST byte ptr [DAT_0044d04a],0x10  ; DAT_0044d04a
0041d3c9  741a                      JZ LAB_0041d3e5
LAB_0041d3cb:
0041d3cb  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041d3d0  8d842438040000            LEA EAX,[ESP + 0x438]
0041d3d7  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d3dc  50                        PUSH EAX
0041d3dd  e87e9affff                CALL FUN_00416e60  ; FUN_00416e60
0041d3e2  83c40c                    ADD ESP,0xc
LAB_0041d3e5:
0041d3e5  f605a2f1440020            TEST byte ptr [DAT_0044f1a2],0x20  ; DAT_0044f1a2
0041d3ec  7509                      JNZ LAB_0041d3f7
0041d3ee  f6054ad0440020            TEST byte ptr [DAT_0044d04a],0x20  ; DAT_0044d04a
0041d3f5  741a                      JZ LAB_0041d411
LAB_0041d3f7:
0041d3f7  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041d3fc  8d8c2438040000            LEA ECX,[ESP + 0x438]
0041d403  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d408  51                        PUSH ECX
0041d409  e8a29affff                CALL FUN_00416eb0  ; FUN_00416eb0
0041d40e  83c40c                    ADD ESP,0xc
LAB_0041d411:
0041d411  f605a4f1440004            TEST byte ptr [DAT_0044f1a4],0x4  ; DAT_0044f1a4
0041d418  7509                      JNZ LAB_0041d423
0041d41a  f6054cd0440004            TEST byte ptr [DAT_0044d04c],0x4  ; DAT_0044d04c
0041d421  741a                      JZ LAB_0041d43d
LAB_0041d423:
0041d423  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041d428  8d942438040000            LEA EDX,[ESP + 0x438]
0041d42f  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d434  52                        PUSH EDX
0041d435  e8d69affff                CALL FUN_00416f10  ; FUN_00416f10
0041d43a  83c40c                    ADD ESP,0xc
LAB_0041d43d:
0041d43d  f605a2f1440080            TEST byte ptr [DAT_0044f1a2],0x80  ; DAT_0044f1a2
0041d444  7509                      JNZ LAB_0041d44f
0041d446  f6054ad0440080            TEST byte ptr [DAT_0044d04a],0x80  ; DAT_0044d04a
0041d44d  741a                      JZ LAB_0041d469
LAB_0041d44f:
0041d44f  6860114500                PUSH DAT_00451160  ; DAT_00451160
0041d454  8d842438040000            LEA EAX,[ESP + 0x438]
0041d45b  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041d460  50                        PUSH EAX
0041d461  e8fa9affff                CALL FUN_00416f60  ; FUN_00416f60
0041d466  83c40c                    ADD ESP,0xc
LAB_0041d469:
0041d469  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
LAB_0041d46f:
0041d46f  837c243800                CMP dword ptr [ESP + local_60c],0x0
0041d474  0f8561010000              JNZ LAB_0041d5db
0041d47a  8b15900b4500              MOV EDX,dword ptr [DAT_00450b90]  ; DAT_00450b90
0041d480  8d8c2434040000            LEA ECX,[ESP + 0x434]
0041d487  51                        PUSH ECX
0041d488  52                        PUSH EDX
0041d489  6898f14400                PUSH DAT_0044f198  ; DAT_0044f198
0041d48e  8bcb                      MOV ECX,EBX
0041d490  e85bc4ffff                CALL FUN_004198f0  ; FUN_004198f0
0041d495  833d840b450000            CMP dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
0041d49c  0f8433010000              JZ LAB_0041d5d5
0041d4a2  a1900b4500                MOV EAX,[DAT_00450b90]  ; DAT_00450b90
0041d4a7  50                        PUSH EAX
0041d4a8  8d8c2444040000            LEA ECX,[ESP + 0x444]
0041d4af  51                        PUSH ECX
0041d4b0  8bcb                      MOV ECX,EBX
0041d4b2  e8e9c2ffff                CALL FUN_004197a0  ; FUN_004197a0
0041d4b7  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0041d4bd  b8b5814e1b                MOV EAX,0x1b4e81b5
0041d4c2  f7e9                      IMUL ECX
0041d4c4  c1fa04                    SAR EDX,0x4
0041d4c7  8bc2                      MOV EAX,EDX
0041d4c9  c1e81f                    SHR EAX,0x1f
0041d4cc  03c2                      ADD EAX,EDX
0041d4ce  89442444                  MOV dword ptr [ESP + local_600],EAX
0041d4d2  69c096000000              IMUL EAX,EAX,0x96
0041d4d8  2bc8                      SUB ECX,EAX
0041d4da  0f85f5000000              JNZ LAB_0041d5d5
0041d4e0  33c0                      XOR EAX,EAX
0041d4e2  8d5305                    LEA EDX,[EBX + 0x5]
0041d4e5  8d8b98010000              LEA ECX,[EBX + 0x198]
0041d4eb  8d7804                    LEA EDI,[EAX + 0x4]
0041d4ee  8bff                      MOV EDI,EDI
LAB_0041d4f0:
0041d4f0  807aff01                  CMP byte ptr [EDX + -0x1],0x1
0041d4f4  7509                      JNZ LAB_0041d4ff
0041d4f6  8b71fc                    MOV ESI,dword ptr [ECX + -0x4]
0041d4f9  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d4ff:
0041d4ff  803a01                    CMP byte ptr [EDX],0x1
0041d502  7508                      JNZ LAB_0041d50c
0041d504  8b31                      MOV ESI,dword ptr [ECX]
0041d506  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d50c:
0041d50c  807a0101                  CMP byte ptr [EDX + 0x1],0x1
0041d510  7509                      JNZ LAB_0041d51b
0041d512  8b7104                    MOV ESI,dword ptr [ECX + 0x4]
0041d515  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d51b:
0041d51b  807a0201                  CMP byte ptr [EDX + 0x2],0x1
0041d51f  7509                      JNZ LAB_0041d52a
0041d521  8b7108                    MOV ESI,dword ptr [ECX + 0x8]
0041d524  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d52a:
0041d52a  807a0301                  CMP byte ptr [EDX + 0x3],0x1
0041d52e  7509                      JNZ LAB_0041d539
0041d530  8b710c                    MOV ESI,dword ptr [ECX + 0xc]
0041d533  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d539:
0041d539  83c114                    ADD ECX,0x14
0041d53c  83c205                    ADD EDX,0x5
0041d53f  83ef01                    SUB EDI,0x1
0041d542  75ac                      JNZ LAB_0041d4f0
0041d544  8b15ac884500              MOV EDX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0041d54a  8b4c2444                  MOV ECX,dword ptr [ESP + local_600]
0041d54e  3b848ab8140000            CMP EAX,dword ptr [EDX + ECX*0x4 + 0x14b8]
0041d555  747e                      JZ LAB_0041d5d5
0041d557  57                        PUSH EDI
0041d558  57                        PUSH EDI
0041d559  68f8924400                PUSH s_Recording_file_error!_Replaying_c_004492f8  ; s_Recording_file_error!_Replaying_c_004492f8, str="Recording file error! Replaying canceled!"
0041d55e  57                        PUSH EDI
0041d55f  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0041d565  8bcb                      MOV ECX,EBX
0041d567  e804470100                CALL FUN_00431c70  ; FUN_00431c70
0041d56c  393d840b4500              CMP dword ptr [DAT_00450b84],EDI  ; DAT_00450b84
0041d572  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
0041d578  7461                      JZ LAB_0041d5db
0041d57a  83fe0a                    CMP ESI,0xa
0041d57d  745c                      JZ LAB_0041d5db
0041d57f  33f6                      XOR ESI,ESI
0041d581  3935ac884500              CMP dword ptr [DAT_004588ac],ESI  ; DAT_004588ac
0041d587  c7056011450006000000      MOV dword ptr [DAT_00451160],0x6  ; DAT_00451160
0041d591  7429                      JZ LAB_0041d5bc
0041d593  3935880b4500              CMP dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
0041d599  7421                      JZ LAB_0041d5bc
0041d59b  e860090200                CALL FUN_0043df00  ; FUN_0043df00
0041d5a0  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0041d5a5  8b90b80b6300              MOV EDX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]
0041d5ab  891528844500              MOV dword ptr [DAT_00458428],EDX  ; DAT_00458428
0041d5b1  8b80bc0b6300              MOV EAX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]
0041d5b7  a32c844500                MOV [DAT_0045842c],EAX  ; DAT_0045842c
LAB_0041d5bc:
0041d5bc  8935880b4500              MOV dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
0041d5c2  8935840b4500              MOV dword ptr [DAT_00450b84],ESI  ; DAT_00450b84
0041d5c8  be0a000000                MOV ESI,0xa
0041d5cd  893520d04400              MOV dword ptr [DAT_0044d020],ESI  ; DAT_0044d020
0041d5d3  eb06                      JMP LAB_0041d5db
LAB_0041d5d5:
0041d5d5  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
LAB_0041d5db:
0041d5db  833d800b450000            CMP dword ptr [DAT_00450b80],0x0  ; DAT_00450b80
0041d5e2  0f84f4000000              JZ LAB_0041d6dc
0041d5e8  837c243800                CMP dword ptr [ESP + local_60c],0x0
0041d5ed  0f8521010000              JNZ LAB_0041d714
0041d5f3  833d840b450000            CMP dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
0041d5fa  740a                      JZ LAB_0041d606
0041d5fc  8d8c2440040000            LEA ECX,[ESP + 0x440]
0041d603  51                        PUSH ECX
0041d604  eb08                      JMP LAB_0041d60e
LAB_0041d606:
0041d606  8d942434040000            LEA EDX,[ESP + 0x434]
0041d60d  52                        PUSH EDX
LAB_0041d60e:
0041d60e  e82d050200                CALL FUN_0043db40  ; FUN_0043db40
0041d613  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0041d619  b8b5814e1b                MOV EAX,0x1b4e81b5
0041d61e  f7e9                      IMUL ECX
0041d620  c1fa04                    SAR EDX,0x4
0041d623  8bfa                      MOV EDI,EDX
0041d625  c1ef1f                    SHR EDI,0x1f
0041d628  03fa                      ADD EDI,EDX
0041d62a  8bc7                      MOV EAX,EDI
0041d62c  69c096000000              IMUL EAX,EAX,0x96
0041d632  83c404                    ADD ESP,0x4
0041d635  2bc8                      SUB ECX,EAX
0041d637  757a                      JNZ LAB_0041d6b3
0041d639  33c0                      XOR EAX,EAX
0041d63b  8d5305                    LEA EDX,[EBX + 0x5]
0041d63e  8d8b98010000              LEA ECX,[EBX + 0x198]
0041d644  c744243404000000          MOV dword ptr [ESP + local_610],0x4
0041d64c  8d642400                  LEA ESP,[ESP]
LAB_0041d650:
0041d650  807aff01                  CMP byte ptr [EDX + -0x1],0x1
0041d654  7509                      JNZ LAB_0041d65f
0041d656  8b71fc                    MOV ESI,dword ptr [ECX + -0x4]
0041d659  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d65f:
0041d65f  803a01                    CMP byte ptr [EDX],0x1
0041d662  7508                      JNZ LAB_0041d66c
0041d664  8b31                      MOV ESI,dword ptr [ECX]
0041d666  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d66c:
0041d66c  807a0101                  CMP byte ptr [EDX + 0x1],0x1
0041d670  7509                      JNZ LAB_0041d67b
0041d672  8b7104                    MOV ESI,dword ptr [ECX + 0x4]
0041d675  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d67b:
0041d67b  807a0201                  CMP byte ptr [EDX + 0x2],0x1
0041d67f  7509                      JNZ LAB_0041d68a
0041d681  8b7108                    MOV ESI,dword ptr [ECX + 0x8]
0041d684  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d68a:
0041d68a  807a0301                  CMP byte ptr [EDX + 0x3],0x1
0041d68e  7509                      JNZ LAB_0041d699
0041d690  8b710c                    MOV ESI,dword ptr [ECX + 0xc]
0041d693  0386fc020000              ADD EAX,dword ptr [ESI + 0x2fc]
LAB_0041d699:
0041d699  83c114                    ADD ECX,0x14
0041d69c  83c205                    ADD EDX,0x5
0041d69f  836c243401                SUB dword ptr [ESP + local_610],0x1
0041d6a4  75aa                      JNZ LAB_0041d650
0041d6a6  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
0041d6ac  8984b9b8140000            MOV dword ptr [ECX + EDI*0x4 + 0x14b8],EAX
LAB_0041d6b3:
0041d6b3  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
LAB_0041d6b9:
0041d6b9  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0041d6bf  b83fe30900                MOV EAX,0x9e33f
0041d6c4  3bc8                      CMP ECX,EAX
0041d6c6  7d1d                      JGE LAB_0041d6e5
0041d6c8  83c101                    ADD ECX,0x1
0041d6cb  3bc8                      CMP ECX,EAX
0041d6cd  890d8c0b4500              MOV dword ptr [DAT_00450b8c],ECX  ; DAT_00450b8c
0041d6d3  7c3f                      JL LAB_0041d714
0041d6d5  a38c0b4500                MOV [DAT_00450b8c],EAX  ; DAT_00450b8c
0041d6da  eb38                      JMP LAB_0041d714
LAB_0041d6dc:
0041d6dc  837c243800                CMP dword ptr [ESP + local_60c],0x0
0041d6e1  7531                      JNZ LAB_0041d714
0041d6e3  ebd4                      JMP LAB_0041d6b9
LAB_0041d6e5:
0041d6e5  833d800b450000            CMP dword ptr [DAT_00450b80],0x0  ; DAT_00450b80
0041d6ec  a38c0b4500                MOV [DAT_00450b8c],EAX  ; DAT_00450b8c
0041d6f1  7421                      JZ LAB_0041d714
0041d6f3  6a00                      PUSH 0x0
0041d6f5  6a00                      PUSH 0x0
0041d6f7  68b8924400                PUSH s_Game_play_is_too_long_(more_than_004492b6+2  ; s_Game_play_is_too_long_(more_than_004492b6+2, str="Game play is too long (more than 3 hours), Recording canceled!"
0041d6fc  6a00                      PUSH 0x0
0041d6fe  c705800b450000000000      MOV dword ptr [DAT_00450b80],0x0  ; DAT_00450b80
0041d708  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0041d70e  8b3520d04400              MOV ESI,dword ptr [DAT_0044d020]  ; DAT_0044d020
LAB_0041d714:
0041d714  b802000000                MOV EAX,0x2
0041d719  3905fc0b4500              CMP dword ptr [DAT_00450bfc],EAX  ; DAT_00450bfc
0041d71f  c705000c450000000000      MOV dword ptr [DAT_00450c00],0x0  ; DAT_00450c00
0041d729  8d78ff                    LEA EDI,[EAX + -0x1]
0041d72c  7506                      JNZ LAB_0041d734
0041d72e  893d000c4500              MOV dword ptr [DAT_00450c00],EDI  ; DAT_00450c00
LAB_0041d734:
0041d734  837c243800                CMP dword ptr [ESP + local_60c],0x0
0041d739  7463                      JZ LAB_0041d79e
0041d73b  8b742468                  MOV ESI,dword ptr [ESP + local_5dc]
0041d73f  56                        PUSH ESI
0041d740  8bcb                      MOV ECX,EBX
0041d742  893d2cd04400              MOV dword ptr [DAT_0044d02c],EDI  ; DAT_0044d02c
0041d748  e803cbffff                CALL FUN_0041a250  ; FUN_0041a250
0041d74d  8b1560114500              MOV EDX,dword ptr [DAT_00451160]  ; DAT_00451160
0041d753  a1d80b4500                MOV EAX,[DAT_00450bd8]  ; DAT_00450bd8
0041d758  52                        PUSH EDX
0041d759  50                        PUSH EAX
0041d75a  56                        PUSH ESI
0041d75b  8bcb                      MOV ECX,EBX
0041d75d  e83eceffff                CALL FUN_0041a5a0  ; FUN_0041a5a0
0041d762  56                        PUSH ESI
0041d763  8bcb                      MOV ECX,EBX
0041d765  e8f6d6ffff                CALL FUN_0041ae60  ; FUN_0041ae60
0041d76a  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041d770  51                        PUSH ECX
0041d771  8b0d8cff4400              MOV ECX,dword ptr [DAT_0044ff8c]  ; DAT_0044ff8c
0041d777  6a00                      PUSH 0x0
0041d779  57                        PUSH EDI
0041d77a  6aff                      PUSH -0x1
0041d77c  6820010000                PUSH 0x120
0041d781  6868010000                PUSH 0x168
0041d786  e885180200                CALL FUN_0043f010  ; FUN_0043f010
0041d78b  833d840b450000            CMP dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
0041d792  0f84fc510000              JZ LAB_00422994
0041d798  56                        PUSH ESI
0041d799  e9b4510000                JMP LAB_00422952
LAB_0041d79e:
0041d79e  3905fc0b4500              CMP dword ptr [DAT_00450bfc],EAX  ; DAT_00450bfc
0041d7a4  7506                      JNZ LAB_0041d7ac
0041d7a6  893dfc0b4500              MOV dword ptr [DAT_00450bfc],EDI  ; DAT_00450bfc
LAB_0041d7ac:
0041d7ac  a1d00b4500                MOV EAX,[DAT_00450bd0]  ; DAT_00450bd0
0041d7b1  83c001                    ADD EAX,0x1
0041d7b4  8bcf                      MOV ECX,EDI
0041d7b6  2b0dd80b4500              SUB ECX,dword ptr [DAT_00450bd8]  ; DAT_00450bd8
0041d7bc  99                        CDQ
0041d7bd  890dd80b4500              MOV dword ptr [DAT_00450bd8],ECX  ; DAT_00450bd8
0041d7c3  b90c000000                MOV ECX,0xc
0041d7c8  f7f9                      IDIV ECX
0041d7ca  a1d40b4500                MOV EAX,[DAT_00450bd4]  ; DAT_00450bd4
0041d7cf  83c001                    ADD EAX,0x1
0041d7d2  b903000000                MOV ECX,0x3
0041d7d7  c744246400000000          MOV dword ptr [ESP + local_5e0],0x0
0041d7df  8915d00b4500              MOV dword ptr [DAT_00450bd0],EDX  ; DAT_00450bd0
0041d7e5  99                        CDQ
0041d7e6  f7f9                      IDIV ECX
0041d7e8  393d60114500              CMP dword ptr [DAT_00451160],EDI  ; DAT_00451160
0041d7ee  8915d40b4500              MOV dword ptr [DAT_00450bd4],EDX  ; DAT_00450bd4
0041d7f4  0f84c8030000              JZ LAB_0041dbc2
0041d7fa  33c0                      XOR EAX,EAX
0041d7fc  89442474                  MOV dword ptr [ESP + local_5d0],EAX
0041d800  89442478                  MOV dword ptr [ESP + local_5cc],EAX
0041d804  8944247c                  MOV dword ptr [ESP + local_5c8],EAX
0041d808  89842480000000            MOV dword ptr [ESP + local_5c4],EAX
0041d80f  89842484000000            MOV dword ptr [ESP + local_5c0],EAX
0041d816  89842488000000            MOV dword ptr [ESP + local_5bc],EAX
0041d81d  8984248c000000            MOV dword ptr [ESP + local_5b8],EAX
0041d824  89842490000000            MOV dword ptr [ESP + local_5b4],EAX
0041d82b  89842494000000            MOV dword ptr [ESP + local_5b0],EAX
0041d832  89842498000000            MOV dword ptr [ESP + local_5ac],EAX
0041d839  8984249c000000            MOV dword ptr [ESP + local_5a8],EAX
0041d840  898424a0000000            MOV dword ptr [ESP + local_5a4],EAX
0041d847  898424a4000000            MOV dword ptr [ESP + local_5a0],EAX
0041d84e  898424a8000000            MOV dword ptr [ESP + local_59c],EAX
0041d855  898424ac000000            MOV dword ptr [ESP + local_598],EAX
0041d85c  898424b0000000            MOV dword ptr [ESP + local_594],EAX
0041d863  898424b4000000            MOV dword ptr [ESP + local_590],EAX
0041d86a  898424b8000000            MOV dword ptr [ESP + local_58c],EAX
0041d871  898424bc000000            MOV dword ptr [ESP + local_588],EAX
0041d878  898424c0000000            MOV dword ptr [ESP + local_584],EAX
0041d87f  898424c4000000            MOV dword ptr [ESP + local_580],EAX
0041d886  898424c8000000            MOV dword ptr [ESP + local_57c],EAX
0041d88d  898424cc000000            MOV dword ptr [ESP + local_578],EAX
0041d894  898424d0000000            MOV dword ptr [ESP + local_574],EAX
0041d89b  898424d4000000            MOV dword ptr [ESP + local_570],EAX
0041d8a2  898424d8000000            MOV dword ptr [ESP + local_56c],EAX
0041d8a9  898424dc000000            MOV dword ptr [ESP + local_568],EAX
0041d8b0  898424e0000000            MOV dword ptr [ESP + local_564],EAX
0041d8b7  898424e4000000            MOV dword ptr [ESP + local_560],EAX
0041d8be  898424e8000000            MOV dword ptr [ESP + local_55c],EAX
0041d8c5  898424ec000000            MOV dword ptr [ESP + local_558],EAX
0041d8cc  898424f0000000            MOV dword ptr [ESP + local_554],EAX
0041d8d3  898424f4000000            MOV dword ptr [ESP + local_550],EAX
0041d8da  898424f8000000            MOV dword ptr [ESP + local_54c],EAX
0041d8e1  898424fc000000            MOV dword ptr [ESP + local_548],EAX
0041d8e8  89842400010000            MOV dword ptr [ESP + local_544],EAX
0041d8ef  89842404010000            MOV dword ptr [ESP + local_540],EAX
0041d8f6  89842408010000            MOV dword ptr [ESP + local_53c],EAX
0041d8fd  8984240c010000            MOV dword ptr [ESP + local_538],EAX
0041d904  89842410010000            MOV dword ptr [ESP + local_534],EAX
0041d90b  8d5305                    LEA EDX,[EBX + 0x5]
0041d90e  8d8398010000              LEA EAX,[EBX + 0x198]
0041d914  8d714d                    LEA ESI,[ECX + 0x4d]
LAB_0041d917:
0041d917  807aff00                  CMP byte ptr [EDX + -0x1],0x0
0041d91b  7441                      JZ LAB_0041d95e
0041d91d  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041d920  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041d927  7e35                      JLE LAB_0041d95e
0041d929  8bb968030000              MOV EDI,dword ptr [ECX + 0x368]
0041d92f  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
0041d936  7526                      JNZ LAB_0041d95e
0041d938  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041d93e  85c9                      TEST ECX,ECX
0041d940  7e1c                      JLE LAB_0041d95e
0041d942  83f928                    CMP ECX,0x28
0041d945  7d17                      JGE LAB_0041d95e
0041d947  83f905                    CMP ECX,0x5
0041d94a  7412                      JZ LAB_0041d95e
0041d94c  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041d94f  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041d955  83448c7401                ADD dword ptr [ESP + ECX*0x4 + 0x74],0x1
0041d95a  8d4c8c74                  LEA ECX,[ESP + ECX*0x4 + 0x74]
LAB_0041d95e:
0041d95e  803a00                    CMP byte ptr [EDX],0x0
0041d961  7447                      JZ LAB_0041d9aa
0041d963  8b08                      MOV ECX,dword ptr [EAX]
0041d965  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041d96c  7e3c                      JLE LAB_0041d9aa
0041d96e  8bb968030000              MOV EDI,dword ptr [ECX + 0x368]
0041d974  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
0041d97b  752d                      JNZ LAB_0041d9aa
0041d97d  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041d983  85c9                      TEST ECX,ECX
0041d985  7e23                      JLE LAB_0041d9aa
0041d987  83f928                    CMP ECX,0x28
0041d98a  7d1e                      JGE LAB_0041d9aa
0041d98c  83f905                    CMP ECX,0x5
0041d98f  7419                      JZ LAB_0041d9aa
0041d991  8b08                      MOV ECX,dword ptr [EAX]
0041d993  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0041d999  8b7cbc74                  MOV EDI,dword ptr [ESP + EDI*0x4 + 0x74]
0041d99d  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041d9a3  83c701                    ADD EDI,0x1
0041d9a6  897c8c74                  MOV dword ptr [ESP + ECX*0x4 + 0x74],EDI
LAB_0041d9aa:
0041d9aa  807a0100                  CMP byte ptr [EDX + 0x1],0x0
0041d9ae  7449                      JZ LAB_0041d9f9
0041d9b0  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041d9b3  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041d9ba  7e3d                      JLE LAB_0041d9f9
0041d9bc  8bb968030000              MOV EDI,dword ptr [ECX + 0x368]
0041d9c2  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
0041d9c9  752e                      JNZ LAB_0041d9f9
0041d9cb  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041d9d1  85c9                      TEST ECX,ECX
0041d9d3  7e24                      JLE LAB_0041d9f9
0041d9d5  83f928                    CMP ECX,0x28
0041d9d8  7d1f                      JGE LAB_0041d9f9
0041d9da  83f905                    CMP ECX,0x5
0041d9dd  741a                      JZ LAB_0041d9f9
0041d9df  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041d9e2  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0041d9e8  8b7cbc74                  MOV EDI,dword ptr [ESP + EDI*0x4 + 0x74]
0041d9ec  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041d9f2  83c701                    ADD EDI,0x1
0041d9f5  897c8c74                  MOV dword ptr [ESP + ECX*0x4 + 0x74],EDI
LAB_0041d9f9:
0041d9f9  807a0200                  CMP byte ptr [EDX + 0x2],0x0
0041d9fd  7449                      JZ LAB_0041da48
0041d9ff  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041da02  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041da09  7e3d                      JLE LAB_0041da48
0041da0b  8bb968030000              MOV EDI,dword ptr [ECX + 0x368]
0041da11  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
0041da18  752e                      JNZ LAB_0041da48
0041da1a  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041da20  85c9                      TEST ECX,ECX
0041da22  7e24                      JLE LAB_0041da48
0041da24  83f928                    CMP ECX,0x28
0041da27  7d1f                      JGE LAB_0041da48
0041da29  83f905                    CMP ECX,0x5
0041da2c  741a                      JZ LAB_0041da48
0041da2e  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041da31  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0041da37  8b7cbc74                  MOV EDI,dword ptr [ESP + EDI*0x4 + 0x74]
0041da3b  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041da41  83c701                    ADD EDI,0x1
0041da44  897c8c74                  MOV dword ptr [ESP + ECX*0x4 + 0x74],EDI
LAB_0041da48:
0041da48  807a0300                  CMP byte ptr [EDX + 0x3],0x0
0041da4c  7449                      JZ LAB_0041da97
0041da4e  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041da51  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041da58  7e3d                      JLE LAB_0041da97
0041da5a  8bb968030000              MOV EDI,dword ptr [ECX + 0x368]
0041da60  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
0041da67  752e                      JNZ LAB_0041da97
0041da69  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041da6f  85c9                      TEST ECX,ECX
0041da71  7e24                      JLE LAB_0041da97
0041da73  83f928                    CMP ECX,0x28
0041da76  7d1f                      JGE LAB_0041da97
0041da78  83f905                    CMP ECX,0x5
0041da7b  741a                      JZ LAB_0041da97
0041da7d  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041da80  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0041da86  8b7cbc74                  MOV EDI,dword ptr [ESP + EDI*0x4 + 0x74]
0041da8a  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041da90  83c701                    ADD EDI,0x1
0041da93  897c8c74                  MOV dword ptr [ESP + ECX*0x4 + 0x74],EDI
LAB_0041da97:
0041da97  83c014                    ADD EAX,0x14
0041da9a  83c205                    ADD EDX,0x5
0041da9d  83ee01                    SUB ESI,0x1
0041daa0  0f8571feffff              JNZ LAB_0041d917
0041daa6  33c9                      XOR ECX,ECX
0041daa8  8d4602                    LEA EAX,[ESI + 0x2]
0041daab  8d542478                  LEA EDX,[ESP + 0x78]
0041daaf  90                        NOP
LAB_0041dab0:
0041dab0  837afc00                  CMP dword ptr [EDX + local_5d0],0x0
0041dab4  7e0c                      JLE LAB_0041dac2
0041dab6  8d70fe                    LEA ESI,[EAX + -0x2]
0041dab9  83c101                    ADD ECX,0x1
0041dabc  8935f80b4500              MOV dword ptr [DAT_00450bf8],ESI  ; DAT_00450bf8
LAB_0041dac2:
0041dac2  833a00                    CMP dword ptr [EDX],0x0
0041dac5  7e0c                      JLE LAB_0041dad3
0041dac7  8d70ff                    LEA ESI,[EAX + -0x1]
0041daca  83c101                    ADD ECX,0x1
0041dacd  8935f80b4500              MOV dword ptr [DAT_00450bf8],ESI  ; DAT_00450bf8
LAB_0041dad3:
0041dad3  837a0400                  CMP dword ptr [EDX + local_5c8],0x0
0041dad7  7e08                      JLE LAB_0041dae1
0041dad9  83c101                    ADD ECX,0x1
0041dadc  a3f80b4500                MOV [DAT_00450bf8],EAX  ; DAT_00450bf8
LAB_0041dae1:
0041dae1  837a0800                  CMP dword ptr [EDX + local_5c4],0x0
0041dae5  7e0c                      JLE LAB_0041daf3
0041dae7  8d7001                    LEA ESI,[EAX + 0x1]
0041daea  83c101                    ADD ECX,0x1
0041daed  8935f80b4500              MOV dword ptr [DAT_00450bf8],ESI  ; DAT_00450bf8
LAB_0041daf3:
0041daf3  837a0c00                  CMP dword ptr [EDX + local_5c0],0x0
0041daf7  7e0c                      JLE LAB_0041db05
0041daf9  8d7002                    LEA ESI,[EAX + 0x2]
0041dafc  83c101                    ADD ECX,0x1
0041daff  8935f80b4500              MOV dword ptr [DAT_00450bf8],ESI  ; DAT_00450bf8
LAB_0041db05:
0041db05  83c005                    ADD EAX,0x5
0041db08  8d70fe                    LEA ESI,[EAX + -0x2]
0041db0b  83c214                    ADD EDX,0x14
0041db0e  83fe28                    CMP ESI,0x28
0041db11  7c9d                      JL LAB_0041dab0
0041db13  83f902                    CMP ECX,0x2
0041db16  0f8d80000000              JGE LAB_0041db9c
0041db1c  833d20d0440000            CMP dword ptr [DAT_0044d020],0x0  ; DAT_0044d020
0041db23  7577                      JNZ LAB_0041db9c
0041db25  833d7c1b450001            CMP dword ptr [DAT_00451b7c],0x1  ; DAT_00451b7c
0041db2c  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0041db31  7405                      JZ LAB_0041db38
0041db33  83f804                    CMP EAX,0x4
0041db36  7469                      JZ LAB_0041dba1
LAB_0041db38:
0041db38  85c9                      TEST ECX,ECX
0041db3a  750a                      JNZ LAB_0041db46
0041db3c  c705f80b4500ffffffff      MOV dword ptr [DAT_00450bf8],0xffffffff  ; DAT_00450bf8
LAB_0041db46:
0041db46  8b0ddc0b4500              MOV ECX,dword ptr [DAT_00450bdc]  ; DAT_00450bdc
0041db4c  83c101                    ADD ECX,0x1
0041db4f  83f950                    CMP ECX,0x50
0041db52  890ddc0b4500              MOV dword ptr [DAT_00450bdc],ECX  ; DAT_00450bdc
0041db58  0f85e6010000              JNZ LAB_0041dd44
0041db5e  85c0                      TEST EAX,EAX
0041db60  7422                      JZ LAB_0041db84
0041db62  83f802                    CMP EAX,0x2
0041db65  741d                      JZ LAB_0041db84
0041db67  83f803                    CMP EAX,0x3
0041db6a  7418                      JZ LAB_0041db84
0041db6c  83f804                    CMP EAX,0x4
0041db6f  7413                      JZ LAB_0041db84
0041db71  83f805                    CMP EAX,0x5
0041db74  0f84be010000              JZ LAB_0041dd38
0041db7a  e88145feff                CALL FUN_00402100  ; FUN_00402100
0041db7f  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
LAB_0041db84:
0041db84  83f805                    CMP EAX,0x5
0041db87  0f84ab010000              JZ LAB_0041dd38
0041db8d  c7052cd0440001000000      MOV dword ptr [DAT_0044d02c],0x1  ; DAT_0044d02c
0041db97  e99c010000                JMP LAB_0041dd38
LAB_0041db9c:
0041db9c  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
LAB_0041dba1:
0041dba1  83f802                    CMP EAX,0x2
0041dba4  0f849a010000              JZ LAB_0041dd44
0041dbaa  83f803                    CMP EAX,0x3
0041dbad  0f8491010000              JZ LAB_0041dd44
0041dbb3  c705f80b4500ffffffff      MOV dword ptr [DAT_00450bf8],0xffffffff  ; DAT_00450bf8
0041dbbd  e982010000                JMP LAB_0041dd44
LAB_0041dbc2:
0041dbc2  85f6                      TEST ESI,ESI
0041dbc4  0f857a010000              JNZ LAB_0041dd44
0041dbca  8d7e01                    LEA EDI,[ESI + 0x1]
0041dbcd  8d5305                    LEA EDX,[EBX + 0x5]
0041dbd0  8d8b98010000              LEA ECX,[EBX + 0x198]
0041dbd6  c744243450000000          MOV dword ptr [ESP + local_610],0x50
0041dbde  8bff                      MOV EDI,EDI
LAB_0041dbe0:
0041dbe0  807aff00                  CMP byte ptr [EDX + -0x1],0x0
0041dbe4  7431                      JZ LAB_0041dc17
0041dbe6  8b41fc                    MOV EAX,dword ptr [ECX + -0x4]
0041dbe9  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041dbf0  7e25                      JLE LAB_0041dc17
0041dbf2  8bb068030000              MOV ESI,dword ptr [EAX + 0x368]
0041dbf8  83bef806000000            CMP dword ptr [ESI + 0x6f8],0x0
0041dbff  7516                      JNZ LAB_0041dc17
0041dc01  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0041dc07  85c0                      TEST EAX,EAX
0041dc09  7e0c                      JLE LAB_0041dc17
0041dc0b  83f828                    CMP EAX,0x28
0041dc0e  7d07                      JGE LAB_0041dc17
0041dc10  83f805                    CMP EAX,0x5
0041dc13  7402                      JZ LAB_0041dc17
0041dc15  33ff                      XOR EDI,EDI
LAB_0041dc17:
0041dc17  803a00                    CMP byte ptr [EDX],0x0
0041dc1a  7430                      JZ LAB_0041dc4c
0041dc1c  8b01                      MOV EAX,dword ptr [ECX]
0041dc1e  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041dc25  7e25                      JLE LAB_0041dc4c
0041dc27  8bb068030000              MOV ESI,dword ptr [EAX + 0x368]
0041dc2d  83bef806000000            CMP dword ptr [ESI + 0x6f8],0x0
0041dc34  7516                      JNZ LAB_0041dc4c
0041dc36  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0041dc3c  85c0                      TEST EAX,EAX
0041dc3e  7e0c                      JLE LAB_0041dc4c
0041dc40  83f828                    CMP EAX,0x28
0041dc43  7d07                      JGE LAB_0041dc4c
0041dc45  83f805                    CMP EAX,0x5
0041dc48  7402                      JZ LAB_0041dc4c
0041dc4a  33ff                      XOR EDI,EDI
LAB_0041dc4c:
0041dc4c  807a0100                  CMP byte ptr [EDX + 0x1],0x0
0041dc50  7431                      JZ LAB_0041dc83
0041dc52  8b4104                    MOV EAX,dword ptr [ECX + 0x4]
0041dc55  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041dc5c  7e25                      JLE LAB_0041dc83
0041dc5e  8bb068030000              MOV ESI,dword ptr [EAX + 0x368]
0041dc64  83bef806000000            CMP dword ptr [ESI + 0x6f8],0x0
0041dc6b  7516                      JNZ LAB_0041dc83
0041dc6d  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0041dc73  85c0                      TEST EAX,EAX
0041dc75  7e0c                      JLE LAB_0041dc83
0041dc77  83f828                    CMP EAX,0x28
0041dc7a  7d07                      JGE LAB_0041dc83
0041dc7c  83f805                    CMP EAX,0x5
0041dc7f  7402                      JZ LAB_0041dc83
0041dc81  33ff                      XOR EDI,EDI
LAB_0041dc83:
0041dc83  807a0200                  CMP byte ptr [EDX + 0x2],0x0
0041dc87  7431                      JZ LAB_0041dcba
0041dc89  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
0041dc8c  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041dc93  7e25                      JLE LAB_0041dcba
0041dc95  8bb068030000              MOV ESI,dword ptr [EAX + 0x368]
0041dc9b  83bef806000000            CMP dword ptr [ESI + 0x6f8],0x0
0041dca2  7516                      JNZ LAB_0041dcba
0041dca4  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0041dcaa  85c0                      TEST EAX,EAX
0041dcac  7e0c                      JLE LAB_0041dcba
0041dcae  83f828                    CMP EAX,0x28
0041dcb1  7d07                      JGE LAB_0041dcba
0041dcb3  83f805                    CMP EAX,0x5
0041dcb6  7402                      JZ LAB_0041dcba
0041dcb8  33ff                      XOR EDI,EDI
LAB_0041dcba:
0041dcba  807a0300                  CMP byte ptr [EDX + 0x3],0x0
0041dcbe  7431                      JZ LAB_0041dcf1
0041dcc0  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
0041dcc3  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041dcca  7e25                      JLE LAB_0041dcf1
0041dccc  8bb068030000              MOV ESI,dword ptr [EAX + 0x368]
0041dcd2  83bef806000000            CMP dword ptr [ESI + 0x6f8],0x0
0041dcd9  7516                      JNZ LAB_0041dcf1
0041dcdb  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0041dce1  85c0                      TEST EAX,EAX
0041dce3  7e0c                      JLE LAB_0041dcf1
0041dce5  83f828                    CMP EAX,0x28
0041dce8  7d07                      JGE LAB_0041dcf1
0041dcea  83f805                    CMP EAX,0x5
0041dced  7402                      JZ LAB_0041dcf1
0041dcef  33ff                      XOR EDI,EDI
LAB_0041dcf1:
0041dcf1  83c114                    ADD ECX,0x14
0041dcf4  83c205                    ADD EDX,0x5
0041dcf7  836c243401                SUB dword ptr [ESP + local_610],0x1
0041dcfc  0f85defeffff              JNZ LAB_0041dbe0
0041dd02  897c2464                  MOV dword ptr [ESP + local_5e0],EDI
0041dd06  83ff01                    CMP EDI,0x1
0041dd09  8b3da80b4500              MOV EDI,dword ptr [DAT_00450ba8]  ; DAT_00450ba8
0041dd0f  7404                      JZ LAB_0041dd15
0041dd11  85ff                      TEST EDI,EDI
0041dd13  7e35                      JLE LAB_0041dd4a
LAB_0041dd15:
0041dd15  8305dc0b450001            ADD dword ptr [DAT_00450bdc],0x1  ; DAT_00450bdc
0041dd1c  85ff                      TEST EDI,EDI
0041dd1e  7f2a                      JG LAB_0041dd4a
0041dd20  833ddc0b450050            CMP dword ptr [DAT_00450bdc],0x50  ; DAT_00450bdc
0041dd27  7521                      JNZ LAB_0041dd4a
0041dd29  c7052cd0440001000000      MOV dword ptr [DAT_0044d02c],0x1  ; DAT_0044d02c
0041dd33  e8c843feff                CALL FUN_00402100  ; FUN_00402100
LAB_0041dd38:
0041dd38  6a00                      PUSH 0x0
0041dd3a  b91c564500                MOV ECX,DAT_0045561c  ; DAT_0045561c
0041dd3f  e8ec3cfeff                CALL FUN_00401a30  ; FUN_00401a30
LAB_0041dd44:
0041dd44  8b3da80b4500              MOV EDI,dword ptr [DAT_00450ba8]  ; DAT_00450ba8
LAB_0041dd4a:
0041dd4a  a1dc0b4500                MOV EAX,[DAT_00450bdc]  ; DAT_00450bdc
0041dd4f  3d91000000                CMP EAX,0x91
0041dd54  8b152c0c4500              MOV EDX,dword ptr [DAT_00450c2c]  ; DAT_00450c2c
0041dd5a  0f8587000000              JNZ LAB_0041dde7
0041dd60  85d2                      TEST EDX,EDX
0041dd62  750a                      JNZ LAB_0041dd6e
0041dd64  b890000000                MOV EAX,0x90
0041dd69  a3dc0b4500                MOV [DAT_00450bdc],EAX  ; DAT_00450bdc
LAB_0041dd6e:
0041dd6e  833d20d0440000            CMP dword ptr [DAT_0044d020],0x0  ; DAT_0044d020
0041dd75  0f85514c0000              JNZ LAB_004229cc
0041dd7b  3d90000000                CMP EAX,0x90
0041dd80  0f8cb3050000              JL LAB_0041e339
0041dd86  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0041dd8c  8db398010000              LEA ESI,[EBX + 0x198]
0041dd92  c744243402000000          MOV dword ptr [ESP + local_610],0x2
0041dd9a  8d9b00000000              LEA EBX,[EBX]
LAB_0041dda0:
0041dda0  8b46fc                    MOV EAX,dword ptr [ESI + -0x4]
0041dda3  80b8d100000001            CMP byte ptr [EAX + 0xd1],0x1
0041ddaa  740d                      JZ LAB_0041ddb9
0041ddac  80b8d200000001            CMP byte ptr [EAX + 0xd2],0x1
0041ddb3  0f8517040000              JNZ LAB_0041e1d0
LAB_0041ddb9:
0041ddb9  85d2                      TEST EDX,EDX
0041ddbb  0f85cf030000              JNZ LAB_0041e190
0041ddc1  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041ddc8  0f85d4030000              JNZ LAB_0041e1a2
0041ddce  83ff01                    CMP EDI,0x1
0041ddd1  0f85c2030000              JNZ LAB_0041e199
0041ddd7  bf03000000                MOV EDI,0x3
0041dddc  893da80b4500              MOV dword ptr [DAT_00450ba8],EDI  ; DAT_00450ba8
0041dde2  e9e9030000                JMP LAB_0041e1d0
LAB_0041dde7:
0041dde7  3d5e010000                CMP EAX,0x15e
0041ddec  0f8c7cffffff              JL LAB_0041dd6e
0041ddf2  d9ee                      FLDZ
0041ddf4  8d5304                    LEA EDX,[EBX + 0x4]
0041ddf7  89542434                  MOV dword ptr [ESP + local_610],EDX
0041ddfb  8db394010000              LEA ESI,[EBX + 0x194]
0041de01  c744246490010000          MOV dword ptr [ESP + local_5e0],0x190
LAB_0041de09:
0041de09  8b442434                  MOV EAX,dword ptr [ESP + local_610]
0041de0d  803800                    CMP byte ptr [EAX],0x0
0041de10  0f84ae020000              JZ LAB_0041e0c4
0041de16  8b06                      MOV EAX,dword ptr [ESI]
0041de18  8b9024030000              MOV EDX,dword ptr [EAX + 0x324]
0041de1e  83c9ff                    OR ECX,0xffffffff
0041de21  3bd1                      CMP EDX,ECX
0041de23  7e59                      JLE LAB_0041de7e
0041de25  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041de2b  33c0                      XOR EAX,EAX
0041de2d  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0041de33  0f8e8b020000              JLE LAB_0041e0c4
LAB_0041de39:
0041de39  8b39                      MOV EDI,dword ptr [ECX]
0041de3b  3997f4060000              CMP dword ptr [EDI + 0x6f4],EDX
0041de41  7419                      JZ LAB_0041de5c
0041de43  8bbbd4070000              MOV EDI,dword ptr [EBX + 0x7d4]
0041de49  83c001                    ADD EAX,0x1
0041de4c  83c104                    ADD ECX,0x4
0041de4f  3b878023d804              CMP EAX,dword ptr [EDI + 0x4d82380]
0041de55  7ce2                      JL LAB_0041de39
0041de57  e968020000                JMP LAB_0041e0c4
LAB_0041de5c:
0041de5c  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041de62  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0041de65  8b16                      MOV EDX,dword ptr [ESI]
0041de67  898268030000              MOV dword ptr [EDX + 0x368],EAX
0041de6d  8b0e                      MOV ECX,dword ptr [ESI]
0041de6f  c78124030000ffffffff      MOV dword ptr [ECX + 0x324],0xffffffff
0041de79  e946020000                JMP LAB_0041e0c4
LAB_0041de7e:
0041de7e  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041de84  83baf406000032            CMP dword ptr [EDX + 0x6f4],0x32
0041de8b  7553                      JNZ LAB_0041dee0
0041de8d  833d2884450000            CMP dword ptr [DAT_00458428],0x0  ; DAT_00458428
0041de94  754a                      JNZ LAB_0041dee0
0041de96  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041de9c  33c0                      XOR EAX,EAX
0041de9e  39828023d804              CMP dword ptr [EDX + 0x4d82380],EAX
0041dea4  0f8e1a020000              JLE LAB_0041e0c4
0041deaa  8bca                      MOV ECX,EDX
LAB_0041deac:
0041deac  8b39                      MOV EDI,dword ptr [ECX]
0041deae  83bff406000006            CMP dword ptr [EDI + 0x6f4],0x6
0041deb5  7419                      JZ LAB_0041ded0
0041deb7  8bbbd4070000              MOV EDI,dword ptr [EBX + 0x7d4]
0041debd  83c001                    ADD EAX,0x1
0041dec0  83c104                    ADD ECX,0x4
0041dec3  3b878023d804              CMP EAX,dword ptr [EDI + 0x4d82380]
0041dec9  7ce1                      JL LAB_0041deac
0041decb  e9f4010000                JMP LAB_0041e0c4
LAB_0041ded0:
0041ded0  8b0c82                    MOV ECX,dword ptr [EDX + EAX*0x4]
0041ded3  8b06                      MOV EAX,dword ptr [ESI]
0041ded5  898868030000              MOV dword ptr [EAX + 0x368],ECX
0041dedb  e9e4010000                JMP LAB_0041e0c4
LAB_0041dee0:
0041dee0  398828030000              CMP dword ptr [EAX + 0x328],ECX
0041dee6  0f8ed8010000              JLE LAB_0041e0c4
0041deec  8bb82c030000              MOV EDI,dword ptr [EAX + 0x32c]
0041def2  898828030000              MOV dword ptr [EAX + 0x328],ECX
0041def8  8b16                      MOV EDX,dword ptr [ESI]
0041defa  c7823803000084030000      MOV dword ptr [EDX + 0x338],0x384
0041df04  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041df0a  33c9                      XOR ECX,ECX
0041df0c  39888023d804              CMP dword ptr [EAX + 0x4d82380],ECX
0041df12  894c2454                  MOV dword ptr [ESP + local_5f0],ECX
0041df16  0f8e9c000000              JLE LAB_0041dfb8
0041df1c  ddd8                      FSTP ST0
LAB_0041df1e:
0041df1e  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041df24  8b048a                    MOV EAX,dword ptr [EDX + ECX*0x4]
0041df27  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
0041df2d  8944244c                  MOV dword ptr [ESP + local_5f8],EAX
0041df31  8b06                      MOV EAX,dword ptr [ESI]
0041df33  3b9030030000              CMP EDX,dword ptr [EAX + 0x330]
0041df39  750c                      JNZ LAB_0041df47
0041df3b  8b54244c                  MOV EDX,dword ptr [ESP + local_5f8]
0041df3f  899068030000              MOV dword ptr [EAX + 0x368],EDX
0041df45  eb56                      JMP LAB_0041df9d
LAB_0041df47:
0041df47  3b9034030000              CMP EDX,dword ptr [EAX + 0x334]
0041df4d  754e                      JNZ LAB_0041df9d
0041df4f  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041df56  894c2444                  MOV dword ptr [ESP + local_600],ECX
0041df5a  e87182feff                CALL FUN_004061d0  ; FUN_004061d0
0041df5f  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0041df65  8b442444                  MOV EAX,dword ptr [ESP + local_600]
0041df69  8b4c244c                  MOV ECX,dword ptr [ESP + local_5f8]
0041df6d  898868030000              MOV dword ptr [EAX + 0x368],ECX
0041df73  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
0041df79  dd5858                    FSTP double ptr [EAX + 0x58]
0041df7c  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
0041df82  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
0041df88  8b4c2454                  MOV ECX,dword ptr [ESP + local_5f0]
0041df8c  dd5860                    FSTP double ptr [EAX + 0x60]
0041df8f  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041df95  dd5868                    FSTP double ptr [EAX + 0x68]
0041df98  c6443b0401                MOV byte ptr [EBX + EDI*0x1 + 0x4],0x1
LAB_0041df9d:
0041df9d  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041dfa3  83c101                    ADD ECX,0x1
0041dfa6  3b8a8023d804              CMP ECX,dword ptr [EDX + 0x4d82380]
0041dfac  894c2454                  MOV dword ptr [ESP + local_5f0],ECX
0041dfb0  0f8c68ffffff              JL LAB_0041df1e
0041dfb6  d9ee                      FLDZ
LAB_0041dfb8:
0041dfb8  8b06                      MOV EAX,dword ptr [ESI]
0041dfba  8b80fc020000              MOV EAX,dword ptr [EAX + 0x2fc]
0041dfc0  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041dfc7  99                        CDQ
0041dfc8  2bc2                      SUB EAX,EDX
0041dfca  d1f8                      SAR EAX,0x1
0041dfcc  8981fc020000              MOV dword ptr [ECX + 0x2fc],EAX
0041dfd2  8b16                      MOV EDX,dword ptr [ESI]
0041dfd4  8b8200030000              MOV EAX,dword ptr [EDX + 0x300]
0041dfda  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041dfe1  99                        CDQ
0041dfe2  2bc2                      SUB EAX,EDX
0041dfe4  d1f8                      SAR EAX,0x1
0041dfe6  898100030000              MOV dword ptr [ECX + 0x300],EAX
0041dfec  8b0e                      MOV ECX,dword ptr [ESI]
0041dfee  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
0041dff4  99                        CDQ
0041dff5  2bc2                      SUB EAX,EDX
0041dff7  d1f8                      SAR EAX,0x1
0041dff9  8981fc020000              MOV dword ptr [ECX + 0x2fc],EAX
0041dfff  8b0e                      MOV ECX,dword ptr [ESI]
0041e001  8b8100030000              MOV EAX,dword ptr [ECX + 0x300]
0041e007  99                        CDQ
0041e008  2bc2                      SUB EAX,EDX
0041e00a  d1f8                      SAR EAX,0x1
0041e00c  898100030000              MOV dword ptr [ECX + 0x300],EAX
0041e012  8b16                      MOV EDX,dword ptr [ESI]
0041e014  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
0041e017  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e01e  894810                    MOV dword ptr [EAX + 0x10],ECX
0041e021  8b16                      MOV EDX,dword ptr [ESI]
0041e023  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
0041e026  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e02d  894818                    MOV dword ptr [EAX + 0x18],ECX
0041e030  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e037  33c9                      XOR ECX,ECX
0041e039  894a14                    MOV dword ptr [EDX + 0x14],ECX
0041e03c  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e043  db4010                    FILD dword ptr [EAX + 0x10]
0041e046  dd5858                    FSTP double ptr [EAX + 0x58]
0041e049  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e050  db4018                    FILD dword ptr [EAX + 0x18]
0041e053  dd5868                    FSTP double ptr [EAX + 0x68]
0041e056  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e05d  dd5060                    FST double ptr [EAX + 0x60]
0041e060  8b16                      MOV EDX,dword ptr [ESI]
0041e062  dd5240                    FST double ptr [EDX + 0x40]
0041e065  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e06c  dd5040                    FST double ptr [EAX + 0x40]
0041e06f  8b16                      MOV EDX,dword ptr [ESI]
0041e071  b001                      MOV AL,0x1
0041e073  2a8280000000              SUB AL,byte ptr [EDX + 0x80]
0041e079  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e080  888280000000              MOV byte ptr [EDX + 0x80],AL
0041e086  8b16                      MOV EDX,dword ptr [ESI]
0041e088  b870000000                MOV EAX,0x70
0041e08d  894270                    MOV dword ptr [EDX + 0x70],EAX
0041e090  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e097  894270                    MOV dword ptr [EDX + 0x70],EAX
0041e09a  8b06                      MOV EAX,dword ptr [ESI]
0041e09c  898808030000              MOV dword ptr [EAX + 0x308],ECX
0041e0a2  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e0a9  898a08030000              MOV dword ptr [EDX + 0x308],ECX
0041e0af  8b06                      MOV EAX,dword ptr [ESI]
0041e0b1  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e0b8  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
0041e0be  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0041e0c4:
0041e0c4  b801000000                MOV EAX,0x1
0041e0c9  01442434                  ADD dword ptr [ESP + local_610],EAX
0041e0cd  83c604                    ADD ESI,0x4
0041e0d0  29442464                  SUB dword ptr [ESP + local_5e0],EAX
0041e0d4  0f852ffdffff              JNZ LAB_0041de09
0041e0da  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0041e0df  ddd8                      FSTP ST0
0041e0e1  83f802                    CMP EAX,0x2
0041e0e4  750c                      JNZ LAB_0041e0f2
0041e0e6  c70520d044001c000000      MOV dword ptr [DAT_0044d020],0x1c  ; DAT_0044d020
0041e0f0  eb27                      JMP LAB_0041e119
LAB_0041e0f2:
0041e0f2  83f803                    CMP EAX,0x3
0041e0f5  750c                      JNZ LAB_0041e103
0041e0f7  c70520d0440080000000      MOV dword ptr [DAT_0044d020],0x80  ; DAT_0044d020
0041e101  eb16                      JMP LAB_0041e119
LAB_0041e103:
0041e103  83e804                    SUB EAX,0x4
0041e106  f7d8                      NEG EAX
0041e108  1bc0                      SBB EAX,EAX
0041e10a  2538ffffff                AND EAX,0xffffff38
0041e10f  05ca000000                ADD EAX,0xca
0041e114  a320d04400                MOV [DAT_0044d020],EAX  ; DAT_0044d020
LAB_0041e119:
0041e119  33f6                      XOR ESI,ESI
0041e11b  8bcb                      MOV ECX,EBX
0041e11d  8935dc0b4500              MOV dword ptr [DAT_00450bdc],ESI  ; DAT_00450bdc
0041e123  e8483b0100                CALL FUN_00431c70  ; FUN_00431c70
0041e128  3935880b4500              CMP dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
0041e12e  0f8461490000              JZ LAB_00422a95
0041e134  bf0a000000                MOV EDI,0xa
0041e139  393d20d04400              CMP dword ptr [DAT_0044d020],EDI  ; DAT_0044d020
0041e13f  0f8450490000              JZ LAB_00422a95
0041e145  3935ac884500              CMP dword ptr [DAT_004588ac],ESI  ; DAT_004588ac
0041e14b  c7056011450006000000      MOV dword ptr [DAT_00451160],0x6  ; DAT_00451160
0041e155  7422                      JZ LAB_0041e179
0041e157  e8a4fd0100                CALL FUN_0043df00  ; FUN_0043df00
0041e15c  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0041e161  8b88b80b6300              MOV ECX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]
0041e167  890d28844500              MOV dword ptr [DAT_00458428],ECX  ; DAT_00458428
0041e16d  8b90bc0b6300              MOV EDX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]
0041e173  89152c844500              MOV dword ptr [DAT_0045842c],EDX  ; DAT_0045842c
LAB_0041e179:
0041e179  8935880b4500              MOV dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
0041e17f  8935840b4500              MOV dword ptr [DAT_00450b84],ESI  ; DAT_00450b84
0041e185  893d20d04400              MOV dword ptr [DAT_0044d020],EDI  ; DAT_0044d020
0041e18b  e905490000                JMP LAB_00422a95
LAB_0041e190:
0041e190  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e197  7509                      JNZ LAB_0041e1a2
LAB_0041e199:
0041e199  83ff02                    CMP EDI,0x2
0041e19c  7404                      JZ LAB_0041e1a2
0041e19e  85ff                      TEST EDI,EDI
0041e1a0  752e                      JNZ LAB_0041e1d0
LAB_0041e1a2:
0041e1a2  b867666666                MOV EAX,0x66666667
0041e1a7  f7e9                      IMUL ECX
0041e1a9  c1fa02                    SAR EDX,0x2
0041e1ac  8bc2                      MOV EAX,EDX
0041e1ae  c1e81f                    SHR EAX,0x1f
0041e1b1  03c2                      ADD EAX,EDX
0041e1b3  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0041e1b6  03c9                      ADD ECX,ECX
0041e1b8  33d2                      XOR EDX,EDX
0041e1ba  890d940b4500              MOV dword ptr [DAT_00450b94],ECX  ; DAT_00450b94
0041e1c0  c705dc0b45005e010000      MOV dword ptr [DAT_00450bdc],0x15e  ; DAT_00450bdc
0041e1ca  89152c0c4500              MOV dword ptr [DAT_00450c2c],EDX  ; DAT_00450c2c
LAB_0041e1d0:
0041e1d0  8b06                      MOV EAX,dword ptr [ESI]
0041e1d2  80b8d100000001            CMP byte ptr [EAX + 0xd1],0x1
0041e1d9  7409                      JZ LAB_0041e1e4
0041e1db  80b8d200000001            CMP byte ptr [EAX + 0xd2],0x1
0041e1e2  755f                      JNZ LAB_0041e243
LAB_0041e1e4:
0041e1e4  85d2                      TEST EDX,EDX
0041e1e6  751b                      JNZ LAB_0041e203
0041e1e8  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e1ef  7524                      JNZ LAB_0041e215
0041e1f1  83ff01                    CMP EDI,0x1
0041e1f4  7516                      JNZ LAB_0041e20c
0041e1f6  bf03000000                MOV EDI,0x3
0041e1fb  893da80b4500              MOV dword ptr [DAT_00450ba8],EDI  ; DAT_00450ba8
0041e201  eb40                      JMP LAB_0041e243
LAB_0041e203:
0041e203  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e20a  7509                      JNZ LAB_0041e215
LAB_0041e20c:
0041e20c  83ff02                    CMP EDI,0x2
0041e20f  7404                      JZ LAB_0041e215
0041e211  85ff                      TEST EDI,EDI
0041e213  752e                      JNZ LAB_0041e243
LAB_0041e215:
0041e215  b867666666                MOV EAX,0x66666667
0041e21a  f7e9                      IMUL ECX
0041e21c  c1fa02                    SAR EDX,0x2
0041e21f  8bc2                      MOV EAX,EDX
0041e221  c1e81f                    SHR EAX,0x1f
0041e224  03c2                      ADD EAX,EDX
0041e226  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0041e229  03c9                      ADD ECX,ECX
0041e22b  33d2                      XOR EDX,EDX
0041e22d  890d940b4500              MOV dword ptr [DAT_00450b94],ECX  ; DAT_00450b94
0041e233  c705dc0b45005e010000      MOV dword ptr [DAT_00450bdc],0x15e  ; DAT_00450bdc
0041e23d  89152c0c4500              MOV dword ptr [DAT_00450c2c],EDX  ; DAT_00450c2c
LAB_0041e243:
0041e243  8b4604                    MOV EAX,dword ptr [ESI + 0x4]
0041e246  80b8d100000001            CMP byte ptr [EAX + 0xd1],0x1
0041e24d  7409                      JZ LAB_0041e258
0041e24f  80b8d200000001            CMP byte ptr [EAX + 0xd2],0x1
0041e256  755f                      JNZ LAB_0041e2b7
LAB_0041e258:
0041e258  85d2                      TEST EDX,EDX
0041e25a  751b                      JNZ LAB_0041e277
0041e25c  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e263  7524                      JNZ LAB_0041e289
0041e265  83ff01                    CMP EDI,0x1
0041e268  7516                      JNZ LAB_0041e280
0041e26a  bf03000000                MOV EDI,0x3
0041e26f  893da80b4500              MOV dword ptr [DAT_00450ba8],EDI  ; DAT_00450ba8
0041e275  eb40                      JMP LAB_0041e2b7
LAB_0041e277:
0041e277  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e27e  7509                      JNZ LAB_0041e289
LAB_0041e280:
0041e280  83ff02                    CMP EDI,0x2
0041e283  7404                      JZ LAB_0041e289
0041e285  85ff                      TEST EDI,EDI
0041e287  752e                      JNZ LAB_0041e2b7
LAB_0041e289:
0041e289  b867666666                MOV EAX,0x66666667
0041e28e  f7e9                      IMUL ECX
0041e290  c1fa02                    SAR EDX,0x2
0041e293  8bc2                      MOV EAX,EDX
0041e295  c1e81f                    SHR EAX,0x1f
0041e298  03c2                      ADD EAX,EDX
0041e29a  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0041e29d  03c9                      ADD ECX,ECX
0041e29f  33d2                      XOR EDX,EDX
0041e2a1  890d940b4500              MOV dword ptr [DAT_00450b94],ECX  ; DAT_00450b94
0041e2a7  c705dc0b45005e010000      MOV dword ptr [DAT_00450bdc],0x15e  ; DAT_00450bdc
0041e2b1  89152c0c4500              MOV dword ptr [DAT_00450c2c],EDX  ; DAT_00450c2c
LAB_0041e2b7:
0041e2b7  8b4608                    MOV EAX,dword ptr [ESI + 0x8]
0041e2ba  80b8d100000001            CMP byte ptr [EAX + 0xd1],0x1
0041e2c1  7409                      JZ LAB_0041e2cc
0041e2c3  80b8d200000001            CMP byte ptr [EAX + 0xd2],0x1
0041e2ca  755f                      JNZ LAB_0041e32b
LAB_0041e2cc:
0041e2cc  85d2                      TEST EDX,EDX
0041e2ce  751b                      JNZ LAB_0041e2eb
0041e2d0  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e2d7  7524                      JNZ LAB_0041e2fd
0041e2d9  83ff01                    CMP EDI,0x1
0041e2dc  7516                      JNZ LAB_0041e2f4
0041e2de  bf03000000                MOV EDI,0x3
0041e2e3  893da80b4500              MOV dword ptr [DAT_00450ba8],EDI  ; DAT_00450ba8
0041e2e9  eb40                      JMP LAB_0041e32b
LAB_0041e2eb:
0041e2eb  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041e2f2  7509                      JNZ LAB_0041e2fd
LAB_0041e2f4:
0041e2f4  83ff02                    CMP EDI,0x2
0041e2f7  7404                      JZ LAB_0041e2fd
0041e2f9  85ff                      TEST EDI,EDI
0041e2fb  752e                      JNZ LAB_0041e32b
LAB_0041e2fd:
0041e2fd  b867666666                MOV EAX,0x66666667
0041e302  f7e9                      IMUL ECX
0041e304  c1fa02                    SAR EDX,0x2
0041e307  8bc2                      MOV EAX,EDX
0041e309  c1e81f                    SHR EAX,0x1f
0041e30c  03c2                      ADD EAX,EDX
0041e30e  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0041e311  03c9                      ADD ECX,ECX
0041e313  33d2                      XOR EDX,EDX
0041e315  890d940b4500              MOV dword ptr [DAT_00450b94],ECX  ; DAT_00450b94
0041e31b  c705dc0b45005e010000      MOV dword ptr [DAT_00450bdc],0x15e  ; DAT_00450bdc
0041e325  89152c0c4500              MOV dword ptr [DAT_00450c2c],EDX  ; DAT_00450c2c
LAB_0041e32b:
0041e32b  83c610                    ADD ESI,0x10
0041e32e  836c243401                SUB dword ptr [ESP + local_610],0x1
0041e333  0f8567faffff              JNZ LAB_0041dda0
LAB_0041e339:
0041e339  33f6                      XOR ESI,ESI
0041e33b  8974243c                  MOV dword ptr [ESP + local_608],ESI
0041e33f  8dbb94010000              LEA EDI,[EBX + 0x194]
LAB_0041e345:
0041e345  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
0041e34a  0f84ca020000              JZ LAB_0041e61a
0041e350  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0041e355  8b0d900b4500              MOV ECX,dword ptr [DAT_00450b90]  ; DAT_00450b90
0041e35b  50                        PUSH EAX
0041e35c  51                        PUSH ECX
0041e35d  8b0f                      MOV ECX,dword ptr [EDI]
0041e35f  e81c4dffff                CALL FUN_00413080  ; FUN_00413080
0041e364  8b07                      MOV EAX,dword ptr [EDI]
0041e366  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0041e369  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041e36f  69d278010000              IMUL EDX,EDX,0x178
0041e375  81bc02ac07000090010000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x190
0041e380  7513                      JNZ LAB_0041e395
0041e382  833dd80b450000            CMP dword ptr [DAT_00450bd8],0x0  ; DAT_00450bd8
0041e389  750a                      JNZ LAB_0041e395
0041e38b  6a01                      PUSH 0x1
0041e38d  56                        PUSH ESI
0041e38e  8bcb                      MOV ECX,EBX
0041e390  e8db4efeff                CALL FUN_00403270  ; FUN_00403270
LAB_0041e395:
0041e395  8b07                      MOV EAX,dword ptr [EDI]
0041e397  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041e39a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041e3a0  69c978010000              IMUL ECX,ECX,0x178
0041e3a6  81bc11ac07000091010000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x191
0041e3b1  7513                      JNZ LAB_0041e3c6
0041e3b3  833dd80b450000            CMP dword ptr [DAT_00450bd8],0x0  ; DAT_00450bd8
0041e3ba  750a                      JNZ LAB_0041e3c6
0041e3bc  6a02                      PUSH 0x2
0041e3be  56                        PUSH ESI
0041e3bf  8bcb                      MOV ECX,EBX
0041e3c1  e8aa4efeff                CALL FUN_00403270  ; FUN_00403270
LAB_0041e3c6:
0041e3c6  8b07                      MOV EAX,dword ptr [EDI]
0041e3c8  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041e3cb  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041e3d1  69c978010000              IMUL ECX,ECX,0x178
0041e3d7  81bc11ac070000f4010000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x1f4
0041e3e2  751a                      JNZ LAB_0041e3fe
0041e3e4  83c9ff                    OR ECX,0xffffffff
0041e3e7  39883c030000              CMP dword ptr [EAX + 0x33c],ECX
0041e3ed  7408                      JZ LAB_0041e3f7
0041e3ef  398824030000              CMP dword ptr [EAX + 0x324],ECX
0041e3f5  7e07                      JLE LAB_0041e3fe
LAB_0041e3f7:
0041e3f7  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_0041e3fe:
0041e3fe  8b07                      MOV EAX,dword ptr [EDI]
0041e400  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041e403  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041e409  69c978010000              IMUL ECX,ECX,0x178
0041e40f  81bc11ac070000f5010000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x1f5
0041e41a  0f85fa010000              JNZ LAB_0041e61a
0041e420  8b903c030000              MOV EDX,dword ptr [EAX + 0x33c]
0041e426  83faff                    CMP EDX,-0x1
0041e429  0f8eeb010000              JLE LAB_0041e61a
0041e42f  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041e435  33c0                      XOR EAX,EAX
0041e437  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0041e43d  0f8ed7010000              JLE LAB_0041e61a
LAB_0041e443:
0041e443  8b31                      MOV ESI,dword ptr [ECX]
0041e445  3996f4060000              CMP dword ptr [ESI + 0x6f4],EDX
0041e44b  7419                      JZ LAB_0041e466
0041e44d  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
0041e453  83c001                    ADD EAX,0x1
0041e456  83c104                    ADD ECX,0x4
0041e459  3b868023d804              CMP EAX,dword ptr [ESI + 0x4d82380]
0041e45f  7ce2                      JL LAB_0041e443
0041e461  e9b4010000                JMP LAB_0041e61a
LAB_0041e466:
0041e466  8b0f                      MOV ECX,dword ptr [EDI]
0041e468  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0041e46e  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0041e474  899124030000              MOV dword ptr [ECX + 0x324],EDX
0041e47a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041e480  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0041e483  8b17                      MOV EDX,dword ptr [EDI]
0041e485  898268030000              MOV dword ptr [EDX + 0x368],EAX
0041e48b  8b0f                      MOV ECX,dword ptr [EDI]
0041e48d  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
0041e494  8d5305                    LEA EDX,[EBX + 0x5]
0041e497  8d8398010000              LEA EAX,[EBX + 0x198]
0041e49d  c744243450000000          MOV dword ptr [ESP + local_610],0x50
LAB_0041e4a5:
0041e4a5  807aff00                  CMP byte ptr [EDX + -0x1],0x0
0041e4a9  7442                      JZ LAB_0041e4ed
0041e4ab  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041e4ae  8b74243c                  MOV ESI,dword ptr [ESP + local_608]
0041e4b2  39b1f4020000              CMP dword ptr [ECX + 0x2f4],ESI
0041e4b8  7533                      JNZ LAB_0041e4ed
0041e4ba  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041e4c1  7e2a                      JLE LAB_0041e4ed
0041e4c3  8b0f                      MOV ECX,dword ptr [EDI]
0041e4c5  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041e4cb  8b70fc                    MOV ESI,dword ptr [EAX + -0x4]
0041e4ce  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041e4d4  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041e4d7  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041e4db  7d09                      JGE LAB_0041e4e6
0041e4dd  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041e4e4  eb07                      JMP LAB_0041e4ed
LAB_0041e4e6:
0041e4e6  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041e4ed:
0041e4ed  803a00                    CMP byte ptr [EDX],0x0
0041e4f0  743f                      JZ LAB_0041e531
0041e4f2  8b08                      MOV ECX,dword ptr [EAX]
0041e4f4  8b74243c                  MOV ESI,dword ptr [ESP + local_608]
0041e4f8  39b1f4020000              CMP dword ptr [ECX + 0x2f4],ESI
0041e4fe  7531                      JNZ LAB_0041e531
0041e500  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041e507  7e28                      JLE LAB_0041e531
0041e509  8b0f                      MOV ECX,dword ptr [EDI]
0041e50b  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041e511  8b30                      MOV ESI,dword ptr [EAX]
0041e513  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041e519  8b08                      MOV ECX,dword ptr [EAX]
0041e51b  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041e51f  7d09                      JGE LAB_0041e52a
0041e521  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041e528  eb07                      JMP LAB_0041e531
LAB_0041e52a:
0041e52a  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041e531:
0041e531  807a0100                  CMP byte ptr [EDX + 0x1],0x0
0041e535  7442                      JZ LAB_0041e579
0041e537  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041e53a  8b74243c                  MOV ESI,dword ptr [ESP + local_608]
0041e53e  39b1f4020000              CMP dword ptr [ECX + 0x2f4],ESI
0041e544  7533                      JNZ LAB_0041e579
0041e546  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041e54d  7e2a                      JLE LAB_0041e579
0041e54f  8b0f                      MOV ECX,dword ptr [EDI]
0041e551  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041e557  8b7004                    MOV ESI,dword ptr [EAX + 0x4]
0041e55a  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041e560  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041e563  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041e567  7d09                      JGE LAB_0041e572
0041e569  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041e570  eb07                      JMP LAB_0041e579
LAB_0041e572:
0041e572  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041e579:
0041e579  807a0200                  CMP byte ptr [EDX + 0x2],0x0
0041e57d  7442                      JZ LAB_0041e5c1
0041e57f  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041e582  8b74243c                  MOV ESI,dword ptr [ESP + local_608]
0041e586  39b1f4020000              CMP dword ptr [ECX + 0x2f4],ESI
0041e58c  7533                      JNZ LAB_0041e5c1
0041e58e  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041e595  7e2a                      JLE LAB_0041e5c1
0041e597  8b0f                      MOV ECX,dword ptr [EDI]
0041e599  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041e59f  8b7008                    MOV ESI,dword ptr [EAX + 0x8]
0041e5a2  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041e5a8  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041e5ab  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041e5af  7d09                      JGE LAB_0041e5ba
0041e5b1  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041e5b8  eb07                      JMP LAB_0041e5c1
LAB_0041e5ba:
0041e5ba  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041e5c1:
0041e5c1  807a0300                  CMP byte ptr [EDX + 0x3],0x0
0041e5c5  7442                      JZ LAB_0041e609
0041e5c7  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041e5ca  8b74243c                  MOV ESI,dword ptr [ESP + local_608]
0041e5ce  39b1f4020000              CMP dword ptr [ECX + 0x2f4],ESI
0041e5d4  7533                      JNZ LAB_0041e609
0041e5d6  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041e5dd  7e2a                      JLE LAB_0041e609
0041e5df  8b0f                      MOV ECX,dword ptr [EDI]
0041e5e1  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041e5e7  8b700c                    MOV ESI,dword ptr [EAX + 0xc]
0041e5ea  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041e5f0  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041e5f3  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041e5f7  7d09                      JGE LAB_0041e602
0041e5f9  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041e600  eb07                      JMP LAB_0041e609
LAB_0041e602:
0041e602  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041e609:
0041e609  83c014                    ADD EAX,0x14
0041e60c  83c205                    ADD EDX,0x5
0041e60f  836c243401                SUB dword ptr [ESP + local_610],0x1
0041e614  0f858bfeffff              JNZ LAB_0041e4a5
LAB_0041e61a:
0041e61a  8b74243c                  MOV ESI,dword ptr [ESP + local_608]
0041e61e  83c601                    ADD ESI,0x1
0041e621  83c704                    ADD EDI,0x4
0041e624  81fe90010000              CMP ESI,0x190
0041e62a  8974243c                  MOV dword ptr [ESP + local_608],ESI
0041e62e  0f8c11fdffff              JL LAB_0041e345
0041e634  33ff                      XOR EDI,EDI
0041e636  eb08                      JMP LAB_0041e640
LAB_0041e640:
0041e640  807c3b0400                CMP byte ptr [EBX + EDI*0x1 + 0x4],0x0
0041e645  0f8477080000              JZ LAB_0041eec2
0041e64b  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e652  e839fefeff                CALL FUN_0040e490  ; FUN_0040e490
0041e657  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e65e  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0041e661  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041e667  69d278010000              IMUL EDX,EDX,0x178
0041e66d  81bc02ac0700000e270000    CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0x270e
0041e678  7505                      JNZ LAB_0041e67f
0041e67a  c6443b0400                MOV byte ptr [EBX + EDI*0x1 + 0x4],0x0
LAB_0041e67f:
0041e67f  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e686  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041e689  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041e68f  69c978010000              IMUL ECX,ECX,0x178
0041e695  83bc11ac0700000e          CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0xe
0041e69d  0f85c3050000              JNZ LAB_0041ec66
0041e6a3  33c9                      XOR ECX,ECX
0041e6a5  3988fc020000              CMP dword ptr [EAX + 0x2fc],ECX
0041e6ab  0f8fb5050000              JG LAB_0041ec66
0041e6b1  3988f4020000              CMP dword ptr [EAX + 0x2f4],ECX
0041e6b7  7d12                      JGE LAB_0041e6cb
0041e6b9  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
0041e6c0  7409                      JZ LAB_0041e6cb
0041e6c2  83ff14                    CMP EDI,0x14
0041e6c5  0f8c9b050000              JL LAB_0041ec66
LAB_0041e6cb:
0041e6cb  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0041e6ce  3bd1                      CMP EDX,ECX
0041e6d0  0f8e90050000              JLE LAB_0041ec66
0041e6d6  83fa05                    CMP EDX,0x5
0041e6d9  0f8d87050000              JGE LAB_0041ec66
0041e6df  398814030000              CMP dword ptr [EAX + 0x314],ECX
0041e6e5  0f8e84020000              JLE LAB_0041e96f
0041e6eb  8b9010030000              MOV EDX,dword ptr [EAX + 0x310]
0041e6f1  89900c030000              MOV dword ptr [EAX + 0x30c],EDX
0041e6f7  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e6fe  898808030000              MOV dword ptr [EAX + 0x308],ECX
0041e704  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e70b  8b9014030000              MOV EDX,dword ptr [EAX + 0x314]
0041e711  899004030000              MOV dword ptr [EAX + 0x304],EDX
0041e717  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e71e  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
0041e724  899000030000              MOV dword ptr [EAX + 0x300],EDX
0041e72a  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e731  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
0041e737  8990fc020000              MOV dword ptr [EAX + 0x2fc],EDX
0041e73d  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e744  898814030000              MOV dword ptr [EAX + 0x314],ECX
0041e74a  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e751  898a10030000              MOV dword ptr [EDX + 0x310],ECX
0041e757  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e75e  c7806403000001000000      MOV dword ptr [EAX + 0x364],0x1
0041e768  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e76f  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0041e775  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0041e77b  83f824                    CMP EAX,0x24
0041e77e  741e                      JZ LAB_0041e79e
0041e780  83f823                    CMP EAX,0x23
0041e783  7419                      JZ LAB_0041e79e
0041e785  83f822                    CMP EAX,0x22
0041e788  7414                      JZ LAB_0041e79e
0041e78a  83f821                    CMP EAX,0x21
0041e78d  740f                      JZ LAB_0041e79e
0041e78f  83f820                    CMP EAX,0x20
0041e792  740a                      JZ LAB_0041e79e
0041e794  83f81f                    CMP EAX,0x1f
0041e797  7405                      JZ LAB_0041e79e
0041e799  83f81e                    CMP EAX,0x1e
0041e79c  750a                      JNZ LAB_0041e7a8
LAB_0041e79e:
0041e79e  c781180300008c000000      MOV dword ptr [ECX + 0x318],0x8c
LAB_0041e7a8:
0041e7a8  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e7af  c74070db000000            MOV dword ptr [EAX + 0x70],0xdb
0041e7b6  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e7bd  c7818800000000000000      MOV dword ptr [ECX + 0x88],0x0
0041e7c7  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e7ce  c782b40000000a000000      MOV dword ptr [EDX + 0xb4],0xa
0041e7d8  83ceff                    OR ESI,0xffffffff
0041e7db  b832000000                MOV EAX,0x32
LAB_0041e7e0:
0041e7e0  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
0041e7e5  740c                      JZ LAB_0041e7f3
0041e7e7  83c001                    ADD EAX,0x1
0041e7ea  3d90010000                CMP EAX,0x190
0041e7ef  7cef                      JL LAB_0041e7e0
0041e7f1  eb02                      JMP LAB_0041e7f5
LAB_0041e7f3:
0041e7f3  8bf0                      MOV ESI,EAX
LAB_0041e7f5:
0041e7f5  83feff                    CMP ESI,-0x1
0041e7f8  0f8468040000              JZ LAB_0041ec66
0041e7fe  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041e804  33c0                      XOR EAX,EAX
0041e806  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0041e80c  0f8e54040000              JLE LAB_0041ec66
LAB_0041e812:
0041e812  8b11                      MOV EDX,dword ptr [ECX]
0041e814  81baf4060000e6030000      CMP dword ptr [EDX + 0x6f4],0x3e6
0041e81e  7419                      JZ LAB_0041e839
0041e820  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041e826  83c001                    ADD EAX,0x1
0041e829  83c104                    ADD ECX,0x4
0041e82c  3b828023d804              CMP EAX,dword ptr [EDX + 0x4d82380]
0041e832  7cde                      JL LAB_0041e812
0041e834  e92d040000                JMP LAB_0041ec66
LAB_0041e839:
0041e839  83f8ff                    CMP EAX,-0x1
0041e83c  0f8424040000              JZ LAB_0041ec66
0041e842  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041e848  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0041e84b  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e852  89442444                  MOV dword ptr [ESP + local_600],EAX
0041e856  894c245c                  MOV dword ptr [ESP + local_5e8],ECX
0041e85a  e87179feff                CALL FUN_004061d0  ; FUN_004061d0
0041e85f  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0041e865  8b44245c                  MOV EAX,dword ptr [ESP + local_5e8]
0041e869  8b4c2444                  MOV ECX,dword ptr [ESP + local_600]
0041e86d  898868030000              MOV dword ptr [EAX + 0x368],ECX
0041e873  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
0041e879  dd5858                    FSTP double ptr [EAX + 0x58]
0041e87c  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
0041e882  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
0041e888  dd5860                    FSTP double ptr [EAX + 0x60]
0041e88b  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041e891  dd5868                    FSTP double ptr [EAX + 0x68]
0041e894  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e89b  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
0041e89e  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e8a5  894810                    MOV dword ptr [EAX + 0x10],ECX
0041e8a8  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e8af  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
0041e8b2  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e8b9  894814                    MOV dword ptr [EAX + 0x14],ECX
0041e8bc  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e8c3  8b4218                    MOV EAX,dword ptr [EDX + 0x18]
0041e8c6  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e8cd  83c001                    ADD EAX,0x1
0041e8d0  894118                    MOV dword ptr [ECX + 0x18],EAX
0041e8d3  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e8da  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0041e8e0  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e8e7  898864030000              MOV dword ptr [EAX + 0x364],ECX
0041e8ed  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e8f4  dd4258                    FLD double ptr [EDX + 0x58]
0041e8f7  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e8fe  dd5858                    FSTP double ptr [EAX + 0x58]
0041e901  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e908  dd4160                    FLD double ptr [ECX + 0x60]
0041e90b  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e912  dd5a60                    FSTP double ptr [EDX + 0x60]
0041e915  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041e91c  dd4068                    FLD double ptr [EAX + 0x68]
0041e91f  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e926  dd5968                    FSTP double ptr [ECX + 0x68]
0041e929  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e930  d9ee                      FLDZ
0041e932  c7427006000000            MOV dword ptr [EDX + 0x70],0x6
0041e939  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e940  dd5040                    FST double ptr [EAX + 0x40]
0041e943  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e94a  dd5148                    FST double ptr [ECX + 0x48]
0041e94d  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e954  dd5a50                    FSTP double ptr [EDX + 0x50]
0041e957  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041e95e  c6808000000000            MOV byte ptr [EAX + 0x80],0x0
0041e965  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
0041e96a  e9f7020000                JMP LAB_0041ec66
LAB_0041e96f:
0041e96f  83b80c03000002            CMP dword ptr [EAX + 0x30c],0x2
0041e976  7d0a                      JGE LAB_0041e982
0041e978  c6443b0400                MOV byte ptr [EBX + EDI*0x1 + 0x4],0x0
0041e97d  e9e4020000                JMP LAB_0041ec66
LAB_0041e982:
0041e982  83800c030000ff            ADD dword ptr [EAX + 0x30c],-0x1
0041e989  bafcffffff                MOV EDX,0xfffffffc
0041e98e  2bd3                      SUB EDX,EBX
0041e990  89542434                  MOV dword ptr [ESP + local_610],EDX
0041e994  bafdffffff                MOV EDX,0xfffffffd
0041e999  2bd3                      SUB EDX,EBX
0041e99b  8954244c                  MOV dword ptr [ESP + local_5f8],EDX
0041e99f  bafeffffff                MOV EDX,0xfffffffe
0041e9a4  2bd3                      SUB EDX,EBX
0041e9a6  89542454                  MOV dword ptr [ESP + local_5f0],EDX
0041e9aa  83caff                    OR EDX,0xffffffff
0041e9ad  2bd3                      SUB EDX,EBX
0041e9af  89542460                  MOV dword ptr [ESP + local_5e4],EDX
0041e9b3  33f6                      XOR ESI,ESI
0041e9b5  bafbffffff                MOV EDX,0xfffffffb
0041e9ba  8d4b05                    LEA ECX,[EBX + 0x5]
0041e9bd  2bd3                      SUB EDX,EBX
0041e9bf  89742440                  MOV dword ptr [ESP + local_604],ESI
0041e9c3  89742438                  MOV dword ptr [ESP + local_60c],ESI
0041e9c7  894c243c                  MOV dword ptr [ESP + local_608],ECX
0041e9cb  8d8398010000              LEA EAX,[EBX + 0x198]
0041e9d1  89542458                  MOV dword ptr [ESP + local_5ec],EDX
LAB_0041e9d5:
0041e9d5  8079ff01                  CMP byte ptr [ECX + -0x1],0x1
0041e9d9  754a                      JNZ LAB_0041ea25
0041e9db  8b542458                  MOV EDX,dword ptr [ESP + local_5ec]
0041e9df  03d1                      ADD EDX,ECX
0041e9e1  3bfa                      CMP EDI,EDX
0041e9e3  7440                      JZ LAB_0041ea25
0041e9e5  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]
0041e9e8  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041e9ee  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0041e9f5  752e                      JNZ LAB_0041ea25
0041e9f7  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041e9fa  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ea01  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041ea07  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
0041ea0d  7512                      JNZ LAB_0041ea21
0041ea0f  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041ea12  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
0041ea15  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041ea18  01542438                  ADD dword ptr [ESP + local_60c],EDX
0041ea1c  8344244001                ADD dword ptr [ESP + local_604],0x1
LAB_0041ea21:
0041ea21  8b4c243c                  MOV ECX,dword ptr [ESP + local_608]
LAB_0041ea25:
0041ea25  803901                    CMP byte ptr [ECX],0x1
0041ea28  7547                      JNZ LAB_0041ea71
0041ea2a  8b542434                  MOV EDX,dword ptr [ESP + local_610]
0041ea2e  03d1                      ADD EDX,ECX
0041ea30  3bfa                      CMP EDI,EDX
0041ea32  743d                      JZ LAB_0041ea71
0041ea34  8b10                      MOV EDX,dword ptr [EAX]
0041ea36  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041ea3c  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0041ea43  752c                      JNZ LAB_0041ea71
0041ea45  8b08                      MOV ECX,dword ptr [EAX]
0041ea47  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ea4e  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041ea54  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
0041ea5a  7511                      JNZ LAB_0041ea6d
0041ea5c  8b08                      MOV ECX,dword ptr [EAX]
0041ea5e  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
0041ea61  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041ea64  01542438                  ADD dword ptr [ESP + local_60c],EDX
0041ea68  8344244001                ADD dword ptr [ESP + local_604],0x1
LAB_0041ea6d:
0041ea6d  8b4c243c                  MOV ECX,dword ptr [ESP + local_608]
LAB_0041ea71:
0041ea71  80790101                  CMP byte ptr [ECX + 0x1],0x1
0041ea75  754a                      JNZ LAB_0041eac1
0041ea77  8b54244c                  MOV EDX,dword ptr [ESP + local_5f8]
0041ea7b  03d1                      ADD EDX,ECX
0041ea7d  3bfa                      CMP EDI,EDX
0041ea7f  7440                      JZ LAB_0041eac1
0041ea81  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0041ea84  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041ea8a  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0041ea91  752e                      JNZ LAB_0041eac1
0041ea93  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041ea96  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ea9d  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041eaa3  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
0041eaa9  7512                      JNZ LAB_0041eabd
0041eaab  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041eaae  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
0041eab1  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041eab4  01542438                  ADD dword ptr [ESP + local_60c],EDX
0041eab8  8344244001                ADD dword ptr [ESP + local_604],0x1
LAB_0041eabd:
0041eabd  8b4c243c                  MOV ECX,dword ptr [ESP + local_608]
LAB_0041eac1:
0041eac1  80790201                  CMP byte ptr [ECX + 0x2],0x1
0041eac5  754a                      JNZ LAB_0041eb11
0041eac7  8b542454                  MOV EDX,dword ptr [ESP + local_5f0]
0041eacb  03d1                      ADD EDX,ECX
0041eacd  3bfa                      CMP EDI,EDX
0041eacf  7440                      JZ LAB_0041eb11
0041ead1  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0041ead4  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041eada  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0041eae1  752e                      JNZ LAB_0041eb11
0041eae3  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041eae6  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041eaed  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041eaf3  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
0041eaf9  7512                      JNZ LAB_0041eb0d
0041eafb  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041eafe  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
0041eb01  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041eb04  01542438                  ADD dword ptr [ESP + local_60c],EDX
0041eb08  8344244001                ADD dword ptr [ESP + local_604],0x1
LAB_0041eb0d:
0041eb0d  8b4c243c                  MOV ECX,dword ptr [ESP + local_608]
LAB_0041eb11:
0041eb11  80790301                  CMP byte ptr [ECX + 0x3],0x1
0041eb15  754a                      JNZ LAB_0041eb61
0041eb17  8b542460                  MOV EDX,dword ptr [ESP + local_5e4]
0041eb1b  03d1                      ADD EDX,ECX
0041eb1d  3bfa                      CMP EDI,EDX
0041eb1f  7440                      JZ LAB_0041eb61
0041eb21  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
0041eb24  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041eb2a  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0041eb31  752e                      JNZ LAB_0041eb61
0041eb33  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041eb36  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041eb3d  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041eb43  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
0041eb49  7512                      JNZ LAB_0041eb5d
0041eb4b  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041eb4e  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
0041eb51  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041eb54  01542438                  ADD dword ptr [ESP + local_60c],EDX
0041eb58  8344244001                ADD dword ptr [ESP + local_604],0x1
LAB_0041eb5d:
0041eb5d  8b4c243c                  MOV ECX,dword ptr [ESP + local_608]
LAB_0041eb61:
0041eb61  8b542458                  MOV EDX,dword ptr [ESP + local_5ec]
0041eb65  83c105                    ADD ECX,0x5
0041eb68  03d1                      ADD EDX,ECX
0041eb6a  83c014                    ADD EAX,0x14
0041eb6d  81fa90010000              CMP EDX,0x190
0041eb73  894c243c                  MOV dword ptr [ESP + local_608],ECX
0041eb77  0f8c58feffff              JL LAB_0041e9d5
0041eb7d  6a33                      PUSH 0x33
0041eb7f  6890000000                PUSH 0x90
0041eb84  e8e785ffff                CALL FUN_00417170  ; FUN_00417170
0041eb89  8944244c                  MOV dword ptr [ESP + local_600],EAX
0041eb8d  db44244c                  FILD dword ptr [ESP + local_600]
0041eb91  8bc6                      MOV EAX,ESI
0041eb93  8b742448                  MOV ESI,dword ptr [ESP + local_604]
0041eb97  99                        CDQ
0041eb98  f7fe                      IDIV ESI
0041eb9a  6a1f                      PUSH 0x1f
0041eb9c  6891000000                PUSH 0x91
0041eba1  89442454                  MOV dword ptr [ESP + local_600],EAX
0041eba5  db442454                  FILD dword ptr [ESP + local_600]
0041eba9  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ebb0  dec1                      FADDP
0041ebb2  dc25b0924400              FSUB double ptr [DAT_004492b0]  ; DAT_004492b0
0041ebb8  dd5858                    FSTP double ptr [EAX + 0x58]
0041ebbb  e8b085ffff                CALL FUN_00417170  ; FUN_00417170
0041ebc0  89442454                  MOV dword ptr [ESP + local_600],EAX
0041ebc4  db442454                  FILD dword ptr [ESP + local_600]
0041ebc8  8b442448                  MOV EAX,dword ptr [ESP + local_60c]
0041ebcc  99                        CDQ
0041ebcd  83c410                    ADD ESP,0x10
0041ebd0  f7fe                      IDIV ESI
0041ebd2  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ebd9  89442444                  MOV dword ptr [ESP + local_600],EAX
0041ebdd  db442444                  FILD dword ptr [ESP + local_600]
0041ebe1  dec1                      FADDP
0041ebe3  dc2570794400              FSUB double ptr [DAT_00447970]  ; DAT_00447970
0041ebe9  dd5968                    FSTP double ptr [ECX + 0x68]
0041ebec  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ebf3  c78208030000f4010000      MOV dword ptr [EDX + 0x308],0x1f4
0041ebfd  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec04  8b8804030000              MOV ECX,dword ptr [EAX + 0x304]
0041ec0a  898800030000              MOV dword ptr [EAX + 0x300],ECX
0041ec10  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec17  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
0041ec1d  8990fc020000              MOV dword ptr [EAX + 0x2fc],EDX
0041ec23  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec2a  c7400814000000            MOV dword ptr [EAX + 0x8],0x14
0041ec31  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec38  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041ec3f  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec46  c74214d4feffff            MOV dword ptr [EDX + 0x14],0xfffffed4
0041ec4d  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec54  db4014                    FILD dword ptr [EAX + 0x14]
0041ec57  dd5860                    FSTP double ptr [EAX + 0x60]
0041ec5a  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec61  d9ee                      FLDZ
0041ec63  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_0041ec66:
0041ec66  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ec6d  83b824030000ff            CMP dword ptr [EAX + 0x324],-0x1
0041ec74  0f8e48020000              JLE LAB_0041eec2
0041ec7a  80b8dc00000003            CMP byte ptr [EAX + 0xdc],0x3
0041ec81  0f853b020000              JNZ LAB_0041eec2
0041ec87  83781400                  CMP dword ptr [EAX + 0x14],0x0
0041ec8b  0f8531020000              JNZ LAB_0041eec2
0041ec91  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041ec98  0f8e24020000              JLE LAB_0041eec2
0041ec9e  c680dc00000000            MOV byte ptr [EAX + 0xdc],0x0
0041eca5  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041ecab  83b98023d80400            CMP dword ptr [ECX + 0x4d82380],0x0
0041ecb2  c744243400000000          MOV dword ptr [ESP + local_610],0x0
0041ecba  0f8e02020000              JLE LAB_0041eec2
0041ecc0  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ecc7  8b9024030000              MOV EDX,dword ptr [EAX + 0x324]
0041eccd  89542444                  MOV dword ptr [ESP + local_600],EDX
0041ecd1  8bc1                      MOV EAX,ECX
LAB_0041ecd3:
0041ecd3  8b10                      MOV EDX,dword ptr [EAX]
0041ecd5  8b742444                  MOV ESI,dword ptr [ESP + local_600]
0041ecd9  39b2f4060000              CMP dword ptr [EDX + 0x6f4],ESI
0041ecdf  8b542434                  MOV EDX,dword ptr [ESP + local_610]
0041ece3  741d                      JZ LAB_0041ed02
0041ece5  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
0041eceb  83c201                    ADD EDX,0x1
0041ecee  83c004                    ADD EAX,0x4
0041ecf1  3b968023d804              CMP EDX,dword ptr [ESI + 0x4d82380]
0041ecf7  89542434                  MOV dword ptr [ESP + local_610],EDX
0041ecfb  7cd6                      JL LAB_0041ecd3
0041ecfd  e9c0010000                JMP LAB_0041eec2
LAB_0041ed02:
0041ed02  8b0c91                    MOV ECX,dword ptr [ECX + EDX*0x4]
0041ed05  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ed0c  898868030000              MOV dword ptr [EAX + 0x368],ECX
0041ed12  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ed19  c74070f5000000            MOV dword ptr [EAX + 0x70],0xf5
0041ed20  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ed27  8d4305                    LEA EAX,[EBX + 0x5]
0041ed2a  89442438                  MOV dword ptr [ESP + local_60c],EAX
0041ed2e  c78124030000ffffffff      MOV dword ptr [ECX + 0x324],0xffffffff
0041ed38  8d8398010000              LEA EAX,[EBX + 0x198]
0041ed3e  c744243450000000          MOV dword ptr [ESP + local_610],0x50
LAB_0041ed46:
0041ed46  8b4c2438                  MOV ECX,dword ptr [ESP + local_60c]
0041ed4a  8079ff00                  CMP byte ptr [ECX + -0x1],0x0
0041ed4e  743f                      JZ LAB_0041ed8f
0041ed50  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041ed53  39b9f4020000              CMP dword ptr [ECX + 0x2f4],EDI
0041ed59  7534                      JNZ LAB_0041ed8f
0041ed5b  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041ed62  7e2b                      JLE LAB_0041ed8f
0041ed64  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041ed6a  8b0c91                    MOV ECX,dword ptr [ECX + EDX*0x4]
0041ed6d  8b70fc                    MOV ESI,dword ptr [EAX + -0x4]
0041ed70  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041ed76  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0041ed79  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041ed7d  7d09                      JGE LAB_0041ed88
0041ed7f  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041ed86  eb07                      JMP LAB_0041ed8f
LAB_0041ed88:
0041ed88  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041ed8f:
0041ed8f  8b4c2438                  MOV ECX,dword ptr [ESP + local_60c]
0041ed93  803900                    CMP byte ptr [ECX],0x0
0041ed96  743c                      JZ LAB_0041edd4
0041ed98  8b08                      MOV ECX,dword ptr [EAX]
0041ed9a  39b9f4020000              CMP dword ptr [ECX + 0x2f4],EDI
0041eda0  7532                      JNZ LAB_0041edd4
0041eda2  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041eda9  7e29                      JLE LAB_0041edd4
0041edab  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041edb1  8b0c91                    MOV ECX,dword ptr [ECX + EDX*0x4]
0041edb4  8b30                      MOV ESI,dword ptr [EAX]
0041edb6  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041edbc  8b08                      MOV ECX,dword ptr [EAX]
0041edbe  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041edc2  7d09                      JGE LAB_0041edcd
0041edc4  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041edcb  eb07                      JMP LAB_0041edd4
LAB_0041edcd:
0041edcd  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041edd4:
0041edd4  8b4c2438                  MOV ECX,dword ptr [ESP + local_60c]
0041edd8  80790100                  CMP byte ptr [ECX + 0x1],0x0
0041eddc  743f                      JZ LAB_0041ee1d
0041edde  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041ede1  39b9f4020000              CMP dword ptr [ECX + 0x2f4],EDI
0041ede7  7534                      JNZ LAB_0041ee1d
0041ede9  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041edf0  7e2b                      JLE LAB_0041ee1d
0041edf2  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041edf8  8b0c91                    MOV ECX,dword ptr [ECX + EDX*0x4]
0041edfb  8b7004                    MOV ESI,dword ptr [EAX + 0x4]
0041edfe  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041ee04  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041ee07  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041ee0b  7d09                      JGE LAB_0041ee16
0041ee0d  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041ee14  eb07                      JMP LAB_0041ee1d
LAB_0041ee16:
0041ee16  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041ee1d:
0041ee1d  8b4c2438                  MOV ECX,dword ptr [ESP + local_60c]
0041ee21  80790200                  CMP byte ptr [ECX + 0x2],0x0
0041ee25  743f                      JZ LAB_0041ee66
0041ee27  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041ee2a  39b9f4020000              CMP dword ptr [ECX + 0x2f4],EDI
0041ee30  7534                      JNZ LAB_0041ee66
0041ee32  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041ee39  7e2b                      JLE LAB_0041ee66
0041ee3b  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041ee41  8b0c91                    MOV ECX,dword ptr [ECX + EDX*0x4]
0041ee44  8b7008                    MOV ESI,dword ptr [EAX + 0x8]
0041ee47  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041ee4d  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041ee50  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041ee54  7d09                      JGE LAB_0041ee5f
0041ee56  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041ee5d  eb07                      JMP LAB_0041ee66
LAB_0041ee5f:
0041ee5f  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041ee66:
0041ee66  8b4c2438                  MOV ECX,dword ptr [ESP + local_60c]
0041ee6a  80790300                  CMP byte ptr [ECX + 0x3],0x0
0041ee6e  743f                      JZ LAB_0041eeaf
0041ee70  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041ee73  39b9f4020000              CMP dword ptr [ECX + 0x2f4],EDI
0041ee79  7534                      JNZ LAB_0041eeaf
0041ee7b  83b9fc02000000            CMP dword ptr [ECX + 0x2fc],0x0
0041ee82  7e2b                      JLE LAB_0041eeaf
0041ee84  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041ee8a  8b0c91                    MOV ECX,dword ptr [ECX + EDX*0x4]
0041ee8d  8b700c                    MOV ESI,dword ptr [EAX + 0xc]
0041ee90  898e68030000              MOV dword ptr [ESI + 0x368],ECX
0041ee96  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041ee99  83791400                  CMP dword ptr [ECX + 0x14],0x0
0041ee9d  7d09                      JGE LAB_0041eea8
0041ee9f  c74170d4000000            MOV dword ptr [ECX + 0x70],0xd4
0041eea6  eb07                      JMP LAB_0041eeaf
LAB_0041eea8:
0041eea8  c7417000000000            MOV dword ptr [ECX + 0x70],0x0
LAB_0041eeaf:
0041eeaf  8344243805                ADD dword ptr [ESP + local_60c],0x5
0041eeb4  83c014                    ADD EAX,0x14
0041eeb7  836c243401                SUB dword ptr [ESP + local_610],0x1
0041eebc  0f8584feffff              JNZ LAB_0041ed46
LAB_0041eec2:
0041eec2  83c701                    ADD EDI,0x1
0041eec5  81ff90010000              CMP EDI,0x190
0041eecb  0f8c6ff7ffff              JL LAB_0041e640
0041eed1  8bcb                      MOV ECX,EBX
0041eed3  e8a890ffff                CALL FUN_00417f80  ; FUN_00417f80
0041eed8  833d5cd0440002            CMP dword ptr [DAT_0044d05c],0x2  ; DAT_0044d05c
0041eedf  750c                      JNZ LAB_0041eeed
0041eee1  c7055cd0440000000000      MOV dword ptr [DAT_0044d05c],0x0  ; DAT_0044d05c
0041eeeb  eb0e                      JMP LAB_0041eefb
LAB_0041eeed:
0041eeed  8b1560114500              MOV EDX,dword ptr [DAT_00451160]  ; DAT_00451160
0041eef3  52                        PUSH EDX
0041eef4  8bcb                      MOV ECX,EBX
0041eef6  e885a4ffff                CALL FUN_00419380  ; FUN_00419380
LAB_0041eefb:
0041eefb  33f6                      XOR ESI,ESI
0041eefd  8d8394010000              LEA EAX,[EBX + 0x194]
0041ef03  89355c114500              MOV dword ptr [DAT_0045115c],ESI  ; DAT_0045115c
0041ef09  8bf8                      MOV EDI,EAX
LAB_0041ef0b:
0041ef0b  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
0041ef10  7435                      JZ LAB_0041ef47
0041ef12  8b07                      MOV EAX,dword ptr [EDI]
0041ef14  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041ef1a  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
0041ef20  83f801                    CMP EAX,0x1
0041ef23  740f                      JZ LAB_0041ef34
0041ef25  83f802                    CMP EAX,0x2
0041ef28  740a                      JZ LAB_0041ef34
0041ef2a  83f804                    CMP EAX,0x4
0041ef2d  7405                      JZ LAB_0041ef34
0041ef2f  83f806                    CMP EAX,0x6
0041ef32  7507                      JNZ LAB_0041ef3b
LAB_0041ef34:
0041ef34  83055c11450001            ADD dword ptr [DAT_0045115c],0x1  ; DAT_0045115c
LAB_0041ef3b:
0041ef3b  85c0                      TEST EAX,EAX
0041ef3d  7508                      JNZ LAB_0041ef47
0041ef3f  56                        PUSH ESI
0041ef40  8bcb                      MOV ECX,EBX
0041ef42  e8b9f10000                CALL FUN_0042e100  ; FUN_0042e100
LAB_0041ef47:
0041ef47  83c601                    ADD ESI,0x1
0041ef4a  83c704                    ADD EDI,0x4
0041ef4d  81fe90010000              CMP ESI,0x190
0041ef53  7cb6                      JL LAB_0041ef0b
0041ef55  833d5c11450004            CMP dword ptr [DAT_0045115c],0x4  ; DAT_0045115c
0041ef5c  0f8d14030000              JGE LAB_0041f276
0041ef62  68c8000000                PUSH 0xc8
0041ef67  6892000000                PUSH 0x92
0041ef6c  e8ff81ffff                CALL FUN_00417170  ; FUN_00417170
0041ef71  83c408                    ADD ESP,0x8
0041ef74  85c0                      TEST EAX,EAX
0041ef76  0f85fa020000              JNZ LAB_0041f276
0041ef7c  b832000000                MOV EAX,0x32
LAB_0041ef81:
0041ef81  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
0041ef86  740c                      JZ LAB_0041ef94
0041ef88  83c001                    ADD EAX,0x1
0041ef8b  3d90010000                CMP EAX,0x190
0041ef90  7cef                      JL LAB_0041ef81
0041ef92  eb04                      JMP LAB_0041ef98
LAB_0041ef94:
0041ef94  8944244c                  MOV dword ptr [ESP + 0x4c],EAX
LAB_0041ef98:
0041ef98  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041ef9e  33f6                      XOR ESI,ESI
0041efa0  39b28023d804              CMP dword ptr [EDX + 0x4d82380],ESI
0041efa6  89742434                  MOV dword ptr [ESP + 0x34],ESI
0041efaa  0f8e7f000000              JLE LAB_0041f02f
0041efb0  8b3d60114500              MOV EDI,dword ptr [DAT_00451160]  ; DAT_00451160
0041efb6  eb08                      JMP LAB_0041efc0
LAB_0041efc0:
0041efc0  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041efc6  8b0cb0                    MOV ECX,dword ptr [EAX + ESI*0x4]
0041efc9  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0041efcf  83f864                    CMP EAX,0x64
0041efd2  7c4a                      JL LAB_0041f01e
0041efd4  3dc8000000                CMP EAX,0xc8
0041efd9  7d43                      JGE LAB_0041f01e
0041efdb  83f87a                    CMP EAX,0x7a
0041efde  7405                      JZ LAB_0041efe5
0041efe0  83f87b                    CMP EAX,0x7b
0041efe3  7527                      JNZ LAB_0041f00c
LAB_0041efe5:
0041efe5  6a02                      PUSH 0x2
0041efe7  6893000000                PUSH 0x93
0041efec  e87f81ffff                CALL FUN_00417170  ; FUN_00417170
0041eff1  83c408                    ADD ESP,0x8
0041eff4  85c0                      TEST EAX,EAX
0041eff6  7426                      JZ LAB_0041f01e
0041eff8  83ff02                    CMP EDI,0x2
0041effb  7421                      JZ LAB_0041f01e
0041effd  83ff03                    CMP EDI,0x3
0041f000  741c                      JZ LAB_0041f01e
0041f002  83ff01                    CMP EDI,0x1
0041f005  7417                      JZ LAB_0041f01e
0041f007  83ff04                    CMP EDI,0x4
0041f00a  7412                      JZ LAB_0041f01e
LAB_0041f00c:
0041f00c  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
0041f010  89b48414010000            MOV dword ptr [ESP + EAX*0x4 + 0x114],ESI
0041f017  83c001                    ADD EAX,0x1
0041f01a  89442434                  MOV dword ptr [ESP + 0x34],EAX
LAB_0041f01e:
0041f01e  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041f024  83c601                    ADD ESI,0x1
0041f027  3bb28023d804              CMP ESI,dword ptr [EDX + 0x4d82380]
0041f02d  7c91                      JL LAB_0041efc0
LAB_0041f02f:
0041f02f  833db40b450000            CMP dword ptr [DAT_00450bb4],0x0  ; DAT_00450bb4
0041f036  8b3d24d04400              MOV EDI,dword ptr [DAT_0044d024]  ; DAT_0044d024
0041f03c  6a1e                      PUSH 0x1e
0041f03e  752d                      JNZ LAB_0041f06d
0041f040  6894000000                PUSH 0x94
0041f045  e82681ffff                CALL FUN_00417170  ; FUN_00417170
0041f04a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041f050  8bf0                      MOV ESI,EAX
0041f052  8bc7                      MOV EAX,EDI
0041f054  69c090090000              IMUL EAX,EAX,0x990
0041f05a  8b8c08b05dd404            MOV ECX,dword ptr [EAX + ECX*0x1 + 0x4d45db0]
0041f061  6a1e                      PUSH 0x1e
0041f063  83e93c                    SUB ECX,0x3c
0041f066  6895000000                PUSH 0x95
0041f06b  eb1c                      JMP LAB_0041f089
LAB_0041f06d:
0041f06d  6896000000                PUSH 0x96
0041f072  e8f980ffff                CALL FUN_00417170  ; FUN_00417170
0041f077  8b0db40b4500              MOV ECX,dword ptr [DAT_00450bb4]  ; DAT_00450bb4
0041f07d  6a1e                      PUSH 0x1e
0041f07f  8bf0                      MOV ESI,EAX
0041f081  83c1c4                    ADD ECX,-0x3c
0041f084  6897000000                PUSH 0x97
LAB_0041f089:
0041f089  b889888888                MOV EAX,0x88888889
0041f08e  f7e9                      IMUL ECX
0041f090  03d1                      ADD EDX,ECX
0041f092  c1fa04                    SAR EDX,0x4
0041f095  8bc2                      MOV EAX,EDX
0041f097  c1e81f                    SHR EAX,0x1f
0041f09a  03c2                      ADD EAX,EDX
0041f09c  0faff0                    IMUL ESI,EAX
0041f09f  e8cc80ffff                CALL FUN_00417170  ; FUN_00417170
0041f0a4  69ff90090000              IMUL EDI,EDI,0x990
0041f0aa  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041f0b0  83c410                    ADD ESP,0x10
0041f0b3  8d4c301e                  LEA ECX,[EAX + ESI*0x1 + 0x1e]
0041f0b7  03d7                      ADD EDX,EDI
0041f0b9  6a1e                      PUSH 0x1e
0041f0bb  6898000000                PUSH 0x98
0041f0c0  894c245c                  MOV dword ptr [ESP + 0x5c],ECX
0041f0c4  8954244c                  MOV dword ptr [ESP + 0x4c],EDX
0041f0c8  e8a380ffff                CALL FUN_00417170  ; FUN_00417170
0041f0cd  8bf0                      MOV ESI,EAX
0041f0cf  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
0041f0d3  8b88b85dd404              MOV ECX,dword ptr [EAX + 0x4d45db8]
0041f0d9  2b88b45dd404              SUB ECX,dword ptr [EAX + 0x4d45db4]
0041f0df  b889888888                MOV EAX,0x88888889
0041f0e4  83e93c                    SUB ECX,0x3c
0041f0e7  f7e9                      IMUL ECX
0041f0e9  03d1                      ADD EDX,ECX
0041f0eb  c1fa04                    SAR EDX,0x4
0041f0ee  8bc2                      MOV EAX,EDX
0041f0f0  c1e81f                    SHR EAX,0x1f
0041f0f3  03c2                      ADD EAX,EDX
0041f0f5  6a1e                      PUSH 0x1e
0041f0f7  0faff0                    IMUL ESI,EAX
0041f0fa  6899000000                PUSH 0x99
0041f0ff  e86c80ffff                CALL FUN_00417170  ; FUN_00417170
0041f104  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041f10a  038439b45dd404            ADD EAX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
0041f111  8d54301e                  LEA EDX,[EAX + ESI*0x1 + 0x1e]
0041f115  8b442444                  MOV EAX,dword ptr [ESP + 0x44]
0041f119  50                        PUSH EAX
0041f11a  689a000000                PUSH 0x9a
0041f11f  8954245c                  MOV dword ptr [ESP + 0x5c],EDX
0041f123  e84880ffff                CALL FUN_00417170  ; FUN_00417170
0041f128  8b8c842c010000            MOV ECX,dword ptr [ESP + EAX*0x4 + 0x12c]
0041f12f  8b442464                  MOV EAX,dword ptr [ESP + 0x64]
0041f133  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041f139  8bbc8394010000            MOV EDI,dword ptr [EBX + EAX*0x4 + 0x194]
0041f140  8b348a                    MOV ESI,dword ptr [EDX + ECX*0x4]
0041f143  83c418                    ADD ESP,0x18
0041f146  8bcf                      MOV ECX,EDI
0041f148  e88370feff                CALL FUN_004061d0  ; FUN_004061d0
0041f14d  db442454                  FILD dword ptr [ESP + 0x54]
0041f151  8b54244c                  MOV EDX,dword ptr [ESP + 0x4c]
0041f155  89b768030000              MOV dword ptr [EDI + 0x368],ESI
0041f15b  8b8e90000000              MOV ECX,dword ptr [ESI + 0x90]
0041f161  dd5f58                    FSTP double ptr [EDI + 0x58]
0041f164  dd05a8924400              FLD double ptr [DAT_004492a8]  ; DAT_004492a8
0041f16a  8b74244c                  MOV ESI,dword ptr [ESP + 0x4c]
0041f16e  dd5f60                    FSTP double ptr [EDI + 0x60]
0041f171  898f1c030000              MOV dword ptr [EDI + 0x31c],ECX
0041f177  db442444                  FILD dword ptr [ESP + 0x44]
0041f17b  8d4b05                    LEA ECX,[EBX + 0x5]
0041f17e  8d8398010000              LEA EAX,[EBX + 0x198]
0041f184  dd5f68                    FSTP double ptr [EDI + 0x68]
0041f187  c644130401                MOV byte ptr [EBX + EDX*0x1 + 0x4],0x1
0041f18c  ba50000000                MOV EDX,0x50
LAB_0041f191:
0041f191  8079ff00                  CMP byte ptr [ECX + -0x1],0x0
0041f195  740b                      JZ LAB_0041f1a2
0041f197  8b78fc                    MOV EDI,dword ptr [EAX + -0x4]
0041f19a  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_0041f1a2:
0041f1a2  803900                    CMP byte ptr [ECX],0x0
0041f1a5  740a                      JZ LAB_0041f1b1
0041f1a7  8b38                      MOV EDI,dword ptr [EAX]
0041f1a9  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_0041f1b1:
0041f1b1  80790100                  CMP byte ptr [ECX + 0x1],0x0
0041f1b5  740b                      JZ LAB_0041f1c2
0041f1b7  8b7804                    MOV EDI,dword ptr [EAX + 0x4]
0041f1ba  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_0041f1c2:
0041f1c2  80790200                  CMP byte ptr [ECX + 0x2],0x0
0041f1c6  740b                      JZ LAB_0041f1d3
0041f1c8  8b7808                    MOV EDI,dword ptr [EAX + 0x8]
0041f1cb  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_0041f1d3:
0041f1d3  80790300                  CMP byte ptr [ECX + 0x3],0x0
0041f1d7  740b                      JZ LAB_0041f1e4
0041f1d9  8b780c                    MOV EDI,dword ptr [EAX + 0xc]
0041f1dc  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_0041f1e4:
0041f1e4  83c014                    ADD EAX,0x14
0041f1e7  83c105                    ADD ECX,0x5
0041f1ea  83ea01                    SUB EDX,0x1
0041f1ed  75a2                      JNZ LAB_0041f191
0041f1ef  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f1f6  d9ee                      FLDZ
0041f1f8  dd5040                    FST double ptr [EAX + 0x40]
0041f1fb  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f202  dd5148                    FST double ptr [ECX + 0x48]
0041f205  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f20c  dd5a50                    FSTP double ptr [EDX + 0x50]
0041f20f  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f216  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041f21c  83b9f40600007a            CMP dword ptr [ECX + 0x6f4],0x7a
0041f223  750a                      JNZ LAB_0041f22f
0041f225  c780fc020000c8000000      MOV dword ptr [EAX + 0x2fc],0xc8
LAB_0041f22f:
0041f22f  8bbcb394010000            MOV EDI,dword ptr [EBX + ESI*0x4 + 0x194]
0041f236  dd4758                    FLD double ptr [EDI + 0x58]
0041f239  e8925e0200                CALL FUN_004450d0  ; FUN_004450d0
0041f23e  894710                    MOV dword ptr [EDI + 0x10],EAX
0041f241  8bbcb394010000            MOV EDI,dword ptr [EBX + ESI*0x4 + 0x194]
0041f248  dd4760                    FLD double ptr [EDI + 0x60]
0041f24b  e8805e0200                CALL FUN_004450d0  ; FUN_004450d0
0041f250  894714                    MOV dword ptr [EDI + 0x14],EAX
0041f253  8bbcb394010000            MOV EDI,dword ptr [EBX + ESI*0x4 + 0x194]
0041f25a  dd4768                    FLD double ptr [EDI + 0x68]
0041f25d  e86e5e0200                CALL FUN_004450d0  ; FUN_004450d0
0041f262  894718                    MOV dword ptr [EDI + 0x18],EAX
0041f265  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f26c  c7825403000063000000      MOV dword ptr [EDX + 0x354],0x63
LAB_0041f276:
0041f276  33f6                      XOR ESI,ESI
0041f278  8dbb94010000              LEA EDI,[EBX + 0x194]
LAB_0041f27e:
0041f27e  807c330400                CMP byte ptr [EBX + ESI*0x1 + 0x4],0x0
0041f283  7419                      JZ LAB_0041f29e
0041f285  8b07                      MOV EAX,dword ptr [EDI]
0041f287  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041f28d  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0041f294  7e08                      JLE LAB_0041f29e
0041f296  56                        PUSH ESI
0041f297  8bcb                      MOV ECX,EBX
0041f299  e862ee0000                CALL FUN_0042e100  ; FUN_0042e100
LAB_0041f29e:
0041f29e  83c601                    ADD ESI,0x1
0041f2a1  83c704                    ADD EDI,0x4
0041f2a4  81fe90010000              CMP ESI,0x190
0041f2aa  7cd2                      JL LAB_0041f27e
0041f2ac  8bcb                      MOV ECX,EBX
0041f2ae  e87d99ffff                CALL FUN_00418c30  ; FUN_00418c30
0041f2b3  e8f894ffff                CALL FUN_004187b0  ; FUN_004187b0
0041f2b8  8d8b98010000              LEA ECX,[EBX + 0x198]
0041f2be  8bf1                      MOV ESI,ECX
0041f2c0  b9fcffffff                MOV ECX,0xfffffffc
0041f2c5  2bcb                      SUB ECX,EBX
0041f2c7  894c2434                  MOV dword ptr [ESP + 0x34],ECX
0041f2cb  b9fdffffff                MOV ECX,0xfffffffd
0041f2d0  2bcb                      SUB ECX,EBX
0041f2d2  894c244c                  MOV dword ptr [ESP + 0x4c],ECX
0041f2d6  b9feffffff                MOV ECX,0xfffffffe
0041f2db  2bcb                      SUB ECX,EBX
0041f2dd  894c2454                  MOV dword ptr [ESP + 0x54],ECX
0041f2e1  83c9ff                    OR ECX,0xffffffff
0041f2e4  2bcb                      SUB ECX,EBX
0041f2e6  bffbffffff                MOV EDI,0xfffffffb
0041f2eb  2bfb                      SUB EDI,EBX
0041f2ed  8d4305                    LEA EAX,[EBX + 0x5]
0041f2f0  894c2460                  MOV dword ptr [ESP + 0x60],ECX
0041f2f4  897c2458                  MOV dword ptr [ESP + 0x58],EDI
LAB_0041f2f8:
0041f2f8  8078ff00                  CMP byte ptr [EAX + -0x1],0x0
0041f2fc  7440                      JZ LAB_0041f33e
0041f2fe  8b56fc                    MOV EDX,dword ptr [ESI + -0x4]
0041f301  83ba9800000000            CMP dword ptr [EDX + 0x98],0x0
0041f308  7e34                      JLE LAB_0041f33e
0041f30a  8b8a9c000000              MOV ECX,dword ptr [EDX + 0x9c]
0041f310  85c9                      TEST ECX,ECX
0041f312  7c20                      JL LAB_0041f334
0041f314  81f990010000              CMP ECX,0x190
0041f31a  7d18                      JGE LAB_0041f334
0041f31c  807c190400                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x0
0041f321  7411                      JZ LAB_0041f334
0041f323  8b8c8b94010000            MOV ECX,dword ptr [EBX + ECX*0x4 + 0x194]
0041f32a  03f8                      ADD EDI,EAX
0041f32c  39b9a0000000              CMP dword ptr [ECX + 0xa0],EDI
0041f332  740a                      JZ LAB_0041f33e
LAB_0041f334:
0041f334  c7829800000000000000      MOV dword ptr [EDX + 0x98],0x0
LAB_0041f33e:
0041f33e  803800                    CMP byte ptr [EAX],0x0
0041f341  7443                      JZ LAB_0041f386
0041f343  8b16                      MOV EDX,dword ptr [ESI]
0041f345  83ba9800000000            CMP dword ptr [EDX + 0x98],0x0
0041f34c  7e38                      JLE LAB_0041f386
0041f34e  8b8a9c000000              MOV ECX,dword ptr [EDX + 0x9c]
0041f354  85c9                      TEST ECX,ECX
0041f356  7c24                      JL LAB_0041f37c
0041f358  81f990010000              CMP ECX,0x190
0041f35e  7d1c                      JGE LAB_0041f37c
0041f360  807c190400                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x0
0041f365  7415                      JZ LAB_0041f37c
0041f367  8b7c2434                  MOV EDI,dword ptr [ESP + 0x34]
0041f36b  8b8c8b94010000            MOV ECX,dword ptr [EBX + ECX*0x4 + 0x194]
0041f372  03f8                      ADD EDI,EAX
0041f374  39b9a0000000              CMP dword ptr [ECX + 0xa0],EDI
0041f37a  740a                      JZ LAB_0041f386
LAB_0041f37c:
0041f37c  c7829800000000000000      MOV dword ptr [EDX + 0x98],0x0
LAB_0041f386:
0041f386  80780100                  CMP byte ptr [EAX + 0x1],0x0
0041f38a  7444                      JZ LAB_0041f3d0
0041f38c  8b5604                    MOV EDX,dword ptr [ESI + 0x4]
0041f38f  83ba9800000000            CMP dword ptr [EDX + 0x98],0x0
0041f396  7e38                      JLE LAB_0041f3d0
0041f398  8b8a9c000000              MOV ECX,dword ptr [EDX + 0x9c]
0041f39e  85c9                      TEST ECX,ECX
0041f3a0  7c24                      JL LAB_0041f3c6
0041f3a2  81f990010000              CMP ECX,0x190
0041f3a8  7d1c                      JGE LAB_0041f3c6
0041f3aa  807c190400                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x0
0041f3af  7415                      JZ LAB_0041f3c6
0041f3b1  8b7c244c                  MOV EDI,dword ptr [ESP + 0x4c]
0041f3b5  8b8c8b94010000            MOV ECX,dword ptr [EBX + ECX*0x4 + 0x194]
0041f3bc  03f8                      ADD EDI,EAX
0041f3be  39b9a0000000              CMP dword ptr [ECX + 0xa0],EDI
0041f3c4  740a                      JZ LAB_0041f3d0
LAB_0041f3c6:
0041f3c6  c7829800000000000000      MOV dword ptr [EDX + 0x98],0x0
LAB_0041f3d0:
0041f3d0  80780200                  CMP byte ptr [EAX + 0x2],0x0
0041f3d4  7444                      JZ LAB_0041f41a
0041f3d6  8b5608                    MOV EDX,dword ptr [ESI + 0x8]
0041f3d9  83ba9800000000            CMP dword ptr [EDX + 0x98],0x0
0041f3e0  7e38                      JLE LAB_0041f41a
0041f3e2  8b8a9c000000              MOV ECX,dword ptr [EDX + 0x9c]
0041f3e8  85c9                      TEST ECX,ECX
0041f3ea  7c24                      JL LAB_0041f410
0041f3ec  81f990010000              CMP ECX,0x190
0041f3f2  7d1c                      JGE LAB_0041f410
0041f3f4  807c190400                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x0
0041f3f9  7415                      JZ LAB_0041f410
0041f3fb  8b7c2454                  MOV EDI,dword ptr [ESP + 0x54]
0041f3ff  8b8c8b94010000            MOV ECX,dword ptr [EBX + ECX*0x4 + 0x194]
0041f406  03f8                      ADD EDI,EAX
0041f408  39b9a0000000              CMP dword ptr [ECX + 0xa0],EDI
0041f40e  740a                      JZ LAB_0041f41a
LAB_0041f410:
0041f410  c7829800000000000000      MOV dword ptr [EDX + 0x98],0x0
LAB_0041f41a:
0041f41a  80780300                  CMP byte ptr [EAX + 0x3],0x0
0041f41e  7444                      JZ LAB_0041f464
0041f420  8b560c                    MOV EDX,dword ptr [ESI + 0xc]
0041f423  83ba9800000000            CMP dword ptr [EDX + 0x98],0x0
0041f42a  7e38                      JLE LAB_0041f464
0041f42c  8b8a9c000000              MOV ECX,dword ptr [EDX + 0x9c]
0041f432  85c9                      TEST ECX,ECX
0041f434  7c24                      JL LAB_0041f45a
0041f436  81f990010000              CMP ECX,0x190
0041f43c  7d1c                      JGE LAB_0041f45a
0041f43e  807c0b0400                CMP byte ptr [EBX + ECX*0x1 + 0x4],0x0
0041f443  7415                      JZ LAB_0041f45a
0041f445  8b7c2460                  MOV EDI,dword ptr [ESP + 0x60]
0041f449  8b8c8b94010000            MOV ECX,dword ptr [EBX + ECX*0x4 + 0x194]
0041f450  03f8                      ADD EDI,EAX
0041f452  39b9a0000000              CMP dword ptr [ECX + 0xa0],EDI
0041f458  740a                      JZ LAB_0041f464
LAB_0041f45a:
0041f45a  c7829800000000000000      MOV dword ptr [EDX + 0x98],0x0
LAB_0041f464:
0041f464  8b7c2458                  MOV EDI,dword ptr [ESP + 0x58]
0041f468  83c005                    ADD EAX,0x5
0041f46b  8d1407                    LEA EDX,[EDI + EAX*0x1]
0041f46e  83c614                    ADD ESI,0x14
0041f471  81fa90010000              CMP EDX,0x190
0041f477  0f8c7bfeffff              JL LAB_0041f2f8
0041f47d  8bcb                      MOV ECX,EBX
0041f47f  e8fc8affff                CALL FUN_00417f80  ; FUN_00417f80
0041f484  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0041f489  8b742468                  MOV ESI,dword ptr [ESP + 0x68]
0041f48d  50                        PUSH EAX
0041f48e  56                        PUSH ESI
0041f48f  8bcb                      MOV ECX,EBX
0041f491  e83ac1ffff                CALL FUN_0041b5d0  ; FUN_0041b5d0
0041f496  8b0d60114500              MOV ECX,dword ptr [DAT_00451160]  ; DAT_00451160
0041f49c  8b15d80b4500              MOV EDX,dword ptr [DAT_00450bd8]  ; DAT_00450bd8
0041f4a2  51                        PUSH ECX
0041f4a3  52                        PUSH EDX
0041f4a4  56                        PUSH ESI
0041f4a5  8bcb                      MOV ECX,EBX
0041f4a7  e8f4b0ffff                CALL FUN_0041a5a0  ; FUN_0041a5a0
0041f4ac  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
0041f4b3  750d                      JNZ LAB_0041f4c2
0041f4b5  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
0041f4ba  56                        PUSH ESI
0041f4bb  8bcb                      MOV ECX,EBX
0041f4bd  e89e830100                CALL FUN_00437860  ; FUN_00437860
LAB_0041f4c2:
0041f4c2  833d6011450004            CMP dword ptr [DAT_00451160],0x4  ; DAT_00451160
0041f4c9  7508                      JNZ LAB_0041f4d3
0041f4cb  56                        PUSH ESI
0041f4cc  8bcb                      MOV ECX,EBX
0041f4ce  e88db30100                CALL FUN_0043a860  ; FUN_0043a860
LAB_0041f4d3:
0041f4d3  8b83bc010000              MOV EAX,dword ptr [EBX + 0x1bc]
0041f4d9  0fbe88c0000000            MOVSX ECX,byte ptr [EAX + 0xc0]
0041f4e0  0fbe90be000000            MOVSX EDX,byte ptr [EAX + 0xbe]
0041f4e7  51                        PUSH ECX
0041f4e8  0fbe88c2000000            MOVSX ECX,byte ptr [EAX + 0xc2]
0041f4ef  52                        PUSH EDX
0041f4f0  0fbe90c3000000            MOVSX EDX,byte ptr [EAX + 0xc3]
0041f4f7  51                        PUSH ECX
0041f4f8  0fbe88c5000000            MOVSX ECX,byte ptr [EAX + 0xc5]
0041f4ff  52                        PUSH EDX
0041f500  0fbe90c4000000            MOVSX EDX,byte ptr [EAX + 0xc4]
0041f507  51                        PUSH ECX
0041f508  52                        PUSH EDX
0041f509  8d8424a4040000            LEA EAX,[ESP + 0x4a4]
0041f510  6888924400                PUSH s_u%d_d%d_l%d_r%d_a%d_d%d_00449288  ; s_u%d_d%d_l%d_r%d_a%d_d%d_00449288, str="u%d d%d l%d r%d a%d d%d "
0041f515  50                        PUSH EAX
0041f516  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0041f51c  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041f522  6a1e                      PUSH 0x1e
0041f524  6a00                      PUSH 0x0
0041f526  68ffffff00                PUSH 0xffffff
0041f52b  6a00                      PUSH 0x0
0041f52d  8d8c24bc040000            LEA ECX,[ESP + 0x4bc]
0041f534  51                        PUSH ECX
0041f535  52                        PUSH EDX
0041f536  e8551dfeff                CALL FUN_00401290  ; FUN_00401290
0041f53b  83c438                    ADD ESP,0x38
0041f53e  8bcb                      MOV ECX,EBX
0041f540  e8aba1ffff                CALL FUN_004196f0  ; FUN_004196f0
0041f545  33ff                      XOR EDI,EDI
0041f547  eb07                      JMP LAB_0041f550
LAB_0041f550:
0041f550  807c3b0400                CMP byte ptr [EBX + EDI*0x1 + 0x4],0x0
0041f555  0f846b1f0000              JZ LAB_004214c6
0041f55b  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f562  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0041f568  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0041f56f  756e                      JNZ LAB_0041f5df
0041f571  8b4970                    MOV ECX,dword ptr [ECX + 0x70]
0041f574  69c978010000              IMUL ECX,ECX,0x178
0041f57a  81bc01ac0700000b270000    CMP dword ptr [ECX + EAX*0x1 + 0x7ac],0x270b
0041f585  7558                      JNZ LAB_0041f5df
0041f587  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041f58d  33c0                      XOR EAX,EAX
0041f58f  39828023d804              CMP dword ptr [EDX + 0x4d82380],EAX
0041f595  7e3a                      JLE LAB_0041f5d1
0041f597  8bca                      MOV ECX,EDX
0041f599  8da42400000000            LEA ESP,[ESP]
LAB_0041f5a0:
0041f5a0  8b31                      MOV ESI,dword ptr [ECX]
0041f5a2  83bef406000032            CMP dword ptr [ESI + 0x6f4],0x32
0041f5a9  7416                      JZ LAB_0041f5c1
0041f5ab  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
0041f5b1  83c001                    ADD EAX,0x1
0041f5b4  83c104                    ADD ECX,0x4
0041f5b7  3b868023d804              CMP EAX,dword ptr [ESI + 0x4d82380]
0041f5bd  7ce1                      JL LAB_0041f5a0
0041f5bf  eb10                      JMP LAB_0041f5d1
LAB_0041f5c1:
0041f5c1  8b1482                    MOV EDX,dword ptr [EDX + EAX*0x4]
0041f5c4  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f5cb  899068030000              MOV dword ptr [EAX + 0x368],EDX
LAB_0041f5d1:
0041f5d1  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f5d8  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_0041f5df:
0041f5df  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f5e6  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041f5e9  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041f5ef  69c978010000              IMUL ECX,ECX,0x178
0041f5f5  8b8411ac070000            MOV EAX,dword ptr [ECX + EDX*0x1 + 0x7ac]
0041f5fc  3d401f0000                CMP EAX,0x1f40
0041f601  7c72                      JL LAB_0041f675
0041f603  3d28230000                CMP EAX,0x2328
0041f608  7d6b                      JGE LAB_0041f675
0041f60a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041f610  8d90c0e0ffff              LEA EDX,[EAX + 0xffffe0c0]
0041f616  33c0                      XOR EAX,EAX
0041f618  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0041f61e  7e36                      JLE LAB_0041f656
LAB_0041f620:
0041f620  8b31                      MOV ESI,dword ptr [ECX]
0041f622  3996f4060000              CMP dword ptr [ESI + 0x6f4],EDX
0041f628  7416                      JZ LAB_0041f640
0041f62a  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
0041f630  83c001                    ADD EAX,0x1
0041f633  83c104                    ADD ECX,0x4
0041f636  3b868023d804              CMP EAX,dword ptr [ESI + 0x4d82380]
0041f63c  7ce2                      JL LAB_0041f620
0041f63e  eb16                      JMP LAB_0041f656
LAB_0041f640:
0041f640  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041f646  8b0c81                    MOV ECX,dword ptr [ECX + EAX*0x4]
0041f649  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f650  898868030000              MOV dword ptr [EAX + 0x368],ECX
LAB_0041f656:
0041f656  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f65d  c7427000000000            MOV dword ptr [EDX + 0x70],0x0
0041f664  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f66b  c780180300008c000000      MOV dword ptr [EAX + 0x318],0x8c
LAB_0041f675:
0041f675  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f67c  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041f682  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0041f689  0f8505030000              JNZ LAB_0041f994
0041f68f  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
0041f692  69d278010000              IMUL EDX,EDX,0x178
0041f698  81bc0aac0700000c270000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x270c
0041f6a3  0f85eb020000              JNZ LAB_0041f994
0041f6a9  83b88800000001            CMP dword ptr [EAX + 0x88],0x1
0041f6b0  0f85de020000              JNZ LAB_0041f994
0041f6b6  c744243800000000          MOV dword ptr [ESP + 0x38],0x0
LAB_0041f6be:
0041f6be  b832000000                MOV EAX,0x32
LAB_0041f6c3:
0041f6c3  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
0041f6c8  740c                      JZ LAB_0041f6d6
0041f6ca  83c001                    ADD EAX,0x1
0041f6cd  3d90010000                CMP EAX,0x190
0041f6d2  7cef                      JL LAB_0041f6c3
0041f6d4  eb04                      JMP LAB_0041f6da
LAB_0041f6d6:
0041f6d6  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
LAB_0041f6da:
0041f6da  3d90010000                CMP EAX,0x190
0041f6df  0f84af020000              JZ LAB_0041f994
0041f6e5  837c243804                CMP dword ptr [ESP + 0x38],0x4
0041f6ea  bad9000000                MOV EDX,0xd9
0041f6ef  7505                      JNZ LAB_0041f6f6
0041f6f1  bada000000                MOV EDX,0xda
LAB_0041f6f6:
0041f6f6  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041f6fc  33c0                      XOR EAX,EAX
0041f6fe  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0041f704  7e2e                      JLE LAB_0041f734
0041f706  894c2434                  MOV dword ptr [ESP + 0x34],ECX
LAB_0041f70a:
0041f70a  8b742434                  MOV ESI,dword ptr [ESP + 0x34]
0041f70e  8b36                      MOV ESI,dword ptr [ESI]
0041f710  3996f4060000              CMP dword ptr [ESI + 0x6f4],EDX
0041f716  7418                      JZ LAB_0041f730
0041f718  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
0041f71e  8344243404                ADD dword ptr [ESP + 0x34],0x4
0041f723  83c001                    ADD EAX,0x1
0041f726  3b868023d804              CMP EAX,dword ptr [ESI + 0x4d82380]
0041f72c  7cdc                      JL LAB_0041f70a
0041f72e  eb04                      JMP LAB_0041f734
LAB_0041f730:
0041f730  89442470                  MOV dword ptr [ESP + 0x70],EAX
LAB_0041f734:
0041f734  8b442470                  MOV EAX,dword ptr [ESP + 0x70]
0041f738  8b0c81                    MOV ECX,dword ptr [ECX + EAX*0x4]
0041f73b  8b54243c                  MOV EDX,dword ptr [ESP + 0x3c]
0041f73f  8bb49394010000            MOV ESI,dword ptr [EBX + EDX*0x4 + 0x194]
0041f746  894c2434                  MOV dword ptr [ESP + 0x34],ECX
0041f74a  8bce                      MOV ECX,ESI
0041f74c  e87f6afeff                CALL FUN_004061d0  ; FUN_004061d0
0041f751  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0041f757  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
0041f75b  898668030000              MOV dword ptr [ESI + 0x368],EAX
0041f761  8b8090000000              MOV EAX,dword ptr [EAX + 0x90]
0041f767  dd5e58                    FSTP double ptr [ESI + 0x58]
0041f76a  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
0041f770  89861c030000              MOV dword ptr [ESI + 0x31c],EAX
0041f776  dd5e60                    FSTP double ptr [ESI + 0x60]
0041f779  6a07                      PUSH 0x7
0041f77b  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041f781  689b000000                PUSH 0x9b
0041f786  dd5e68                    FSTP double ptr [ESI + 0x68]
0041f789  8b742444                  MOV ESI,dword ptr [ESP + 0x44]
0041f78d  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
0041f792  e8d979ffff                CALL FUN_00417170  ; FUN_00417170
0041f797  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f79e  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
0041f7a1  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f7a8  8d4410fd                  LEA EAX,[EAX + EDX*0x1 + -0x3]
0041f7ac  6a07                      PUSH 0x7
0041f7ae  689c000000                PUSH 0x9c
0041f7b3  894110                    MOV dword ptr [ECX + 0x10],EAX
0041f7b6  e8b579ffff                CALL FUN_00417170  ; FUN_00417170
0041f7bb  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f7c2  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
0041f7c5  8d5408f7                  LEA EDX,[EAX + ECX*0x1 + -0x9]
0041f7c9  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f7d0  895014                    MOV dword ptr [EAX + 0x14],EDX
0041f7d3  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f7da  8b5118                    MOV EDX,dword ptr [ECX + 0x18]
0041f7dd  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f7e4  83c201                    ADD EDX,0x1
0041f7e7  895018                    MOV dword ptr [EAX + 0x18],EDX
0041f7ea  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f7f1  db4018                    FILD dword ptr [EAX + 0x18]
0041f7f4  6a0f                      PUSH 0xf
0041f7f6  689d000000                PUSH 0x9d
0041f7fb  dd5868                    FSTP double ptr [EAX + 0x68]
0041f7fe  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f805  db4014                    FILD dword ptr [EAX + 0x14]
0041f808  dd5860                    FSTP double ptr [EAX + 0x60]
0041f80b  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f812  db4010                    FILD dword ptr [EAX + 0x10]
0041f815  dd5858                    FSTP double ptr [EAX + 0x58]
0041f818  e85379ffff                CALL FUN_00417170  ; FUN_00417170
0041f81d  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f824  99                        CDQ
0041f825  2bc2                      SUB EAX,EDX
0041f827  d1f8                      SAR EAX,0x1
0041f829  f7d8                      NEG EAX
0041f82b  8944244c                  MOV dword ptr [ESP + 0x4c],EAX
0041f82f  83c418                    ADD ESP,0x18
0041f832  837c243800                CMP dword ptr [ESP + 0x38],0x0
0041f837  db442434                  FILD dword ptr [ESP + 0x34]
0041f83b  dc2548904400              FSUB double ptr [DAT_00449048]  ; DAT_00449048
0041f841  dd5948                    FSTP double ptr [ECX + 0x48]
0041f844  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f84b  c782ec00000006000000      MOV dword ptr [EDX + 0xec],0x6
0041f855  744b                      JZ LAB_0041f8a2
0041f857  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
0041f85b  83f802                    CMP EAX,0x2
0041f85e  7442                      JZ LAB_0041f8a2
0041f860  83f801                    CMP EAX,0x1
0041f863  7413                      JZ LAB_0041f878
0041f865  83f803                    CMP EAX,0x3
0041f868  740e                      JZ LAB_0041f878
0041f86a  d9e8                      FLD1
0041f86c  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f873  dd5950                    FSTP double ptr [ECX + 0x50]
0041f876  eb59                      JMP LAB_0041f8d1
LAB_0041f878:
0041f878  6a02                      PUSH 0x2
0041f87a  689f000000                PUSH 0x9f
0041f87f  e8ec78ffff                CALL FUN_00417170  ; FUN_00417170
0041f884  8b742444                  MOV ESI,dword ptr [ESP + 0x44]
0041f888  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f88f  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
0041f893  db44243c                  FILD dword ptr [ESP + 0x3c]
0041f897  dc2d50904400              FSUBR double ptr [DAT_00449050]  ; DAT_00449050
0041f89d  dd5a50                    FSTP double ptr [EDX + 0x50]
0041f8a0  eb28                      JMP LAB_0041f8ca
LAB_0041f8a2:
0041f8a2  6a02                      PUSH 0x2
0041f8a4  689e000000                PUSH 0x9e
0041f8a9  e8c278ffff                CALL FUN_00417170  ; FUN_00417170
0041f8ae  8b742444                  MOV ESI,dword ptr [ESP + 0x44]
0041f8b2  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
0041f8b6  db44243c                  FILD dword ptr [ESP + 0x3c]
0041f8ba  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f8c1  dc05407a4400              FADD double ptr [DAT_00447a40]  ; DAT_00447a40
0041f8c7  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_0041f8ca:
0041f8ca  8b442440                  MOV EAX,dword ptr [ESP + 0x40]
0041f8ce  83c408                    ADD ESP,0x8
LAB_0041f8d1:
0041f8d1  83f802                    CMP EAX,0x2
0041f8d4  7d26                      JGE LAB_0041f8fc
0041f8d6  6a03                      PUSH 0x3
0041f8d8  68a0000000                PUSH 0xa0
0041f8dd  e88e78ffff                CALL FUN_00417170  ; FUN_00417170
0041f8e2  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f8e9  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
0041f8ed  db44243c                  FILD dword ptr [ESP + 0x3c]
0041f8f1  dc2df8824400              FSUBR double ptr [DAT_004482f8]  ; DAT_004482f8
0041f8f7  dd5940                    FSTP double ptr [ECX + 0x40]
0041f8fa  eb4f                      JMP LAB_0041f94b
LAB_0041f8fc:
0041f8fc  83f804                    CMP EAX,0x4
0041f8ff  7d26                      JGE LAB_0041f927
0041f901  6a03                      PUSH 0x3
0041f903  68a1000000                PUSH 0xa1
0041f908  e86378ffff                CALL FUN_00417170  ; FUN_00417170
0041f90d  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f914  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
0041f918  db44243c                  FILD dword ptr [ESP + 0x3c]
0041f91c  dc05007a4400              FADD double ptr [DAT_00447a00]  ; DAT_00447a00
0041f922  dd5a40                    FSTP double ptr [EDX + 0x40]
0041f925  eb24                      JMP LAB_0041f94b
LAB_0041f927:
0041f927  6a07                      PUSH 0x7
0041f929  68a2000000                PUSH 0xa2
0041f92e  e83d78ffff                CALL FUN_00417170  ; FUN_00417170
0041f933  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
0041f937  db44243c                  FILD dword ptr [ESP + 0x3c]
0041f93b  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f942  dc25407a4400              FSUB double ptr [DAT_00447a40]  ; DAT_00447a40
0041f948  dd5840                    FSTP double ptr [EAX + 0x40]
LAB_0041f94b:
0041f94b  83c408                    ADD ESP,0x8
0041f94e  6a04                      PUSH 0x4
0041f950  68a4000000                PUSH 0xa4
0041f955  e81678ffff                CALL FUN_00417170  ; FUN_00417170
0041f95a  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f961  6a02                      PUSH 0x2
0041f963  68a5000000                PUSH 0xa5
0041f968  894170                    MOV dword ptr [ECX + 0x70],EAX
0041f96b  e80078ffff                CALL FUN_00417170  ; FUN_00417170
0041f970  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041f977  888280000000              MOV byte ptr [EDX + 0x80],AL
0041f97d  8b442448                  MOV EAX,dword ptr [ESP + 0x48]
0041f981  83c001                    ADD EAX,0x1
0041f984  83c410                    ADD ESP,0x10
0041f987  83f805                    CMP EAX,0x5
0041f98a  89442438                  MOV dword ptr [ESP + 0x38],EAX
0041f98e  0f8c2afdffff              JL LAB_0041f6be
LAB_0041f994:
0041f994  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041f99b  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041f9a1  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0041f9a8  0f854a010000              JNZ LAB_0041faf8
0041f9ae  8b88fc020000              MOV ECX,dword ptr [EAX + 0x2fc]
0041f9b4  85c9                      TEST ECX,ECX
0041f9b6  7e18                      JLE LAB_0041f9d0
0041f9b8  3b8800030000              CMP ECX,dword ptr [EAX + 0x300]
0041f9be  7d10                      JGE LAB_0041f9d0
0041f9c0  833dd00b450000            CMP dword ptr [DAT_00450bd0],0x0  ; DAT_00450bd0
0041f9c7  7507                      JNZ LAB_0041f9d0
0041f9c9  8380fc02000001            ADD dword ptr [EAX + 0x2fc],0x1
LAB_0041f9d0:
0041f9d0  8bb4bb94010000            MOV ESI,dword ptr [EBX + EDI*0x4 + 0x194]
0041f9d7  83be2003000000            CMP dword ptr [ESI + 0x320],0x0
0041f9de  0f8d90000000              JGE LAB_0041fa74
0041f9e4  833dd00b450000            CMP dword ptr [DAT_00450bd0],0x0  ; DAT_00450bd0
0041f9eb  0f8583000000              JNZ LAB_0041fa74
0041f9f1  83be4003000000            CMP dword ptr [ESI + 0x340],0x0
0041f9f8  b909000000                MOV ECX,0x9
0041f9fd  7e0e                      JLE LAB_0041fa0d
0041f9ff  b884030000                MOV EAX,0x384
0041fa04  99                        CDQ
0041fa05  f7be40030000              IDIV dword ptr [ESI + 0x340]
0041fa0b  8bc8                      MOV ECX,EAX
LAB_0041fa0d:
0041fa0d  298efc020000              SUB dword ptr [ESI + 0x2fc],ECX
0041fa13  8bb4bb94010000            MOV ESI,dword ptr [EBX + EDI*0x4 + 0x194]
0041fa1a  b855555555                MOV EAX,0x55555555
0041fa1f  f7e9                      IMUL ECX
0041fa21  2bd1                      SUB EDX,ECX
0041fa23  d1fa                      SAR EDX,0x1
0041fa25  8bc2                      MOV EAX,EDX
0041fa27  c1e81f                    SHR EAX,0x1f
0041fa2a  03c2                      ADD EAX,EDX
0041fa2c  018600030000              ADD dword ptr [ESI + 0x300],EAX
0041fa32  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fa39  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041fa40  7d0a                      JGE LAB_0041fa4c
0041fa42  c780fc02000000000000      MOV dword ptr [EAX + 0x2fc],0x0
LAB_0041fa4c:
0041fa4c  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fa53  83b80003000000            CMP dword ptr [EAX + 0x300],0x0
0041fa5a  7d0a                      JGE LAB_0041fa66
0041fa5c  c7800003000000000000      MOV dword ptr [EAX + 0x300],0x0
LAB_0041fa66:
0041fa66  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fa6d  83804c03000009            ADD dword ptr [EAX + 0x34c],0x9
LAB_0041fa74:
0041fa74  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fa7b  83b9f4020000ff            CMP dword ptr [ECX + 0x2f4],-0x1
0041fa82  740c                      JZ LAB_0041fa90
0041fa84  81b90803000096000000      CMP dword ptr [ECX + 0x308],0x96
0041fa8e  7d68                      JGE LAB_0041faf8
LAB_0041fa90:
0041fa90  81b908030000f4010000      CMP dword ptr [ECX + 0x308],0x1f4
0041fa9a  7d5c                      JGE LAB_0041faf8
0041fa9c  833dd40b450000            CMP dword ptr [DAT_00450bd4],0x0  ; DAT_00450bd4
0041faa3  7553                      JNZ LAB_0041faf8
0041faa5  83790800                  CMP dword ptr [ECX + 0x8],0x0
0041faa9  7c4d                      JL LAB_0041faf8
0041faab  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
0041fab1  3df4010000                CMP EAX,0x1f4
0041fab6  7e05                      JLE LAB_0041fabd
0041fab8  b8f4010000                MOV EAX,0x1f4
LAB_0041fabd:
0041fabd  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0041fac3  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0041fac9  83fa33                    CMP EDX,0x33
0041facc  7405                      JZ LAB_0041fad3
0041face  83fa34                    CMP EDX,0x34
0041fad1  7505                      JNZ LAB_0041fad8
LAB_0041fad3:
0041fad3  99                        CDQ
0041fad4  2bc2                      SUB EAX,EDX
0041fad6  d1f8                      SAR EAX,0x1
LAB_0041fad8:
0041fad8  baf4010000                MOV EDX,0x1f4
0041fadd  2bd0                      SUB EDX,EAX
0041fadf  b81f85eb51                MOV EAX,0x51eb851f
0041fae4  f7ea                      IMUL EDX
0041fae6  c1fa05                    SAR EDX,0x5
0041fae9  8bc2                      MOV EAX,EDX
0041faeb  c1e81f                    SHR EAX,0x1f
0041faee  8d540201                  LEA EDX,[EDX + EAX*0x1 + 0x1]
0041faf2  019108030000              ADD dword ptr [ECX + 0x308],EDX
LAB_0041faf8:
0041faf8  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0041fafd  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fb04  57                        PUSH EDI
0041fb05  50                        PUSH EAX
0041fb06  e855defeff                CALL FUN_0040d960  ; FUN_0040d960
0041fb0b  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fb12  8b7170                    MOV ESI,dword ptr [ECX + 0x70]
0041fb15  b81f85eb51                MOV EAX,0x51eb851f
0041fb1a  f7ee                      IMUL ESI
0041fb1c  c1fa05                    SAR EDX,0x5
0041fb1f  8bc2                      MOV EAX,EDX
0041fb21  c1e81f                    SHR EAX,0x1f
0041fb24  03c2                      ADD EAX,EDX
0041fb26  83f80b                    CMP EAX,0xb
0041fb29  0f8487180000              JZ LAB_004213b6
0041fb2f  83f80c                    CMP EAX,0xc
0041fb32  0f847e180000              JZ LAB_004213b6
0041fb38  33d2                      XOR EDX,EDX
0041fb3a  3bf2                      CMP ESI,EDX
0041fb3c  0f8c67180000              JL LAB_004213a9
0041fb42  81fe90010000              CMP ESI,0x190
0041fb48  0f8d5b180000              JGE LAB_004213a9
0041fb4e  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0041fb54  3990f8060000              CMP dword ptr [EAX + 0x6f8],EDX
0041fb5a  7558                      JNZ LAB_0041fbb4
0041fb5c  3991fc020000              CMP dword ptr [ECX + 0x2fc],EDX
0041fb62  7f50                      JG LAB_0041fbb4
0041fb64  83fe0c                    CMP ESI,0xc
0041fb67  7c0a                      JL LAB_0041fb73
0041fb69  83fe6e                    CMP ESI,0x6e
0041fb6c  7405                      JZ LAB_0041fb73
0041fb6e  83fe6f                    CMP ESI,0x6f
0041fb71  7541                      JNZ LAB_0041fbb4
LAB_0041fb73:
0041fb73  dd0550904400              FLD double ptr [DAT_00449050]  ; DAT_00449050
0041fb79  c74170ba000000            MOV dword ptr [ECX + 0x70],0xba
0041fb80  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fb87  dd5148                    FST double ptr [ECX + 0x48]
0041fb8a  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fb91  dd5030                    FST double ptr [EAX + 0x30]
0041fb94  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fb9b  dd0510894400              FLD double ptr [DAT_00448910]  ; DAT_00448910
0041fba1  dd5960                    FSTP double ptr [ECX + 0x60]
0041fba4  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fbab  c74014ffffffff            MOV dword ptr [EAX + 0x14],0xffffffff
0041fbb2  eb06                      JMP LAB_0041fbba
LAB_0041fbb4:
0041fbb4  dd0550904400              FLD double ptr [DAT_00449050]  ; DAT_00449050
LAB_0041fbba:
0041fbba  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fbc1  8b8168030000              MOV EAX,dword ptr [ECX + 0x368]
0041fbc7  3990f8060000              CMP dword ptr [EAX + 0x6f8],EDX
0041fbcd  0f858c000000              JNZ LAB_0041fc5f
0041fbd3  395114                    CMP dword ptr [ECX + 0x14],EDX
0041fbd6  0f8583000000              JNZ LAB_0041fc5f
0041fbdc  d9ee                      FLDZ
0041fbde  dc5160                    FCOM double ptr [ECX + 0x60]
0041fbe1  dfe0                      FNSTSW AX
0041fbe3  f6c444                    TEST AH,0x44
0041fbe6  7a75                      JP LAB_0041fc5d
0041fbe8  dc5148                    FCOM double ptr [ECX + 0x48]
0041fbeb  dfe0                      FNSTSW AX
0041fbed  f6c444                    TEST AH,0x44
0041fbf0  7a6b                      JP LAB_0041fc5d
0041fbf2  dc5930                    FCOMP double ptr [ECX + 0x30]
0041fbf5  dfe0                      FNSTSW AX
0041fbf7  f6c444                    TEST AH,0x44
0041fbfa  7a63                      JP LAB_0041fc5f
0041fbfc  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
0041fbff  3db4000000                CMP EAX,0xb4
0041fc04  7c0e                      JL LAB_0041fc14
0041fc06  3dbd000000                CMP EAX,0xbd
0041fc0b  7f07                      JG LAB_0041fc14
0041fc0d  3db8000000                CMP EAX,0xb8
0041fc12  750e                      JNZ LAB_0041fc22
LAB_0041fc14:
0041fc14  3dd4000000                CMP EAX,0xd4
0041fc19  7c44                      JL LAB_0041fc5f
0041fc1b  3dd6000000                CMP EAX,0xd6
0041fc20  7f3d                      JG LAB_0041fc5f
LAB_0041fc22:
0041fc22  c74170ba000000            MOV dword ptr [ECX + 0x70],0xba
0041fc29  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fc30  dd5148                    FST double ptr [ECX + 0x48]
0041fc33  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fc3a  dd5830                    FSTP double ptr [EAX + 0x30]
0041fc3d  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fc44  dd0510894400              FLD double ptr [DAT_00448910]  ; DAT_00448910
0041fc4a  dd5960                    FSTP double ptr [ECX + 0x60]
0041fc4d  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fc54  c74014ffffffff            MOV dword ptr [EAX + 0x14],0xffffffff
0041fc5b  eb04                      JMP LAB_0041fc61
LAB_0041fc5d:
0041fc5d  ddd9                      FSTP ST1
LAB_0041fc5f:
0041fc5f  ddd8                      FSTP ST0
LAB_0041fc61:
0041fc61  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fc68  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041fc6b  8bb068030000              MOV ESI,dword ptr [EAX + 0x368]
0041fc71  69c978010000              IMUL ECX,ECX,0x178
0041fc77  03ce                      ADD ECX,ESI
0041fc79  3991fc070000              CMP dword ptr [ECX + 0x7fc],EDX
0041fc7f  894c2438                  MOV dword ptr [ESP + 0x38],ECX
0041fc83  0f8e2b070000              JLE LAB_004203b4
0041fc89  399114080000              CMP dword ptr [ECX + 0x814],EDX
0041fc8f  0f8e1f070000              JLE LAB_004203b4
0041fc95  399088000000              CMP dword ptr [EAX + 0x88],EDX
0041fc9b  0f8513070000              JNZ LAB_004203b4
0041fca1  3990b4000000              CMP dword ptr [EAX + 0xb4],EDX
0041fca7  740c                      JZ LAB_0041fcb5
0041fca9  3996f8060000              CMP dword ptr [ESI + 0x6f8],EDX
0041fcaf  0f84ff060000              JZ LAB_004203b4
LAB_0041fcb5:
0041fcb5  8bb118080000              MOV ESI,dword ptr [ECX + 0x818]
0041fcbb  83fe0a                    CMP ESI,0xa
0041fcbe  b801000000                MOV EAX,0x1
0041fcc3  89442458                  MOV dword ptr [ESP + 0x58],EAX
0041fcc7  89742454                  MOV dword ptr [ESP + 0x54],ESI
0041fccb  7e14                      JLE LAB_0041fce1
0041fccd  8bc6                      MOV EAX,ESI
0041fccf  99                        CDQ
0041fcd0  b90a000000                MOV ECX,0xa
0041fcd5  f7f9                      IDIV ECX
0041fcd7  89542454                  MOV dword ptr [ESP + 0x54],EDX
0041fcdb  89442458                  MOV dword ptr [ESP + 0x58],EAX
0041fcdf  33d2                      XOR EDX,EDX
LAB_0041fce1:
0041fce1  3bc2                      CMP EAX,EDX
0041fce3  89542440                  MOV dword ptr [ESP + 0x40],EDX
0041fce7  8954244c                  MOV dword ptr [ESP + 0x4c],EDX
0041fceb  0f8ea2110000              JLE LAB_00420e93
LAB_0041fcf1:
0041fcf1  83ceff                    OR ESI,0xffffffff
0041fcf4  0bce                      OR ECX,ESI
0041fcf6  894c2448                  MOV dword ptr [ESP + 0x48],ECX
0041fcfa  b832000000                MOV EAX,0x32
0041fcff  90                        NOP
LAB_0041fd00:
0041fd00  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
0041fd05  740c                      JZ LAB_0041fd13
0041fd07  83c001                    ADD EAX,0x1
0041fd0a  3d90010000                CMP EAX,0x190
0041fd0f  7cef                      JL LAB_0041fd00
0041fd11  eb02                      JMP LAB_0041fd15
LAB_0041fd13:
0041fd13  8bf0                      MOV ESI,EAX
LAB_0041fd15:
0041fd15  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041fd1b  33c0                      XOR EAX,EAX
0041fd1d  39828023d804              CMP dword ptr [EDX + 0x4d82380],EAX
0041fd23  7e3a                      JLE LAB_0041fd5f
0041fd25  8b4c2438                  MOV ECX,dword ptr [ESP + 0x38]
0041fd29  8b8914080000              MOV ECX,dword ptr [ECX + 0x814]
0041fd2f  89542434                  MOV dword ptr [ESP + 0x34],EDX
LAB_0041fd33:
0041fd33  8b542434                  MOV EDX,dword ptr [ESP + 0x34]
0041fd37  8b12                      MOV EDX,dword ptr [EDX]
0041fd39  398af4060000              CMP dword ptr [EDX + 0x6f4],ECX
0041fd3f  741c                      JZ LAB_0041fd5d
0041fd41  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0041fd47  8344243404                ADD dword ptr [ESP + 0x34],0x4
0041fd4c  83c001                    ADD EAX,0x1
0041fd4f  3b828023d804              CMP EAX,dword ptr [EDX + 0x4d82380]
0041fd55  7cdc                      JL LAB_0041fd33
0041fd57  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
0041fd5b  eb02                      JMP LAB_0041fd5f
LAB_0041fd5d:
0041fd5d  8bc8                      MOV ECX,EAX
LAB_0041fd5f:
0041fd5f  83feff                    CMP ESI,-0x1
0041fd62  0f847e050000              JZ LAB_004202e6
0041fd68  83f9ff                    CMP ECX,-0x1
0041fd6b  0f8475050000              JZ LAB_004202e6
0041fd71  8b442440                  MOV EAX,dword ptr [ESP + 0x40]
0041fd75  89748474                  MOV dword ptr [ESP + EAX*0x4 + 0x74],ESI
0041fd79  83c001                    ADD EAX,0x1
0041fd7c  89442440                  MOV dword ptr [ESP + 0x40],EAX
0041fd80  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0041fd86  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
0041fd89  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041fd90  89442448                  MOV dword ptr [ESP + 0x48],EAX
0041fd94  894c2434                  MOV dword ptr [ESP + 0x34],ECX
0041fd98  e83364feff                CALL FUN_004061d0  ; FUN_004061d0
0041fd9d  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
0041fda3  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
0041fda7  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
0041fdab  898868030000              MOV dword ptr [EAX + 0x368],ECX
0041fdb1  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
0041fdb7  dd5858                    FSTP double ptr [EAX + 0x58]
0041fdba  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
0041fdc0  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
0041fdc6  dd5860                    FSTP double ptr [EAX + 0x60]
0041fdc9  c744243450000000          MOV dword ptr [ESP + 0x34],0x50
0041fdd1  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0041fdd7  dd5868                    FSTP double ptr [EAX + 0x68]
0041fdda  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fde1  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041fde8  8b8a54030000              MOV ECX,dword ptr [EDX + 0x354]
0041fdee  898854030000              MOV dword ptr [EAX + 0x354],ECX
0041fdf4  8d4b05                    LEA ECX,[EBX + 0x5]
0041fdf7  8d8398010000              LEA EAX,[EBX + 0x198]
0041fdfd  8d4900                    LEA ECX,[ECX]
LAB_0041fe00:
0041fe00  8079ff00                  CMP byte ptr [ECX + -0x1],0x0
0041fe04  740b                      JZ LAB_0041fe11
0041fe06  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]
0041fe09  c68432f000000000          MOV byte ptr [EDX + ESI*0x1 + 0xf0],0x0
LAB_0041fe11:
0041fe11  803900                    CMP byte ptr [ECX],0x0
0041fe14  740a                      JZ LAB_0041fe20
0041fe16  8b10                      MOV EDX,dword ptr [EAX]
0041fe18  c68416f000000000          MOV byte ptr [ESI + EDX*0x1 + 0xf0],0x0
LAB_0041fe20:
0041fe20  80790100                  CMP byte ptr [ECX + 0x1],0x0
0041fe24  740b                      JZ LAB_0041fe31
0041fe26  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0041fe29  c68432f000000000          MOV byte ptr [EDX + ESI*0x1 + 0xf0],0x0
LAB_0041fe31:
0041fe31  80790200                  CMP byte ptr [ECX + 0x2],0x0
0041fe35  740b                      JZ LAB_0041fe42
0041fe37  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0041fe3a  c68432f000000000          MOV byte ptr [EDX + ESI*0x1 + 0xf0],0x0
LAB_0041fe42:
0041fe42  80790300                  CMP byte ptr [ECX + 0x3],0x0
0041fe46  740b                      JZ LAB_0041fe53
0041fe48  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
0041fe4b  c68432f000000000          MOV byte ptr [EDX + ESI*0x1 + 0xf0],0x0
LAB_0041fe53:
0041fe53  83c014                    ADD EAX,0x14
0041fe56  83c105                    ADD ECX,0x5
0041fe59  836c243401                SUB dword ptr [ESP + 0x34],0x1
0041fe5e  75a0                      JNZ LAB_0041fe00
0041fe60  c644330401                MOV byte ptr [EBX + ESI*0x1 + 0x4],0x1
0041fe65  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041fe6c  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041fe6f  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041fe75  69c978010000              IMUL ECX,ECX,0x178
0041fe7b  03d1                      ADD EDX,ECX
0041fe7d  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
0041fe80  2b8af8070000              SUB ECX,dword ptr [EDX + 0x7f8]
0041fe86  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0041fe8d  753f                      JNZ LAB_0041fece
0041fe8f  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
0041fe92  89542448                  MOV dword ptr [ESP + 0x48],EDX
0041fe96  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
0041fe9a  038a04080000              ADD ECX,dword ptr [EDX + 0x804]
0041fea0  8b542448                  MOV EDX,dword ptr [ESP + 0x48]
0041fea4  2b82f4070000              SUB EAX,dword ptr [EDX + 0x7f4]
0041feaa  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
0041feae  038200080000              ADD EAX,dword ptr [EDX + 0x800]
0041feb4  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041febb  894210                    MOV dword ptr [EDX + 0x10],EAX
0041febe  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041fec5  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
0041fec9  894814                    MOV dword ptr [EAX + 0x14],ECX
0041fecc  eb3d                      JMP LAB_0041ff0b
LAB_0041fece:
0041fece  89542448                  MOV dword ptr [ESP + 0x48],EDX
0041fed2  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
0041fed6  038a04080000              ADD ECX,dword ptr [EDX + 0x804]
0041fedc  894c2434                  MOV dword ptr [ESP + 0x34],ECX
0041fee0  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
0041fee4  8b89f4070000              MOV ECX,dword ptr [ECX + 0x7f4]
0041feea  2b8a00080000              SUB ECX,dword ptr [EDX + 0x800]
0041fef0  034810                    ADD ECX,dword ptr [EAX + 0x10]
0041fef3  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041fefa  894810                    MOV dword ptr [EAX + 0x10],ECX
0041fefd  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff04  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
0041ff08  894114                    MOV dword ptr [ECX + 0x14],EAX
LAB_0041ff0b:
0041ff0b  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ff12  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0041ff18  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff1f  898864030000              MOV dword ptr [EAX + 0x364],ECX
0041ff25  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ff2c  dd4068                    FLD double ptr [EAX + 0x68]
0041ff2f  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff36  d9e8                      FLD1
0041ff38  dcc1                      FADD ST1,ST0
0041ff3a  d9c9                      FXCH
0041ff3c  dd5968                    FSTP double ptr [ECX + 0x68]
0041ff3f  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff46  db4014                    FILD dword ptr [EAX + 0x14]
0041ff49  dd5860                    FSTP double ptr [EAX + 0x60]
0041ff4c  8b8a08080000              MOV ECX,dword ptr [EDX + 0x808]
0041ff52  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff59  894870                    MOV dword ptr [EAX + 0x70],ECX
0041ff5c  db8210080000              FILD dword ptr [EDX + 0x810]
0041ff62  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff69  dd5a48                    FSTP double ptr [EDX + 0x48]
0041ff6c  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff73  d9ee                      FLDZ
0041ff75  dd5050                    FST double ptr [EAX + 0x50]
0041ff78  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ff7f  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
0041ff82  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0041ff88  69c078010000              IMUL EAX,EAX,0x178
0041ff8e  8b8410ac070000            MOV EAX,dword ptr [EAX + EDX*0x1 + 0x7ac]
0041ff95  3db80b0000                CMP EAX,0xbb8
0041ff9a  740e                      JZ LAB_0041ffaa
0041ff9c  3dea030000                CMP EAX,0x3ea
0041ffa1  7407                      JZ LAB_0041ffaa
0041ffa3  3dbe0b0000                CMP EAX,0xbbe
0041ffa8  7573                      JNZ LAB_0042001d
LAB_0041ffaa:
0041ffaa  8b92f4060000              MOV EDX,dword ptr [EDX + 0x6f4]
0041ffb0  81fadf000000              CMP EDX,0xdf
0041ffb6  7465                      JZ LAB_0042001d
0041ffb8  81fae0000000              CMP EDX,0xe0
0041ffbe  745d                      JZ LAB_0042001d
0041ffc0  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0041ffc7  8a90cd000000              MOV DL,byte ptr [EAX + 0xcd]
0041ffcd  84d2                      TEST DL,DL
0041ffcf  7415                      JZ LAB_0041ffe6
0041ffd1  80b8ce00000000            CMP byte ptr [EAX + 0xce],0x0
0041ffd8  7508                      JNZ LAB_0041ffe2
0041ffda  dd0580924400              FLD double ptr [DAT_00449280]  ; DAT_00449280
0041ffe0  eb13                      JMP LAB_0041fff5
LAB_0041ffe2:
0041ffe2  84d2                      TEST DL,DL
0041ffe4  7512                      JNZ LAB_0041fff8
LAB_0041ffe6:
0041ffe6  80b8ce00000000            CMP byte ptr [EAX + 0xce],0x0
0041ffed  7409                      JZ LAB_0041fff8
0041ffef  dd0578924400              FLD double ptr [DAT_00449278]  ; DAT_00449278
LAB_0041fff5:
0041fff5  dd5950                    FSTP double ptr [ECX + 0x50]
LAB_0041fff8:
0041fff8  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0041ffff  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420005  81b9f4060000d3000000      CMP dword ptr [ECX + 0x6f4],0xd3
0042000f  750c                      JNZ LAB_0042001d
00420011  dd4050                    FLD double ptr [EAX + 0x50]
00420014  dc0d487a4400              FMUL double ptr [DAT_00447a48]  ; DAT_00447a48
0042001a  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_0042001d:
0042001d  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420024  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042002a  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
00420031  7534                      JNZ LAB_00420067
00420033  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0042003a  8b80f4020000              MOV EAX,dword ptr [EAX + 0x2f4]
00420040  83f8ff                    CMP EAX,-0x1
00420043  7e08                      JLE LAB_0042004d
00420045  8981f4020000              MOV dword ptr [ECX + 0x2f4],EAX
0042004b  eb06                      JMP LAB_00420053
LAB_0042004d:
0042004d  89b9f4020000              MOV dword ptr [ECX + 0x2f4],EDI
LAB_00420053:
00420053  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0042005a  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420061  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
00420064  894208                    MOV dword ptr [EDX + 0x8],EAX
LAB_00420067:
00420067  8b442454                  MOV EAX,dword ptr [ESP + 0x54]
0042006b  85c0                      TEST EAX,EAX
0042006d  751c                      JNZ LAB_0042008b
0042006f  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
00420076  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0042007d  8a8180000000              MOV AL,byte ptr [ECX + 0x80]
00420083  888280000000              MOV byte ptr [EDX + 0x80],AL
00420089  eb31                      JMP LAB_004200bc
LAB_0042008b:
0042008b  83f801                    CMP EAX,0x1
0042008e  751e                      JNZ LAB_004200ae
00420090  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
00420097  8ad0                      MOV DL,AL
00420099  2a9180000000              SUB DL,byte ptr [ECX + 0x80]
0042009f  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004200a6  889080000000              MOV byte ptr [EAX + 0x80],DL
004200ac  eb0e                      JMP LAB_004200bc
LAB_004200ae:
004200ae  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004200b5  c6818000000000            MOV byte ptr [ECX + 0x80],0x0
LAB_004200bc:
004200bc  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004200c3  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
004200ca  750c                      JNZ LAB_004200d8
004200cc  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
004200d0  db820c080000              FILD dword ptr [EDX + 0x80c]
004200d6  eb0c                      JMP LAB_004200e4
LAB_004200d8:
004200d8  8b4c2438                  MOV ECX,dword ptr [ESP + 0x38]
004200dc  db810c080000              FILD dword ptr [ECX + 0x80c]
004200e2  d9e0                      FCHS
LAB_004200e4:
004200e4  837c245801                CMP dword ptr [ESP + 0x58],0x1
004200e9  dd5840                    FSTP double ptr [EAX + 0x40]
004200ec  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004200f3  db4010                    FILD dword ptr [EAX + 0x10]
004200f6  dd5858                    FSTP double ptr [EAX + 0x58]
004200f9  0f8e78000000              JLE LAB_00420177
004200ff  db44244c                  FILD dword ptr [ESP + 0x4c]
00420103  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042010a  dc0d007a4400              FMUL double ptr [DAT_00447a00]  ; DAT_00447a00
00420110  db442458                  FILD dword ptr [ESP + 0x58]
00420114  dee3                      FSUBRP ST3,ST0
00420116  def2                      FDIVRP ST2,ST0
00420118  d9c9                      FXCH
0042011a  dc2548904400              FSUB double ptr [DAT_00449048]  ; DAT_00449048
00420120  d9c0                      FLD ST0
00420122  dc4050                    FADD double ptr [EAX + 0x50]
00420125  dd5850                    FSTP double ptr [EAX + 0x50]
00420128  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042012f  d9c9                      FXCH
00420131  dc5140                    FCOM double ptr [ECX + 0x40]
00420134  dfe0                      FNSTSW AX
00420136  f6c405                    TEST AH,0x5
00420139  7a09                      JP LAB_00420144
0042013b  d8d1                      FCOM
0042013d  dfe0                      FNSTSW AX
0042013f  f6c405                    TEST AH,0x5
00420142  7b1d                      JNP LAB_00420161
LAB_00420144:
00420144  dc5140                    FCOM double ptr [ECX + 0x40]
00420147  dfe0                      FNSTSW AX
00420149  f6c441                    TEST AH,0x41
0042014c  751f                      JNZ LAB_0042016d
0042014e  d8d9                      FCOMP
00420150  dfe0                      FNSTSW AX
00420152  f6c441                    TEST AH,0x41
00420155  7518                      JNZ LAB_0042016f
00420157  d9e0                      FCHS
00420159  dc4140                    FADD double ptr [ECX + 0x40]
0042015c  dd5940                    FSTP double ptr [ECX + 0x40]
0042015f  eb1a                      JMP LAB_0042017b
LAB_00420161:
00420161  ddd8                      FSTP ST0
00420163  d9e0                      FCHS
00420165  dc4140                    FADD double ptr [ECX + 0x40]
00420168  dd5940                    FSTP double ptr [ECX + 0x40]
0042016b  eb0e                      JMP LAB_0042017b
LAB_0042016d:
0042016d  ddd8                      FSTP ST0
LAB_0042016f:
0042016f  dc4140                    FADD double ptr [ECX + 0x40]
00420172  dd5940                    FSTP double ptr [ECX + 0x40]
00420175  eb04                      JMP LAB_0042017b
LAB_00420177:
00420177  ddd9                      FSTP ST1
00420179  ddd8                      FSTP ST0
LAB_0042017b:
0042017b  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420182  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420188  83b9f806000003            CMP dword ptr [ECX + 0x6f8],0x3
0042018f  753f                      JNZ LAB_004201d0
00420191  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00420194  69d278010000              IMUL EDX,EDX,0x178
0042019a  81bc0aac070000bb0b0000    CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0xbbb
004201a5  7529                      JNZ LAB_004201d0
004201a7  8b00                      MOV EAX,dword ptr [EAX]
004201a9  8b8c8394010000            MOV ECX,dword ptr [EBX + EAX*0x4 + 0x194]
004201b0  c68431f00000000a          MOV byte ptr [ECX + ESI*0x1 + 0xf0],0xa
004201b8  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004201bf  8b02                      MOV EAX,dword ptr [EDX]
004201c1  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004201c8  c68408f00000000a          MOV byte ptr [EAX + ECX*0x1 + 0xf0],0xa
LAB_004201d0:
004201d0  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004201d7  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
004201dd  8b8af4060000              MOV ECX,dword ptr [EDX + 0x6f4]
004201e3  83f905                    CMP ECX,0x5
004201e6  7405                      JZ LAB_004201ed
004201e8  83f934                    CMP ECX,0x34
004201eb  7536                      JNZ LAB_00420223
LAB_004201ed:
004201ed  b90a000000                MOV ECX,0xa
004201f2  8988fc020000              MOV dword ptr [EAX + 0x2fc],ECX
004201f8  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004201ff  898804030000              MOV dword ptr [EAX + 0x304],ECX
00420205  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0042020c  898a00030000              MOV dword ptr [EDX + 0x300],ECX
00420212  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420219  c7800803000005000000      MOV dword ptr [EAX + 0x308],0x5
LAB_00420223:
00420223  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042022a  dd4058                    FLD double ptr [EAX + 0x58]
0042022d  e89e4e0200                CALL FUN_004450d0  ; FUN_004450d0
00420232  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420239  894110                    MOV dword ptr [ECX + 0x10],EAX
0042023c  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420243  dd4060                    FLD double ptr [EAX + 0x60]
00420246  e8854e0200                CALL FUN_004450d0  ; FUN_004450d0
0042024b  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420252  894114                    MOV dword ptr [ECX + 0x14],EAX
00420255  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042025c  dd4068                    FLD double ptr [EAX + 0x68]
0042025f  e86c4e0200                CALL FUN_004450d0  ; FUN_004450d0
00420264  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042026b  894118                    MOV dword ptr [ECX + 0x18],EAX
0042026e  8b4c2438                  MOV ECX,dword ptr [ESP + 0x38]
00420272  83b9fc07000002            CMP dword ptr [ECX + 0x7fc],0x2
00420279  7556                      JNZ LAB_004202d1
0042027b  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00420282  c7829800000001000000      MOV dword ptr [EDX + 0x98],0x1
0042028c  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420293  c78098000000ffffffff      MOV dword ptr [EAX + 0x98],0xffffffff
0042029d  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
004202a4  89b19c000000              MOV dword ptr [ECX + 0x9c],ESI
004202aa  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004202b1  89baa0000000              MOV dword ptr [EDX + 0xa0],EDI
004202b7  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
004202be  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004202c5  8b9064030000              MOV EDX,dword ptr [EAX + 0x364]
004202cb  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_004202d1:
004202d1  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
004202d5  83c001                    ADD EAX,0x1
004202d8  3b442458                  CMP EAX,dword ptr [ESP + 0x58]
004202dc  8944244c                  MOV dword ptr [ESP + 0x4c],EAX
004202e0  0f8c0bfaffff              JL LAB_0041fcf1
LAB_004202e6:
004202e6  837c244001                CMP dword ptr [ESP + 0x40],0x1
004202eb  0f8ea20b0000              JLE LAB_00420e93
004202f1  33c9                      XOR ECX,ECX
004202f3  394c2440                  CMP dword ptr [ESP + 0x40],ECX
004202f7  0f8e960b0000              JLE LAB_00420e93
004202fd  8b742440                  MOV ESI,dword ptr [ESP + 0x40]
LAB_00420301:
00420301  8bc6                      MOV EAX,ESI
00420303  2501000080                AND EAX,0x80000001
00420308  7905                      JNS LAB_0042030f
0042030a  48                        DEC EAX
0042030b  83c8fe                    OR EAX,0xfffffffe
0042030e  40                        INC EAX
LAB_0042030f:
0042030f  7516                      JNZ LAB_00420327
00420311  8bc6                      MOV EAX,ESI
00420313  99                        CDQ
00420314  2bc2                      SUB EAX,EDX
00420316  d1f8                      SAR EAX,0x1
00420318  8d50ff                    LEA EDX,[EAX + -0x1]
0042031b  3bca                      CMP ECX,EDX
0042031d  7d2f                      JGE LAB_0042034e
0042031f  2bc1                      SUB EAX,ECX
00420321  8d4400fe                  LEA EAX,[EAX + EAX*0x1 + -0x2]
00420325  eb14                      JMP LAB_0042033b
LAB_00420327:
00420327  83f801                    CMP EAX,0x1
0042032a  753d                      JNZ LAB_00420369
0042032c  8bc6                      MOV EAX,ESI
0042032e  99                        CDQ
0042032f  2bc2                      SUB EAX,EDX
00420331  d1f8                      SAR EAX,0x1
00420333  3bc8                      CMP ECX,EAX
00420335  7d19                      JGE LAB_00420350
00420337  2bc1                      SUB EAX,ECX
00420339  03c0                      ADD EAX,EAX
LAB_0042033b:
0042033b  8b548c74                  MOV EDX,dword ptr [ESP + ECX*0x4 + 0x74]
0042033f  8b949394010000            MOV EDX,dword ptr [EBX + EDX*0x4 + 0x194]
00420346  8982ec000000              MOV dword ptr [EDX + 0xec],EAX
0042034c  eb1b                      JMP LAB_00420369
LAB_0042034e:
0042034e  3bc8                      CMP ECX,EAX
LAB_00420350:
00420350  7e17                      JLE LAB_00420369
00420352  8bd1                      MOV EDX,ECX
00420354  2bd0                      SUB EDX,EAX
00420356  8b448c74                  MOV EAX,dword ptr [ESP + ECX*0x4 + 0x74]
0042035a  8b848394010000            MOV EAX,dword ptr [EBX + EAX*0x4 + 0x194]
00420361  03d2                      ADD EDX,EDX
00420363  8990ec000000              MOV dword ptr [EAX + 0xec],EDX
LAB_00420369:
00420369  33c0                      XOR EAX,EAX
0042036b  85c9                      TEST ECX,ECX
0042036d  7e35                      JLE LAB_004203a4
0042036f  8b748c74                  MOV ESI,dword ptr [ESP + ECX*0x4 + 0x74]
LAB_00420373:
00420373  8b548474                  MOV EDX,dword ptr [ESP + EAX*0x4 + 0x74]
00420377  8bb4b394010000            MOV ESI,dword ptr [EBX + ESI*0x4 + 0x194]
0042037e  c68432f000000028          MOV byte ptr [EDX + ESI*0x1 + 0xf0],0x28
00420386  8b949394010000            MOV EDX,dword ptr [EBX + EDX*0x4 + 0x194]
0042038d  8b748c74                  MOV ESI,dword ptr [ESP + ECX*0x4 + 0x74]
00420391  83c001                    ADD EAX,0x1
00420394  3bc1                      CMP EAX,ECX
00420396  c68432f000000028          MOV byte ptr [EDX + ESI*0x1 + 0xf0],0x28
0042039e  7cd3                      JL LAB_00420373
004203a0  8b742440                  MOV ESI,dword ptr [ESP + 0x40]
LAB_004203a4:
004203a4  83c101                    ADD ECX,0x1
004203a7  3bce                      CMP ECX,ESI
004203a9  0f8c52ffffff              JL LAB_00420301
004203af  e9df0a0000                JMP LAB_00420e93
LAB_004203b4:
004203b4  8bb6f8060000              MOV ESI,dword ptr [ESI + 0x6f8]
004203ba  83fe01                    CMP ESI,0x1
004203bd  7413                      JZ LAB_004203d2
004203bf  83fe02                    CMP ESI,0x2
004203c2  740e                      JZ LAB_004203d2
004203c4  83fe04                    CMP ESI,0x4
004203c7  7409                      JZ LAB_004203d2
004203c9  83fe06                    CMP ESI,0x6
004203cc  0f85a7070000              JNZ LAB_00420b79
LAB_004203d2:
004203d2  39901c030000              CMP dword ptr [EAX + 0x31c],EDX
004203d8  0f8d9b070000              JGE LAB_00420b79
004203de  33f6                      XOR ESI,ESI
004203e0  89b01c030000              MOV dword ptr [EAX + 0x31c],ESI
004203e6  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004203ed  8b8a68030000              MOV ECX,dword ptr [EDX + 0x368]
004203f3  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
004203f9  83f865                    CMP EAX,0x65
004203fc  89742440                  MOV dword ptr [ESP + 0x40],ESI
00420400  7407                      JZ LAB_00420409
00420402  3dda000000                CMP EAX,0xda
00420407  7509                      JNZ LAB_00420412
LAB_00420409:
00420409  be07000000                MOV ESI,0x7
0042040e  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_00420412:
00420412  83f864                    CMP EAX,0x64
00420415  740e                      JZ LAB_00420425
00420417  3dd5000000                CMP EAX,0xd5
0042041c  7407                      JZ LAB_00420425
0042041e  3dd9000000                CMP EAX,0xd9
00420423  7509                      JNZ LAB_0042042e
LAB_00420425:
00420425  be05000000                MOV ESI,0x5
0042042a  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_0042042e:
0042042e  3dc9000000                CMP EAX,0xc9
00420433  7509                      JNZ LAB_0042043e
00420435  be03000000                MOV ESI,0x3
0042043a  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_0042043e:
0042043e  3d96000000                CMP EAX,0x96
00420443  7509                      JNZ LAB_0042044e
00420445  be0d000000                MOV ESI,0xd
0042044a  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_0042044e:
0042044e  3d97000000                CMP EAX,0x97
00420453  7509                      JNZ LAB_0042045e
00420455  be0f000000                MOV ESI,0xf
0042045a  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_0042045e:
0042045e  83f878                    CMP EAX,0x78
00420461  7405                      JZ LAB_00420468
00420463  83f87c                    CMP EAX,0x7c
00420466  7509                      JNZ LAB_00420471
LAB_00420468:
00420468  be03000000                MOV ESI,0x3
0042046d  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_00420471:
00420471  83f879                    CMP EAX,0x79
00420474  7509                      JNZ LAB_0042047f
00420476  be04000000                MOV ESI,0x4
0042047b  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_0042047f:
0042047f  83f87a                    CMP EAX,0x7a
00420482  7405                      JZ LAB_00420489
00420484  83f87b                    CMP EAX,0x7b
00420487  7509                      JNZ LAB_00420492
LAB_00420489:
00420489  be09000000                MOV ESI,0x9
0042048e  89742440                  MOV dword ptr [ESP + 0x40],ESI
LAB_00420492:
00420492  8b81ac000000              MOV EAX,dword ptr [ECX + 0xac]
00420498  83f8ff                    CMP EAX,-0x1
0042049b  7e0d                      JLE LAB_004204aa
0042049d  50                        PUSH EAX
0042049e  8b4210                    MOV EAX,dword ptr [EDX + 0x10]
004204a1  50                        PUSH EAX
004204a2  e8096bffff                CALL FUN_00416fb0  ; FUN_00416fb0
004204a7  83c408                    ADD ESP,0x8
LAB_004204aa:
004204aa  85f6                      TEST ESI,ESI
004204ac  c744243800000000          MOV dword ptr [ESP + 0x38],0x0
004204b4  0f8eb5060000              JLE LAB_00420b6f
004204ba  8b742460                  MOV ESI,dword ptr [ESP + 0x60]
LAB_004204be:
004204be  b832000000                MOV EAX,0x32
LAB_004204c3:
004204c3  807c180400                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x0
004204c8  740c                      JZ LAB_004204d6
004204ca  83c001                    ADD EAX,0x1
004204cd  3d90010000                CMP EAX,0x190
004204d2  7cef                      JL LAB_004204c3
004204d4  eb02                      JMP LAB_004204d8
LAB_004204d6:
004204d6  8bf0                      MOV ESI,EAX
LAB_004204d8:
004204d8  3d90010000                CMP EAX,0x190
004204dd  0f8488060000              JZ LAB_00420b6b
004204e3  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004204e9  33c0                      XOR EAX,EAX
004204eb  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
004204f1  7e32                      JLE LAB_00420525
004204f3  894c2434                  MOV dword ptr [ESP + 0x34],ECX
LAB_004204f7:
004204f7  8b542434                  MOV EDX,dword ptr [ESP + 0x34]
004204fb  8b12                      MOV EDX,dword ptr [EDX]
004204fd  81baf4060000e7030000      CMP dword ptr [EDX + 0x6f4],0x3e7
00420507  7418                      JZ LAB_00420521
00420509  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0042050f  8344243404                ADD dword ptr [ESP + 0x34],0x4
00420514  83c001                    ADD EAX,0x1
00420517  3b828023d804              CMP EAX,dword ptr [EDX + 0x4d82380]
0042051d  7cd8                      JL LAB_004204f7
0042051f  eb04                      JMP LAB_00420525
LAB_00420521:
00420521  8944246c                  MOV dword ptr [ESP + 0x6c],EAX
LAB_00420525:
00420525  8b44246c                  MOV EAX,dword ptr [ESP + 0x6c]
00420529  8b0c81                    MOV ECX,dword ptr [ECX + EAX*0x4]
0042052c  894c2448                  MOV dword ptr [ESP + 0x48],ECX
00420530  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420537  894c2434                  MOV dword ptr [ESP + 0x34],ECX
0042053b  e8905cfeff                CALL FUN_004061d0  ; FUN_004061d0
00420540  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00420546  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
0042054a  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
0042054e  898868030000              MOV dword ptr [EAX + 0x368],ECX
00420554  8b9190000000              MOV EDX,dword ptr [ECX + 0x90]
0042055a  dd5858                    FSTP double ptr [EAX + 0x58]
0042055d  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00420563  6a07                      PUSH 0x7
00420565  dd5860                    FSTP double ptr [EAX + 0x60]
00420568  89901c030000              MOV dword ptr [EAX + 0x31c],EDX
0042056e  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00420574  68a6000000                PUSH 0xa6
00420579  dd5868                    FSTP double ptr [EAX + 0x68]
0042057c  c6441e0401                MOV byte ptr [ESI + EBX*0x1 + 0x4],0x1
00420581  e8ea6bffff                CALL FUN_00417170  ; FUN_00417170
00420586  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0042058d  8b5110                    MOV EDX,dword ptr [ECX + 0x10]
00420590  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420597  8d4410fd                  LEA EAX,[EAX + EDX*0x1 + -0x3]
0042059b  6a07                      PUSH 0x7
0042059d  68a7000000                PUSH 0xa7
004205a2  894110                    MOV dword ptr [ECX + 0x10],EAX
004205a5  e8c66bffff                CALL FUN_00417170  ; FUN_00417170
004205aa  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004205b1  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
004205b4  8d5408fd                  LEA EDX,[EAX + ECX*0x1 + -0x3]
004205b8  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004205bf  895014                    MOV dword ptr [EAX + 0x14],EDX
004205c2  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
004205c9  8b4118                    MOV EAX,dword ptr [ECX + 0x18]
004205cc  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004205d3  894218                    MOV dword ptr [EDX + 0x18],EAX
004205d6  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004205dd  db4018                    FILD dword ptr [EAX + 0x18]
004205e0  83c410                    ADD ESP,0x10
004205e3  dd5868                    FSTP double ptr [EAX + 0x68]
004205e6  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004205ed  db4014                    FILD dword ptr [EAX + 0x14]
004205f0  dd5860                    FSTP double ptr [EAX + 0x60]
004205f3  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004205fa  db4010                    FILD dword ptr [EAX + 0x10]
004205fd  dd5858                    FSTP double ptr [EAX + 0x58]
00420600  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
00420607  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042060d  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
00420613  3d96000000                CMP EAX,0x96
00420618  740e                      JZ LAB_00420628
0042061a  3d97000000                CMP EAX,0x97
0042061f  7407                      JZ LAB_00420628
00420621  3dd5000000                CMP EAX,0xd5
00420626  752e                      JNZ LAB_00420656
LAB_00420628:
00420628  6a14                      PUSH 0x14
0042062a  68a8000000                PUSH 0xa8
0042062f  e83c6bffff                CALL FUN_00417170  ; FUN_00417170
00420634  99                        CDQ
00420635  2bc2                      SUB EAX,EDX
00420637  d1f8                      SAR EAX,0x1
00420639  83c408                    ADD ESP,0x8
0042063c  f7d8                      NEG EAX
0042063e  89442448                  MOV dword ptr [ESP + 0x48],EAX
00420642  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420649  db442448                  FILD dword ptr [ESP + 0x48]
0042064d  dc2580794400              FSUB double ptr [DAT_00447980]  ; DAT_00447980
00420653  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_00420656:
00420656  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0042065d  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00420663  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
00420669  83f864                    CMP EAX,0x64
0042066c  7433                      JZ LAB_004206a1
0042066e  3dc9000000                CMP EAX,0xc9
00420673  742c                      JZ LAB_004206a1
00420675  83f865                    CMP EAX,0x65
00420678  7427                      JZ LAB_004206a1
0042067a  83f878                    CMP EAX,0x78
0042067d  7422                      JZ LAB_004206a1
0042067f  83f879                    CMP EAX,0x79
00420682  741d                      JZ LAB_004206a1
00420684  83f87a                    CMP EAX,0x7a
00420687  7418                      JZ LAB_004206a1
00420689  83f87b                    CMP EAX,0x7b
0042068c  7413                      JZ LAB_004206a1
0042068e  83f87c                    CMP EAX,0x7c
00420691  740e                      JZ LAB_004206a1
00420693  3dd9000000                CMP EAX,0xd9
00420698  7407                      JZ LAB_004206a1
0042069a  3dda000000                CMP EAX,0xda
0042069f  752e                      JNZ LAB_004206cf
LAB_004206a1:
004206a1  6a08                      PUSH 0x8
004206a3  68a9000000                PUSH 0xa9
004206a8  e8c36affff                CALL FUN_00417170  ; FUN_00417170
004206ad  99                        CDQ
004206ae  2bc2                      SUB EAX,EDX
004206b0  d1f8                      SAR EAX,0x1
004206b2  83c408                    ADD ESP,0x8
004206b5  f7d8                      NEG EAX
004206b7  89442448                  MOV dword ptr [ESP + 0x48],EAX
004206bb  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004206c2  db442448                  FILD dword ptr [ESP + 0x48]
004206c6  dc2540794400              FSUB double ptr [DAT_00447940]  ; DAT_00447940
004206cc  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_004206cf:
004206cf  6a0b                      PUSH 0xb
004206d1  68aa000000                PUSH 0xaa
004206d6  e8956affff                CALL FUN_00417170  ; FUN_00417170
004206db  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004206e2  89442450                  MOV dword ptr [ESP + 0x50],EAX
004206e6  db442450                  FILD dword ptr [ESP + 0x50]
004206ea  83c408                    ADD ESP,0x8
004206ed  dc2548904400              FSUB double ptr [DAT_00449048]  ; DAT_00449048
004206f3  dd5940                    FSTP double ptr [ECX + 0x40]
004206f6  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004206fd  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
00420703  81b8f406000096000000      CMP dword ptr [EAX + 0x6f4],0x96
0042070d  753c                      JNZ LAB_0042074b
0042070f  837c243805                CMP dword ptr [ESP + 0x38],0x5
00420714  6a04                      PUSH 0x4
00420716  7d19                      JGE LAB_00420731
00420718  68ab000000                PUSH 0xab
0042071d  e84e6affff                CALL FUN_00417170  ; FUN_00417170
00420722  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420729  83c408                    ADD ESP,0x8
0042072c  894170                    MOV dword ptr [ECX + 0x70],EAX
0042072f  eb1a                      JMP LAB_0042074b
LAB_00420731:
00420731  68ac000000                PUSH 0xac
00420736  e8356affff                CALL FUN_00417170  ; FUN_00417170
0042073b  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420742  83c408                    ADD ESP,0x8
00420745  83c004                    ADD EAX,0x4
00420748  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_0042074b:
0042074b  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420752  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420758  83b9f406000064            CMP dword ptr [ECX + 0x6f4],0x64
0042075f  753f                      JNZ LAB_004207a0
00420761  837c243802                CMP dword ptr [ESP + 0x38],0x2
00420766  6a04                      PUSH 0x4
00420768  7d1c                      JGE LAB_00420786
0042076a  68ad000000                PUSH 0xad
0042076f  e8fc69ffff                CALL FUN_00417170  ; FUN_00417170
00420774  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0042077b  83c408                    ADD ESP,0x8
0042077e  83c00a                    ADD EAX,0xa
00420781  894270                    MOV dword ptr [EDX + 0x70],EAX
00420784  eb1a                      JMP LAB_004207a0
LAB_00420786:
00420786  68ae000000                PUSH 0xae
0042078b  e8e069ffff                CALL FUN_00417170  ; FUN_00417170
00420790  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420797  83c408                    ADD ESP,0x8
0042079a  83c00e                    ADD EAX,0xe
0042079d  894170                    MOV dword ptr [ECX + 0x70],EAX
LAB_004207a0:
004207a0  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004207a7  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
004207ad  81b8f4060000d5000000      CMP dword ptr [EAX + 0x6f4],0xd5
004207b7  7543                      JNZ LAB_004207fc
004207b9  837c243802                CMP dword ptr [ESP + 0x38],0x2
004207be  6a04                      PUSH 0x4
004207c0  7d1e                      JGE LAB_004207e0
004207c2  68af000000                PUSH 0xaf
004207c7  e8a469ffff                CALL FUN_00417170  ; FUN_00417170
004207cc  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004207d3  83c408                    ADD ESP,0x8
004207d6  0596000000                ADD EAX,0x96
004207db  894170                    MOV dword ptr [ECX + 0x70],EAX
004207de  eb1c                      JMP LAB_004207fc
LAB_004207e0:
004207e0  68b0000000                PUSH 0xb0
004207e5  e88669ffff                CALL FUN_00417170  ; FUN_00417170
004207ea  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004207f1  83c408                    ADD ESP,0x8
004207f4  059a000000                ADD EAX,0x9a
004207f9  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_004207fc:
004207fc  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420803  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420809  83b9f406000065            CMP dword ptr [ECX + 0x6f4],0x65
00420810  7559                      JNZ LAB_0042086b
00420812  837c243805                CMP dword ptr [ESP + 0x38],0x5
00420817  7d36                      JGE LAB_0042084f
00420819  6a02                      PUSH 0x2
0042081b  68b1000000                PUSH 0xb1
00420820  e84b69ffff                CALL FUN_00417170  ; FUN_00417170
00420825  8d148514000000            LEA EDX,[EAX*0x4 + 0x14]
0042082c  6a04                      PUSH 0x4
0042082e  68b2000000                PUSH 0xb2
00420833  89542458                  MOV dword ptr [ESP + 0x58],EDX
00420837  e83469ffff                CALL FUN_00417170  ; FUN_00417170
0042083c  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420843  83c410                    ADD ESP,0x10
00420846  03442448                  ADD EAX,dword ptr [ESP + 0x48]
0042084a  894170                    MOV dword ptr [ECX + 0x70],EAX
0042084d  eb1c                      JMP LAB_0042086b
LAB_0042084f:
0042084f  6a04                      PUSH 0x4
00420851  68b3000000                PUSH 0xb3
00420856  e81569ffff                CALL FUN_00417170  ; FUN_00417170
0042085b  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420862  83c408                    ADD ESP,0x8
00420865  83c01e                    ADD EAX,0x1e
00420868  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_0042086b:
0042086b  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420872  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420878  81b9f406000097000000      CMP dword ptr [ECX + 0x6f4],0x97
00420882  0f8579000000              JNZ LAB_00420901
00420888  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
0042088c  83f802                    CMP EAX,0x2
0042088f  6a04                      PUSH 0x4
00420891  7d1c                      JGE LAB_004208af
00420893  68b4000000                PUSH 0xb4
00420898  e8d368ffff                CALL FUN_00417170  ; FUN_00417170
0042089d  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004208a4  83c408                    ADD ESP,0x8
004208a7  83c028                    ADD EAX,0x28
004208aa  894270                    MOV dword ptr [EDX + 0x70],EAX
004208ad  eb52                      JMP LAB_00420901
LAB_004208af:
004208af  83f805                    CMP EAX,0x5
004208b2  7d12                      JGE LAB_004208c6
004208b4  68b5000000                PUSH 0xb5
004208b9  e8b268ffff                CALL FUN_00417170  ; FUN_00417170
004208be  83c408                    ADD ESP,0x8
004208c1  83c02c                    ADD EAX,0x2c
004208c4  eb31                      JMP LAB_004208f7
LAB_004208c6:
004208c6  83f808                    CMP EAX,0x8
004208c9  7d1c                      JGE LAB_004208e7
004208cb  68b6000000                PUSH 0xb6
004208d0  e89b68ffff                CALL FUN_00417170  ; FUN_00417170
004208d5  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004208dc  83c408                    ADD ESP,0x8
004208df  83c032                    ADD EAX,0x32
004208e2  894270                    MOV dword ptr [EDX + 0x70],EAX
004208e5  eb1a                      JMP LAB_00420901
LAB_004208e7:
004208e7  68b7000000                PUSH 0xb7
004208ec  e87f68ffff                CALL FUN_00417170  ; FUN_00417170
004208f1  83c408                    ADD ESP,0x8
004208f4  83c036                    ADD EAX,0x36
LAB_004208f7:
004208f7  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004208fe  894170                    MOV dword ptr [ECX + 0x70],EAX
LAB_00420901:
00420901  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00420908  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042090e  83b8f406000078            CMP dword ptr [EAX + 0x6f4],0x78
00420915  7548                      JNZ LAB_0042095f
00420917  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
0042091b  83f802                    CMP EAX,0x2
0042091e  7d1e                      JGE LAB_0042093e
00420920  6a04                      PUSH 0x4
00420922  68b8000000                PUSH 0xb8
00420927  e84468ffff                CALL FUN_00417170  ; FUN_00417170
0042092c  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420933  83c408                    ADD ESP,0x8
00420936  83c036                    ADD EAX,0x36
00420939  894170                    MOV dword ptr [ECX + 0x70],EAX
0042093c  eb21                      JMP LAB_0042095f
LAB_0042093e:
0042093e  83f805                    CMP EAX,0x5
00420941  7d1c                      JGE LAB_0042095f
00420943  6a04                      PUSH 0x4
00420945  68b9000000                PUSH 0xb9
0042094a  e82168ffff                CALL FUN_00417170  ; FUN_00417170
0042094f  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420956  83c408                    ADD ESP,0x8
00420959  83c01e                    ADD EAX,0x1e
0042095c  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_0042095f:
0042095f  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420966  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042096c  83b9f40600007c            CMP dword ptr [ECX + 0x6f4],0x7c
00420973  751e                      JNZ LAB_00420993
00420975  6a04                      PUSH 0x4
00420977  68ba000000                PUSH 0xba
0042097c  e8ef67ffff                CALL FUN_00417170  ; FUN_00417170
00420981  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420988  83c408                    ADD ESP,0x8
0042098b  05aa000000                ADD EAX,0xaa
00420990  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_00420993:
00420993  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0042099a  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004209a0  83b9f406000079            CMP dword ptr [ECX + 0x6f4],0x79
004209a7  751c                      JNZ LAB_004209c5
004209a9  6a04                      PUSH 0x4
004209ab  68bb000000                PUSH 0xbb
004209b0  e8bb67ffff                CALL FUN_00417170  ; FUN_00417170
004209b5  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004209bc  83c408                    ADD ESP,0x8
004209bf  83c03c                    ADD EAX,0x3c
004209c2  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_004209c5:
004209c5  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
004209cc  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
004209d2  83b9f40600007a            CMP dword ptr [ECX + 0x6f4],0x7a
004209d9  0f858d000000              JNZ LAB_00420a6c
004209df  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
004209e3  83f801                    CMP EAX,0x1
004209e6  6a04                      PUSH 0x4
004209e8  7d1c                      JGE LAB_00420a06
004209ea  68bc000000                PUSH 0xbc
004209ef  e87c67ffff                CALL FUN_00417170  ; FUN_00417170
004209f4  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004209fb  83c408                    ADD ESP,0x8
004209fe  83c046                    ADD EAX,0x46
00420a01  894270                    MOV dword ptr [EDX + 0x70],EAX
00420a04  eb66                      JMP LAB_00420a6c
LAB_00420a06:
00420a06  83f803                    CMP EAX,0x3
00420a09  7d1c                      JGE LAB_00420a27
00420a0b  68bd000000                PUSH 0xbd
00420a10  e85b67ffff                CALL FUN_00417170  ; FUN_00417170
00420a15  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420a1c  83c408                    ADD ESP,0x8
00420a1f  83c050                    ADD EAX,0x50
00420a22  894170                    MOV dword ptr [ECX + 0x70],EAX
00420a25  eb45                      JMP LAB_00420a6c
LAB_00420a27:
00420a27  68be000000                PUSH 0xbe
00420a2c  e83f67ffff                CALL FUN_00417170  ; FUN_00417170
00420a31  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420a38  83c04a                    ADD EAX,0x4a
00420a3b  6a12                      PUSH 0x12
00420a3d  68bf000000                PUSH 0xbf
00420a42  894270                    MOV dword ptr [EDX + 0x70],EAX
00420a45  e82667ffff                CALL FUN_00417170  ; FUN_00417170
00420a4a  99                        CDQ
00420a4b  2bc2                      SUB EAX,EDX
00420a4d  d1f8                      SAR EAX,0x1
00420a4f  83c410                    ADD ESP,0x10
00420a52  f7d8                      NEG EAX
00420a54  89442448                  MOV dword ptr [ESP + 0x48],EAX
00420a58  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420a5f  db442448                  FILD dword ptr [ESP + 0x48]
00420a63  dc25c0794400              FSUB double ptr [DAT_004479c0]  ; DAT_004479c0
00420a69  dd5848                    FSTP double ptr [EAX + 0x48]
LAB_00420a6c:
00420a6c  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
00420a73  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
00420a79  83baf40600007b            CMP dword ptr [EDX + 0x6f4],0x7b
00420a80  0f8591000000              JNZ LAB_00420b17
00420a86  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
00420a8a  83f801                    CMP EAX,0x1
00420a8d  6a04                      PUSH 0x4
00420a8f  7d1e                      JGE LAB_00420aaf
00420a91  68c0000000                PUSH 0xc0
00420a96  e8d566ffff                CALL FUN_00417170  ; FUN_00417170
00420a9b  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420aa2  83c408                    ADD ESP,0x8
00420aa5  05a0000000                ADD EAX,0xa0
00420aaa  894170                    MOV dword ptr [ECX + 0x70],EAX
00420aad  eb68                      JMP LAB_00420b17
LAB_00420aaf:
00420aaf  83f803                    CMP EAX,0x3
00420ab2  7d1e                      JGE LAB_00420ad2
00420ab4  68c1000000                PUSH 0xc1
00420ab9  e8b266ffff                CALL FUN_00417170  ; FUN_00417170
00420abe  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420ac5  83c408                    ADD ESP,0x8
00420ac8  05a4000000                ADD EAX,0xa4
00420acd  894270                    MOV dword ptr [EDX + 0x70],EAX
00420ad0  eb45                      JMP LAB_00420b17
LAB_00420ad2:
00420ad2  68c2000000                PUSH 0xc2
00420ad7  e89466ffff                CALL FUN_00417170  ; FUN_00417170
00420adc  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420ae3  83c04a                    ADD EAX,0x4a
00420ae6  6a12                      PUSH 0x12
00420ae8  68c3000000                PUSH 0xc3
00420aed  894170                    MOV dword ptr [ECX + 0x70],EAX
00420af0  e87b66ffff                CALL FUN_00417170  ; FUN_00417170
00420af5  99                        CDQ
00420af6  2bc2                      SUB EAX,EDX
00420af8  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420aff  d1f8                      SAR EAX,0x1
00420b01  83c410                    ADD ESP,0x10
00420b04  f7d8                      NEG EAX
00420b06  89442448                  MOV dword ptr [ESP + 0x48],EAX
00420b0a  db442448                  FILD dword ptr [ESP + 0x48]
00420b0e  dc25c0794400              FSUB double ptr [DAT_004479c0]  ; DAT_004479c0
00420b14  dd5a48                    FSTP double ptr [EDX + 0x48]
LAB_00420b17:
00420b17  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420b1e  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420b24  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
00420b2a  3dd9000000                CMP EAX,0xd9
00420b2f  7407                      JZ LAB_00420b38
00420b31  3dda000000                CMP EAX,0xda
00420b36  751e                      JNZ LAB_00420b56
LAB_00420b38:
00420b38  6a04                      PUSH 0x4
00420b3a  68c4000000                PUSH 0xc4
00420b3f  e82c66ffff                CALL FUN_00417170  ; FUN_00417170
00420b44  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420b4b  83c408                    ADD ESP,0x8
00420b4e  05ae000000                ADD EAX,0xae
00420b53  894270                    MOV dword ptr [EDX + 0x70],EAX
LAB_00420b56:
00420b56  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
00420b5a  83c001                    ADD EAX,0x1
00420b5d  3b442440                  CMP EAX,dword ptr [ESP + 0x40]
00420b61  89442438                  MOV dword ptr [ESP + 0x38],EAX
00420b65  0f8c53f9ffff              JL LAB_004204be
LAB_00420b6b:
00420b6b  89742460                  MOV dword ptr [ESP + 0x60],ESI
LAB_00420b6f:
00420b6f  c6443b0400                MOV byte ptr [EBX + EDI*0x1 + 0x4],0x0
00420b74  e91a030000                JMP LAB_00420e93
LAB_00420b79:
00420b79  83ff0a                    CMP EDI,0xa
00420b7c  0f8d11030000              JGE LAB_00420e93
00420b82  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
00420b88  0f8e05030000              JLE LAB_00420e93
00420b8e  3bf2                      CMP ESI,EDX
00420b90  0f85fd020000              JNZ LAB_00420e93
00420b96  8b880c040000              MOV ECX,dword ptr [EAX + 0x40c]
00420b9c  33d2                      XOR EDX,EDX
00420b9e  be09000000                MOV ESI,0x9
00420ba3  3bce                      CMP ECX,ESI
00420ba5  89542438                  MOV dword ptr [ESP + 0x38],EDX
00420ba9  0f8571000000              JNZ LAB_00420c20
00420baf  399010040000              CMP dword ptr [EAX + 0x410],EDX
00420bb5  7519                      JNZ LAB_00420bd0
00420bb7  39b014040000              CMP dword ptr [EAX + 0x414],ESI
00420bbd  7511                      JNZ LAB_00420bd0
00420bbf  399018040000              CMP dword ptr [EAX + 0x418],EDX
00420bc5  7509                      JNZ LAB_00420bd0
00420bc7  ba64000000                MOV EDX,0x64
00420bcc  89542438                  MOV dword ptr [ESP + 0x38],EDX
LAB_00420bd0:
00420bd0  3bce                      CMP ECX,ESI
00420bd2  754c                      JNZ LAB_00420c20
00420bd4  39b010040000              CMP dword ptr [EAX + 0x410],ESI
00420bda  7519                      JNZ LAB_00420bf5
00420bdc  39b014040000              CMP dword ptr [EAX + 0x414],ESI
00420be2  7511                      JNZ LAB_00420bf5
00420be4  39b018040000              CMP dword ptr [EAX + 0x418],ESI
00420bea  7509                      JNZ LAB_00420bf5
00420bec  ba66000000                MOV EDX,0x66
00420bf1  89542438                  MOV dword ptr [ESP + 0x38],EDX
LAB_00420bf5:
00420bf5  3bce                      CMP ECX,ESI
00420bf7  7527                      JNZ LAB_00420c20
00420bf9  b905000000                MOV ECX,0x5
00420bfe  398810040000              CMP dword ptr [EAX + 0x410],ECX
00420c04  751a                      JNZ LAB_00420c20
00420c06  39b014040000              CMP dword ptr [EAX + 0x414],ESI
00420c0c  7512                      JNZ LAB_00420c20
00420c0e  398818040000              CMP dword ptr [EAX + 0x418],ECX
00420c14  750a                      JNZ LAB_00420c20
00420c16  c744243868000000          MOV dword ptr [ESP + 0x38],0x68
00420c1e  eb08                      JMP LAB_00420c28
LAB_00420c20:
00420c20  85d2                      TEST EDX,EDX
00420c22  0f8e6b020000              JLE LAB_00420e93
LAB_00420c28:
00420c28  33c9                      XOR ECX,ECX
00420c2a  83ceff                    OR ESI,0xffffffff
00420c2d  0bd6                      OR EDX,ESI
00420c2f  898818040000              MOV dword ptr [EAX + 0x418],ECX
00420c35  898814040000              MOV dword ptr [EAX + 0x414],ECX
00420c3b  898810040000              MOV dword ptr [EAX + 0x410],ECX
00420c41  89880c040000              MOV dword ptr [EAX + 0x40c],ECX
00420c47  898808040000              MOV dword ptr [EAX + 0x408],ECX
00420c4d  89542448                  MOV dword ptr [ESP + 0x48],EDX
00420c51  b832000000                MOV EAX,0x32
LAB_00420c56:
00420c56  807c180400                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x0
00420c5b  740c                      JZ LAB_00420c69
00420c5d  83c001                    ADD EAX,0x1
00420c60  3d90010000                CMP EAX,0x190
00420c65  7cef                      JL LAB_00420c56
00420c67  eb02                      JMP LAB_00420c6b
LAB_00420c69:
00420c69  8bf0                      MOV ESI,EAX
LAB_00420c6b:
00420c6b  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00420c71  33c0                      XOR EAX,EAX
00420c73  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
00420c79  7e34                      JLE LAB_00420caf
00420c7b  894c2434                  MOV dword ptr [ESP + 0x34],ECX
LAB_00420c7f:
00420c7f  8b542434                  MOV EDX,dword ptr [ESP + 0x34]
00420c83  8b12                      MOV EDX,dword ptr [EDX]
00420c85  81baf4060000e6030000      CMP dword ptr [EDX + 0x6f4],0x3e6
00420c8f  741c                      JZ LAB_00420cad
00420c91  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00420c97  8344243404                ADD dword ptr [ESP + 0x34],0x4
00420c9c  83c001                    ADD EAX,0x1
00420c9f  3b828023d804              CMP EAX,dword ptr [EDX + 0x4d82380]
00420ca5  7cd8                      JL LAB_00420c7f
00420ca7  8b542448                  MOV EDX,dword ptr [ESP + 0x48]
00420cab  eb02                      JMP LAB_00420caf
LAB_00420cad:
00420cad  8bd0                      MOV EDX,EAX
LAB_00420caf:
00420caf  83feff                    CMP ESI,-0x1
00420cb2  0f84db010000              JZ LAB_00420e93
00420cb8  83faff                    CMP EDX,-0x1
00420cbb  0f84d2010000              JZ LAB_00420e93
00420cc1  8b0491                    MOV EAX,dword ptr [ECX + EDX*0x4]
00420cc4  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420ccb  89442448                  MOV dword ptr [ESP + 0x48],EAX
00420ccf  894c2434                  MOV dword ptr [ESP + 0x34],ECX
00420cd3  e8f854feff                CALL FUN_004061d0  ; FUN_004061d0
00420cd8  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00420cde  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
00420ce2  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
00420ce6  898868030000              MOV dword ptr [EAX + 0x368],ECX
00420cec  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
00420cf2  dd5858                    FSTP double ptr [EAX + 0x58]
00420cf5  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00420cfb  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
00420d01  dd5860                    FSTP double ptr [EAX + 0x60]
00420d04  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00420d0a  dd5868                    FSTP double ptr [EAX + 0x68]
00420d0d  c6441e0401                MOV byte ptr [ESI + EBX*0x1 + 0x4],0x1
00420d12  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00420d19  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00420d1c  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d23  894810                    MOV dword ptr [EAX + 0x10],ECX
00420d26  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d2d  33c9                      XOR ECX,ECX
00420d2f  894a14                    MOV dword ptr [EDX + 0x14],ECX
00420d32  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420d39  8b4018                    MOV EAX,dword ptr [EAX + 0x18]
00420d3c  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d43  894218                    MOV dword ptr [EDX + 0x18],EAX
00420d46  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d4d  8b542438                  MOV EDX,dword ptr [ESP + 0x38]
00420d51  83c29c                    ADD EDX,-0x64
00420d54  895070                    MOV dword ptr [EAX + 0x70],EDX
00420d57  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d5e  db4018                    FILD dword ptr [EAX + 0x18]
00420d61  894c2434                  MOV dword ptr [ESP + 0x34],ECX
00420d65  dd5868                    FSTP double ptr [EAX + 0x68]
00420d68  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d6f  db4014                    FILD dword ptr [EAX + 0x14]
00420d72  dd5860                    FSTP double ptr [EAX + 0x60]
00420d75  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d7c  db4010                    FILD dword ptr [EAX + 0x10]
00420d7f  dd5858                    FSTP double ptr [EAX + 0x58]
00420d82  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d89  d9ee                      FLDZ
00420d8b  dd5240                    FST double ptr [EDX + 0x40]
00420d8e  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420d95  dd5848                    FSTP double ptr [EAX + 0x48]
00420d98  8d8394010000              LEA EAX,[EBX + 0x194]
00420d9e  89442440                  MOV dword ptr [ESP + 0x40],EAX
00420da2  eb0c                      JMP LAB_00420db0
LAB_00420db0:
00420db0  8b4c2434                  MOV ECX,dword ptr [ESP + 0x34]
00420db4  807c190401                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x1
00420db9  0f85b9000000              JNZ LAB_00420e78
00420dbf  8b542440                  MOV EDX,dword ptr [ESP + 0x40]
00420dc3  8b02                      MOV EAX,dword ptr [EDX]
00420dc5  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00420dcc  0f8ea6000000              JLE LAB_00420e78
00420dd2  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420dd8  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
00420ddf  0f8593000000              JNZ LAB_00420e78
00420de5  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00420dec  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
00420df2  3b8a64030000              CMP ECX,dword ptr [EDX + 0x364]
00420df8  0f857a000000              JNZ LAB_00420e78
00420dfe  8b4c2438                  MOV ECX,dword ptr [ESP + 0x38]
00420e02  83f964                    CMP ECX,0x64
00420e05  7551                      JNZ LAB_00420e58
00420e07  6a51                      PUSH 0x51
00420e09  68c5000000                PUSH 0xc5
00420e0e  e85d63ffff                CALL FUN_00417170  ; FUN_00417170
00420e13  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420e1a  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00420e1d  8d5408d8                  LEA EDX,[EAX + ECX*0x1 + -0x28]
00420e21  8b442448                  MOV EAX,dword ptr [ESP + 0x48]
00420e25  8b08                      MOV ECX,dword ptr [EAX]
00420e27  6a51                      PUSH 0x51
00420e29  68c6000000                PUSH 0xc6
00420e2e  8991fc030000              MOV dword ptr [ECX + 0x3fc],EDX
00420e34  e83763ffff                CALL FUN_00417170  ; FUN_00417170
00420e39  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00420e40  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
00420e43  8d5408d8                  LEA EDX,[EAX + ECX*0x1 + -0x28]
00420e47  8b442450                  MOV EAX,dword ptr [ESP + 0x50]
00420e4b  8b08                      MOV ECX,dword ptr [EAX]
00420e4d  83c410                    ADD ESP,0x10
00420e50  899100040000              MOV dword ptr [ECX + 0x400],EDX
00420e56  eb20                      JMP LAB_00420e78
LAB_00420e58:
00420e58  83f966                    CMP ECX,0x66
00420e5b  750c                      JNZ LAB_00420e69
00420e5d  c7800404000001000000      MOV dword ptr [EAX + 0x404],0x1
00420e67  eb0f                      JMP LAB_00420e78
LAB_00420e69:
00420e69  83f968                    CMP ECX,0x68
00420e6c  750a                      JNZ LAB_00420e78
00420e6e  c7800404000000000000      MOV dword ptr [EAX + 0x404],0x0
LAB_00420e78:
00420e78  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
00420e7c  8344244004                ADD dword ptr [ESP + 0x40],0x4
00420e81  83c001                    ADD EAX,0x1
00420e84  3d90010000                CMP EAX,0x190
00420e89  89442434                  MOV dword ptr [ESP + 0x34],EAX
00420e8d  0f8c1dffffff              JL LAB_00420db0
LAB_00420e93:
00420e93  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00420e9a  8b5078                    MOV EDX,dword ptr [EAX + 0x78]
00420e9d  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
00420ea3  8bf2                      MOV ESI,EDX
00420ea5  69f678010000              IMUL ESI,ESI,0x178
00420eab  83bc0eac0700000d          CMP dword ptr [ESI + ECX*0x1 + 0x7ac],0xd
00420eb3  740c                      JZ LAB_00420ec1
00420eb5  81fac8000000              CMP EDX,0xc8
00420ebb  0f857e020000              JNZ LAB_0042113f
LAB_00420ec1:
00420ec1  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
00420ec4  8bf2                      MOV ESI,EDX
00420ec6  69f678010000              IMUL ESI,ESI,0x178
00420ecc  83bc0eac0700000d          CMP dword ptr [ESI + ECX*0x1 + 0x7ac],0xd
00420ed4  0f8465020000              JZ LAB_0042113f
00420eda  81fac8000000              CMP EDX,0xc8
00420ee0  0f8459020000              JZ LAB_0042113f
00420ee6  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
00420ee9  6a0f                      PUSH 0xf
00420eeb  52                        PUSH EDX
00420eec  e89f61ffff                CALL FUN_00417090  ; FUN_00417090
00420ef1  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00420ef7  33c0                      XOR EAX,EAX
00420ef9  83c408                    ADD ESP,0x8
00420efc  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
00420f02  0f8e37020000              JLE LAB_0042113f
00420f08  bae7030000                MOV EDX,0x3e7
00420f0d  8d4900                    LEA ECX,[ECX]
LAB_00420f10:
00420f10  8b31                      MOV ESI,dword ptr [ECX]
00420f12  3996f4060000              CMP dword ptr [ESI + 0x6f4],EDX
00420f18  7419                      JZ LAB_00420f33
00420f1a  8bb3d4070000              MOV ESI,dword ptr [EBX + 0x7d4]
00420f20  83c001                    ADD EAX,0x1
00420f23  83c104                    ADD ECX,0x4
00420f26  3b868023d804              CMP EAX,dword ptr [ESI + 0x4d82380]
00420f2c  7ce2                      JL LAB_00420f10
00420f2e  e90c020000                JMP LAB_0042113f
LAB_00420f33:
00420f33  83f8ff                    CMP EAX,-0x1
00420f36  89442448                  MOV dword ptr [ESP + 0x48],EAX
00420f3a  0f8eff010000              JLE LAB_0042113f
00420f40  8b74245c                  MOV ESI,dword ptr [ESP + 0x5c]
00420f44  c744245800000000          MOV dword ptr [ESP + 0x58],0x0
LAB_00420f4c:
00420f4c  b832000000                MOV EAX,0x32
LAB_00420f51:
00420f51  807c180400                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x0
00420f56  740c                      JZ LAB_00420f64
00420f58  83c001                    ADD EAX,0x1
00420f5b  3d90010000                CMP EAX,0x190
00420f60  7cef                      JL LAB_00420f51
00420f62  eb02                      JMP LAB_00420f66
LAB_00420f64:
00420f64  8bf0                      MOV ESI,EAX
LAB_00420f66:
00420f66  3d90010000                CMP EAX,0x190
00420f6b  0f84ca010000              JZ LAB_0042113b
00420f71  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00420f77  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
00420f7b  8b1488                    MOV EDX,dword ptr [EAX + ECX*0x4]
00420f7e  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00420f85  8954245c                  MOV dword ptr [ESP + 0x5c],EDX
00420f89  894c2434                  MOV dword ptr [ESP + 0x34],ECX
00420f8d  e83e52feff                CALL FUN_004061d0  ; FUN_004061d0
00420f92  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00420f98  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
00420f9c  8b4c245c                  MOV ECX,dword ptr [ESP + 0x5c]
00420fa0  898868030000              MOV dword ptr [EAX + 0x368],ECX
00420fa6  8b8990000000              MOV ECX,dword ptr [ECX + 0x90]
00420fac  dd5858                    FSTP double ptr [EAX + 0x58]
00420faf  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00420fb5  89881c030000              MOV dword ptr [EAX + 0x31c],ECX
00420fbb  dd5860                    FSTP double ptr [EAX + 0x60]
00420fbe  6a1d                      PUSH 0x1d
00420fc0  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00420fc6  68c7000000                PUSH 0xc7
00420fcb  dd5868                    FSTP double ptr [EAX + 0x68]
00420fce  c6441e0401                MOV byte ptr [ESI + EBX*0x1 + 0x4],0x1
00420fd3  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00420fda  8b4a10                    MOV ECX,dword ptr [EDX + 0x10]
00420fdd  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420fe4  894810                    MOV dword ptr [EAX + 0x10],ECX
00420fe7  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00420fee  8b4a14                    MOV ECX,dword ptr [EDX + 0x14]
00420ff1  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00420ff8  894814                    MOV dword ptr [EAX + 0x14],ECX
00420ffb  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00421002  8b4a18                    MOV ECX,dword ptr [EDX + 0x18]
00421005  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042100c  894818                    MOV dword ptr [EAX + 0x18],ECX
0042100f  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00421016  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042101d  dd4268                    FLD double ptr [EDX + 0x68]
00421020  dd5868                    FSTP double ptr [EAX + 0x68]
00421023  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0042102a  dd4160                    FLD double ptr [ECX + 0x60]
0042102d  e83e61ffff                CALL FUN_00417170  ; FUN_00417170
00421032  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00421039  89442464                  MOV dword ptr [ESP + 0x64],EAX
0042103d  db442464                  FILD dword ptr [ESP + 0x64]
00421041  6a27                      PUSH 0x27
00421043  68c8000000                PUSH 0xc8
00421048  dee9                      FSUBP
0042104a  dd5a60                    FSTP double ptr [EDX + 0x60]
0042104d  e81e61ffff                CALL FUN_00417170  ; FUN_00417170
00421052  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00421059  83e813                    SUB EAX,0x13
0042105c  8944246c                  MOV dword ptr [ESP + 0x6c],EAX
00421060  db44246c                  FILD dword ptr [ESP + 0x6c]
00421064  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0042106b  6a14                      PUSH 0x14
0042106d  68c9000000                PUSH 0xc9
00421072  dc4058                    FADD double ptr [EAX + 0x58]
00421075  dd5958                    FSTP double ptr [ECX + 0x58]
00421078  e8f360ffff                CALL FUN_00417170  ; FUN_00417170
0042107d  99                        CDQ
0042107e  2bc2                      SUB EAX,EDX
00421080  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00421087  d1f8                      SAR EAX,0x1
00421089  f7d8                      NEG EAX
0042108b  89442474                  MOV dword ptr [ESP + 0x74],EAX
0042108f  6a0b                      PUSH 0xb
00421091  db442478                  FILD dword ptr [ESP + 0x78]
00421095  68ca000000                PUSH 0xca
0042109a  dc2580794400              FSUB double ptr [DAT_00447980]  ; DAT_00447980
004210a0  dd5a48                    FSTP double ptr [EDX + 0x48]
004210a3  e8c860ffff                CALL FUN_00417170  ; FUN_00417170
004210a8  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004210af  8944247c                  MOV dword ptr [ESP + 0x7c],EAX
004210b3  db44247c                  FILD dword ptr [ESP + 0x7c]
004210b7  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
004210be  83c420                    ADD ESP,0x20
004210c1  dc2548904400              FSUB double ptr [DAT_00449048]  ; DAT_00449048
004210c7  dd4028                    FLD double ptr [EAX + 0x28]
004210ca  8b442458                  MOV EAX,dword ptr [ESP + 0x58]
004210ce  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
004210d4  dec1                      FADDP
004210d6  dd5940                    FSTP double ptr [ECX + 0x40]
004210d9  83f802                    CMP EAX,0x2
004210dc  7d10                      JGE LAB_004210ee
004210de  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
004210e5  c7427078000000            MOV dword ptr [EDX + 0x70],0x78
004210ec  eb3d                      JMP LAB_0042112b
LAB_004210ee:
004210ee  83f805                    CMP EAX,0x5
004210f1  7d10                      JGE LAB_00421103
004210f3  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004210fa  c7417082000000            MOV dword ptr [ECX + 0x70],0x82
00421101  eb28                      JMP LAB_0042112b
LAB_00421103:
00421103  83f809                    CMP EAX,0x9
00421106  7d10                      JGE LAB_00421118
00421108  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0042110f  c742707d000000            MOV dword ptr [EDX + 0x70],0x7d
00421116  eb13                      JMP LAB_0042112b
LAB_00421118:
00421118  83f80f                    CMP EAX,0xf
0042111b  7d0e                      JGE LAB_0042112b
0042111d  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00421124  c7417087000000            MOV dword ptr [ECX + 0x70],0x87
LAB_0042112b:
0042112b  83c001                    ADD EAX,0x1
0042112e  83f80f                    CMP EAX,0xf
00421131  89442458                  MOV dword ptr [ESP + 0x58],EAX
00421135  0f8c11feffff              JL LAB_00420f4c
LAB_0042113b:
0042113b  8974245c                  MOV dword ptr [ESP + 0x5c],ESI
LAB_0042113f:
0042113f  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
00421146  8b5078                    MOV EDX,dword ptr [EAX + 0x78]
00421149  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042114f  69d278010000              IMUL EDX,EDX,0x178
00421155  8b940aac070000            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x7ac]
0042115c  83fa12                    CMP EDX,0x12
0042115f  7409                      JZ LAB_0042116a
00421161  83fa13                    CMP EDX,0x13
00421164  0f852d020000              JNZ LAB_00421397
LAB_0042116a:
0042116a  8b4070                    MOV EAX,dword ptr [EAX + 0x70]
0042116d  69c078010000              IMUL EAX,EAX,0x178
00421173  8b8c08ac070000            MOV ECX,dword ptr [EAX + ECX*0x1 + 0x7ac]
0042117a  33f6                      XOR ESI,ESI
0042117c  83f912                    CMP ECX,0x12
0042117f  8974244c                  MOV dword ptr [ESP + 0x4c],ESI
00421183  740c                      JZ LAB_00421191
00421185  83f913                    CMP ECX,0x13
00421188  7407                      JZ LAB_00421191
0042118a  be07000000                MOV ESI,0x7
0042118f  eb18                      JMP LAB_004211a9
LAB_00421191:
00421191  6a04                      PUSH 0x4
00421193  68cb000000                PUSH 0xcb
00421198  e8d35fffff                CALL FUN_00417170  ; FUN_00417170
0042119d  83c408                    ADD ESP,0x8
004211a0  85c0                      TEST EAX,EAX
004211a2  7509                      JNZ LAB_004211ad
004211a4  be01000000                MOV ESI,0x1
LAB_004211a9:
004211a9  8974244c                  MOV dword ptr [ESP + 0x4c],ESI
LAB_004211ad:
004211ad  85f6                      TEST ESI,ESI
004211af  c744245400000000          MOV dword ptr [ESP + 0x54],0x0
004211b7  0f8eda010000              JLE LAB_00421397
004211bd  8b742444                  MOV ESI,dword ptr [ESP + 0x44]
LAB_004211c1:
004211c1  b832000000                MOV EAX,0x32
LAB_004211c6:
004211c6  807c180400                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x0
004211cb  740c                      JZ LAB_004211d9
004211cd  83c001                    ADD EAX,0x1
004211d0  3d90010000                CMP EAX,0x190
004211d5  7cef                      JL LAB_004211c6
004211d7  eb02                      JMP LAB_004211db
LAB_004211d9:
004211d9  8bf0                      MOV ESI,EAX
LAB_004211db:
004211db  3d90010000                CMP EAX,0x190
004211e0  0f84ad010000              JZ LAB_00421393
004211e6  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
004211ec  33c0                      XOR EAX,EAX
004211ee  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
004211f4  7e32                      JLE LAB_00421228
004211f6  894c2434                  MOV dword ptr [ESP + 0x34],ECX
LAB_004211fa:
004211fa  8b542434                  MOV EDX,dword ptr [ESP + 0x34]
004211fe  8b12                      MOV EDX,dword ptr [EDX]
00421200  81baf4060000e7030000      CMP dword ptr [EDX + 0x6f4],0x3e7
0042120a  7418                      JZ LAB_00421224
0042120c  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
00421212  8344243404                ADD dword ptr [ESP + 0x34],0x4
00421217  83c001                    ADD EAX,0x1
0042121a  3b828023d804              CMP EAX,dword ptr [EDX + 0x4d82380]
00421220  7cd8                      JL LAB_004211fa
00421222  eb04                      JMP LAB_00421228
LAB_00421224:
00421224  89442450                  MOV dword ptr [ESP + 0x50],EAX
LAB_00421228:
00421228  8b442450                  MOV EAX,dword ptr [ESP + 0x50]
0042122c  8b0c81                    MOV ECX,dword ptr [ECX + EAX*0x4]
0042122f  894c2448                  MOV dword ptr [ESP + 0x48],ECX
00421233  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042123a  894c2444                  MOV dword ptr [ESP + 0x44],ECX
0042123e  e88d4ffeff                CALL FUN_004061d0  ; FUN_004061d0
00421243  dd0538794400              FLD double ptr [DAT_00447938]  ; DAT_00447938
00421249  8b442444                  MOV EAX,dword ptr [ESP + 0x44]
0042124d  8b4c2448                  MOV ECX,dword ptr [ESP + 0x48]
00421251  898868030000              MOV dword ptr [EAX + 0x368],ECX
00421257  8b9190000000              MOV EDX,dword ptr [ECX + 0x90]
0042125d  dd5858                    FSTP double ptr [EAX + 0x58]
00421260  dd0530794400              FLD double ptr [DAT_00447930]  ; DAT_00447930
00421266  89901c030000              MOV dword ptr [EAX + 0x31c],EDX
0042126c  dd5860                    FSTP double ptr [EAX + 0x60]
0042126f  6a1d                      PUSH 0x1d
00421271  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
00421277  68cc000000                PUSH 0xcc
0042127c  dd5868                    FSTP double ptr [EAX + 0x68]
0042127f  c6441e0401                MOV byte ptr [ESI + EBX*0x1 + 0x4],0x1
00421284  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0042128b  8b5010                    MOV EDX,dword ptr [EAX + 0x10]
0042128e  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00421295  895110                    MOV dword ptr [ECX + 0x10],EDX
00421298  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0042129f  8b5014                    MOV EDX,dword ptr [EAX + 0x14]
004212a2  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004212a9  895114                    MOV dword ptr [ECX + 0x14],EDX
004212ac  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
004212b3  8b5018                    MOV EDX,dword ptr [EAX + 0x18]
004212b6  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004212bd  895118                    MOV dword ptr [ECX + 0x18],EDX
004212c0  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
004212c7  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
004212ce  dd4068                    FLD double ptr [EAX + 0x68]
004212d1  dd5968                    FSTP double ptr [ECX + 0x68]
004212d4  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004212db  dd4260                    FLD double ptr [EDX + 0x60]
004212de  e88d5effff                CALL FUN_00417170  ; FUN_00417170
004212e3  89442450                  MOV dword ptr [ESP + 0x50],EAX
004212e7  db442450                  FILD dword ptr [ESP + 0x50]
004212eb  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
004212f2  6a3b                      PUSH 0x3b
004212f4  68cd000000                PUSH 0xcd
004212f9  dee9                      FSUBP
004212fb  dd5860                    FSTP double ptr [EAX + 0x60]
004212fe  e86d5effff                CALL FUN_00417170  ; FUN_00417170
00421303  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
0042130a  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00421311  83e81d                    SUB EAX,0x1d
00421314  89442458                  MOV dword ptr [ESP + 0x58],EAX
00421318  db442458                  FILD dword ptr [ESP + 0x58]
0042131c  6a0b                      PUSH 0xb
0042131e  68ce000000                PUSH 0xce
00421323  dc4158                    FADD double ptr [ECX + 0x58]
00421326  dd5a58                    FSTP double ptr [EDX + 0x58]
00421329  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00421330  dd0510894400              FLD double ptr [DAT_00448910]  ; DAT_00448910
00421336  dd5848                    FSTP double ptr [EAX + 0x48]
00421339  e8325effff                CALL FUN_00417170  ; FUN_00417170
0042133e  8b8cbb94010000            MOV ECX,dword ptr [EBX + EDI*0x4 + 0x194]
00421345  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
0042134c  89442460                  MOV dword ptr [ESP + 0x60],EAX
00421350  db442460                  FILD dword ptr [ESP + 0x60]
00421354  6a01                      PUSH 0x1
00421356  68cf000000                PUSH 0xcf
0042135b  dc2548904400              FSUB double ptr [DAT_00449048]  ; DAT_00449048
00421361  dc4140                    FADD double ptr [ECX + 0x40]
00421364  dd5a40                    FSTP double ptr [EDX + 0x40]
00421367  e8045effff                CALL FUN_00417170  ; FUN_00417170
0042136c  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
00421373  058c000000                ADD EAX,0x8c
00421378  894170                    MOV dword ptr [ECX + 0x70],EAX
0042137b  8b442474                  MOV EAX,dword ptr [ESP + 0x74]
0042137f  83c001                    ADD EAX,0x1
00421382  83c420                    ADD ESP,0x20
00421385  3b44244c                  CMP EAX,dword ptr [ESP + 0x4c]
00421389  89442454                  MOV dword ptr [ESP + 0x54],EAX
0042138d  0f8c2efeffff              JL LAB_004211c1
LAB_00421393:
00421393  89742444                  MOV dword ptr [ESP + 0x44],ESI
LAB_00421397:
00421397  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
0042139e  8b5070                    MOV EDX,dword ptr [EAX + 0x70]
004213a1  895078                    MOV dword ptr [EAX + 0x78],EDX
004213a4  e91d010000                JMP LAB_004214c6
LAB_004213a9:
004213a9  895170                    MOV dword ptr [ECX + 0x70],EDX
004213ac  c6443b0400                MOV byte ptr [EBX + EDI*0x1 + 0x4],0x0
004213b1  e910010000                JMP LAB_004214c6
LAB_004213b6:
004213b6  8d4305                    LEA EAX,[EBX + 0x5]
004213b9  89442438                  MOV dword ptr [ESP + 0x38],EAX
004213bd  8d8b98010000              LEA ECX,[EBX + 0x198]
004213c3  c744243450000000          MOV dword ptr [ESP + 0x34],0x50
004213cb  eb03                      JMP LAB_004213d0
LAB_004213d0:
004213d0  8078ff01                  CMP byte ptr [EAX + -0x1],0x1
004213d4  751d                      JNZ LAB_004213f3
004213d6  8b41fc                    MOV EAX,dword ptr [ECX + -0x4]
004213d9  39b8f4020000              CMP dword ptr [EAX + 0x2f4],EDI
004213df  7512                      JNZ LAB_004213f3
004213e1  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004213e8  be4c040000                MOV ESI,0x44c
004213ed  2b7270                    SUB ESI,dword ptr [EDX + 0x70]
004213f0  897008                    MOV dword ptr [EAX + 0x8],ESI
LAB_004213f3:
004213f3  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
004213f7  803801                    CMP byte ptr [EAX],0x1
004213fa  751c                      JNZ LAB_00421418
004213fc  8b01                      MOV EAX,dword ptr [ECX]
004213fe  39b8f4020000              CMP dword ptr [EAX + 0x2f4],EDI
00421404  7512                      JNZ LAB_00421418
00421406  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0042140d  be4c040000                MOV ESI,0x44c
00421412  2b7270                    SUB ESI,dword ptr [EDX + 0x70]
00421415  897008                    MOV dword ptr [EAX + 0x8],ESI
LAB_00421418:
00421418  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
0042141c  80780101                  CMP byte ptr [EAX + 0x1],0x1
00421420  751d                      JNZ LAB_0042143f
00421422  8b4104                    MOV EAX,dword ptr [ECX + 0x4]
00421425  39b8f4020000              CMP dword ptr [EAX + 0x2f4],EDI
0042142b  7512                      JNZ LAB_0042143f
0042142d  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00421434  be4c040000                MOV ESI,0x44c
00421439  2b7270                    SUB ESI,dword ptr [EDX + 0x70]
0042143c  897008                    MOV dword ptr [EAX + 0x8],ESI
LAB_0042143f:
0042143f  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
00421443  80780201                  CMP byte ptr [EAX + 0x2],0x1
00421447  751d                      JNZ LAB_00421466
00421449  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
0042144c  39b8f4020000              CMP dword ptr [EAX + 0x2f4],EDI
00421452  7512                      JNZ LAB_00421466
00421454  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
0042145b  be4c040000                MOV ESI,0x44c
00421460  2b7270                    SUB ESI,dword ptr [EDX + 0x70]
00421463  897008                    MOV dword ptr [EAX + 0x8],ESI
LAB_00421466:
00421466  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
0042146a  80780301                  CMP byte ptr [EAX + 0x3],0x1
0042146e  751d                      JNZ LAB_0042148d
00421470  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
00421473  39b8f4020000              CMP dword ptr [EAX + 0x2f4],EDI
00421479  7512                      JNZ LAB_0042148d
0042147b  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
00421482  be4c040000                MOV ESI,0x44c
00421487  2b7270                    SUB ESI,dword ptr [EDX + 0x70]
0042148a  897008                    MOV dword ptr [EAX + 0x8],ESI
LAB_0042148d:
0042148d  8b442438                  MOV EAX,dword ptr [ESP + 0x38]
00421491  83c005                    ADD EAX,0x5
00421494  83c114                    ADD ECX,0x14
00421497  836c243401                SUB dword ptr [ESP + 0x34],0x1
0042149c  89442438                  MOV dword ptr [ESP + 0x38],EAX
004214a0  0f852affffff              JNZ LAB_004213d0
004214a6  8b84bb94010000            MOV EAX,dword ptr [EBX + EDI*0x4 + 0x194]
004214ad  b94c040000                MOV ECX,0x44c
004214b2  2b4870                    SUB ECX,dword ptr [EAX + 0x70]
004214b5  894808                    MOV dword ptr [EAX + 0x8],ECX
004214b8  8b94bb94010000            MOV EDX,dword ptr [EBX + EDI*0x4 + 0x194]
004214bf  c7427000000000            MOV dword ptr [EDX + 0x70],0x0
LAB_004214c6:
004214c6  83c701                    ADD EDI,0x1
004214c9  81ff90010000              CMP EDI,0x190
004214cf  0f8c7be0ffff              JL LAB_0041f550
004214d5  33ff                      XOR EDI,EDI
004214d7  833db80b450001            CMP dword ptr [DAT_00450bb8],0x1  ; DAT_00450bb8
004214de  0f85b7020000              JNZ LAB_0042179b
004214e4  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
004214ea  33f6                      XOR ESI,ESI
004214ec  39b08023d804              CMP dword ptr [EAX + 0x4d82380],ESI
004214f2  897c2444                  MOV dword ptr [ESP + 0x44],EDI
004214f6  7e5a                      JLE LAB_00421552
004214f8  eb06                      JMP LAB_00421500
LAB_00421500:
00421500  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00421506  8b14b1                    MOV EDX,dword ptr [ECX + ESI*0x4]
00421509  8b82f4060000              MOV EAX,dword ptr [EDX + 0x6f4]
0042150f  83f864                    CMP EAX,0x64
00421512  7c29                      JL LAB_0042153d
00421514  3dc8000000                CMP EAX,0xc8
00421519  7d22                      JGE LAB_0042153d
0042151b  83f87a                    CMP EAX,0x7a
0042151e  7513                      JNZ LAB_00421533
00421520  6a02                      PUSH 0x2
00421522  68d0000000                PUSH 0xd0
00421527  e8445cffff                CALL FUN_00417170  ; FUN_00417170
0042152c  83c408                    ADD ESP,0x8
0042152f  85c0                      TEST EAX,EAX
00421531  740a                      JZ LAB_0042153d
LAB_00421533:
00421533  89b4bc14010000            MOV dword ptr [ESP + EDI*0x4 + 0x114],ESI
0042153a  83c701                    ADD EDI,0x1
LAB_0042153d:
0042153d  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
00421543  83c601                    ADD ESI,0x1
00421546  3bb08023d804              CMP ESI,dword ptr [EAX + 0x4d82380]
0042154c  7cb2                      JL LAB_00421500
0042154e  897c2444                  MOV dword ptr [ESP + 0x44],EDI
LAB_00421552:
00421552  85ff                      TEST EDI,EDI
00421554  c744244c00000000          MOV dword ptr [ESP + 0x4c],0x0
0042155c  0f8e37020000              JLE LAB_00421799
LAB_00421562:
00421562  b832000000                MOV EAX,0x32
LAB_00421567:
00421567  807c180400                CMP byte ptr [EAX + EBX*0x1 + 0x4],0x0
0042156c  740c                      JZ LAB_0042157a
0042156e  83c001                    ADD EAX,0x1
00421571  3d90010000                CMP EAX,0x190
00421576  7cef                      JL LAB_00421567
00421578  eb04                      JMP LAB_0042157e
LAB_0042157a:
0042157a  89442434                  MOV dword ptr [ESP + 0x34],EAX
LAB_0042157e:
0042157e  8b3524d04400              MOV ESI,dword ptr [DAT_0044d024]  ; DAT_0044d024
00421584  6a1e                      PUSH 0x1e
00421586  69f690090000              IMUL ESI,ESI,0x990
0042158c  68d1000000                PUSH 0xd1
00421591  e8da5bffff                CALL FUN_00417170  ; FUN_00417170
00421596  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042159c  8b8c31b05dd404            MOV ECX,dword ptr [ECX + ESI*0x1 + 0x4d45db0]
004215a3  8bf8                      MOV EDI,EAX
004215a5  83e93c                    SUB ECX,0x3c
004215a8  b889888888                MOV EAX,0x88888889
004215ad  f7e9                      IMUL ECX
004215af  03d1                      ADD EDX,ECX
004215b1  c1fa04                    SAR EDX,0x4
004215b4  8bc2                      MOV EAX,EDX
004215b6  c1e81f                    SHR EAX,0x1f
004215b9  03c2                      ADD EAX,EDX
004215bb  6a1e                      PUSH 0x1e
004215bd  0faff8                    IMUL EDI,EAX
004215c0  68d2000000                PUSH 0xd2
004215c5  e8a65bffff                CALL FUN_00417170  ; FUN_00417170
004215ca  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
004215d0  8d4c381e                  LEA ECX,[EAX + EDI*0x1 + 0x1e]
004215d4  03d6                      ADD EDX,ESI
004215d6  6a1e                      PUSH 0x1e
004215d8  68d3000000                PUSH 0xd3
004215dd  898c2484000000            MOV dword ptr [ESP + 0x84],ECX
004215e4  89542468                  MOV dword ptr [ESP + 0x68],EDX
004215e8  e8835bffff                CALL FUN_00417170  ; FUN_00417170
004215ed  8bf8                      MOV EDI,EAX
004215ef  8b442468                  MOV EAX,dword ptr [ESP + 0x68]
004215f3  8b88b85dd404              MOV ECX,dword ptr [EAX + 0x4d45db8]
004215f9  2b88b45dd404              SUB ECX,dword ptr [EAX + 0x4d45db4]
004215ff  b889888888                MOV EAX,0x88888889
00421604  83e93c                    SUB ECX,0x3c
00421607  f7e9                      IMUL ECX
00421609  03d1                      ADD EDX,ECX
0042160b  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
00421611  c1fa04                    SAR EDX,0x4
00421614  8bc2                      MOV EAX,EDX
00421616  c1e81f                    SHR EAX,0x1f
00421619  03c2                      ADD EAX,EDX
0042161b  6a1e                      PUSH 0x1e
0042161d  0faff8                    IMUL EDI,EAX
00421620  68d4000000                PUSH 0xd4
00421625  894c2470                  MOV dword ptr [ESP + 0x70],ECX
00421629  e8425bffff                CALL FUN_00417170  ; FUN_00417170
0042162e  8bd0                      MOV EDX,EAX
00421630  8b442470                  MOV EAX,dword ptr [ESP + 0x70]
00421634  039406b45dd404            ADD EDX,dword ptr [ESI + EAX*0x1 + 0x4d45db4]
0042163b  83c420                    ADD ESP,0x20
0042163e  8d4c3a1e                  LEA ECX,[EDX + EDI*0x1 + 0x1e]
00421642  8b54244c                  MOV EDX,dword ptr [ESP + 0x4c]
00421646  894c2450                  MOV dword ptr [ESP + 0x50],ECX
0042164a  8b8c9414010000            MOV ECX,dword ptr [ESP + EDX*0x4 + 0x114]
00421651  8b542434                  MOV EDX,dword ptr [ESP + 0x34]
00421655  8bb49394010000            MOV ESI,dword ptr [EBX + EDX*0x4 + 0x194]
0042165c  8b3c88                    MOV EDI,dword ptr [EAX + ECX*0x4]
0042165f  8bce                      MOV ECX,ESI
00421661  e86a4bfeff                CALL FUN_004061d0  ; FUN_004061d0
00421666  db44246c                  FILD dword ptr [ESP + 0x6c]
0042166a  8b4c2434                  MOV ECX,dword ptr [ESP + 0x34]
0042166e  89be68030000              MOV dword ptr [ESI + 0x368],EDI
00421674  8b8790000000              MOV EAX,dword ptr [EDI + 0x90]
0042167a  dd5e58                    FSTP double ptr [ESI + 0x58]
0042167d  89861c030000              MOV dword ptr [ESI + 0x31c],EAX
00421683  dd05a8924400              FLD double ptr [DAT_004492a8]  ; DAT_004492a8
00421689  8d4305                    LEA EAX,[EBX + 0x5]
0042168c  dd5e60                    FSTP double ptr [ESI + 0x60]
0042168f  ba50000000                MOV EDX,0x50
00421694  db442450                  FILD dword ptr [ESP + 0x50]
00421698  dd5e68                    FSTP double ptr [ESI + 0x68]
0042169b  8b742434                  MOV ESI,dword ptr [ESP + 0x34]
0042169f  c644190401                MOV byte ptr [ECX + EBX*0x1 + 0x4],0x1
004216a4  8bc8                      MOV ECX,EAX
004216a6  8d8398010000              LEA EAX,[EBX + 0x198]
004216ac  8d642400                  LEA ESP,[ESP]
LAB_004216b0:
004216b0  8079ff00                  CMP byte ptr [ECX + -0x1],0x0
004216b4  740b                      JZ LAB_004216c1
004216b6  8b78fc                    MOV EDI,dword ptr [EAX + -0x4]
004216b9  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_004216c1:
004216c1  803900                    CMP byte ptr [ECX],0x0
004216c4  740a                      JZ LAB_004216d0
004216c6  8b38                      MOV EDI,dword ptr [EAX]
004216c8  c6843ef000000000          MOV byte ptr [ESI + EDI*0x1 + 0xf0],0x0
LAB_004216d0:
004216d0  80790100                  CMP byte ptr [ECX + 0x1],0x0
004216d4  740b                      JZ LAB_004216e1
004216d6  8b7804                    MOV EDI,dword ptr [EAX + 0x4]
004216d9  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_004216e1:
004216e1  80790200                  CMP byte ptr [ECX + 0x2],0x0
004216e5  740b                      JZ LAB_004216f2
004216e7  8b7808                    MOV EDI,dword ptr [EAX + 0x8]
004216ea  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_004216f2:
004216f2  80790300                  CMP byte ptr [ECX + 0x3],0x0
004216f6  740b                      JZ LAB_00421703
004216f8  8b780c                    MOV EDI,dword ptr [EAX + 0xc]
004216fb  c68437f000000000          MOV byte ptr [EDI + ESI*0x1 + 0xf0],0x0
LAB_00421703:
00421703  83c014                    ADD EAX,0x14
00421706  83c105                    ADD ECX,0x5
00421709  83ea01                    SUB EDX,0x1
0042170c  75a2                      JNZ LAB_004216b0
0042170e  8b94b394010000            MOV EDX,dword ptr [EBX + ESI*0x4 + 0x194]
00421715  d9ee                      FLDZ
00421717  dd5240                    FST double ptr [EDX + 0x40]
0042171a  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00421721  dd5048                    FST double ptr [EAX + 0x48]
00421724  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042172b  dd5950                    FSTP double ptr [ECX + 0x50]
0042172e  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
00421735  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0042173b  83baf40600007a            CMP dword ptr [EDX + 0x6f4],0x7a
00421742  750a                      JNZ LAB_0042174e
00421744  c780fc020000c8000000      MOV dword ptr [EAX + 0x2fc],0xc8
LAB_0042174e:
0042174e  8bbcb394010000            MOV EDI,dword ptr [EBX + ESI*0x4 + 0x194]
00421755  dd4758                    FLD double ptr [EDI + 0x58]
00421758  e873390200                CALL FUN_004450d0  ; FUN_004450d0
0042175d  894710                    MOV dword ptr [EDI + 0x10],EAX
00421760  8bbcb394010000            MOV EDI,dword ptr [EBX + ESI*0x4 + 0x194]
00421767  dd4760                    FLD double ptr [EDI + 0x60]
0042176a  e861390200                CALL FUN_004450d0  ; FUN_004450d0
0042176f  894714                    MOV dword ptr [EDI + 0x14],EAX
00421772  8bb4b394010000            MOV ESI,dword ptr [EBX + ESI*0x4 + 0x194]
00421779  dd4668                    FLD double ptr [ESI + 0x68]
0042177c  e84f390200                CALL FUN_004450d0  ; FUN_004450d0
00421781  894618                    MOV dword ptr [ESI + 0x18],EAX
00421784  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
00421788  83c001                    ADD EAX,0x1
0042178b  3b442444                  CMP EAX,dword ptr [ESP + 0x44]
0042178f  8944244c                  MOV dword ptr [ESP + 0x4c],EAX
00421793  0f8cc9fdffff              JL LAB_00421562
LAB_00421799:
00421799  33ff                      XOR EDI,EDI
LAB_0042179b:
0042179b  897c243c                  MOV dword ptr [ESP + 0x3c],EDI
0042179f  8db394010000              LEA ESI,[EBX + 0x194]
004217a5  eb09                      JMP LAB_004217b0
LAB_004217b0:
004217b0  8b44243c                  MOV EAX,dword ptr [ESP + 0x3c]
004217b4  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
004217b9  0f843d020000              JZ LAB_004219fc
004217bf  833db80b450002            CMP dword ptr [DAT_00450bb8],0x2  ; DAT_00450bb8
004217c6  7560                      JNZ LAB_00421828
004217c8  8b0e                      MOV ECX,dword ptr [ESI]
004217ca  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
004217d0  8b82f8060000              MOV EAX,dword ptr [EDX + 0x6f8]
004217d6  83f801                    CMP EAX,0x1
004217d9  7443                      JZ LAB_0042181e
004217db  83f802                    CMP EAX,0x2
004217de  743e                      JZ LAB_0042181e
004217e0  83f804                    CMP EAX,0x4
004217e3  7439                      JZ LAB_0042181e
004217e5  83f806                    CMP EAX,0x6
004217e8  7434                      JZ LAB_0042181e
004217ea  33ff                      XOR EDI,EDI
004217ec  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
004217f3  7533                      JNZ LAB_00421828
004217f5  83b96403000005            CMP dword ptr [ECX + 0x364],0x5
004217fc  752a                      JNZ LAB_00421828
004217fe  3bc7                      CMP EAX,EDI
00421800  7526                      JNZ LAB_00421828
00421802  81baf40600002c010000      CMP dword ptr [EDX + 0x6f4],0x12c
0042180c  741a                      JZ LAB_00421828
0042180e  89b9fc020000              MOV dword ptr [ECX + 0x2fc],EDI
00421814  8b16                      MOV EDX,dword ptr [ESI]
00421816  89ba08030000              MOV dword ptr [EDX + 0x308],EDI
0042181c  eb0a                      JMP LAB_00421828
LAB_0042181e:
0042181e  c7811c030000ffffffff      MOV dword ptr [ECX + 0x31c],0xffffffff
LAB_00421828:
00421828  b801000000                MOV EAX,0x1
0042182d  3905c00b4500              CMP dword ptr [DAT_00450bc0],EAX  ; DAT_00450bc0
00421833  755b                      JNZ LAB_00421890
00421835  390560114500              CMP dword ptr [DAT_00451160],EAX  ; DAT_00451160
0042183b  7511                      JNZ LAB_0042184e
0042183d  837c243c08                CMP dword ptr [ESP + 0x3c],0x8
00421842  7d4c                      JGE LAB_00421890
00421844  8b0e                      MOV ECX,dword ptr [ESI]
00421846  398164030000              CMP dword ptr [ECX + 0x364],EAX
0042184c  7542                      JNZ LAB_00421890
LAB_0042184e:
0042184e  8b06                      MOV EAX,dword ptr [ESI]
00421850  b9f4010000                MOV ECX,0x1f4
00421855  398804030000              CMP dword ptr [EAX + 0x304],ECX
0042185b  7d06                      JGE LAB_00421863
0042185d  898804030000              MOV dword ptr [EAX + 0x304],ECX
LAB_00421863:
00421863  8b06                      MOV EAX,dword ptr [ESI]
00421865  8b9004030000              MOV EDX,dword ptr [EAX + 0x304]
0042186b  899000030000              MOV dword ptr [EAX + 0x300],EDX
00421871  8b06                      MOV EAX,dword ptr [ESI]
00421873  8b8800030000              MOV ECX,dword ptr [EAX + 0x300]
00421879  8988fc020000              MOV dword ptr [EAX + 0x2fc],ECX
0042187f  8b16                      MOV EDX,dword ptr [ESI]
00421881  c78208030000f4010000      MOV dword ptr [EDX + 0x308],0x1f4
0042188b  e87007feff                CALL FUN_00402000  ; FUN_00402000
LAB_00421890:
00421890  8b0e                      MOV ECX,dword ptr [ESI]
00421892  8b91e0000000              MOV EDX,dword ptr [ECX + 0xe0]
00421898  b8d34d6210                MOV EAX,0x10624dd3
0042189d  f7ea                      IMUL EDX
0042189f  c1fa06                    SAR EDX,0x6
004218a2  8bc2                      MOV EAX,EDX
004218a4  c1e81f                    SHR EAX,0x1f
004218a7  03c2                      ADD EAX,EDX
004218a9  83f801                    CMP EAX,0x1
004218ac  0f8588000000              JNZ LAB_0042193a
004218b2  39b9fc020000              CMP dword ptr [ECX + 0x2fc],EDI
004218b8  0f8e7c000000              JLE LAB_0042193a
004218be  8bc1                      MOV EAX,ECX
004218c0  8380e0000000ff            ADD dword ptr [EAX + 0xe0],-0x1
004218c7  8b0e                      MOV ECX,dword ptr [ESI]
004218c9  8b91e0000000              MOV EDX,dword ptr [ECX + 0xe0]
004218cf  81e207000080              AND EDX,0x80000007
004218d5  7905                      JNS LAB_004218dc
004218d7  4a                        DEC EDX
004218d8  83caf8                    OR EDX,0xfffffff8
004218db  42                        INC EDX
LAB_004218dc:
004218dc  7540                      JNZ LAB_0042191e
004218de  8bc1                      MOV EAX,ECX
004218e0  8b88fc020000              MOV ECX,dword ptr [EAX + 0x2fc]
004218e6  3b8800030000              CMP ECX,dword ptr [EAX + 0x300]
004218ec  7d28                      JGE LAB_00421916
004218ee  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
004218f4  83ea08                    SUB EDX,0x8
004218f7  3990fc020000              CMP dword ptr [EAX + 0x2fc],EDX
004218fd  7d09                      JGE LAB_00421908
004218ff  8380fc02000008            ADD dword ptr [EAX + 0x2fc],0x8
00421906  eb16                      JMP LAB_0042191e
LAB_00421908:
00421908  8b8800030000              MOV ECX,dword ptr [EAX + 0x300]
0042190e  8988fc020000              MOV dword ptr [EAX + 0x2fc],ECX
00421914  eb08                      JMP LAB_0042191e
LAB_00421916:
00421916  8bd0                      MOV EDX,EAX
00421918  89bae0000000              MOV dword ptr [EDX + 0xe0],EDI
LAB_0042191e:
0042191e  8b0e                      MOV ECX,dword ptr [ESI]
00421920  8b81e0000000              MOV EAX,dword ptr [ECX + 0xe0]
00421926  99                        CDQ
00421927  bfe8030000                MOV EDI,0x3e8
0042192c  f7ff                      IDIV EDI
0042192e  33ff                      XOR EDI,EDI
00421930  85d2                      TEST EDX,EDX
00421932  7506                      JNZ LAB_0042193a
00421934  89b9e0000000              MOV dword ptr [ECX + 0xe0],EDI
LAB_0042193a:
0042193a  8b06                      MOV EAX,dword ptr [ESI]
0042193c  39b8e4000000              CMP dword ptr [EAX + 0xe4],EDI
00421942  7e5f                      JLE LAB_004219a3
00421944  39b8fc020000              CMP dword ptr [EAX + 0x2fc],EDI
0042194a  7e57                      JLE LAB_004219a3
0042194c  8380e4000000ff            ADD dword ptr [EAX + 0xe4],-0x1
00421953  8b06                      MOV EAX,dword ptr [ESI]
00421955  8b88e4000000              MOV ECX,dword ptr [EAX + 0xe4]
0042195b  81e107000080              AND ECX,0x80000007
00421961  7905                      JNS LAB_00421968
00421963  49                        DEC ECX
00421964  83c9f8                    OR ECX,0xfffffff8
00421967  41                        INC ECX
LAB_00421968:
00421968  7539                      JNZ LAB_004219a3
0042196a  8b90fc020000              MOV EDX,dword ptr [EAX + 0x2fc]
00421970  3b9000030000              CMP EDX,dword ptr [EAX + 0x300]
00421976  7d2b                      JGE LAB_004219a3
00421978  8380fc02000008            ADD dword ptr [EAX + 0x2fc],0x8
0042197f  8b06                      MOV EAX,dword ptr [ESI]
00421981  8b88fc020000              MOV ECX,dword ptr [EAX + 0x2fc]
00421987  3b8800030000              CMP ECX,dword ptr [EAX + 0x300]
0042198d  7e14                      JLE LAB_004219a3
0042198f  8b9000030000              MOV EDX,dword ptr [EAX + 0x300]
00421995  8990fc020000              MOV dword ptr [EAX + 0x2fc],EDX
0042199b  8b06                      MOV EAX,dword ptr [ESI]
0042199d  89b8e4000000              MOV dword ptr [EAX + 0xe4],EDI
LAB_004219a3:
004219a3  8b06                      MOV EAX,dword ptr [ESI]
004219a5  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
004219a8  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
004219ae  69c978010000              IMUL ECX,ECX,0x178
004219b4  81bc11ac070000a4060000    CMP dword ptr [ECX + EDX*0x1 + 0x7ac],0x6a4
004219bf  750a                      JNZ LAB_004219cb
004219c1  c780e00000004c040000      MOV dword ptr [EAX + 0xe0],0x44c
LAB_004219cb:
004219cb  8b4c243c                  MOV ECX,dword ptr [ESP + 0x3c]
004219cf  807c0b0400                CMP byte ptr [EBX + ECX*0x1 + 0x4],0x0
004219d4  7426                      JZ LAB_004219fc
004219d6  8b06                      MOV EAX,dword ptr [ESI]
004219d8  b9e8030000                MOV ECX,0x3e8
004219dd  8988e8020000              MOV dword ptr [EAX + 0x2e8],ECX
004219e3  8988ec020000              MOV dword ptr [EAX + 0x2ec],ECX
004219e9  8988f0020000              MOV dword ptr [EAX + 0x2f0],ECX
004219ef  89b8e4020000              MOV dword ptr [EAX + 0x2e4],EDI
004219f5  c680eb00000000            MOV byte ptr [EAX + 0xeb],0x0
LAB_004219fc:
004219fc  8b44243c                  MOV EAX,dword ptr [ESP + 0x3c]
00421a00  83c001                    ADD EAX,0x1
00421a03  83c604                    ADD ESI,0x4
00421a06  3d90010000                CMP EAX,0x190
00421a0b  8944243c                  MOV dword ptr [ESP + 0x3c],EAX
00421a0f  0f8c9bfdffff              JL LAB_004217b0
00421a15  8b542468                  MOV EDX,dword ptr [ESP + 0x68]
00421a19  52                        PUSH EDX
00421a1a  8bcb                      MOV ECX,EBX
00421a1c  893dc00b4500              MOV dword ptr [DAT_00450bc0],EDI  ; DAT_00450bc0
00421a22  893db80b4500              MOV dword ptr [DAT_00450bb8],EDI  ; DAT_00450bb8
00421a28  e83394ffff                CALL FUN_0041ae60  ; FUN_0041ae60
00421a2d  393dec0b4500              CMP dword ptr [DAT_00450bec],EDI  ; DAT_00450bec
00421a33  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00421a39  0f84f1000000              JZ LAB_00421b30
00421a3f  8b8394010000              MOV EAX,dword ptr [EBX + 0x194]
00421a45  8b4814                    MOV ECX,dword ptr [EAX + 0x14]
00421a48  dd4060                    FLD double ptr [EAX + 0x60]
00421a4b  51                        PUSH ECX
00421a4c  83ec10                    SUB ESP,0x10
00421a4f  dd5c2408                  FSTP double ptr [ESP + 0x8]
00421a53  8d9424a0040000            LEA EDX,[ESP + 0x4a0]
00421a5a  dd4048                    FLD double ptr [EAX + 0x48]
00421a5d  dd1c24                    FSTP double ptr [ESP]
00421a60  6864924400                PUSH s_%2.3f_%2.4f_%d_00449264  ; s_%2.3f_%2.4f_%d_00449264, str="%2.3f %2.4f %d"
00421a65  52                        PUSH EDX
00421a66  ffd6                      CALL ESI
00421a68  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00421a6e  57                        PUSH EDI
00421a6f  57                        PUSH EDI
00421a70  68ffffff00                PUSH 0xffffff
00421a75  57                        PUSH EDI
00421a76  8d8424b8040000            LEA EAX,[ESP + 0x4b8]
00421a7d  50                        PUSH EAX
00421a7e  51                        PUSH ECX
00421a7f  e80cf8fdff                CALL FUN_00401290  ; FUN_00401290
00421a84  0fbe1547d04400            MOVSX EDX,byte ptr [DAT_0044d047]  ; DAT_0044d047
00421a8b  0fbe0546d04400            MOVSX EAX,byte ptr [DAT_0044d046]  ; DAT_0044d046
00421a92  0fbe0d45d04400            MOVSX ECX,byte ptr [DAT_0044d045]  ; DAT_0044d045
00421a99  52                        PUSH EDX
00421a9a  0fbe1544d04400            MOVSX EDX,byte ptr [DAT_0044d044]  ; DAT_0044d044
00421aa1  50                        PUSH EAX
00421aa2  0fbe0543d04400            MOVSX EAX,byte ptr [DAT_0044d043]  ; DAT_0044d043
00421aa9  51                        PUSH ECX
00421aaa  0fbe0d42d04400            MOVSX ECX,byte ptr [DAT_0044d042]  ; DAT_0044d042
00421ab1  52                        PUSH EDX
00421ab2  0fbe1541d04400            MOVSX EDX,byte ptr [DAT_0044d041]  ; DAT_0044d041
00421ab9  50                        PUSH EAX
00421aba  0fbe0540d04400            MOVSX EAX,byte ptr [DAT_0044d040]  ; DAT_0044d040
00421ac1  51                        PUSH ECX
00421ac2  52                        PUSH EDX
00421ac3  50                        PUSH EAX
00421ac4  8d8c24e0040000            LEA ECX,[ESP + 0x4e0]
00421acb  684c924400                PUSH s_%d_%d_%d_%d_%d_%d_%d_%d_0044924c  ; s_%d_%d_%d_%d_%d_%d_%d_%d_0044924c, str="%d %d %d %d %d %d %d %d"
00421ad0  51                        PUSH ECX
00421ad1  ffd6                      CALL ESI
00421ad3  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00421ad8  83c45c                    ADD ESP,0x5c
00421adb  6a1e                      PUSH 0x1e
00421add  57                        PUSH EDI
00421ade  68ffffff00                PUSH 0xffffff
00421ae3  57                        PUSH EDI
00421ae4  8d94249c040000            LEA EDX,[ESP + 0x49c]
00421aeb  52                        PUSH EDX
00421aec  50                        PUSH EAX
00421aed  e89ef7fdff                CALL FUN_00401290  ; FUN_00401290
00421af2  8b0dfc0b4500              MOV ECX,dword ptr [DAT_00450bfc]  ; DAT_00450bfc
00421af8  0fbe15e8534500            MOVSX EDX,byte ptr [DAT_004553e8]  ; DAT_004553e8
00421aff  51                        PUSH ECX
00421b00  52                        PUSH EDX
00421b01  8d8424ac040000            LEA EAX,[ESP + 0x4ac]
00421b08  6844924400                PUSH s_%c_%d_00449244  ; s_%c_%d_00449244, str="%c %d"
00421b0d  50                        PUSH EAX
00421b0e  ffd6                      CALL ESI
00421b10  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00421b16  6a3c                      PUSH 0x3c
00421b18  57                        PUSH EDI
00421b19  68ffffff00                PUSH 0xffffff
00421b1e  57                        PUSH EDI
00421b1f  8d8c24c4040000            LEA ECX,[ESP + 0x4c4]
00421b26  51                        PUSH ECX
00421b27  52                        PUSH EDX
00421b28  e863f7fdff                CALL FUN_00401290  ; FUN_00401290
00421b2d  83c440                    ADD ESP,0x40
LAB_00421b30:
00421b30  833d2c0c450001            CMP dword ptr [DAT_00450c2c],0x1  ; DAT_00450c2c
00421b37  0f85cd000000              JNZ LAB_00421c0a
00421b3d  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00421b42  6a6e                      PUSH 0x6e
00421b44  6862020000                PUSH 0x262
00421b49  687d7d7d00                PUSH 0x7d7d7d
00421b4e  6a00                      PUSH 0x0
00421b50  6824924400                PUSH s_Press_F4_or_'Attack'_to_exit_00449224  ; s_Press_F4_or_'Attack'_to_exit_00449224, str="Press F4 or 'Attack' to exit"
00421b55  50                        PUSH EAX
00421b56  e835f7fdff                CALL FUN_00401290  ; FUN_00401290
00421b5b  b907000000                MOV ECX,0x7
00421b60  be04924400                MOV ESI,DAT_00449204  ; DAT_00449204, str="huvs:01zwx0OiuvoeGkjhugu.dqp"
00421b65  8dbc2484040000            LEA EDI,[ESP + 0x484]
00421b6c  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_00449204, str="huvs:01zwx0OiuvoeGkjhugu.dqp", s_:01zwx0OiuvoeGkjhugu.dqp_00449208, str=":01zwx0OiuvoeGkjhugu.dqp"
00421b6e  8d842484040000            LEA EAX,[ESP + 0x484]
00421b75  83c418                    ADD ESP,0x18
00421b78  a4                        MOVSB ES:EDI,ESI  ; s_:01zwx0OiuvoeGkjhugu.dqp_00449208, str=":01zwx0OiuvoeGkjhugu.dqp"
00421b79  33f6                      XOR ESI,ESI
00421b7b  8d5001                    LEA EDX,[EAX + 0x1]
00421b7e  8bff                      MOV EDI,EDI
LAB_00421b80:
00421b80  8a08                      MOV CL,byte ptr [EAX]
00421b82  83c001                    ADD EAX,0x1
00421b85  84c9                      TEST CL,CL
00421b87  75f7                      JNZ LAB_00421b80
00421b89  2bc2                      SUB EAX,EDX
00421b8b  7435                      JZ LAB_00421bc2
00421b8d  8d4900                    LEA ECX,[ECX]
LAB_00421b90:
00421b90  8bce                      MOV ECX,ESI
00421b92  81e103000080              AND ECX,0x80000003
00421b98  7905                      JNS LAB_00421b9f
00421b9a  49                        DEC ECX
00421b9b  83c9fc                    OR ECX,0xfffffffc
00421b9e  41                        INC ECX
LAB_00421b9f:
00421b9f  288c346c040000            SUB byte ptr [ESP + ESI*0x1 + 0x46c],CL
00421ba6  8d84246c040000            LEA EAX,[ESP + 0x46c]
00421bad  83c601                    ADD ESI,0x1
00421bb0  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00421bb3:
00421bb3  8a08                      MOV CL,byte ptr [EAX]
00421bb5  83c001                    ADD EAX,0x1
00421bb8  84c9                      TEST CL,CL
00421bba  75f7                      JNZ LAB_00421bb3
00421bbc  2bc2                      SUB EAX,EDX
00421bbe  3bf0                      CMP ESI,EAX
00421bc0  72ce                      JC LAB_00421b90
LAB_00421bc2:
00421bc2  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00421bc7  6a6e                      PUSH 0x6e
00421bc9  6a05                      PUSH 0x5
00421bcb  68c8c8c800                PUSH 0xc8c8c8
00421bd0  6a00                      PUSH 0x0
00421bd2  8d94247c040000            LEA EDX,[ESP + 0x47c]
00421bd9  52                        PUSH EDX
00421bda  50                        PUSH EAX
00421bdb  e8b0f6fdff                CALL FUN_00401290  ; FUN_00401290
00421be0  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00421be6  83c418                    ADD ESP,0x18
00421be9  51                        PUSH ECX
00421bea  8b0df8f84400              MOV ECX,dword ptr [DAT_0044f8f8]  ; DAT_0044f8f8
00421bf0  6a00                      PUSH 0x0
00421bf2  6a01                      PUSH 0x1
00421bf4  6aff                      PUSH -0x1
00421bf6  6820010000                PUSH 0x120
00421bfb  6868010000                PUSH 0x168
00421c00  e80bd40100                CALL FUN_0043f010  ; FUN_0043f010
00421c05  e9d2000000                JMP LAB_00421cdc
LAB_00421c0a:
00421c0a  a1280c4500                MOV EAX,[DAT_00450c28]  ; DAT_00450c28
00421c0f  83f801                    CMP EAX,0x1
00421c12  0f8590000000              JNZ LAB_00421ca8
00421c18  8b15240c4500              MOV EDX,dword ptr [DAT_00450c24]  ; DAT_00450c24
00421c1e  a1200c4500                MOV EAX,[DAT_00450c20]  ; DAT_00450c20
00421c23  8b0d1c0c4500              MOV ECX,dword ptr [DAT_00450c1c]  ; DAT_00450c1c
00421c29  52                        PUSH EDX
00421c2a  8b15180c4500              MOV EDX,dword ptr [DAT_00450c18]  ; DAT_00450c18
00421c30  50                        PUSH EAX
00421c31  51                        PUSH ECX
00421c32  52                        PUSH EDX
00421c33  8d84249c040000            LEA EAX,[ESP + 0x49c]
00421c3a  68a8914400                PUSH s_Function_Keys_Used:_F6:_%d_time(_004491a8  ; s_Function_Keys_Used:_F6:_%d_time(_004491a8, str="Function Keys Used:    F6: %d time(s)    F7: %d time(s)    F8: %d time(s)    F9: %d time(s)"
00421c3f  50                        PUSH EAX
00421c40  ffd6                      CALL ESI
00421c42  83c418                    ADD ESP,0x18
00421c45  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
00421c4c  7538                      JNZ LAB_00421c86
00421c4e  57                        PUSH EDI
00421c4f  6a15                      PUSH 0x15
00421c51  681a030000                PUSH 0x31a
00421c56  6880000000                PUSH 0x80
00421c5b  57                        PUSH EDI
00421c5c  e8ff34ffff                CALL FUN_00415160  ; FUN_00415160
00421c61  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00421c67  6881000000                PUSH 0x81
00421c6c  57                        PUSH EDI
00421c6d  68ffffff00                PUSH 0xffffff
00421c72  57                        PUSH EDI
00421c73  8d8c24b0040000            LEA ECX,[ESP + 0x4b0]
00421c7a  51                        PUSH ECX
00421c7b  52                        PUSH EDX
00421c7c  e80ff6fdff                CALL FUN_00401290  ; FUN_00401290
00421c81  83c42c                    ADD ESP,0x2c
00421c84  eb56                      JMP LAB_00421cdc
LAB_00421c86:
00421c86  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00421c8c  6a6d                      PUSH 0x6d
00421c8e  57                        PUSH EDI
00421c8f  68ffffff00                PUSH 0xffffff
00421c94  57                        PUSH EDI
00421c95  8d84249c040000            LEA EAX,[ESP + 0x49c]
00421c9c  50                        PUSH EAX
00421c9d  51                        PUSH ECX
00421c9e  e8edf5fdff                CALL FUN_00401290  ; FUN_00401290
00421ca3  83c418                    ADD ESP,0x18
00421ca6  eb34                      JMP LAB_00421cdc
LAB_00421ca8:
00421ca8  83f802                    CMP EAX,0x2
00421cab  752f                      JNZ LAB_00421cdc
00421cad  8d94248c040000            LEA EDX,[ESP + 0x48c]
00421cb4  6890914400                PUSH s_Function_Keys_Locked_00449190  ; s_Function_Keys_Locked_00449190, str="Function Keys Locked"
00421cb9  52                        PUSH EDX
00421cba  ffd6                      CALL ESI
00421cbc  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00421cc2  6a6d                      PUSH 0x6d
00421cc4  57                        PUSH EDI
00421cc5  68ffffff00                PUSH 0xffffff
00421cca  57                        PUSH EDI
00421ccb  8d8424a4040000            LEA EAX,[ESP + 0x4a4]
00421cd2  50                        PUSH EAX
00421cd3  51                        PUSH ECX
00421cd4  e8b7f5fdff                CALL FUN_00401290  ; FUN_00401290
00421cd9  83c420                    ADD ESP,0x20
LAB_00421cdc:
00421cdc  a1dc0b4500                MOV EAX,[DAT_00450bdc]  ; DAT_00450bdc
00421ce1  83f864                    CMP EAX,0x64
00421ce4  7d07                      JGE LAB_00421ced
00421ce6  8305bc0b450001            ADD dword ptr [DAT_00450bbc],0x1  ; DAT_00450bbc
LAB_00421ced:
00421ced  8d509b                    LEA EDX,[EAX + -0x65]
00421cf0  81faf8000000              CMP EDX,0xf8
00421cf6  0f87480c0000              JA LAB_00422944
00421cfc  83f865                    CMP EAX,0x65
00421cff  0f8513050000              JNZ LAB_00422218
00421d05  33d2                      XOR EDX,EDX
00421d07  3915e40b4500              CMP dword ptr [DAT_00450be4],EDX  ; DAT_00450be4
00421d0d  0f84fb040000              JZ LAB_0042220e
00421d13  3915800b4500              CMP dword ptr [DAT_00450b80],EDX  ; DAT_00450b80
00421d19  0f84ef040000              JZ LAB_0042220e
00421d1f  3915840b4500              CMP dword ptr [DAT_00450b84],EDX  ; DAT_00450b84
00421d25  0f85e3040000              JNZ LAB_0042220e
00421d2b  8d4304                    LEA EAX,[EBX + 0x4]
00421d2e  bf06000000                MOV EDI,0x6
00421d33  8bf0                      MOV ESI,EAX
00421d35  2bfb                      SUB EDI,EBX
00421d37  89542434                  MOV dword ptr [ESP + 0x34],EDX
00421d3b  89542444                  MOV dword ptr [ESP + 0x44],EDX
00421d3f  8974245c                  MOV dword ptr [ESP + 0x5c],ESI
00421d43  8d4214                    LEA EAX,[EDX + 0x14]
00421d46  897c2450                  MOV dword ptr [ESP + 0x50],EDI
00421d4a  8d9b00000000              LEA EBX,[EBX]
LAB_00421d50:
00421d50  803e00                    CMP byte ptr [ESI],0x0
00421d53  751a                      JNZ LAB_00421d6f
00421d55  8a4c1a0e                  MOV CL,byte ptr [EDX + EBX*0x1 + 0xe]
00421d59  84c9                      TEST CL,CL
00421d5b  7517                      JNZ LAB_00421d74
00421d5d  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421d63  c70408ffffffff            MOV dword ptr [EAX + ECX*0x1],0xffffffff
00421d6a  e98e010000                JMP LAB_00421efd
LAB_00421d6f:
00421d6f  8d48ec                    LEA ECX,[EAX + -0x14]
00421d72  eb06                      JMP LAB_00421d7a
LAB_00421d74:
00421d74  8d1437                    LEA EDX,[EDI + ESI*0x1]
00421d77  8d4814                    LEA ECX,[EAX + 0x14]
LAB_00421d7a:
00421d7a  83faff                    CMP EDX,-0x1
00421d7d  0f8e69010000              JLE LAB_00421eec
00421d83  83fa0a                    CMP EDX,0xa
00421d86  8bb41994010000            MOV ESI,dword ptr [ECX + EBX*0x1 + 0x194]
00421d8d  8bb668030000              MOV ESI,dword ptr [ESI + 0x368]
00421d93  8bb6f4060000              MOV ESI,dword ptr [ESI + 0x6f4]
00421d99  8b3da8884500              MOV EDI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421d9f  89743820                  MOV dword ptr [EAX + EDI*0x1 + 0x20],ESI
00421da3  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421da9  c7043000000000            MOV dword ptr [EAX + ESI*0x1],0x0
00421db0  7d0d                      JGE LAB_00421dbf
00421db2  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421db8  c7041001000000            MOV dword ptr [EAX + EDX*0x1],0x1
LAB_00421dbf:
00421dbf  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421dc6  8b9264030000              MOV EDX,dword ptr [EDX + 0x364]
00421dcc  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421dd2  89543040                  MOV dword ptr [EAX + ESI*0x1 + 0x40],EDX
00421dd6  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421ddd  8b9258030000              MOV EDX,dword ptr [EDX + 0x358]
00421de3  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421de9  89543060                  MOV dword ptr [EAX + ESI*0x1 + 0x60],EDX
00421ded  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421df4  8b9248030000              MOV EDX,dword ptr [EDX + 0x348]
00421dfa  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421e00  89943080000000            MOV dword ptr [EAX + ESI*0x1 + 0x80],EDX
00421e07  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421e0e  8b924c030000              MOV EDX,dword ptr [EDX + 0x34c]
00421e14  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421e1a  899430a0000000            MOV dword ptr [EAX + ESI*0x1 + 0xa0],EDX
00421e21  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421e28  8b9250030000              MOV EDX,dword ptr [EDX + 0x350]
00421e2e  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421e34  899430c0000000            MOV dword ptr [EAX + ESI*0x1 + 0xc0],EDX
00421e3b  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421e42  8b925c030000              MOV EDX,dword ptr [EDX + 0x35c]
00421e48  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421e4e  899430e0000000            MOV dword ptr [EAX + ESI*0x1 + 0xe0],EDX
00421e55  ba01000000                MOV EDX,0x1
00421e5a  391560114500              CMP dword ptr [DAT_00451160],EDX  ; DAT_00451160
00421e60  744f                      JZ LAB_00421eb1
00421e62  8b15f80b4500              MOV EDX,dword ptr [DAT_00450bf8]  ; DAT_00450bf8
00421e68  85d2                      TEST EDX,EDX
00421e6a  0f8c7c000000              JL LAB_00421eec
00421e70  8bb41994010000            MOV ESI,dword ptr [ECX + EBX*0x1 + 0x194]
00421e77  3b9664030000              CMP EDX,dword ptr [ESI + 0x364]
00421e7d  751f                      JNZ LAB_00421e9e
00421e7f  33d2                      XOR EDX,EDX
00421e81  8bce                      MOV ECX,ESI
00421e83  3991fc020000              CMP dword ptr [ECX + 0x2fc],EDX
00421e89  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421e8f  0f9fc2                    SETG DL
00421e92  83c201                    ADD EDX,0x1
00421e95  89940800010000            MOV dword ptr [EAX + ECX*0x1 + 0x100],EDX
00421e9c  eb4e                      JMP LAB_00421eec
LAB_00421e9e:
00421e9e  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421ea4  c7841000010000ffffffff    MOV dword ptr [EAX + EDX*0x1 + 0x100],0xffffffff
00421eaf  eb3b                      JMP LAB_00421eec
LAB_00421eb1:
00421eb1  39542464                  CMP dword ptr [ESP + 0x64],EDX
00421eb5  7513                      JNZ LAB_00421eca
00421eb7  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421ebd  c7840800010000ffffffff    MOV dword ptr [EAX + ECX*0x1 + 0x100],0xffffffff
00421ec8  eb22                      JMP LAB_00421eec
LAB_00421eca:
00421eca  8b941994010000            MOV EDX,dword ptr [ECX + EBX*0x1 + 0x194]
00421ed1  33c9                      XOR ECX,ECX
00421ed3  398afc020000              CMP dword ptr [EDX + 0x2fc],ECX
00421ed9  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421edf  0f9fc1                    SETG CL
00421ee2  83c101                    ADD ECX,0x1
00421ee5  898c1000010000            MOV dword ptr [EAX + EDX*0x1 + 0x100],ECX
LAB_00421eec:
00421eec  8344243401                ADD dword ptr [ESP + 0x34],0x1
00421ef1  8b542444                  MOV EDX,dword ptr [ESP + 0x44]
00421ef5  8b74245c                  MOV ESI,dword ptr [ESP + 0x5c]
00421ef9  8b7c2450                  MOV EDI,dword ptr [ESP + 0x50]
LAB_00421efd:
00421efd  83c201                    ADD EDX,0x1
00421f00  83c004                    ADD EAX,0x4
00421f03  83c601                    ADD ESI,0x1
00421f06  83f834                    CMP EAX,0x34
00421f09  89542444                  MOV dword ptr [ESP + 0x44],EDX
00421f0d  8974245c                  MOV dword ptr [ESP + 0x5c],ESI
00421f11  0f8c39feffff              JL LAB_00421d50
00421f17  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
00421f1c  8b4c2434                  MOV ECX,dword ptr [ESP + 0x34]
00421f20  894810                    MOV dword ptr [EAX + 0x10],ECX
00421f23  833d6011450004            CMP dword ptr [DAT_00451160],0x4  ; DAT_00451160
00421f2a  7545                      JNZ LAB_00421f71
00421f2c  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421f32  a1641b4500                MOV EAX,[DAT_00451b64]  ; DAT_00451b64
00421f37  898234010000              MOV dword ptr [EDX + 0x134],EAX
00421f3d  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421f43  8b15681b4500              MOV EDX,dword ptr [DAT_00451b68]  ; DAT_00451b68
00421f49  899138010000              MOV dword ptr [ECX + 0x138],EDX
00421f4f  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
00421f54  8b0d6c1b4500              MOV ECX,dword ptr [DAT_00451b6c]  ; DAT_00451b6c
00421f5a  89883c010000              MOV dword ptr [EAX + 0x13c],ECX
00421f60  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421f66  a1701b4500                MOV EAX,[DAT_00451b70]  ; DAT_00451b70
00421f6b  898240010000              MOV dword ptr [EDX + 0x140],EAX
LAB_00421f71:
00421f71  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421f77  8b15bc0b4500              MOV EDX,dword ptr [DAT_00450bbc]  ; DAT_00450bbc
00421f7d  899144010000              MOV dword ptr [ECX + 0x144],EDX
00421f83  833dac88450000            CMP dword ptr [DAT_004588ac],0x0  ; DAT_004588ac
00421f8a  c7056c0b450000000000      MOV dword ptr [DAT_00450b6c],0x0  ; DAT_00450b6c
00421f94  c705700b450002000000      MOV dword ptr [DAT_00450b70],0x2  ; DAT_00450b70
00421f9e  742b                      JZ LAB_00421fcb
00421fa0  833d880b450000            CMP dword ptr [DAT_00450b88],0x0  ; DAT_00450b88
00421fa7  7422                      JZ LAB_00421fcb
00421fa9  e852bf0100                CALL FUN_0043df00  ; FUN_0043df00
00421fae  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
00421fb3  8b88b80b6300              MOV ECX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]
00421fb9  890d28844500              MOV dword ptr [DAT_00458428],ECX  ; DAT_00458428
00421fbf  8b90bc0b6300              MOV EDX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]
00421fc5  89152c844500              MOV dword ptr [DAT_0045842c],EDX  ; DAT_0045842c
LAB_00421fcb:
00421fcb  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
00421fd0  8b0d6cfb4400              MOV ECX,dword ptr [DAT_0044fb6c]  ; DAT_0044fb6c
00421fd6  8988ac080000              MOV dword ptr [EAX + 0x8ac],ECX
00421fdc  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421fe2  a1180c4500                MOV EAX,[DAT_00450c18]  ; DAT_00450c18
00421fe7  8982b0080000              MOV dword ptr [EDX + 0x8b0],EAX
00421fed  8b0da8884500              MOV ECX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00421ff3  8b151c0c4500              MOV EDX,dword ptr [DAT_00450c1c]  ; DAT_00450c1c
00421ff9  8991b4080000              MOV dword ptr [ECX + 0x8b4],EDX
00421fff  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
00422004  8b0d200c4500              MOV ECX,dword ptr [DAT_00450c20]  ; DAT_00450c20
0042200a  8988b8080000              MOV dword ptr [EAX + 0x8b8],ECX
00422010  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
00422016  a1240c4500                MOV EAX,[DAT_00450c24]  ; DAT_00450c24
0042201b  8982bc080000              MOV dword ptr [EDX + 0x8bc],EAX
00422021  8d4305                    LEA EAX,[EBX + 0x5]
00422024  8bd0                      MOV EDX,EAX
00422026  8d8398010000              LEA EAX,[EBX + 0x198]
0042202c  33f6                      XOR ESI,ESI
0042202e  8bc8                      MOV ECX,EAX
00422030  c744244450000000          MOV dword ptr [ESP + 0x44],0x50
LAB_00422038:
00422038  807aff00                  CMP byte ptr [EDX + -0x1],0x0
0042203c  7427                      JZ LAB_00422065
0042203e  8b41fc                    MOV EAX,dword ptr [ECX + -0x4]
00422041  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
00422047  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
0042204e  7515                      JNZ LAB_00422065
00422050  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00422057  750c                      JNZ LAB_00422065
00422059  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00422060  7e03                      JLE LAB_00422065
00422062  83c601                    ADD ESI,0x1
LAB_00422065:
00422065  803a00                    CMP byte ptr [EDX],0x0
00422068  7426                      JZ LAB_00422090
0042206a  8b01                      MOV EAX,dword ptr [ECX]
0042206c  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
00422072  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
00422079  7515                      JNZ LAB_00422090
0042207b  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00422082  750c                      JNZ LAB_00422090
00422084  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0042208b  7e03                      JLE LAB_00422090
0042208d  83c601                    ADD ESI,0x1
LAB_00422090:
00422090  807a0100                  CMP byte ptr [EDX + 0x1],0x0
00422094  7427                      JZ LAB_004220bd
00422096  8b4104                    MOV EAX,dword ptr [ECX + 0x4]
00422099  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
0042209f  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
004220a6  7515                      JNZ LAB_004220bd
004220a8  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
004220af  750c                      JNZ LAB_004220bd
004220b1  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
004220b8  7e03                      JLE LAB_004220bd
004220ba  83c601                    ADD ESI,0x1
LAB_004220bd:
004220bd  807a0200                  CMP byte ptr [EDX + 0x2],0x0
004220c1  7427                      JZ LAB_004220ea
004220c3  8b4108                    MOV EAX,dword ptr [ECX + 0x8]
004220c6  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
004220cc  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
004220d3  7515                      JNZ LAB_004220ea
004220d5  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
004220dc  750c                      JNZ LAB_004220ea
004220de  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
004220e5  7e03                      JLE LAB_004220ea
004220e7  83c601                    ADD ESI,0x1
LAB_004220ea:
004220ea  807a0300                  CMP byte ptr [EDX + 0x3],0x0
004220ee  7427                      JZ LAB_00422117
004220f0  8b410c                    MOV EAX,dword ptr [ECX + 0xc]
004220f3  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
004220f9  83bff806000000            CMP dword ptr [EDI + 0x6f8],0x0
00422100  7515                      JNZ LAB_00422117
00422102  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
00422109  750c                      JNZ LAB_00422117
0042210b  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
00422112  7e03                      JLE LAB_00422117
00422114  83c601                    ADD ESI,0x1
LAB_00422117:
00422117  83c114                    ADD ECX,0x14
0042211a  83c205                    ADD EDX,0x5
0042211d  836c244401                SUB dword ptr [ESP + 0x44],0x1
00422122  0f8510ffffff              JNZ LAB_00422038
00422128  a160114500                MOV EAX,[DAT_00451160]  ; DAT_00451160
0042212d  83f801                    CMP EAX,0x1
00422130  750c                      JNZ LAB_0042213e
00422132  33c9                      XOR ECX,ECX
00422134  85f6                      TEST ESI,ESI
00422136  0f9ec1                    SETLE CL
00422139  e9ac000000                JMP LAB_004221ea
LAB_0042213e:
0042213e  83f804                    CMP EAX,0x4
00422141  0f85af000000              JNZ LAB_004221f6
00422147  8b3d58d74400              MOV EDI,dword ptr [DAT_0044d758]  ; DAT_0044d758
0042214d  b81f85eb51                MOV EAX,0x51eb851f
00422152  f7ef                      IMUL EDI
00422154  c1fa05                    SAR EDX,0x5
00422157  8bf2                      MOV ESI,EDX
00422159  c1ee1f                    SHR ESI,0x1f
0042215c  03f2                      ADD ESI,EDX
0042215e  b81f85eb51                MOV EAX,0x51eb851f
00422163  f72d5cd74400              IMUL dword ptr [DAT_0044d75c]  ; DAT_0044d75c
00422169  c1fa05                    SAR EDX,0x5
0042216c  8bc6                      MOV EAX,ESI
0042216e  6bc064                    IMUL EAX,EAX,0x64
00422171  2bf8                      SUB EDI,EAX
00422173  8bca                      MOV ECX,EDX
00422175  c1e91f                    SHR ECX,0x1f
00422178  03ca                      ADD ECX,EDX
0042217a  b867666666                MOV EAX,0x66666667
0042217f  f7ef                      IMUL EDI
00422181  a180d34400                MOV EAX,[DAT_0044d380]  ; DAT_0044d380
00422186  c1fa02                    SAR EDX,0x2
00422189  8bfa                      MOV EDI,EDX
0042218b  c1ef1f                    SHR EDI,0x1f
0042218e  03fa                      ADD EDI,EDX
00422190  8d1480                    LEA EDX,[EAX + EAX*0x4]
00422193  a1741b4500                MOV EAX,[DAT_00451b74]  ; DAT_00451b74
00422198  8d0450                    LEA EAX,[EAX + EDX*0x2]
0042219b  8d1480                    LEA EDX,[EAX + EAX*0x4]
0042219e  8d3456                    LEA ESI,[ESI + EDX*0x2]
004221a1  8d04b6                    LEA EAX,[ESI + ESI*0x4]
004221a4  8d0447                    LEA EAX,[EDI + EAX*0x2]
004221a7  8d1480                    LEA EDX,[EAX + EAX*0x4]
004221aa  a184d34400                MOV EAX,[DAT_0044d384]  ; DAT_0044d384
004221af  8d0450                    LEA EAX,[EAX + EDX*0x2]
004221b2  8d1480                    LEA EDX,[EAX + EAX*0x4]
004221b5  a1781b4500                MOV EAX,[DAT_00451b78]  ; DAT_00451b78
004221ba  8d8450bbad0100            LEA EAX,[EAX + EDX*0x2 + 0x1adbb]
004221c1  8d1480                    LEA EDX,[EAX + EAX*0x4]
004221c4  8d0451                    LEA EAX,[ECX + EDX*0x2]
004221c7  6bc964                    IMUL ECX,ECX,0x64
004221ca  8d3480                    LEA ESI,[EAX + EAX*0x4]
004221cd  a15cd74400                MOV EAX,[DAT_0044d75c]  ; DAT_0044d75c
004221d2  2bc1                      SUB EAX,ECX
004221d4  8bc8                      MOV ECX,EAX
004221d6  b867666666                MOV EAX,0x66666667
004221db  f7e9                      IMUL ECX
004221dd  c1fa02                    SAR EDX,0x2
004221e0  8bc2                      MOV EAX,EDX
004221e2  c1e81f                    SHR EAX,0x1f
004221e5  03c2                      ADD EAX,EDX
004221e7  8d0c70                    LEA ECX,[EAX + ESI*0x2]
LAB_004221ea:
004221ea  8b15a8884500              MOV EDX,dword ptr [DAT_004588a8]  ; DAT_004588a8
004221f0  898ac0080000              MOV dword ptr [EDX + 0x8c0],ECX
LAB_004221f6:
004221f6  e865bb0100                CALL FUN_0043dd60  ; FUN_0043dd60
004221fb  833ddc0b450065            CMP dword ptr [DAT_00450bdc],0x65  ; DAT_00450bdc
00422202  c705800b450000000000      MOV dword ptr [DAT_00450b80],0x0  ; DAT_00450b80
0042220c  750a                      JNZ LAB_00422218
LAB_0042220e:
0042220e  c705840b450000000000      MOV dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
LAB_00422218:
00422218  33c0                      XOR EAX,EAX
0042221a  384304                    CMP byte ptr [EBX + 0x4],AL
0042221d  7505                      JNZ LAB_00422224
0042221f  38430e                    CMP byte ptr [EBX + 0xe],AL
00422222  7405                      JZ LAB_00422229
LAB_00422224:
00422224  b801000000                MOV EAX,0x1
LAB_00422229:
00422229  807b0500                  CMP byte ptr [EBX + 0x5],0x0
0042222d  7506                      JNZ LAB_00422235
0042222f  807b0f00                  CMP byte ptr [EBX + 0xf],0x0
00422233  7403                      JZ LAB_00422238
LAB_00422235:
00422235  83c001                    ADD EAX,0x1
LAB_00422238:
00422238  807b0600                  CMP byte ptr [EBX + 0x6],0x0
0042223c  7506                      JNZ LAB_00422244
0042223e  807b1000                  CMP byte ptr [EBX + 0x10],0x0
00422242  7403                      JZ LAB_00422247
LAB_00422244:
00422244  83c001                    ADD EAX,0x1
LAB_00422247:
00422247  807b0700                  CMP byte ptr [EBX + 0x7],0x0
0042224b  7506                      JNZ LAB_00422253
0042224d  807b1100                  CMP byte ptr [EBX + 0x11],0x0
00422251  7403                      JZ LAB_00422256
LAB_00422253:
00422253  83c001                    ADD EAX,0x1
LAB_00422256:
00422256  807b0800                  CMP byte ptr [EBX + 0x8],0x0
0042225a  7506                      JNZ LAB_00422262
0042225c  807b1200                  CMP byte ptr [EBX + 0x12],0x0
00422260  7403                      JZ LAB_00422265
LAB_00422262:
00422262  83c001                    ADD EAX,0x1
LAB_00422265:
00422265  807b0900                  CMP byte ptr [EBX + 0x9],0x0
00422269  7506                      JNZ LAB_00422271
0042226b  807b1300                  CMP byte ptr [EBX + 0x13],0x0
0042226f  7403                      JZ LAB_00422274
LAB_00422271:
00422271  83c001                    ADD EAX,0x1
LAB_00422274:
00422274  807b0a00                  CMP byte ptr [EBX + 0xa],0x0
00422278  7506                      JNZ LAB_00422280
0042227a  807b1400                  CMP byte ptr [EBX + 0x14],0x0
0042227e  7403                      JZ LAB_00422283
LAB_00422280:
00422280  83c001                    ADD EAX,0x1
LAB_00422283:
00422283  807b0b00                  CMP byte ptr [EBX + 0xb],0x0
00422287  7506                      JNZ LAB_0042228f
00422289  807b1500                  CMP byte ptr [EBX + 0x15],0x0
0042228d  7403                      JZ LAB_00422292
LAB_0042228f:
0042228f  83c001                    ADD EAX,0x1
LAB_00422292:
00422292  6bc02d                    IMUL EAX,EAX,0x2d
00422295  833d6011450004            CMP dword ptr [DAT_00451160],0x4  ; DAT_00451160
0042229c  89442434                  MOV dword ptr [ESP + 0x34],EAX
004222a0  8d485d                    LEA ECX,[EAX + 0x5d]
004222a3  7503                      JNZ LAB_004222a8
004222a5  83c12d                    ADD ECX,0x2d
LAB_004222a8:
004222a8  b812020000                MOV EAX,0x212
004222ad  2bc1                      SUB EAX,ECX
004222af  8b0db4fc4400              MOV ECX,dword ptr [DAT_0044fcb4]  ; DAT_0044fcb4
004222b5  99                        CDQ
004222b6  2bc2                      SUB EAX,EDX
004222b8  8bf0                      MOV ESI,EAX
004222ba  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004222bf  50                        PUSH EAX
004222c0  6a00                      PUSH 0x0
004222c2  6a00                      PUSH 0x0
004222c4  6aff                      PUSH -0x1
004222c6  d1fe                      SAR ESI,0x1
004222c8  56                        PUSH ESI
004222c9  6896000000                PUSH 0x96
004222ce  89742464                  MOV dword ptr [ESP + 0x64],ESI
004222d2  e839cd0100                CALL FUN_0043f010  ; FUN_0043f010
004222d7  33ff                      XOR EDI,EDI
004222d9  83c610                    ADD ESI,0x10
004222dc  b80a000000                MOV EAX,0xa
004222e1  8d4b04                    LEA ECX,[EBX + 0x4]
004222e4  2bc1                      SUB EAX,ECX
004222e6  c744243c436f6d00          MOV dword ptr [ESP + 0x3c],Rsrc_Bitmap_MENU_CLIP7_404.ImageData[165123]  ; Rsrc_Bitmap_MENU_CLIP7_404.ImageData[165123]
004222ee  897c2454                  MOV dword ptr [ESP + 0x54],EDI
004222f2  89742460                  MOV dword ptr [ESP + 0x60],ESI
004222f6  89442450                  MOV dword ptr [ESP + 0x50],EAX
LAB_004222fa:
004222fa  807c1f0400                CMP byte ptr [EDI + EBX*0x1 + 0x4],0x0
004222ff  8d741f04                  LEA ESI,[EDI + EBX*0x1 + 0x4]
00422303  750b                      JNZ LAB_00422310
00422305  807c1f0e00                CMP byte ptr [EDI + EBX*0x1 + 0xe],0x0
0042230a  0f84b5030000              JZ LAB_004226c5
LAB_00422310:
00422310  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422316  8b442460                  MOV EAX,dword ptr [ESP + 0x60]
0042231a  51                        PUSH ECX
0042231b  8b0d8cfd4400              MOV ECX,dword ptr [DAT_0044fd8c]  ; DAT_0044fd8c
00422321  6a00                      PUSH 0x0
00422323  6a00                      PUSH 0x0
00422325  83c02d                    ADD EAX,0x2d
00422328  6aff                      PUSH -0x1
0042232a  50                        PUSH EAX
0042232b  6896000000                PUSH 0x96
00422330  89442478                  MOV dword ptr [ESP + 0x78],EAX
00422334  e8d7cc0100                CALL FUN_0043f010  ; FUN_0043f010
00422339  803e00                    CMP byte ptr [ESI],0x0
0042233c  7411                      JZ LAB_0042234f
0042233e  8b442454                  MOV EAX,dword ptr [ESP + 0x54]
00422342  89442458                  MOV dword ptr [ESP + 0x58],EAX
00422346  8d3c8500000000            LEA EDI,[EAX*0x4 + 0x0]
0042234d  eb20                      JMP LAB_0042236f
LAB_0042234f:
0042234f  807c1f0e00                CMP byte ptr [EDI + EBX*0x1 + 0xe],0x0
00422354  0f846b030000              JZ LAB_004226c5
0042235a  8b542450                  MOV EDX,dword ptr [ESP + 0x50]
0042235e  8b7c2454                  MOV EDI,dword ptr [ESP + 0x54]
00422362  03d6                      ADD EDX,ESI
00422364  89542458                  MOV dword ptr [ESP + 0x58],EDX
00422368  8d3cbd28000000            LEA EDI,[EDI*0x4 + 0x28]
LAB_0042236f:
0042236f  837c2458ff                CMP dword ptr [ESP + 0x58],-0x1
00422374  0f8e4b030000              JLE LAB_004226c5
0042237a  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042237f  8b4c2460                  MOV ECX,dword ptr [ESP + 0x60]
00422383  8b941f94010000            MOV EDX,dword ptr [EDI + EBX*0x1 + 0x194]
0042238a  50                        PUSH EAX
0042238b  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
00422391  6a00                      PUSH 0x0
00422393  6a00                      PUSH 0x0
00422395  6aff                      PUSH -0x1
00422397  51                        PUSH ECX
00422398  8b8828070000              MOV ECX,dword ptr [EAX + 0x728]
0042239e  68a5000000                PUSH 0xa5
004223a3  e868cc0100                CALL FUN_0043f010  ; FUN_0043f010
004223a8  837c24580a                CMP dword ptr [ESP + 0x58],0xa
004223ad  c644243c43                MOV byte ptr [ESP + 0x3c],0x43
004223b2  c644243d6f                MOV byte ptr [ESP + 0x3d],0x6f
004223b7  c644243e6d                MOV byte ptr [ESP + 0x3e],0x6d
004223bc  c644243f00                MOV byte ptr [ESP + 0x3f],0x0
004223c1  7d14                      JGE LAB_004223d7
004223c3  8a442458                  MOV AL,byte ptr [ESP + 0x58]
004223c7  0431                      ADD AL,0x31
004223c9  c644243c50                MOV byte ptr [ESP + 0x3c],0x50
004223ce  8844243d                  MOV byte ptr [ESP + 0x3d],AL
004223d2  c644243e20                MOV byte ptr [ESP + 0x3e],0x20
LAB_004223d7:
004223d7  8b742460                  MOV ESI,dword ptr [ESP + 0x60]
004223db  c7442438ce000000          MOV dword ptr [ESP + 0x38],0xce
004223e3  83c60f                    ADD ESI,0xf
004223e6  c744244000000000          MOV dword ptr [ESP + 0x40],0x0
004223ee  8bff                      MOV EDI,EDI
LAB_004223f0:
004223f0  8b8c1f94010000            MOV ECX,dword ptr [EDI + EBX*0x1 + 0x194]
004223f7  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
004223fd  83f801                    CMP EAX,0x1
00422400  7525                      JNZ LAB_00422427
00422402  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00422408  52                        PUSH EDX
00422409  8b54243c                  MOV EDX,dword ptr [ESP + 0x3c]
0042240d  6a00                      PUSH 0x0
0042240f  50                        PUSH EAX
00422410  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
00422414  0fbe4c0448                MOVSX ECX,byte ptr [ESP + EAX*0x1 + 0x48]
00422419  51                        PUSH ECX
0042241a  8b0d88f84400              MOV ECX,dword ptr [DAT_0044f888]  ; DAT_0044f888
00422420  56                        PUSH ESI
00422421  52                        PUSH EDX
00422422  e986000000                JMP LAB_004224ad
LAB_00422427:
00422427  83f802                    CMP EAX,0x2
0042242a  7511                      JNZ LAB_0042243d
0042242c  8b4c2440                  MOV ECX,dword ptr [ESP + 0x40]
00422430  0fbe540c3c                MOVSX EDX,byte ptr [ESP + ECX*0x1 + 0x3c]
00422435  8b0dbcfc4400              MOV ECX,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
0042243b  eb5f                      JMP LAB_0042249c
LAB_0042243d:
0042243d  83f803                    CMP EAX,0x3
00422440  7523                      JNZ LAB_00422465
00422442  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422448  8b542440                  MOV EDX,dword ptr [ESP + 0x40]
0042244c  0fbe44143c                MOVSX EAX,byte ptr [ESP + EDX*0x1 + 0x3c]
00422451  51                        PUSH ECX
00422452  8b4c243c                  MOV ECX,dword ptr [ESP + 0x3c]
00422456  6a00                      PUSH 0x0
00422458  6a01                      PUSH 0x1
0042245a  50                        PUSH EAX
0042245b  56                        PUSH ESI
0042245c  51                        PUSH ECX
0042245d  8b0d68fb4400              MOV ECX,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
00422463  eb48                      JMP LAB_004224ad
LAB_00422465:
00422465  83f804                    CMP EAX,0x4
00422468  7523                      JNZ LAB_0042248d
0042246a  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00422470  8b442440                  MOV EAX,dword ptr [ESP + 0x40]
00422474  0fbe4c043c                MOVSX ECX,byte ptr [ESP + EAX*0x1 + 0x3c]
00422479  52                        PUSH EDX
0042247a  8b54243c                  MOV EDX,dword ptr [ESP + 0x3c]
0042247e  6a00                      PUSH 0x0
00422480  6a01                      PUSH 0x1
00422482  51                        PUSH ECX
00422483  8b0df8fa4400              MOV ECX,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
00422489  56                        PUSH ESI
0042248a  52                        PUSH EDX
0042248b  eb20                      JMP LAB_004224ad
LAB_0042248d:
0042248d  8b4c2440                  MOV ECX,dword ptr [ESP + 0x40]
00422491  0fbe540c3c                MOVSX EDX,byte ptr [ESP + ECX*0x1 + 0x3c]
00422496  8b0df4fa4400              MOV ECX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
LAB_0042249c:
0042249c  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004224a1  50                        PUSH EAX
004224a2  8b44243c                  MOV EAX,dword ptr [ESP + 0x3c]
004224a6  6a00                      PUSH 0x0
004224a8  6a01                      PUSH 0x1
004224aa  52                        PUSH EDX
004224ab  56                        PUSH ESI
004224ac  50                        PUSH EAX
LAB_004224ad:
004224ad  e85ecb0100                CALL FUN_0043f010  ; FUN_0043f010
004224b2  8b442440                  MOV EAX,dword ptr [ESP + 0x40]
004224b6  8344243809                ADD dword ptr [ESP + 0x38],0x9
004224bb  83c001                    ADD EAX,0x1
004224be  83f803                    CMP EAX,0x3
004224c1  89442440                  MOV dword ptr [ESP + 0x40],EAX
004224c5  0f8c25ffffff              JL LAB_004223f0
004224cb  8b8c1f94010000            MOV ECX,dword ptr [EDI + EBX*0x1 + 0x194]
004224d2  8b9158030000              MOV EDX,dword ptr [ECX + 0x358]
004224d8  52                        PUSH EDX
004224d9  8d842450040000            LEA EAX,[ESP + 0x450]
004224e0  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004224e5  50                        PUSH EAX
004224e6  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004224ec  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004224f2  56                        PUSH ESI
004224f3  680f010000                PUSH 0x10f
004224f8  68ffaaaa00                PUSH 0xaaaaff
004224fd  6a00                      PUSH 0x0
004224ff  8d8c2468040000            LEA ECX,[ESP + 0x468]
00422506  51                        PUSH ECX
00422507  52                        PUSH EDX
00422508  e883edfdff                CALL FUN_00401290  ; FUN_00401290
0042250d  8b841f94010000            MOV EAX,dword ptr [EDI + EBX*0x1 + 0x194]
00422514  8b8848030000              MOV ECX,dword ptr [EAX + 0x348]
0042251a  51                        PUSH ECX
0042251b  8d942474040000            LEA EDX,[ESP + 0x474]
00422522  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00422527  52                        PUSH EDX
00422528  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0042252e  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422534  56                        PUSH ESI
00422535  6846010000                PUSH 0x146
0042253a  68ffaaaa00                PUSH 0xaaaaff
0042253f  6a00                      PUSH 0x0
00422541  8d84248c040000            LEA EAX,[ESP + 0x48c]
00422548  50                        PUSH EAX
00422549  51                        PUSH ECX
0042254a  e841edfdff                CALL FUN_00401290  ; FUN_00401290
0042254f  8b941f94010000            MOV EDX,dword ptr [EDI + EBX*0x1 + 0x194]
00422556  8b824c030000              MOV EAX,dword ptr [EDX + 0x34c]
0042255c  83c448                    ADD ESP,0x48
0042255f  50                        PUSH EAX
00422560  8d8c2450040000            LEA ECX,[ESP + 0x450]
00422567  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0042256c  51                        PUSH ECX
0042256d  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00422573  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00422578  56                        PUSH ESI
00422579  6886010000                PUSH 0x186
0042257e  68f0f0aa00                PUSH 0xaaf0f0
00422583  6a00                      PUSH 0x0
00422585  8d942468040000            LEA EDX,[ESP + 0x468]
0042258c  52                        PUSH EDX
0042258d  50                        PUSH EAX
0042258e  e8fdecfdff                CALL FUN_00401290  ; FUN_00401290
00422593  8b8c1f94010000            MOV ECX,dword ptr [EDI + EBX*0x1 + 0x194]
0042259a  8b9150030000              MOV EDX,dword ptr [ECX + 0x350]
004225a0  52                        PUSH EDX
004225a1  8d842474040000            LEA EAX,[ESP + 0x474]
004225a8  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004225ad  50                        PUSH EAX
004225ae  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004225b4  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004225ba  56                        PUSH ESI
004225bb  68c6010000                PUSH 0x1c6
004225c0  68f0f0aa00                PUSH 0xaaf0f0
004225c5  6a00                      PUSH 0x0
004225c7  8d8c248c040000            LEA ECX,[ESP + 0x48c]
004225ce  51                        PUSH ECX
004225cf  52                        PUSH EDX
004225d0  e8bbecfdff                CALL FUN_00401290  ; FUN_00401290
004225d5  8b841f94010000            MOV EAX,dword ptr [EDI + EBX*0x1 + 0x194]
004225dc  8b885c030000              MOV ECX,dword ptr [EAX + 0x35c]
004225e2  83c448                    ADD ESP,0x48
004225e5  51                        PUSH ECX
004225e6  8d942450040000            LEA EDX,[ESP + 0x450]
004225ed  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004225f2  52                        PUSH EDX
004225f3  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004225f9  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004225ff  56                        PUSH ESI
00422600  680f020000                PUSH 0x20f
00422605  68aaf5aa00                PUSH 0xaaf5aa
0042260a  6a00                      PUSH 0x0
0042260c  8d842468040000            LEA EAX,[ESP + 0x468]
00422613  50                        PUSH EAX
00422614  51                        PUSH ECX
00422615  e876ecfdff                CALL FUN_00401290  ; FUN_00401290
0042261a  83c424                    ADD ESP,0x24
0042261d  833d6011450001            CMP dword ptr [DAT_00451160],0x1  ; DAT_00451160
00422624  744d                      JZ LAB_00422673
00422626  a1f80b4500                MOV EAX,[DAT_00450bf8]  ; DAT_00450bf8
0042262b  85c0                      TEST EAX,EAX
0042262d  0f8c92000000              JL LAB_004226c5
00422633  8b941f94010000            MOV EDX,dword ptr [EDI + EBX*0x1 + 0x194]
0042263a  3b8264030000              CMP EAX,dword ptr [EDX + 0x364]
00422640  7523                      JNZ LAB_00422665
00422642  8bc2                      MOV EAX,EDX
00422644  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0042264b  7e0f                      JLE LAB_0042265c
0042264d  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422653  51                        PUSH ECX
00422654  8b0d90fd4400              MOV ECX,dword ptr [DAT_0044fd90]  ; DAT_0044fd90
0042265a  eb58                      JMP LAB_004226b4
LAB_0042265c:
0042265c  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00422662  52                        PUSH EDX
00422663  eb49                      JMP LAB_004226ae
LAB_00422665:
00422665  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042266a  8b0d64fb4400              MOV ECX,dword ptr [DAT_0044fb64]  ; DAT_0044fb64
00422670  50                        PUSH EAX
00422671  eb41                      JMP LAB_004226b4
LAB_00422673:
00422673  837c246401                CMP dword ptr [ESP + 0x64],0x1
00422678  750f                      JNZ LAB_00422689
0042267a  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422680  51                        PUSH ECX
00422681  8b0d64fb4400              MOV ECX,dword ptr [DAT_0044fb64]  ; DAT_0044fb64
00422687  eb2b                      JMP LAB_004226b4
LAB_00422689:
00422689  8b941f94010000            MOV EDX,dword ptr [EDI + EBX*0x1 + 0x194]
00422690  83bafc02000000            CMP dword ptr [EDX + 0x2fc],0x0
00422697  7e0e                      JLE LAB_004226a7
00422699  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042269e  8b0d90fd4400              MOV ECX,dword ptr [DAT_0044fd90]  ; DAT_0044fd90
004226a4  50                        PUSH EAX
004226a5  eb0d                      JMP LAB_004226b4
LAB_004226a7:
004226a7  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004226ad  51                        PUSH ECX
LAB_004226ae:
004226ae  8b0d94fd4400              MOV ECX,dword ptr [DAT_0044fd94]  ; DAT_0044fd94
LAB_004226b4:
004226b4  6a00                      PUSH 0x0
004226b6  6a00                      PUSH 0x0
004226b8  6aff                      PUSH -0x1
004226ba  56                        PUSH ESI
004226bb  683b020000                PUSH 0x23b
004226c0  e84bc90100                CALL FUN_0043f010  ; FUN_0043f010
LAB_004226c5:
004226c5  8b7c2454                  MOV EDI,dword ptr [ESP + 0x54]
004226c9  83c701                    ADD EDI,0x1
004226cc  83ff08                    CMP EDI,0x8
004226cf  897c2454                  MOV dword ptr [ESP + 0x54],EDI
004226d3  0f8c21fcffff              JL LAB_004222fa
004226d9  833d6011450004            CMP dword ptr [DAT_00451160],0x4  ; DAT_00451160
004226e0  0f8536010000              JNZ LAB_0042281c
004226e6  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004226ec  8b542434                  MOV EDX,dword ptr [ESP + 0x34]
004226f0  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
004226f4  51                        PUSH ECX
004226f5  8b0d7cf84400              MOV ECX,dword ptr [DAT_0044f87c]  ; DAT_0044f87c
004226fb  6a00                      PUSH 0x0
004226fd  6a00                      PUSH 0x0
004226ff  6aff                      PUSH -0x1
00422701  8d74103d                  LEA ESI,[EAX + EDX*0x1 + 0x3d]
00422705  56                        PUSH ESI
00422706  6896000000                PUSH 0x96
0042270b  e800c90100                CALL FUN_0043f010  ; FUN_0043f010
00422710  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00422716  8b0d8cf84400              MOV ECX,dword ptr [DAT_0044f88c]  ; DAT_0044f88c
0042271c  52                        PUSH EDX
0042271d  6a00                      PUSH 0x0
0042271f  6a00                      PUSH 0x0
00422721  6aff                      PUSH -0x1
00422723  8d462d                    LEA EAX,[ESI + 0x2d]
00422726  50                        PUSH EAX
00422727  6896000000                PUSH 0x96
0042272c  e8dfc80100                CALL FUN_0043f010  ; FUN_0043f010
00422731  8b0d641b4500              MOV ECX,dword ptr [DAT_00451b64]  ; DAT_00451b64
00422737  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0042273d  51                        PUSH ECX
0042273e  8d942450040000            LEA EDX,[ESP + 0x450]
00422745  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0042274a  52                        PUSH EDX
0042274b  ffd7                      CALL EDI
0042274d  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422753  83c617                    ADD ESI,0x17
00422756  56                        PUSH ESI
00422757  68f3000000                PUSH 0xf3
0042275c  68afafff00                PUSH 0xffafaf
00422761  6a00                      PUSH 0x0
00422763  8d842468040000            LEA EAX,[ESP + 0x468]
0042276a  50                        PUSH EAX
0042276b  51                        PUSH ECX
0042276c  e81febfdff                CALL FUN_00401290  ; FUN_00401290
00422771  8b15681b4500              MOV EDX,dword ptr [DAT_00451b68]  ; DAT_00451b68
00422777  52                        PUSH EDX
00422778  8d842474040000            LEA EAX,[ESP + 0x474]
0042277f  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
00422784  50                        PUSH EAX
00422785  ffd7                      CALL EDI
00422787  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042278d  56                        PUSH ESI
0042278e  68e3010000                PUSH 0x1e3
00422793  68ffafaf00                PUSH 0xafafff
00422798  6a00                      PUSH 0x0
0042279a  8d8c248c040000            LEA ECX,[ESP + 0x48c]
004227a1  51                        PUSH ECX
004227a2  52                        PUSH EDX
004227a3  e8e8eafdff                CALL FUN_00401290  ; FUN_00401290
004227a8  a16c1b4500                MOV EAX,[DAT_00451b6c]  ; DAT_00451b6c
004227ad  83c448                    ADD ESP,0x48
004227b0  50                        PUSH EAX
004227b1  8d8c2450040000            LEA ECX,[ESP + 0x450]
004227b8  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004227bd  51                        PUSH ECX
004227be  ffd7                      CALL EDI
004227c0  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004227c5  56                        PUSH ESI
004227c6  6843010000                PUSH 0x143
004227cb  68afafff00                PUSH 0xffafaf
004227d0  6a00                      PUSH 0x0
004227d2  8d942468040000            LEA EDX,[ESP + 0x468]
004227d9  52                        PUSH EDX
004227da  50                        PUSH EAX
004227db  e8b0eafdff                CALL FUN_00401290  ; FUN_00401290
004227e0  8b0d701b4500              MOV ECX,dword ptr [DAT_00451b70]  ; DAT_00451b70
004227e6  51                        PUSH ECX
004227e7  8d942474040000            LEA EDX,[ESP + 0x474]
004227ee  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
004227f3  52                        PUSH EDX
004227f4  ffd7                      CALL EDI
004227f6  56                        PUSH ESI
004227f7  6833020000                PUSH 0x233
004227fc  68ffafaf00                PUSH 0xafafff
00422801  6a00                      PUSH 0x0
00422803  8d84248c040000            LEA EAX,[ESP + 0x48c]
0042280a  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422810  50                        PUSH EAX
00422811  51                        PUSH ECX
00422812  e879eafdff                CALL FUN_00401290  ; FUN_00401290
00422817  83c448                    ADD ESP,0x48
0042281a  eb30                      JMP LAB_0042284c
LAB_0042281c:
0042281c  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00422822  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
00422826  8b4c244c                  MOV ECX,dword ptr [ESP + 0x4c]
0042282a  52                        PUSH EDX
0042282b  6a00                      PUSH 0x0
0042282d  6a00                      PUSH 0x0
0042282f  6aff                      PUSH -0x1
00422831  8d54013d                  LEA EDX,[ECX + EAX*0x1 + 0x3d]
00422835  8b0d8cf84400              MOV ECX,dword ptr [DAT_0044f88c]  ; DAT_0044f88c
0042283b  52                        PUSH EDX
0042283c  6896000000                PUSH 0x96
00422841  e8cac70100                CALL FUN_0043f010  ; FUN_0043f010
00422846  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
LAB_0042284c:
0042284c  8b0dbc0b4500              MOV ECX,dword ptr [DAT_00450bbc]  ; DAT_00450bbc
00422852  83c10f                    ADD ECX,0xf
00422855  b889888888                MOV EAX,0x88888889
0042285a  f7e9                      IMUL ECX
0042285c  03d1                      ADD EDX,ECX
0042285e  c1fa04                    SAR EDX,0x4
00422861  8bca                      MOV ECX,EDX
00422863  c1e91f                    SHR ECX,0x1f
00422866  03ca                      ADD ECX,EDX
00422868  81f9100e0000              CMP ECX,0xe10
0042286e  7d36                      JGE LAB_004228a6
00422870  b889888888                MOV EAX,0x88888889
00422875  f7e9                      IMUL ECX
00422877  03d1                      ADD EDX,ECX
00422879  c1fa05                    SAR EDX,0x5
0042287c  8bc2                      MOV EAX,EDX
0042287e  c1e81f                    SHR EAX,0x1f
00422881  03c2                      ADD EAX,EDX
00422883  8bd0                      MOV EDX,EAX
00422885  c1e204                    SHL EDX,0x4
00422888  2bd0                      SUB EDX,EAX
0042288a  03d2                      ADD EDX,EDX
0042288c  03d2                      ADD EDX,EDX
0042288e  2bca                      SUB ECX,EDX
00422890  51                        PUSH ECX
00422891  50                        PUSH EAX
00422892  8d842454040000            LEA EAX,[ESP + 0x454]
00422899  6884914400                PUSH s_%02d_:_%02d_00449184  ; s_%02d_:_%02d_00449184, str="%02d : %02d"
0042289e  50                        PUSH EAX
0042289f  ffd7                      CALL EDI
004228a1  83c410                    ADD ESP,0x10
004228a4  eb3c                      JMP LAB_004228e2
LAB_004228a6:
004228a6  b8c5b3a291                MOV EAX,0x91a2b3c5
004228ab  f7e9                      IMUL ECX
004228ad  03d1                      ADD EDX,ECX
004228af  c1fa0b                    SAR EDX,0xb
004228b2  8bf2                      MOV ESI,EDX
004228b4  c1ee1f                    SHR ESI,0x1f
004228b7  03f2                      ADD ESI,EDX
004228b9  8bd6                      MOV EDX,ESI
004228bb  69d2100e0000              IMUL EDX,EDX,0xe10
004228c1  2bca                      SUB ECX,EDX
004228c3  8bc1                      MOV EAX,ECX
004228c5  99                        CDQ
004228c6  b93c000000                MOV ECX,0x3c
004228cb  f7f9                      IDIV ECX
004228cd  52                        PUSH EDX
004228ce  50                        PUSH EAX
004228cf  56                        PUSH ESI
004228d0  8d942458040000            LEA EDX,[ESP + 0x458]
004228d7  6870914400                PUSH s_%02d_:_%02d_:_%02d_00449170  ; s_%02d_:_%02d_:_%02d_00449170, str="%02d : %02d : %02d"
004228dc  52                        PUSH EDX
004228dd  ffd7                      CALL EDI
004228df  83c414                    ADD ESP,0x14
LAB_004228e2:
004228e2  833d6011450004            CMP dword ptr [DAT_00451160],0x4  ; DAT_00451160
004228e9  752a                      JNZ LAB_00422915
004228eb  8b44244c                  MOV EAX,dword ptr [ESP + 0x4c]
004228ef  8b4c2434                  MOV ECX,dword ptr [ESP + 0x34]
004228f3  8d540870                  LEA EDX,[EAX + ECX*0x1 + 0x70]
004228f7  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004228fd  52                        PUSH EDX
004228fe  6844020000                PUSH 0x244
00422903  68ffffff00                PUSH 0xffffff
00422908  6a00                      PUSH 0x0
0042290a  8d84245c040000            LEA EAX,[ESP + 0x45c]
00422911  50                        PUSH EAX
00422912  51                        PUSH ECX
00422913  eb27                      JMP LAB_0042293c
LAB_00422915:
00422915  8b54244c                  MOV EDX,dword ptr [ESP + 0x4c]
00422919  8b442434                  MOV EAX,dword ptr [ESP + 0x34]
0042291d  8d4c0243                  LEA ECX,[EDX + EAX*0x1 + 0x43]
00422921  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00422926  51                        PUSH ECX
00422927  6844020000                PUSH 0x244
0042292c  68ffffff00                PUSH 0xffffff
00422931  6a00                      PUSH 0x0
00422933  8d94245c040000            LEA EDX,[ESP + 0x45c]
0042293a  52                        PUSH EDX
0042293b  50                        PUSH EAX
LAB_0042293c:
0042293c  e84fe9fdff                CALL FUN_00401290  ; FUN_00401290
00422941  83c418                    ADD ESP,0x18
LAB_00422944:
00422944  833d840b450000            CMP dword ptr [DAT_00450b84],0x0  ; DAT_00450b84
0042294b  7447                      JZ LAB_00422994
0042294d  8b4c2468                  MOV ECX,dword ptr [ESP + 0x68]
00422951  51                        PUSH ECX
LAB_00422952:
00422952  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00422958  6a00                      PUSH 0x0
0042295a  6a00                      PUSH 0x0
0042295c  6a18                      PUSH 0x18
0042295e  6816020000                PUSH 0x216
00422963  6a43                      PUSH 0x43
00422965  e8a6c60100                CALL FUN_0043f010  ; FUN_0043f010
0042296a  833d30d0440000            CMP dword ptr [DAT_0044d030],0x0  ; DAT_0044d030
00422971  7421                      JZ LAB_00422994
00422973  8b15bc0b4500              MOV EDX,dword ptr [DAT_00450bbc]  ; DAT_00450bbc
00422979  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
0042297e  8b8844010000              MOV ECX,dword ptr [EAX + 0x144]
00422984  52                        PUSH EDX
00422985  8b1560114500              MOV EDX,dword ptr [DAT_00451160]  ; DAT_00451160
0042298b  51                        PUSH ECX
0042298c  52                        PUSH EDX
0042298d  8bcb                      MOV ECX,EBX
0042298f  e8fc89ffff                CALL FUN_0041b390  ; FUN_0041b390
LAB_00422994:
00422994  a1840b4500                MOV EAX,[DAT_00450b84]  ; DAT_00450b84
00422999  8b0d60114500              MOV ECX,dword ptr [DAT_00451160]  ; DAT_00451160
0042299f  50                        PUSH EAX
004229a0  51                        PUSH ECX
004229a1  8bcb                      MOV ECX,EBX
004229a3  e88887ffff                CALL FUN_0041b130  ; FUN_0041b130
004229a8  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004229ae  52                        PUSH EDX
004229af  e8ecfefdff                CALL FUN_004028a0  ; FUN_004028a0
004229b4  a148834500                MOV EAX,[DAT_00458348]  ; DAT_00458348
004229b9  50                        PUSH EAX
004229ba  e881bf0100                CALL FUN_0043e940  ; FUN_0043e940
004229bf  83c408                    ADD ESP,0x8
004229c2  e89974ffff                CALL FUN_00419e60  ; FUN_00419e60
004229c7  e9c9000000                JMP LAB_00422a95
LAB_004229cc:
004229cc  8b4c2468                  MOV ECX,dword ptr [ESP + local_5dc]
004229d0  6860114500                PUSH DAT_00451160  ; DAT_00451160
004229d5  6820d04400                PUSH DAT_0044d020  ; DAT_0044d020
004229da  51                        PUSH ECX
004229db  8bcb                      MOV ECX,EBX
004229dd  e84e6d0000                CALL FUN_00429730  ; FUN_00429730
004229e2  833d58d0440000            CMP dword ptr [DAT_0044d058],0x0  ; DAT_0044d058
004229e9  7e71                      JLE LAB_00422a5c
004229eb  803daff1440000            CMP byte ptr [DAT_0044f1af],0x0  ; DAT_0044f1af
004229f2  7e68                      JLE LAB_00422a5c
004229f4  6a00                      PUSH 0x0
004229f6  6826020000                PUSH 0x226
004229fb  681a030000                PUSH 0x31a
00422a00  6a00                      PUSH 0x0
00422a02  6a00                      PUSH 0x0
00422a04  e85727ffff                CALL FUN_00415160  ; FUN_00415160
00422a09  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00422a0f  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00422a15  83c414                    ADD ESP,0x14
00422a18  52                        PUSH EDX
00422a19  6a00                      PUSH 0x0
00422a1b  6a00                      PUSH 0x0
00422a1d  6a00                      PUSH 0x0
00422a1f  68dd000000                PUSH 0xdd
00422a24  68e6000000                PUSH 0xe6
00422a29  e8e2c50100                CALL FUN_0043f010  ; FUN_0043f010
00422a2e  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00422a33  6827010000                PUSH 0x127
00422a38  680f010000                PUSH 0x10f
00422a3d  685a77d800                PUSH 0xd8775a
00422a42  6812256500                PUSH Rsrc_Bitmap_MENU_CLIP5_404.ImageData[51446]  ; Rsrc_Bitmap_MENU_CLIP5_404.ImageData[51446]
00422a47  6858914400                PUSH s_Waiting_for_opponent..._00449158  ; s_Waiting_for_opponent..._00449158, str="Waiting for opponent..."
00422a4c  50                        PUSH EAX
00422a4d  e83ee8fdff                CALL FUN_00401290  ; FUN_00401290
00422a52  83c418                    ADD ESP,0x18
00422a55  832d58d0440001            SUB dword ptr [DAT_0044d058],0x1  ; DAT_0044d058
LAB_00422a5c:
00422a5c  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00422a62  51                        PUSH ECX
00422a63  e838fefdff                CALL FUN_004028a0  ; FUN_004028a0
00422a68  8b1548834500              MOV EDX,dword ptr [DAT_00458348]  ; DAT_00458348
00422a6e  52                        PUSH EDX
00422a6f  e8ccbe0100                CALL FUN_0043e940  ; FUN_0043e940
00422a74  83c408                    ADD ESP,0x8
00422a77  833d20d0440000            CMP dword ptr [DAT_0044d020],0x0  ; DAT_0044d020
00422a7e  7515                      JNZ LAB_00422a95
00422a80  c7055811450000000000      MOV dword ptr [DAT_00451158],0x0  ; DAT_00451158
00422a8a  ff1550724400              CALL dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
00422a90  a354114500                MOV [DAT_00451154],EAX  ; DAT_00451154
LAB_00422a95:
00422a95  8b8c24f8050000            MOV ECX,dword ptr [ESP + local_4c]
00422a9c  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
00422aa3  59                        POP ECX
00422aa4  5f                        POP EDI
00422aa5  5e                        POP ESI
00422aa6  5b                        POP EBX
00422aa7  8b8c24b0050000            MOV ECX,dword ptr [ESP + local_84]
00422aae  33cc                      XOR ECX,ESP
00422ab0  e8fd250200                CALL __security_check_cookie  ; __security_check_cookie
00422ab5  8be5                      MOV ESP,EBP
00422ab7  5d                        POP EBP
00422ab8  c20400                    RET 0x4
