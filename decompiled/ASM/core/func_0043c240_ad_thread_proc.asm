; Function: ad_thread_proc (FUN_0043c240)
; Entry: 0x0043c240
; Size: 523 bytes

FUN_0043c240:
0043c240  81ecf0030000              SUB ESP,0x3f0
0043c246  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043c24b  33c4                      XOR EAX,ESP
0043c24d  898424ec030000            MOV dword ptr [ESP + 0x3ec],EAX
0043c254  53                        PUSH EBX
0043c255  55                        PUSH EBP
0043c256  57                        PUSH EDI
0043c257  8b3da0704400              MOV EDI,dword ptr [PTR_EnterCriticalSection_004470a0]  ; PTR_EnterCriticalSection_004470a0
0043c25d  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c262  ffd7                      CALL EDI
0043c264  8b2d9c704400              MOV EBP,dword ptr [PTR_LeaveCriticalSection_0044709c]  ; PTR_LeaveCriticalSection_0044709c
0043c26a  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c26f  c7052484450001000000      MOV dword ptr [DAT_00458424],0x1  ; DAT_00458424
0043c279  ffd5                      CALL EBP
0043c27b  8b1d74714400              MOV EBX,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0043c281  b801000000                MOV EAX,0x1
0043c286  2b0584d74400              SUB EAX,dword ptr [DAT_0044d784]  ; DAT_0044d784
0043c28c  8d4c2474                  LEA ECX,[ESP + 0x74]
0043c290  50                        PUSH EAX
0043c291  6804a04400                PUSH s_data\ad%d.txt_0044a004  ; s_data\ad%d.txt_0044a004, str="data\\ad%d.txt"
0043c296  51                        PUSH ECX
0043c297  ffd3                      CALL EBX
0043c299  8d942480000000            LEA EDX,[ESP + 0x80]
0043c2a0  52                        PUSH EDX
0043c2a1  68e49f4400                PUSH s_http://www.lf2.net/_ad/ad.php_00449fe4  ; s_http://www.lf2.net/_ad/ad.php_00449fe4, str="http://www.lf2.net/_ad/ad.php"
0043c2a6  68bc9f4400                PUSH s_http://www.littlefighter.com/_ad_00449fbc  ; s_http://www.littlefighter.com/_ad_00449fbc, str="http://www.littlefighter.com/_ad/ad.php"
0043c2ab  e810feffff                CALL FUN_0043c0c0  ; FUN_0043c0c0
0043c2b0  83c418                    ADD ESP,0x18
0043c2b3  85c0                      TEST EAX,EAX
0043c2b5  751d                      JNZ LAB_0043c2d4
0043c2b7  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c2bc  ffd7                      CALL EDI
0043c2be  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c2c3  c7052484450000000000      MOV dword ptr [DAT_00458424],0x0  ; DAT_00458424
0043c2cd  ffd5                      CALL EBP
0043c2cf  e95b010000                JMP LAB_0043c42f
LAB_0043c2d4:
0043c2d4  56                        PUSH ESI
0043c2d5  8d442478                  LEA EAX,[ESP + 0x78]
0043c2d9  68307b4400                PUSH DAT_00447b30  ; DAT_00447b30
0043c2de  50                        PUSH EAX
0043c2df  c744241800000000          MOV dword ptr [ESP + 0x18],0x0
0043c2e7  c684241002000000          MOV byte ptr [ESP + 0x210],0x0
0043c2ef  ff1590714400              CALL dword ptr [PTR_fopen_00447190]  ; PTR_fopen_00447190
0043c2f5  8bf0                      MOV ESI,EAX
0043c2f7  83c408                    ADD ESP,0x8
0043c2fa  85f6                      TEST ESI,ESI
0043c2fc  7424                      JZ LAB_0043c322
0043c2fe  56                        PUSH ESI
0043c2ff  8d8c240c020000            LEA ECX,[ESP + 0x20c]
0043c306  68f4010000                PUSH 0x1f4
0043c30b  51                        PUSH ECX
0043c30c  ff159c714400              CALL dword ptr [PTR_fgets_0044719c]  ; PTR_fgets_0044719c
0043c312  56                        PUSH ESI
0043c313  ff1584714400              CALL dword ptr [PTR_fclose_00447184]  ; PTR_fclose_00447184
0043c319  8b742420                  MOV ESI,dword ptr [ESP + 0x20]
0043c31d  83c410                    ADD ESP,0x10
0043c320  eb05                      JMP LAB_0043c327
LAB_0043c322:
0043c322  be01000000                MOV ESI,0x1
LAB_0043c327:
0043c327  80bc240802000000          CMP byte ptr [ESP + 0x208],0x0
0043c32f  0f84ce000000              JZ LAB_0043c403
0043c335  8d542414                  LEA EDX,[ESP + 0x14]
0043c339  52                        PUSH EDX
0043c33a  8d442414                  LEA EAX,[ESP + 0x14]
0043c33e  50                        PUSH EAX
0043c33f  687cd74400                PUSH DAT_0044d77c  ; DAT_0044d77c
0043c344  8d8c2414020000            LEA ECX,[ESP + 0x214]
0043c34b  68b09f4400                PUSH s_%d_%d_%s_00449fb0  ; s_%d_%d_%s_00449fb0, str="%d %d %s"
0043c350  51                        PUSH ECX
0043c351  c74424249dffffff          MOV dword ptr [ESP + 0x24],0xffffff9d
0043c359  c644242800                MOV byte ptr [ESP + 0x28],0x0
0043c35e  ff1558714400              CALL dword ptr [PTR_sscanf_00447158]  ; PTR_sscanf_00447158
0043c364  8b4c2424                  MOV ECX,dword ptr [ESP + 0x24]
0043c368  83c414                    ADD ESP,0x14
0043c36b  83f99d                    CMP ECX,-0x63
0043c36e  0f848f000000              JZ LAB_0043c403
0043c374  807c241400                CMP byte ptr [ESP + 0x14],0x0
0043c379  0f8484000000              JZ LAB_0043c403
0043c37f  a17cd74400                MOV EAX,[DAT_0044d77c]  ; DAT_0044d77c
0043c384  83f89d                    CMP EAX,-0x63
0043c387  747a                      JZ LAB_0043c403
0043c389  3b0578d74400              CMP EAX,dword ptr [DAT_0044d778]  ; DAT_0044d778
0043c38f  890d88d74400              MOV dword ptr [DAT_0044d788],ECX  ; DAT_0044d788
0043c395  7e67                      JLE LAB_0043c3fe
0043c397  8d542414                  LEA EDX,[ESP + 0x14]
0043c39b  52                        PUSH EDX
0043c39c  8d842444010000            LEA EAX,[ESP + 0x144]
0043c3a3  68849f4400                PUSH s_http://www.littlefighter.com/_ad_00449f84  ; s_http://www.littlefighter.com/_ad_00449f84, str="http://www.littlefighter.com/_ad/ad%s.bmp"
0043c3a8  50                        PUSH EAX
0043c3a9  ffd3                      CALL EBX
0043c3ab  8d4c2420                  LEA ECX,[ESP + 0x20]
0043c3af  51                        PUSH ECX
0043c3b0  8d9424b4010000            LEA EDX,[ESP + 0x1b4]
0043c3b7  68649f4400                PUSH s_http://www.lf2.net/_ad/ad%s.bmp_00449f64  ; s_http://www.lf2.net/_ad/ad%s.bmp_00449f64, str="http://www.lf2.net/_ad/ad%s.bmp"
0043c3bc  52                        PUSH EDX
0043c3bd  ffd3                      CALL EBX
0043c3bf  b801000000                MOV EAX,0x1
0043c3c4  2b0584d74400              SUB EAX,dword ptr [DAT_0044d784]  ; DAT_0044d784
0043c3ca  8d8c24f4000000            LEA ECX,[ESP + 0xf4]
0043c3d1  50                        PUSH EAX
0043c3d2  68509f4400                PUSH s_sprite\sys\ad%d.bmp_00449f50  ; s_sprite\sys\ad%d.bmp_00449f50, str="sprite\\sys\\ad%d.bmp"
0043c3d7  51                        PUSH ECX
0043c3d8  ffd3                      CALL EBX
0043c3da  8d942400010000            LEA EDX,[ESP + 0x100]
0043c3e1  52                        PUSH EDX
0043c3e2  8d8424cc010000            LEA EAX,[ESP + 0x1cc]
0043c3e9  50                        PUSH EAX
0043c3ea  8d8c246c010000            LEA ECX,[ESP + 0x16c]
0043c3f1  51                        PUSH ECX
0043c3f2  e8c9fcffff                CALL FUN_0043c0c0  ; FUN_0043c0c0
0043c3f7  83c430                    ADD ESP,0x30
0043c3fa  85c0                      TEST EAX,EAX
0043c3fc  7430                      JZ LAB_0043c42e
LAB_0043c3fe:
0043c3fe  83fe01                    CMP ESI,0x1
0043c401  7513                      JNZ LAB_0043c416
LAB_0043c403:
0043c403  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c408  ffd7                      CALL EDI
0043c40a  c7052484450000000000      MOV dword ptr [DAT_00458424],0x0  ; DAT_00458424
0043c414  eb11                      JMP LAB_0043c427
LAB_0043c416:
0043c416  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c41b  ffd7                      CALL EDI
0043c41d  c7052484450002000000      MOV dword ptr [DAT_00458424],0x2  ; DAT_00458424
LAB_0043c427:
0043c427  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
0043c42c  ffd5                      CALL EBP
LAB_0043c42e:
0043c42e  5e                        POP ESI
LAB_0043c42f:
0043c42f  8b8c24f8030000            MOV ECX,dword ptr [ESP + 0x3f8]
0043c436  5f                        POP EDI
0043c437  5d                        POP EBP
0043c438  5b                        POP EBX
0043c439  33cc                      XOR ECX,ESP
0043c43b  33c0                      XOR EAX,EAX
0043c43d  e8708c0000                CALL __security_check_cookie  ; __security_check_cookie
0043c442  81c4f0030000              ADD ESP,0x3f0
0043c448  c20400                    RET 0x4
