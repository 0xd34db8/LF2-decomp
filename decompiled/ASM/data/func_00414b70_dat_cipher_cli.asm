; Function: dat_cipher_cli (FUN_00414b70)
; Entry: 0x00414b70
; Size: 1485 bytes

FUN_00414b70:
00414b70  81ec30010000              SUB ESP,0x130
00414b76  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00414b7b  33c4                      XOR EAX,ESP
00414b7d  8984242c010000            MOV dword ptr [ESP + local_4],EAX
00414b84  a120f84400                MOV EAX,[DAT_0044f820]  ; DAT_0044f820
00414b89  53                        PUSH EBX
00414b8a  33db                      XOR EBX,EBX
00414b8c  3bc3                      CMP EAX,EBX
00414b8e  757c                      JNZ LAB_00414c0c
00414b90  8d442404                  LEA EAX,[ESP + 0x4]
00414b94  687c8f4400                PUSH s_Doing_what_('E'=encrp,_'D'=decrp_00448f7c  ; s_Doing_what_('E'=encrp,_'D'=decrp_00448f7c, str="Doing what ('E'=encrp, 'D'=decrp)? "
00414b99  50                        PUSH EAX
00414b9a  891d1cf84400              MOV dword ptr [DAT_0044f81c],EBX  ; DAT_0044f81c
00414ba0  881d28f64400              MOV byte ptr [DAT_0044f628],BL  ; DAT_0044f628
00414ba6  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00414bac  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00414bb2  6a46                      PUSH 0x46
00414bb4  6a46                      PUSH 0x46
00414bb6  68ffffff00                PUSH 0xffffff
00414bbb  53                        PUSH EBX
00414bbc  8d4c241c                  LEA ECX,[ESP + 0x1c]
00414bc0  51                        PUSH ECX
00414bc1  52                        PUSH EDX
00414bc2  e8c9c6feff                CALL FUN_00401290  ; FUN_00401290
00414bc7  83c420                    ADD ESP,0x20
00414bca  803dbd53450064            CMP byte ptr [DAT_004553bd],0x64  ; DAT_004553bd
00414bd1  7516                      JNZ LAB_00414be9
00414bd3  c605bd53450075            MOV byte ptr [DAT_004553bd],0x75  ; DAT_004553bd
00414bda  c70520f8440001000000      MOV dword ptr [DAT_0044f820],0x1  ; DAT_0044f820
00414be4  e92d050000                JMP LAB_00415116
LAB_00414be9:
00414be9  803dbc53450064            CMP byte ptr [DAT_004553bc],0x64  ; DAT_004553bc
00414bf0  0f8520050000              JNZ LAB_00415116
00414bf6  c605bc53450075            MOV byte ptr [DAT_004553bc],0x75  ; DAT_004553bc
00414bfd  c70520f8440002000000      MOV dword ptr [DAT_0044f820],0x2  ; DAT_0044f820
00414c07  e90a050000                JMP LAB_00415116
LAB_00414c0c:
00414c0c  83f801                    CMP EAX,0x1
00414c0f  56                        PUSH ESI
00414c10  0f85fc030000              JNZ LAB_00415012
00414c16  a11cf84400                MOV EAX,[DAT_0044f81c]  ; DAT_0044f81c
00414c1b  33f6                      XOR ESI,ESI
00414c1d  8d4900                    LEA ECX,[ECX]
LAB_00414c20:
00414c20  80be7853450064            CMP byte ptr [ESI + DAT_00455378],0x64  ; DAT_00455378, DAT_00455379
00414c27  7553                      JNZ LAB_00414c7c
00414c29  56                        PUSH ESI
00414c2a  e821f8ffff                CALL FUN_00414450  ; FUN_00414450
00414c2f  0fbec8                    MOVSX ECX,AL
00414c32  a11cf84400                MOV EAX,[DAT_0044f81c]  ; DAT_0044f81c
00414c37  83c404                    ADD ESP,0x4
00414c3a  3bcb                      CMP ECX,EBX
00414c3c  7420                      JZ LAB_00414c5e
00414c3e  83fe08                    CMP ESI,0x8
00414c41  7420                      JZ LAB_00414c63
00414c43  83f832                    CMP EAX,0x32
00414c46  7d16                      JGE LAB_00414c5e
00414c48  83fe0d                    CMP ESI,0xd
00414c4b  7411                      JZ LAB_00414c5e
00414c4d  888828f64400              MOV byte ptr [EAX + DAT_0044f628],CL  ; DAT_0044f628
00414c53  889829f64400              MOV byte ptr [EAX + DAT_0044f629],BL  ; DAT_0044f629
00414c59  83c001                    ADD EAX,0x1
00414c5c  eb12                      JMP LAB_00414c70
LAB_00414c5e:
00414c5e  83fe08                    CMP ESI,0x8
00414c61  7519                      JNZ LAB_00414c7c
LAB_00414c63:
00414c63  3bc3                      CMP EAX,EBX
00414c65  7e15                      JLE LAB_00414c7c
00414c67  889827f64400              MOV byte ptr [EAX + DAT_0044f627],BL  ; DAT_0044f627
00414c6d  83e801                    SUB EAX,0x1
LAB_00414c70:
00414c70  a31cf84400                MOV [DAT_0044f81c],EAX  ; DAT_0044f81c
00414c75  c6867853450075            MOV byte ptr [ESI + DAT_00455378],0x75  ; DAT_00455378
LAB_00414c7c:
00414c7c  83c601                    ADD ESI,0x1
00414c7f  81fe2c010000              CMP ESI,0x12c
00414c85  7c99                      JL LAB_00414c20
00414c87  803d8553450064            CMP byte ptr [DAT_00455385],0x64  ; DAT_00455385
00414c8e  0f855e030000              JNZ LAB_00414ff2
00414c94  3bc3                      CMP EAX,EBX
00414c96  750c                      JNZ LAB_00414ca4
00414c98  c6058553450075            MOV byte ptr [DAT_00455385],0x75  ; DAT_00455385
00414c9f  e948030000                JMP LAB_00414fec
LAB_00414ca4:
00414ca4  0f8e48030000              JLE LAB_00414ff2
00414caa  57                        PUSH EDI
00414cab  bf748f4400                MOV EDI,DAT_00448f74  ; DAT_00448f74, str="helpme"
00414cb0  be28f64400                MOV ESI,DAT_0044f628  ; DAT_0044f628
00414cb5  b907000000                MOV ECX,0x7
00414cba  33c0                      XOR EAX,EAX
00414cbc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00448f74, str="helpme", DAT_0044f628, s_elpme_00448f75, str="elpme", DAT_0044f629
00414cbe  c6058553450075            MOV byte ptr [DAT_00455385],0x75  ; DAT_00455385
00414cc5  5f                        POP EDI
00414cc6  0f8513030000              JNZ LAB_00414fdf
00414ccc  68608f4400                PUSH s_data\template.txt_00448f60  ; s_data\template.txt_00448f60, str="data\\template.txt"
00414cd1  e8daf9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414cd6  68508f4400                PUSH s_data\julian.txt_00448f50  ; s_data\julian.txt_00448f50, str="data\\julian.txt"
00414cdb  e8d0f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ce0  68408f4400                PUSH s_data\firzen.txt_00448f40  ; s_data\firzen.txt_00448f40, str="data\\firzen.txt"
00414ce5  e8c6f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414cea  682c8f4400                PUSH s_data\louisEX.txt_00448f2c  ; s_data\louisEX.txt_00448f2c, str="data\\louisEX.txt"
00414cef  e8bcf9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414cf4  681c8f4400                PUSH s_data\bat.txt_00448f1c  ; s_data\bat.txt_00448f1c, str="data\\bat.txt"
00414cf9  e8b2f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414cfe  680c8f4400                PUSH s_data\justin.txt_00448f0c  ; s_data\justin.txt_00448f0c, str="data\\justin.txt"
00414d03  e8a8f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d08  68fc8e4400                PUSH s_data\knight.txt_00448efc  ; s_data\knight.txt_00448efc, str="data\\knight.txt"
00414d0d  e89ef9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d12  68ec8e4400                PUSH s_data\jan.txt_00448eec  ; s_data\jan.txt_00448eec, str="data\\jan.txt"
00414d17  e894f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d1c  68dc8e4400                PUSH s_data\monk.txt_00448edc  ; s_data\monk.txt_00448edc, str="data\\monk.txt"
00414d21  e88af9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d26  68c88e4400                PUSH s_data\sorcerer.txt_00448ec8  ; s_data\sorcerer.txt_00448ec8, str="data\\sorcerer.txt"
00414d2b  e880f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d30  68b88e4400                PUSH s_data\jack.txt_00448eb8  ; s_data\jack.txt_00448eb8, str="data\\jack.txt"
00414d35  e876f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d3a  68a88e4400                PUSH s_data\mark.txt_00448ea8  ; s_data\mark.txt_00448ea8, str="data\\mark.txt"
00414d3f  e86cf9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d44  68988e4400                PUSH s_data\hunter.txt_00448e98  ; s_data\hunter.txt_00448e98, str="data\\hunter.txt"
00414d49  e862f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d4e  68888e4400                PUSH s_data\bandit.txt_00448e88  ; s_data\bandit.txt_00448e88, str="data\\bandit.txt"
00414d53  e858f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d58  68788e4400                PUSH s_data\deep.txt_00448e78  ; s_data\deep.txt_00448e78, str="data\\deep.txt"
00414d5d  e84ef9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d62  68688e4400                PUSH s_data\john.txt_00448e68  ; s_data\john.txt_00448e68, str="data\\john.txt"
00414d67  e844f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d6c  83c440                    ADD ESP,0x40
00414d6f  68588e4400                PUSH s_data\henry.txt_00448e58  ; s_data\henry.txt_00448e58, str="data\\henry.txt"
00414d74  e837f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d79  68488e4400                PUSH s_data\rudolf.txt_00448e48  ; s_data\rudolf.txt_00448e48, str="data\\rudolf.txt"
00414d7e  e82df9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d83  68388e4400                PUSH s_data\louis.txt_00448e38  ; s_data\louis.txt_00448e38, str="data\\louis.txt"
00414d88  e823f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d8d  68288e4400                PUSH s_data\firen.txt_00448e28  ; s_data\firen.txt_00448e28, str="data\\firen.txt"
00414d92  e819f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414d97  68188e4400                PUSH s_data\freeze.txt_00448e18  ; s_data\freeze.txt_00448e18, str="data\\freeze.txt"
00414d9c  e80ff9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414da1  68088e4400                PUSH s_data\dennis.txt_00448e08  ; s_data\dennis.txt_00448e08, str="data\\dennis.txt"
00414da6  e805f9ffff                CALL FUN_004146b0  ; FUN_004146b0
00414dab  68f88d4400                PUSH s_data\woody.txt_00448df8  ; s_data\woody.txt_00448df8, str="data\\woody.txt"
00414db0  e8fbf8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414db5  68e88d4400                PUSH s_data\davis.txt_00448de8  ; s_data\davis.txt_00448de8, str="data\\davis.txt"
00414dba  e8f1f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414dbf  68d48d4400                PUSH s_data\weapon0.txt_00448dd4  ; s_data\weapon0.txt_00448dd4, str="data\\weapon0.txt"
00414dc4  e8e7f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414dc9  68c08d4400                PUSH s_data\weapon2.txt_00448dc0  ; s_data\weapon2.txt_00448dc0, str="data\\weapon2.txt"
00414dce  e8ddf8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414dd3  68ac8d4400                PUSH s_data\weapon4.txt_00448dac  ; s_data\weapon4.txt_00448dac, str="data\\weapon4.txt"
00414dd8  e8d3f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ddd  68988d4400                PUSH s_data\weapon5.txt_00448d98  ; s_data\weapon5.txt_00448d98, str="data\\weapon5.txt"
00414de2  e8c9f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414de7  68848d4400                PUSH s_data\weapon6.txt_00448d84  ; s_data\weapon6.txt_00448d84, str="data\\weapon6.txt"
00414dec  e8bff8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414df1  68708d4400                PUSH s_data\weapon1.txt_00448d70  ; s_data\weapon1.txt_00448d70, str="data\\weapon1.txt"
00414df6  e8b5f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414dfb  685c8d4400                PUSH s_data\weapon3.txt_00448d5c  ; s_data\weapon3.txt_00448d5c, str="data\\weapon3.txt"
00414e00  e8abf8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e05  68488d4400                PUSH s_data\weapon8.txt_00448d48  ; s_data\weapon8.txt_00448d48, str="data\\weapon8.txt"
00414e0a  e8a1f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e0f  83c440                    ADD ESP,0x40
00414e12  68348d4400                PUSH s_data\weapon9.txt_00448d34  ; s_data\weapon9.txt_00448d34, str="data\\weapon9.txt"
00414e17  e894f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e1c  68208d4400                PUSH s_data\weapon10.txt_00448d20  ; s_data\weapon10.txt_00448d20, str="data\\weapon10.txt"
00414e21  e88af8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e26  680c8d4400                PUSH s_data\weapon11.txt_00448d0c  ; s_data\weapon11.txt_00448d0c, str="data\\weapon11.txt"
00414e2b  e880f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e30  68f88c4400                PUSH s_data\criminal.txt_00448cf8  ; s_data\criminal.txt_00448cf8, str="data\\criminal.txt"
00414e35  e876f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e3a  68e48c4400                PUSH s_data\john_ball.txt_00448ce4  ; s_data\john_ball.txt_00448ce4, str="data\\john_ball.txt"
00414e3f  e86cf8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e44  68cc8c4400                PUSH s_data\henry_arrow1.txt_00448ccc  ; s_data\henry_arrow1.txt_00448ccc, str="data\\henry_arrow1.txt"
00414e49  e862f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e4e  68b48c4400                PUSH s_data\rudolf_weapon.txt_00448cb4  ; s_data\rudolf_weapon.txt_00448cb4, str="data\\rudolf_weapon.txt"
00414e53  e858f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e58  68a08c4400                PUSH s_data\deep_ball.txt_00448ca0  ; s_data\deep_ball.txt_00448ca0, str="data\\deep_ball.txt"
00414e5d  e84ef8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e62  688c8c4400                PUSH s_data\henry_wind.txt_00448c8c  ; s_data\henry_wind.txt_00448c8c, str="data\\henry_wind.txt"
00414e67  e844f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e6c  68748c4400                PUSH s_data\dennis_ball.txt_00448c74  ; s_data\dennis_ball.txt_00448c74, str="data\\dennis_ball.txt"
00414e71  e83af8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e76  68608c4400                PUSH s_data\woody_ball.txt_00448c60  ; s_data\woody_ball.txt_00448c60, str="data\\woody_ball.txt"
00414e7b  e830f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e80  684c8c4400                PUSH s_data\davis_ball.txt_00448c4c  ; s_data\davis_ball.txt_00448c4c, str="data\\davis_ball.txt"
00414e85  e826f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e8a  68348c4400                PUSH s_data\henry_arrow2.txt_00448c34  ; s_data\henry_arrow2.txt_00448c34, str="data\\henry_arrow2.txt"
00414e8f  e81cf8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e94  681c8c4400                PUSH s_data\freeze_ball.txt_00448c1c  ; s_data\freeze_ball.txt_00448c1c, str="data\\freeze_ball.txt"
00414e99  e812f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414e9e  68088c4400                PUSH s_data\firen_ball.txt_00448c08  ; s_data\firen_ball.txt_00448c08, str="data\\firen_ball.txt"
00414ea3  e808f8ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ea8  68f08b4400                PUSH s_data\firen_flame.txt_00448bf0  ; s_data\firen_flame.txt_00448bf0, str="data\\firen_flame.txt"
00414ead  e8fef7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414eb2  83c440                    ADD ESP,0x40
00414eb5  68d88b4400                PUSH s_data\freeze_column.txt_00448bd8  ; s_data\freeze_column.txt_00448bd8, str="data\\freeze_column.txt"
00414eba  e8f1f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ebf  68c48b4400                PUSH s_data\weapon7.txt_00448bc4  ; s_data\weapon7.txt_00448bc4, str="data\\weapon7.txt"
00414ec4  e8e7f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ec9  68ac8b4400                PUSH s_data\john_biscuit.txt_00448bac  ; s_data\john_biscuit.txt_00448bac, str="data\\john_biscuit.txt"
00414ece  e8ddf7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ed3  68948b4400                PUSH s_data\dennis_chase.txt_00448b94  ; s_data\dennis_chase.txt_00448b94, str="data\\dennis_chase.txt"
00414ed8  e8d3f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414edd  68808b4400                PUSH s_data\jack_ball.txt_00448b80  ; s_data\jack_ball.txt_00448b80, str="data\\jack_ball.txt"
00414ee2  e8c9f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ee7  686c8b4400                PUSH s_data\jan_chaseh.txt_00448b6c  ; s_data\jan_chaseh.txt_00448b6c, str="data\\jan_chaseh.txt"
00414eec  e8bff7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414ef1  68588b4400                PUSH s_data\jan_chase.txt_00448b58  ; s_data\jan_chase.txt_00448b58, str="data\\jan_chase.txt"
00414ef6  e8b5f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414efb  68408b4400                PUSH s_data\firzen_chasef.txt_00448b40  ; s_data\firzen_chasef.txt_00448b40, str="data\\firzen_chasef.txt"
00414f00  e8abf7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f05  68288b4400                PUSH s_data\firzen_chasei.txt_00448b28  ; s_data\firzen_chasei.txt_00448b28, str="data\\firzen_chasei.txt"
00414f0a  e8a1f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f0f  68108b4400                PUSH s_data\firzen_ball.txt_00448b10  ; s_data\firzen_ball.txt_00448b10, str="data\\firzen_ball.txt"
00414f14  e897f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f19  68fc8a4400                PUSH s_data\bat_ball.txt_00448afc  ; s_data\bat_ball.txt_00448afc, str="data\\bat_ball.txt"
00414f1e  e88df7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f23  68e88a4400                PUSH s_data\bat_chase.txt_00448ae8  ; s_data\bat_chase.txt_00448ae8, str="data\\bat_chase.txt"
00414f28  e883f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f2d  68d08a4400                PUSH s_data\justin_ball.txt_00448ad0  ; s_data\justin_ball.txt_00448ad0, str="data\\justin_ball.txt"
00414f32  e879f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f37  68b88a4400                PUSH s_data\julian_ball.txt_00448ab8  ; s_data\julian_ball.txt_00448ab8, str="data\\julian_ball.txt"
00414f3c  e86ff7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f41  68a08a4400                PUSH s_data\julian_ball2.txt_00448aa0  ; s_data\julian_ball2.txt_00448aa0, str="data\\julian_ball2.txt"
00414f46  e865f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f4b  68908a4400                PUSH s_data\etc.txt_00448a90  ; s_data\etc.txt_00448a90, str="data\\etc.txt"
00414f50  e85bf7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f55  83c440                    ADD ESP,0x40
00414f58  68788a4400                PUSH s_data\broken_weapon.txt_00448a78  ; s_data\broken_weapon.txt_00448a78, str="data\\broken_weapon.txt"
00414f5d  e84ef7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f62  68648a4400                PUSH s_bg\sys\hkc\bg.txt_00448a64  ; s_bg\sys\hkc\bg.txt_00448a64, str="bg\\sys\\hkc\\bg.txt"
00414f67  e844f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f6c  68508a4400                PUSH s_bg\sys\sp\bg.txt_00448a50  ; s_bg\sys\sp\bg.txt_00448a50, str="bg\\sys\\sp\\bg.txt"
00414f71  e83af7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f76  683c8a4400                PUSH s_bg\sys\lf\bg.txt_00448a3c  ; s_bg\sys\lf\bg.txt_00448a3c, str="bg\\sys\\lf\\bg.txt"
00414f7b  e830f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f80  68288a4400                PUSH s_bg\sys\gw\bg.txt_00448a28  ; s_bg\sys\gw\bg.txt_00448a28, str="bg\\sys\\gw\\bg.txt"
00414f85  e826f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f8a  68148a4400                PUSH s_bg\sys\qi\bg.txt_00448a14  ; s_bg\sys\qi\bg.txt_00448a14, str="bg\\sys\\qi\\bg.txt"
00414f8f  e81cf7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f94  68008a4400                PUSH s_bg\sys\ft\bg.txt_00448a00  ; s_bg\sys\ft\bg.txt_00448a00, str="bg\\sys\\ft\\bg.txt"
00414f99  e812f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414f9e  68ec894400                PUSH s_bg\sys\cuhk\bg.txt_004489ec  ; s_bg\sys\cuhk\bg.txt_004489ec, str="bg\\sys\\cuhk\\bg.txt"
00414fa3  e808f7ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fa8  68d8894400                PUSH s_bg\sys\thv\bg.txt_004489d8  ; s_bg\sys\thv\bg.txt_004489d8, str="bg\\sys\\thv\\bg.txt"
00414fad  e8fef6ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fb2  68c0894400                PUSH s_bg\template\1\bg.txt_004489c0  ; s_bg\template\1\bg.txt_004489c0, str="bg\\template\\1\\bg.txt"
00414fb7  e8f4f6ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fbc  68a8894400                PUSH s_bg\template\2\bg.txt_004489a8  ; s_bg\template\2\bg.txt_004489a8, str="bg\\template\\2\\bg.txt"
00414fc1  e8eaf6ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fc6  6890894400                PUSH s_bg\template\3\bg.txt_00448990  ; s_bg\template\3\bg.txt_00448990, str="bg\\template\\3\\bg.txt"
00414fcb  e8e0f6ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fd0  6880894400                PUSH s_data\data.txt_00448980  ; s_data\data.txt_00448980, str="data\\data.txt"
00414fd5  e8d6f6ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fda  83c434                    ADD ESP,0x34
00414fdd  eb0d                      JMP LAB_00414fec
LAB_00414fdf:
00414fdf  6828f64400                PUSH DAT_0044f628  ; DAT_0044f628
00414fe4  e8c7f6ffff                CALL FUN_004146b0  ; FUN_004146b0
00414fe9  83c404                    ADD ESP,0x4
LAB_00414fec:
00414fec  891d20f84400              MOV dword ptr [DAT_0044f820],EBX  ; DAT_0044f820
LAB_00414ff2:
00414ff2  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00414ff8  8d4c2408                  LEA ECX,[ESP + 0x8]
00414ffc  686c894400                PUSH s_Encrp_what_file?_0044896c  ; s_Encrp_what_file?_0044896c, str="Encrp what file? "
00415001  51                        PUSH ECX
00415002  ffd6                      CALL ESI
00415004  6a46                      PUSH 0x46
00415006  6a46                      PUSH 0x46
00415008  68ff646400                PUSH Rsrc_Bitmap_MENU_CLIP5_404.ImageData[2275]  ; Rsrc_Bitmap_MENU_CLIP5_404.ImageData[2275]
0041500d  e9c4000000                JMP LAB_004150d6
LAB_00415012:
00415012  83f802                    CMP EAX,0x2
00415015  0f85fa000000              JNZ LAB_00415115
0041501b  a11cf84400                MOV EAX,[DAT_0044f81c]  ; DAT_0044f81c
00415020  33f6                      XOR ESI,ESI
LAB_00415022:
00415022  80be7853450064            CMP byte ptr [ESI + DAT_00455378],0x64  ; DAT_00455378, DAT_00455379
00415029  7553                      JNZ LAB_0041507e
0041502b  56                        PUSH ESI
0041502c  e81ff4ffff                CALL FUN_00414450  ; FUN_00414450
00415031  0fbec8                    MOVSX ECX,AL
00415034  a11cf84400                MOV EAX,[DAT_0044f81c]  ; DAT_0044f81c
00415039  83c404                    ADD ESP,0x4
0041503c  3bcb                      CMP ECX,EBX
0041503e  7420                      JZ LAB_00415060
00415040  83fe08                    CMP ESI,0x8
00415043  7420                      JZ LAB_00415065
00415045  83f832                    CMP EAX,0x32
00415048  7d16                      JGE LAB_00415060
0041504a  83fe0d                    CMP ESI,0xd
0041504d  7411                      JZ LAB_00415060
0041504f  888828f64400              MOV byte ptr [EAX + DAT_0044f628],CL  ; DAT_0044f628
00415055  889829f64400              MOV byte ptr [EAX + DAT_0044f629],BL  ; DAT_0044f629
0041505b  83c001                    ADD EAX,0x1
0041505e  eb12                      JMP LAB_00415072
LAB_00415060:
00415060  83fe08                    CMP ESI,0x8
00415063  7519                      JNZ LAB_0041507e
LAB_00415065:
00415065  3bc3                      CMP EAX,EBX
00415067  7e15                      JLE LAB_0041507e
00415069  889827f64400              MOV byte ptr [EAX + DAT_0044f627],BL  ; DAT_0044f627
0041506f  83e801                    SUB EAX,0x1
LAB_00415072:
00415072  a31cf84400                MOV [DAT_0044f81c],EAX  ; DAT_0044f81c
00415077  c6867853450075            MOV byte ptr [ESI + DAT_00455378],0x75  ; DAT_00455378
LAB_0041507e:
0041507e  83c601                    ADD ESI,0x1
00415081  81fe2c010000              CMP ESI,0x12c
00415087  7c99                      JL LAB_00415022
00415089  803d8553450064            CMP byte ptr [DAT_00455385],0x64  ; DAT_00455385
00415090  7529                      JNZ LAB_004150bb
00415092  3bc3                      CMP EAX,EBX
00415094  7509                      JNZ LAB_0041509f
00415096  c6058553450075            MOV byte ptr [DAT_00455385],0x75  ; DAT_00455385
0041509d  eb16                      JMP LAB_004150b5
LAB_0041509f:
0041509f  7e1a                      JLE LAB_004150bb
004150a1  6828f64400                PUSH DAT_0044f628  ; DAT_0044f628
004150a6  c6058553450075            MOV byte ptr [DAT_00455385],0x75  ; DAT_00455385
004150ad  e8eef7ffff                CALL FUN_004148a0  ; FUN_004148a0
004150b2  83c404                    ADD ESP,0x4
LAB_004150b5:
004150b5  891d20f84400              MOV dword ptr [DAT_0044f820],EBX  ; DAT_0044f820
LAB_004150bb:
004150bb  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004150c1  8d4c2408                  LEA ECX,[ESP + 0x8]
004150c5  6858894400                PUSH s_Decrp_what_file?_00448958  ; s_Decrp_what_file?_00448958, str="Decrp what file? "
004150ca  51                        PUSH ECX
004150cb  ffd6                      CALL ESI
004150cd  6a46                      PUSH 0x46
004150cf  6a46                      PUSH 0x46
004150d1  6800ffaa00                PUSH 0xaaff00
LAB_004150d6:
004150d6  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004150db  53                        PUSH EBX
004150dc  8d542420                  LEA EDX,[ESP + 0x20]
004150e0  52                        PUSH EDX
004150e1  50                        PUSH EAX
004150e2  e8a9c1feff                CALL FUN_00401290  ; FUN_00401290
004150e7  6828f64400                PUSH DAT_0044f628  ; DAT_0044f628
004150ec  8d4c242c                  LEA ECX,[ESP + 0x2c]
004150f0  6854894400                PUSH DAT_00448954  ; DAT_00448954, str="%s_"
004150f5  51                        PUSH ECX
004150f6  ffd6                      CALL ESI
004150f8  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
004150fd  6a5a                      PUSH 0x5a
004150ff  6a50                      PUSH 0x50
00415101  6896beff00                PUSH 0xffbe96
00415106  53                        PUSH EBX
00415107  8d542444                  LEA EDX,[ESP + 0x44]
0041510b  52                        PUSH EDX
0041510c  50                        PUSH EAX
0041510d  e87ec1feff                CALL FUN_00401290  ; FUN_00401290
00415112  83c444                    ADD ESP,0x44
LAB_00415115:
00415115  5e                        POP ESI
LAB_00415116:
00415116  8b0d48834500              MOV ECX,dword ptr [DAT_00458348]  ; DAT_00458348
0041511c  51                        PUSH ECX
0041511d  e81e980200                CALL FUN_0043e940  ; FUN_0043e940
00415122  8b8c2434010000            MOV ECX,dword ptr [ESP + local_4]
00415129  83c404                    ADD ESP,0x4
0041512c  5b                        POP EBX
0041512d  33cc                      XOR ECX,ESP
0041512f  e87eff0200                CALL __security_check_cookie  ; __security_check_cookie
00415134  81c430010000              ADD ESP,0x130
0041513a  c20400                    RET 0x4
