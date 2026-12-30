; Function: save_dat (FUN_0040d0a0)
; Entry: 0x0040d0a0
; Size: 2177 bytes

FUN_0040d0a0:
0040d0a0  83ec10                    SUB ESP,0x10
0040d0a3  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040d0a7  53                        PUSH EBX
0040d0a8  55                        PUSH EBP
0040d0a9  56                        PUSH ESI
0040d0aa  57                        PUSH EDI
0040d0ab  8bd9                      MOV EBX,ECX
0040d0ad  68707a4400                PUSH DAT_00447a70  ; DAT_00447a70
0040d0b2  50                        PUSH EAX
0040d0b3  895c2420                  MOV dword ptr [ESP + local_8],EBX
0040d0b7  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0040d0bd  8b3d80714400              MOV EDI,dword ptr [PTR_fprintf_00447180]  ; PTR_fprintf_00447180
0040d0c3  8bf0                      MOV ESI,EAX
0040d0c5  68d8824400                PUSH s_<bmp_begin>_004482d8  ; s_<bmp_begin>_004482d8, str="<bmp_begin>\n"
0040d0ca  56                        PUSH ESI
0040d0cb  ffd7                      CALL EDI
0040d0cd  83c410                    ADD ESP,0x10
0040d0d0  83bbf806000000            CMP dword ptr [EBX + 0x6f8],0x0
0040d0d7  7530                      JNZ LAB_0040d109
0040d0d9  8d8b24530200              LEA ECX,[EBX + 0x25324]
0040d0df  51                        PUSH ECX
0040d0e0  68cc824400                PUSH s_name:_%s_004482cc  ; s_name:_%s_004482cc, str="name: %s\n"
0040d0e5  56                        PUSH ESI
0040d0e6  ffd7                      CALL EDI
0040d0e8  8d9300070000              LEA EDX,[EBX + 0x700]
0040d0ee  52                        PUSH EDX
0040d0ef  68c0824400                PUSH s_head:_%s_004482c0  ; s_head:_%s_004482c0, str="head: %s\n"
0040d0f4  56                        PUSH ESI
0040d0f5  ffd7                      CALL EDI
0040d0f7  8d832c070000              LEA EAX,[EBX + 0x72c]
0040d0fd  50                        PUSH EAX
0040d0fe  68b4824400                PUSH s_small:_%s_004482b4  ; s_small:_%s_004482b4, str="small: %s\n"
0040d103  56                        PUSH ESI
0040d104  ffd7                      CALL EDI
0040d106  83c424                    ADD ESP,0x24
LAB_0040d109:
0040d109  83bb9804000000            CMP dword ptr [EBX + 0x498],0x0
0040d110  c744242400000000          MOV dword ptr [ESP + Stack[0x4]],0x0
0040d118  7e60                      JLE LAB_0040d17a
0040d11a  8d8b9c040000              LEA ECX,[EBX + 0x49c]
0040d120  8dabcc060000              LEA EBP,[EBX + 0x6cc]
0040d126  894c2410                  MOV dword ptr [ESP + local_10],ECX
0040d12a  8d9b00000000              LEA EBX,[EBX]
LAB_0040d130:
0040d130  8b4d00                    MOV ECX,dword ptr [EBP]
0040d133  8b45d8                    MOV EAX,dword ptr [EBP + -0x28]
0040d136  8b55b0                    MOV EDX,dword ptr [EBP + -0x50]
0040d139  51                        PUSH ECX
0040d13a  50                        PUSH EAX
0040d13b  0fafc1                    IMUL EAX,ECX
0040d13e  8b8d60ffffff              MOV ECX,dword ptr [EBP + 0xffffff60]
0040d144  52                        PUSH EDX
0040d145  8b5588                    MOV EDX,dword ptr [EBP + -0x78]
0040d148  52                        PUSH EDX
0040d149  8b542420                  MOV EDX,dword ptr [ESP + local_10]
0040d14d  52                        PUSH EDX
0040d14e  8d4408ff                  LEA EAX,[EAX + ECX*0x1 + -0x1]
0040d152  50                        PUSH EAX
0040d153  51                        PUSH ECX
0040d154  6880824400                PUSH s_file(%d-%d):_%s_w:_%d_h:_%d_row:_00448280  ; s_file(%d-%d):_%s_w:_%d_h:_%d_row:_00448280, str="file(%d-%d): %s  w: %d  h: %d  row: %d  col: %d\n"
0040d159  56                        PUSH ESI
0040d15a  ffd7                      CALL EDI
0040d15c  8b442448                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040d160  8344243428                ADD dword ptr [ESP + local_10],0x28
0040d165  83c001                    ADD EAX,0x1
0040d168  83c424                    ADD ESP,0x24
0040d16b  83c504                    ADD EBP,0x4
0040d16e  3b8398040000              CMP EAX,dword ptr [EBX + 0x498]
0040d174  89442424                  MOV dword ptr [ESP + Stack[0x4]],EAX
0040d178  7cb6                      JL LAB_0040d130
LAB_0040d17a:
0040d17a  8b0b                      MOV ECX,dword ptr [EBX]
0040d17c  51                        PUSH ECX
0040d17d  6868824400                PUSH s_walking_frame_rate_%d_00448268  ; s_walking_frame_rate_%d_00448268, str="walking_frame_rate %d\n"
0040d182  56                        PUSH ESI
0040d183  ffd7                      CALL EDI
0040d185  dd4308                    FLD double ptr [EBX + 0x8]
0040d188  83c404                    ADD ESP,0x4
0040d18b  dd1c24                    FSTP double ptr [ESP]
0040d18e  6854824400                PUSH s_walking_speed_%lf_00448254  ; s_walking_speed_%lf_00448254, str="walking_speed %lf\n"
0040d193  56                        PUSH ESI
0040d194  ffd7                      CALL EDI
0040d196  dd4310                    FLD double ptr [EBX + 0x10]
0040d199  83c408                    ADD ESP,0x8
0040d19c  dd1c24                    FSTP double ptr [ESP]
0040d19f  6840824400                PUSH s_walking_speedz_%lf_00448240  ; s_walking_speedz_%lf_00448240, str="walking_speedz %lf\n"
0040d1a4  56                        PUSH ESI
0040d1a5  ffd7                      CALL EDI
0040d1a7  8b5318                    MOV EDX,dword ptr [EBX + 0x18]
0040d1aa  52                        PUSH EDX
0040d1ab  6828824400                PUSH s_running_frame_rate_%d_00448228  ; s_running_frame_rate_%d_00448228, str="running_frame_rate %d\n"
0040d1b0  56                        PUSH ESI
0040d1b1  ffd7                      CALL EDI
0040d1b3  dd4320                    FLD double ptr [EBX + 0x20]
0040d1b6  83c414                    ADD ESP,0x14
0040d1b9  dd1c24                    FSTP double ptr [ESP]
0040d1bc  6814824400                PUSH s_running_speed_%lf_00448214  ; s_running_speed_%lf_00448214, str="running_speed %lf\n"
0040d1c1  56                        PUSH ESI
0040d1c2  ffd7                      CALL EDI
0040d1c4  dd4328                    FLD double ptr [EBX + 0x28]
0040d1c7  83c408                    ADD ESP,0x8
0040d1ca  dd1c24                    FSTP double ptr [ESP]
0040d1cd  6800824400                PUSH s_running_speedz_%lf_00448200  ; s_running_speedz_%lf_00448200, str="running_speedz %lf\n"
0040d1d2  56                        PUSH ESI
0040d1d3  ffd7                      CALL EDI
0040d1d5  dd4330                    FLD double ptr [EBX + 0x30]
0040d1d8  83c408                    ADD ESP,0x8
0040d1db  dd1c24                    FSTP double ptr [ESP]
0040d1de  68e4814400                PUSH s_heavy_walking_speed_%lf_004481e4  ; s_heavy_walking_speed_%lf_004481e4, str="heavy_walking_speed %lf\n"
0040d1e3  56                        PUSH ESI
0040d1e4  ffd7                      CALL EDI
0040d1e6  dd4338                    FLD double ptr [EBX + 0x38]
0040d1e9  83c408                    ADD ESP,0x8
0040d1ec  dd1c24                    FSTP double ptr [ESP]
0040d1ef  68c8814400                PUSH s_heavy_walking_speedz_%lf_004481c8  ; s_heavy_walking_speedz_%lf_004481c8, str="heavy_walking_speedz %lf\n"
0040d1f4  56                        PUSH ESI
0040d1f5  ffd7                      CALL EDI
0040d1f7  dd4340                    FLD double ptr [EBX + 0x40]
0040d1fa  83c408                    ADD ESP,0x8
0040d1fd  dd1c24                    FSTP double ptr [ESP]
0040d200  68ac814400                PUSH s_heavy_running_speed_%lf_004481ac  ; s_heavy_running_speed_%lf_004481ac, str="heavy_running_speed %lf\n"
0040d205  56                        PUSH ESI
0040d206  ffd7                      CALL EDI
0040d208  dd4348                    FLD double ptr [EBX + 0x48]
0040d20b  83c408                    ADD ESP,0x8
0040d20e  dd1c24                    FSTP double ptr [ESP]
0040d211  6890814400                PUSH s_heavy_running_speedz_%lf_00448190  ; s_heavy_running_speedz_%lf_00448190, str="heavy_running_speedz %lf\n"
0040d216  56                        PUSH ESI
0040d217  ffd7                      CALL EDI
0040d219  dd4350                    FLD double ptr [EBX + 0x50]
0040d21c  83c408                    ADD ESP,0x8
0040d21f  dd1c24                    FSTP double ptr [ESP]
0040d222  687c814400                PUSH s_jump_height_%lf_0044817c  ; s_jump_height_%lf_0044817c, str="jump_height %lf\n"
0040d227  56                        PUSH ESI
0040d228  ffd7                      CALL EDI
0040d22a  dd4358                    FLD double ptr [EBX + 0x58]
0040d22d  83c408                    ADD ESP,0x8
0040d230  dd1c24                    FSTP double ptr [ESP]
0040d233  6868814400                PUSH s_jump_distance_%lf_00448168  ; s_jump_distance_%lf_00448168, str="jump_distance %lf\n"
0040d238  56                        PUSH ESI
0040d239  ffd7                      CALL EDI
0040d23b  dd4360                    FLD double ptr [EBX + 0x60]
0040d23e  83c408                    ADD ESP,0x8
0040d241  dd1c24                    FSTP double ptr [ESP]
0040d244  6854814400                PUSH s_jump_distancez_%lf_00448154  ; s_jump_distancez_%lf_00448154, str="jump_distancez %lf\n"
0040d249  56                        PUSH ESI
0040d24a  ffd7                      CALL EDI
0040d24c  dd4368                    FLD double ptr [EBX + 0x68]
0040d24f  83c408                    ADD ESP,0x8
0040d252  dd1c24                    FSTP double ptr [ESP]
0040d255  6840814400                PUSH s_dash_height_%lf_00448140  ; s_dash_height_%lf_00448140, str="dash_height %lf\n"
0040d25a  56                        PUSH ESI
0040d25b  ffd7                      CALL EDI
0040d25d  dd4370                    FLD double ptr [EBX + 0x70]
0040d260  83c408                    ADD ESP,0x8
0040d263  dd1c24                    FSTP double ptr [ESP]
0040d266  682c814400                PUSH s_dash_distance_%lf_0044812c  ; s_dash_distance_%lf_0044812c, str="dash_distance %lf\n"
0040d26b  56                        PUSH ESI
0040d26c  ffd7                      CALL EDI
0040d26e  dd4378                    FLD double ptr [EBX + 0x78]
0040d271  83c408                    ADD ESP,0x8
0040d274  dd1c24                    FSTP double ptr [ESP]
0040d277  6818814400                PUSH s_dash_distancez_%lf_00448118  ; s_dash_distancez_%lf_00448118, str="dash_distancez %lf\n"
0040d27c  56                        PUSH ESI
0040d27d  ffd7                      CALL EDI
0040d27f  dd8380000000              FLD double ptr [EBX + 0x80]
0040d285  83c408                    ADD ESP,0x8
0040d288  dd1c24                    FSTP double ptr [ESP]
0040d28b  6804814400                PUSH s_rowing_height_%lf_00448104  ; s_rowing_height_%lf_00448104, str="rowing_height %lf\n"
0040d290  56                        PUSH ESI
0040d291  ffd7                      CALL EDI
0040d293  dd8388000000              FLD double ptr [EBX + 0x88]
0040d299  83c408                    ADD ESP,0x8
0040d29c  dd1c24                    FSTP double ptr [ESP]
0040d29f  68ec804400                PUSH s_rowing_distance_%lf_004480ec  ; s_rowing_distance_%lf_004480ec, str="rowing_distance %lf\n"
0040d2a4  56                        PUSH ESI
0040d2a5  ffd7                      CALL EDI
0040d2a7  68e0804400                PUSH s_<bmp_end>_004480e0  ; s_<bmp_end>_004480e0, str="<bmp_end>\n\n"
0040d2ac  56                        PUSH ESI
0040d2ad  ffd7                      CALL EDI
0040d2af  83c418                    ADD ESP,0x18
0040d2b2  33c0                      XOR EAX,EAX
0040d2b4  89442424                  MOV dword ptr [ESP + Stack[0x4]],EAX
0040d2b8  eb06                      JMP LAB_0040d2c0
LAB_0040d2c0:
0040d2c0  8bc8                      MOV ECX,EAX
0040d2c2  69c978010000              IMUL ECX,ECX,0x178
0040d2c8  80bc19a407000001          CMP byte ptr [ECX + EBX*0x1 + 0x7a4],0x1
0040d2d0  8d2c19                    LEA EBP,[ECX + EBX*0x1]
0040d2d3  0f853a060000              JNZ LAB_0040d913
0040d2d9  8d9500090000              LEA EDX,[EBP + 0x900]
0040d2df  52                        PUSH EDX
0040d2e0  50                        PUSH EAX
0040d2e1  68d0804400                PUSH s_<frame>_%d_%s_004480d0  ; s_<frame>_%d_%s_004480d0, str="<frame> %d %s\n"
0040d2e6  56                        PUSH ESI
0040d2e7  ffd7                      CALL EDI
0040d2e9  8b85d0070000              MOV EAX,dword ptr [EBP + 0x7d0]
0040d2ef  8b8dcc070000              MOV ECX,dword ptr [EBP + 0x7cc]
0040d2f5  8b95c8070000              MOV EDX,dword ptr [EBP + 0x7c8]
0040d2fb  50                        PUSH EAX
0040d2fc  8b85f8070000              MOV EAX,dword ptr [EBP + 0x7f8]
0040d302  51                        PUSH ECX
0040d303  8b8df4070000              MOV ECX,dword ptr [EBP + 0x7f4]
0040d309  52                        PUSH EDX
0040d30a  8b95c0070000              MOV EDX,dword ptr [EBP + 0x7c0]
0040d310  50                        PUSH EAX
0040d311  8b85bc070000              MOV EAX,dword ptr [EBP + 0x7bc]
0040d317  51                        PUSH ECX
0040d318  8b8db8070000              MOV ECX,dword ptr [EBP + 0x7b8]
0040d31e  52                        PUSH EDX
0040d31f  8b95b4070000              MOV EDX,dword ptr [EBP + 0x7b4]
0040d325  50                        PUSH EAX
0040d326  8b85b0070000              MOV EAX,dword ptr [EBP + 0x7b0]
0040d32c  51                        PUSH ECX
0040d32d  8b8dac070000              MOV ECX,dword ptr [EBP + 0x7ac]
0040d333  52                        PUSH EDX
0040d334  8b95a8070000              MOV EDX,dword ptr [EBP + 0x7a8]
0040d33a  50                        PUSH EAX
0040d33b  51                        PUSH ECX
0040d33c  52                        PUSH EDX
0040d33d  6850804400                PUSH s_pic:_%d_state:_%d_wait:_%d_next:_00448050  ; s_pic:_%d_state:_%d_wait:_%d_next:_00448050, str="   pic: %d  state: %d  wait: %d  next: %d  dvx: %d  dvy: %d  dvz: %d  centerx: %d  centery: %d  hit_a: %d  hit_d: %d  hit_j: %d"
0040d342  56                        PUSH ESI
0040d343  ffd7                      CALL EDI
0040d345  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
0040d34b  83c448                    ADD ESP,0x48
0040d34e  85c0                      TEST EAX,EAX
0040d350  740c                      JZ LAB_0040d35e
0040d352  50                        PUSH EAX
0040d353  6844804400                PUSH s_hit_Fa:_%d_00448044  ; s_hit_Fa:_%d_00448044, str=" hit_Fa: %d"
0040d358  56                        PUSH ESI
0040d359  ffd7                      CALL EDI
0040d35b  83c40c                    ADD ESP,0xc
LAB_0040d35e:
0040d35e  8b85d8070000              MOV EAX,dword ptr [EBP + 0x7d8]
0040d364  85c0                      TEST EAX,EAX
0040d366  740c                      JZ LAB_0040d374
0040d368  50                        PUSH EAX
0040d369  6838804400                PUSH s_hit_Ua:_%d_00448038  ; s_hit_Ua:_%d_00448038, str=" hit_Ua: %d"
0040d36e  56                        PUSH ESI
0040d36f  ffd7                      CALL EDI
0040d371  83c40c                    ADD ESP,0xc
LAB_0040d374:
0040d374  8b85dc070000              MOV EAX,dword ptr [EBP + 0x7dc]
0040d37a  85c0                      TEST EAX,EAX
0040d37c  740c                      JZ LAB_0040d38a
0040d37e  50                        PUSH EAX
0040d37f  682c804400                PUSH s_hit_Da:_%d_0044802c  ; s_hit_Da:_%d_0044802c, str=" hit_Da: %d"
0040d384  56                        PUSH ESI
0040d385  ffd7                      CALL EDI
0040d387  83c40c                    ADD ESP,0xc
LAB_0040d38a:
0040d38a  8b85e0070000              MOV EAX,dword ptr [EBP + 0x7e0]
0040d390  85c0                      TEST EAX,EAX
0040d392  740c                      JZ LAB_0040d3a0
0040d394  50                        PUSH EAX
0040d395  6820804400                PUSH s_hit_Fj:_%d_00448020  ; s_hit_Fj:_%d_00448020, str=" hit_Fj: %d"
0040d39a  56                        PUSH ESI
0040d39b  ffd7                      CALL EDI
0040d39d  83c40c                    ADD ESP,0xc
LAB_0040d3a0:
0040d3a0  8b85e4070000              MOV EAX,dword ptr [EBP + 0x7e4]
0040d3a6  85c0                      TEST EAX,EAX
0040d3a8  740c                      JZ LAB_0040d3b6
0040d3aa  50                        PUSH EAX
0040d3ab  6814804400                PUSH s_hit_Uj:_%d_00448014  ; s_hit_Uj:_%d_00448014, str=" hit_Uj: %d"
0040d3b0  56                        PUSH ESI
0040d3b1  ffd7                      CALL EDI
0040d3b3  83c40c                    ADD ESP,0xc
LAB_0040d3b6:
0040d3b6  8b85e8070000              MOV EAX,dword ptr [EBP + 0x7e8]
0040d3bc  85c0                      TEST EAX,EAX
0040d3be  740c                      JZ LAB_0040d3cc
0040d3c0  50                        PUSH EAX
0040d3c1  6808804400                PUSH s_hit_Dj:_%d_00448008  ; s_hit_Dj:_%d_00448008, str=" hit_Dj: %d"
0040d3c6  56                        PUSH ESI
0040d3c7  ffd7                      CALL EDI
0040d3c9  83c40c                    ADD ESP,0xc
LAB_0040d3cc:
0040d3cc  8b85ec070000              MOV EAX,dword ptr [EBP + 0x7ec]
0040d3d2  85c0                      TEST EAX,EAX
0040d3d4  740c                      JZ LAB_0040d3e2
0040d3d6  50                        PUSH EAX
0040d3d7  68fc7f4400                PUSH s_hit_ja:_%d_00447ffc  ; s_hit_ja:_%d_00447ffc, str=" hit_ja: %d"
0040d3dc  56                        PUSH ESI
0040d3dd  ffd7                      CALL EDI
0040d3df  83c40c                    ADD ESP,0xc
LAB_0040d3e2:
0040d3e2  8b85f0070000              MOV EAX,dword ptr [EBP + 0x7f0]
0040d3e8  85c0                      TEST EAX,EAX
0040d3ea  740c                      JZ LAB_0040d3f8
0040d3ec  50                        PUSH EAX
0040d3ed  68f47f4400                PUSH s_mp:_%d_00447ff4  ; s_mp:_%d_00447ff4, str=" mp: %d"
0040d3f2  56                        PUSH ESI
0040d3f3  ffd7                      CALL EDI
0040d3f5  83c40c                    ADD ESP,0xc
LAB_0040d3f8:
0040d3f8  68f07f4400                PUSH DAT_00447ff0  ; DAT_00447ff0
0040d3fd  56                        PUSH ESI
0040d3fe  ffd7                      CALL EDI
0040d400  8b8514090000              MOV EAX,dword ptr [EBP + 0x914]
0040d406  83c408                    ADD ESP,0x8
0040d409  85c0                      TEST EAX,EAX
0040d40b  740c                      JZ LAB_0040d419
0040d40d  50                        PUSH EAX
0040d40e  68e07f4400                PUSH s_sound:_%s_00447fe0  ; s_sound:_%s_00447fe0, str="  sound: %s \n"
0040d413  56                        PUSH ESI
0040d414  ffd7                      CALL EDI
0040d416  83c40c                    ADD ESP,0xc
LAB_0040d419:
0040d419  83bdfc07000000            CMP dword ptr [EBP + 0x7fc],0x0
0040d420  7453                      JZ LAB_0040d475
0040d422  68d47f4400                PUSH s_opoint:_00447fd4  ; s_opoint:_00447fd4, str="   opoint:\n"
0040d427  56                        PUSH ESI
0040d428  ffd7                      CALL EDI
0040d42a  8b8518080000              MOV EAX,dword ptr [EBP + 0x818]
0040d430  8b8d14080000              MOV ECX,dword ptr [EBP + 0x814]
0040d436  8b9510080000              MOV EDX,dword ptr [EBP + 0x810]
0040d43c  50                        PUSH EAX
0040d43d  8b850c080000              MOV EAX,dword ptr [EBP + 0x80c]
0040d443  51                        PUSH ECX
0040d444  8b8d08080000              MOV ECX,dword ptr [EBP + 0x808]
0040d44a  52                        PUSH EDX
0040d44b  8b9504080000              MOV EDX,dword ptr [EBP + 0x804]
0040d451  50                        PUSH EAX
0040d452  8b8500080000              MOV EAX,dword ptr [EBP + 0x800]
0040d458  51                        PUSH ECX
0040d459  8b8dfc070000              MOV ECX,dword ptr [EBP + 0x7fc]
0040d45f  52                        PUSH EDX
0040d460  50                        PUSH EAX
0040d461  51                        PUSH ECX
0040d462  68807f4400                PUSH s_kind:_%d_x:_%d_y:_%d_action:_%d_d_00447f80  ; s_kind:_%d_x:_%d_y:_%d_action:_%d_d_00447f80, str="      kind: %d  x: %d  y: %d  action: %d  dvx: %d  dvy: %d  oid: %d  facing: %d\n"
0040d467  56                        PUSH ESI
0040d468  ffd7                      CALL EDI
0040d46a  68707f4400                PUSH s_opoint_end:_00447f70  ; s_opoint_end:_00447f70, str="   opoint_end:\n"
0040d46f  56                        PUSH ESI
0040d470  ffd7                      CALL EDI
0040d472  83c438                    ADD ESP,0x38
LAB_0040d475:
0040d475  83bd2408000000            CMP dword ptr [EBP + 0x824],0x0
0040d47c  7429                      JZ LAB_0040d4a7
0040d47e  68647f4400                PUSH s_bpoint:_00447f64  ; s_bpoint:_00447f64, str="   bpoint:\n"
0040d483  56                        PUSH ESI
0040d484  ffd7                      CALL EDI
0040d486  8b9528080000              MOV EDX,dword ptr [EBP + 0x828]
0040d48c  8b8524080000              MOV EAX,dword ptr [EBP + 0x824]
0040d492  52                        PUSH EDX
0040d493  50                        PUSH EAX
0040d494  68507f4400                PUSH s_x:_%d_y:_%d_00447f50  ; s_x:_%d_y:_%d_00447f50, str="      x: %d  y: %d\n"
0040d499  56                        PUSH ESI
0040d49a  ffd7                      CALL EDI
0040d49c  68407f4400                PUSH s_bpoint_end:_00447f40  ; s_bpoint_end:_00447f40, str="   bpoint_end:\n"
0040d4a1  56                        PUSH ESI
0040d4a2  ffd7                      CALL EDI
0040d4a4  83c420                    ADD ESP,0x20
LAB_0040d4a7:
0040d4a7  83bd2c08000000            CMP dword ptr [EBP + 0x82c],0x0
0040d4ae  0f84b1010000              JZ LAB_0040d665
0040d4b4  68347f4400                PUSH s_cpoint:_00447f34  ; s_cpoint:_00447f34, str="   cpoint:\n"
0040d4b9  56                        PUSH ESI
0040d4ba  ffd7                      CALL EDI
0040d4bc  8b8d34080000              MOV ECX,dword ptr [EBP + 0x834]
0040d4c2  8b9530080000              MOV EDX,dword ptr [EBP + 0x830]
0040d4c8  8b852c080000              MOV EAX,dword ptr [EBP + 0x82c]
0040d4ce  51                        PUSH ECX
0040d4cf  52                        PUSH EDX
0040d4d0  50                        PUSH EAX
0040d4d1  68147f4400                PUSH s_kind:_%d_x:_%d_y:_%d_00447f14  ; s_kind:_%d_x:_%d_y:_%d_00447f14, str="      kind: %d  x: %d  y: %d\n"
0040d4d6  56                        PUSH ESI
0040d4d7  ffd7                      CALL EDI
0040d4d9  680c7f4400                PUSH s__00447f0c  ; s__00447f0c, str="      "
0040d4de  56                        PUSH ESI
0040d4df  ffd7                      CALL EDI
0040d4e1  83c424                    ADD ESP,0x24
0040d4e4  83bd2c08000001            CMP dword ptr [EBP + 0x82c],0x1
0040d4eb  0f8508010000              JNZ LAB_0040d5f9
0040d4f1  8b8538080000              MOV EAX,dword ptr [EBP + 0x838]
0040d4f7  85c0                      TEST EAX,EAX
0040d4f9  740c                      JZ LAB_0040d507
0040d4fb  50                        PUSH EAX
0040d4fc  68fc7e4400                PUSH s_injury:_%d_00447efc  ; s_injury:_%d_00447efc, str="injury: %d  "
0040d501  56                        PUSH ESI
0040d502  ffd7                      CALL EDI
0040d504  83c40c                    ADD ESP,0xc
LAB_0040d507:
0040d507  8b853c080000              MOV EAX,dword ptr [EBP + 0x83c]
0040d50d  85c0                      TEST EAX,EAX
0040d50f  740c                      JZ LAB_0040d51d
0040d511  50                        PUSH EAX
0040d512  68f07e4400                PUSH s_cover:_%d_00447ef0  ; s_cover:_%d_00447ef0, str="cover: %d  "
0040d517  56                        PUSH ESI
0040d518  ffd7                      CALL EDI
0040d51a  83c40c                    ADD ESP,0xc
LAB_0040d51d:
0040d51d  8b8540080000              MOV EAX,dword ptr [EBP + 0x840]
0040d523  85c0                      TEST EAX,EAX
0040d525  740c                      JZ LAB_0040d533
0040d527  50                        PUSH EAX
0040d528  68e07e4400                PUSH s_vaction:_%d_00447ee0  ; s_vaction:_%d_00447ee0, str="vaction: %d  "
0040d52d  56                        PUSH ESI
0040d52e  ffd7                      CALL EDI
0040d530  83c40c                    ADD ESP,0xc
LAB_0040d533:
0040d533  8b8544080000              MOV EAX,dword ptr [EBP + 0x844]
0040d539  85c0                      TEST EAX,EAX
0040d53b  740c                      JZ LAB_0040d549
0040d53d  50                        PUSH EAX
0040d53e  68d07e4400                PUSH s_aaction:_%d_00447ed0  ; s_aaction:_%d_00447ed0, str="aaction: %d  "
0040d543  56                        PUSH ESI
0040d544  ffd7                      CALL EDI
0040d546  83c40c                    ADD ESP,0xc
LAB_0040d549:
0040d549  8b8548080000              MOV EAX,dword ptr [EBP + 0x848]
0040d54f  85c0                      TEST EAX,EAX
0040d551  740c                      JZ LAB_0040d55f
0040d553  50                        PUSH EAX
0040d554  68c07e4400                PUSH s_jaction:_%d_00447ec0  ; s_jaction:_%d_00447ec0, str="jaction: %d  "
0040d559  56                        PUSH ESI
0040d55a  ffd7                      CALL EDI
0040d55c  83c40c                    ADD ESP,0xc
LAB_0040d55f:
0040d55f  8b8564080000              MOV EAX,dword ptr [EBP + 0x864]
0040d565  85c0                      TEST EAX,EAX
0040d567  740c                      JZ LAB_0040d575
0040d569  50                        PUSH EAX
0040d56a  68b07e4400                PUSH s_taction:_%d_00447eb0  ; s_taction:_%d_00447eb0, str="taction: %d  "
0040d56f  56                        PUSH ESI
0040d570  ffd7                      CALL EDI
0040d572  83c40c                    ADD ESP,0xc
LAB_0040d575:
0040d575  8b854c080000              MOV EAX,dword ptr [EBP + 0x84c]
0040d57b  85c0                      TEST EAX,EAX
0040d57d  740c                      JZ LAB_0040d58b
0040d57f  50                        PUSH EAX
0040d580  68a07e4400                PUSH s_daction:_%d_00447ea0  ; s_daction:_%d_00447ea0, str="daction: %d  "
0040d585  56                        PUSH ESI
0040d586  ffd7                      CALL EDI
0040d588  83c40c                    ADD ESP,0xc
LAB_0040d58b:
0040d58b  8b8550080000              MOV EAX,dword ptr [EBP + 0x850]
0040d591  85c0                      TEST EAX,EAX
0040d593  740c                      JZ LAB_0040d5a1
0040d595  50                        PUSH EAX
0040d596  68907e4400                PUSH s_throwvx:_%d_00447e90  ; s_throwvx:_%d_00447e90, str="throwvx: %d  "
0040d59b  56                        PUSH ESI
0040d59c  ffd7                      CALL EDI
0040d59e  83c40c                    ADD ESP,0xc
LAB_0040d5a1:
0040d5a1  8b8554080000              MOV EAX,dword ptr [EBP + 0x854]
0040d5a7  85c0                      TEST EAX,EAX
0040d5a9  740c                      JZ LAB_0040d5b7
0040d5ab  50                        PUSH EAX
0040d5ac  68807e4400                PUSH s_throwvy:_%d_00447e80  ; s_throwvy:_%d_00447e80, str="throwvy: %d  "
0040d5b1  56                        PUSH ESI
0040d5b2  ffd7                      CALL EDI
0040d5b4  83c40c                    ADD ESP,0xc
LAB_0040d5b7:
0040d5b7  8b856c080000              MOV EAX,dword ptr [EBP + 0x86c]
0040d5bd  85c0                      TEST EAX,EAX
0040d5bf  740c                      JZ LAB_0040d5cd
0040d5c1  50                        PUSH EAX
0040d5c2  68707e4400                PUSH s_throwvz:_%d_00447e70  ; s_throwvz:_%d_00447e70, str="throwvz: %d  "
0040d5c7  56                        PUSH ESI
0040d5c8  ffd7                      CALL EDI
0040d5ca  83c40c                    ADD ESP,0xc
LAB_0040d5cd:
0040d5cd  8b8558080000              MOV EAX,dword ptr [EBP + 0x858]
0040d5d3  85c0                      TEST EAX,EAX
0040d5d5  740c                      JZ LAB_0040d5e3
0040d5d7  50                        PUSH EAX
0040d5d8  68607e4400                PUSH s_hurtable:_%d_00447e60  ; s_hurtable:_%d_00447e60, str="hurtable: %d "
0040d5dd  56                        PUSH ESI
0040d5de  ffd7                      CALL EDI
0040d5e0  83c40c                    ADD ESP,0xc
LAB_0040d5e3:
0040d5e3  8b8568080000              MOV EAX,dword ptr [EBP + 0x868]
0040d5e9  85c0                      TEST EAX,EAX
0040d5eb  740c                      JZ LAB_0040d5f9
0040d5ed  50                        PUSH EAX
0040d5ee  684c7e4400                PUSH s_throwinjury:_%d_00447e4c  ; s_throwinjury:_%d_00447e4c, str="throwinjury: %d "
0040d5f3  56                        PUSH ESI
0040d5f4  ffd7                      CALL EDI
0040d5f6  83c40c                    ADD ESP,0xc
LAB_0040d5f9:
0040d5f9  83bd2c08000002            CMP dword ptr [EBP + 0x82c],0x2
0040d600  752c                      JNZ LAB_0040d62e
0040d602  8b8538080000              MOV EAX,dword ptr [EBP + 0x838]
0040d608  85c0                      TEST EAX,EAX
0040d60a  740c                      JZ LAB_0040d618
0040d60c  50                        PUSH EAX
0040d60d  68387e4400                PUSH s_fronthurtact:_%d_00447e38  ; s_fronthurtact:_%d_00447e38, str="fronthurtact: %d "
0040d612  56                        PUSH ESI
0040d613  ffd7                      CALL EDI
0040d615  83c40c                    ADD ESP,0xc
LAB_0040d618:
0040d618  8b853c080000              MOV EAX,dword ptr [EBP + 0x83c]
0040d61e  85c0                      TEST EAX,EAX
0040d620  740c                      JZ LAB_0040d62e
0040d622  50                        PUSH EAX
0040d623  68247e4400                PUSH s_backhurtact:_%d_00447e24  ; s_backhurtact:_%d_00447e24, str="backhurtact: %d "
0040d628  56                        PUSH ESI
0040d629  ffd7                      CALL EDI
0040d62b  83c40c                    ADD ESP,0xc
LAB_0040d62e:
0040d62e  8b855c080000              MOV EAX,dword ptr [EBP + 0x85c]
0040d634  85c0                      TEST EAX,EAX
0040d636  740c                      JZ LAB_0040d644
0040d638  50                        PUSH EAX
0040d639  68147e4400                PUSH s_decrease:_%d_00447e14  ; s_decrease:_%d_00447e14, str="decrease: %d "
0040d63e  56                        PUSH ESI
0040d63f  ffd7                      CALL EDI
0040d641  83c40c                    ADD ESP,0xc
LAB_0040d644:
0040d644  8b8560080000              MOV EAX,dword ptr [EBP + 0x860]
0040d64a  85c0                      TEST EAX,EAX
0040d64c  740c                      JZ LAB_0040d65a
0040d64e  50                        PUSH EAX
0040d64f  68047e4400                PUSH s_dircontrol:_%d_00447e04  ; s_dircontrol:_%d_00447e04, str="dircontrol: %d "
0040d654  56                        PUSH ESI
0040d655  ffd7                      CALL EDI
0040d657  83c40c                    ADD ESP,0xc
LAB_0040d65a:
0040d65a  68f07d4400                PUSH s_cpoint_end:_00447df0  ; s_cpoint_end:_00447df0, str="\n   cpoint_end:\n"
0040d65f  56                        PUSH ESI
0040d660  ffd7                      CALL EDI
0040d662  83c408                    ADD ESP,0x8
LAB_0040d665:
0040d665  83bd7c08000000            CMP dword ptr [EBP + 0x87c],0x0
0040d66c  745a                      JZ LAB_0040d6c8
0040d66e  68e47d4400                PUSH s_wpoint:_00447de4  ; s_wpoint:_00447de4, str="   wpoint:\n"
0040d673  56                        PUSH ESI
0040d674  ffd7                      CALL EDI
0040d676  8b8d9c080000              MOV ECX,dword ptr [EBP + 0x89c]
0040d67c  8b9598080000              MOV EDX,dword ptr [EBP + 0x898]
0040d682  8b8594080000              MOV EAX,dword ptr [EBP + 0x894]
0040d688  51                        PUSH ECX
0040d689  8b8d90080000              MOV ECX,dword ptr [EBP + 0x890]
0040d68f  52                        PUSH EDX
0040d690  8b958c080000              MOV EDX,dword ptr [EBP + 0x88c]
0040d696  50                        PUSH EAX
0040d697  8b8588080000              MOV EAX,dword ptr [EBP + 0x888]
0040d69d  51                        PUSH ECX
0040d69e  8b8d84080000              MOV ECX,dword ptr [EBP + 0x884]
0040d6a4  52                        PUSH EDX
0040d6a5  8b9580080000              MOV EDX,dword ptr [EBP + 0x880]
0040d6ab  50                        PUSH EAX
0040d6ac  8b857c080000              MOV EAX,dword ptr [EBP + 0x87c]
0040d6b2  51                        PUSH ECX
0040d6b3  52                        PUSH EDX
0040d6b4  50                        PUSH EAX
0040d6b5  68807d4400                PUSH s_kind:_%d_x:_%d_y:_%d_weaponact:_%_00447d80  ; s_kind:_%d_x:_%d_y:_%d_weaponact:_%_00447d80, str="      kind: %d  x: %d  y: %d  weaponact: %d  attacking: %d  cover: %d  dvx: %d  dvy: %d  dvz: %d \n"
0040d6ba  56                        PUSH ESI
0040d6bb  ffd7                      CALL EDI
0040d6bd  686c7d4400                PUSH s_wpoint_end:_00447d6c  ; s_wpoint_end:_00447d6c, str="   wpoint_end:\n"
0040d6c2  56                        PUSH ESI
0040d6c3  ffd7                      CALL EDI
0040d6c5  83c43c                    ADD ESP,0x3c
LAB_0040d6c8:
0040d6c8  83bdcc08000000            CMP dword ptr [EBP + 0x8cc],0x0
0040d6cf  c744241000000000          MOV dword ptr [ESP + local_10],0x0
0040d6d7  0f8ea3010000              JLE LAB_0040d880
0040d6dd  c744241400000000          MOV dword ptr [ESP + local_c],0x0
0040d6e5  eb09                      JMP LAB_0040d6f0
LAB_0040d6f0:
0040d6f0  8b9dd4080000              MOV EBX,dword ptr [EBP + 0x8d4]
0040d6f6  035c2414                  ADD EBX,dword ptr [ESP + local_c]
0040d6fa  68607d4400                PUSH s_itr:_00447d60  ; s_itr:_00447d60, str="   itr:\n"
0040d6ff  56                        PUSH ESI
0040d700  ffd7                      CALL EDI
0040d702  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
0040d705  8b530c                    MOV EDX,dword ptr [EBX + 0xc]
0040d708  8b4308                    MOV EAX,dword ptr [EBX + 0x8]
0040d70b  51                        PUSH ECX
0040d70c  8b4b04                    MOV ECX,dword ptr [EBX + 0x4]
0040d70f  52                        PUSH EDX
0040d710  8b13                      MOV EDX,dword ptr [EBX]
0040d712  50                        PUSH EAX
0040d713  51                        PUSH ECX
0040d714  52                        PUSH EDX
0040d715  68307d4400                PUSH s_kind:_%d_x:_%d_y:_%d_w:_%d_h:_%d_00447d30  ; s_kind:_%d_x:_%d_y:_%d_w:_%d_h:_%d_00447d30, str="      kind: %d  x: %d  y: %d  w: %d  h: %d  "
0040d71a  56                        PUSH ESI
0040d71b  ffd7                      CALL EDI
0040d71d  8b4314                    MOV EAX,dword ptr [EBX + 0x14]
0040d720  83c424                    ADD ESP,0x24
0040d723  85c0                      TEST EAX,EAX
0040d725  740c                      JZ LAB_0040d733
0040d727  50                        PUSH EAX
0040d728  68247d4400                PUSH s_dvx:_%d_00447d24  ; s_dvx:_%d_00447d24, str="dvx: %d  "
0040d72d  56                        PUSH ESI
0040d72e  ffd7                      CALL EDI
0040d730  83c40c                    ADD ESP,0xc
LAB_0040d733:
0040d733  8b4318                    MOV EAX,dword ptr [EBX + 0x18]
0040d736  85c0                      TEST EAX,EAX
0040d738  740c                      JZ LAB_0040d746
0040d73a  50                        PUSH EAX
0040d73b  68187d4400                PUSH s_dvy:_%d_00447d18  ; s_dvy:_%d_00447d18, str="dvy: %d  "
0040d740  56                        PUSH ESI
0040d741  ffd7                      CALL EDI
0040d743  83c40c                    ADD ESP,0xc
LAB_0040d746:
0040d746  8b431c                    MOV EAX,dword ptr [EBX + 0x1c]
0040d749  85c0                      TEST EAX,EAX
0040d74b  740c                      JZ LAB_0040d759
0040d74d  50                        PUSH EAX
0040d74e  680c7d4400                PUSH s_fall:_%d_00447d0c  ; s_fall:_%d_00447d0c, str="fall: %d  "
0040d753  56                        PUSH ESI
0040d754  ffd7                      CALL EDI
0040d756  83c40c                    ADD ESP,0xc
LAB_0040d759:
0040d759  8b4320                    MOV EAX,dword ptr [EBX + 0x20]
0040d75c  85c0                      TEST EAX,EAX
0040d75e  740c                      JZ LAB_0040d76c
0040d760  50                        PUSH EAX
0040d761  68007d4400                PUSH s_arest:_%d_00447d00  ; s_arest:_%d_00447d00, str="arest: %d  "
0040d766  56                        PUSH ESI
0040d767  ffd7                      CALL EDI
0040d769  83c40c                    ADD ESP,0xc
LAB_0040d76c:
0040d76c  8b4324                    MOV EAX,dword ptr [EBX + 0x24]
0040d76f  85c0                      TEST EAX,EAX
0040d771  740c                      JZ LAB_0040d77f
0040d773  50                        PUSH EAX
0040d774  68f47c4400                PUSH s_vrest:_%d_00447cf4  ; s_vrest:_%d_00447cf4, str="vrest: %d  "
0040d779  56                        PUSH ESI
0040d77a  ffd7                      CALL EDI
0040d77c  83c40c                    ADD ESP,0xc
LAB_0040d77f:
0040d77f  8b4328                    MOV EAX,dword ptr [EBX + 0x28]
0040d782  85c0                      TEST EAX,EAX
0040d784  740c                      JZ LAB_0040d792
0040d786  50                        PUSH EAX
0040d787  68e47c4400                PUSH s_respond:_%d_00447ce4  ; s_respond:_%d_00447ce4, str="respond: %d  "
0040d78c  56                        PUSH ESI
0040d78d  ffd7                      CALL EDI
0040d78f  83c40c                    ADD ESP,0xc
LAB_0040d792:
0040d792  8b4340                    MOV EAX,dword ptr [EBX + 0x40]
0040d795  85c0                      TEST EAX,EAX
0040d797  740c                      JZ LAB_0040d7a5
0040d799  50                        PUSH EAX
0040d79a  68d47c4400                PUSH s_bdefend:_%d_00447cd4  ; s_bdefend:_%d_00447cd4, str="bdefend: %d  "
0040d79f  56                        PUSH ESI
0040d7a0  ffd7                      CALL EDI
0040d7a2  83c40c                    ADD ESP,0xc
LAB_0040d7a5:
0040d7a5  8b4344                    MOV EAX,dword ptr [EBX + 0x44]
0040d7a8  85c0                      TEST EAX,EAX
0040d7aa  740c                      JZ LAB_0040d7b8
0040d7ac  50                        PUSH EAX
0040d7ad  68fc7e4400                PUSH s_injury:_%d_00447efc  ; s_injury:_%d_00447efc, str="injury: %d  "
0040d7b2  56                        PUSH ESI
0040d7b3  ffd7                      CALL EDI
0040d7b5  83c40c                    ADD ESP,0xc
LAB_0040d7b8:
0040d7b8  8b4348                    MOV EAX,dword ptr [EBX + 0x48]
0040d7bb  85c0                      TEST EAX,EAX
0040d7bd  740c                      JZ LAB_0040d7cb
0040d7bf  50                        PUSH EAX
0040d7c0  68c47c4400                PUSH s_zwidth:_%d_00447cc4  ; s_zwidth:_%d_00447cc4, str="zwidth: %d  "
0040d7c5  56                        PUSH ESI
0040d7c6  ffd7                      CALL EDI
0040d7c8  83c40c                    ADD ESP,0xc
LAB_0040d7cb:
0040d7cb  8b432c                    MOV EAX,dword ptr [EBX + 0x2c]
0040d7ce  85c0                      TEST EAX,EAX
0040d7d0  740c                      JZ LAB_0040d7de
0040d7d2  50                        PUSH EAX
0040d7d3  68b07c4400                PUSH s_effect:_%d_00447cb0  ; s_effect:_%d_00447cb0, str="\n      effect: %d  "
0040d7d8  56                        PUSH ESI
0040d7d9  ffd7                      CALL EDI
0040d7db  83c40c                    ADD ESP,0xc
LAB_0040d7de:
0040d7de  8b03                      MOV EAX,dword ptr [EBX]
0040d7e0  83f801                    CMP EAX,0x1
0040d7e3  7405                      JZ LAB_0040d7ea
0040d7e5  83f803                    CMP EAX,0x3
0040d7e8  7539                      JNZ LAB_0040d823
LAB_0040d7ea:
0040d7ea  68a87c4400                PUSH s__00447ca8  ; s__00447ca8, str="\n      "
0040d7ef  56                        PUSH ESI
0040d7f0  ffd7                      CALL EDI
0040d7f2  8b4330                    MOV EAX,dword ptr [EBX + 0x30]
0040d7f5  83c408                    ADD ESP,0x8
0040d7f8  85c0                      TEST EAX,EAX
0040d7fa  7410                      JZ LAB_0040d80c
0040d7fc  8b4b34                    MOV ECX,dword ptr [EBX + 0x34]
0040d7ff  51                        PUSH ECX
0040d800  50                        PUSH EAX
0040d801  68907c4400                PUSH s_catchingact:_%d_%d_00447c90  ; s_catchingact:_%d_%d_00447c90, str="catchingact: %d %d  "
0040d806  56                        PUSH ESI
0040d807  ffd7                      CALL EDI
0040d809  83c410                    ADD ESP,0x10
LAB_0040d80c:
0040d80c  8b4338                    MOV EAX,dword ptr [EBX + 0x38]
0040d80f  85c0                      TEST EAX,EAX
0040d811  7410                      JZ LAB_0040d823
0040d813  8b533c                    MOV EDX,dword ptr [EBX + 0x3c]
0040d816  52                        PUSH EDX
0040d817  50                        PUSH EAX
0040d818  687c7c4400                PUSH s_caughtact:_%d_%d_00447c7c  ; s_caughtact:_%d_%d_00447c7c, str="caughtact: %d %d  "
0040d81d  56                        PUSH ESI
0040d81e  ffd7                      CALL EDI
0040d820  83c410                    ADD ESP,0x10
LAB_0040d823:
0040d823  833b02                    CMP dword ptr [EBX],0x2
0040d826  7531                      JNZ LAB_0040d859
0040d828  68a87c4400                PUSH s__00447ca8  ; s__00447ca8, str="\n      "
0040d82d  56                        PUSH ESI
0040d82e  ffd7                      CALL EDI
0040d830  8b4330                    MOV EAX,dword ptr [EBX + 0x30]
0040d833  83c408                    ADD ESP,0x8
0040d836  85c0                      TEST EAX,EAX
0040d838  740c                      JZ LAB_0040d846
0040d83a  50                        PUSH EAX
0040d83b  68687c4400                PUSH s_pickingact:_%d_00447c68  ; s_pickingact:_%d_00447c68, str="pickingact: %d  "
0040d840  56                        PUSH ESI
0040d841  ffd7                      CALL EDI
0040d843  83c40c                    ADD ESP,0xc
LAB_0040d846:
0040d846  8b5b34                    MOV EBX,dword ptr [EBX + 0x34]
0040d849  85db                      TEST EBX,EBX
0040d84b  740c                      JZ LAB_0040d859
0040d84d  53                        PUSH EBX
0040d84e  68587c4400                PUSH s_pickedact:_%d_00447c58  ; s_pickedact:_%d_00447c58, str="pickedact: %d  "
0040d853  56                        PUSH ESI
0040d854  ffd7                      CALL EDI
0040d856  83c40c                    ADD ESP,0xc
LAB_0040d859:
0040d859  68487c4400                PUSH s_itr_end:_00447c48  ; s_itr_end:_00447c48, str="\n   itr_end:\n"
0040d85e  56                        PUSH ESI
0040d85f  ffd7                      CALL EDI
0040d861  8b442418                  MOV EAX,dword ptr [ESP + local_10]
0040d865  8344241c50                ADD dword ptr [ESP + local_c],0x50
0040d86a  83c001                    ADD EAX,0x1
0040d86d  83c408                    ADD ESP,0x8
0040d870  3b85cc080000              CMP EAX,dword ptr [EBP + 0x8cc]
0040d876  89442410                  MOV dword ptr [ESP + local_10],EAX
0040d87a  0f8c70feffff              JL LAB_0040d6f0
LAB_0040d880:
0040d880  8b442424                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040d884  8b542418                  MOV EDX,dword ptr [ESP + local_8]
0040d888  83c006                    ADD EAX,0x6
0040d88b  69c078010000              IMUL EAX,EAX,0x178
0040d891  33c9                      XOR ECX,ECX
0040d893  03c2                      ADD EAX,EDX
0040d895  3908                      CMP dword ptr [EAX],ECX
0040d897  894c2410                  MOV dword ptr [ESP + local_10],ECX
0040d89b  8944241c                  MOV dword ptr [ESP + local_4],EAX
0040d89f  7e5f                      JLE LAB_0040d900
0040d8a1  894c2414                  MOV dword ptr [ESP + local_c],ECX
0040d8a5  eb09                      JMP LAB_0040d8b0
LAB_0040d8b0:
0040d8b0  8b9dd8080000              MOV EBX,dword ptr [EBP + 0x8d8]
0040d8b6  035c2414                  ADD EBX,dword ptr [ESP + local_c]
0040d8ba  683c7c4400                PUSH s_bdy:_00447c3c  ; s_bdy:_00447c3c, str="   bdy:\n"
0040d8bf  56                        PUSH ESI
0040d8c0  ffd7                      CALL EDI
0040d8c2  8b4310                    MOV EAX,dword ptr [EBX + 0x10]
0040d8c5  8b4b0c                    MOV ECX,dword ptr [EBX + 0xc]
0040d8c8  8b5308                    MOV EDX,dword ptr [EBX + 0x8]
0040d8cb  50                        PUSH EAX
0040d8cc  8b4304                    MOV EAX,dword ptr [EBX + 0x4]
0040d8cf  51                        PUSH ECX
0040d8d0  8b0b                      MOV ECX,dword ptr [EBX]
0040d8d2  52                        PUSH EDX
0040d8d3  50                        PUSH EAX
0040d8d4  51                        PUSH ECX
0040d8d5  68107c4400                PUSH s_kind:_%d_x:_%d_y:_%d_w:_%d_h:_%d_00447c10  ; s_kind:_%d_x:_%d_y:_%d_w:_%d_h:_%d_00447c10, str="      kind: %d  x: %d  y: %d  w: %d  h: %d\n"
0040d8da  56                        PUSH ESI
0040d8db  ffd7                      CALL EDI
0040d8dd  68007c4400                PUSH s_bdy_end:_00447c00  ; s_bdy_end:_00447c00, str="   bdy_end:\n"
0040d8e2  56                        PUSH ESI
0040d8e3  ffd7                      CALL EDI
0040d8e5  8b44243c                  MOV EAX,dword ptr [ESP + local_10]
0040d8e9  8b542448                  MOV EDX,dword ptr [ESP + local_4]
0040d8ed  8344244028                ADD dword ptr [ESP + local_c],0x28
0040d8f2  83c001                    ADD EAX,0x1
0040d8f5  83c42c                    ADD ESP,0x2c
0040d8f8  3b02                      CMP EAX,dword ptr [EDX]
0040d8fa  89442410                  MOV dword ptr [ESP + local_10],EAX
0040d8fe  7cb0                      JL LAB_0040d8b0
LAB_0040d900:
0040d900  68f07b4400                PUSH s_<frame_end>_00447bf0  ; s_<frame_end>_00447bf0, str="<frame_end>\n\n"
0040d905  56                        PUSH ESI
0040d906  ffd7                      CALL EDI
0040d908  8b5c2420                  MOV EBX,dword ptr [ESP + local_8]
0040d90c  8b44242c                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040d910  83c408                    ADD ESP,0x8
LAB_0040d913:
0040d913  83c001                    ADD EAX,0x1
0040d916  3d90010000                CMP EAX,0x190
0040d91b  89442424                  MOV dword ptr [ESP + Stack[0x4]],EAX
0040d91f  0f8c9bf9ffff              JL LAB_0040d2c0
0040d925  56                        PUSH ESI
0040d926  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0040d92c  83c404                    ADD ESP,0x4
0040d92f  5f                        POP EDI
0040d930  5e                        POP ESI
0040d931  5d                        POP EBP
0040d932  5b                        POP EBX
0040d933  83c410                    ADD ESP,0x10
0040d936  c20400                    RET 0x4
