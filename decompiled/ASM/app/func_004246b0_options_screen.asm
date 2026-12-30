; Function: options_screen (FUN_004246b0)
; Entry: 0x004246b0
; Size: 20570 bytes

FUN_004246b0:
004246b0  6aff                      PUSH -0x1
004246b2  6880604400                PUSH LAB_00446080
004246b7  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
004246bd  50                        PUSH EAX
004246be  81ec04040000              SUB ESP,0x404
004246c4  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004246c9  33c4                      XOR EAX,ESP
004246cb  89842400040000            MOV dword ptr [ESP + local_10],EAX
004246d2  53                        PUSH EBX
004246d3  55                        PUSH EBP
004246d4  56                        PUSH ESI
004246d5  57                        PUSH EDI
004246d6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004246db  33c4                      XOR EAX,ESP
004246dd  50                        PUSH EAX
004246de  8d842418040000            LEA EAX,[ESP + 0x418]
004246e5  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
004246eb  8bbc2428040000            MOV EDI,dword ptr [ESP + Stack[0x4]]
004246f2  8bf1                      MOV ESI,ECX
004246f4  8b06                      MOV EAX,dword ptr [ESI]
004246f6  83f801                    CMP EAX,0x1
004246f9  89742418                  MOV dword ptr [ESP + local_40c],ESI
004246fd  897c2420                  MOV dword ptr [ESP + local_404],EDI
00424701  7538                      JNZ LAB_0042473b
00424703  e808f2ffff                CALL FUN_00423910  ; FUN_00423910
00424708  8b0d8c114500              MOV ECX,dword ptr [DAT_0045118c]  ; DAT_0045118c
0042470e  57                        PUSH EDI
0042470f  33db                      XOR EBX,EBX
00424711  53                        PUSH EBX
00424712  53                        PUSH EBX
00424713  6aff                      PUSH -0x1
00424715  53                        PUSH EBX
00424716  53                        PUSH EBX
00424717  e8f4a80100                CALL FUN_0043f010  ; FUN_0043f010
0042471c  57                        PUSH EDI
0042471d  c70602000000              MOV dword ptr [ESI],0x2
00424723  e878e1fdff                CALL FUN_004028a0  ; FUN_004028a0
00424728  a148834500                MOV EAX,[DAT_00458348]  ; DAT_00458348
0042472d  50                        PUSH EAX
0042472e  e80da20100                CALL FUN_0043e940  ; FUN_0043e940
00424733  83c408                    ADD ESP,0x8
00424736  e9a3400000                JMP LAB_004287de
LAB_0042473b:
0042473b  83f802                    CMP EAX,0x2
0042473e  7515                      JNZ LAB_00424755
00424740  57                        PUSH EDI
00424741  e84a75ffff                CALL FUN_0041bc90  ; FUN_0041bc90
00424746  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
00424750  e989400000                JMP LAB_004287de
LAB_00424755:
00424755  b901000000                MOV ECX,0x1
0042475a  2b0df8114500              SUB ECX,dword ptr [DAT_004511f8]  ; DAT_004511f8
00424760  83ceff                    OR ESI,0xffffffff
00424763  33db                      XOR EBX,EBX
00424765  391d68d04400              CMP dword ptr [DAT_0044d068],EBX  ; DAT_0044d068
0042476b  890df8114500              MOV dword ptr [DAT_004511f8],ECX  ; DAT_004511f8
00424771  8d6e14                    LEA EBP,[ESI + 0x14]
00424774  0f8421290000              JZ LAB_0042709b
0042477a  68501f0000                PUSH 0x1f50
0042477f  e828090200                CALL operator_new  ; operator_new
00424784  83c404                    ADD ESP,0x4
00424787  89442414                  MOV dword ptr [ESP + local_410],EAX
0042478b  3bc3                      CMP EAX,EBX
0042478d  899c2420040000            MOV dword ptr [ESP + local_4],EBX
00424794  7411                      JZ LAB_004247a7
00424796  53                        PUSH EBX
00424797  68b0994400                PUSH s_LF2_CURSOR_004499b0  ; s_LF2_CURSOR_004499b0, str="LF2_CURSOR"
0042479c  6a40                      PUSH 0x40
0042479e  8bc8                      MOV ECX,EAX
004247a0  e8aba60100                CALL FUN_0043ee50  ; FUN_0043ee50
004247a5  eb02                      JMP LAB_004247a9
LAB_004247a7:
004247a7  33c0                      XOR EAX,EAX
LAB_004247a9:
004247a9  68501f0000                PUSH 0x1f50
004247ae  89b42424040000            MOV dword ptr [ESP + local_4],ESI
004247b5  a370114500                MOV [DAT_00451170],EAX  ; DAT_00451170
004247ba  66c705c0fc44003100        MOV word ptr [DAT_0044fcc0],0x31  ; DAT_0044fcc0
004247c3  66c705cbfc44003200        MOV word ptr [DAT_0044fccb],0x32  ; DAT_0044fccb
004247cc  66c705d6fc44003300        MOV word ptr [DAT_0044fcd6],0x33  ; DAT_0044fcd6
004247d5  66c705e1fc44003400        MOV word ptr [DAT_0044fce1],0x34  ; DAT_0044fce1
004247de  66c705ecfc44003500        MOV word ptr [DAT_0044fcec],0x35  ; DAT_0044fcec
004247e7  66c705f7fc44003600        MOV word ptr [DAT_0044fcf7],0x36  ; DAT_0044fcf7
004247f0  66c70502fd44003700        MOV word ptr [DAT_0044fd02],0x37  ; DAT_0044fd02
004247f9  66c7050dfd44003800        MOV word ptr [DAT_0044fd0d],0x38  ; DAT_0044fd0d
00424802  e8a5080200                CALL operator_new  ; operator_new
00424807  83c404                    ADD ESP,0x4
0042480a  89442414                  MOV dword ptr [ESP + local_410],EAX
0042480e  3bc3                      CMP EAX,EBX
00424810  c784242004000001000000    MOV dword ptr [ESP + local_4],0x1
0042481b  7411                      JZ LAB_0042482e
0042481d  53                        PUSH EBX
0042481e  68a4994400                PUSH s_MENU_CLIP_004499a4  ; s_MENU_CLIP_004499a4, str="MENU_CLIP"
00424823  6a40                      PUSH 0x40
00424825  8bc8                      MOV ECX,EAX
00424827  e824a60100                CALL FUN_0043ee50  ; FUN_0043ee50
0042482c  eb02                      JMP LAB_00424830
LAB_0042482e:
0042482e  33c0                      XOR EAX,EAX
LAB_00424830:
00424830  68501f0000                PUSH 0x1f50
00424835  89b42424040000            MOV dword ptr [ESP + local_4],ESI
0042483c  a3a0114500                MOV [DAT_004511a0],EAX  ; DAT_004511a0
00424841  e866080200                CALL operator_new  ; operator_new
00424846  83c404                    ADD ESP,0x4
00424849  89442414                  MOV dword ptr [ESP + local_410],EAX
0042484d  3bc3                      CMP EAX,EBX
0042484f  c784242004000002000000    MOV dword ptr [ESP + local_4],0x2
0042485a  7411                      JZ LAB_0042486d
0042485c  53                        PUSH EBX
0042485d  6898994400                PUSH s_MENU_CLIP2_00449998  ; s_MENU_CLIP2_00449998, str="MENU_CLIP2"
00424862  6a40                      PUSH 0x40
00424864  8bc8                      MOV ECX,EAX
00424866  e8e5a50100                CALL FUN_0043ee50  ; FUN_0043ee50
0042486b  eb02                      JMP LAB_0042486f
LAB_0042486d:
0042486d  33c0                      XOR EAX,EAX
LAB_0042486f:
0042486f  68501f0000                PUSH 0x1f50
00424874  89b42424040000            MOV dword ptr [ESP + local_4],ESI
0042487b  a368114500                MOV [DAT_00451168],EAX  ; DAT_00451168
00424880  e827080200                CALL operator_new  ; operator_new
00424885  83c404                    ADD ESP,0x4
00424888  89442414                  MOV dword ptr [ESP + local_410],EAX
0042488c  3bc3                      CMP EAX,EBX
0042488e  c784242004000003000000    MOV dword ptr [ESP + local_4],0x3
00424899  7411                      JZ LAB_004248ac
0042489b  53                        PUSH EBX
0042489c  688c994400                PUSH s_MENU_CLIP3_0044998c  ; s_MENU_CLIP3_0044998c, str="MENU_CLIP3"
004248a1  6a40                      PUSH 0x40
004248a3  8bc8                      MOV ECX,EAX
004248a5  e8a6a50100                CALL FUN_0043ee50  ; FUN_0043ee50
004248aa  eb02                      JMP LAB_004248ae
LAB_004248ac:
004248ac  33c0                      XOR EAX,EAX
LAB_004248ae:
004248ae  68501f0000                PUSH 0x1f50
004248b3  89b42424040000            MOV dword ptr [ESP + local_4],ESI
004248ba  a378114500                MOV [DAT_00451178],EAX  ; DAT_00451178
004248bf  e8e8070200                CALL operator_new  ; operator_new
004248c4  83c404                    ADD ESP,0x4
004248c7  89442414                  MOV dword ptr [ESP + local_410],EAX
004248cb  3bc3                      CMP EAX,EBX
004248cd  c784242004000004000000    MOV dword ptr [ESP + local_4],0x4
004248d8  7411                      JZ LAB_004248eb
004248da  53                        PUSH EBX
004248db  6880994400                PUSH s_MENU_CLIP4_00449980  ; s_MENU_CLIP4_00449980, str="MENU_CLIP4"
004248e0  6a40                      PUSH 0x40
004248e2  8bc8                      MOV ECX,EAX
004248e4  e867a50100                CALL FUN_0043ee50  ; FUN_0043ee50
004248e9  eb02                      JMP LAB_004248ed
LAB_004248eb:
004248eb  33c0                      XOR EAX,EAX
LAB_004248ed:
004248ed  68501f0000                PUSH 0x1f50
004248f2  89b42424040000            MOV dword ptr [ESP + local_4],ESI
004248f9  a36c114500                MOV [DAT_0045116c],EAX  ; DAT_0045116c
004248fe  e8a9070200                CALL operator_new  ; operator_new
00424903  83c404                    ADD ESP,0x4
00424906  89442414                  MOV dword ptr [ESP + local_410],EAX
0042490a  3bc3                      CMP EAX,EBX
0042490c  c784242004000005000000    MOV dword ptr [ESP + local_4],0x5
00424917  7411                      JZ LAB_0042492a
00424919  53                        PUSH EBX
0042491a  6874994400                PUSH s_MENU_CLIP5_00449974  ; s_MENU_CLIP5_00449974, str="MENU_CLIP5"
0042491f  6a40                      PUSH 0x40
00424921  8bc8                      MOV ECX,EAX
00424923  e828a50100                CALL FUN_0043ee50  ; FUN_0043ee50
00424928  eb02                      JMP LAB_0042492c
LAB_0042492a:
0042492a  33c0                      XOR EAX,EAX
LAB_0042492c:
0042492c  68501f0000                PUSH 0x1f50
00424931  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00424938  a37c114500                MOV [DAT_0045117c],EAX  ; DAT_0045117c
0042493d  e86a070200                CALL operator_new  ; operator_new
00424942  83c404                    ADD ESP,0x4
00424945  89442414                  MOV dword ptr [ESP + local_410],EAX
00424949  3bc3                      CMP EAX,EBX
0042494b  c784242004000006000000    MOV dword ptr [ESP + local_4],0x6
00424956  7411                      JZ LAB_00424969
00424958  53                        PUSH EBX
00424959  6868994400                PUSH s_MENU_CLIP6_00449968  ; s_MENU_CLIP6_00449968, str="MENU_CLIP6"
0042495e  6a40                      PUSH 0x40
00424960  8bc8                      MOV ECX,EAX
00424962  e8e9a40100                CALL FUN_0043ee50  ; FUN_0043ee50
00424967  eb02                      JMP LAB_0042496b
LAB_00424969:
00424969  33c0                      XOR EAX,EAX
LAB_0042496b:
0042496b  68501f0000                PUSH 0x1f50
00424970  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00424977  a3a4114500                MOV [DAT_004511a4],EAX  ; DAT_004511a4
0042497c  e82b070200                CALL operator_new  ; operator_new
00424981  83c404                    ADD ESP,0x4
00424984  89442414                  MOV dword ptr [ESP + local_410],EAX
00424988  3bc3                      CMP EAX,EBX
0042498a  c784242004000007000000    MOV dword ptr [ESP + local_4],0x7
00424995  7411                      JZ LAB_004249a8
00424997  53                        PUSH EBX
00424998  685c994400                PUSH s_MENU_CLIP7_0044995c  ; s_MENU_CLIP7_0044995c, str="MENU_CLIP7"
0042499d  6a40                      PUSH 0x40
0042499f  8bc8                      MOV ECX,EAX
004249a1  e8aaa40100                CALL FUN_0043ee50  ; FUN_0043ee50
004249a6  eb02                      JMP LAB_004249aa
LAB_004249a8:
004249a8  33c0                      XOR EAX,EAX
LAB_004249aa:
004249aa  68501f0000                PUSH 0x1f50
004249af  89b42424040000            MOV dword ptr [ESP + local_4],ESI
004249b6  a388114500                MOV [DAT_00451188],EAX  ; DAT_00451188
004249bb  e8ec060200                CALL operator_new  ; operator_new
004249c0  83c404                    ADD ESP,0x4
004249c3  89442414                  MOV dword ptr [ESP + local_410],EAX
004249c7  3bc3                      CMP EAX,EBX
004249c9  c784242004000008000000    MOV dword ptr [ESP + local_4],0x8
004249d4  7411                      JZ LAB_004249e7
004249d6  53                        PUSH EBX
004249d7  6850994400                PUSH s_MENU_WAIT_00449950  ; s_MENU_WAIT_00449950, str="MENU_WAIT"
004249dc  6a40                      PUSH 0x40
004249de  8bc8                      MOV ECX,EAX
004249e0  e86ba40100                CALL FUN_0043ee50  ; FUN_0043ee50
004249e5  eb02                      JMP LAB_004249e9
LAB_004249e7:
004249e7  33c0                      XOR EAX,EAX
LAB_004249e9:
004249e9  68501f0000                PUSH 0x1f50
004249ee  89b42424040000            MOV dword ptr [ESP + local_4],ESI
004249f5  a38c114500                MOV [DAT_0045118c],EAX  ; DAT_0045118c
004249fa  e8ad060200                CALL operator_new  ; operator_new
004249ff  83c404                    ADD ESP,0x4
00424a02  89442414                  MOV dword ptr [ESP + local_410],EAX
00424a06  3bc3                      CMP EAX,EBX
00424a08  c784242004000009000000    MOV dword ptr [ESP + local_4],0x9
00424a13  7411                      JZ LAB_00424a26
00424a15  53                        PUSH EBX
00424a16  6848994400                PUSH s_SLOGAN_00449948  ; s_SLOGAN_00449948, str="SLOGAN"
00424a1b  6a40                      PUSH 0x40
00424a1d  8bc8                      MOV ECX,EAX
00424a1f  e82ca40100                CALL FUN_0043ee50  ; FUN_0043ee50
00424a24  eb02                      JMP LAB_00424a28
LAB_00424a26:
00424a26  33c0                      XOR EAX,EAX
LAB_00424a28:
00424a28  68501f0000                PUSH 0x1f50
00424a2d  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00424a34  a39c114500                MOV [DAT_0045119c],EAX  ; DAT_0045119c
00424a39  e86e060200                CALL operator_new  ; operator_new
00424a3e  83c404                    ADD ESP,0x4
00424a41  89442414                  MOV dword ptr [ESP + local_410],EAX
00424a45  3bc3                      CMP EAX,EBX
00424a47  c78424200400000a000000    MOV dword ptr [ESP + local_4],0xa
00424a52  7411                      JZ LAB_00424a65
00424a54  53                        PUSH EBX
00424a55  6840994400                PUSH s_ENDING_00449940  ; s_ENDING_00449940, str="ENDING"
00424a5a  6a40                      PUSH 0x40
00424a5c  8bc8                      MOV ECX,EAX
00424a5e  e8eda30100                CALL FUN_0043ee50  ; FUN_0043ee50
00424a63  eb02                      JMP LAB_00424a67
LAB_00424a65:
00424a65  33c0                      XOR EAX,EAX
LAB_00424a67:
00424a67  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424a6d  a390114500                MOV [DAT_00451190],EAX  ; DAT_00451190
00424a72  895a10                    MOV dword ptr [EDX + 0x10],EBX
00424a75  a19c114500                MOV EAX,[DAT_0045119c]  ; DAT_0045119c
00424a7a  8998e0070000              MOV dword ptr [EAX + 0x7e0],EBX
00424a80  8b0d9c114500              MOV ECX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424a86  b82a010000                MOV EAX,0x12a
00424a8b  8981b00f0000              MOV dword ptr [ECX + 0xfb0],EAX
00424a91  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424a97  b984000000                MOV ECX,0x84
00424a9c  898a80170000              MOV dword ptr [EDX + 0x1780],ECX
00424aa2  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424aa8  be2b010000                MOV ESI,0x12b
00424aad  897214                    MOV dword ptr [EDX + 0x14],ESI
00424ab0  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424ab6  899ae4070000              MOV dword ptr [EDX + 0x7e4],EBX
00424abc  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424ac2  8982b40f0000              MOV dword ptr [EDX + 0xfb4],EAX
00424ac8  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424ace  898a84170000              MOV dword ptr [EDX + 0x1784],ECX
00424ad4  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424ada  895a18                    MOV dword ptr [EDX + 0x18],EBX
00424add  8b3d9c114500              MOV EDI,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424ae3  ba85000000                MOV EDX,0x85
00424ae8  8997e8070000              MOV dword ptr [EDI + 0x7e8],EDX
00424aee  8b3d9c114500              MOV EDI,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424af4  8987b80f0000              MOV dword ptr [EDI + 0xfb8],EAX
00424afa  8b3d9c114500              MOV EDI,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424b00  898f88170000              MOV dword ptr [EDI + 0x1788],ECX
00424b06  8b3d9c114500              MOV EDI,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424b0c  89771c                    MOV dword ptr [EDI + 0x1c],ESI
00424b0f  8b359c114500              MOV ESI,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424b15  8996ec070000              MOV dword ptr [ESI + 0x7ec],EDX
00424b1b  8b159c114500              MOV EDX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424b21  8982bc0f0000              MOV dword ptr [EDX + 0xfbc],EAX
00424b27  a19c114500                MOV EAX,[DAT_0045119c]  ; DAT_0045119c
00424b2c  89888c170000              MOV dword ptr [EAX + 0x178c],ECX
00424b32  8b0d9c114500              MOV ECX,dword ptr [DAT_0045119c]  ; DAT_0045119c
00424b38  c7410c04000000            MOV dword ptr [ECX + 0xc],0x4
00424b3f  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b45  895a10                    MOV dword ptr [EDX + 0x10],EBX
00424b48  a190114500                MOV EAX,[DAT_00451190]  ; DAT_00451190
00424b4d  8998e0070000              MOV dword ptr [EAX + 0x7e0],EBX
00424b53  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b59  b892010000                MOV EAX,0x192
00424b5e  8981b00f0000              MOV dword ptr [ECX + 0xfb0],EAX
00424b64  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b6a  c7828017000042000000      MOV dword ptr [EDX + 0x1780],0x42
00424b74  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b7a  895914                    MOV dword ptr [ECX + 0x14],EBX
00424b7d  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b83  c782e407000043000000      MOV dword ptr [EDX + 0x7e4],0x43
00424b8d  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b93  8981b40f0000              MOV dword ptr [ECX + 0xfb4],EAX
00424b99  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424b9f  c782841700005b000000      MOV dword ptr [EDX + 0x1784],0x5b
00424ba9  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
00424baf  895918                    MOV dword ptr [ECX + 0x18],EBX
00424bb2  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424bb8  c782e80700009f000000      MOV dword ptr [EDX + 0x7e8],0x9f
00424bc2  8b0d90114500              MOV ECX,dword ptr [DAT_00451190]  ; DAT_00451190
00424bc8  8981b80f0000              MOV dword ptr [ECX + 0xfb8],EAX
00424bce  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424bd4  c782881700009c000000      MOV dword ptr [EDX + 0x1788],0x9c
00424bde  a190114500                MOV EAX,[DAT_00451190]  ; DAT_00451190
00424be3  89581c                    MOV dword ptr [EAX + 0x1c],EBX
00424be6  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424bec  b93c010000                MOV ECX,0x13c
00424bf1  898aec070000              MOV dword ptr [EDX + 0x7ec],ECX
00424bf7  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424bfd  b8a3010000                MOV EAX,0x1a3
00424c02  8982bc0f0000              MOV dword ptr [EDX + 0xfbc],EAX
00424c08  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c0e  c7828c170000a9000000      MOV dword ptr [EDX + 0x178c],0xa9
00424c18  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c1e  895a20                    MOV dword ptr [EDX + 0x20],EBX
00424c21  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c27  c782f0070000e6010000      MOV dword ptr [EDX + 0x7f0],0x1e6
00424c31  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c37  c7842420040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
00424c42  8982c00f0000              MOV dword ptr [EDX + 0xfc0],EAX
00424c48  a190114500                MOV EAX,[DAT_00451190]  ; DAT_00451190
00424c4d  c7809017000041000000      MOV dword ptr [EAX + 0x1790],0x41
00424c57  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c5d  c7422493010000            MOV dword ptr [EDX + 0x24],0x193
00424c64  a190114500                MOV EAX,[DAT_00451190]  ; DAT_00451190
00424c69  c780f407000035000000      MOV dword ptr [EAX + 0x7f4],0x35
00424c73  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c79  c782c40f00000f000000      MOV dword ptr [EDX + 0xfc4],0xf
00424c83  a190114500                MOV EAX,[DAT_00451190]  ; DAT_00451190
00424c88  c780941700000d000000      MOV dword ptr [EAX + 0x1794],0xd
00424c92  8b1590114500              MOV EDX,dword ptr [DAT_00451190]  ; DAT_00451190
00424c98  c7420c06000000            MOV dword ptr [EDX + 0xc],0x6
00424c9f  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424ca4  895810                    MOV dword ptr [EAX + 0x10],EBX
00424ca7  8b15a0114500              MOV EDX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424cad  899ae0070000              MOV dword ptr [EDX + 0x7e0],EBX
00424cb3  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424cb8  c780b00f00001a030000      MOV dword ptr [EAX + 0xfb0],0x31a
00424cc2  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424cc7  ba25000000                MOV EDX,0x25
00424ccc  899080170000              MOV dword ptr [EAX + 0x1780],EDX
00424cd2  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424cd7  895814                    MOV dword ptr [EAX + 0x14],EBX
00424cda  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424cdf  c780e407000029000000      MOV dword ptr [EAX + 0x7e4],0x29
00424ce9  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424cee  c780b40f0000f0010000      MOV dword ptr [EAX + 0xfb4],0x1f0
00424cf8  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424cfd  c7808417000050000000      MOV dword ptr [EAX + 0x1784],0x50
00424d07  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d0c  895818                    MOV dword ptr [EAX + 0x18],EBX
00424d0f  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d14  c780e80700007d000000      MOV dword ptr [EAX + 0x7e8],0x7d
00424d1e  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d23  c780b80f00001a010000      MOV dword ptr [EAX + 0xfb8],0x11a
00424d2d  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d32  c7808817000077000000      MOV dword ptr [EAX + 0x1788],0x77
00424d3c  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d41  89581c                    MOV dword ptr [EAX + 0x1c],EBX
00424d44  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d49  c780ec070000f7000000      MOV dword ptr [EAX + 0x7ec],0xf7
00424d53  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d58  c780bc0f000030010000      MOV dword ptr [EAX + 0xfbc],0x130
00424d62  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d67  c7808c1700007e000000      MOV dword ptr [EAX + 0x178c],0x7e
00424d71  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d76  895820                    MOV dword ptr [EAX + 0x20],EBX
00424d79  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d7e  c780f007000078010000      MOV dword ptr [EAX + 0x7f0],0x178
00424d88  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d8d  c780c00f00006b010000      MOV dword ptr [EAX + 0xfc0],0x16b
00424d97  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424d9c  c780901700007b000000      MOV dword ptr [EAX + 0x1790],0x7b
00424da6  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424dab  c74024f4010000            MOV dword ptr [EAX + 0x24],0x1f4
00424db2  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424db7  c780f40700002a000000      MOV dword ptr [EAX + 0x7f4],0x2a
00424dc1  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424dc6  be23010000                MOV ESI,0x123
00424dcb  89b0c40f0000              MOV dword ptr [EAX + 0xfc4],ESI
00424dd1  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424dd7  b81b000000                MOV EAX,0x1b
00424ddc  898794170000              MOV dword ptr [EDI + 0x1794],EAX
00424de2  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424de8  c74728f4010000            MOV dword ptr [EDI + 0x28],0x1f4
00424def  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424df5  c787f807000048000000      MOV dword ptr [EDI + 0x7f8],0x48
00424dff  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e05  89b7c80f0000              MOV dword ptr [EDI + 0xfc8],ESI
00424e0b  8b35a0114500              MOV ESI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e11  898698170000              MOV dword ptr [ESI + 0x1798],EAX
00424e17  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424e1c  c7402c17020000            MOV dword ptr [EAX + 0x2c],0x217
00424e23  a1a0114500                MOV EAX,[DAT_004511a0]  ; DAT_004511a0
00424e28  c780fc07000069000000      MOV dword ptr [EAX + 0x7fc],0x69
00424e32  8b35a0114500              MOV ESI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e38  b800010000                MOV EAX,0x100
00424e3d  8986cc0f0000              MOV dword ptr [ESI + 0xfcc],EAX
00424e43  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e49  be1a000000                MOV ESI,0x1a
00424e4e  89b79c170000              MOV dword ptr [EDI + 0x179c],ESI
00424e54  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e5a  c7473017020000            MOV dword ptr [EDI + 0x30],0x217
00424e61  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e67  c7870008000089000000      MOV dword ptr [EDI + 0x800],0x89
00424e71  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e77  8987d00f0000              MOV dword ptr [EDI + 0xfd0],EAX
00424e7d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e83  89b7a0170000              MOV dword ptr [EDI + 0x17a0],ESI
00424e89  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e8f  c7473417020000            MOV dword ptr [EDI + 0x34],0x217
00424e96  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424e9c  c78704080000a8000000      MOV dword ptr [EDI + 0x804],0xa8
00424ea6  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424eac  8987d40f0000              MOV dword ptr [EDI + 0xfd4],EAX
00424eb2  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424eb8  b81d000000                MOV EAX,0x1d
00424ebd  8987a4170000              MOV dword ptr [EDI + 0x17a4],EAX
00424ec3  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424ec9  c74738cc010000            MOV dword ptr [EDI + 0x38],0x1cc
00424ed0  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424ed6  c78708080000cb000000      MOV dword ptr [EDI + 0x808],0xcb
00424ee0  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424ee6  c787d80f00004e010000      MOV dword ptr [EDI + 0xfd8],0x14e
00424ef0  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424ef6  c787a81700006c000000      MOV dword ptr [EDI + 0x17a8],0x6c
00424f00  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f06  c7473ccc010000            MOV dword ptr [EDI + 0x3c],0x1cc
00424f0d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f13  c7870c08000039010000      MOV dword ptr [EDI + 0x80c],0x139
00424f1d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f23  c787dc0f00004e010000      MOV dword ptr [EDI + 0xfdc],0x14e
00424f2d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f33  c787ac1700006c000000      MOV dword ptr [EDI + 0x17ac],0x6c
00424f3d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f43  c7474083020000            MOV dword ptr [EDI + 0x40],0x283
00424f4a  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f50  c78710080000aa010000      MOV dword ptr [EDI + 0x810],0x1aa
00424f5a  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f60  c787e00f000097000000      MOV dword ptr [EDI + 0xfe0],0x97
00424f6a  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f70  89b7b0170000              MOV dword ptr [EDI + 0x17b0],ESI
00424f76  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f7c  c74744e9010000            MOV dword ptr [EDI + 0x44],0x1e9
00424f83  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f89  c78714080000aa010000      MOV dword ptr [EDI + 0x814],0x1aa
00424f93  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424f99  c787e40f000097000000      MOV dword ptr [EDI + 0xfe4],0x97
00424fa3  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424fa9  89b7b4170000              MOV dword ptr [EDI + 0x17b4],ESI
00424faf  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424fb5  c74748ea010000            MOV dword ptr [EDI + 0x48],0x1ea
00424fbc  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424fc2  c78718080000ce010000      MOV dword ptr [EDI + 0x818],0x1ce
00424fcc  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424fd2  c787e80f000030010000      MOV dword ptr [EDI + 0xfe8],0x130
00424fdc  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424fe2  c787b817000026000000      MOV dword ptr [EDI + 0x17b8],0x26
00424fec  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424ff2  894f4c                    MOV dword ptr [EDI + 0x4c],ECX
00424ff5  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00424ffb  c7871c0800007c000000      MOV dword ptr [EDI + 0x81c],0x7c
00425005  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042500b  8987ec0f0000              MOV dword ptr [EDI + 0xfec],EAX
00425011  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425017  89afbc170000              MOV dword ptr [EDI + 0x17bc],EBP
0042501d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425023  894f50                    MOV dword ptr [EDI + 0x50],ECX
00425026  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042502c  c7872008000090000000      MOV dword ptr [EDI + 0x820],0x90
00425036  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042503c  8987f00f0000              MOV dword ptr [EDI + 0xff0],EAX
00425042  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425048  89afc0170000              MOV dword ptr [EDI + 0x17c0],EBP
0042504e  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425054  894f54                    MOV dword ptr [EDI + 0x54],ECX
00425057  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042505d  c78724080000a4000000      MOV dword ptr [EDI + 0x824],0xa4
00425067  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042506d  8987f40f0000              MOV dword ptr [EDI + 0xff4],EAX
00425073  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425079  89afc4170000              MOV dword ptr [EDI + 0x17c4],EBP
0042507f  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425085  894f58                    MOV dword ptr [EDI + 0x58],ECX
00425088  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042508e  c78728080000b8000000      MOV dword ptr [EDI + 0x828],0xb8
00425098  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042509e  8997f80f0000              MOV dword ptr [EDI + 0xff8],EDX
004250a4  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250aa  89afc8170000              MOV dword ptr [EDI + 0x17c8],EBP
004250b0  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250b6  894f5c                    MOV dword ptr [EDI + 0x5c],ECX
004250b9  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250bf  c7872c080000cc000000      MOV dword ptr [EDI + 0x82c],0xcc
004250c9  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250cf  c787fc0f000046000000      MOV dword ptr [EDI + 0xffc],0x46
004250d9  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250df  89afcc170000              MOV dword ptr [EDI + 0x17cc],EBP
004250e5  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250eb  894f60                    MOV dword ptr [EDI + 0x60],ECX
004250ee  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004250f4  c78730080000e0000000      MOV dword ptr [EDI + 0x830],0xe0
004250fe  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425104  c7870010000046000000      MOV dword ptr [EDI + 0x1000],0x46
0042510e  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425114  89afd0170000              MOV dword ptr [EDI + 0x17d0],EBP
0042511a  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425120  894f64                    MOV dword ptr [EDI + 0x64],ECX
00425123  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425129  c78734080000f4000000      MOV dword ptr [EDI + 0x834],0xf4
00425133  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425139  c787041000006e000000      MOV dword ptr [EDI + 0x1004],0x6e
00425143  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425149  89afd4170000              MOV dword ptr [EDI + 0x17d4],EBP
0042514f  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425155  894f68                    MOV dword ptr [EDI + 0x68],ECX
00425158  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042515e  c7873808000008010000      MOV dword ptr [EDI + 0x838],0x108
00425168  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042516e  c7870810000066000000      MOV dword ptr [EDI + 0x1008],0x66
00425178  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042517e  89afd8170000              MOV dword ptr [EDI + 0x17d8],EBP
00425184  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042518a  894f6c                    MOV dword ptr [EDI + 0x6c],ECX
0042518d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
00425193  c7873c0800001c010000      MOV dword ptr [EDI + 0x83c],0x11c
0042519d  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251a3  c7870c1000002d000000      MOV dword ptr [EDI + 0x100c],0x2d
004251ad  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251b3  89afdc170000              MOV dword ptr [EDI + 0x17dc],EBP
004251b9  8b3da0114500              MOV EDI,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251bf  894f70                    MOV dword ptr [EDI + 0x70],ECX
004251c2  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251c8  c7814008000030010000      MOV dword ptr [ECX + 0x840],0x130
004251d2  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251d8  899110100000              MOV dword ptr [ECX + 0x1010],EDX
004251de  8b15a0114500              MOV EDX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251e4  89aae0170000              MOV dword ptr [EDX + 0x17e0],EBP
004251ea  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004251f0  c7410c19000000            MOV dword ptr [ECX + 0xc],0x19
004251f7  8b1568114500              MOV EDX,dword ptr [DAT_00451168]  ; DAT_00451168
004251fd  895a10                    MOV dword ptr [EDX + 0x10],EBX
00425200  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
00425206  8999e0070000              MOV dword ptr [ECX + 0x7e0],EBX
0042520c  8b1568114500              MOV EDX,dword ptr [DAT_00451168]  ; DAT_00451168
00425212  c782b00f0000c0020000      MOV dword ptr [EDX + 0xfb0],0x2c0
0042521c  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
00425222  c7818017000061010000      MOV dword ptr [ECX + 0x1780],0x161
0042522c  8b1568114500              MOV EDX,dword ptr [DAT_00451168]  ; DAT_00451168
00425232  895a14                    MOV dword ptr [EDX + 0x14],EBX
00425235  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
0042523b  c781e407000062010000      MOV dword ptr [ECX + 0x7e4],0x162
00425245  8b1568114500              MOV EDX,dword ptr [DAT_00451168]  ; DAT_00451168
0042524b  b9ee010000                MOV ECX,0x1ee
00425250  898ab40f0000              MOV dword ptr [EDX + 0xfb4],ECX
00425256  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
0042525c  ba17000000                MOV EDX,0x17
00425261  899784170000              MOV dword ptr [EDI + 0x1784],EDX
00425267  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
0042526d  895f18                    MOV dword ptr [EDI + 0x18],EBX
00425270  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
00425276  c787e80700007b010000      MOV dword ptr [EDI + 0x7e8],0x17b
00425280  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
00425286  898fb80f0000              MOV dword ptr [EDI + 0xfb8],ECX
0042528c  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
00425292  899188170000              MOV dword ptr [ECX + 0x1788],EDX
00425298  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
0042529e  89591c                    MOV dword ptr [ECX + 0x1c],EBX
004252a1  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
004252a7  c781ec07000093010000      MOV dword ptr [ECX + 0x7ec],0x193
004252b1  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
004252b7  b9d5010000                MOV ECX,0x1d5
004252bc  898fbc0f0000              MOV dword ptr [EDI + 0xfbc],ECX
004252c2  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
004252c8  c7878c17000029000000      MOV dword ptr [EDI + 0x178c],0x29
004252d2  8b3d68114500              MOV EDI,dword ptr [DAT_00451168]  ; DAT_00451168
004252d8  c7470c04000000            MOV dword ptr [EDI + 0xc],0x4
004252df  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004252e5  895f10                    MOV dword ptr [EDI + 0x10],EBX
004252e8  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004252ee  899fe0070000              MOV dword ptr [EDI + 0x7e0],EBX
004252f4  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004252fa  c787b00f00004e010000      MOV dword ptr [EDI + 0xfb0],0x14e
00425304  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042530a  c787801700006c000000      MOV dword ptr [EDI + 0x1780],0x6c
00425314  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042531a  895f14                    MOV dword ptr [EDI + 0x14],EBX
0042531d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425323  c787e407000074000000      MOV dword ptr [EDI + 0x7e4],0x74
0042532d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425333  c787b40f000031010000      MOV dword ptr [EDI + 0xfb4],0x131
0042533d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425343  c78784170000d5000000      MOV dword ptr [EDI + 0x1784],0xd5
0042534d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425353  c7471820000000            MOV dword ptr [EDI + 0x18],0x20
0042535a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425360  c787e80700004b010000      MOV dword ptr [EDI + 0x7e8],0x14b
0042536a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425370  c787b80f0000d2000000      MOV dword ptr [EDI + 0xfb8],0xd2
0042537a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425380  c7878817000016000000      MOV dword ptr [EDI + 0x1788],0x16
0042538a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425390  c7471c12000000            MOV dword ptr [EDI + 0x1c],0x12
00425397  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042539d  c787ec07000066010000      MOV dword ptr [EDI + 0x7ec],0x166
004253a7  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004253ad  c787bc0f0000ee000000      MOV dword ptr [EDI + 0xfbc],0xee
004253b7  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004253bd  c7878c17000018000000      MOV dword ptr [EDI + 0x178c],0x18
004253c7  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004253cd  895f20                    MOV dword ptr [EDI + 0x20],EBX
004253d0  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004253d6  c787f007000081010000      MOV dword ptr [EDI + 0x7f0],0x181
004253e0  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004253e6  c787c00f000013010000      MOV dword ptr [EDI + 0xfc0],0x113
004253f0  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004253f6  899790170000              MOV dword ptr [EDI + 0x1790],EDX
004253fc  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425402  895f24                    MOV dword ptr [EDI + 0x24],EBX
00425405  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042540b  c787f40700009c010000      MOV dword ptr [EDI + 0x7f4],0x19c
00425415  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042541b  c787c40f000013010000      MOV dword ptr [EDI + 0xfc4],0x113
00425425  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042542b  c7879417000018000000      MOV dword ptr [EDI + 0x1794],0x18
00425435  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042543b  c747282a000000            MOV dword ptr [EDI + 0x28],0x2a
00425442  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425448  c787f8070000d2010000      MOV dword ptr [EDI + 0x7f8],0x1d2
00425452  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425458  c787c80f0000bc000000      MOV dword ptr [EDI + 0xfc8],0xbc
00425462  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425468  899798170000              MOV dword ptr [EDI + 0x1798],EDX
0042546e  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425474  c7472c37000000            MOV dword ptr [EDI + 0x2c],0x37
0042547b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425481  c787fc07000009020000      MOV dword ptr [EDI + 0x7fc],0x209
0042548b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425491  c787cc0f0000a5000000      MOV dword ptr [EDI + 0xfcc],0xa5
0042549b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004254a1  89979c170000              MOV dword ptr [EDI + 0x179c],EDX
004254a7  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004254ad  c742305c010000            MOV dword ptr [EDX + 0x30],0x15c
004254b4  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004254ba  899a00080000              MOV dword ptr [EDX + 0x800],EBX
004254c0  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004254c6  ba30010000                MOV EDX,0x130
004254cb  8997d00f0000              MOV dword ptr [EDI + 0xfd0],EDX
004254d1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004254d7  c787a01700009c000000      MOV dword ptr [EDI + 0x17a0],0x9c
004254e1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004254e7  c7473497010000            MOV dword ptr [EDI + 0x34],0x197
004254ee  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004254f4  c78704080000b7000000      MOV dword ptr [EDI + 0x804],0xb7
004254fe  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425504  c787d40f00007e000000      MOV dword ptr [EDI + 0xfd4],0x7e
0042550e  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425514  c787a417000015000000      MOV dword ptr [EDI + 0x17a4],0x15
0042551e  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425524  c747387b010000            MOV dword ptr [EDI + 0x38],0x17b
0042552b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425531  c78708080000ce000000      MOV dword ptr [EDI + 0x808],0xce
0042553b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425541  c787d80f0000ba000000      MOV dword ptr [EDI + 0xfd8],0xba
0042554b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425551  c787a817000015000000      MOV dword ptr [EDI + 0x17a8],0x15
0042555b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425561  c7473c63010000            MOV dword ptr [EDI + 0x3c],0x163
00425568  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042556e  c7870c080000e7000000      MOV dword ptr [EDI + 0x80c],0xe7
00425578  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042557e  c787dc0f0000eb000000      MOV dword ptr [EDI + 0xfdc],0xeb
00425588  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042558e  c787ac17000015000000      MOV dword ptr [EDI + 0x17ac],0x15
00425598  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042559e  c747404a010000            MOV dword ptr [EDI + 0x40],0x14a
004255a5  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004255ab  c78710080000fe000000      MOV dword ptr [EDI + 0x810],0xfe
004255b5  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004255bb  c787e00f000017010000      MOV dword ptr [EDI + 0xfe0],0x117
004255c5  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004255cb  c787b017000016000000      MOV dword ptr [EDI + 0x17b0],0x16
004255d5  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004255db  c7474460010000            MOV dword ptr [EDI + 0x44],0x160
004255e2  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004255e8  c7871408000016010000      MOV dword ptr [EDI + 0x814],0x116
004255f2  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004255f8  c787e40f0000e4000000      MOV dword ptr [EDI + 0xfe4],0xe4
00425602  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425608  c787b417000016000000      MOV dword ptr [EDI + 0x17b4],0x16
00425612  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425618  c74748a0010000            MOV dword ptr [EDI + 0x48],0x1a0
0042561f  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425625  899718080000              MOV dword ptr [EDI + 0x818],EDX
0042562b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425631  c787e80f00006f000000      MOV dword ptr [EDI + 0xfe8],0x6f
0042563b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425641  89afb8170000              MOV dword ptr [EDI + 0x17b8],EBP
00425647  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042564d  c7474c5c010000            MOV dword ptr [EDI + 0x4c],0x15c
00425654  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042565a  c7871c0800009c000000      MOV dword ptr [EDI + 0x81c],0x9c
00425664  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042566a  8997ec0f0000              MOV dword ptr [EDI + 0xfec],EDX
00425670  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425676  c782bc1700000a000000      MOV dword ptr [EDX + 0x17bc],0xa
00425680  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425686  c742506c010000            MOV dword ptr [EDX + 0x50],0x16c
0042568d  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425693  c78220080000c7010000      MOV dword ptr [EDX + 0x820],0x1c7
0042569d  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004256a3  c782f00f0000ad010000      MOV dword ptr [EDX + 0xff0],0x1ad
004256ad  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004256b3  c782c017000006000000      MOV dword ptr [EDX + 0x17c0],0x6
004256bd  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004256c3  c742546f010000            MOV dword ptr [EDX + 0x54],0x16f
004256ca  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004256d0  898a24080000              MOV dword ptr [EDX + 0x824],ECX
004256d6  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004256dc  ba3f000000                MOV EDX,0x3f
004256e1  8997f40f0000              MOV dword ptr [EDI + 0xff4],EDX
004256e7  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004256ed  89b7c4170000              MOV dword ptr [EDI + 0x17c4],ESI
004256f3  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004256f9  c74758e7010000            MOV dword ptr [EDI + 0x58],0x1e7
00425700  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425706  898f28080000              MOV dword ptr [EDI + 0x828],ECX
0042570c  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425712  8997f80f0000              MOV dword ptr [EDI + 0xff8],EDX
00425718  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042571e  89b7c8170000              MOV dword ptr [EDI + 0x17c8],ESI
00425724  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042572a  c7475c5f020000            MOV dword ptr [EDI + 0x5c],0x25f
00425731  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425737  898f2c080000              MOV dword ptr [EDI + 0x82c],ECX
0042573d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425743  8997fc0f0000              MOV dword ptr [EDI + 0xffc],EDX
00425749  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042574f  89b7cc170000              MOV dword ptr [EDI + 0x17cc],ESI
00425755  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042575b  c74760d7020000            MOV dword ptr [EDI + 0x60],0x2d7
00425762  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425768  898f30080000              MOV dword ptr [EDI + 0x830],ECX
0042576e  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00425774  899100100000              MOV dword ptr [ECX + 0x1000],EDX
0042577a  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00425780  89b1d0170000              MOV dword ptr [ECX + 0x17d0],ESI
00425786  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042578c  c741641d010000            MOV dword ptr [ECX + 0x64],0x11d
00425793  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00425799  c78134080000ca010000      MOV dword ptr [ECX + 0x834],0x1ca
004257a3  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004257a9  899104100000              MOV dword ptr [ECX + 0x1004],EDX
004257af  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004257b5  c782d417000015000000      MOV dword ptr [EDX + 0x17d4],0x15
004257bf  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004257c5  b94a010000                MOV ECX,0x14a
004257ca  894a68                    MOV dword ptr [EDX + 0x68],ECX
004257cd  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004257d3  c782380800004c010000      MOV dword ptr [EDX + 0x838],0x14c
004257dd  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004257e3  ba17010000                MOV EDX,0x117
004257e8  899708100000              MOV dword ptr [EDI + 0x1008],EDX
004257ee  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004257f4  c787d817000016000000      MOV dword ptr [EDI + 0x17d8],0x16
004257fe  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425804  894f6c                    MOV dword ptr [EDI + 0x6c],ECX
00425807  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042580d  c7813c0800006b010000      MOV dword ptr [ECX + 0x83c],0x16b
00425817  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042581d  89910c100000              MOV dword ptr [ECX + 0x100c],EDX
00425823  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425829  c782dc17000016000000      MOV dword ptr [EDX + 0x17dc],0x16
00425833  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00425839  c7417048010000            MOV dword ptr [ECX + 0x70],0x148
00425840  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425846  c7824008000091010000      MOV dword ptr [EDX + 0x840],0x191
00425850  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
00425856  c7811010000084000000      MOV dword ptr [ECX + 0x1010],0x84
00425860  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425866  b929000000                MOV ECX,0x29
0042586b  898ae0170000              MOV dword ptr [EDX + 0x17e0],ECX
00425871  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425877  c74274e8010000            MOV dword ptr [EDX + 0x74],0x1e8
0042587e  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425884  c7824408000090010000      MOV dword ptr [EDX + 0x844],0x190
0042588e  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425894  c78214100000b0000000      MOV dword ptr [EDX + 0x1014],0xb0
0042589e  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004258a4  898ae4170000              MOV dword ptr [EDX + 0x17e4],ECX
004258aa  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004258b0  c74178b4020000            MOV dword ptr [ECX + 0x78],0x2b4
004258b7  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004258bd  c782480800007c000000      MOV dword ptr [EDX + 0x848],0x7c
004258c7  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
004258cd  898118100000              MOV dword ptr [ECX + 0x1018],EAX
004258d3  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004258d9  b928000000                MOV ECX,0x28
004258de  898ae8170000              MOV dword ptr [EDX + 0x17e8],ECX
004258e4  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004258ea  c7427c96020000            MOV dword ptr [EDX + 0x7c],0x296
004258f1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004258f7  ba09000000                MOV EDX,0x9
004258fc  89974c080000              MOV dword ptr [EDI + 0x84c],EDX
00425902  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425908  89871c100000              MOV dword ptr [EDI + 0x101c],EAX
0042590e  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425914  898fec170000              MOV dword ptr [EDI + 0x17ec],ECX
0042591a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425920  c78780000000b4020000      MOV dword ptr [EDI + 0x80],0x2b4
0042592a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425930  899750080000              MOV dword ptr [EDI + 0x850],EDX
00425936  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042593c  898720100000              MOV dword ptr [EDI + 0x1020],EAX
00425942  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425948  898ff0170000              MOV dword ptr [EDI + 0x17f0],ECX
0042594e  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425954  c78784000000d2020000      MOV dword ptr [EDI + 0x84],0x2d2
0042595e  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425964  899754080000              MOV dword ptr [EDI + 0x854],EDX
0042596a  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425970  898724100000              MOV dword ptr [EDI + 0x1024],EAX
00425976  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
0042597c  898ff4170000              MOV dword ptr [EDI + 0x17f4],ECX
00425982  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425988  c78788000000f0020000      MOV dword ptr [EDI + 0x88],0x2f0
00425992  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425998  899758080000              MOV dword ptr [EDI + 0x858],EDX
0042599e  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004259a4  898228100000              MOV dword ptr [EDX + 0x1028],EAX
004259aa  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004259b0  898af8170000              MOV dword ptr [EDX + 0x17f8],ECX
004259b6  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
004259bc  c7828c00000096020000      MOV dword ptr [EDX + 0x8c],0x296
004259c6  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004259cc  ba42000000                MOV EDX,0x42
004259d1  89975c080000              MOV dword ptr [EDI + 0x85c],EDX
004259d7  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004259dd  89872c100000              MOV dword ptr [EDI + 0x102c],EAX
004259e3  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004259e9  898ffc170000              MOV dword ptr [EDI + 0x17fc],ECX
004259ef  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
004259f5  c78790000000b4020000      MOV dword ptr [EDI + 0x90],0x2b4
004259ff  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a05  899760080000              MOV dword ptr [EDI + 0x860],EDX
00425a0b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a11  898730100000              MOV dword ptr [EDI + 0x1030],EAX
00425a17  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a1d  898f00180000              MOV dword ptr [EDI + 0x1800],ECX
00425a23  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a29  c78794000000d2020000      MOV dword ptr [EDI + 0x94],0x2d2
00425a33  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a39  899764080000              MOV dword ptr [EDI + 0x864],EDX
00425a3f  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a45  898734100000              MOV dword ptr [EDI + 0x1034],EAX
00425a4b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a51  898f04180000              MOV dword ptr [EDI + 0x1804],ECX
00425a57  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a5d  c78798000000f0020000      MOV dword ptr [EDI + 0x98],0x2f0
00425a67  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425a6d  899768080000              MOV dword ptr [EDI + 0x868],EDX
00425a73  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425a79  898238100000              MOV dword ptr [EDX + 0x1038],EAX
00425a7f  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425a85  898a08180000              MOV dword ptr [EDX + 0x1808],ECX
00425a8b  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425a91  c7829c00000096020000      MOV dword ptr [EDX + 0x9c],0x296
00425a9b  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425aa1  ba7c000000                MOV EDX,0x7c
00425aa6  89976c080000              MOV dword ptr [EDI + 0x86c],EDX
00425aac  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425ab2  89873c100000              MOV dword ptr [EDI + 0x103c],EAX
00425ab8  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425abe  898f0c180000              MOV dword ptr [EDI + 0x180c],ECX
00425ac4  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425aca  c787a0000000d2020000      MOV dword ptr [EDI + 0xa0],0x2d2
00425ad4  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425ada  899770080000              MOV dword ptr [EDI + 0x870],EDX
00425ae0  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425ae6  898240100000              MOV dword ptr [EDX + 0x1040],EAX
00425aec  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425af2  898a10180000              MOV dword ptr [EDX + 0x1810],ECX
00425af8  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425afe  c782a40000000c000000      MOV dword ptr [EDX + 0xa4],0xc
00425b08  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b0e  c7827408000028020000      MOV dword ptr [EDX + 0x874],0x228
00425b18  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b1e  c7824410000082010000      MOV dword ptr [EDX + 0x1044],0x182
00425b28  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b2e  898a14180000              MOV dword ptr [EDX + 0x1814],ECX
00425b34  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b3a  c782a800000021000000      MOV dword ptr [EDX + 0xa8],0x21
00425b44  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b4a  c78278080000b6010000      MOV dword ptr [EDX + 0x878],0x1b6
00425b54  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b5a  c78248100000ce000000      MOV dword ptr [EDX + 0x1048],0xce
00425b64  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425b6a  c7821818000018000000      MOV dword ptr [EDX + 0x1818],0x18
00425b74  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425b7a  ba76020000                MOV EDX,0x276
00425b7f  8997ac000000              MOV dword ptr [EDI + 0xac],EDX
00425b85  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425b8b  c7877c080000b4000000      MOV dword ptr [EDI + 0x87c],0xb4
00425b95  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425b9b  89874c100000              MOV dword ptr [EDI + 0x104c],EAX
00425ba1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425ba7  89af1c180000              MOV dword ptr [EDI + 0x181c],EBP
00425bad  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425bb3  8997b0000000              MOV dword ptr [EDI + 0xb0],EDX
00425bb9  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425bbf  c78780080000c8000000      MOV dword ptr [EDI + 0x880],0xc8
00425bc9  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425bcf  898750100000              MOV dword ptr [EDI + 0x1050],EAX
00425bd5  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425bdb  89af20180000              MOV dword ptr [EDI + 0x1820],EBP
00425be1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425be7  8997b4000000              MOV dword ptr [EDI + 0xb4],EDX
00425bed  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425bf3  c78784080000dc000000      MOV dword ptr [EDI + 0x884],0xdc
00425bfd  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c03  898754100000              MOV dword ptr [EDI + 0x1054],EAX
00425c09  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c0f  89af24180000              MOV dword ptr [EDI + 0x1824],EBP
00425c15  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c1b  8997b8000000              MOV dword ptr [EDI + 0xb8],EDX
00425c21  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c27  c78788080000f0000000      MOV dword ptr [EDI + 0x888],0xf0
00425c31  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c37  c7875810000025000000      MOV dword ptr [EDI + 0x1058],0x25
00425c41  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c47  89af28180000              MOV dword ptr [EDI + 0x1828],EBP
00425c4d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c53  8997bc000000              MOV dword ptr [EDI + 0xbc],EDX
00425c59  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c5f  c7878c08000004010000      MOV dword ptr [EDI + 0x88c],0x104
00425c69  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c6f  c7875c10000046000000      MOV dword ptr [EDI + 0x105c],0x46
00425c79  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c7f  89af2c180000              MOV dword ptr [EDI + 0x182c],EBP
00425c85  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c8b  8997c0000000              MOV dword ptr [EDI + 0xc0],EDX
00425c91  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425c97  c7879008000018010000      MOV dword ptr [EDI + 0x890],0x118
00425ca1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425ca7  c7876010000046000000      MOV dword ptr [EDI + 0x1060],0x46
00425cb1  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425cb7  89af30180000              MOV dword ptr [EDI + 0x1830],EBP
00425cbd  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425cc3  8997c4000000              MOV dword ptr [EDI + 0xc4],EDX
00425cc9  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425ccf  c787940800002c010000      MOV dword ptr [EDI + 0x894],0x12c
00425cd9  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425cdf  c787641000006e000000      MOV dword ptr [EDI + 0x1064],0x6e
00425ce9  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425cef  89af34180000              MOV dword ptr [EDI + 0x1834],EBP
00425cf5  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425cfb  8997c8000000              MOV dword ptr [EDI + 0xc8],EDX
00425d01  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d07  c7879808000040010000      MOV dword ptr [EDI + 0x898],0x140
00425d11  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d17  c7876810000066000000      MOV dword ptr [EDI + 0x1068],0x66
00425d21  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d27  89af38180000              MOV dword ptr [EDI + 0x1838],EBP
00425d2d  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d33  8997cc000000              MOV dword ptr [EDI + 0xcc],EDX
00425d39  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d3f  c7879c08000054010000      MOV dword ptr [EDI + 0x89c],0x154
00425d49  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d4f  c7876c1000002d000000      MOV dword ptr [EDI + 0x106c],0x2d
00425d59  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d5f  89af3c180000              MOV dword ptr [EDI + 0x183c],EBP
00425d65  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425d6b  8997d0000000              MOV dword ptr [EDI + 0xd0],EDX
00425d71  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425d77  c782a008000068010000      MOV dword ptr [EDX + 0x8a0],0x168
00425d81  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425d87  c7827010000025000000      MOV dword ptr [EDX + 0x1070],0x25
00425d91  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425d97  89aa40180000              MOV dword ptr [EDX + 0x1840],EBP
00425d9d  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425da3  899ad4000000              MOV dword ptr [EDX + 0xd4],EBX
00425da9  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425daf  c782a4080000ed010000      MOV dword ptr [EDX + 0x8a4],0x1ed
00425db9  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425dbf  ba15010000                MOV EDX,0x115
00425dc4  899774100000              MOV dword ptr [EDI + 0x1074],EDX
00425dca  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425dd0  c7874418000019000000      MOV dword ptr [EDI + 0x1844],0x19
00425dda  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425de0  c787d800000025010000      MOV dword ptr [EDI + 0xd8],0x125
00425dea  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425df0  c787a8080000f8010000      MOV dword ptr [EDI + 0x8a8],0x1f8
00425dfa  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425e00  899778100000              MOV dword ptr [EDI + 0x1078],EDX
00425e06  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425e0c  c7874818000019000000      MOV dword ptr [EDI + 0x1848],0x19
00425e16  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425e1c  c787dc00000095010000      MOV dword ptr [EDI + 0xdc],0x195
00425e26  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425e2c  c787ac08000014020000      MOV dword ptr [EDI + 0x8ac],0x214
00425e36  8b3d78114500              MOV EDI,dword ptr [DAT_00451178]  ; DAT_00451178
00425e3c  89977c100000              MOV dword ptr [EDI + 0x107c],EDX
00425e42  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425e48  c7824c18000019000000      MOV dword ptr [EDX + 0x184c],0x19
00425e52  8b1578114500              MOV EDX,dword ptr [DAT_00451178]  ; DAT_00451178
00425e58  c7420c34000000            MOV dword ptr [EDX + 0xc],0x34
00425e5f  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425e65  895a10                    MOV dword ptr [EDX + 0x10],EBX
00425e68  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425e6e  899ae0070000              MOV dword ptr [EDX + 0x7e0],EBX
00425e74  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425e7a  c782b00f0000c9020000      MOV dword ptr [EDX + 0xfb0],0x2c9
00425e84  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425e8a  c782801700004c010000      MOV dword ptr [EDX + 0x1780],0x14c
00425e94  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425e9a  895a14                    MOV dword ptr [EDX + 0x14],EBX
00425e9d  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ea3  ba4f010000                MOV EDX,0x14f
00425ea8  8997e4070000              MOV dword ptr [EDI + 0x7e4],EDX
00425eae  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425eb4  898fb40f0000              MOV dword ptr [EDI + 0xfb4],ECX
00425eba  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ec0  c787841700002d000000      MOV dword ptr [EDI + 0x1784],0x2d
00425eca  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ed0  c747182e000000            MOV dword ptr [EDI + 0x18],0x2e
00425ed7  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425edd  8997e8070000              MOV dword ptr [EDI + 0x7e8],EDX
00425ee3  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ee9  c787b80f0000eb000000      MOV dword ptr [EDI + 0xfb8],0xeb
00425ef3  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ef9  c787881700006f000000      MOV dword ptr [EDI + 0x1788],0x6f
00425f03  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f09  895f1c                    MOV dword ptr [EDI + 0x1c],EBX
00425f0c  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f12  c787ec070000cd010000      MOV dword ptr [EDI + 0x7ec],0x1cd
00425f1c  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f22  c787bc0f0000ab000000      MOV dword ptr [EDI + 0xfbc],0xab
00425f2c  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f32  c7878c17000026000000      MOV dword ptr [EDI + 0x178c],0x26
00425f3c  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f42  c74720b7000000            MOV dword ptr [EDI + 0x20],0xb7
00425f49  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f4f  c787f0070000cd010000      MOV dword ptr [EDI + 0x7f0],0x1cd
00425f59  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f5f  c787c00f0000ad000000      MOV dword ptr [EDI + 0xfc0],0xad
00425f69  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f6f  c7879017000026000000      MOV dword ptr [EDI + 0x1790],0x26
00425f79  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f7f  c747241c010000            MOV dword ptr [EDI + 0x24],0x11c
00425f86  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f8c  8997f4070000              MOV dword ptr [EDI + 0x7f4],EDX
00425f92  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425f98  c782c40f000034000000      MOV dword ptr [EDX + 0xfc4],0x34
00425fa2  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425fa8  89aa94170000              MOV dword ptr [EDX + 0x1794],EBP
00425fae  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425fb4  c7422856010000            MOV dword ptr [EDX + 0x28],0x156
00425fbb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425fc1  c782f80700004e010000      MOV dword ptr [EDX + 0x7f8],0x14e
00425fcb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425fd1  c782c80f00002f000000      MOV dword ptr [EDX + 0xfc8],0x2f
00425fdb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425fe1  c7829817000014000000      MOV dword ptr [EDX + 0x1798],0x14
00425feb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ff1  c7422c1c010000            MOV dword ptr [EDX + 0x2c],0x11c
00425ff8  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00425ffe  c782fc07000064010000      MOV dword ptr [EDX + 0x7fc],0x164
00426008  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042600e  ba3b000000                MOV EDX,0x3b
00426013  8997cc0f0000              MOV dword ptr [EDI + 0xfcc],EDX
00426019  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042601f  c7879c17000018000000      MOV dword ptr [EDI + 0x179c],0x18
00426029  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042602f  c7473059010000            MOV dword ptr [EDI + 0x30],0x159
00426036  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042603c  c7870008000064010000      MOV dword ptr [EDI + 0x800],0x164
00426046  8b3d6c114500              MOV EDI,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042604c  8997d00f0000              MOV dword ptr [EDI + 0xfd0],EDX
00426052  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426058  c782a017000018000000      MOV dword ptr [EDX + 0x17a0],0x18
00426062  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426068  c74234aa000000            MOV dword ptr [EDX + 0x34],0xaa
0042606f  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426075  899a04080000              MOV dword ptr [EDX + 0x804],EBX
0042607b  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426081  c782d40f00001f020000      MOV dword ptr [EDX + 0xfd4],0x21f
0042608b  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426091  c782a41700004c010000      MOV dword ptr [EDX + 0x17a4],0x14c
0042609b  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260a1  c742389e010000            MOV dword ptr [EDX + 0x38],0x19e
004260a8  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260ae  c7820808000054010000      MOV dword ptr [EDX + 0x808],0x154
004260b8  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260be  c782d80f00001a010000      MOV dword ptr [EDX + 0xfd8],0x11a
004260c8  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260ce  c782a8170000ef000000      MOV dword ptr [EDX + 0x17a8],0xef
004260d8  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260de  c7423ccd020000            MOV dword ptr [EDX + 0x3c],0x2cd
004260e5  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260eb  899a0c080000              MOV dword ptr [EDX + 0x80c],EBX
004260f1  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004260f7  bf0f000000                MOV EDI,0xf
004260fc  89badc0f0000              MOV dword ptr [EDX + 0xfdc],EDI
00426102  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426108  89aaac170000              MOV dword ptr [EDX + 0x17ac],EBP
0042610e  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426114  c74240cd020000            MOV dword ptr [EDX + 0x40],0x2cd
0042611b  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426121  c7821008000015000000      MOV dword ptr [EDX + 0x810],0x15
0042612b  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426131  89bae00f0000              MOV dword ptr [EDX + 0xfe0],EDI
00426137  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042613d  89aab0170000              MOV dword ptr [EDX + 0x17b0],EBP
00426143  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426149  c74244cd020000            MOV dword ptr [EDX + 0x44],0x2cd
00426150  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426156  c782140800002a000000      MOV dword ptr [EDX + 0x814],0x2a
00426160  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426166  89bae40f0000              MOV dword ptr [EDX + 0xfe4],EDI
0042616c  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426172  89aab4170000              MOV dword ptr [EDX + 0x17b4],EBP
00426178  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042617e  c74248cd020000            MOV dword ptr [EDX + 0x48],0x2cd
00426185  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042618b  c782180800003f000000      MOV dword ptr [EDX + 0x818],0x3f
00426195  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042619b  89bae80f0000              MOV dword ptr [EDX + 0xfe8],EDI
004261a1  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261a7  89aab8170000              MOV dword ptr [EDX + 0x17b8],EBP
004261ad  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261b3  c7424ccd020000            MOV dword ptr [EDX + 0x4c],0x2cd
004261ba  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261c0  c7821c08000054000000      MOV dword ptr [EDX + 0x81c],0x54
004261ca  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261d0  89baec0f0000              MOV dword ptr [EDX + 0xfec],EDI
004261d6  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261dc  89aabc170000              MOV dword ptr [EDX + 0x17bc],EBP
004261e2  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261e8  c74250cd020000            MOV dword ptr [EDX + 0x50],0x2cd
004261ef  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004261f5  c7822008000069000000      MOV dword ptr [EDX + 0x820],0x69
004261ff  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426205  89baf00f0000              MOV dword ptr [EDX + 0xff0],EDI
0042620b  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426211  89aac0170000              MOV dword ptr [EDX + 0x17c0],EBP
00426217  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042621d  c74254cd020000            MOV dword ptr [EDX + 0x54],0x2cd
00426224  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042622a  c782240800007e000000      MOV dword ptr [EDX + 0x824],0x7e
00426234  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042623a  89baf40f0000              MOV dword ptr [EDX + 0xff4],EDI
00426240  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426246  89aac4170000              MOV dword ptr [EDX + 0x17c4],EBP
0042624c  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426252  c74258cd020000            MOV dword ptr [EDX + 0x58],0x2cd
00426259  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042625f  c7822808000093000000      MOV dword ptr [EDX + 0x828],0x93
00426269  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042626f  89baf80f0000              MOV dword ptr [EDX + 0xff8],EDI
00426275  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042627b  89aac8170000              MOV dword ptr [EDX + 0x17c8],EBP
00426281  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426287  c7425c8e000000            MOV dword ptr [EDX + 0x5c],0x8e
0042628e  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426294  c7822c080000fc010000      MOV dword ptr [EDX + 0x82c],0x1fc
0042629e  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004262a4  c782fc0f000002010000      MOV dword ptr [EDX + 0xffc],0x102
004262ae  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004262b4  c782cc1700003a000000      MOV dword ptr [EDX + 0x17cc],0x3a
004262be  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004262c4  c7426020010000            MOV dword ptr [EDX + 0x60],0x120
004262cb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004262d1  c7823008000082010000      MOV dword ptr [EDX + 0x830],0x182
004262db  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004262e1  c7820010000075000000      MOV dword ptr [EDX + 0x1000],0x75
004262eb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004262f1  c782d017000019000000      MOV dword ptr [EDX + 0x17d0],0x19
004262fb  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426301  c7426420010000            MOV dword ptr [EDX + 0x64],0x120
00426308  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042630e  c78234080000a0010000      MOV dword ptr [EDX + 0x834],0x1a0
00426318  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042631e  c782041000003c000000      MOV dword ptr [EDX + 0x1004],0x3c
00426328  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042632e  c782d417000018000000      MOV dword ptr [EDX + 0x17d4],0x18
00426338  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042633e  895a68                    MOV dword ptr [EDX + 0x68],EBX
00426341  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426347  c782380800007f010000      MOV dword ptr [EDX + 0x838],0x17f
00426351  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426357  898a08100000              MOV dword ptr [EDX + 0x1008],ECX
0042635d  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426363  c782d81700002d000000      MOV dword ptr [EDX + 0x17d8],0x2d
0042636d  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426373  895a6c                    MOV dword ptr [EDX + 0x6c],EBX
00426376  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042637c  c7823c080000f9010000      MOV dword ptr [EDX + 0x83c],0x1f9
00426386  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
0042638c  898a0c100000              MOV dword ptr [EDX + 0x100c],ECX
00426392  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
00426398  c781dc1700002d000000      MOV dword ptr [ECX + 0x17dc],0x2d
004263a2  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004263a8  c7427002000000            MOV dword ptr [EDX + 0x70],0x2
004263af  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004263b5  c781400800004a020000      MOV dword ptr [ECX + 0x840],0x24a
004263bf  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004263c5  c78210100000d5020000      MOV dword ptr [EDX + 0x1010],0x2d5
004263cf  8b0d6c114500              MOV ECX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004263d5  c781e01700000c000000      MOV dword ptr [ECX + 0x17e0],0xc
004263df  8b156c114500              MOV EDX,dword ptr [DAT_0045116c]  ; DAT_0045116c
004263e5  c7420c19000000            MOV dword ptr [EDX + 0xc],0x19
004263ec  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004263f2  895910                    MOV dword ptr [ECX + 0x10],EBX
004263f5  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004263fb  899ae0070000              MOV dword ptr [EDX + 0x7e0],EBX
00426401  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426407  c781b00f00001a010000      MOV dword ptr [ECX + 0xfb0],0x11a
00426411  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426417  c78280170000b5000000      MOV dword ptr [EDX + 0x1780],0xb5
00426421  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426427  c741141d010000            MOV dword ptr [ECX + 0x14],0x11d
0042642e  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426434  899ae4070000              MOV dword ptr [EDX + 0x7e4],EBX
0042643a  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426440  b9f0000000                MOV ECX,0xf0
00426445  898ab40f0000              MOV dword ptr [EDX + 0xfb4],ECX
0042644b  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426451  c782841700001b000000      MOV dword ptr [EDX + 0x1784],0x1b
0042645b  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426461  c742181d010000            MOV dword ptr [EDX + 0x18],0x11d
00426468  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042646e  c782e807000020000000      MOV dword ptr [EDX + 0x7e8],0x20
00426478  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042647e  898ab80f0000              MOV dword ptr [EDX + 0xfb8],ECX
00426484  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042648a  c781881700001b000000      MOV dword ptr [ECX + 0x1788],0x1b
00426494  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042649a  895a1c                    MOV dword ptr [EDX + 0x1c],EBX
0042649d  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264a3  c781ec070000cc000000      MOV dword ptr [ECX + 0x7ec],0xcc
004264ad  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264b3  b9a6010000                MOV ECX,0x1a6
004264b8  898abc0f0000              MOV dword ptr [EDX + 0xfbc],ECX
004264be  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264c4  c7828c17000058000000      MOV dword ptr [EDX + 0x178c],0x58
004264ce  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264d4  895a20                    MOV dword ptr [EDX + 0x20],EBX
004264d7  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264dd  c782f007000029010000      MOV dword ptr [EDX + 0x7f0],0x129
004264e7  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264ed  898ac00f0000              MOV dword ptr [EDX + 0xfc0],ECX
004264f3  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004264f9  c7819017000058000000      MOV dword ptr [ECX + 0x1790],0x58
00426503  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426509  c74224d5010000            MOV dword ptr [EDX + 0x24],0x1d5
00426510  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426516  b93e000000                MOV ECX,0x3e
0042651b  898af4070000              MOV dword ptr [EDX + 0x7f4],ECX
00426521  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426527  c782c40f000044010000      MOV dword ptr [EDX + 0xfc4],0x144
00426531  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426537  c782941700009b000000      MOV dword ptr [EDX + 0x1794],0x9b
00426541  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426547  c74228d5010000            MOV dword ptr [EDX + 0x28],0x1d5
0042654e  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426554  c782f8070000dc000000      MOV dword ptr [EDX + 0x7f8],0xdc
0042655e  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426564  c782c80f000097000000      MOV dword ptr [EDX + 0xfc8],0x97
0042656e  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426574  89b298170000              MOV dword ptr [EDX + 0x1798],ESI
0042657a  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426580  895a2c                    MOV dword ptr [EDX + 0x2c],EBX
00426583  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426589  c782fc07000085010000      MOV dword ptr [EDX + 0x7fc],0x185
00426593  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426599  c782cc0f000012020000      MOV dword ptr [EDX + 0xfcc],0x212
004265a3  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004265a9  c7829c170000c8000000      MOV dword ptr [EDX + 0x179c],0xc8
004265b3  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004265b9  c742301c010000            MOV dword ptr [EDX + 0x30],0x11c
004265c0  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004265c6  c782000800003d000000      MOV dword ptr [EDX + 0x800],0x3d
004265d0  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004265d6  89aad00f0000              MOV dword ptr [EDX + 0xfd0],EBP
004265dc  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
004265e2  ba0e000000                MOV EDX,0xe
004265e7  8996a0170000              MOV dword ptr [ESI + 0x17a0],EDX
004265ed  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
004265f3  c746342f010000            MOV dword ptr [ESI + 0x34],0x12f
004265fa  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426600  c786040800003d000000      MOV dword ptr [ESI + 0x804],0x3d
0042660a  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426610  89aed40f0000              MOV dword ptr [ESI + 0xfd4],EBP
00426616  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042661c  8996a4170000              MOV dword ptr [ESI + 0x17a4],EDX
00426622  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426628  c746381c010000            MOV dword ptr [ESI + 0x38],0x11c
0042662f  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426635  c786080800004c000000      MOV dword ptr [ESI + 0x808],0x4c
0042663f  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426645  89aed80f0000              MOV dword ptr [ESI + 0xfd8],EBP
0042664b  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426651  8996a8170000              MOV dword ptr [ESI + 0x17a8],EDX
00426657  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042665d  c7463c2f010000            MOV dword ptr [ESI + 0x3c],0x12f
00426664  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042666a  c7860c0800004c000000      MOV dword ptr [ESI + 0x80c],0x4c
00426674  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
0042667a  89aedc0f0000              MOV dword ptr [ESI + 0xfdc],EBP
00426680  8b357c114500              MOV ESI,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426686  8996ac170000              MOV dword ptr [ESI + 0x17ac],EDX
0042668c  8b157c114500              MOV EDX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00426692  c7420c0c000000            MOV dword ptr [EDX + 0xc],0xc
00426699  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042669f  895a10                    MOV dword ptr [EDX + 0x10],EBX
004266a2  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266a8  899ae0070000              MOV dword ptr [EDX + 0x7e0],EBX
004266ae  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266b4  bac0020000                MOV EDX,0x2c0
004266b9  8996b00f0000              MOV dword ptr [ESI + 0xfb0],EDX
004266bf  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266c5  c7868017000038010000      MOV dword ptr [ESI + 0x1780],0x138
004266cf  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266d5  895e14                    MOV dword ptr [ESI + 0x14],EBX
004266d8  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266de  c786e407000068010000      MOV dword ptr [ESI + 0x7e4],0x168
004266e8  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266ee  c786b40f0000b7010000      MOV dword ptr [ESI + 0xfb4],0x1b7
004266f8  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004266fe  c7868417000017000000      MOV dword ptr [ESI + 0x1784],0x17
00426708  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042670e  895e18                    MOV dword ptr [ESI + 0x18],EBX
00426711  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426717  c786e807000081010000      MOV dword ptr [ESI + 0x7e8],0x181
00426721  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426727  c786b80f0000b7010000      MOV dword ptr [ESI + 0xfb8],0x1b7
00426731  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426737  c7868817000017000000      MOV dword ptr [ESI + 0x1788],0x17
00426741  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426747  895e1c                    MOV dword ptr [ESI + 0x1c],EBX
0042674a  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426750  c786ec0700009b010000      MOV dword ptr [ESI + 0x7ec],0x19b
0042675a  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426760  8996bc0f0000              MOV dword ptr [ESI + 0xfbc],EDX
00426766  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042676c  c7828c17000002010000      MOV dword ptr [EDX + 0x178c],0x102
00426776  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042677c  895a20                    MOV dword ptr [EDX + 0x20],EBX
0042677f  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426785  c782f0070000a1020000      MOV dword ptr [EDX + 0x7f0],0x2a1
0042678f  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426795  c782c00f00001f020000      MOV dword ptr [EDX + 0xfc0],0x21f
0042679f  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267a5  c7829017000018000000      MOV dword ptr [EDX + 0x1790],0x18
004267af  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267b5  c7422424020000            MOV dword ptr [EDX + 0x24],0x224
004267bc  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267c2  ba6b010000                MOV EDX,0x16b
004267c7  8996f4070000              MOV dword ptr [ESI + 0x7f4],EDX
004267cd  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267d3  89aec40f0000              MOV dword ptr [ESI + 0xfc4],EBP
004267d9  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267df  89ae94170000              MOV dword ptr [ESI + 0x1794],EBP
004267e5  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267eb  c746283c020000            MOV dword ptr [ESI + 0x28],0x23c
004267f2  8b35a4114500              MOV ESI,dword ptr [DAT_004511a4]  ; DAT_004511a4
004267f8  8996f8070000              MOV dword ptr [ESI + 0x7f8],EDX
004267fe  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426804  89aac80f0000              MOV dword ptr [EDX + 0xfc8],EBP
0042680a  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426810  89aa98170000              MOV dword ptr [EDX + 0x1798],EBP
00426816  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042681c  c7422cbb010000            MOV dword ptr [EDX + 0x2c],0x1bb
00426823  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426829  c782fc07000084010000      MOV dword ptr [EDX + 0x7fc],0x184
00426833  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426839  c782cc0f000057010000      MOV dword ptr [EDX + 0xfcc],0x157
00426843  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426849  c7829c17000016000000      MOV dword ptr [EDX + 0x179c],0x16
00426853  8b15a4114500              MOV EDX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00426859  c7420c08000000            MOV dword ptr [EDX + 0xc],0x8
00426860  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426866  895a10                    MOV dword ptr [EDX + 0x10],EBX
00426869  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
0042686f  899ae0070000              MOV dword ptr [EDX + 0x7e0],EBX
00426875  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
0042687b  ba83020000                MOV EDX,0x283
00426880  8996b00f0000              MOV dword ptr [ESI + 0xfb0],EDX
00426886  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
0042688c  c78680170000a2000000      MOV dword ptr [ESI + 0x1780],0xa2
00426896  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
0042689c  895e14                    MOV dword ptr [ESI + 0x14],EBX
0042689f  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
004268a5  c786e4070000a3000000      MOV dword ptr [ESI + 0x7e4],0xa3
004268af  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
004268b5  8996b40f0000              MOV dword ptr [ESI + 0xfb4],EDX
004268bb  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
004268c1  c7868417000022000000      MOV dword ptr [ESI + 0x1784],0x22
004268cb  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
004268d1  895e18                    MOV dword ptr [ESI + 0x18],EBX
004268d4  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
004268da  c786e8070000c6000000      MOV dword ptr [ESI + 0x7e8],0xc6
004268e4  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
004268ea  8996b80f0000              MOV dword ptr [ESI + 0xfb8],EDX
004268f0  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004268f6  c7828817000018010000      MOV dword ptr [EDX + 0x1788],0x118
00426900  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426906  895a1c                    MOV dword ptr [EDX + 0x1c],EBX
00426909  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
0042690f  bae2010000                MOV EDX,0x1e2
00426914  8996ec070000              MOV dword ptr [ESI + 0x7ec],EDX
0042691a  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
00426920  c786bc0f0000ea000000      MOV dword ptr [ESI + 0xfbc],0xea
0042692a  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
00426930  89868c170000              MOV dword ptr [ESI + 0x178c],EAX
00426936  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
0042693c  c7462000010000            MOV dword ptr [ESI + 0x20],0x100
00426943  8b3588114500              MOV ESI,dword ptr [DAT_00451188]  ; DAT_00451188
00426949  8996f0070000              MOV dword ptr [ESI + 0x7f0],EDX
0042694f  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426955  c782c00f000058000000      MOV dword ptr [EDX + 0xfc0],0x58
0042695f  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426965  898290170000              MOV dword ptr [EDX + 0x1790],EAX
0042696b  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426970  895824                    MOV dword ptr [EAX + 0x24],EBX
00426973  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426979  c782f407000004020000      MOV dword ptr [EDX + 0x7f4],0x204
00426983  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426988  c780c40f000068010000      MOV dword ptr [EAX + 0xfc4],0x168
00426992  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426998  c7829417000016000000      MOV dword ptr [EDX + 0x1794],0x16
004269a2  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269a8  b888020000                MOV EAX,0x288
004269ad  894228                    MOV dword ptr [EDX + 0x28],EAX
004269b0  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269b6  c782f807000005000000      MOV dword ptr [EDX + 0x7f8],0x5
004269c0  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269c6  898ac80f0000              MOV dword ptr [EDX + 0xfc8],ECX
004269cc  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269d2  be0d000000                MOV ESI,0xd
004269d7  89b298170000              MOV dword ptr [EDX + 0x1798],ESI
004269dd  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269e3  89422c                    MOV dword ptr [EDX + 0x2c],EAX
004269e6  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269ec  c782fc0700001b000000      MOV dword ptr [EDX + 0x7fc],0x1b
004269f6  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
004269fc  898acc0f0000              MOV dword ptr [EDX + 0xfcc],ECX
00426a02  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a08  89b29c170000              MOV dword ptr [EDX + 0x179c],ESI
00426a0e  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a14  894230                    MOV dword ptr [EDX + 0x30],EAX
00426a17  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a1d  c7820008000031000000      MOV dword ptr [EDX + 0x800],0x31
00426a27  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a2d  898ad00f0000              MOV dword ptr [EDX + 0xfd0],ECX
00426a33  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a39  89b2a0170000              MOV dword ptr [EDX + 0x17a0],ESI
00426a3f  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a45  894234                    MOV dword ptr [EDX + 0x34],EAX
00426a48  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a4e  c7820408000047000000      MOV dword ptr [EDX + 0x804],0x47
00426a58  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a5e  898ad40f0000              MOV dword ptr [EDX + 0xfd4],ECX
00426a64  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a6a  89b2a4170000              MOV dword ptr [EDX + 0x17a4],ESI
00426a70  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a76  c7423867010000            MOV dword ptr [EDX + 0x38],0x167
00426a7d  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a83  c78208080000e3010000      MOV dword ptr [EDX + 0x808],0x1e3
00426a8d  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426a93  c782d80f00006c000000      MOV dword ptr [EDX + 0xfd8],0x6c
00426a9d  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426aa3  c782a817000012000000      MOV dword ptr [EDX + 0x17a8],0x12
00426aad  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426ab3  89423c                    MOV dword ptr [EDX + 0x3c],EAX
00426ab6  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426abb  c7800c0800005d000000      MOV dword ptr [EAX + 0x80c],0x5d
00426ac5  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426acb  898adc0f0000              MOV dword ptr [EDX + 0xfdc],ECX
00426ad1  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426ad6  89b0ac170000              MOV dword ptr [EAX + 0x17ac],ESI
00426adc  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
00426ae2  c7414074010000            MOV dword ptr [ECX + 0x40],0x174
00426ae9  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426aef  c78210080000f7010000      MOV dword ptr [EDX + 0x810],0x1f7
00426af9  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426afe  c780e00f000047000000      MOV dword ptr [EAX + 0xfe0],0x47
00426b08  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b0e  c781b017000009000000      MOV dword ptr [ECX + 0x17b0],0x9
00426b18  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b1e  b873010000                MOV EAX,0x173
00426b23  894244                    MOV dword ptr [EDX + 0x44],EAX
00426b26  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b2c  c7811408000002020000      MOV dword ptr [ECX + 0x814],0x202
00426b36  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b3c  b993000000                MOV ECX,0x93
00426b41  898ae40f0000              MOV dword ptr [EDX + 0xfe4],ECX
00426b47  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b4d  c782b41700000a000000      MOV dword ptr [EDX + 0x17b4],0xa
00426b57  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b5d  894248                    MOV dword ptr [EDX + 0x48],EAX
00426b60  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426b65  c780180800000d020000      MOV dword ptr [EAX + 0x818],0x20d
00426b6f  8b1588114500              MOV EDX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b75  898ae80f0000              MOV dword ptr [EDX + 0xfe8],ECX
00426b7b  a188114500                MOV EAX,[DAT_00451188]  ; DAT_00451188
00426b80  c780b81700000a000000      MOV dword ptr [EAX + 0x17b8],0xa
00426b8a  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
00426b90  68501f0000                PUSH 0x1f50
00426b95  89790c                    MOV dword ptr [ECX + 0xc],EDI
00426b98  e80fe50100                CALL operator_new  ; operator_new
00426b9d  83c404                    ADD ESP,0x4
00426ba0  89442414                  MOV dword ptr [ESP + local_410],EAX
00426ba4  3bc3                      CMP EAX,EBX
00426ba6  c78424200400000b000000    MOV dword ptr [ESP + local_4],0xb
00426bb1  7411                      JZ LAB_00426bc4
00426bb3  53                        PUSH EBX
00426bb4  68b0994400                PUSH s_LF2_CURSOR_004499b0  ; s_LF2_CURSOR_004499b0, str="LF2_CURSOR"
00426bb9  6a40                      PUSH 0x40
00426bbb  8bc8                      MOV ECX,EAX
00426bbd  e88e820100                CALL FUN_0043ee50  ; FUN_0043ee50
00426bc2  eb02                      JMP LAB_00426bc6
LAB_00426bc4:
00426bc4  33c0                      XOR EAX,EAX
LAB_00426bc6:
00426bc6  68501f0000                PUSH 0x1f50
00426bcb  c7842424040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
00426bd6  a398114500                MOV [DAT_00451198],EAX  ; DAT_00451198
00426bdb  e8cce40100                CALL operator_new  ; operator_new
00426be0  83c404                    ADD ESP,0x4
00426be3  89442414                  MOV dword ptr [ESP + local_410],EAX
00426be7  3bc3                      CMP EAX,EBX
00426be9  c78424200400000c000000    MOV dword ptr [ESP + local_4],0xc
00426bf4  7411                      JZ LAB_00426c07
00426bf6  53                        PUSH EBX
00426bf7  683c994400                PUSH DAT_0044993c  ; DAT_0044993c, str="CS2"
00426bfc  6a40                      PUSH 0x40
00426bfe  8bc8                      MOV ECX,EAX
00426c00  e84b820100                CALL FUN_0043ee50  ; FUN_0043ee50
00426c05  eb02                      JMP LAB_00426c09
LAB_00426c07:
00426c07  33c0                      XOR EAX,EAX
LAB_00426c09:
00426c09  68501f0000                PUSH 0x1f50
00426c0e  c7842424040000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
00426c19  a374114500                MOV [DAT_00451174],EAX  ; DAT_00451174
00426c1e  e889e40100                CALL operator_new  ; operator_new
00426c23  83c404                    ADD ESP,0x4
00426c26  89442414                  MOV dword ptr [ESP + local_410],EAX
00426c2a  3bc3                      CMP EAX,EBX
00426c2c  89b42420040000            MOV dword ptr [ESP + local_4],ESI
00426c33  7411                      JZ LAB_00426c46
00426c35  53                        PUSH EBX
00426c36  6838994400                PUSH DAT_00449938  ; DAT_00449938, str="CS3"
00426c3b  6a40                      PUSH 0x40
00426c3d  8bc8                      MOV ECX,EAX
00426c3f  e80c820100                CALL FUN_0043ee50  ; FUN_0043ee50
00426c44  eb02                      JMP LAB_00426c48
LAB_00426c46:
00426c46  33c0                      XOR EAX,EAX
LAB_00426c48:
00426c48  83ceff                    OR ESI,0xffffffff
00426c4b  68501f0000                PUSH 0x1f50
00426c50  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426c57  a364114500                MOV [DAT_00451164],EAX  ; DAT_00451164
00426c5c  e84be40100                CALL operator_new  ; operator_new
00426c61  83c404                    ADD ESP,0x4
00426c64  89442414                  MOV dword ptr [ESP + local_410],EAX
00426c68  3bc3                      CMP EAX,EBX
00426c6a  c78424200400000e000000    MOV dword ptr [ESP + local_4],0xe
00426c75  7411                      JZ LAB_00426c88
00426c77  53                        PUSH EBX
00426c78  6834994400                PUSH DAT_00449934  ; DAT_00449934, str="CS4"
00426c7d  6a40                      PUSH 0x40
00426c7f  8bc8                      MOV ECX,EAX
00426c81  e8ca810100                CALL FUN_0043ee50  ; FUN_0043ee50
00426c86  eb02                      JMP LAB_00426c8a
LAB_00426c88:
00426c88  33c0                      XOR EAX,EAX
LAB_00426c8a:
00426c8a  68501f0000                PUSH 0x1f50
00426c8f  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426c96  a384114500                MOV [DAT_00451184],EAX  ; DAT_00451184
00426c9b  e80ce40100                CALL operator_new  ; operator_new
00426ca0  83c404                    ADD ESP,0x4
00426ca3  89442414                  MOV dword ptr [ESP + local_410],EAX
00426ca7  3bc3                      CMP EAX,EBX
00426ca9  89bc2420040000            MOV dword ptr [ESP + local_4],EDI
00426cb0  7411                      JZ LAB_00426cc3
00426cb2  53                        PUSH EBX
00426cb3  6830994400                PUSH DAT_00449930  ; DAT_00449930, str="CS5"
00426cb8  6a40                      PUSH 0x40
00426cba  8bc8                      MOV ECX,EAX
00426cbc  e88f810100                CALL FUN_0043ee50  ; FUN_0043ee50
00426cc1  eb02                      JMP LAB_00426cc5
LAB_00426cc3:
00426cc3  33c0                      XOR EAX,EAX
LAB_00426cc5:
00426cc5  68501f0000                PUSH 0x1f50
00426cca  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426cd1  a394114500                MOV [DAT_00451194],EAX  ; DAT_00451194
00426cd6  e8d1e30100                CALL operator_new  ; operator_new
00426cdb  83c404                    ADD ESP,0x4
00426cde  89442414                  MOV dword ptr [ESP + local_410],EAX
00426ce2  3bc3                      CMP EAX,EBX
00426ce4  c784242004000010000000    MOV dword ptr [ESP + local_4],0x10
00426cef  7411                      JZ LAB_00426d02
00426cf1  53                        PUSH EBX
00426cf2  682c994400                PUSH DAT_0044992c  ; DAT_0044992c, str="CS6"
00426cf7  6a40                      PUSH 0x40
00426cf9  8bc8                      MOV ECX,EAX
00426cfb  e850810100                CALL FUN_0043ee50  ; FUN_0043ee50
00426d00  eb02                      JMP LAB_00426d04
LAB_00426d02:
00426d02  33c0                      XOR EAX,EAX
LAB_00426d04:
00426d04  68501f0000                PUSH 0x1f50
00426d09  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426d10  a380114500                MOV [DAT_00451180],EAX  ; DAT_00451180
00426d15  e892e30100                CALL operator_new  ; operator_new
00426d1a  83c404                    ADD ESP,0x4
00426d1d  89442414                  MOV dword ptr [ESP + local_410],EAX
00426d21  3bc3                      CMP EAX,EBX
00426d23  c784242004000011000000    MOV dword ptr [ESP + local_4],0x11
00426d2e  7411                      JZ LAB_00426d41
00426d30  53                        PUSH EBX
00426d31  6824994400                PUSH s_FRAME_00449924  ; s_FRAME_00449924, str="FRAME"
00426d36  6a40                      PUSH 0x40
00426d38  8bc8                      MOV ECX,EAX
00426d3a  e811810100                CALL FUN_0043ee50  ; FUN_0043ee50
00426d3f  eb02                      JMP LAB_00426d43
LAB_00426d41:
00426d41  33c0                      XOR EAX,EAX
LAB_00426d43:
00426d43  68501f0000                PUSH 0x1f50
00426d48  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426d4f  a3a8114500                MOV [DAT_004511a8],EAX  ; DAT_004511a8
00426d54  e853e30100                CALL operator_new  ; operator_new
00426d59  83c404                    ADD ESP,0x4
00426d5c  89442414                  MOV dword ptr [ESP + local_410],EAX
00426d60  3bc3                      CMP EAX,EBX
00426d62  c784242004000012000000    MOV dword ptr [ESP + local_4],0x12
00426d6d  7411                      JZ LAB_00426d80
00426d6f  53                        PUSH EBX
00426d70  681c994400                PUSH s_WORDS0_0044991c  ; s_WORDS0_0044991c, str="WORDS0"
00426d75  6a40                      PUSH 0x40
00426d77  8bc8                      MOV ECX,EAX
00426d79  e8d2800100                CALL FUN_0043ee50  ; FUN_0043ee50
00426d7e  eb02                      JMP LAB_00426d82
LAB_00426d80:
00426d80  33c0                      XOR EAX,EAX
LAB_00426d82:
00426d82  68501f0000                PUSH 0x1f50
00426d87  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426d8e  a3f4fa4400                MOV [DAT_0044faf4],EAX  ; DAT_0044faf4
00426d93  e814e30100                CALL operator_new  ; operator_new
00426d98  83c404                    ADD ESP,0x4
00426d9b  89442414                  MOV dword ptr [ESP + local_410],EAX
00426d9f  3bc3                      CMP EAX,EBX
00426da1  89ac2420040000            MOV dword ptr [ESP + local_4],EBP
00426da8  7411                      JZ LAB_00426dbb
00426daa  53                        PUSH EBX
00426dab  6814994400                PUSH s_WORDS1_00449914  ; s_WORDS1_00449914, str="WORDS1"
00426db0  6a40                      PUSH 0x40
00426db2  8bc8                      MOV ECX,EAX
00426db4  e897800100                CALL FUN_0043ee50  ; FUN_0043ee50
00426db9  eb02                      JMP LAB_00426dbd
LAB_00426dbb:
00426dbb  33c0                      XOR EAX,EAX
LAB_00426dbd:
00426dbd  68501f0000                PUSH 0x1f50
00426dc2  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426dc9  a388f84400                MOV [DAT_0044f888],EAX  ; DAT_0044f888
00426dce  e8d9e20100                CALL operator_new  ; operator_new
00426dd3  83c404                    ADD ESP,0x4
00426dd6  89442414                  MOV dword ptr [ESP + local_410],EAX
00426dda  3bc3                      CMP EAX,EBX
00426ddc  c784242004000014000000    MOV dword ptr [ESP + local_4],0x14
00426de7  7411                      JZ LAB_00426dfa
00426de9  53                        PUSH EBX
00426dea  680c994400                PUSH s_WORDS2_0044990c  ; s_WORDS2_0044990c, str="WORDS2"
00426def  6a40                      PUSH 0x40
00426df1  8bc8                      MOV ECX,EAX
00426df3  e858800100                CALL FUN_0043ee50  ; FUN_0043ee50
00426df8  eb02                      JMP LAB_00426dfc
LAB_00426dfa:
00426dfa  33c0                      XOR EAX,EAX
LAB_00426dfc:
00426dfc  68501f0000                PUSH 0x1f50
00426e01  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426e08  a3bcfc4400                MOV [DAT_0044fcbc],EAX  ; DAT_0044fcbc
00426e0d  e89ae20100                CALL operator_new  ; operator_new
00426e12  83c404                    ADD ESP,0x4
00426e15  89442414                  MOV dword ptr [ESP + local_410],EAX
00426e19  3bc3                      CMP EAX,EBX
00426e1b  c784242004000015000000    MOV dword ptr [ESP + local_4],0x15
00426e26  7411                      JZ LAB_00426e39
00426e28  53                        PUSH EBX
00426e29  6804994400                PUSH s_WORDS3_00449904  ; s_WORDS3_00449904, str="WORDS3"
00426e2e  6a40                      PUSH 0x40
00426e30  8bc8                      MOV ECX,EAX
00426e32  e819800100                CALL FUN_0043ee50  ; FUN_0043ee50
00426e37  eb02                      JMP LAB_00426e3b
LAB_00426e39:
00426e39  33c0                      XOR EAX,EAX
LAB_00426e3b:
00426e3b  68501f0000                PUSH 0x1f50
00426e40  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426e47  a368fb4400                MOV [DAT_0044fb68],EAX  ; DAT_0044fb68
00426e4c  e85be20100                CALL operator_new  ; operator_new
00426e51  83c404                    ADD ESP,0x4
00426e54  89442414                  MOV dword ptr [ESP + local_410],EAX
00426e58  3bc3                      CMP EAX,EBX
00426e5a  c784242004000016000000    MOV dword ptr [ESP + local_4],0x16
00426e65  7411                      JZ LAB_00426e78
00426e67  53                        PUSH EBX
00426e68  68fc984400                PUSH s_WORDS4_004498fc  ; s_WORDS4_004498fc, str="WORDS4"
00426e6d  6a40                      PUSH 0x40
00426e6f  8bc8                      MOV ECX,EAX
00426e71  e8da7f0100                CALL FUN_0043ee50  ; FUN_0043ee50
00426e76  eb02                      JMP LAB_00426e7a
LAB_00426e78:
00426e78  33c0                      XOR EAX,EAX
LAB_00426e7a:
00426e7a  68501f0000                PUSH 0x1f50
00426e7f  89b42424040000            MOV dword ptr [ESP + local_4],ESI
00426e86  a3f8fa4400                MOV [DAT_0044faf8],EAX  ; DAT_0044faf8
00426e8b  e81ce20100                CALL operator_new  ; operator_new
00426e90  83c404                    ADD ESP,0x4
00426e93  89442414                  MOV dword ptr [ESP + local_410],EAX
00426e97  3bc3                      CMP EAX,EBX
00426e99  c784242004000017000000    MOV dword ptr [ESP + local_4],0x17
00426ea4  7411                      JZ LAB_00426eb7
00426ea6  53                        PUSH EBX
00426ea7  68f4984400                PUSH s_WORDS5_004498f4  ; s_WORDS5_004498f4, str="WORDS5"
00426eac  6a40                      PUSH 0x40
00426eae  8bc8                      MOV ECX,EAX
00426eb0  e89b7f0100                CALL FUN_0043ee50  ; FUN_0043ee50
00426eb5  eb02                      JMP LAB_00426eb9
LAB_00426eb7:
00426eb7  33c0                      XOR EAX,EAX
LAB_00426eb9:
00426eb9  8b15f4fa4400              MOV EDX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
00426ebf  a380fd4400                MOV [DAT_0044fd80],EAX  ; DAT_0044fd80
00426ec4  b800010000                MOV EAX,0x100
00426ec9  89420c                    MOV dword ptr [EDX + 0xc],EAX
00426ecc  8b0d88f84400              MOV ECX,dword ptr [DAT_0044f888]  ; DAT_0044f888
00426ed2  89410c                    MOV dword ptr [ECX + 0xc],EAX
00426ed5  8b15bcfc4400              MOV EDX,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
00426edb  89420c                    MOV dword ptr [EDX + 0xc],EAX
00426ede  8b0d68fb4400              MOV ECX,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
00426ee4  89410c                    MOV dword ptr [ECX + 0xc],EAX
00426ee7  8b15f8fa4400              MOV EDX,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
00426eed  89420c                    MOV dword ptr [EDX + 0xc],EAX
00426ef0  8b0d80fd4400              MOV ECX,dword ptr [DAT_0044fd80]  ; DAT_0044fd80
00426ef6  33d2                      XOR EDX,EDX
00426ef8  89410c                    MOV dword ptr [ECX + 0xc],EAX
00426efb  89b42420040000            MOV dword ptr [ESP + local_4],ESI
00426f02  8954241c                  MOV dword ptr [ESP + local_408],EDX
00426f06  b8e0070000                MOV EAX,0x7e0
00426f0b  eb03                      JMP LAB_00426f10
LAB_00426f10:
00426f10  8b35f4fa4400              MOV ESI,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
00426f16  8bca                      MOV ECX,EDX
00426f18  c1ea04                    SHR EDX,0x4
00426f1b  23cf                      AND ECX,EDI
00426f1d  c1e104                    SHL ECX,0x4
00426f20  898c3030f8ffff            MOV dword ptr [EAX + ESI*0x1 + 0xfffff830],ECX
00426f27  8b35f4fa4400              MOV ESI,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
00426f2d  c1e204                    SHL EDX,0x4
00426f30  83c201                    ADD EDX,0x1
00426f33  891430                    MOV dword ptr [EAX + ESI*0x1],EDX
00426f36  8b35f4fa4400              MOV ESI,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
00426f3c  c78430d007000008000000    MOV dword ptr [EAX + ESI*0x1 + 0x7d0],0x8
00426f47  8b35f4fa4400              MOV ESI,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
00426f4d  c78430a00f000010000000    MOV dword ptr [EAX + ESI*0x1 + 0xfa0],0x10
00426f58  8b3588f84400              MOV ESI,dword ptr [DAT_0044f888]  ; DAT_0044f888
00426f5e  898c3030f8ffff            MOV dword ptr [EAX + ESI*0x1 + 0xfffff830],ECX
00426f65  8b3588f84400              MOV ESI,dword ptr [DAT_0044f888]  ; DAT_0044f888
00426f6b  891430                    MOV dword ptr [EAX + ESI*0x1],EDX
00426f6e  8b3588f84400              MOV ESI,dword ptr [DAT_0044f888]  ; DAT_0044f888
00426f74  c78430d007000008000000    MOV dword ptr [EAX + ESI*0x1 + 0x7d0],0x8
00426f7f  8b3588f84400              MOV ESI,dword ptr [DAT_0044f888]  ; DAT_0044f888
00426f85  c78430a00f000010000000    MOV dword ptr [EAX + ESI*0x1 + 0xfa0],0x10
00426f90  8b35bcfc4400              MOV ESI,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
00426f96  898c3030f8ffff            MOV dword ptr [EAX + ESI*0x1 + 0xfffff830],ECX
00426f9d  8b35bcfc4400              MOV ESI,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
00426fa3  891430                    MOV dword ptr [EAX + ESI*0x1],EDX
00426fa6  8b35bcfc4400              MOV ESI,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
00426fac  c78430d007000008000000    MOV dword ptr [EAX + ESI*0x1 + 0x7d0],0x8
00426fb7  8b35bcfc4400              MOV ESI,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
00426fbd  c78430a00f000010000000    MOV dword ptr [EAX + ESI*0x1 + 0xfa0],0x10
00426fc8  8b3568fb4400              MOV ESI,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
00426fce  898c3030f8ffff            MOV dword ptr [EAX + ESI*0x1 + 0xfffff830],ECX
00426fd5  8b3568fb4400              MOV ESI,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
00426fdb  891430                    MOV dword ptr [EAX + ESI*0x1],EDX
00426fde  8b3568fb4400              MOV ESI,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
00426fe4  c78430d007000008000000    MOV dword ptr [EAX + ESI*0x1 + 0x7d0],0x8
00426fef  8b3568fb4400              MOV ESI,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
00426ff5  c78430a00f000010000000    MOV dword ptr [EAX + ESI*0x1 + 0xfa0],0x10
00427000  8b35f8fa4400              MOV ESI,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
00427006  898c3030f8ffff            MOV dword ptr [EAX + ESI*0x1 + 0xfffff830],ECX
0042700d  8b35f8fa4400              MOV ESI,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
00427013  891430                    MOV dword ptr [EAX + ESI*0x1],EDX
00427016  8b35f8fa4400              MOV ESI,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
0042701c  c78430d007000008000000    MOV dword ptr [EAX + ESI*0x1 + 0x7d0],0x8
00427027  8b35f8fa4400              MOV ESI,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
0042702d  c78430a00f000010000000    MOV dword ptr [EAX + ESI*0x1 + 0xfa0],0x10
00427038  8b3580fd4400              MOV ESI,dword ptr [DAT_0044fd80]  ; DAT_0044fd80
0042703e  898c3030f8ffff            MOV dword ptr [EAX + ESI*0x1 + 0xfffff830],ECX
00427045  8b0d80fd4400              MOV ECX,dword ptr [DAT_0044fd80]  ; DAT_0044fd80
0042704b  891408                    MOV dword ptr [EAX + ECX*0x1],EDX
0042704e  8b1580fd4400              MOV EDX,dword ptr [DAT_0044fd80]  ; DAT_0044fd80
00427054  c78410d007000008000000    MOV dword ptr [EAX + EDX*0x1 + 0x7d0],0x8
0042705f  8b0d80fd4400              MOV ECX,dword ptr [DAT_0044fd80]  ; DAT_0044fd80
00427065  8b54241c                  MOV EDX,dword ptr [ESP + local_408]
00427069  c78408a00f000010000000    MOV dword ptr [EAX + ECX*0x1 + 0xfa0],0x10
00427074  83c201                    ADD EDX,0x1
00427077  83c004                    ADD EAX,0x4
0042707a  3de00b0000                CMP EAX,0xbe0
0042707f  8954241c                  MOV dword ptr [ESP + local_408],EDX
00427083  0f8c87feffff              JL LAB_00426f10
00427089  e8f2c3ffff                CALL FUN_00423480  ; FUN_00423480
0042708e  8b7c2420                  MOV EDI,dword ptr [ESP + local_404]
00427092  891d68d04400              MOV dword ptr [DAT_0044d068],EBX  ; DAT_0044d068
00427098  83ceff                    OR ESI,0xffffffff
LAB_0042709b:
0042709b  833d64d04400fe            CMP dword ptr [DAT_0044d064],-0x2  ; DAT_0044d064
004270a2  7525                      JNZ LAB_004270c9
004270a4  a1e80b4500                MOV EAX,[DAT_00450be8]  ; DAT_00450be8
004270a9  3bc6                      CMP EAX,ESI
004270ab  750c                      JNZ LAB_004270b9
004270ad  c70564d04400fdffffff      MOV dword ptr [DAT_0044d064],0xfffffffd  ; DAT_0044d064
004270b7  eb10                      JMP LAB_004270c9
LAB_004270b9:
004270b9  83f801                    CMP EAX,0x1
004270bc  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
004270c2  7505                      JNZ LAB_004270c9
004270c4  e817c7ffff                CALL FUN_004237e0  ; FUN_004237e0
LAB_004270c9:
004270c9  686c201000                PUSH 0x10206c
004270ce  6826020000                PUSH 0x226
004270d3  681a030000                PUSH 0x31a
004270d8  53                        PUSH EBX
004270d9  53                        PUSH EBX
004270da  e881e0feff                CALL FUN_00415160  ; FUN_00415160
004270df  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
004270e5  83c414                    ADD ESP,0x14
004270e8  3bcb                      CMP ECX,EBX
004270ea  750b                      JNZ LAB_004270f7
004270ec  e84fc7ffff                CALL FUN_00423840  ; FUN_00423840
004270f1  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
LAB_004270f7:
004270f7  391d64d04400              CMP dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
004270fd  57                        PUSH EDI
004270fe  53                        PUSH EBX
004270ff  6a01                      PUSH 0x1
00427101  56                        PUSH ESI
00427102  7509                      JNZ LAB_0042710d
00427104  8b15a43d4500              MOV EDX,dword ptr [DAT_00453da4]  ; DAT_00453da4
0042710a  52                        PUSH EDX
0042710b  eb01                      JMP LAB_0042710e
LAB_0042710d:
0042710d  53                        PUSH EBX
LAB_0042710e:
0042710e  53                        PUSH EBX
0042710f  e8fc7e0100                CALL FUN_0043f010  ; FUN_0043f010
00427114  a164d04400                MOV EAX,[DAT_0044d064]  ; DAT_0044d064
00427119  3bc3                      CMP EAX,EBX
0042711b  8b3598704400              MOV ESI,dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00427121  0f85a4040000              JNZ LAB_004275cb
00427127  e8a4c5ffff                CALL FUN_004236d0  ; FUN_004236d0
0042712c  b907000000                MOV ECX,0x7
00427131  bed8984400                MOV ESI,DAT_004498d8  ; DAT_004498d8, str="bz\"Pasvl Xqqg-\"Vtbtvkz\"Zooi"
00427136  8d7c2448                  LEA EDI,[ESP + 0x48]
0042713a  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_004498d8, str="bz\"Pasvl Xqqg-\"Vtbtvkz\"Zooi", s_asvl_Xqqg-"Vtbtvkz"Zooi_004498dc, str="asvl Xqqg-\"Vtbtvkz\"Zooi"
0042713c  b907000000                MOV ECX,0x7
00427141  beb8984400                MOV ESI,DAT_004498b8  ; DAT_004498b8, str="1:;<-3238-\"dlm\"uihjws!thsftyee"
00427146  8dbc2484000000            LEA EDI,[ESP + 0x84]
0042714d  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_004498b8, str="1:;<-3238-\"dlm\"uihjws!thsftyee", DAT_004498bc, str="-3238-\"dlm\"uihjws!thsftyee"
0042714f  a17c754500                MOV EAX,[DAT_0045757c]  ; DAT_0045757c
00427154  66a5                      MOVSW ES:EDI,ESI  ; DAT_004498bc, str="-3238-\"dlm\"uihjws!thsftyee"
00427156  a4                        MOVSB ES:EDI,ESI  ; s_238-"dlm"uihjws!thsftyee_004498be, str="238-\"dlm\"uihjws!thsftyee"
00427157  b907000000                MOV ECX,0x7
0042715c  be04924400                MOV ESI,DAT_00449204  ; DAT_00449204, str="huvs:01zwx0OiuvoeGkjhugu.dqp"
00427161  8d7c2464                  LEA EDI,[ESP + 0x64]
00427165  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_00449204, str="huvs:01zwx0OiuvoeGkjhugu.dqp", s_:01zwx0OiuvoeGkjhugu.dqp_00449208, str=":01zwx0OiuvoeGkjhugu.dqp"
00427167  05eb010000                ADD EAX,0x1eb
0042716c  a4                        MOVSB ES:EDI,ESI  ; s_:01zwx0OiuvoeGkjhugu.dqp_00449208, str=":01zwx0OiuvoeGkjhugu.dqp"
0042716d  8d742448                  LEA ESI,[ESP + 0x48]
00427171  89442414                  MOV dword ptr [ESP + local_410],EAX
00427175  33c9                      XOR ECX,ECX
00427177  8d5601                    LEA EDX,[ESI + 0x1]
0042717a  8d9b00000000              LEA EBX,[EBX]
LAB_00427180:
00427180  8a06                      MOV AL,byte ptr [ESI]
00427182  83c601                    ADD ESI,0x1
00427185  3ac3                      CMP AL,BL
00427187  75f7                      JNZ LAB_00427180
00427189  2bf2                      SUB ESI,EDX
0042718b  7425                      JZ LAB_004271b2
0042718d  8d4900                    LEA ECX,[ECX]
LAB_00427190:
00427190  8ad1                      MOV DL,CL
00427192  80e203                    AND DL,0x3
00427195  28540c48                  SUB byte ptr [ESP + ECX*0x1 + local_3db],DL
00427199  8d442448                  LEA EAX,[ESP + 0x48]
0042719d  83c101                    ADD ECX,0x1
004271a0  8d7001                    LEA ESI,[EAX + 0x1]
LAB_004271a3:
004271a3  8a10                      MOV DL,byte ptr [EAX]
004271a5  83c001                    ADD EAX,0x1
004271a8  3ad3                      CMP DL,BL
004271aa  75f7                      JNZ LAB_004271a3
004271ac  2bc6                      SUB EAX,ESI
004271ae  3bc8                      CMP ECX,EAX
004271b0  72de                      JC LAB_00427190
LAB_004271b2:
004271b2  8db42484000000            LEA ESI,[ESP + 0x84]
004271b9  33c9                      XOR ECX,ECX
004271bb  8d5601                    LEA EDX,[ESI + 0x1]
004271be  8bff                      MOV EDI,EDI
LAB_004271c0:
004271c0  8a06                      MOV AL,byte ptr [ESI]
004271c2  83c601                    ADD ESI,0x1
004271c5  3ac3                      CMP AL,BL
004271c7  75f7                      JNZ LAB_004271c0
004271c9  2bf2                      SUB ESI,EDX
004271cb  742a                      JZ LAB_004271f7
004271cd  8d4900                    LEA ECX,[ECX]
LAB_004271d0:
004271d0  8ac1                      MOV AL,CL
004271d2  2403                      AND AL,0x3
004271d4  28840c84000000            SUB byte ptr [ESP + ECX*0x1 + local_39f],AL
004271db  8d842484000000            LEA EAX,[ESP + 0x84]
004271e2  83c101                    ADD ECX,0x1
004271e5  8d7001                    LEA ESI,[EAX + 0x1]
LAB_004271e8:
004271e8  8a10                      MOV DL,byte ptr [EAX]
004271ea  83c001                    ADD EAX,0x1
004271ed  3ad3                      CMP DL,BL
004271ef  75f7                      JNZ LAB_004271e8
004271f1  2bc6                      SUB EAX,ESI
004271f3  3bc8                      CMP ECX,EAX
004271f5  72d9                      JC LAB_004271d0
LAB_004271f7:
004271f7  8d742464                  LEA ESI,[ESP + 0x64]
004271fb  33c9                      XOR ECX,ECX
004271fd  8d5601                    LEA EDX,[ESI + 0x1]
LAB_00427200:
00427200  8a06                      MOV AL,byte ptr [ESI]
00427202  83c601                    ADD ESI,0x1
00427205  3ac3                      CMP AL,BL
00427207  75f7                      JNZ LAB_00427200
00427209  2bf2                      SUB ESI,EDX
0042720b  7425                      JZ LAB_00427232
0042720d  8d4900                    LEA ECX,[ECX]
LAB_00427210:
00427210  8ad1                      MOV DL,CL
00427212  80e203                    AND DL,0x3
00427215  28540c64                  SUB byte ptr [ESP + ECX*0x1 + local_3bf],DL
00427219  8d442464                  LEA EAX,[ESP + 0x64]
0042721d  83c101                    ADD ECX,0x1
00427220  8d7001                    LEA ESI,[EAX + 0x1]
LAB_00427223:
00427223  8a10                      MOV DL,byte ptr [EAX]
00427225  83c001                    ADD EAX,0x1
00427228  3ad3                      CMP DL,BL
0042722a  75f7                      JNZ LAB_00427223
0042722c  2bc6                      SUB EAX,ESI
0042722e  3bc8                      CMP ECX,EAX
00427230  72de                      JC LAB_00427210
LAB_00427232:
00427232  8b7c2414                  MOV EDI,dword ptr [ESP + local_410]
00427236  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042723c  57                        PUSH EDI
0042723d  684f020000                PUSH 0x24f
00427242  685077d000                PUSH 0xd07750
00427247  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
0042724c  8d442458                  LEA EAX,[ESP + 0x58]
00427250  50                        PUSH EAX
00427251  51                        PUSH ECX
00427252  e839a0fdff                CALL FUN_00401290  ; FUN_00401290
00427257  8d4714                    LEA EAX,[EDI + 0x14]
0042725a  50                        PUSH EAX
0042725b  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00427260  684f020000                PUSH 0x24f
00427265  685077d000                PUSH 0xd07750
0042726a  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
0042726f  8d9424ac000000            LEA EDX,[ESP + 0xac]
00427276  52                        PUSH EDX
00427277  50                        PUSH EAX
00427278  e813a0fdff                CALL FUN_00401290  ; FUN_00401290
0042727d  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00427283  8d7728                    LEA ESI,[EDI + 0x28]
00427286  56                        PUSH ESI
00427287  684f020000                PUSH 0x24f
0042728c  685077d000                PUSH 0xd07750
00427291  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00427296  8d8c24a4000000            LEA ECX,[ESP + 0xa4]
0042729d  51                        PUSH ECX
0042729e  52                        PUSH EDX
0042729f  e8ec9ffdff                CALL FUN_00401290  ; FUN_00401290
004272a4  83c448                    ADD ESP,0x48
004272a7  813df04645004f020000      CMP dword ptr [DAT_004546f0],0x24f  ; DAT_004546f0
004272b1  0f8e81000000              JLE LAB_00427338
004272b7  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
004272bc  8d4f1e                    LEA ECX,[EDI + 0x1e]
004272bf  3bc1                      CMP EAX,ECX
004272c1  7e75                      JLE LAB_00427338
004272c3  8d573c                    LEA EDX,[EDI + 0x3c]
004272c6  3bc2                      CMP EAX,EDX
004272c8  7c08                      JL LAB_004272d2
004272ca  391d7c754500              CMP dword ptr [DAT_0045757c],EBX  ; DAT_0045757c
004272d0  7566                      JNZ LAB_00427338
LAB_004272d2:
004272d2  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004272d8  56                        PUSH ESI
004272d9  684f020000                PUSH 0x24f
004272de  68ffffff00                PUSH 0xffffff
004272e3  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
004272e8  8d442474                  LEA EAX,[ESP + 0x74]
004272ec  50                        PUSH EAX
004272ed  51                        PUSH ECX
004272ee  e89d9ffdff                CALL FUN_00401290  ; FUN_00401290
004272f3  83c418                    ADD ESP,0x18
004272f6  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004272fc  753a                      JNZ LAB_00427338
004272fe  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00427305  7531                      JNZ LAB_00427338
00427307  53                        PUSH EBX
00427308  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042730d  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00427313  e818a7fdff                CALL FUN_00401a30  ; FUN_00401a30
00427318  682c010000                PUSH 0x12c
0042731d  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00427323  6a01                      PUSH 0x1
00427325  53                        PUSH EBX
00427326  53                        PUSH EBX
00427327  689c984400                PUSH s_http://littlefighter.com_0044989c  ; s_http://littlefighter.com_0044989c, str="http://littlefighter.com"
0042732c  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00427331  53                        PUSH EBX
00427332  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00427338:
00427338  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
0042733d  3d63020000                CMP EAX,0x263
00427342  0f8ea9000000              JLE LAB_004273f1
00427348  3dae020000                CMP EAX,0x2ae
0042734d  0f8d9e000000              JGE LAB_004273f1
00427353  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00427359  3bcf                      CMP ECX,EDI
0042735b  0f8e90000000              JLE LAB_004273f1
00427361  8d4714                    LEA EAX,[EDI + 0x14]
00427364  3bc8                      CMP ECX,EAX
00427366  0f8d85000000              JGE LAB_004273f1
0042736c  33c0                      XOR EAX,EAX
0042736e  8bff                      MOV EDI,EDI
LAB_00427370:
00427370  8a4c044b                  MOV CL,byte ptr [ESP + EAX*0x1 + local_3d8]
00427374  888c04a4000000            MOV byte ptr [ESP + EAX*0x1 + local_37f],CL
0042737b  83c001                    ADD EAX,0x1
0042737e  3acb                      CMP CL,BL
00427380  75ee                      JNZ LAB_00427370
00427382  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00427387  57                        PUSH EDI
00427388  6863020000                PUSH 0x263
0042738d  68ffffff00                PUSH 0xffffff
00427392  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00427397  8d9424b4000000            LEA EDX,[ESP + 0xb4]
0042739e  52                        PUSH EDX
0042739f  50                        PUSH EAX
004273a0  889c24c6000000            MOV byte ptr [ESP + local_376],BL
004273a7  e8e49efdff                CALL FUN_00401290  ; FUN_00401290
004273ac  83c418                    ADD ESP,0x18
004273af  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004273b5  753a                      JNZ LAB_004273f1
004273b7  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004273be  7531                      JNZ LAB_004273f1
004273c0  53                        PUSH EBX
004273c1  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004273c6  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
004273cc  e85fa6fdff                CALL FUN_00401a30  ; FUN_00401a30
004273d1  682c010000                PUSH 0x12c
004273d6  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
004273dc  6a01                      PUSH 0x1
004273de  53                        PUSH EBX
004273df  53                        PUSH EBX
004273e0  6884984400                PUSH s_http://martiwong.com_00449884  ; s_http://martiwong.com_00449884, str="http://martiwong.com"
004273e5  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
004273ea  53                        PUSH EBX
004273eb  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_004273f1:
004273f1  813df0464500b4020000      CMP dword ptr [DAT_004546f0],0x2b4  ; DAT_004546f0
004273fb  0f8ea1000000              JLE LAB_004274a2
00427401  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00427407  3bcf                      CMP ECX,EDI
00427409  0f8e93000000              JLE LAB_004274a2
0042740f  8d4714                    LEA EAX,[EDI + 0x14]
00427412  3bc8                      CMP ECX,EAX
00427414  0f8d88000000              JGE LAB_004274a2
0042741a  33c0                      XOR EAX,EAX
0042741c  8d642400                  LEA ESP,[ESP]
LAB_00427420:
00427420  8a4c0457                  MOV CL,byte ptr [ESP + EAX*0x1 + local_3cc]
00427424  888c04a4000000            MOV byte ptr [ESP + EAX*0x1 + local_37f],CL
0042742b  83c001                    ADD EAX,0x1
0042742e  3acb                      CMP CL,BL
00427430  75ee                      JNZ LAB_00427420
00427432  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00427438  57                        PUSH EDI
00427439  68b6020000                PUSH 0x2b6
0042743e  68ffffff00                PUSH 0xffffff
00427443  6810206000                PUSH Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]  ; Rsrc_Bitmap_MENU_CLIP2_404.ImageData[4276]
00427448  8d8c24b4000000            LEA ECX,[ESP + 0xb4]
0042744f  51                        PUSH ECX
00427450  52                        PUSH EDX
00427451  889c24c8000000            MOV byte ptr [ESP + local_374],BL
00427458  e8339efdff                CALL FUN_00401290  ; FUN_00401290
0042745d  83c418                    ADD ESP,0x18
00427460  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427466  753a                      JNZ LAB_004274a2
00427468  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
0042746f  7531                      JNZ LAB_004274a2
00427471  53                        PUSH EBX
00427472  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427477  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
0042747d  e8aea5fdff                CALL FUN_00401a30  ; FUN_00401a30
00427482  682c010000                PUSH 0x12c
00427487  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
0042748d  6a01                      PUSH 0x1
0042748f  53                        PUSH EBX
00427490  53                        PUSH EBX
00427491  686c984400                PUSH s_http://lf2.net/starsky_0044986c  ; s_http://lf2.net/starsky_0044986c, str="http://lf2.net/starsky"
00427496  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
0042749b  53                        PUSH EBX
0042749c  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_004274a2:
004274a2  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
004274a7  ff15a0704400              CALL dword ptr [PTR_EnterCriticalSection_004470a0]  ; PTR_EnterCriticalSection_004470a0
004274ad  8b3524844500              MOV ESI,dword ptr [DAT_00458424]  ; DAT_00458424
004274b3  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
004274b8  ff159c704400              CALL dword ptr [PTR_LeaveCriticalSection_0044709c]  ; PTR_LeaveCriticalSection_0044709c
004274be  bf01000000                MOV EDI,0x1
004274c3  3bf7                      CMP ESI,EDI
004274c5  0f84b7000000              JZ LAB_00427582
004274cb  83fe02                    CMP ESI,0x2
004274ce  0f84ae000000              JZ LAB_00427582
004274d4  391de80b4500              CMP dword ptr [DAT_00450be8],EBX  ; DAT_00450be8
004274da  8b742420                  MOV ESI,dword ptr [ESP + local_404]
004274de  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004274e4  56                        PUSH ESI
004274e5  53                        PUSH EBX
004274e6  57                        PUSH EDI
004274e7  756f                      JNZ LAB_00427558
004274e9  6a06                      PUSH 0x6
004274eb  6a05                      PUSH 0x5
004274ed  68d5020000                PUSH 0x2d5
004274f2  e8197b0100                CALL FUN_0043f010  ; FUN_0043f010
004274f7  813df0464500d5020000      CMP dword ptr [DAT_004546f0],0x2d5  ; DAT_004546f0
00427501  0f8c96000000              JL LAB_0042759d
00427507  833ddc3c450012            CMP dword ptr [DAT_00453cdc],0x12  ; DAT_00453cdc
0042750e  0f8d89000000              JGE LAB_0042759d
00427514  56                        PUSH ESI
00427515  53                        PUSH EBX
00427516  57                        PUSH EDI
00427517  6a07                      PUSH 0x7
LAB_00427519:
00427519  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
0042751f  6a05                      PUSH 0x5
00427521  68d5020000                PUSH 0x2d5
00427526  e8e57a0100                CALL FUN_0043f010  ; FUN_0043f010
0042752b  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427531  756a                      JNZ LAB_0042759d
00427533  393d80754500              CMP dword ptr [DAT_00457580],EDI  ; DAT_00457580
00427539  7562                      JNZ LAB_0042759d
0042753b  53                        PUSH EBX
0042753c  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427541  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00427547  c70564d04400fdffffff      MOV dword ptr [DAT_0044d064],0xfffffffd  ; DAT_0044d064
00427551  e8daa4fdff                CALL FUN_00401a30  ; FUN_00401a30
00427556  eb45                      JMP LAB_0042759d
LAB_00427558:
00427558  6a08                      PUSH 0x8
0042755a  6a05                      PUSH 0x5
0042755c  68d5020000                PUSH 0x2d5
00427561  e8aa7a0100                CALL FUN_0043f010  ; FUN_0043f010
00427566  813df0464500d5020000      CMP dword ptr [DAT_004546f0],0x2d5  ; DAT_004546f0
00427570  7c2b                      JL LAB_0042759d
00427572  833ddc3c450012            CMP dword ptr [DAT_00453cdc],0x12  ; DAT_00453cdc
00427579  7d22                      JGE LAB_0042759d
0042757b  56                        PUSH ESI
0042757c  53                        PUSH EBX
0042757d  57                        PUSH EDI
0042757e  6a09                      PUSH 0x9
00427580  eb97                      JMP LAB_00427519
LAB_00427582:
00427582  8b742420                  MOV ESI,dword ptr [ESP + local_404]
00427586  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
0042758c  56                        PUSH ESI
0042758d  53                        PUSH EBX
0042758e  57                        PUSH EDI
0042758f  6a0b                      PUSH 0xb
00427591  6a05                      PUSH 0x5
00427593  68d5020000                PUSH 0x2d5
00427598  e8737a0100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042759d:
0042759d  a1a43d4500                MOV EAX,[DAT_00453da4]  ; DAT_00453da4
004275a2  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004275a8  56                        PUSH ESI
004275a9  53                        PUSH EBX
004275aa  6a01                      PUSH 0x1
004275ac  6a01                      PUSH 0x1
004275ae  83c060                    ADD EAX,0x60
004275b1  50                        PUSH EAX
004275b2  689b000000                PUSH 0x9b
004275b7  e8547a0100                CALL FUN_0043f010  ; FUN_0043f010
004275bc  a164d04400                MOV EAX,[DAT_0044d064]  ; DAT_0044d064
004275c1  8b7c2420                  MOV EDI,dword ptr [ESP + local_404]
004275c5  8b3598704400              MOV ESI,dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
LAB_004275cb:
004275cb  83f8fd                    CMP EAX,-0x3
004275ce  0f851f020000              JNZ LAB_004277f3
004275d4  8b2df4114500              MOV EBP,dword ptr [DAT_004511f4]  ; DAT_004511f4
004275da  3beb                      CMP EBP,EBX
004275dc  7505                      JNZ LAB_004275e3
004275de  8d6863                    LEA EBP,[EAX + 0x63]
004275e1  eb19                      JMP LAB_004275fc
LAB_004275e3:
004275e3  8d4d5a                    LEA ECX,[EBP + 0x5a]
004275e6  b8555555d5                MOV EAX,0xd5555555
004275eb  f7e9                      IMUL ECX
004275ed  8bca                      MOV ECX,EDX
004275ef  c1e91f                    SHR ECX,0x1f
004275f2  03ca                      ADD ECX,EDX
004275f4  03e9                      ADD EBP,ECX
004275f6  892df4114500              MOV dword ptr [DAT_004511f4],EBP  ; DAT_004511f4
LAB_004275fc:
004275fc  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427602  57                        PUSH EDI
00427603  53                        PUSH EBX
00427604  be01000000                MOV ESI,0x1
00427609  56                        PUSH ESI
0042760a  56                        PUSH ESI
0042760b  55                        PUSH EBP
0042760c  689b000000                PUSH 0x9b
00427611  e8fa790100                CALL FUN_0043f010  ; FUN_0043f010
00427616  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
0042761c  57                        PUSH EDI
0042761d  53                        PUSH EBX
0042761e  56                        PUSH ESI
0042761f  53                        PUSH EBX
00427620  8d5564                    LEA EDX,[EBP + 0x64]
00427623  52                        PUSH EDX
00427624  6a4b                      PUSH 0x4b
00427626  e8e5790100                CALL FUN_0043f010  ; FUN_0043f010
0042762b  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00427630  052fffffff                ADD EAX,0xffffff2f
00427635  3de9000000                CMP EAX,0xe9
0042763a  776d                      JA LAB_004276a9
0042763c  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00427642  8d85ae000000              LEA EAX,[EBP + 0xae]
00427648  3bc8                      CMP ECX,EAX
0042764a  7e5d                      JLE LAB_004276a9
0042764c  8d95cb000000              LEA EDX,[EBP + 0xcb]
00427652  3bca                      CMP ECX,EDX
00427654  7d53                      JGE LAB_004276a9
00427656  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
0042765c  57                        PUSH EDI
0042765d  53                        PUSH EBX
0042765e  56                        PUSH ESI
0042765f  6a03                      PUSH 0x3
00427661  50                        PUSH EAX
00427662  68d1000000                PUSH 0xd1
00427667  e8a4790100                CALL FUN_0043f010  ; FUN_0043f010
0042766c  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427672  7535                      JNZ LAB_004276a9
00427674  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
0042767a  752d                      JNZ LAB_004276a9
0042767c  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00427682  8935e80b4500              MOV dword ptr [DAT_00450be8],ESI  ; DAT_00450be8
00427688  e8a3bbffff                CALL FUN_00423230  ; FUN_00423230
0042768d  53                        PUSH EBX
0042768e  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427693  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00427699  891df4114500              MOV dword ptr [DAT_004511f4],EBX  ; DAT_004511f4
0042769f  e88ca3fdff                CALL FUN_00401a30  ; FUN_00401a30
004276a4  e837c1ffff                CALL FUN_004237e0  ; FUN_004237e0
LAB_004276a9:
004276a9  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
004276ae  052ffeffff                ADD EAX,0xfffffe2f
004276b3  83f857                    CMP EAX,0x57
004276b6  7768                      JA LAB_00427720
004276b8  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
004276be  8d85ae000000              LEA EAX,[EBP + 0xae]
004276c4  3bc8                      CMP ECX,EAX
004276c6  7e58                      JLE LAB_00427720
004276c8  8d95cb000000              LEA EDX,[EBP + 0xcb]
004276ce  3bca                      CMP ECX,EDX
004276d0  7d4e                      JGE LAB_00427720
004276d2  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004276d8  57                        PUSH EDI
004276d9  53                        PUSH EBX
004276da  56                        PUSH ESI
004276db  6a04                      PUSH 0x4
004276dd  50                        PUSH EAX
004276de  68d1010000                PUSH 0x1d1
004276e3  e828790100                CALL FUN_0043f010  ; FUN_0043f010
004276e8  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004276ee  7530                      JNZ LAB_00427720
004276f0  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
004276f6  7528                      JNZ LAB_00427720
004276f8  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
004276fe  891de80b4500              MOV dword ptr [DAT_00450be8],EBX  ; DAT_00450be8
00427704  e827bbffff                CALL FUN_00423230  ; FUN_00423230
00427709  53                        PUSH EBX
0042770a  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042770f  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00427715  891df4114500              MOV dword ptr [DAT_004511f4],EBX  ; DAT_004511f4
0042771b  e810a3fdff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00427720:
00427720  391df4114500              CMP dword ptr [DAT_004511f4],EBX  ; DAT_004511f4
00427726  0f8591000000              JNZ LAB_004277bd
0042772c  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00427731  0535ffffff                ADD EAX,0xffffff35
00427736  3d66010000                CMP EAX,0x166
0042773b  7763                      JA LAB_004277a0
0042773d  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00427743  8d85f0000000              LEA EAX,[EBP + 0xf0]
00427749  3bc8                      CMP ECX,EAX
0042774b  7e53                      JLE LAB_004277a0
0042774d  8d9506010000              LEA EDX,[EBP + 0x106]
00427753  3bca                      CMP ECX,EDX
00427755  7d49                      JGE LAB_004277a0
00427757  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
0042775d  57                        PUSH EDI
0042775e  53                        PUSH EBX
0042775f  56                        PUSH ESI
00427760  6a05                      PUSH 0x5
00427762  50                        PUSH EAX
00427763  68ca000000                PUSH 0xca
00427768  e8a3780100                CALL FUN_0043f010  ; FUN_0043f010
0042776d  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427773  7523                      JNZ LAB_00427798
00427775  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
0042777b  751b                      JNZ LAB_00427798
0042777d  53                        PUSH EBX
0042777e  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00427783  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00427789  c705f4114500efffffff      MOV dword ptr [DAT_004511f4],0xffffffef  ; DAT_004511f4
00427793  e898a2fdff                CALL FUN_00401a30  ; FUN_00401a30
LAB_00427798:
00427798  391df4114500              CMP dword ptr [DAT_004511f4],EBX  ; DAT_004511f4
0042779e  751d                      JNZ LAB_004277bd
LAB_004277a0:
004277a0  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004277a6  57                        PUSH EDI
004277a7  53                        PUSH EBX
004277a8  56                        PUSH ESI
004277a9  56                        PUSH ESI
004277aa  81c505010000              ADD EBP,0x105
004277b0  55                        PUSH EBP
004277b1  6a4b                      PUSH 0x4b
004277b3  e858780100                CALL FUN_0043f010  ; FUN_0043f010
004277b8  e9810f0000                JMP LAB_0042873e
LAB_004277bd:
004277bd  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004277c3  57                        PUSH EDI
004277c4  53                        PUSH EBX
004277c5  56                        PUSH ESI
004277c6  6a02                      PUSH 0x2
004277c8  8d8506010000              LEA EAX,[EBP + 0x106]
004277ce  50                        PUSH EAX
004277cf  6a4b                      PUSH 0x4b
004277d1  e83a780100                CALL FUN_0043f010  ; FUN_0043f010
004277d6  8b0d88114500              MOV ECX,dword ptr [DAT_00451188]  ; DAT_00451188
004277dc  57                        PUSH EDI
004277dd  53                        PUSH EBX
004277de  56                        PUSH ESI
004277df  56                        PUSH ESI
004277e0  81c51e020000              ADD EBP,0x21e
004277e6  55                        PUSH EBP
004277e7  6a4b                      PUSH 0x4b
004277e9  e822780100                CALL FUN_0043f010  ; FUN_0043f010
004277ee  e94b0f0000                JMP LAB_0042873e
LAB_004277f3:
004277f3  83f8ff                    CMP EAX,-0x1
004277f6  0f8511010000              JNZ LAB_0042790d
004277fc  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00427802  57                        PUSH EDI
00427803  53                        PUSH EBX
00427804  6a01                      PUSH 0x1
00427806  6a05                      PUSH 0x5
00427808  68cd000000                PUSH 0xcd
0042780d  6802010000                PUSH 0x102
00427812  e8f9770100                CALL FUN_0043f010  ; FUN_0043f010
00427817  f605f011450001            TEST byte ptr [DAT_004511f0],0x1  ; DAT_004511f0
0042781e  8b2d50724400              MOV EBP,dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
00427824  750e                      JNZ LAB_00427834
00427826  830df011450001            OR dword ptr [DAT_004511f0],0x1  ; DAT_004511f0
0042782d  ffd5                      CALL EBP
0042782f  a3ec114500                MOV [DAT_004511ec],EAX  ; DAT_004511ec
LAB_00427834:
00427834  ffd5                      CALL EBP
00427836  2b05ec114500              SUB EAX,dword ptr [DAT_004511ec]  ; DAT_004511ec
0042783c  3d96000000                CMP EAX,0x96
00427841  761d                      JBE LAB_00427860
00427843  a1e8114500                MOV EAX,[DAT_004511e8]  ; DAT_004511e8
00427848  83c001                    ADD EAX,0x1
0042784b  99                        CDQ
0042784c  b90e000000                MOV ECX,0xe
00427851  f7f9                      IDIV ECX
00427853  8915e8114500              MOV dword ptr [DAT_004511e8],EDX  ; DAT_004511e8
00427859  ffd5                      CALL EBP
0042785b  a3ec114500                MOV [DAT_004511ec],EAX  ; DAT_004511ec
LAB_00427860:
00427860  33f6                      XOR ESI,ESI
00427862  391de8114500              CMP dword ptr [DAT_004511e8],EBX  ; DAT_004511e8
00427868  7e2b                      JLE LAB_00427895
0042786a  bd1c010000                MOV EBP,0x11c
0042786f  90                        NOP
LAB_00427870:
00427870  68d77f5700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[14099]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[14099]
00427875  6a0c                      PUSH 0xc
00427877  6a05                      PUSH 0x5
00427879  6822010000                PUSH 0x122
0042787e  55                        PUSH EBP
0042787f  e8dcd8feff                CALL FUN_00415160  ; FUN_00415160
00427884  83c601                    ADD ESI,0x1
00427887  83c414                    ADD ESP,0x14
0042788a  83c514                    ADD EBP,0x14
0042788d  3b35e8114500              CMP ESI,dword ptr [DAT_004511e8]  ; DAT_004511e8
00427893  7cdb                      JL LAB_00427870
LAB_00427895:
00427895  8b0df0464500              MOV ECX,dword ptr [DAT_004546f0]  ; DAT_004546f0
0042789b  81f94b010000              CMP ECX,0x14b
004278a1  7c5e                      JL LAB_00427901
004278a3  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
004278a8  3d40010000                CMP EAX,0x140
004278ad  7c52                      JL LAB_00427901
004278af  81f9e2010000              CMP ECX,0x1e2
004278b5  7d4a                      JGE LAB_00427901
004278b7  3d5a010000                CMP EAX,0x15a
004278bc  7d43                      JGE LAB_00427901
004278be  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
004278c4  57                        PUSH EDI
004278c5  53                        PUSH EBX
004278c6  6a01                      PUSH 0x1
004278c8  6a06                      PUSH 0x6
004278ca  6840010000                PUSH 0x140
004278cf  684b010000                PUSH 0x14b
004278d4  e837770100                CALL FUN_0043f010  ; FUN_0043f010
004278d9  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004278df  7520                      JNZ LAB_00427901
004278e1  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004278e8  7517                      JNZ LAB_00427901
004278ea  53                        PUSH EBX
004278eb  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
004278f0  e83ba1fdff                CALL FUN_00401a30  ; FUN_00401a30
004278f5  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
004278fb  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
LAB_00427901:
00427901  8305e411450001            ADD dword ptr [DAT_004511e4],0x1  ; DAT_004511e4
00427908  e9310e0000                JMP LAB_0042873e
LAB_0042790d:
0042790d  3bc3                      CMP EAX,EBX
0042790f  0f8592030000              JNZ LAB_00427ca7
00427915  8b2da43d4500              MOV EBP,dword ptr [DAT_00453da4]  ; DAT_00453da4
0042791b  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00427921  57                        PUSH EDI
00427922  53                        PUSH EBX
00427923  6a01                      PUSH 0x1
00427925  53                        PUSH EBX
00427926  81c5ca000000              ADD EBP,0xca
0042792c  55                        PUSH EBP
0042792d  6807010000                PUSH 0x107
00427932  e8d9760100                CALL FUN_0043f010  ; FUN_0043f010
00427937  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
0042793c  33c9                      XOR ECX,ECX
0042793e  3d14010000                CMP EAX,0x114
00427943  891de0114500              MOV dword ptr [DAT_004511e0],EBX  ; DAT_004511e0
00427949  0f8c45030000              JL LAB_00427c94
0042794f  3d08020000                CMP EAX,0x208
00427954  0f8f3a030000              JG LAB_00427c94
0042795a  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
0042795f  8d550f                    LEA EDX,[EBP + 0xf]
00427962  3bc2                      CMP EAX,EDX
00427964  7c0c                      JL LAB_00427972
00427966  8d5527                    LEA EDX,[EBP + 0x27]
00427969  3bc2                      CMP EAX,EDX
0042796b  7f05                      JG LAB_00427972
0042796d  b901000000                MOV ECX,0x1
LAB_00427972:
00427972  8d552d                    LEA EDX,[EBP + 0x2d]
00427975  3bc2                      CMP EAX,EDX
00427977  89542414                  MOV dword ptr [ESP + local_410],EDX
0042797b  7c0c                      JL LAB_00427989
0042797d  8d5546                    LEA EDX,[EBP + 0x46]
00427980  3bc2                      CMP EAX,EDX
00427982  7f05                      JG LAB_00427989
00427984  b902000000                MOV ECX,0x2
LAB_00427989:
00427989  8d554d                    LEA EDX,[EBP + 0x4d]
0042798c  3bc2                      CMP EAX,EDX
0042798e  7c0c                      JL LAB_0042799c
00427990  8d5566                    LEA EDX,[EBP + 0x66]
00427993  3bc2                      CMP EAX,EDX
00427995  7f05                      JG LAB_0042799c
00427997  b903000000                MOV ECX,0x3
LAB_0042799c:
0042799c  8d556b                    LEA EDX,[EBP + 0x6b]
0042799f  3bc2                      CMP EAX,EDX
004279a1  7c0f                      JL LAB_004279b2
004279a3  8db584000000              LEA ESI,[EBP + 0x84]
004279a9  3bc6                      CMP EAX,ESI
004279ab  7f05                      JG LAB_004279b2
004279ad  b904000000                MOV ECX,0x4
LAB_004279b2:
004279b2  8db589000000              LEA ESI,[EBP + 0x89]
004279b8  3bc6                      CMP EAX,ESI
004279ba  7c0e                      JL LAB_004279ca
004279bc  8db5a2000000              LEA ESI,[EBP + 0xa2]
004279c2  3bc6                      CMP EAX,ESI
004279c4  0f8e71020000              JLE LAB_00427c3b
LAB_004279ca:
004279ca  be01000000                MOV ESI,0x1
004279cf  3bce                      CMP ECX,ESI
004279d1  0f8591000000              JNZ LAB_00427a68
004279d7  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004279dd  57                        PUSH EDI
004279de  53                        PUSH EBX
004279df  56                        PUSH ESI
004279e0  6a07                      PUSH 0x7
004279e2  83c50d                    ADD EBP,0xd
004279e5  55                        PUSH EBP
004279e6  6815010000                PUSH 0x115
004279eb  e820760100                CALL FUN_0043f010  ; FUN_0043f010
004279f0  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004279f6  0f8598020000              JNZ LAB_00427c94
004279fc  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
00427a02  0f858c020000              JNZ LAB_00427c94
00427a08  53                        PUSH EBX
00427a09  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427a0e  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00427a14  e817a0fdff                CALL FUN_00401a30  ; FUN_00401a30
00427a19  8b442418                  MOV EAX,dword ptr [ESP + local_40c]
00427a1d  c605bf53450075            MOV byte ptr [DAT_004553bf],0x75  ; DAT_004553bf
00427a24  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00427a2a  8930                      MOV dword ptr [EAX],ESI
00427a2c  e88fb0ffff                CALL FUN_00422ac0  ; FUN_00422ac0
00427a31  57                        PUSH EDI
00427a32  6860d04400                PUSH DAT_0044d060  ; DAT_0044d060
00427a37  89354c0b4500              MOV dword ptr [DAT_00450b4c],ESI  ; DAT_00450b4c
00427a3d  c705500b450002000000      MOV dword ptr [DAT_00450b50],0x2  ; DAT_00450b50
00427a47  c705540b450003000000      MOV dword ptr [DAT_00450b54],0x3  ; DAT_00450b54
00427a51  c705580b450004000000      MOV dword ptr [DAT_00450b58],0x4  ; DAT_00450b58
00427a5b  e8a0c0ffff                CALL FUN_00423b00  ; FUN_00423b00
00427a60  83c408                    ADD ESP,0x8
00427a63  e9d60c0000                JMP LAB_0042873e
LAB_00427a68:
00427a68  83f902                    CMP ECX,0x2
00427a6b  0f850d010000              JNZ LAB_00427b7e
00427a71  e84ab0ffff                CALL FUN_00422ac0  ; FUN_00422ac0
00427a76  8b4c2414                  MOV ECX,dword ptr [ESP + local_410]
00427a7a  57                        PUSH EDI
00427a7b  53                        PUSH EBX
00427a7c  56                        PUSH ESI
00427a7d  6a08                      PUSH 0x8
00427a7f  51                        PUSH ECX
00427a80  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427a86  6815010000                PUSH 0x115
00427a8b  e880750100                CALL FUN_0043f010  ; FUN_0043f010
00427a90  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
00427a96  0f85f8010000              JNZ LAB_00427c94
00427a9c  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427aa2  0f85ec010000              JNZ LAB_00427c94
00427aa8  53                        PUSH EBX
00427aa9  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427aae  891d80754500              MOV dword ptr [DAT_00457580],EBX  ; DAT_00457580
00427ab4  e8779ffdff                CALL FUN_00401a30  ; FUN_00401a30
00427ab9  8b15f4464500              MOV EDX,dword ptr [DAT_004546f4]  ; DAT_004546f4
00427abf  52                        PUSH EDX
00427ac0  893564d04400              MOV dword ptr [DAT_0044d064],ESI  ; DAT_0044d064
00427ac6  e895b0fdff                CALL FUN_00402b60  ; FUN_00402b60
00427acb  83c404                    ADD ESP,0x4
00427ace  85c0                      TEST EAX,EAX
00427ad0  7517                      JNZ LAB_00427ae9
00427ad2  53                        PUSH EBX
00427ad3  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00427ad8  685c984400                PUSH s_InitWinSock()_0044985c  ; s_InitWinSock()_0044985c, str="InitWinSock()"
00427add  53                        PUSH EBX
00427ade  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00427ae4  e9f50c0000                JMP LAB_004287de
LAB_00427ae9:
00427ae9  68c8000000                PUSH 0xc8
00427aee  53                        PUSH EBX
00427aef  6840f34400                PUSH DAT_0044f340  ; DAT_0044f340
00427af4  e8a7d50100                CALL memset  ; memset
00427af9  a164f24400                MOV EAX,[DAT_0044f264]  ; DAT_0044f264
00427afe  83c40c                    ADD ESP,0xc
00427b01  50                        PUSH EAX
00427b02  e883780100                CALL inet_ntoa  ; inet_ntoa
00427b07  ba40f34400                MOV EDX,DAT_0044f340  ; DAT_0044f340
00427b0c  8d642400                  LEA ESP,[ESP]
LAB_00427b10:
00427b10  8a08                      MOV CL,byte ptr [EAX]
00427b12  880a                      MOV byte ptr [EDX],CL  ; DAT_0044f340, DAT_0044f341
00427b14  03c6                      ADD EAX,ESI
00427b16  03d6                      ADD EDX,ESI
00427b18  3acb                      CMP CL,BL
00427b1a  75f4                      JNZ LAB_00427b10
00427b1c  8b0db4f14400              MOV ECX,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00427b22  6a10                      PUSH 0x10
00427b24  688cf54400                PUSH DAT_0044f58c  ; DAT_0044f58c
00427b29  51                        PUSH ECX
00427b2a  e8c7780100                CALL bind  ; bind
00427b2f  83f8ff                    CMP EAX,-0x1
00427b32  7511                      JNZ LAB_00427b45
00427b34  8b15b4f14400              MOV EDX,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00427b3a  52                        PUSH EDX
00427b3b  e874780100                CALL closesocket  ; closesocket
00427b40  e9990c0000                JMP LAB_004287de
LAB_00427b45:
00427b45  a1b4f14400                MOV EAX,[DAT_0044f1b4]  ; DAT_0044f1b4
00427b4a  6a05                      PUSH 0x5
00427b4c  50                        PUSH EAX
00427b4d  e89e780100                CALL listen  ; listen
00427b52  83f8ff                    CMP EAX,-0x1
00427b55  0f8539010000              JNZ LAB_00427c94
00427b5b  53                        PUSH EBX
00427b5c  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00427b61  6848984400                PUSH s_Listening()_error_00449848  ; s_Listening()_error_00449848, str="Listening() error"
00427b66  53                        PUSH EBX
00427b67  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00427b6d  8b0db4f14400              MOV ECX,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00427b73  51                        PUSH ECX
00427b74  e83b780100                CALL closesocket  ; closesocket
00427b79  e9600c0000                JMP LAB_004287de
LAB_00427b7e:
00427b7e  83f903                    CMP ECX,0x3
00427b81  7559                      JNZ LAB_00427bdc
00427b83  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427b89  57                        PUSH EDI
00427b8a  53                        PUSH EBX
00427b8b  56                        PUSH ESI
00427b8c  6a09                      PUSH 0x9
00427b8e  83c54c                    ADD EBP,0x4c
00427b91  55                        PUSH EBP
00427b92  6815010000                PUSH 0x115
00427b97  e874740100                CALL FUN_0043f010  ; FUN_0043f010
00427b9c  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
00427ba2  0f85ec000000              JNZ LAB_00427c94
00427ba8  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427bae  0f85e0000000              JNZ LAB_00427c94
00427bb4  53                        PUSH EBX
00427bb5  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427bba  e8719efdff                CALL FUN_00401a30  ; FUN_00401a30
00427bbf  57                        PUSH EDI
00427bc0  6860d04400                PUSH DAT_0044d060  ; DAT_0044d060
00427bc5  c70564d0440006000000      MOV dword ptr [DAT_0044d064],0x6  ; DAT_0044d064
00427bcf  e82cbfffff                CALL FUN_00423b00  ; FUN_00423b00
00427bd4  83c408                    ADD ESP,0x8
00427bd7  e9620b0000                JMP LAB_0042873e
LAB_00427bdc:
00427bdc  83f904                    CMP ECX,0x4
00427bdf  7555                      JNZ LAB_00427c36
00427be1  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00427be7  57                        PUSH EDI
00427be8  53                        PUSH EBX
00427be9  56                        PUSH ESI
00427bea  56                        PUSH ESI
00427beb  52                        PUSH EDX
00427bec  6817010000                PUSH 0x117
00427bf1  e81a740100                CALL FUN_0043f010  ; FUN_0043f010
00427bf6  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
00427bfc  0f8592000000              JNZ LAB_00427c94
00427c02  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427c08  0f8586000000              JNZ LAB_00427c94
00427c0e  53                        PUSH EBX
00427c0f  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427c14  e8179efdff                CALL FUN_00401a30  ; FUN_00401a30
00427c19  57                        PUSH EDI
00427c1a  6860d04400                PUSH DAT_0044d060  ; DAT_0044d060
00427c1f  c70564d0440007000000      MOV dword ptr [DAT_0044d064],0x7  ; DAT_0044d064
00427c29  e8d2beffff                CALL FUN_00423b00  ; FUN_00423b00
00427c2e  83c408                    ADD ESP,0x8
00427c31  e9080b0000                JMP LAB_0042873e
LAB_00427c36:
00427c36  83f905                    CMP ECX,0x5
00427c39  7559                      JNZ LAB_00427c94
LAB_00427c3b:
00427c3b  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00427c41  57                        PUSH EDI
00427c42  53                        PUSH EBX
00427c43  6a01                      PUSH 0x1
00427c45  6a02                      PUSH 0x2
00427c47  81c58b000000              ADD EBP,0x8b
00427c4d  55                        PUSH EBP
00427c4e  6817010000                PUSH 0x117
00427c53  e8b8730100                CALL FUN_0043f010  ; FUN_0043f010
00427c58  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00427c5f  7533                      JNZ LAB_00427c94
00427c61  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427c67  752b                      JNZ LAB_00427c94
00427c69  53                        PUSH EBX
00427c6a  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427c6f  e8bc9dfdff                CALL FUN_00401a30  ; FUN_00401a30
00427c74  682c010000                PUSH 0x12c
00427c79  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00427c7f  6a01                      PUSH 0x1
00427c81  53                        PUSH EBX
00427c82  53                        PUSH EBX
00427c83  689c984400                PUSH s_http://littlefighter.com_0044989c  ; s_http://littlefighter.com_0044989c, str="http://littlefighter.com"
00427c88  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00427c8d  53                        PUSH EBX
00427c8e  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00427c94:
00427c94  57                        PUSH EDI
00427c95  6860d04400                PUSH DAT_0044d060  ; DAT_0044d060
00427c9a  e861beffff                CALL FUN_00423b00  ; FUN_00423b00
00427c9f  83c408                    ADD ESP,0x8
00427ca2  e9970a0000                JMP LAB_0042873e
LAB_00427ca7:
00427ca7  83f801                    CMP EAX,0x1
00427caa  0f85c5020000              JNZ LAB_00427f75
00427cb0  391dac114500              CMP dword ptr [DAT_004511ac],EBX  ; DAT_004511ac
00427cb6  7505                      JNZ LAB_00427cbd
00427cb8  e883bbffff                CALL FUN_00423840  ; FUN_00423840
LAB_00427cbd:
00427cbd  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
00427cc3  57                        PUSH EDI
00427cc4  53                        PUSH EBX
00427cc5  6a01                      PUSH 0x1
00427cc7  6aff                      PUSH -0x1
00427cc9  53                        PUSH EBX
00427cca  53                        PUSH EBX
00427ccb  e840730100                CALL FUN_0043f010  ; FUN_0043f010
00427cd0  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427cd6  57                        PUSH EDI
00427cd7  53                        PUSH EBX
00427cd8  6a01                      PUSH 0x1
00427cda  6a01                      PUSH 0x1
00427cdc  6a69                      PUSH 0x69
00427cde  689b000000                PUSH 0x9b
00427ce3  e828730100                CALL FUN_0043f010  ; FUN_0043f010
00427ce8  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427cee  57                        PUSH EDI
00427cef  53                        PUSH EBX
00427cf0  6a01                      PUSH 0x1
00427cf2  6a03                      PUSH 0x3
00427cf4  68de000000                PUSH 0xde
00427cf9  68fd000000                PUSH 0xfd
00427cfe  e80d730100                CALL FUN_0043f010  ; FUN_0043f010
00427d03  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427d09  57                        PUSH EDI
00427d0a  53                        PUSH EBX
00427d0b  6a01                      PUSH 0x1
00427d0d  6a0e                      PUSH 0xe
00427d0f  684f010000                PUSH 0x14f
00427d14  68fd000000                PUSH 0xfd
00427d19  e8f2720100                CALL FUN_0043f010  ; FUN_0043f010
00427d1e  6840f34400                PUSH DAT_0044f340  ; DAT_0044f340
00427d23  8d94245c010000            LEA EDX,[ESP + 0x15c]
00427d2a  6830984400                PUSH s_Your_IP_Address:_%s_00449830  ; s_Your_IP_Address:_%s_00449830, str=" Your IP Address: %s"
00427d2f  52                        PUSH EDX
00427d30  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00427d36  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00427d3c  68fb000000                PUSH 0xfb
00427d41  6821010000                PUSH 0x121
00427d46  68ffffff00                PUSH 0xffffff
00427d4b  68001e5000                PUSH Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]  ; Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]
00427d50  8d842474010000            LEA EAX,[ESP + 0x174]
00427d57  50                        PUSH EAX
00427d58  51                        PUSH ECX
00427d59  e83295fdff                CALL FUN_00401290  ; FUN_00401290
00427d5e  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00427d63  83c424                    ADD ESP,0x24
00427d66  3d70010000                CMP EAX,0x170
00427d6b  7c6e                      JL LAB_00427ddb
00427d6d  3d16030000                CMP EAX,0x316
00427d72  7f67                      JG LAB_00427ddb
00427d74  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00427d79  3dc1010000                CMP EAX,0x1c1
00427d7e  7c5b                      JL LAB_00427ddb
00427d80  3d19020000                CMP EAX,0x219
00427d85  7d54                      JGE LAB_00427ddb
00427d87  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00427d8d  57                        PUSH EDI
00427d8e  53                        PUSH EBX
00427d8f  53                        PUSH EBX
00427d90  6a03                      PUSH 0x3
00427d92  68c1010000                PUSH 0x1c1
00427d97  6870010000                PUSH 0x170
00427d9c  e86f720100                CALL FUN_0043f010  ; FUN_0043f010
00427da1  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427da7  754c                      JNZ LAB_00427df5
00427da9  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00427db0  7543                      JNZ LAB_00427df5
00427db2  53                        PUSH EBX
00427db3  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427db8  e8739cfdff                CALL FUN_00401a30  ; FUN_00401a30
00427dbd  682c010000                PUSH 0x12c
00427dc2  ffd6                      CALL ESI
00427dc4  6a01                      PUSH 0x1
00427dc6  53                        PUSH EBX
00427dc7  53                        PUSH EBX
00427dc8  6818984400                PUSH s_http://lf2.net/forum_00449818  ; s_http://lf2.net/forum_00449818, str="http://lf2.net/forum"
00427dcd  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00427dd2  53                        PUSH EBX
00427dd3  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
00427dd9  eb1a                      JMP LAB_00427df5
LAB_00427ddb:
00427ddb  8b0d7c114500              MOV ECX,dword ptr [DAT_0045117c]  ; DAT_0045117c
00427de1  57                        PUSH EDI
00427de2  53                        PUSH EBX
00427de3  53                        PUSH EBX
00427de4  6a04                      PUSH 0x4
00427de6  68c1010000                PUSH 0x1c1
00427deb  6870010000                PUSH 0x170
00427df0  e81b720100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00427df5:
00427df5  8b0df0464500              MOV ECX,dword ptr [DAT_004546f0]  ; DAT_004546f0
00427dfb  33c0                      XOR EAX,EAX
00427dfd  81f904010000              CMP ECX,0x104
00427e03  0f8c35090000              JL LAB_0042873e
00427e09  81f923020000              CMP ECX,0x223
00427e0f  0f8f29090000              JG LAB_0042873e
00427e15  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00427e1b  81f912010000              CMP ECX,0x112
00427e21  7c0d                      JL LAB_00427e30
00427e23  81f92c010000              CMP ECX,0x12c
00427e29  7f05                      JG LAB_00427e30
00427e2b  b801000000                MOV EAX,0x1
LAB_00427e30:
00427e30  81f931010000              CMP ECX,0x131
00427e36  7c0d                      JL LAB_00427e45
00427e38  81f94a010000              CMP ECX,0x14a
00427e3e  7f05                      JG LAB_00427e45
00427e40  b802000000                MOV EAX,0x2
LAB_00427e45:
00427e45  81f950010000              CMP ECX,0x150
00427e4b  7c0c                      JL LAB_00427e59
00427e4d  81f969010000              CMP ECX,0x169
00427e53  0f8ebe000000              JLE LAB_00427f17
LAB_00427e59:
00427e59  83f801                    CMP EAX,0x1
00427e5c  754d                      JNZ LAB_00427eab
00427e5e  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427e64  57                        PUSH EDI
00427e65  53                        PUSH EBX
00427e66  50                        PUSH EAX
00427e67  6a05                      PUSH 0x5
00427e69  6812010000                PUSH 0x112
00427e6e  6803010000                PUSH 0x103
00427e73  e898710100                CALL FUN_0043f010  ; FUN_0043f010
00427e78  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427e7e  0f85ba080000              JNZ LAB_0042873e
00427e84  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00427e8b  0f85ad080000              JNZ LAB_0042873e
00427e91  53                        PUSH EBX
00427e92  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427e97  e8949bfdff                CALL FUN_00401a30  ; FUN_00401a30
00427e9c  c70564d0440002000000      MOV dword ptr [DAT_0044d064],0x2  ; DAT_0044d064
00427ea6  e993080000                JMP LAB_0042873e
LAB_00427eab:
00427eab  83f802                    CMP EAX,0x2
00427eae  755e                      JNZ LAB_00427f0e
00427eb0  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427eb6  57                        PUSH EDI
00427eb7  53                        PUSH EBX
00427eb8  6a01                      PUSH 0x1
00427eba  6a06                      PUSH 0x6
00427ebc  6830010000                PUSH 0x130
00427ec1  6803010000                PUSH 0x103
00427ec6  e845710100                CALL FUN_0043f010  ; FUN_0043f010
00427ecb  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427ed1  0f8567080000              JNZ LAB_0042873e
00427ed7  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00427ede  0f855a080000              JNZ LAB_0042873e
00427ee4  53                        PUSH EBX
00427ee5  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00427eea  e8419bfdff                CALL FUN_00401a30  ; FUN_00401a30
00427eef  8b542418                  MOV EDX,dword ptr [ESP + local_40c]
00427ef3  c70564d0440003000000      MOV dword ptr [DAT_0044d064],0x3  ; DAT_0044d064
00427efd  891ddc114500              MOV dword ptr [DAT_004511dc],EBX  ; DAT_004511dc
00427f03  889ad8070000              MOV byte ptr [EDX + 0x7d8],BL
00427f09  e930080000                JMP LAB_0042873e
LAB_00427f0e:
00427f0e  83f803                    CMP EAX,0x3
00427f11  0f8527080000              JNZ LAB_0042873e
LAB_00427f17:
00427f17  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427f1d  57                        PUSH EDI
00427f1e  53                        PUSH EBX
00427f1f  6a01                      PUSH 0x1
00427f21  6a0c                      PUSH 0xc
00427f23  6850010000                PUSH 0x150
00427f28  6849010000                PUSH 0x149
00427f2d  e8de700100                CALL FUN_0043f010  ; FUN_0043f010
00427f32  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00427f38  0f8500080000              JNZ LAB_0042873e
00427f3e  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00427f45  0f85f3070000              JNZ LAB_0042873e
00427f4b  53                        PUSH EBX
00427f4c  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00427f51  e8da9afdff                CALL FUN_00401a30  ; FUN_00401a30
00427f56  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00427f5c  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
00427f66  e8a5b9ffff                CALL FUN_00423910  ; FUN_00423910
00427f6b  e800aefdff                CALL FUN_00402d70  ; FUN_00402d70
00427f70  e9c9070000                JMP LAB_0042873e
LAB_00427f75:
00427f75  83f802                    CMP EAX,0x2
00427f78  0f85c1010000              JNZ LAB_0042813f
00427f7e  391dac114500              CMP dword ptr [DAT_004511ac],EBX  ; DAT_004511ac
00427f84  7505                      JNZ LAB_00427f8b
00427f86  e8b5b8ffff                CALL FUN_00423840  ; FUN_00423840
LAB_00427f8b:
00427f8b  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
00427f91  57                        PUSH EDI
00427f92  53                        PUSH EBX
00427f93  be01000000                MOV ESI,0x1
00427f98  56                        PUSH ESI
00427f99  6aff                      PUSH -0x1
00427f9b  53                        PUSH EBX
00427f9c  53                        PUSH EBX
00427f9d  e86e700100                CALL FUN_0043f010  ; FUN_0043f010
00427fa2  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427fa8  57                        PUSH EDI
00427fa9  53                        PUSH EBX
00427faa  56                        PUSH ESI
00427fab  56                        PUSH ESI
00427fac  6a69                      PUSH 0x69
00427fae  689b000000                PUSH 0x9b
00427fb3  e858700100                CALL FUN_0043f010  ; FUN_0043f010
00427fb8  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427fbe  57                        PUSH EDI
00427fbf  53                        PUSH EBX
00427fc0  56                        PUSH ESI
00427fc1  6a03                      PUSH 0x3
00427fc3  68de000000                PUSH 0xde
00427fc8  68fd000000                PUSH 0xfd
00427fcd  e83e700100                CALL FUN_0043f010  ; FUN_0043f010
00427fd2  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00427fd8  57                        PUSH EDI
00427fd9  53                        PUSH EBX
00427fda  56                        PUSH ESI
00427fdb  6a0e                      PUSH 0xe
00427fdd  684f010000                PUSH 0x14f
00427fe2  68fd000000                PUSH 0xfd
00427fe7  e824700100                CALL FUN_0043f010  ; FUN_0043f010
00427fec  6840f34400                PUSH DAT_0044f340  ; DAT_0044f340
00427ff1  8d84245c010000            LEA EAX,[ESP + 0x15c]
00427ff8  6830984400                PUSH s_Your_IP_Address:_%s_00449830  ; s_Your_IP_Address:_%s_00449830, str=" Your IP Address: %s"
00427ffd  50                        PUSH EAX
00427ffe  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00428004  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042800a  68fb000000                PUSH 0xfb
0042800f  6821010000                PUSH 0x121
00428014  68ffffff00                PUSH 0xffffff
00428019  68001e5000                PUSH Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]  ; Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]
0042801e  8d8c2474010000            LEA ECX,[ESP + 0x174]
00428025  51                        PUSH ECX
00428026  52                        PUSH EDX
00428027  e86492fdff                CALL FUN_00401290  ; FUN_00401290
0042802c  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00428032  83c424                    ADD ESP,0x24
00428035  57                        PUSH EDI
00428036  53                        PUSH EBX
00428037  56                        PUSH ESI
00428038  6a0a                      PUSH 0xa
0042803a  6822010000                PUSH 0x122
0042803f  68ec000000                PUSH 0xec
00428044  e8c76f0100                CALL FUN_0043f010  ; FUN_0043f010
00428049  f605f011450002            TEST byte ptr [DAT_004511f0],0x2  ; DAT_004511f0
00428050  8b2d50724400              MOV EBP,dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
00428056  750e                      JNZ LAB_00428066
00428058  830df011450002            OR dword ptr [DAT_004511f0],0x2  ; DAT_004511f0
0042805f  ffd5                      CALL EBP
00428061  a3d8114500                MOV [DAT_004511d8],EAX  ; DAT_004511d8
LAB_00428066:
00428066  ffd5                      CALL EBP
00428068  2b05d8114500              SUB EAX,dword ptr [DAT_004511d8]  ; DAT_004511d8
0042806e  3d96000000                CMP EAX,0x96
00428073  761d                      JBE LAB_00428092
00428075  a1d4114500                MOV EAX,[DAT_004511d4]  ; DAT_004511d4
0042807a  83c001                    ADD EAX,0x1
0042807d  99                        CDQ
0042807e  b90e000000                MOV ECX,0xe
00428083  f7f9                      IDIV ECX
00428085  8915d4114500              MOV dword ptr [DAT_004511d4],EDX  ; DAT_004511d4
0042808b  ffd5                      CALL EBP
0042808d  a3d8114500                MOV [DAT_004511d8],EAX  ; DAT_004511d8
LAB_00428092:
00428092  803daef1440001            CMP byte ptr [DAT_0044f1ae],0x1  ; DAT_0044f1ae
00428099  7506                      JNZ LAB_004280a1
0042809b  8b542418                  MOV EDX,dword ptr [ESP + local_40c]
0042809f  8932                      MOV dword ptr [EDX],ESI
LAB_004280a1:
004280a1  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
004280a6  3d42010000                CMP EAX,0x142
004280ab  7c55                      JL LAB_00428102
004280ad  3dd8010000                CMP EAX,0x1d8
004280b2  7f4e                      JG LAB_00428102
004280b4  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
004280b9  3d69010000                CMP EAX,0x169
004280be  7c42                      JL LAB_00428102
004280c0  3d82010000                CMP EAX,0x182
004280c5  7f3b                      JG LAB_00428102
004280c7  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004280cd  57                        PUSH EDI
004280ce  53                        PUSH EBX
004280cf  56                        PUSH ESI
004280d0  6a0c                      PUSH 0xc
004280d2  6869010000                PUSH 0x169
004280d7  6842010000                PUSH 0x142
004280dc  e82f6f0100                CALL FUN_0043f010  ; FUN_0043f010
004280e1  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004280e7  7519                      JNZ LAB_00428102
004280e9  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
004280ef  7511                      JNZ LAB_00428102
004280f1  53                        PUSH EBX
004280f2  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
004280f7  e83499fdff                CALL FUN_00401a30  ; FUN_00401a30
004280fc  893564d04400              MOV dword ptr [DAT_0044d064],ESI  ; DAT_0044d064
LAB_00428102:
00428102  33ed                      XOR EBP,EBP
00428104  391dd4114500              CMP dword ptr [DAT_004511d4],EBX  ; DAT_004511d4
0042810a  0f8e2e060000              JLE LAB_0042873e
00428110  be19010000                MOV ESI,0x119
LAB_00428115:
00428115  68d77f5700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[14099]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[14099]
0042811a  6a0c                      PUSH 0xc
0042811c  6a05                      PUSH 0x5
0042811e  6856010000                PUSH 0x156
00428123  56                        PUSH ESI
00428124  e837d0feff                CALL FUN_00415160  ; FUN_00415160
00428129  83c501                    ADD EBP,0x1
0042812c  83c414                    ADD ESP,0x14
0042812f  83c614                    ADD ESI,0x14
00428132  3b2dd4114500              CMP EBP,dword ptr [DAT_004511d4]  ; DAT_004511d4
00428138  7cdb                      JL LAB_00428115
0042813a  e9ff050000                JMP LAB_0042873e
LAB_0042813f:
0042813f  83f803                    CMP EAX,0x3
00428142  0f85c0060000              JNZ LAB_00428808
00428148  391dac114500              CMP dword ptr [DAT_004511ac],EBX  ; DAT_004511ac
0042814e  7505                      JNZ LAB_00428155
00428150  e8ebb6ffff                CALL FUN_00423840  ; FUN_00423840
LAB_00428155:
00428155  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
0042815b  57                        PUSH EDI
0042815c  53                        PUSH EBX
0042815d  6a01                      PUSH 0x1
0042815f  6aff                      PUSH -0x1
00428161  53                        PUSH EBX
00428162  53                        PUSH EBX
00428163  e8a86e0100                CALL FUN_0043f010  ; FUN_0043f010
00428168  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042816e  57                        PUSH EDI
0042816f  53                        PUSH EBX
00428170  6a01                      PUSH 0x1
00428172  6a01                      PUSH 0x1
00428174  6a69                      PUSH 0x69
00428176  689b000000                PUSH 0x9b
0042817b  e8906e0100                CALL FUN_0043f010  ; FUN_0043f010
00428180  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00428186  57                        PUSH EDI
00428187  53                        PUSH EBX
00428188  6a01                      PUSH 0x1
0042818a  6a03                      PUSH 0x3
0042818c  68de000000                PUSH 0xde
00428191  68fd000000                PUSH 0xfd
00428196  e8756e0100                CALL FUN_0043f010  ; FUN_0043f010
0042819b  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004281a1  57                        PUSH EDI
004281a2  53                        PUSH EBX
004281a3  6a01                      PUSH 0x1
004281a5  6a0e                      PUSH 0xe
004281a7  684f010000                PUSH 0x14f
004281ac  68fd000000                PUSH 0xfd
004281b1  e85a6e0100                CALL FUN_0043f010  ; FUN_0043f010
004281b6  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004281bc  6840f34400                PUSH DAT_0044f340  ; DAT_0044f340
004281c1  8d84245c010000            LEA EAX,[ESP + 0x15c]
004281c8  6830984400                PUSH s_Your_IP_Address:_%s_00449830  ; s_Your_IP_Address:_%s_00449830, str=" Your IP Address: %s"
004281cd  50                        PUSH EAX
004281ce  ffd6                      CALL ESI
004281d0  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004281d6  68fb000000                PUSH 0xfb
004281db  6821010000                PUSH 0x121
004281e0  68ffffff00                PUSH 0xffffff
004281e5  68001e5000                PUSH Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]  ; Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]
004281ea  8d8c2474010000            LEA ECX,[ESP + 0x174]
004281f1  51                        PUSH ECX
004281f2  52                        PUSH EDX
004281f3  e89890fdff                CALL FUN_00401290  ; FUN_00401290
004281f8  83c424                    ADD ESP,0x24
004281fb  391db0114500              CMP dword ptr [DAT_004511b0],EBX  ; DAT_004511b0
00428201  0f8559010000              JNZ LAB_00428360
00428207  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
0042820c  3def000000                CMP EAX,0xef
00428211  7c37                      JL LAB_0042824a
00428213  3d85010000                CMP EAX,0x185
00428218  7f30                      JG LAB_0042824a
0042821a  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
0042821f  3d65010000                CMP EAX,0x165
00428224  7c24                      JL LAB_0042824a
00428226  3d7e010000                CMP EAX,0x17e
0042822b  7f1d                      JG LAB_0042824a
0042822d  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00428233  7515                      JNZ LAB_0042824a
00428235  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
0042823c  750c                      JNZ LAB_0042824a
0042823e  c6058553450064            MOV byte ptr [DAT_00455385],0x64  ; DAT_00455385
00428245  e916010000                JMP LAB_00428360
LAB_0042824a:
0042824a  803d8553450064            CMP byte ptr [DAT_00455385],0x64  ; DAT_00455385
00428251  0f8409010000              JZ LAB_00428360
00428257  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042825d  57                        PUSH EDI
0042825e  53                        PUSH EBX
0042825f  6a01                      PUSH 0x1
00428261  6a04                      PUSH 0x4
00428263  680c010000                PUSH 0x10c
00428268  68db000000                PUSH 0xdb
0042826d  e89e6d0100                CALL FUN_0043f010  ; FUN_0043f010
00428272  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428277  3d9b010000                CMP EAX,0x19b
0042827c  7c63                      JL LAB_004282e1
0042827e  3d31020000                CMP EAX,0x231
00428283  7f5c                      JG LAB_004282e1
00428285  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
0042828b  81f965010000              CMP ECX,0x165
00428291  7c4e                      JL LAB_004282e1
00428293  81f97e010000              CMP ECX,0x17e
00428299  7f46                      JG LAB_004282e1
0042829b  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004282a1  57                        PUSH EDI
004282a2  53                        PUSH EBX
004282a3  6a01                      PUSH 0x1
004282a5  6a0c                      PUSH 0xc
004282a7  6865010000                PUSH 0x165
004282ac  689b010000                PUSH 0x19b
004282b1  e85a6d0100                CALL FUN_0043f010  ; FUN_0043f010
004282b6  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004282bc  751e                      JNZ LAB_004282dc
004282be  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004282c5  7515                      JNZ LAB_004282dc
004282c7  53                        PUSH EBX
004282c8  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
004282cd  e85e97fdff                CALL FUN_00401a30  ; FUN_00401a30
004282d2  c70564d0440001000000      MOV dword ptr [DAT_0044d064],0x1  ; DAT_0044d064
LAB_004282dc:
004282dc  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
LAB_004282e1:
004282e1  3def000000                CMP EAX,0xef
004282e6  7c35                      JL LAB_0042831d
004282e8  3d85010000                CMP EAX,0x185
004282ed  7f2e                      JG LAB_0042831d
004282ef  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
004282f4  3d65010000                CMP EAX,0x165
004282f9  7c22                      JL LAB_0042831d
004282fb  3d7e010000                CMP EAX,0x17e
00428300  7f1b                      JG LAB_0042831d
00428302  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00428308  57                        PUSH EDI
00428309  53                        PUSH EBX
0042830a  6a01                      PUSH 0x1
0042830c  6a0d                      PUSH 0xd
0042830e  6865010000                PUSH 0x165
00428313  68ef000000                PUSH 0xef
00428318  e8f36c0100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042831d:
0042831d  8b442418                  MOV EAX,dword ptr [ESP + local_40c]
00428321  05d8070000                ADD EAX,0x7d8
00428326  50                        PUSH EAX
00428327  8d8c24ec020000            LEA ECX,[ESP + 0x2ec]
0042832e  68fc774400                PUSH DAT_004477fc  ; DAT_004477fc, str="%s"
00428333  51                        PUSH ECX
00428334  ffd6                      CALL ESI
00428336  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042833b  6847010000                PUSH 0x147
00428340  6853010000                PUSH 0x153
00428345  68ffffff00                PUSH 0xffffff
0042834a  68001e5000                PUSH Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]  ; Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]
0042834f  8d942404030000            LEA EDX,[ESP + 0x304]
00428356  52                        PUSH EDX
00428357  50                        PUSH EAX
00428358  e8338ffdff                CALL FUN_00401290  ; FUN_00401290
0042835d  83c424                    ADD ESP,0x24
LAB_00428360:
00428360  33f6                      XOR ESI,ESI
LAB_00428362:
00428362  80be7853450064            CMP byte ptr [ESI + DAT_00455378],0x64  ; DAT_00455378, DAT_00455379
00428369  7565                      JNZ LAB_004283d0
0042836b  56                        PUSH ESI
0042836c  e8efabffff                CALL FUN_00422f60  ; FUN_00422f60
00428371  0fbec8                    MOVSX ECX,AL
00428374  a1dc114500                MOV EAX,[DAT_004511dc]  ; DAT_004511dc
00428379  83c404                    ADD ESP,0x4
0042837c  3bcb                      CMP ECX,EBX
0042837e  742d                      JZ LAB_004283ad
00428380  83fe08                    CMP ESI,0x8
00428383  742d                      JZ LAB_004283b2
00428385  83f832                    CMP EAX,0x32
00428388  7d23                      JGE LAB_004283ad
0042838a  83fe0d                    CMP ESI,0xd
0042838d  741e                      JZ LAB_004283ad
0042838f  8b542418                  MOV EDX,dword ptr [ESP + local_40c]
00428393  888c02d8070000            MOV byte ptr [EDX + EAX*0x1 + 0x7d8],CL
0042839a  889c02d9070000            MOV byte ptr [EDX + EAX*0x1 + 0x7d9],BL
004283a1  83c001                    ADD EAX,0x1
004283a4  c6867853450075            MOV byte ptr [ESI + DAT_00455378],0x75  ; DAT_00455378
004283ab  eb1e                      JMP LAB_004283cb
LAB_004283ad:
004283ad  83fe08                    CMP ESI,0x8
004283b0  751e                      JNZ LAB_004283d0
LAB_004283b2:
004283b2  3bc3                      CMP EAX,EBX
004283b4  7e1a                      JLE LAB_004283d0
004283b6  8b4c2418                  MOV ECX,dword ptr [ESP + local_40c]
004283ba  c6867853450075            MOV byte ptr [ESI + DAT_00455378],0x75  ; DAT_00455378
004283c1  889c01d7070000            MOV byte ptr [ECX + EAX*0x1 + 0x7d7],BL
004283c8  83e801                    SUB EAX,0x1
LAB_004283cb:
004283cb  a3dc114500                MOV [DAT_004511dc],EAX  ; DAT_004511dc
LAB_004283d0:
004283d0  83c601                    ADD ESI,0x1
004283d3  81fe2c010000              CMP ESI,0x12c
004283d9  7c87                      JL LAB_00428362
004283db  803d8553450064            CMP byte ptr [DAT_00455385],0x64  ; DAT_00455385
004283e2  753c                      JNZ LAB_00428420
004283e4  53                        PUSH EBX
004283e5  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004283ea  e84196fdff                CALL FUN_00401a30  ; FUN_00401a30
004283ef  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004283f5  57                        PUSH EDI
004283f6  53                        PUSH EBX
004283f7  6a01                      PUSH 0x1
004283f9  6a0b                      PUSH 0xb
004283fb  6822010000                PUSH 0x122
00428400  68ec000000                PUSH 0xec
00428405  c6058553450075            MOV byte ptr [DAT_00455385],0x75  ; DAT_00455385
0042840c  c705b011450001000000      MOV dword ptr [DAT_004511b0],0x1  ; DAT_004511b0
00428416  e8f56b0100                CALL FUN_0043f010  ; FUN_0043f010
0042841b  e91e030000                JMP LAB_0042873e
LAB_00428420:
00428420  833db011450001            CMP dword ptr [DAT_004511b0],0x1  ; DAT_004511b0
00428427  0f8511030000              JNZ LAB_0042873e
0042842d  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00428433  52                        PUSH EDX
00428434  891db0114500              MOV dword ptr [DAT_004511b0],EBX  ; DAT_004511b0
0042843a  e8756f0100                CALL closesocket  ; closesocket
0042843f  6a06                      PUSH 0x6
00428441  6a01                      PUSH 0x1
00428443  6a02                      PUSH 0x2
00428445  e8526f0100                CALL socket  ; socket
0042844a  83f8ff                    CMP EAX,-0x1
0042844d  a36cf44400                MOV [DAT_0044f46c],EAX  ; DAT_0044f46c
00428452  7517                      JNZ LAB_0042846b
00428454  53                        PUSH EBX
00428455  6808984400                PUSH s_Client_Error_00449808  ; s_Client_Error_00449808, str="Client Error"
0042845a  6814784400                PUSH s_socket()_00447814  ; s_socket()_00447814, str="socket()"
0042845f  53                        PUSH EBX
00428460  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00428466  e973030000                JMP LAB_004287de
LAB_0042846b:
0042846b  8b742418                  MOV ESI,dword ptr [ESP + local_40c]
0042846f  81c6d8070000              ADD ESI,0x7d8
00428475  56                        PUSH ESI
00428476  e8276f0100                CALL gethostbyname  ; gethostbyname
0042847b  3bc3                      CMP EAX,EBX
0042847d  a3d4f24400                MOV [DAT_0044f2d4],EAX  ; DAT_0044f2d4
00428482  7542                      JNZ LAB_004284c6
00428484  56                        PUSH ESI
00428485  e8606f0100                CALL inet_addr  ; inet_addr
0042848a  6a02                      PUSH 0x2
0042848c  89442418                  MOV dword ptr [ESP + local_410],EAX
00428490  6a04                      PUSH 0x4
00428492  8d44241c                  LEA EAX,[ESP + 0x1c]
00428496  50                        PUSH EAX
00428497  e8486f0100                CALL gethostbyaddr  ; gethostbyaddr
0042849c  3bc3                      CMP EAX,EBX
0042849e  a3d4f24400                MOV [DAT_0044f2d4],EAX  ; DAT_0044f2d4
004284a3  7521                      JNZ LAB_004284c6
004284a5  53                        PUSH EBX
004284a6  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
004284ab  68f0974400                PUSH s_Can't_get_the_Server_004497f0  ; s_Can't_get_the_Server_004497f0, str="Can't get the Server"
004284b0  53                        PUSH EBX
004284b1  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
004284b7  c70564d0440001000000      MOV dword ptr [DAT_0044d064],0x1  ; DAT_0044d064
004284c1  e978020000                JMP LAB_0042873e
LAB_004284c6:
004284c6  833d64d0440001            CMP dword ptr [DAT_0044d064],0x1  ; DAT_0044d064
004284cd  0f846b020000              JZ LAB_0042873e
004284d3  66c7058cf544000200        MOV word ptr [DAT_0044f58c],0x2  ; DAT_0044f58c
004284dc  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
004284df  8b11                      MOV EDX,dword ptr [ECX]
004284e1  8b02                      MOV EAX,dword ptr [EDX]
004284e3  6839300000                PUSH 0x3039
004284e8  a390f54400                MOV [DAT_0044f590],EAX  ; DAT_0044f590
004284ed  e89e6e0100                CALL htons  ; htons
004284f2  8b0d6cf44400              MOV ECX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
004284f8  6a10                      PUSH 0x10
004284fa  688cf54400                PUSH DAT_0044f58c  ; DAT_0044f58c
004284ff  51                        PUSH ECX
00428500  66a38ef54400              MOV [DAT_0044f58e],AX  ; DAT_0044f58e
00428506  e8d36e0100                CALL connect  ; connect
0042850b  83f8ff                    CMP EAX,-0x1
0042850e  53                        PUSH EBX
0042850f  752c                      JNZ LAB_0042853d
00428511  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00428516  68d8974400                PUSH s_Can't_connect_to_server_004497d8  ; s_Can't_connect_to_server_004497d8, str="Can't connect to server"
0042851b  53                        PUSH EBX
0042851c  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00428522  8b15b4f14400              MOV EDX,dword ptr [DAT_0044f1b4]  ; DAT_0044f1b4
00428528  52                        PUSH EDX
00428529  e8866e0100                CALL closesocket  ; closesocket
0042852e  c70564d0440001000000      MOV dword ptr [DAT_0044d064],0x1  ; DAT_0044d064
00428538  e9a1020000                JMP LAB_004287de
LAB_0042853d:
0042853d  8b0d6cf44400              MOV ECX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00428543  6a64                      PUSH 0x64
00428545  8d84248c020000            LEA EAX,[ESP + 0x28c]
0042854c  50                        PUSH EAX
0042854d  51                        PUSH ECX
0042854e  e8736e0100                CALL recv  ; recv
00428553  bf00794400                MOV EDI,s_u_can_connect_00447900  ; s_u_can_connect_00447900, str="u can connect"
00428558  8db42484020000            LEA ESI,[ESP + 0x284]
0042855f  b90e000000                MOV ECX,0xe
00428564  33d2                      XOR EDX,EDX
00428566  f3a6                      CMPSB.REPE ES:EDI,ESI  ; s_u_can_connect_00447900, str="u can connect", s_can_connect_00447900+1, str=" can connect"
00428568  0f85cc010000              JNZ LAB_0042873a
0042856e  8bcd                      MOV ECX,EBP
00428570  be88974400                MOV ESI,s_00001111000000000000000000000000_00449788  ; s_00001111000000000000000000000000_00449788, str="0000111100000000000000000000000000000000000000000000000000000000000000000000"
00428575  8dbc24a4000000            LEA EDI,[ESP + 0xa4]
0042857c  f3a5                      MOVSD.REP ES:EDI,ESI  ; s_00001111000000000000000000000000_00449788, str="0000111100000000000000000000000000000000000000000000000000000000000000000000", s_11110000000000000000000000000000_00449788+4
0042857e  6a2d                      PUSH 0x2d
00428580  8d8424c8000000            LEA EAX,[ESP + 0xc8]
00428587  6a5f                      PUSH 0x5f
00428589  50                        PUSH EAX
0042858a  c7055c0b450001000000      MOV dword ptr [DAT_00450b5c],0x1  ; DAT_00450b5c
00428594  c705600b450002000000      MOV dword ptr [DAT_00450b60],0x2  ; DAT_00450b60
0042859e  c705640b450003000000      MOV dword ptr [DAT_00450b64],0x3  ; DAT_00450b64
004285a8  c705680b450004000000      MOV dword ptr [DAT_00450b68],0x4  ; DAT_00450b68
004285b2  a4                        MOVSB ES:EDI,ESI  ; s_11110000000000000000000000000000_00449788+4
004285b3  e8e8ca0100                CALL memset  ; memset
004285b8  83c40c                    ADD ESP,0xc
004285bb  33ff                      XOR EDI,EDI
004285bd  8d4900                    LEA ECX,[ECX]
LAB_004285c0:
004285c0  8d87c0fc4400              LEA EAX,[EDI + DAT_0044fcc0]  ; DAT_0044fcc0
004285c6  8bd7                      MOV EDX,EDI
004285c8  2bd0                      SUB EDX,EAX
004285ca  8bc8                      MOV ECX,EAX
004285cc  8db2ecfc4400              LEA ESI,[EDX + DAT_0044fcec]  ; DAT_0044fcec
LAB_004285d2:
004285d2  8a11                      MOV DL,byte ptr [ECX]  ; DAT_0044fcc0, DAT_0044fcc1, DAT_0044fccb
004285d4  881431                    MOV byte ptr [ECX + ESI*0x1],DL  ; DAT_0044fcec, DAT_0044fced, DAT_0044fcf7
004285d7  83c101                    ADD ECX,0x1
004285da  3ad3                      CMP DL,BL
004285dc  75f4                      JNZ LAB_004285d2
004285de  8bcf                      MOV ECX,EDI
004285e0  2bc8                      SUB ECX,EAX
004285e2  8d940cc4000000            LEA EDX,[ESP + ECX*0x1 + 0xc4]
004285e9  8da42400000000            LEA ESP,[ESP]
LAB_004285f0:
004285f0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fcc0, DAT_0044fcc1, DAT_0044fccb
004285f2  880c10                    MOV byte ptr [EAX + EDX*0x1],CL  ; DAT_0044fcc0, DAT_0044fcc1, DAT_0044fccb
004285f5  83c001                    ADD EAX,0x1
004285f8  3acb                      CMP CL,BL
004285fa  75f4                      JNZ LAB_004285f0
004285fc  83c70b                    ADD EDI,0xb
004285ff  83ff2c                    CMP EDI,0x2c
00428602  7cbc                      JL LAB_004285c0
00428604  33c0                      XOR EAX,EAX
LAB_00428606:
00428606  389c04c4000000            CMP byte ptr [ESP + EAX*0x1 + local_35f],BL
0042860d  7508                      JNZ LAB_00428617
0042860f  c68404c40000005f          MOV byte ptr [ESP + EAX*0x1 + local_35f],0x5f
LAB_00428617:
00428617  83c001                    ADD EAX,0x1
0042861a  83f82c                    CMP EAX,0x2c
0042861d  7ce7                      JL LAB_00428606
0042861f  a16cf44400                MOV EAX,[DAT_0044f46c]  ; DAT_0044f46c
00428624  53                        PUSH EBX
00428625  6a4d                      PUSH 0x4d
00428627  8d9424ac000000            LEA EDX,[ESP + 0xac]
0042862e  52                        PUSH EDX
0042862f  50                        PUSH EAX
00428630  889c2400010000            MOV byte ptr [ESP + local_334],BL
00428637  c605aff1440001            MOV byte ptr [DAT_0044f1af],0x1  ; DAT_0044f1af
0042863e  e8896d0100                CALL send  ; send
00428643  8b3598704400              MOV ESI,dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00428649  68f4010000                PUSH 0x1f4
0042864e  ffd6                      CALL ESI
00428650  8b156cf44400              MOV EDX,dword ptr [DAT_0044f46c]  ; DAT_0044f46c
00428656  53                        PUSH EBX
00428657  6a4d                      PUSH 0x4d
00428659  8d8c2410010000            LEA ECX,[ESP + 0x110]
00428660  51                        PUSH ECX
00428661  52                        PUSH EDX
00428662  e85f6d0100                CALL recv  ; recv
00428667  68f4010000                PUSH 0x1f4
0042866c  ffd6                      CALL ESI
0042866e  a16cf44400                MOV EAX,[DAT_0044f46c]  ; DAT_0044f46c
00428673  53                        PUSH EBX
00428674  68b90b0000                PUSH 0xbb9
00428679  6890ff4400                PUSH DAT_0044ff90  ; DAT_0044ff90
0042867e  50                        PUSH EAX
0042867f  e8426d0100                CALL recv  ; recv
00428684  83c8ff                    OR EAX,0xffffffff
00428687  80bc240801000031          CMP byte ptr [ESP + local_31c],0x31
0042868f  7505                      JNZ LAB_00428696
00428691  a34c0b4500                MOV [DAT_00450b4c],EAX  ; DAT_00450b4c
LAB_00428696:
00428696  80bc240901000031          CMP byte ptr [ESP + local_31b],0x31
0042869e  7505                      JNZ LAB_004286a5
004286a0  a3500b4500                MOV [DAT_00450b50],EAX  ; DAT_00450b50
LAB_004286a5:
004286a5  80bc240a01000031          CMP byte ptr [ESP + local_31a],0x31
004286ad  7505                      JNZ LAB_004286b4
004286af  a3540b4500                MOV [DAT_00450b54],EAX  ; DAT_00450b54
LAB_004286b4:
004286b4  80bc240b01000031          CMP byte ptr [ESP + local_319],0x31
004286bc  7505                      JNZ LAB_004286c3
004286be  a3580b4500                MOV [DAT_00450b58],EAX  ; DAT_00450b58
LAB_004286c3:
004286c3  80bc240c01000031          CMP byte ptr [ESP + local_318],0x31
004286cb  7505                      JNZ LAB_004286d2
004286cd  a35c0b4500                MOV [DAT_00450b5c],EAX  ; DAT_00450b5c
LAB_004286d2:
004286d2  80bc240d01000031          CMP byte ptr [ESP + local_317],0x31
004286da  7505                      JNZ LAB_004286e1
004286dc  a3600b4500                MOV [DAT_00450b60],EAX  ; DAT_00450b60
LAB_004286e1:
004286e1  80bc240e01000031          CMP byte ptr [ESP + local_316],0x31
004286e9  7505                      JNZ LAB_004286f0
004286eb  a3640b4500                MOV [DAT_00450b64],EAX  ; DAT_00450b64
LAB_004286f0:
004286f0  80bc240f01000031          CMP byte ptr [ESP + local_315],0x31
004286f8  7505                      JNZ LAB_004286ff
004286fa  a3680b4500                MOV [DAT_00450b68],EAX  ; DAT_00450b68
LAB_004286ff:
004286ff  33c0                      XOR EAX,EAX
00428701  eb0d                      JMP LAB_00428710
LAB_00428710:
00428710  8a8c0428010000            MOV CL,byte ptr [ESP + EAX*0x1 + local_2fb]
00428717  80f95f                    CMP CL,0x5f
0042871a  8888c0fc4400              MOV byte ptr [EAX + DAT_0044fcc0],CL  ; DAT_0044fcc0, DAT_0044fcc1
00428720  7506                      JNZ LAB_00428728
00428722  8898c0fc4400              MOV byte ptr [EAX + DAT_0044fcc0],BL  ; DAT_0044fcc0, DAT_0044fcc1
LAB_00428728:
00428728  83c001                    ADD EAX,0x1
0042872b  83f82c                    CMP EAX,0x2c
0042872e  7ce0                      JL LAB_00428710
00428730  c70564d0440004000000      MOV dword ptr [DAT_0044d064],0x4  ; DAT_0044d064
LAB_0042873a:
0042873a  8b7c2420                  MOV EDI,dword ptr [ESP + local_404]
LAB_0042873e:
0042873e  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00428744  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428749  83c102                    ADD ECX,0x2
0042874c  3d07030000                CMP EAX,0x307
00428751  7e05                      JLE LAB_00428758
00428753  b807030000                MOV EAX,0x307
LAB_00428758:
00428758  81f917020000              CMP ECX,0x217
0042875e  7e05                      JLE LAB_00428765
00428760  b917020000                MOV ECX,0x217
LAB_00428765:
00428765  57                        PUSH EDI
00428766  53                        PUSH EBX
00428767  6a01                      PUSH 0x1
00428769  6aff                      PUSH -0x1
0042876b  51                        PUSH ECX
0042876c  8b0d70114500              MOV ECX,dword ptr [DAT_00451170]  ; DAT_00451170
00428772  50                        PUSH EAX
00428773  e898680100                CALL FUN_0043f010  ; FUN_0043f010
00428778  57                        PUSH EDI
00428779  e822a1fdff                CALL FUN_004028a0  ; FUN_004028a0
0042877e  a148834500                MOV EAX,[DAT_00458348]  ; DAT_00458348
00428783  50                        PUSH EAX
00428784  e8b7610100                CALL FUN_0043e940  ; FUN_0043e940
00428789  83c408                    ADD ESP,0x8
0042878c  833df04645003f            CMP dword ptr [DAT_004546f0],0x3f  ; DAT_004546f0
00428793  7d3d                      JGE LAB_004287d2
00428795  813ddc3c450002020000      CMP dword ptr [DAT_00453cdc],0x202  ; DAT_00453cdc
0042879f  7c31                      JL LAB_004287d2
004287a1  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004287a7  7529                      JNZ LAB_004287d2
004287a9  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004287b0  7520                      JNZ LAB_004287d2
004287b2  e8f991fdff                CALL FUN_004019b0  ; FUN_004019b0
004287b7  e87495fdff                CALL FUN_00401d30  ; FUN_00401d30
004287bc  e8df4a0100                CALL FUN_0043d2a0  ; FUN_0043d2a0
004287c1  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
004287c7  53                        PUSH EBX
004287c8  53                        PUSH EBX
004287c9  6a10                      PUSH 0x10
004287cb  51                        PUSH ECX
004287cc  ff15ec714400              CALL dword ptr [PTR_PostMessageA_004471ec]  ; PTR_PostMessageA_004471ec
LAB_004287d2:
004287d2  8b1580754500              MOV EDX,dword ptr [DAT_00457580]  ; DAT_00457580
004287d8  891560d04400              MOV dword ptr [DAT_0044d060],EDX  ; DAT_0044d060
LAB_004287de:
004287de  8b8c2418040000            MOV ECX,dword ptr [ESP + local_c]
004287e5  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
004287ec  59                        POP ECX
004287ed  5f                        POP EDI
004287ee  5e                        POP ESI
004287ef  5d                        POP EBP
004287f0  5b                        POP EBX
004287f1  8b8c2400040000            MOV ECX,dword ptr [ESP + local_10]
004287f8  33cc                      XOR ECX,ESP
004287fa  e8b3c80100                CALL __security_check_cookie  ; __security_check_cookie
004287ff  81c410040000              ADD ESP,0x410
00428805  c20400                    RET 0x4
LAB_00428808:
00428808  83f804                    CMP EAX,0x4
0042880b  0f85b3010000              JNZ LAB_004289c4
00428811  8405f0114500              TEST byte ptr [DAT_004511f0],AL  ; DAT_004511f0
00428817  8b2d50724400              MOV EBP,dword ptr [PTR_timeGetTime_00447250]  ; PTR_timeGetTime_00447250
0042881d  750d                      JNZ LAB_0042882c
0042881f  0905f0114500              OR dword ptr [DAT_004511f0],EAX  ; DAT_004511f0
00428825  ffd5                      CALL EBP
00428827  a3d0114500                MOV [DAT_004511d0],EAX  ; DAT_004511d0
LAB_0042882c:
0042882c  ffd5                      CALL EBP
0042882e  2b05d0114500              SUB EAX,dword ptr [DAT_004511d0]  ; DAT_004511d0
00428834  3d96000000                CMP EAX,0x96
00428839  761d                      JBE LAB_00428858
0042883b  a1cc114500                MOV EAX,[DAT_004511cc]  ; DAT_004511cc
00428840  83c001                    ADD EAX,0x1
00428843  99                        CDQ
00428844  b90e000000                MOV ECX,0xe
00428849  f7f9                      IDIV ECX
0042884b  8915cc114500              MOV dword ptr [DAT_004511cc],EDX  ; DAT_004511cc
00428851  ffd5                      CALL EBP
00428853  a3d0114500                MOV [DAT_004511d0],EAX  ; DAT_004511d0
LAB_00428858:
00428858  391dac114500              CMP dword ptr [DAT_004511ac],EBX  ; DAT_004511ac
0042885e  7505                      JNZ LAB_00428865
00428860  e8dbafffff                CALL FUN_00423840  ; FUN_00423840
LAB_00428865:
00428865  8b0dac114500              MOV ECX,dword ptr [DAT_004511ac]  ; DAT_004511ac
0042886b  57                        PUSH EDI
0042886c  53                        PUSH EBX
0042886d  be01000000                MOV ESI,0x1
00428872  56                        PUSH ESI
00428873  6aff                      PUSH -0x1
00428875  53                        PUSH EBX
00428876  53                        PUSH EBX
00428877  e894670100                CALL FUN_0043f010  ; FUN_0043f010
0042887c  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00428882  57                        PUSH EDI
00428883  53                        PUSH EBX
00428884  56                        PUSH ESI
00428885  56                        PUSH ESI
00428886  6a69                      PUSH 0x69
00428888  689b000000                PUSH 0x9b
0042888d  e87e670100                CALL FUN_0043f010  ; FUN_0043f010
00428892  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00428898  57                        PUSH EDI
00428899  53                        PUSH EBX
0042889a  56                        PUSH ESI
0042889b  6a03                      PUSH 0x3
0042889d  68de000000                PUSH 0xde
004288a2  68fd000000                PUSH 0xfd
004288a7  e864670100                CALL FUN_0043f010  ; FUN_0043f010
004288ac  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004288b2  57                        PUSH EDI
004288b3  53                        PUSH EBX
004288b4  56                        PUSH ESI
004288b5  6a0e                      PUSH 0xe
004288b7  684f010000                PUSH 0x14f
004288bc  68fd000000                PUSH 0xfd
004288c1  e84a670100                CALL FUN_0043f010  ; FUN_0043f010
004288c6  6840f34400                PUSH DAT_0044f340  ; DAT_0044f340
004288cb  8d9424ec020000            LEA EDX,[ESP + 0x2ec]
004288d2  6830984400                PUSH s_Your_IP_Address:_%s_00449830  ; s_Your_IP_Address:_%s_00449830, str=" Your IP Address: %s"
004288d7  52                        PUSH EDX
004288d8  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004288de  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004288e4  68fb000000                PUSH 0xfb
004288e9  6821010000                PUSH 0x121
004288ee  68ffffff00                PUSH 0xffffff
004288f3  68001e5000                PUSH Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]  ; Rsrc_Bitmap_MENU_BACK12_404.ImageData[101832]
004288f8  8d842404030000            LEA EAX,[ESP + 0x304]
004288ff  50                        PUSH EAX
00428900  51                        PUSH ECX
00428901  e88a89fdff                CALL FUN_00401290  ; FUN_00401290
00428906  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042890c  83c424                    ADD ESP,0x24
0042890f  57                        PUSH EDI
00428910  53                        PUSH EBX
00428911  56                        PUSH ESI
00428912  6a0b                      PUSH 0xb
00428914  6822010000                PUSH 0x122
00428919  68ec000000                PUSH 0xec
0042891e  e8ed660100                CALL FUN_0043f010  ; FUN_0043f010
00428923  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428928  3d42010000                CMP EAX,0x142
0042892d  7c4a                      JL LAB_00428979
0042892f  3dd8010000                CMP EAX,0x1d8
00428934  7f43                      JG LAB_00428979
00428936  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
0042893b  3d69010000                CMP EAX,0x169
00428940  7c37                      JL LAB_00428979
00428942  3d82010000                CMP EAX,0x182
00428947  7f30                      JG LAB_00428979
00428949  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042894f  57                        PUSH EDI
00428950  53                        PUSH EBX
00428951  56                        PUSH ESI
00428952  6a0c                      PUSH 0xc
00428954  6869010000                PUSH 0x169
00428959  6842010000                PUSH 0x142
0042895e  e8ad660100                CALL FUN_0043f010  ; FUN_0043f010
00428963  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00428969  750e                      JNZ LAB_00428979
0042896b  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
00428971  7506                      JNZ LAB_00428979
00428973  893564d04400              MOV dword ptr [DAT_0044d064],ESI  ; DAT_0044d064
LAB_00428979:
00428979  33ed                      XOR EBP,EBP
0042897b  391dcc114500              CMP dword ptr [DAT_004511cc],EBX  ; DAT_004511cc
00428981  7e32                      JLE LAB_004289b5
00428983  be19010000                MOV ESI,0x119
00428988  eb06                      JMP LAB_00428990
LAB_00428990:
00428990  68d77f5700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[14099]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[14099]
00428995  6a0c                      PUSH 0xc
00428997  6a05                      PUSH 0x5
00428999  6856010000                PUSH 0x156
0042899e  56                        PUSH ESI
0042899f  e8bcc7feff                CALL FUN_00415160  ; FUN_00415160
004289a4  83c501                    ADD EBP,0x1
004289a7  83c414                    ADD ESP,0x14
004289aa  83c614                    ADD ESI,0x14
004289ad  3b2dcc114500              CMP EBP,dword ptr [DAT_004511cc]  ; DAT_004511cc
004289b3  7cdb                      JL LAB_00428990
LAB_004289b5:
004289b5  8b542418                  MOV EDX,dword ptr [ESP + local_40c]
004289b9  c70201000000              MOV dword ptr [EDX],0x1
004289bf  e97afdffff                JMP LAB_0042873e
LAB_004289c4:
004289c4  83f806                    CMP EAX,0x6
004289c7  0f8526070000              JNZ LAB_004290f3
004289cd  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004289d3  57                        PUSH EDI
004289d4  53                        PUSH EBX
004289d5  6a01                      PUSH 0x1
004289d7  6a01                      PUSH 0x1
004289d9  6a23                      PUSH 0x23
004289db  689b000000                PUSH 0x9b
004289e0  e82b660100                CALL FUN_0043f010  ; FUN_0043f010
004289e5  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
004289eb  57                        PUSH EDI
004289ec  53                        PUSH EBX
004289ed  6a01                      PUSH 0x1
004289ef  53                        PUSH EBX
004289f0  6a79                      PUSH 0x79
004289f2  6a2e                      PUSH 0x2e
004289f4  e817660100                CALL FUN_0043f010  ; FUN_0043f010
004289f9  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
004289fe  83f82e                    CMP EAX,0x2e
00428a01  0f8c6c000000              JL LAB_00428a73
00428a07  3d1c020000                CMP EAX,0x21c
00428a0c  7f65                      JG LAB_00428a73
00428a0e  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00428a13  3ddb010000                CMP EAX,0x1db
00428a18  7c59                      JL LAB_00428a73
00428a1a  3df2010000                CMP EAX,0x1f2
00428a1f  7f52                      JG LAB_00428a73
00428a21  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
00428a27  57                        PUSH EDI
00428a28  53                        PUSH EBX
00428a29  6a01                      PUSH 0x1
00428a2b  6a02                      PUSH 0x2
00428a2d  68db010000                PUSH 0x1db
00428a32  6a2e                      PUSH 0x2e
00428a34  e8d7650100                CALL FUN_0043f010  ; FUN_0043f010
00428a39  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00428a3f  754a                      JNZ LAB_00428a8b
00428a41  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00428a48  7541                      JNZ LAB_00428a8b
00428a4a  53                        PUSH EBX
00428a4b  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00428a50  e8db8ffdff                CALL FUN_00401a30  ; FUN_00401a30
00428a55  682c010000                PUSH 0x12c
00428a5a  ffd6                      CALL ESI
00428a5c  6a01                      PUSH 0x1
00428a5e  53                        PUSH EBX
00428a5f  53                        PUSH EBX
00428a60  6858974400                PUSH s_http://www.littlefighter.com/con_00449758  ; s_http://www.littlefighter.com/con_00449758, str="http://www.littlefighter.com/control_index.html"
00428a65  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00428a6a  53                        PUSH EBX
00428a6b  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
00428a71  eb18                      JMP LAB_00428a8b
LAB_00428a73:
00428a73  8b0d68114500              MOV ECX,dword ptr [DAT_00451168]  ; DAT_00451168
00428a79  57                        PUSH EDI
00428a7a  53                        PUSH EBX
00428a7b  6a01                      PUSH 0x1
00428a7d  6a01                      PUSH 0x1
00428a7f  68db010000                PUSH 0x1db
00428a84  6a2e                      PUSH 0x2e
00428a86  e885650100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00428a8b:
00428a8b  8b3de0114500              MOV EDI,dword ptr [DAT_004511e0]  ; DAT_004511e0
00428a91  3bfb                      CMP EDI,EBX
00428a93  0f8e76000000              JLE LAB_00428b0f
00428a99  b867666666                MOV EAX,0x66666667
00428a9e  f7ef                      IMUL EDI
00428aa0  c1fa03                    SAR EDX,0x3
00428aa3  8bc2                      MOV EAX,EDX
00428aa5  c1e81f                    SHR EAX,0x1f
00428aa8  03c2                      ADD EAX,EDX
00428aaa  8d0480                    LEA EAX,[EAX + EAX*0x4]
00428aad  c1e004                    SHL EAX,0x4
00428ab0  8b8870fb4400              MOV ECX,dword ptr [EAX + DAT_0044fb70]  ; DAT_0044fb70
00428ab6  33c0                      XOR EAX,EAX
00428ab8  3bcb                      CMP ECX,EBX
00428aba  7522                      JNZ LAB_00428ade
00428abc  8d642400                  LEA ESP,[ESP]
LAB_00428ac0:
00428ac0  80b87853450064            CMP byte ptr [EAX + DAT_00455378],0x64  ; DAT_00455378, DAT_00455379
00428ac7  740c                      JZ LAB_00428ad5
00428ac9  83c001                    ADD EAX,0x1
00428acc  3dfa000000                CMP EAX,0xfa
00428ad1  7ced                      JL LAB_00428ac0
00428ad3  eb3a                      JMP LAB_00428b0f
LAB_00428ad5:
00428ad5  8904bd70fb4400            MOV dword ptr [EDI*0x4 + DAT_0044fb70],EAX  ; DAT_0044fb70
00428adc  eb2b                      JMP LAB_00428b09
LAB_00428ade:
00428ade  8d0c49                    LEA ECX,[ECX + ECX*0x2]
00428ae1  c1e104                    SHL ECX,0x4
00428ae4  8d89c43f4500              LEA ECX,[ECX + DAT_00453fc4]  ; DAT_00453fc4
00428aea  8d9b00000000              LEA EBX,[EBX]
LAB_00428af0:
00428af0  803901                    CMP byte ptr [ECX],offset DAT_00453fc4  ; DAT_00453fc4, DAT_00453fc5
00428af3  740d                      JZ LAB_00428b02
00428af5  83c001                    ADD EAX,0x1
00428af8  83c101                    ADD ECX,0x1
00428afb  83f804                    CMP EAX,0x4
00428afe  7cf0                      JL LAB_00428af0
00428b00  eb0d                      JMP LAB_00428b0f
LAB_00428b02:
00428b02  8904bd7cfb4400            MOV dword ptr [EDI*0x4 + DAT_0044fb7c],EAX  ; DAT_0044fb7c
LAB_00428b09:
00428b09  891de0114500              MOV dword ptr [DAT_004511e0],EBX  ; DAT_004511e0
LAB_00428b0f:
00428b0f  391dc8114500              CMP dword ptr [DAT_004511c8],EBX  ; DAT_004511c8
00428b15  0f8ea4000000              JLE LAB_00428bbf
00428b1b  33ed                      XOR EBP,EBP
00428b1d  8d4900                    LEA ECX,[ECX]
LAB_00428b20:
00428b20  80bd7853450064            CMP byte ptr [EBP + DAT_00455378],0x64  ; DAT_00455378, DAT_00455379
00428b27  0f8583000000              JNZ LAB_00428bb0
00428b2d  55                        PUSH EBP
00428b2e  e82da4ffff                CALL FUN_00422f60  ; FUN_00422f60
00428b33  8b3dc8114500              MOV EDI,dword ptr [DAT_004511c8]  ; DAT_004511c8
00428b39  83c404                    ADD ESP,0x4
00428b3c  6bff0b                    IMUL EDI,EDI,0xb
00428b3f  0fbec8                    MOVSX ECX,AL
00428b42  8d97b5fc4400              LEA EDX,[EDI + DAT_0044fcb4+1]  ; DAT_0044fcb4+1
00428b48  8bc2                      MOV EAX,EDX
00428b4a  894c241c                  MOV dword ptr [ESP + local_408],ECX
00428b4e  8d7001                    LEA ESI,[EAX + 0x1]
LAB_00428b51:
00428b51  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fcb4+1, DAT_0044fcb4+2
00428b53  83c001                    ADD EAX,0x1
00428b56  3acb                      CMP CL,BL
00428b58  75f7                      JNZ LAB_00428b51
00428b5a  2bc6                      SUB EAX,ESI
00428b5c  395c241c                  CMP dword ptr [ESP + local_408],EBX
00428b60  8bf0                      MOV ESI,EAX
00428b62  7435                      JZ LAB_00428b99
00428b64  83fd08                    CMP EBP,0x8
00428b67  7435                      JZ LAB_00428b9e
00428b69  8bca                      MOV ECX,EDX
00428b6b  8d5101                    LEA EDX,[ECX + 0x1]
00428b6e  8bff                      MOV EDI,EDI
LAB_00428b70:
00428b70  8a01                      MOV AL,byte ptr [ECX]  ; DAT_0044fcb4+1, DAT_0044fcb4+2
00428b72  83c101                    ADD ECX,0x1
00428b75  3ac3                      CMP AL,BL
00428b77  75f7                      JNZ LAB_00428b70
00428b79  2bca                      SUB ECX,EDX
00428b7b  83f90a                    CMP ECX,0xa
00428b7e  7319                      JNC LAB_00428b99
00428b80  83fd0d                    CMP EBP,0xd
00428b83  7414                      JZ LAB_00428b99
00428b85  8a54241c                  MOV DL,byte ptr [ESP + local_408]
00428b89  88943eb5fc4400            MOV byte ptr [ESI + EDI*0x1 + DAT_0044fcb4+1],DL  ; DAT_0044fcb4+1
00428b90  889c3eb6fc4400            MOV byte ptr [ESI + EDI*0x1 + DAT_0044fcb4+2],BL  ; DAT_0044fcb4+2
00428b97  eb10                      JMP LAB_00428ba9
LAB_00428b99:
00428b99  83fd08                    CMP EBP,0x8
00428b9c  7512                      JNZ LAB_00428bb0
LAB_00428b9e:
00428b9e  3bf3                      CMP ESI,EBX
00428ba0  7e0e                      JLE LAB_00428bb0
00428ba2  889c3eb4fc4400            MOV byte ptr [ESI + EDI*0x1 + DAT_0044fcb4],BL  ; DAT_0044fcb4
LAB_00428ba9:
00428ba9  c6857853450075            MOV byte ptr [EBP + DAT_00455378],0x75  ; DAT_00455378
LAB_00428bb0:
00428bb0  83c501                    ADD EBP,0x1
00428bb3  81fd2c010000              CMP EBP,0x12c
00428bb9  0f8c61ffffff              JL LAB_00428b20
LAB_00428bbf:
00428bbf  8d8424a4000000            LEA EAX,[ESP + 0xa4]
00428bc6  2dc0fc4400                SUB EAX,DAT_0044fcc0  ; DAT_0044fcc0
00428bcb  895c242c                  MOV dword ptr [ESP + local_3f8],EBX
00428bcf  c7442418c2000000          MOV dword ptr [ESP + local_40c],0xc2
00428bd7  c744242470fb4400          MOV dword ptr [ESP + local_400],DAT_0044fb70  ; DAT_0044fb70
00428bdf  c744242801000000          MOV dword ptr [ESP + local_3fc],0x1
00428be7  c7442430c0fc4400          MOV dword ptr [ESP + local_3f4],DAT_0044fcc0  ; DAT_0044fcc0
00428bef  8944241c                  MOV dword ptr [ESP + local_408],EAX
LAB_00428bf3:
00428bf3  8b6c2418                  MOV EBP,dword ptr [ESP + local_40c]
00428bf7  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428bfc  3bc5                      CMP EAX,EBP
00428bfe  7c42                      JL LAB_00428c42
00428c00  8d4d69                    LEA ECX,[EBP + 0x69]
00428c03  3bc1                      CMP EAX,ECX
00428c05  7f3b                      JG LAB_00428c42
00428c07  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00428c0d  7533                      JNZ LAB_00428c42
00428c0f  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00428c16  752a                      JNZ LAB_00428c42
00428c18  8b15dc3c4500              MOV EDX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00428c1e  81c24affffff              ADD EDX,0xffffff4a
00428c24  83fa5a                    CMP EDX,0x5a
00428c27  7719                      JA LAB_00428c42
00428c29  8b4c2424                  MOV ECX,dword ptr [ESP + local_400]
00428c2d  8b01                      MOV EAX,dword ptr [ECX]  ; DAT_0044fbc0
00428c2f  83c001                    ADD EAX,0x1
00428c32  99                        CDQ
00428c33  be03000000                MOV ESI,0x3
00428c38  f7fe                      IDIV ESI
00428c3a  891de0114500              MOV dword ptr [DAT_004511e0],EBX  ; DAT_004511e0
00428c40  8911                      MOV dword ptr [ECX],EDX  ; DAT_0044fbc0
LAB_00428c42:
00428c42  a1c8114500                MOV EAX,[DAT_004511c8]  ; DAT_004511c8
00428c47  83c0ff                    ADD EAX,-0x1
00428c4a  3b44242c                  CMP EAX,dword ptr [ESP + local_3f8]
00428c4e  7424                      JZ LAB_00428c74
00428c50  8b4c2430                  MOV ECX,dword ptr [ESP + local_3f4]
00428c54  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00428c5a  689f000000                PUSH 0x9f
00428c5f  8d7515                    LEA ESI,[EBP + 0x15]
00428c62  56                        PUSH ESI
00428c63  68ffffff00                PUSH 0xffffff
00428c68  6800092c00                PUSH 0x2c0900
00428c6d  51                        PUSH ECX  ; DAT_0044fcc0, DAT_0044fccb
00428c6e  52                        PUSH EDX
00428c6f  e987000000                JMP LAB_00428cfb
LAB_00428c74:
00428c74  8b442430                  MOV EAX,dword ptr [ESP + local_3f4]
00428c78  8bc8                      MOV ECX,EAX
00428c7a  8d7101                    LEA ESI,[ECX + 0x1]  ; DAT_0044fccc
00428c7d  8d4900                    LEA ECX,[ECX]  ; DAT_0044fccb
LAB_00428c80:
00428c80  8a11                      MOV DL,byte ptr [ECX]  ; DAT_0044fccb, DAT_0044fccc
00428c82  83c101                    ADD ECX,0x1
00428c85  3ad3                      CMP DL,BL
00428c87  75f7                      JNZ LAB_00428c80
00428c89  2bce                      SUB ECX,ESI
00428c8b  83f90a                    CMP ECX,0xa
00428c8e  7216                      JC LAB_00428ca6
00428c90  689f000000                PUSH 0x9f
00428c95  8d7515                    LEA ESI,[EBP + 0x15]
00428c98  56                        PUSH ESI
00428c99  681946ff00                PUSH 0xff4619
00428c9e  6800092c00                PUSH 0x2c0900
00428ca3  50                        PUSH EAX  ; DAT_0044fccb
00428ca4  eb4f                      JMP LAB_00428cf5
LAB_00428ca6:
00428ca6  8b54241c                  MOV EDX,dword ptr [ESP + local_408]
00428caa  8d9b00000000              LEA EBX,[EBX]
LAB_00428cb0:
00428cb0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fccb, DAT_0044fccc
00428cb2  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
00428cb5  83c001                    ADD EAX,0x1
00428cb8  3acb                      CMP CL,BL
00428cba  75f4                      JNZ LAB_00428cb0
00428cbc  8dbc24a4000000            LEA EDI,[ESP + 0xa4]
00428cc3  83c7ff                    ADD EDI,-0x1
LAB_00428cc6:
00428cc6  8a4701                    MOV AL,byte ptr [EDI + local_380]
00428cc9  83c701                    ADD EDI,0x1
00428ccc  3ac3                      CMP AL,BL
00428cce  75f6                      JNZ LAB_00428cc6
00428cd0  668b0d54974400            MOV CX,word ptr [DAT_00449754]  ; DAT_00449754
00428cd7  689f000000                PUSH 0x9f
00428cdc  8d7515                    LEA ESI,[EBP + 0x15]
00428cdf  56                        PUSH ESI
00428ce0  681946ff00                PUSH 0xff4619
00428ce5  6800092c00                PUSH 0x2c0900
00428cea  8d9424b4000000            LEA EDX,[ESP + 0xb4]
00428cf1  66890f                    MOV word ptr [EDI],CX
00428cf4  52                        PUSH EDX
LAB_00428cf5:
00428cf5  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00428cfa  50                        PUSH EAX
LAB_00428cfb:
00428cfb  e89085fdff                CALL FUN_00401290  ; FUN_00401290
00428d00  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428d05  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00428d0b  83c418                    ADD ESP,0x18
00428d0e  3bc5                      CMP EAX,EBP
00428d10  7c36                      JL LAB_00428d48
00428d12  83c654                    ADD ESI,0x54
00428d15  3bc6                      CMP EAX,ESI
00428d17  7f2f                      JG LAB_00428d48
00428d19  8d9164ffffff              LEA EDX,[ECX + 0xffffff64]
00428d1f  83fa11                    CMP EDX,0x11
00428d22  7724                      JA LAB_00428d48
00428d24  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00428d2a  751c                      JNZ LAB_00428d48
00428d2c  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00428d33  7513                      JNZ LAB_00428d48
00428d35  8b54242c                  MOV EDX,dword ptr [ESP + local_3f8]
00428d39  83c201                    ADD EDX,0x1
00428d3c  891de0114500              MOV dword ptr [DAT_004511e0],EBX  ; DAT_004511e0
00428d42  8915c8114500              MOV dword ptr [DAT_004511c8],EDX  ; DAT_004511c8
LAB_00428d48:
00428d48  8b6c2418                  MOV EBP,dword ptr [ESP + local_40c]
00428d4c  33ff                      XOR EDI,EDI
00428d4e  81c53effffff              ADD EBP,0xffffff3e
00428d54  be1b010000                MOV ESI,0x11b
00428d59  eb10                      JMP LAB_00428d6b
LAB_00428d60:
00428d60  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428d65  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
LAB_00428d6b:
00428d6b  3b442418                  CMP EAX,dword ptr [ESP + local_40c]
00428d6f  7c49                      JL LAB_00428dba
00428d71  8d952b010000              LEA EDX,[EBP + 0x12b]
00428d77  3bc2                      CMP EAX,EDX
00428d79  7f3f                      JG LAB_00428dba
00428d7b  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00428d81  7537                      JNZ LAB_00428dba
00428d83  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00428d8a  752e                      JNZ LAB_00428dba
00428d8c  8d460f                    LEA EAX,[ESI + 0xf]
00428d8f  8d50ee                    LEA EDX,[EAX + -0x12]
00428d92  3bca                      CMP ECX,EDX
00428d94  7c24                      JL LAB_00428dba
00428d96  3bc8                      CMP ECX,EAX
00428d98  7f20                      JG LAB_00428dba
00428d9a  8b442424                  MOV EAX,dword ptr [ESP + local_400]
00428d9e  3918                      CMP dword ptr [EAX],EBX  ; DAT_0044fb70
00428da0  7405                      JZ LAB_00428da7
00428da2  83ff03                    CMP EDI,0x3
00428da5  7e0d                      JLE LAB_00428db4
LAB_00428da7:
00428da7  8b4c2428                  MOV ECX,dword ptr [ESP + local_3fc]
00428dab  8d140f                    LEA EDX,[EDI + ECX*0x1]
00428dae  8915e0114500              MOV dword ptr [DAT_004511e0],EDX  ; DAT_004511e0
LAB_00428db4:
00428db4  891dc8114500              MOV dword ptr [DAT_004511c8],EBX  ; DAT_004511c8
LAB_00428dba:
00428dba  8b442424                  MOV EAX,dword ptr [ESP + local_400]
00428dbe  3918                      CMP dword ptr [EAX],EBX  ; DAT_0044fb70
00428dc0  0f857a000000              JNZ LAB_00428e40
00428dc6  8b442428                  MOV EAX,dword ptr [ESP + local_3fc]
00428dca  8d4c2414                  LEA ECX,[ESP + 0x14]
00428dce  51                        PUSH ECX
00428dcf  8d542438                  LEA EDX,[ESP + 0x38]
00428dd3  52                        PUSH EDX
00428dd4  8d0c07                    LEA ECX,[EDI + EAX*0x1]
00428dd7  8b148d70fb4400            MOV EDX,dword ptr [ECX*0x4 + 0x44fb70]  ; DAT_0044fb74, DAT_0044fb78
00428dde  52                        PUSH EDX
00428ddf  e81c9dffff                CALL FUN_00422b00  ; FUN_00422b00
00428de4  8b442434                  MOV EAX,dword ptr [ESP + local_3fc]
00428de8  8bd5                      MOV EDX,EBP
00428dea  2b542420                  SUB EDX,dword ptr [ESP + local_410]
00428dee  83c40c                    ADD ESP,0xc
00428df1  8d0c07                    LEA ECX,[EDI + EAX*0x1]
00428df4  81c2eb000000              ADD EDX,0xeb
00428dfa  390de0114500              CMP dword ptr [DAT_004511e0],ECX  ; DAT_004511e0
00428e00  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00428e06  56                        PUSH ESI
00428e07  8d442438                  LEA EAX,[ESP + 0x38]
00428e0b  52                        PUSH EDX
00428e0c  7519                      JNZ LAB_00428e27
00428e0e  681946ff00                PUSH 0xff4619
00428e13  6800092c00                PUSH 0x2c0900
00428e18  50                        PUSH EAX
00428e19  51                        PUSH ECX
00428e1a  e87184fdff                CALL FUN_00401290  ; FUN_00401290
00428e1f  83c418                    ADD ESP,0x18
00428e22  e9de000000                JMP LAB_00428f05
LAB_00428e27:
00428e27  68ffffff00                PUSH 0xffffff
00428e2c  6800092c00                PUSH 0x2c0900
00428e31  50                        PUSH EAX
00428e32  51                        PUSH ECX
00428e33  e85884fdff                CALL FUN_00401290  ; FUN_00401290
00428e38  83c418                    ADD ESP,0x18
00428e3b  e9c5000000                JMP LAB_00428f05
LAB_00428e40:
00428e40  83ff04                    CMP EDI,0x4
00428e43  7d2a                      JGE LAB_00428e6f
00428e45  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00428e4a  56                        PUSH ESI
00428e4b  8d95f2000000              LEA EDX,[EBP + 0xf2]
00428e51  52                        PUSH EDX
00428e52  68ffffff00                PUSH 0xffffff
00428e57  6800092c00                PUSH 0x2c0900
00428e5c  6850974400                PUSH DAT_00449750  ; DAT_00449750
00428e61  50                        PUSH EAX
00428e62  e82984fdff                CALL FUN_00401290  ; FUN_00401290
00428e67  83c418                    ADD ESP,0x18
00428e6a  e996000000                JMP LAB_00428f05
LAB_00428e6f:
00428e6f  8b4c2428                  MOV ECX,dword ptr [ESP + local_3fc]
00428e73  8d140f                    LEA EDX,[EDI + ECX*0x1]
00428e76  3915e0114500              CMP dword ptr [DAT_004511e0],EDX  ; DAT_004511e0
00428e7c  753f                      JNZ LAB_00428ebd
00428e7e  8bc1                      MOV EAX,ECX
00428e80  8d0c07                    LEA ECX,[EDI + EAX*0x1]
00428e83  8b148d7cfb4400            MOV EDX,dword ptr [ECX*0x4 + 0x44fb7c]  ; DAT_0044fb84
00428e8a  83c201                    ADD EDX,0x1
00428e8d  52                        PUSH EDX
00428e8e  8d442438                  LEA EAX,[ESP + 0x38]
00428e92  6844974400                PUSH s_Button:_%d_00449744  ; s_Button:_%d_00449744, str="Button: %d"
00428e97  50                        PUSH EAX
00428e98  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00428e9e  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00428ea3  56                        PUSH ESI
00428ea4  8d8de4000000              LEA ECX,[EBP + 0xe4]
00428eaa  51                        PUSH ECX
00428eab  681946ff00                PUSH 0xff4619
00428eb0  6800092c00                PUSH 0x2c0900
00428eb5  8d542450                  LEA EDX,[ESP + 0x50]
00428eb9  52                        PUSH EDX
00428eba  50                        PUSH EAX
00428ebb  eb40                      JMP LAB_00428efd
LAB_00428ebd:
00428ebd  8b4c2428                  MOV ECX,dword ptr [ESP + local_3fc]
00428ec1  8d140f                    LEA EDX,[EDI + ECX*0x1]
00428ec4  8b04957cfb4400            MOV EAX,dword ptr [EDX*0x4 + 0x44fb7c]  ; DAT_0044fb84
00428ecb  83c001                    ADD EAX,0x1
00428ece  50                        PUSH EAX
00428ecf  8d4c2438                  LEA ECX,[ESP + 0x38]
00428ed3  6844974400                PUSH s_Button:_%d_00449744  ; s_Button:_%d_00449744, str="Button: %d"
00428ed8  51                        PUSH ECX
00428ed9  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00428edf  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00428ee5  56                        PUSH ESI
00428ee6  8d95e4000000              LEA EDX,[EBP + 0xe4]
00428eec  52                        PUSH EDX
00428eed  68ffffff00                PUSH 0xffffff
00428ef2  6800092c00                PUSH 0x2c0900
00428ef7  8d442450                  LEA EAX,[ESP + 0x50]
00428efb  50                        PUSH EAX
00428efc  51                        PUSH ECX
LAB_00428efd:
00428efd  e88e83fdff                CALL FUN_00401290  ; FUN_00401290
00428f02  83c424                    ADD ESP,0x24
LAB_00428f05:
00428f05  83c616                    ADD ESI,0x16
00428f08  83c701                    ADD EDI,0x1
00428f0b  81feb5010000              CMP ESI,0x1b5
00428f11  0f8c49feffff              JL LAB_00428d60
00428f17  8b542424                  MOV EDX,dword ptr [ESP + local_400]
00428f1b  391a                      CMP dword ptr [EDX],EBX  ; DAT_0044fb70
00428f1d  8b742420                  MOV ESI,dword ptr [ESP + local_404]
00428f21  751a                      JNZ LAB_00428f3d
00428f23  8b442418                  MOV EAX,dword ptr [ESP + local_40c]
00428f27  8b0d80114500              MOV ECX,dword ptr [DAT_00451180]  ; DAT_00451180
00428f2d  56                        PUSH ESI
00428f2e  53                        PUSH EBX
00428f2f  53                        PUSH EBX
00428f30  6aff                      PUSH -0x1
00428f32  68b6000000                PUSH 0xb6
00428f37  50                        PUSH EAX
00428f38  e8d3600100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00428f3d:
00428f3d  8b4c2424                  MOV ECX,dword ptr [ESP + local_400]
00428f41  833901                    CMP dword ptr [ECX],0x1  ; DAT_0044fb70
00428f44  751a                      JNZ LAB_00428f60
00428f46  8b542418                  MOV EDX,dword ptr [ESP + local_40c]
00428f4a  8b0d74114500              MOV ECX,dword ptr [DAT_00451174]  ; DAT_00451174
00428f50  56                        PUSH ESI
00428f51  53                        PUSH EBX
00428f52  53                        PUSH EBX
00428f53  6aff                      PUSH -0x1
00428f55  68b6000000                PUSH 0xb6
00428f5a  52                        PUSH EDX
00428f5b  e8b0600100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00428f60:
00428f60  8b442424                  MOV EAX,dword ptr [ESP + local_400]
00428f64  833802                    CMP dword ptr [EAX],0x2  ; DAT_0044fb70
00428f67  751a                      JNZ LAB_00428f83
00428f69  8b4c2418                  MOV ECX,dword ptr [ESP + local_40c]
00428f6d  56                        PUSH ESI
00428f6e  53                        PUSH EBX
00428f6f  53                        PUSH EBX
00428f70  6aff                      PUSH -0x1
00428f72  68b6000000                PUSH 0xb6
00428f77  51                        PUSH ECX
00428f78  8b0d64114500              MOV ECX,dword ptr [DAT_00451164]  ; DAT_00451164
00428f7e  e88d600100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00428f83:
00428f83  8b542424                  MOV EDX,dword ptr [ESP + local_400]
00428f87  833a03                    CMP dword ptr [EDX],0x3  ; DAT_0044fb70
00428f8a  751a                      JNZ LAB_00428fa6
00428f8c  8b442418                  MOV EAX,dword ptr [ESP + local_40c]
00428f90  8b0d84114500              MOV ECX,dword ptr [DAT_00451184]  ; DAT_00451184
00428f96  56                        PUSH ESI
00428f97  53                        PUSH EBX
00428f98  53                        PUSH EBX
00428f99  6aff                      PUSH -0x1
00428f9b  68b6000000                PUSH 0xb6
00428fa0  50                        PUSH EAX
00428fa1  e86a600100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00428fa6:
00428fa6  8b4c2424                  MOV ECX,dword ptr [ESP + local_400]
00428faa  833904                    CMP dword ptr [ECX],0x4  ; DAT_0044fb70
00428fad  751a                      JNZ LAB_00428fc9
00428faf  8b542418                  MOV EDX,dword ptr [ESP + local_40c]
00428fb3  8b0d94114500              MOV ECX,dword ptr [DAT_00451194]  ; DAT_00451194
00428fb9  56                        PUSH ESI
00428fba  53                        PUSH EBX
00428fbb  53                        PUSH EBX
00428fbc  6aff                      PUSH -0x1
00428fbe  68b6000000                PUSH 0xb6
00428fc3  52                        PUSH EDX
00428fc4  e847600100                CALL FUN_0043f010  ; FUN_0043f010
LAB_00428fc9:
00428fc9  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00428fce  3db9010000                CMP EAX,0x1b9
00428fd3  0f8ce3000000              JL LAB_004290bc
00428fd9  3dd1010000                CMP EAX,0x1d1
00428fde  7f62                      JG LAB_00429042
00428fe0  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00428fe5  05bafdffff                ADD EAX,0xfffffdba
00428fea  3d9b000000                CMP EAX,0x9b
00428fef  7751                      JA LAB_00429042
00428ff1  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00428ff7  56                        PUSH ESI
00428ff8  53                        PUSH EBX
00428ff9  6a01                      PUSH 0x1
00428ffb  6a0c                      PUSH 0xc
00428ffd  68b9010000                PUSH 0x1b9
00429002  6844020000                PUSH 0x244
00429007  e804600100                CALL FUN_0043f010  ; FUN_0043f010
0042900c  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00429012  752e                      JNZ LAB_00429042
00429014  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
0042901b  7525                      JNZ LAB_00429042
0042901d  53                        PUSH EBX
0042901e  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00429023  e8088afdff                CALL FUN_00401a30  ; FUN_00401a30
00429028  e853a4ffff                CALL FUN_00423480  ; FUN_00423480
0042902d  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00429033  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
0042903d  e8cea8ffff                CALL FUN_00423910  ; FUN_00423910
LAB_00429042:
00429042  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00429048  81c147feffff              ADD ECX,0xfffffe47
0042904e  83f918                    CMP ECX,0x18
00429051  0f8765000000              JA LAB_004290bc
00429057  8b15f0464500              MOV EDX,dword ptr [DAT_004546f0]  ; DAT_004546f0
0042905d  81c26bfeffff              ADD EDX,0xfffffe6b
00429063  81fa9b000000              CMP EDX,0x9b
00429069  7751                      JA LAB_004290bc
0042906b  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00429071  56                        PUSH ESI
00429072  53                        PUSH EBX
00429073  6a01                      PUSH 0x1
00429075  6a0d                      PUSH 0xd
00429077  68b9010000                PUSH 0x1b9
0042907c  6898010000                PUSH 0x198
00429081  e88a5f0100                CALL FUN_0043f010  ; FUN_0043f010
00429086  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
0042908c  752e                      JNZ LAB_004290bc
0042908e  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00429095  7525                      JNZ LAB_004290bc
00429097  53                        PUSH EBX
00429098  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042909d  e88e89fdff                CALL FUN_00401a30  ; FUN_00401a30
004290a2  e889a1ffff                CALL FUN_00423230  ; FUN_00423230
004290a7  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
004290ad  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
004290b7  e854a8ffff                CALL FUN_00423910  ; FUN_00423910
LAB_004290bc:
004290bc  8b442430                  MOV EAX,dword ptr [ESP + local_3f4]
004290c0  8344242c01                ADD dword ptr [ESP + local_3f8],0x1
004290c5  836c241c0b                SUB dword ptr [ESP + local_408],0xb
004290ca  8344242814                ADD dword ptr [ESP + local_3fc],0x14
004290cf  8344242450                ADD dword ptr [ESP + local_400],offset DAT_0044fbc0  ; DAT_0044fbc0
004290d4  814424188b000000          ADD dword ptr [ESP + local_40c],0x8b
004290dc  83c00b                    ADD EAX,0xb
004290df  3decfc4400                CMP EAX,DAT_0044fcec  ; DAT_0044fcec
004290e4  89442430                  MOV dword ptr [ESP + local_3f4],EAX  ; DAT_0044fccb
004290e8  0f8c05fbffff              JL LAB_00428bf3
004290ee  e947f6ffff                JMP LAB_0042873a
LAB_004290f3:
004290f3  83f807                    CMP EAX,0x7
004290f6  0f85ed040000              JNZ LAB_004295e9
004290fc  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00429102  57                        PUSH EDI
00429103  53                        PUSH EBX
00429104  6a01                      PUSH 0x1
00429106  6a01                      PUSH 0x1
00429108  6a37                      PUSH 0x37
0042910a  689b000000                PUSH 0x9b
0042910f  e8fc5e0100                CALL FUN_0043f010  ; FUN_0043f010
00429114  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042911a  57                        PUSH EDI
0042911b  53                        PUSH EBX
0042911c  6a01                      PUSH 0x1
0042911e  53                        PUSH EBX
0042911f  6893000000                PUSH 0x93
00429124  6a2c                      PUSH 0x2c
00429126  e8e55e0100                CALL FUN_0043f010  ; FUN_0043f010
0042912b  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00429131  0f85a0000000              JNZ LAB_004291d7
00429137  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
0042913e  0f8593000000              JNZ LAB_004291d7
00429144  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00429149  3dd2000000                CMP EAX,0xd2
0042914e  0f8c76000000              JL LAB_004291ca
00429154  3ddb020000                CMP EAX,0x2db
00429159  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
0042915f  0f8d65000000              JGE LAB_004291ca
00429165  81f9cf000000              CMP ECX,0xcf
0042916b  7c15                      JL LAB_00429182
0042916d  81f9e2000000              CMP ECX,0xe2
00429173  7d0d                      JGE LAB_00429182
00429175  bd18fd4400                MOV EBP,DAT_0044fd18  ; DAT_0044fd18
0042917a  892dc4114500              MOV dword ptr [DAT_004511c4],EBP  ; DAT_004511c4
00429180  eb63                      JMP LAB_004291e5
LAB_00429182:
00429182  3ddb020000                CMP EAX,0x2db
00429187  7d41                      JGE LAB_004291ca
00429189  81f9e8000000              CMP ECX,0xe8
0042918f  7c15                      JL LAB_004291a6
00429191  81f92f010000              CMP ECX,0x12f
00429197  7d0d                      JGE LAB_004291a6
00429199  bd00f94400                MOV EBP,DAT_0044f900  ; DAT_0044f900
0042919e  892dc4114500              MOV dword ptr [DAT_004511c4],EBP  ; DAT_004511c4
004291a4  eb3f                      JMP LAB_004291e5
LAB_004291a6:
004291a6  3ddb020000                CMP EAX,0x2db
004291ab  7d1d                      JGE LAB_004291ca
004291ad  81f935010000              CMP ECX,0x135
004291b3  7c15                      JL LAB_004291ca
004291b5  81f948010000              CMP ECX,0x148
004291bb  7d0d                      JGE LAB_004291ca
004291bd  bd90f84400                MOV EBP,DAT_0044f890  ; DAT_0044f890
004291c2  892dc4114500              MOV dword ptr [DAT_004511c4],EBP  ; DAT_004511c4
004291c8  eb1b                      JMP LAB_004291e5
LAB_004291ca:
004291ca  33ed                      XOR EBP,EBP
004291cc  892dc4114500              MOV dword ptr [DAT_004511c4],EBP  ; DAT_004511c4
004291d2  e9f8000000                JMP LAB_004292cf
LAB_004291d7:
004291d7  8b2dc4114500              MOV EBP,dword ptr [DAT_004511c4]  ; DAT_004511c4
004291dd  3beb                      CMP EBP,EBX
004291df  0f84ea000000              JZ LAB_004292cf
LAB_004291e5:
004291e5  33f6                      XOR ESI,ESI
004291e7  eb07                      JMP LAB_004291f0
LAB_004291f0:
004291f0  80be7853450064            CMP byte ptr [ESI + DAT_00455378],0x64  ; DAT_00455378, DAT_00455379
004291f7  0f85c3000000              JNZ LAB_004292c0
004291fd  56                        PUSH ESI
004291fe  e85d9dffff                CALL FUN_00422f60  ; FUN_00422f60
00429203  0fbec0                    MOVSX EAX,AL
00429206  83c404                    ADD ESP,0x4
00429209  83fe0d                    CMP ESI,0xd
0042920c  8944241c                  MOV dword ptr [ESP + local_408],EAX
00429210  750a                      JNZ LAB_0042921c
00429212  c744241c0a000000          MOV dword ptr [ESP + local_408],0xa
0042921a  eb09                      JMP LAB_00429225
LAB_0042921c:
0042921c  3bc3                      CMP EAX,EBX
0042921e  745f                      JZ LAB_0042927f
00429220  83fe08                    CMP ESI,0x8
00429223  745f                      JZ LAB_00429284
LAB_00429225:
00429225  8b2dc4114500              MOV EBP,dword ptr [DAT_004511c4]  ; DAT_004511c4
0042922b  8bc5                      MOV EAX,EBP
0042922d  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00429230:
00429230  8a08                      MOV CL,byte ptr [EAX]
00429232  83c001                    ADD EAX,0x1
00429235  3acb                      CMP CL,BL
00429237  75f7                      JNZ LAB_00429230
00429239  2bc2                      SUB EAX,EDX
0042923b  750b                      JNZ LAB_00429248
0042923d  837c241c0a                CMP dword ptr [ESP + local_408],0xa
00429242  0f8478000000              JZ LAB_004292c0
LAB_00429248:
00429248  8bc5                      MOV EAX,EBP
0042924a  8d5001                    LEA EDX,[EAX + 0x1]
0042924d  8d4900                    LEA ECX,[ECX]
LAB_00429250:
00429250  8a08                      MOV CL,byte ptr [EAX]
00429252  83c001                    ADD EAX,0x1
00429255  3acb                      CMP CL,BL
00429257  75f7                      JNZ LAB_00429250
00429259  2bc2                      SUB EAX,EDX
0042925b  885c2801                  MOV byte ptr [EAX + EBP*0x1 + 0x1],BL
0042925f  8bc5                      MOV EAX,EBP
00429261  8d5001                    LEA EDX,[EAX + 0x1]
LAB_00429264:
00429264  8a08                      MOV CL,byte ptr [EAX]
00429266  83c001                    ADD EAX,0x1
00429269  3acb                      CMP CL,BL
0042926b  75f7                      JNZ LAB_00429264
0042926d  8a4c241c                  MOV CL,byte ptr [ESP + local_408]
00429271  2bc2                      SUB EAX,EDX
00429273  880c28                    MOV byte ptr [EAX + EBP*0x1],CL
00429276  c6867853450075            MOV byte ptr [ESI + DAT_00455378],0x75  ; DAT_00455378
0042927d  eb41                      JMP LAB_004292c0
LAB_0042927f:
0042927f  83fe08                    CMP ESI,0x8
00429282  7536                      JNZ LAB_004292ba
LAB_00429284:
00429284  8b2dc4114500              MOV EBP,dword ptr [DAT_004511c4]  ; DAT_004511c4
0042928a  8bc5                      MOV EAX,EBP
0042928c  8d5001                    LEA EDX,[EAX + 0x1]
0042928f  90                        NOP
LAB_00429290:
00429290  8a08                      MOV CL,byte ptr [EAX]
00429292  83c001                    ADD EAX,0x1
00429295  3acb                      CMP CL,BL
00429297  75f7                      JNZ LAB_00429290
00429299  2bc2                      SUB EAX,EDX
0042929b  7423                      JZ LAB_004292c0
0042929d  8bc5                      MOV EAX,EBP
0042929f  8d5001                    LEA EDX,[EAX + 0x1]
LAB_004292a2:
004292a2  8a08                      MOV CL,byte ptr [EAX]
004292a4  83c001                    ADD EAX,0x1
004292a7  3acb                      CMP CL,BL
004292a9  75f7                      JNZ LAB_004292a2
004292ab  2bc2                      SUB EAX,EDX
004292ad  885c28ff                  MOV byte ptr [EAX + EBP*0x1 + -0x1],BL
004292b1  c6867853450075            MOV byte ptr [ESI + DAT_00455378],0x75  ; DAT_00455378
004292b8  eb06                      JMP LAB_004292c0
LAB_004292ba:
004292ba  8b2dc4114500              MOV EBP,dword ptr [DAT_004511c4]  ; DAT_004511c4
LAB_004292c0:
004292c0  83c601                    ADD ESI,0x1
004292c3  81fefa000000              CMP ESI,0xfa
004292c9  0f8c21ffffff              JL LAB_004291f0
LAB_004292cf:
004292cf  33c0                      XOR EAX,EAX
004292d1  81fd18fd4400              CMP EBP,DAT_0044fd18  ; DAT_0044fd18
004292d7  0f94c0                    SETZ AL
004292da  be01000000                MOV ESI,0x1
004292df  50                        PUSH EAX
004292e0  50                        PUSH EAX
004292e1  56                        PUSH ESI
004292e2  6a40                      PUSH 0x40
004292e4  68d1000000                PUSH 0xd1
004292e9  68d5000000                PUSH 0xd5
004292ee  6818fd4400                PUSH DAT_0044fd18  ; DAT_0044fd18
004292f3  e878a7ffff                CALL FUN_00423a70  ; FUN_00423a70
004292f8  33c0                      XOR EAX,EAX
004292fa  813dc411450000f94400      CMP dword ptr [DAT_004511c4],DAT_0044f900  ; DAT_004511c4, DAT_0044f900
00429304  0f94c0                    SETZ AL
00429307  50                        PUSH EAX
00429308  50                        PUSH EAX
00429309  6a04                      PUSH 0x4
0042930b  6a40                      PUSH 0x40
0042930d  68ea000000                PUSH 0xea
00429312  68d5000000                PUSH 0xd5
00429317  6800f94400                PUSH DAT_0044f900  ; DAT_0044f900
0042931c  e84fa7ffff                CALL FUN_00423a70  ; FUN_00423a70
00429321  33c0                      XOR EAX,EAX
00429323  813dc411450090f84400      CMP dword ptr [DAT_004511c4],DAT_0044f890  ; DAT_004511c4, DAT_0044f890
0042932d  0f94c0                    SETZ AL
00429330  50                        PUSH EAX
00429331  50                        PUSH EAX
00429332  56                        PUSH ESI
00429333  6a40                      PUSH 0x40
00429335  6837010000                PUSH 0x137
0042933a  68d5000000                PUSH 0xd5
0042933f  6890f84400                PUSH DAT_0044f890  ; DAT_0044f890
00429344  e827a7ffff                CALL FUN_00423a70  ; FUN_00423a70
00429349  83c454                    ADD ESP,0x54
0042934c  391de40b4500              CMP dword ptr [DAT_00450be4],EBX  ; DAT_00450be4
00429352  741a                      JZ LAB_0042936e
00429354  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042935a  57                        PUSH EDI
0042935b  53                        PUSH EBX
0042935c  56                        PUSH ESI
0042935d  6a06                      PUSH 0x6
0042935f  6885010000                PUSH 0x185
00429364  681f010000                PUSH 0x11f
00429369  e8a25c0100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042936e:
0042936e  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00429373  3d1f010000                CMP EAX,0x11f
00429378  7c5a                      JL LAB_004293d4
0042937a  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00429380  81f986010000              CMP ECX,0x186
00429386  7c4c                      JL LAB_004293d4
00429388  3d32010000                CMP EAX,0x132
0042938d  7f45                      JG LAB_004293d4
0042938f  81f999010000              CMP ECX,0x199
00429395  7f3d                      JG LAB_004293d4
00429397  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
0042939d  57                        PUSH EDI
0042939e  53                        PUSH EBX
0042939f  56                        PUSH ESI
004293a0  6a05                      PUSH 0x5
004293a2  6885010000                PUSH 0x185
004293a7  681f010000                PUSH 0x11f
004293ac  e85f5c0100                CALL FUN_0043f010  ; FUN_0043f010
004293b1  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004293b7  7516                      JNZ LAB_004293cf
004293b9  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
004293bf  750e                      JNZ LAB_004293cf
004293c1  8bd6                      MOV EDX,ESI
004293c3  2b15e40b4500              SUB EDX,dword ptr [DAT_00450be4]  ; DAT_00450be4
004293c9  8915e40b4500              MOV dword ptr [DAT_00450be4],EDX  ; DAT_00450be4
LAB_004293cf:
004293cf  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
LAB_004293d4:
004293d4  3d85010000                CMP EAX,0x185
004293d9  0f8c7a000000              JL LAB_00429459
004293df  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
004293e5  81f984010000              CMP ECX,0x184
004293eb  0f8c68000000              JL LAB_00429459
004293f1  3ddc020000                CMP EAX,0x2dc
004293f6  7f61                      JG LAB_00429459
004293f8  81f99a010000              CMP ECX,0x19a
004293fe  7f59                      JG LAB_00429459
00429400  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00429406  57                        PUSH EDI
00429407  53                        PUSH EBX
00429408  56                        PUSH ESI
00429409  6a07                      PUSH 0x7
0042940b  6884010000                PUSH 0x184
00429410  6885010000                PUSH 0x185
00429415  e8f65b0100                CALL FUN_0043f010  ; FUN_0043f010
0042941a  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00429420  7532                      JNZ LAB_00429454
00429422  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
00429428  752a                      JNZ LAB_00429454
0042942a  53                        PUSH EBX
0042942b  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
00429430  e8fb85fdff                CALL FUN_00401a30  ; FUN_00401a30
00429435  682c010000                PUSH 0x12c
0042943a  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
00429440  56                        PUSH ESI
00429441  53                        PUSH EBX
00429442  53                        PUSH EBX
00429443  6838974400                PUSH s_recording_00449738  ; s_recording_00449738, str="recording"
00429448  6830974400                PUSH s_explore_00449730  ; s_explore_00449730, str="explore"
0042944d  53                        PUSH EBX
0042944e  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_00429454:
00429454  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
LAB_00429459:
00429459  83f82c                    CMP EAX,0x2c
0042945c  0f8c70000000              JL LAB_004294d2
00429462  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00429468  81f9cd010000              CMP ECX,0x1cd
0042946e  7c62                      JL LAB_004294d2
00429470  3de3010000                CMP EAX,0x1e3
00429475  7f5b                      JG LAB_004294d2
00429477  81f9e4010000              CMP ECX,0x1e4
0042947d  7f53                      JG LAB_004294d2
0042947f  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00429485  57                        PUSH EDI
00429486  53                        PUSH EBX
00429487  56                        PUSH ESI
00429488  6a02                      PUSH 0x2
0042948a  68cd010000                PUSH 0x1cd
0042948f  6a2c                      PUSH 0x2c
00429491  e87a5b0100                CALL FUN_0043f010  ; FUN_0043f010
00429496  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
0042949c  754a                      JNZ LAB_004294e8
0042949e  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
004294a4  7542                      JNZ LAB_004294e8
004294a6  53                        PUSH EBX
004294a7  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004294ac  e87f85fdff                CALL FUN_00401a30  ; FUN_00401a30
004294b1  682c010000                PUSH 0x12c
004294b6  ff1598704400              CALL dword ptr [PTR_Sleep_00447098]  ; PTR_Sleep_00447098
004294bc  56                        PUSH ESI
004294bd  53                        PUSH EBX
004294be  53                        PUSH EBX
004294bf  680c974400                PUSH s_http://www.littlefighter.com/rec_0044970c  ; s_http://www.littlefighter.com/rec_0044970c, str="http://www.littlefighter.com/record"
004294c4  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
004294c9  53                        PUSH EBX
004294ca  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
004294d0  eb16                      JMP LAB_004294e8
LAB_004294d2:
004294d2  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
004294d8  57                        PUSH EDI
004294d9  53                        PUSH EBX
004294da  56                        PUSH ESI
004294db  56                        PUSH ESI
004294dc  68cd010000                PUSH 0x1cd
004294e1  6a2c                      PUSH 0x2c
004294e3  e8285b0100                CALL FUN_0043f010  ; FUN_0043f010
LAB_004294e8:
004294e8  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
004294ed  3da0010000                CMP EAX,0x1a0
004294f2  0f8c46f2ffff              JL LAB_0042873e
004294f8  3db8010000                CMP EAX,0x1b8
004294fd  7f62                      JG LAB_00429561
004294ff  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00429504  3d93010000                CMP EAX,0x193
00429509  7c56                      JL LAB_00429561
0042950b  3d2e020000                CMP EAX,0x22e
00429510  7f4f                      JG LAB_00429561
00429512  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
00429518  57                        PUSH EDI
00429519  53                        PUSH EBX
0042951a  56                        PUSH ESI
0042951b  6a0c                      PUSH 0xc
0042951d  68a0010000                PUSH 0x1a0
00429522  6893010000                PUSH 0x193
00429527  e8e45a0100                CALL FUN_0043f010  ; FUN_0043f010
0042952c  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
00429532  752d                      JNZ LAB_00429561
00429534  393580754500              CMP dword ptr [DAT_00457580],ESI  ; DAT_00457580
0042953a  7525                      JNZ LAB_00429561
0042953c  e83f9fffff                CALL FUN_00423480  ; FUN_00423480
00429541  53                        PUSH EBX
00429542  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
00429547  e8e484fdff                CALL FUN_00401a30  ; FUN_00401a30
0042954c  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00429552  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
0042955c  e8afa3ffff                CALL FUN_00423910  ; FUN_00423910
LAB_00429561:
00429561  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00429566  3da0010000                CMP EAX,0x1a0
0042956b  0f8ccdf1ffff              JL LAB_0042873e
00429571  3db8010000                CMP EAX,0x1b8
00429576  0f8fc2f1ffff              JG LAB_0042873e
0042957c  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00429581  3de7000000                CMP EAX,0xe7
00429586  0f8cb2f1ffff              JL LAB_0042873e
0042958c  3d82010000                CMP EAX,0x182
00429591  0f8fa7f1ffff              JG LAB_0042873e
00429597  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
0042959d  57                        PUSH EDI
0042959e  53                        PUSH EBX
0042959f  56                        PUSH ESI
004295a0  6a0d                      PUSH 0xd
004295a2  68a0010000                PUSH 0x1a0
004295a7  68e7000000                PUSH 0xe7
004295ac  e85f5a0100                CALL FUN_0043f010  ; FUN_0043f010
004295b1  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004295b7  0f8581f1ffff              JNZ LAB_0042873e
004295bd  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
004295c4  0f8574f1ffff              JNZ LAB_0042873e
004295ca  e8619cffff                CALL FUN_00423230  ; FUN_00423230
004295cf  53                        PUSH EBX
004295d0  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
004295d5  e85684fdff                CALL FUN_00401a30  ; FUN_00401a30
004295da  c70564d0440008000000      MOV dword ptr [DAT_0044d064],0x8  ; DAT_0044d064
004295e4  e955f1ffff                JMP LAB_0042873e
LAB_004295e9:
004295e9  83f808                    CMP EAX,0x8
004295ec  0f854cf1ffff              JNZ LAB_0042873e
004295f2  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004295f8  57                        PUSH EDI
004295f9  53                        PUSH EBX
004295fa  6a01                      PUSH 0x1
004295fc  6a01                      PUSH 0x1
004295fe  6a4b                      PUSH 0x4b
00429600  689b000000                PUSH 0x9b
00429605  e8065a0100                CALL FUN_0043f010  ; FUN_0043f010
0042960a  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00429610  57                        PUSH EDI
00429611  53                        PUSH EBX
00429612  6a01                      PUSH 0x1
00429614  6a03                      PUSH 0x3
00429616  68a7000000                PUSH 0xa7
0042961b  6a2c                      PUSH 0x2c
0042961d  e8ee590100                CALL FUN_0043f010  ; FUN_0043f010
00429622  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00429627  83f860                    CMP EAX,0x60
0042962a  0f8c6d000000              JL LAB_0042969d
00429630  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00429636  81f95c010000              CMP ECX,0x15c
0042963c  7c5f                      JL LAB_0042969d
0042963e  3d7f020000                CMP EAX,0x27f
00429643  7f58                      JG LAB_0042969d
00429645  81f974010000              CMP ECX,0x174
0042964b  7f50                      JG LAB_0042969d
0042964d  8b0da4114500              MOV ECX,dword ptr [DAT_004511a4]  ; DAT_004511a4
00429653  57                        PUSH EDI
00429654  53                        PUSH EBX
00429655  6a01                      PUSH 0x1
00429657  6a04                      PUSH 0x4
00429659  685c010000                PUSH 0x15c
0042965e  6a60                      PUSH 0x60
00429660  e8ab590100                CALL FUN_0043f010  ; FUN_0043f010
00429665  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
0042966b  7530                      JNZ LAB_0042969d
0042966d  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00429674  7527                      JNZ LAB_0042969d
00429676  53                        PUSH EBX
00429677  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042967c  e8af83fdff                CALL FUN_00401a30  ; FUN_00401a30
00429681  682c010000                PUSH 0x12c
00429686  ffd6                      CALL ESI
00429688  6a01                      PUSH 0x1
0042968a  53                        PUSH EBX
0042968b  53                        PUSH EBX
0042968c  68e4964400                PUSH s_http://www.littlefighter.com/cha_004496e4  ; s_http://www.littlefighter.com/cha_004496e4, str="http://www.littlefighter.com/challenge"
00429691  68b4964400                PUSH DAT_004496b4  ; DAT_004496b4, str="open"
00429696  53                        PUSH EBX
00429697  ff15b8714400              CALL dword ptr [PTR_ShellExecuteA_004471b8]  ; PTR_ShellExecuteA_004471b8
LAB_0042969d:
0042969d  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
004296a2  3d7e010000                CMP EAX,0x17e
004296a7  0f8c91f0ffff              JL LAB_0042873e
004296ad  3d96010000                CMP EAX,0x196
004296b2  0f8f86f0ffff              JG LAB_0042873e
004296b8  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
004296bd  3d3e010000                CMP EAX,0x13e
004296c2  0f8c76f0ffff              JL LAB_0042873e
004296c8  3dd8010000                CMP EAX,0x1d8
004296cd  0f8f6bf0ffff              JG LAB_0042873e
004296d3  8b0da0114500              MOV ECX,dword ptr [DAT_004511a0]  ; DAT_004511a0
004296d9  57                        PUSH EDI
004296da  53                        PUSH EBX
004296db  6a01                      PUSH 0x1
004296dd  6a0d                      PUSH 0xd
004296df  687e010000                PUSH 0x17e
004296e4  683e010000                PUSH 0x13e
004296e9  e822590100                CALL FUN_0043f010  ; FUN_0043f010
004296ee  391d60d04400              CMP dword ptr [DAT_0044d060],EBX  ; DAT_0044d060
004296f4  0f8544f0ffff              JNZ LAB_0042873e
004296fa  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00429701  0f8537f0ffff              JNZ LAB_0042873e
00429707  53                        PUSH EBX
00429708  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042970d  e81e83fdff                CALL FUN_00401a30  ; FUN_00401a30
00429712  891d64d04400              MOV dword ptr [DAT_0044d064],EBX  ; DAT_0044d064
00429718  c70580d74400ffffffff      MOV dword ptr [DAT_0044d780],0xffffffff  ; DAT_0044d780
00429722  e8e9a1ffff                CALL FUN_00423910  ; FUN_00423910
00429727  e912f0ffff                JMP LAB_0042873e
