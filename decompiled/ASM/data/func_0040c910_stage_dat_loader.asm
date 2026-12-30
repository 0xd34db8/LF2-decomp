; Function: stage_dat_loader (FUN_0040c910)
; Entry: 0x0040c910
; Size: 1926 bytes

FUN_0040c910:
0040c910  55                        PUSH EBP
0040c911  8bec                      MOV EBP,ESP
0040c913  83e4f8                    AND ESP,0xfffffff8
0040c916  81ecec000000              SUB ESP,0xec
0040c91c  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0040c921  33c4                      XOR EAX,ESP
0040c923  898424e8000000            MOV dword ptr [ESP + local_c],EAX
0040c92a  53                        PUSH EBX
0040c92b  56                        PUSH ESI
0040c92c  57                        PUSH EDI
0040c92d  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
0040c932  68e07b4400                PUSH s_data\stage.dat_00447be0  ; s_data\stage.dat_00447be0, str="data\\stage.dat"
0040c937  8bd9                      MOV EBX,ECX
0040c939  e8f2800000                CALL FUN_00414a30  ; FUN_00414a30
0040c93e  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0040c943  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
0040c948  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040c94e  8bf0                      MOV ESI,EAX
0040c950  83c410                    ADD ESP,0x10
0040c953  89742414                  MOV dword ptr [ESP + local_ec],ESI
0040c957  8d83d0070000              LEA EAX,[EBX + 0x7d0]
0040c95d  b93c000000                MOV ECX,0x3c
LAB_0040c962:
0040c962  c700ffffffff              MOV dword ptr [EAX],0xffffffff
0040c968  05089b1400                ADD EAX,0x149b08
0040c96d  83e901                    SUB ECX,0x1
0040c970  75f0                      JNZ LAB_0040c962
0040c972  56                        PUSH ESI
0040c973  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0040c979  83c404                    ADD ESP,0x4
0040c97c  85c0                      TEST EAX,EAX
0040c97e  0f85d8060000              JNZ LAB_0040d05c
LAB_0040c984:
0040c984  8d442428                  LEA EAX,[ESP + 0x28]
0040c988  50                        PUSH EAX
0040c989  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c98e  56                        PUSH ESI
0040c98f  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c995  83c40c                    ADD ESP,0xc
0040c998  bfd87b4400                MOV EDI,s_<stage>_00447bd8  ; s_<stage>_00447bd8, str="<stage>"
0040c99d  8d742428                  LEA ESI,[ESP + 0x28]
0040c9a1  b908000000                MOV ECX,0x8
0040c9a6  33d2                      XOR EDX,EDX
0040c9a8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<stage>_00447bd8, str="<stage>", s_stage>_00447bd8+1, str="stage>"
0040c9aa  0f8592060000              JNZ LAB_0040d042
LAB_0040c9b0:
0040c9b0  8b4c2414                  MOV ECX,dword ptr [ESP + local_ec]
0040c9b4  8d442428                  LEA EAX,[ESP + 0x28]
0040c9b8  50                        PUSH EAX
0040c9b9  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040c9be  51                        PUSH ECX
0040c9bf  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c9c5  83c40c                    ADD ESP,0xc
0040c9c8  bfd47b4400                MOV EDI,DAT_00447bd4  ; DAT_00447bd4, str="id:"
0040c9cd  8d742428                  LEA ESI,[ESP + 0x28]
0040c9d1  b904000000                MOV ECX,0x4
0040c9d6  33d2                      XOR EDX,EDX
0040c9d8  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447bd4, str="id:", DAT_00447bd5, str="d:"
0040c9da  0f859f010000              JNZ LAB_0040cb7f
0040c9e0  8b4c2414                  MOV ECX,dword ptr [ESP + local_ec]
0040c9e4  8d442410                  LEA EAX,[ESP + 0x10]
0040c9e8  50                        PUSH EAX
0040c9e9  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040c9ee  51                        PUSH ECX
0040c9ef  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040c9f5  d9ee                      FLDZ
0040c9f7  83c40c                    ADD ESP,0xc
0040c9fa  33f6                      XOR ESI,ESI
0040c9fc  33c9                      XOR ECX,ECX
LAB_0040c9fe:
0040c9fe  8b542410                  MOV EDX,dword ptr [ESP + local_f0]
0040ca02  69d2089b1400              IMUL EDX,EDX,0x149b08
0040ca08  03d1                      ADD EDX,ECX
0040ca0a  83c8ff                    OR EAX,0xffffffff
0040ca0d  89841ad8070000            MOV dword ptr [EDX + EBX*0x1 + 0x7d8],EAX
0040ca14  8b542410                  MOV EDX,dword ptr [ESP + local_f0]
0040ca18  69d2089b1400              IMUL EDX,EDX,0x149b08
0040ca1e  03d1                      ADD EDX,ECX
0040ca20  89841a903c0000            MOV dword ptr [EDX + EBX*0x1 + 0x3c90],EAX
0040ca27  8b442410                  MOV EAX,dword ptr [ESP + local_f0]
0040ca2b  69c0089b1400              IMUL EAX,EAX,0x149b08
0040ca31  03c1                      ADD EAX,ECX
0040ca33  c68418dc07000000          MOV byte ptr [EAX + EBX*0x1 + 0x7dc],0x0
0040ca3b  33c0                      XOR EAX,EAX
0040ca3d  8d91c0080000              LEA EDX,[ECX + 0x8c0]
LAB_0040ca43:
0040ca43  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040ca47  69ff089b1400              IMUL EDI,EDI,0x149b08
0040ca4d  03f8                      ADD EDI,EAX
0040ca4f  03f9                      ADD EDI,ECX
0040ca51  c7841fbc080000ffffffff    MOV dword ptr [EDI + EBX*0x1 + 0x8bc],0xffffffff
0040ca5c  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040ca60  69ff089b1400              IMUL EDI,EDI,0x149b08
0040ca66  03fa                      ADD EDI,EDX
0040ca68  c7041ff4010000            MOV dword ptr [EDI + EBX*0x1],0x1f4
0040ca6f  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040ca73  69ff089b1400              IMUL EDI,EDI,0x149b08
0040ca79  03f8                      ADD EDI,EAX
0040ca7b  03f9                      ADD EDI,ECX
0040ca7d  c7841fc4080000f4010000    MOV dword ptr [EDI + EBX*0x1 + 0x8c4],0x1f4
0040ca88  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040ca8c  69ff089b1400              IMUL EDI,EDI,0x149b08
0040ca92  03f8                      ADD EDI,EAX
0040ca94  03f9                      ADD EDI,ECX
0040ca96  c7841fc808000001000000    MOV dword ptr [EDI + EBX*0x1 + 0x8c8],0x1
0040caa1  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040caa5  69ff089b1400              IMUL EDI,EDI,0x149b08
0040caab  03f8                      ADD EDI,EAX
0040caad  03f9                      ADD EDI,ECX
0040caaf  89b41fcc080000            MOV dword ptr [EDI + EBX*0x1 + 0x8cc],ESI
0040cab6  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040caba  69ff089b1400              IMUL EDI,EDI,0x149b08
0040cac0  03f8                      ADD EDI,EAX
0040cac2  03f9                      ADD EDI,ECX
0040cac4  89b41fe8080000            MOV dword ptr [EDI + EBX*0x1 + 0x8e8],ESI
0040cacb  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040cacf  69ff089b1400              IMUL EDI,EDI,0x149b08
0040cad5  03f8                      ADD EDI,EAX
0040cad7  03f9                      ADD EDI,ECX
0040cad9  89b41fd0080000            MOV dword ptr [EDI + EBX*0x1 + 0x8d0],ESI
0040cae0  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040cae4  69ff089b1400              IMUL EDI,EDI,0x149b08
0040caea  03f8                      ADD EDI,EAX
0040caec  03f9                      ADD EDI,ECX
0040caee  89b41fd4080000            MOV dword ptr [EDI + EBX*0x1 + 0x8d4],ESI
0040caf5  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040caf9  69ff089b1400              IMUL EDI,EDI,0x149b08
0040caff  03f8                      ADD EDI,EAX
0040cb01  03f9                      ADD EDI,ECX
0040cb03  81c2e0000000              ADD EDX,0xe0
0040cb09  dd941fe0080000            FST double ptr [EDI + EBX*0x1 + 0x8e0]
0040cb10  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040cb14  69ff089b1400              IMUL EDI,EDI,0x149b08
0040cb1a  03f8                      ADD EDI,EAX
0040cb1c  03f9                      ADD EDI,ECX
0040cb1e  89b41fdc080000            MOV dword ptr [EDI + EBX*0x1 + 0x8dc],ESI
0040cb25  8b7c2410                  MOV EDI,dword ptr [ESP + local_f0]
0040cb29  69ff089b1400              IMUL EDI,EDI,0x149b08
0040cb2f  03f8                      ADD EDI,EAX
0040cb31  03f9                      ADD EDI,ECX
0040cb33  05e0000000                ADD EAX,0xe0
0040cb38  3d80340000                CMP EAX,0x3480
0040cb3d  c7841fd808000009000000    MOV dword ptr [EDI + EBX*0x1 + 0x8d8],0x9
0040cb48  0f8cf5feffff              JL LAB_0040ca43
0040cb4e  81c1c0340000              ADD ECX,0x34c0
0040cb54  81f9009b1400              CMP ECX,0x149b00
0040cb5a  0f8c9efeffff              JL LAB_0040c9fe
0040cb60  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cb64  ddd8                      FSTP ST0
0040cb66  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cb6c  33d2                      XOR EDX,EDX
0040cb6e  c78419d0070000ffffffff    MOV dword ptr [ECX + EBX*0x1 + 0x7d0],0xffffffff
0040cb79  89542420                  MOV dword ptr [ESP + local_e0],EDX
0040cb7d  eb04                      JMP LAB_0040cb83
LAB_0040cb7f:
0040cb7f  8b542420                  MOV EDX,dword ptr [ESP + local_e0]
LAB_0040cb83:
0040cb83  bfcc7b4400                MOV EDI,s_<phase>_00447bcc  ; s_<phase>_00447bcc, str="<phase>"
0040cb88  8d742428                  LEA ESI,[ESP + 0x28]
0040cb8c  b908000000                MOV ECX,0x8
0040cb91  33c0                      XOR EAX,EAX
0040cb93  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<phase>_00447bcc, str="<phase>", s_phase>_00447bcc+1, str="phase>"
0040cb95  0f858f040000              JNZ LAB_0040d02a
0040cb9b  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cb9f  8bc2                      MOV EAX,EDX
0040cba1  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cba7  69c0c0340000              IMUL EAX,EAX,0x34c0
0040cbad  03c8                      ADD ECX,EAX
0040cbaf  c68419dc07000000          MOV byte ptr [ECX + EBX*0x1 + 0x7dc],0x0
0040cbb7  8d4a01                    LEA ECX,[EDX + 0x1]
0040cbba  8b542410                  MOV EDX,dword ptr [ESP + local_f0]
0040cbbe  69d2089b1400              IMUL EDX,EDX,0x149b08
0040cbc4  89442418                  MOV dword ptr [ESP + local_e8],EAX
0040cbc8  05e0070000                ADD EAX,0x7e0
0040cbcd  894c2424                  MOV dword ptr [ESP + local_dc],ECX
0040cbd1  898c1ad0070000            MOV dword ptr [EDX + EBX*0x1 + 0x7d0],ECX
0040cbd8  c744241c20ffffff          MOV dword ptr [ESP + local_e4],0xffffff20
0040cbe0  89442420                  MOV dword ptr [ESP + local_e0],EAX
LAB_0040cbe4:
0040cbe4  8b4c2414                  MOV ECX,dword ptr [ESP + local_ec]
0040cbe8  8d442428                  LEA EAX,[ESP + 0x28]
0040cbec  50                        PUSH EAX
0040cbed  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040cbf2  51                        PUSH ECX
0040cbf3  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cbf9  83c40c                    ADD ESP,0xc
0040cbfc  bfc47b4400                MOV EDI,s_bound:_00447bc4  ; s_bound:_00447bc4, str="bound:"
0040cc01  8d742428                  LEA ESI,[ESP + 0x28]
0040cc05  b907000000                MOV ECX,0x7
0040cc0a  33d2                      XOR EDX,EDX
0040cc0c  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_bound:_00447bc4, str="bound:", s_ound:_00447bc4+1, str="ound:"
0040cc0e  7567                      JNZ LAB_0040cc77
0040cc10  8b442410                  MOV EAX,dword ptr [ESP + local_f0]
0040cc14  8b742418                  MOV ESI,dword ptr [ESP + local_e8]
0040cc18  69c0089b1400              IMUL EAX,EAX,0x149b08
0040cc1e  8b542414                  MOV EDX,dword ptr [ESP + local_ec]
0040cc22  03c6                      ADD EAX,ESI
0040cc24  8d8c18d8070000            LEA ECX,[EAX + EBX*0x1 + 0x7d8]
0040cc2b  51                        PUSH ECX
0040cc2c  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cc31  52                        PUSH EDX
0040cc32  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cc38  83c40c                    ADD ESP,0xc
0040cc3b  8d8ec0080000              LEA ECX,[ESI + 0x8c0]
0040cc41  ba3c000000                MOV EDX,0x3c
0040cc46  eb08                      JMP LAB_0040cc50
LAB_0040cc50:
0040cc50  8b442410                  MOV EAX,dword ptr [ESP + local_f0]
0040cc54  69c0089b1400              IMUL EAX,EAX,0x149b08
0040cc5a  8d3c06                    LEA EDI,[ESI + EAX*0x1]
0040cc5d  8bbc1fd8070000            MOV EDI,dword ptr [EDI + EBX*0x1 + 0x7d8]
0040cc64  03c1                      ADD EAX,ECX
0040cc66  83c750                    ADD EDI,0x50
0040cc69  81c1e0000000              ADD ECX,0xe0
0040cc6f  83ea01                    SUB EDX,0x1
0040cc72  893c18                    MOV dword ptr [EAX + EBX*0x1],EDI
0040cc75  75d9                      JNZ LAB_0040cc50
LAB_0040cc77:
0040cc77  bfd47b4400                MOV EDI,DAT_00447bd4  ; DAT_00447bd4, str="id:"
0040cc7c  8d742428                  LEA ESI,[ESP + 0x28]
0040cc80  b904000000                MOV ECX,0x4
0040cc85  33c0                      XOR EAX,EAX
0040cc87  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447bd4, str="id:", DAT_00447bd5, str="d:"
0040cc89  7540                      JNZ LAB_0040cccb
0040cc8b  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cc8f  8b44241c                  MOV EAX,dword ptr [ESP + local_e4]
0040cc93  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cc99  034c2418                  ADD ECX,dword ptr [ESP + local_e8]
0040cc9d  81442420e0000000          ADD dword ptr [ESP + local_e0],0xe0
0040cca5  05e0000000                ADD EAX,0xe0
0040ccaa  03c8                      ADD ECX,EAX
0040ccac  8d9419bc080000            LEA EDX,[ECX + EBX*0x1 + 0x8bc]
0040ccb3  52                        PUSH EDX
0040ccb4  89442420                  MOV dword ptr [ESP + local_e4],EAX
0040ccb8  8b442418                  MOV EAX,dword ptr [ESP + local_ec]
0040ccbc  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040ccc1  50                        PUSH EAX
0040ccc2  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040ccc8  83c40c                    ADD ESP,0xc
LAB_0040cccb:
0040cccb  bfbc7b4400                MOV EDI,DAT_00447bbc  ; DAT_00447bbc, str="music:"
0040ccd0  8d742428                  LEA ESI,[ESP + 0x28]
0040ccd4  b907000000                MOV ECX,0x7
0040ccd9  33d2                      XOR EDX,EDX
0040ccdb  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447bbc, str="music:", s_usic:_00447bbd, str="usic:"
0040ccdd  7529                      JNZ LAB_0040cd08
0040ccdf  8b442410                  MOV EAX,dword ptr [ESP + local_f0]
0040cce3  8b542414                  MOV EDX,dword ptr [ESP + local_ec]
0040cce7  69c0089b1400              IMUL EAX,EAX,0x149b08
0040cced  03442418                  ADD EAX,dword ptr [ESP + local_e8]
0040ccf1  8d8c18dc070000            LEA ECX,[EAX + EBX*0x1 + 0x7dc]
0040ccf8  51                        PUSH ECX
0040ccf9  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
0040ccfe  52                        PUSH EDX
0040ccff  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cd05  83c40c                    ADD ESP,0xc
LAB_0040cd08:
0040cd08  bfa87a4400                MOV EDI,DAT_00447aa8  ; DAT_00447aa8, str="x:"
0040cd0d  8d742428                  LEA ESI,[ESP + 0x28]
0040cd11  b903000000                MOV ECX,0x3
0040cd16  33c0                      XOR EAX,EAX
0040cd18  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa8, str="x:", DAT_00447aa9
0040cd1a  7524                      JNZ LAB_0040cd40
0040cd1c  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cd20  8b542414                  MOV EDX,dword ptr [ESP + local_ec]
0040cd24  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cd2a  034c2420                  ADD ECX,dword ptr [ESP + local_e0]
0040cd2e  03cb                      ADD ECX,EBX
0040cd30  51                        PUSH ECX
0040cd31  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cd36  52                        PUSH EDX
0040cd37  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cd3d  83c40c                    ADD ESP,0xc
LAB_0040cd40:
0040cd40  bfb87b4400                MOV EDI,DAT_00447bb8  ; DAT_00447bb8, str="hp:"
0040cd45  8d742428                  LEA ESI,[ESP + 0x28]
0040cd49  b904000000                MOV ECX,0x4
0040cd4e  33c0                      XOR EAX,EAX
0040cd50  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447bb8, str="hp:", DAT_00447bb9, str="p:"
0040cd52  752d                      JNZ LAB_0040cd81
0040cd54  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cd58  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cd5c  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cd62  034c2418                  ADD ECX,dword ptr [ESP + local_e8]
0040cd66  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040cd6a  8d9419c4080000            LEA EDX,[ECX + EBX*0x1 + 0x8c4]
0040cd71  52                        PUSH EDX
0040cd72  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cd77  50                        PUSH EAX
0040cd78  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cd7e  83c40c                    ADD ESP,0xc
LAB_0040cd81:
0040cd81  bfb07b4400                MOV EDI,s_times:_00447bb0  ; s_times:_00447bb0, str="times:"
0040cd86  8d742428                  LEA ESI,[ESP + 0x28]
0040cd8a  b907000000                MOV ECX,0x7
0040cd8f  33d2                      XOR EDX,EDX
0040cd91  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_times:_00447bb0, str="times:", s_imes:_00447bb0+1, str="imes:"
0040cd93  752d                      JNZ LAB_0040cdc2
0040cd95  8b442410                  MOV EAX,dword ptr [ESP + local_f0]
0040cd99  8b542414                  MOV EDX,dword ptr [ESP + local_ec]
0040cd9d  69c0089b1400              IMUL EAX,EAX,0x149b08
0040cda3  03442418                  ADD EAX,dword ptr [ESP + local_e8]
0040cda7  0344241c                  ADD EAX,dword ptr [ESP + local_e4]
0040cdab  8d8c18c8080000            LEA ECX,[EAX + EBX*0x1 + 0x8c8]
0040cdb2  51                        PUSH ECX
0040cdb3  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cdb8  52                        PUSH EDX
0040cdb9  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cdbf  83c40c                    ADD ESP,0xc
LAB_0040cdc2:
0040cdc2  bfa47b4400                MOV EDI,s_reserve:_00447ba4  ; s_reserve:_00447ba4, str="reserve:"
0040cdc7  8d742428                  LEA ESI,[ESP + 0x28]
0040cdcb  b909000000                MOV ECX,0x9
0040cdd0  33c0                      XOR EAX,EAX
0040cdd2  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_reserve:_00447ba4, str="reserve:", s_eserve:_00447ba4+1, str="eserve:"
0040cdd4  752d                      JNZ LAB_0040ce03
0040cdd6  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cdda  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cdde  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cde4  034c2418                  ADD ECX,dword ptr [ESP + local_e8]
0040cde8  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040cdec  8d9419cc080000            LEA EDX,[ECX + EBX*0x1 + 0x8cc]
0040cdf3  52                        PUSH EDX
0040cdf4  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cdf9  50                        PUSH EAX
0040cdfa  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040ce00  83c40c                    ADD ESP,0xc
LAB_0040ce03:
0040ce03  8b442418                  MOV EAX,dword ptr [ESP + local_e8]
0040ce07  bf9c7b4400                MOV EDI,DAT_00447b9c  ; DAT_00447b9c, str="<boss>"
0040ce0c  8d742428                  LEA ESI,[ESP + 0x28]
0040ce10  b907000000                MOV ECX,0x7
0040ce15  33d2                      XOR EDX,EDX
0040ce17  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447b9c, str="<boss>", s_boss>_00447b9d, str="boss>"
0040ce19  751b                      JNZ LAB_0040ce36
0040ce1b  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040ce1f  69c9089b1400              IMUL ECX,ECX,0x149b08
0040ce25  03c8                      ADD ECX,EAX
0040ce27  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040ce2b  c78419e808000002000000    MOV dword ptr [ECX + EBX*0x1 + 0x8e8],0x2
LAB_0040ce36:
0040ce36  bf947b4400                MOV EDI,DAT_00447b94  ; DAT_00447b94, str="join:"
0040ce3b  8d742428                  LEA ESI,[ESP + 0x28]
0040ce3f  b906000000                MOV ECX,0x6
0040ce44  33d2                      XOR EDX,EDX
0040ce46  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447b94, str="join:", DAT_00447b95, str="oin:"
0040ce48  752f                      JNZ LAB_0040ce79
0040ce4a  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040ce4e  69c9089b1400              IMUL ECX,ECX,0x149b08
0040ce54  03c8                      ADD ECX,EAX
0040ce56  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040ce5a  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040ce5e  8d9419d0080000            LEA EDX,[ECX + EBX*0x1 + 0x8d0]
0040ce65  52                        PUSH EDX
0040ce66  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040ce6b  50                        PUSH EAX
0040ce6c  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040ce72  8b442424                  MOV EAX,dword ptr [ESP + local_e8]
0040ce76  83c40c                    ADD ESP,0xc
LAB_0040ce79:
0040ce79  bf847b4400                MOV EDI,s_join_reserve:_00447b84  ; s_join_reserve:_00447b84, str="join_reserve:"
0040ce7e  8d742428                  LEA ESI,[ESP + 0x28]
0040ce82  b90e000000                MOV ECX,0xe
0040ce87  33d2                      XOR EDX,EDX
0040ce89  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_join_reserve:_00447b84, str="join_reserve:", s_oin_reserve:_00447b84+1, str="oin_reserve:"
0040ce8b  752f                      JNZ LAB_0040cebc
0040ce8d  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040ce91  69c9089b1400              IMUL ECX,ECX,0x149b08
0040ce97  03c8                      ADD ECX,EAX
0040ce99  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040ce9d  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cea1  8d9419d4080000            LEA EDX,[ECX + EBX*0x1 + 0x8d4]
0040cea8  52                        PUSH EDX
0040cea9  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040ceae  50                        PUSH EAX
0040ceaf  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040ceb5  8b442424                  MOV EAX,dword ptr [ESP + local_e8]
0040ceb9  83c40c                    ADD ESP,0xc
LAB_0040cebc:
0040cebc  bf787b4400                MOV EDI,s_<soldier>_00447b78  ; s_<soldier>_00447b78, str="<soldier>"
0040cec1  8d742428                  LEA ESI,[ESP + 0x28]
0040cec5  b90a000000                MOV ECX,0xa
0040ceca  33d2                      XOR EDX,EDX
0040cecc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<soldier>_00447b78, str="<soldier>", s_soldier>_00447b78+1, str="soldier>"
0040cece  7536                      JNZ LAB_0040cf06
0040ced0  8b542410                  MOV EDX,dword ptr [ESP + local_f0]
0040ced4  8b4c241c                  MOV ECX,dword ptr [ESP + local_e4]
0040ced8  69d2089b1400              IMUL EDX,EDX,0x149b08
0040cede  03d0                      ADD EDX,EAX
0040cee0  03d1                      ADD EDX,ECX
0040cee2  c7841ae808000001000000    MOV dword ptr [EDX + EBX*0x1 + 0x8e8],0x1
0040ceed  8b542410                  MOV EDX,dword ptr [ESP + local_f0]
0040cef1  69d2089b1400              IMUL EDX,EDX,0x149b08
0040cef7  03d0                      ADD EDX,EAX
0040cef9  03d1                      ADD EDX,ECX
0040cefb  c7841ac808000032000000    MOV dword ptr [EDX + EBX*0x1 + 0x8c8],0x32
LAB_0040cf06:
0040cf06  bf607b4400                MOV EDI,s_when_clear_goto_phase:_00447b60  ; s_when_clear_goto_phase:_00447b60, str="when_clear_goto_phase:"
0040cf0b  8d742428                  LEA ESI,[ESP + 0x28]
0040cf0f  b917000000                MOV ECX,0x17
0040cf14  33d2                      XOR EDX,EDX
0040cf16  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_when_clear_goto_phase:_00447b60, str="when_clear_goto_phase:", s_hen_clear_goto_phase:_00447b60+1, str="hen_clear_goto_phase:"
0040cf18  752b                      JNZ LAB_0040cf45
0040cf1a  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cf1e  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cf24  03c8                      ADD ECX,EAX
0040cf26  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cf2a  8d9419903c0000            LEA EDX,[ECX + EBX*0x1 + 0x3c90]
0040cf31  52                        PUSH EDX
0040cf32  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cf37  50                        PUSH EAX
0040cf38  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cf3e  8b442424                  MOV EAX,dword ptr [ESP + local_e8]
0040cf42  83c40c                    ADD ESP,0xc
LAB_0040cf45:
0040cf45  bf587b4400                MOV EDI,s_ratio:_00447b58  ; s_ratio:_00447b58, str="ratio:"
0040cf4a  8d742428                  LEA ESI,[ESP + 0x28]
0040cf4e  b907000000                MOV ECX,0x7
0040cf53  33d2                      XOR EDX,EDX
0040cf55  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_ratio:_00447b58, str="ratio:", s_atio:_00447b58+1, str="atio:"
0040cf57  752f                      JNZ LAB_0040cf88
0040cf59  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cf5d  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cf63  03c8                      ADD ECX,EAX
0040cf65  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040cf69  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cf6d  8d9419e0080000            LEA EDX,[ECX + EBX*0x1 + 0x8e0]
0040cf74  52                        PUSH EDX
0040cf75  68547b4400                PUSH DAT_00447b54  ; DAT_00447b54, str="%lf"
0040cf7a  50                        PUSH EAX
0040cf7b  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cf81  8b442424                  MOV EAX,dword ptr [ESP + local_e8]
0040cf85  83c40c                    ADD ESP,0xc
LAB_0040cf88:
0040cf88  bfa47a4400                MOV EDI,DAT_00447aa4  ; DAT_00447aa4, str="y:"
0040cf8d  8d742428                  LEA ESI,[ESP + 0x28]
0040cf91  b903000000                MOV ECX,0x3
0040cf96  33d2                      XOR EDX,EDX
0040cf98  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447aa4, str="y:", DAT_00447aa5
0040cf9a  752f                      JNZ LAB_0040cfcb
0040cf9c  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cfa0  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cfa6  03c8                      ADD ECX,EAX
0040cfa8  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040cfac  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cfb0  8d9419dc080000            LEA EDX,[ECX + EBX*0x1 + 0x8dc]
0040cfb7  52                        PUSH EDX
0040cfb8  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040cfbd  50                        PUSH EAX
0040cfbe  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040cfc4  8b442424                  MOV EAX,dword ptr [ESP + local_e8]
0040cfc8  83c40c                    ADD ESP,0xc
LAB_0040cfcb:
0040cfcb  bf4c7b4400                MOV EDI,DAT_00447b4c  ; DAT_00447b4c, str="act:"
0040cfd0  8d742428                  LEA ESI,[ESP + 0x28]
0040cfd4  b905000000                MOV ECX,0x5
0040cfd9  33d2                      XOR EDX,EDX
0040cfdb  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00447b4c, str="act:", DAT_00447b4d, str="ct:"
0040cfdd  752b                      JNZ LAB_0040d00a
0040cfdf  8b4c2410                  MOV ECX,dword ptr [ESP + local_f0]
0040cfe3  69c9089b1400              IMUL ECX,ECX,0x149b08
0040cfe9  03c8                      ADD ECX,EAX
0040cfeb  034c241c                  ADD ECX,dword ptr [ESP + local_e4]
0040cfef  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040cff3  8d9419d8080000            LEA EDX,[ECX + EBX*0x1 + 0x8d8]
0040cffa  52                        PUSH EDX
0040cffb  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0040d000  50                        PUSH EAX
0040d001  ff1588714400              CALL dword ptr [PTR_fscanf_00447188]  ; PTR_fscanf_00447188
0040d007  83c40c                    ADD ESP,0xc
LAB_0040d00a:
0040d00a  bf407b4400                MOV EDI,s_<phase_end>_00447b40  ; s_<phase_end>_00447b40, str="<phase_end>"
0040d00f  8d742428                  LEA ESI,[ESP + 0x28]
0040d013  b90c000000                MOV ECX,0xc
0040d018  33d2                      XOR EDX,EDX
0040d01a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<phase_end>_00447b40, str="<phase_end>", s_phase_end>_00447b40+1, str="phase_end>"
0040d01c  0f85c2fbffff              JNZ LAB_0040cbe4
0040d022  8b442424                  MOV EAX,dword ptr [ESP + local_dc]
0040d026  89442420                  MOV dword ptr [ESP + local_e0],EAX
LAB_0040d02a:
0040d02a  bf347b4400                MOV EDI,s_<stage_end>_00447b34  ; s_<stage_end>_00447b34, str="<stage_end>"
0040d02f  8d742428                  LEA ESI,[ESP + 0x28]
0040d033  b90c000000                MOV ECX,0xc
0040d038  33d2                      XOR EDX,EDX
0040d03a  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_<stage_end>_00447b34, str="<stage_end>", s_stage_end>_00447b34+1, str="stage_end>"
0040d03c  0f856ef9ffff              JNZ LAB_0040c9b0
LAB_0040d042:
0040d042  8b442414                  MOV EAX,dword ptr [ESP + local_ec]
0040d046  50                        PUSH EAX
0040d047  ff158c714400              CALL dword ptr [PTR_feof_0044718c]  ; PTR_feof_0044718c
0040d04d  8b742418                  MOV ESI,dword ptr [ESP + local_ec]
0040d051  83c404                    ADD ESP,0x4
0040d054  85c0                      TEST EAX,EAX
0040d056  0f8428f9ffff              JZ LAB_0040c984
LAB_0040d05c:
0040d05c  8b3d84714400              MOV EDI,dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0040d062  56                        PUSH ESI
0040d063  ffd7                      CALL EDI
0040d065  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0040d06a  681c7b4400                PUSH s_data\temporary.txt_00447b1c  ; s_data\temporary.txt_00447b1c, str="data\\temporary.txt"
0040d06f  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040d075  8bf0                      MOV ESI,EAX
0040d077  68587a4400                PUSH s_Do_not_erase_this_file._00447a57+1  ; s_Do_not_erase_this_file._00447a57+1, str="Do not erase this file."
0040d07c  56                        PUSH ESI
0040d07d  ff1580714400              CALL dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0040d083  56                        PUSH ESI
0040d084  ffd7                      CALL EDI
0040d086  8b8c240c010000            MOV ECX,dword ptr [ESP + local_c]
0040d08d  83c418                    ADD ESP,0x18
0040d090  5f                        POP EDI
0040d091  5e                        POP ESI
0040d092  5b                        POP EBX
0040d093  33cc                      XOR ECX,ESP
0040d095  e818800300                CALL __security_check_cookie  ; __security_check_cookie
0040d09a  8be5                      MOV ESP,EBP
0040d09c  5d                        POP EBP
0040d09d  c3                        RET
