; Function: recording_notify (FUN_004028a0)
; Entry: 0x004028a0
; Size: 448 bytes

FUN_004028a0:
004028a0  81ec0c020000              SUB ESP,0x20c
004028a6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004028ab  33c4                      XOR EAX,ESP
004028ad  89842408020000            MOV dword ptr [ESP + local_4],EAX
004028b4  33c0                      XOR EAX,EAX
004028b6  803df253450064            CMP byte ptr [DAT_004553f2],0x64  ; DAT_004553f2
004028bd  7503                      JNZ LAB_004028c2
004028bf  83c8ff                    OR EAX,0xffffffff
LAB_004028c2:
004028c2  803df353450064            CMP byte ptr [DAT_004553f3],0x64  ; DAT_004553f3
004028c9  56                        PUSH ESI
004028ca  8b3574714400              MOV ESI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004028d0  7507                      JNZ LAB_004028d9
004028d2  b801000000                MOV EAX,0x1
004028d7  eb04                      JMP LAB_004028dd
LAB_004028d9:
004028d9  85c0                      TEST EAX,EAX
004028db  741c                      JZ LAB_004028f9
LAB_004028dd:
004028dd  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004028e3  51                        PUSH ECX
004028e4  50                        PUSH EAX
004028e5  e826ffffff                CALL FUN_00402810  ; FUN_00402810
004028ea  83c408                    ADD ESP,0x8
004028ed  c70590f1440064000000      MOV dword ptr [DAT_0044f190],0x64  ; DAT_0044f190
004028f7  eb09                      JMP LAB_00402902
LAB_004028f9:
004028f9  833d90f1440000            CMP dword ptr [DAT_0044f190],0x0  ; DAT_0044f190
00402900  7e45                      JLE LAB_00402947
LAB_00402902:
00402902  833d700b450000            CMP dword ptr [DAT_00450b70],0x0  ; DAT_00450b70
00402909  753c                      JNZ LAB_00402947
0040290b  8b1500d04400              MOV EDX,dword ptr [DAT_0044d000]  ; DAT_0044d000
00402911  52                        PUSH EDX
00402912  8d442408                  LEA EAX,[ESP + 0x8]
00402916  68f0774400                PUSH s_Volume:_%d_004477f0  ; s_Volume:_%d_004477f0, str="Volume: %d"
0040291b  50                        PUSH EAX
0040291c  ffd6                      CALL ESI
0040291e  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00402924  6813020000                PUSH 0x213
00402929  6a03                      PUSH 0x3
0040292b  6800ff0000                PUSH 0xff00
00402930  6a00                      PUSH 0x0
00402932  8d4c2420                  LEA ECX,[ESP + 0x20]
00402936  51                        PUSH ECX
00402937  52                        PUSH EDX
00402938  e853e9ffff                CALL FUN_00401290  ; FUN_00401290
0040293d  83c424                    ADD ESP,0x24
00402940  832d90f1440001            SUB dword ptr [DAT_0044f190],0x1  ; DAT_0044f190
LAB_00402947:
00402947  8b0d700b4500              MOV ECX,dword ptr [DAT_00450b70]  ; DAT_00450b70
0040294d  85c9                      TEST ECX,ECX
0040294f  7e47                      JLE LAB_00402998
00402951  833dfc0b450000            CMP dword ptr [DAT_00450bfc],0x0  ; DAT_00450bfc
00402958  753e                      JNZ LAB_00402998
0040295a  a16c0b4500                MOV EAX,[DAT_00450b6c]  ; DAT_00450b6c
0040295f  83c001                    ADD EAX,0x1
00402962  3df0000000                CMP EAX,0xf0
00402967  a36c0b4500                MOV [DAT_00450b6c],EAX  ; DAT_00450b6c
0040296c  7e2a                      JLE LAB_00402998
0040296e  c7056c0b450000000000      MOV dword ptr [DAT_00450b6c],0x0  ; DAT_00450b6c
00402978  c705700b450000000000      MOV dword ptr [DAT_00450b70],0x0  ; DAT_00450b70
00402982  5e                        POP ESI
00402983  8b8c2408020000            MOV ECX,dword ptr [ESP + local_4]
0040298a  33cc                      XOR ECX,ESP
0040298c  e821270400                CALL __security_check_cookie  ; __security_check_cookie
00402991  81c40c020000              ADD ESP,0x20c
00402997  c3                        RET
LAB_00402998:
00402998  83f901                    CMP ECX,0x1
0040299b  7533                      JNZ LAB_004029d0
0040299d  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
004029a2  8d44241c                  LEA EAX,[ESP + 0x1c]
004029a6  68d8774400                PUSH s_Start_recording_'%s'..._004477d8  ; s_Start_recording_'%s'..._004477d8, str="Start recording '%s'..."
004029ab  50                        PUSH EAX
004029ac  ffd6                      CALL ESI
004029ae  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004029b4  6813020000                PUSH 0x213
004029b9  6a03                      PUSH 0x3
004029bb  680078ff00                PUSH 0xff7800
004029c0  6a00                      PUSH 0x0
004029c2  8d4c2434                  LEA ECX,[ESP + 0x34]
004029c6  51                        PUSH ECX
004029c7  52                        PUSH EDX
004029c8  e8c3e8ffff                CALL FUN_00401290  ; FUN_00401290
004029cd  83c424                    ADD ESP,0x24
LAB_004029d0:
004029d0  833d700b450002            CMP dword ptr [DAT_00450b70],0x2  ; DAT_00450b70
004029d7  7533                      JNZ LAB_00402a0c
004029d9  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
004029de  8d44241c                  LEA EAX,[ESP + 0x1c]
004029e2  68bc774400                PUSH s_Recording_file_'%s'_saved!_004477bc  ; s_Recording_file_'%s'_saved!_004477bc, str="Recording file '%s' saved!"
004029e7  50                        PUSH EAX
004029e8  ffd6                      CALL ESI
004029ea  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004029f0  6813020000                PUSH 0x213
004029f5  6a03                      PUSH 0x3
004029f7  6800ff0000                PUSH 0xff00
004029fc  6a00                      PUSH 0x0
004029fe  8d4c2434                  LEA ECX,[ESP + 0x34]
00402a02  51                        PUSH ECX
00402a03  52                        PUSH EDX
00402a04  e887e8ffff                CALL FUN_00401290  ; FUN_00401290
00402a09  83c424                    ADD ESP,0x24
LAB_00402a0c:
00402a0c  833d700b450003            CMP dword ptr [DAT_00450b70],0x3  ; DAT_00450b70
00402a13  7535                      JNZ LAB_00402a4a
00402a15  8d442418                  LEA EAX,[ESP + 0x18]
00402a19  68a8774400                PUSH s_Recording_canceled!_004477a8  ; s_Recording_canceled!_004477a8, str="Recording canceled!"
00402a1e  50                        PUSH EAX
00402a1f  ffd6                      CALL ESI
00402a21  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00402a27  83056c0b450001            ADD dword ptr [DAT_00450b6c],0x1  ; DAT_00450b6c
00402a2e  6813020000                PUSH 0x213
00402a33  6a03                      PUSH 0x3
00402a35  68ff000000                PUSH 0xff
00402a3a  6a00                      PUSH 0x0
00402a3c  8d4c2430                  LEA ECX,[ESP + 0x30]
00402a40  51                        PUSH ECX
00402a41  52                        PUSH EDX
00402a42  e849e8ffff                CALL FUN_00401290  ; FUN_00401290
00402a47  83c420                    ADD ESP,0x20
LAB_00402a4a:
00402a4a  8b8c240c020000            MOV ECX,dword ptr [ESP + local_4]
00402a51  5e                        POP ESI
00402a52  33cc                      XOR ECX,ESP
00402a54  e859260400                CALL __security_check_cookie  ; __security_check_cookie
00402a59  81c40c020000              ADD ESP,0x20c
00402a5f  c3                        RET
