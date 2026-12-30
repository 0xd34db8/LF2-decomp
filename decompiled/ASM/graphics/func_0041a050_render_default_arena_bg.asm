; Function: render_default_arena_bg (FUN_0041a050)
; Entry: 0x0041a050
; Size: 502 bytes

FUN_0041a050:
0041a050  53                        PUSH EBX
0041a051  8b5c2408                  MOV EBX,dword ptr [ESP + Stack[0x4]]
0041a055  56                        PUSH ESI
0041a056  57                        PUSH EDI
0041a057  8bf9                      MOV EDI,ECX
0041a059  8b0dc40b4500              MOV ECX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a05f  b81f85eb51                MOV EAX,0x51eb851f
0041a064  f7e9                      IMUL ECX
0041a066  53                        PUSH EBX
0041a067  c1fa05                    SAR EDX,0x5
0041a06a  6a00                      PUSH 0x0
0041a06c  8bc2                      MOV EAX,EDX
0041a06e  6a00                      PUSH 0x0
0041a070  c1e81f                    SHR EAX,0x1f
0041a073  6aff                      PUSH -0x1
0041a075  03c2                      ADD EAX,EDX
0041a077  8b97d4070000              MOV EDX,dword ptr [EDI + 0x7d4]
0041a07d  b9fa000000                MOV ECX,0xfa
0041a082  2bc8                      SUB ECX,EAX
0041a084  6a78                      PUSH 0x78
0041a086  51                        PUSH ECX
0041a087  8b8a7819d804              MOV ECX,dword ptr [EDX + 0x4d81978]
0041a08d  e87e4f0200                CALL FUN_0043f010  ; FUN_0043f010
0041a092  33f6                      XOR ESI,ESI
0041a094  eb0a                      JMP LAB_0041a0a0
LAB_0041a0a0:
0041a0a0  a1c40b4500                MOV EAX,[DAT_00450bc4]  ; DAT_00450bc4
0041a0a5  8d0cc500000000            LEA ECX,[EAX*0x8 + 0x0]
0041a0ac  2bc8                      SUB ECX,EAX
0041a0ae  b867666666                MOV EAX,0x66666667
0041a0b3  f7e9                      IMUL ECX
0041a0b5  53                        PUSH EBX
0041a0b6  c1fa02                    SAR EDX,0x2
0041a0b9  6a00                      PUSH 0x0
0041a0bb  8bc2                      MOV EAX,EDX
0041a0bd  6a01                      PUSH 0x1
0041a0bf  c1e81f                    SHR EAX,0x1f
0041a0c2  03c2                      ADD EAX,EDX
0041a0c4  8b97d4070000              MOV EDX,dword ptr [EDI + 0x7d4]
0041a0ca  6aff                      PUSH -0x1
0041a0cc  8bce                      MOV ECX,ESI
0041a0ce  2bc8                      SUB ECX,EAX
0041a0d0  83c11e                    ADD ECX,0x1e
0041a0d3  68af000000                PUSH 0xaf
0041a0d8  51                        PUSH ECX
0041a0d9  8b8a7c19d804              MOV ECX,dword ptr [EDX + 0x4d8197c]
0041a0df  e82c4f0200                CALL FUN_0043f010  ; FUN_0043f010
0041a0e4  81c6f4010000              ADD ESI,0x1f4
0041a0ea  81fea00f0000              CMP ESI,0xfa0
0041a0f0  7cae                      JL LAB_0041a0a0
0041a0f2  683f3f3f00                PUSH 0x3f3f3f
0041a0f7  6a14                      PUSH 0x14
0041a0f9  681a030000                PUSH 0x31a
0041a0fe  6846010000                PUSH 0x146
0041a103  6a00                      PUSH 0x0
0041a105  e856b0ffff                CALL FUN_00415160  ; FUN_00415160
0041a10a  6857575700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[3731]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[3731]
0041a10f  689c000000                PUSH 0x9c
0041a114  681a030000                PUSH 0x31a
0041a119  6859010000                PUSH 0x159
0041a11e  6a00                      PUSH 0x0
0041a120  e83bb0ffff                CALL FUN_00415160  ; FUN_00415160
0041a125  683f3f3f00                PUSH 0x3f3f3f
0041a12a  6a1e                      PUSH 0x1e
0041a12c  681a030000                PUSH 0x31a
0041a131  68d7010000                PUSH 0x1d7
0041a136  6a00                      PUSH 0x0
0041a138  e823b0ffff                CALL FUN_00415160  ; FUN_00415160
0041a13d  b884030000                MOV EAX,0x384
0041a142  2b05c40b4500              SUB EAX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a148  b946000000                MOV ECX,0x46
0041a14d  99                        CDQ
0041a14e  f7f9                      IDIV ECX
0041a150  6837373700                PUSH 0x373737
0041a155  6a02                      PUSH 0x2
0041a157  681a030000                PUSH 0x31a
0041a15c  6848010000                PUSH 0x148
0041a161  6a00                      PUSH 0x0
0041a163  8bf2                      MOV ESI,EDX
0041a165  e8f6afffff                CALL FUN_00415160  ; FUN_00415160
0041a16a  83c450                    ADD ESP,0x50
0041a16d  81fe19030000              CMP ESI,0x319
0041a173  7d39                      JGE LAB_0041a1ae
LAB_0041a175:
0041a175  68a77f5700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[14051]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[14051]
0041a17a  6a25                      PUSH 0x25
0041a17c  6a01                      PUSH 0x1
0041a17e  6824010000                PUSH 0x124
0041a183  56                        PUSH ESI
0041a184  e8d7afffff                CALL FUN_00415160  ; FUN_00415160
0041a189  6857432f00                PUSH 0x2f4357
0041a18e  6a25                      PUSH 0x25
0041a190  6a01                      PUSH 0x1
0041a192  8d5601                    LEA EDX,[ESI + 0x1]
0041a195  6824010000                PUSH 0x124
0041a19a  52                        PUSH EDX
0041a19b  e8c0afffff                CALL FUN_00415160  ; FUN_00415160
0041a1a0  83c646                    ADD ESI,0x46
0041a1a3  83c428                    ADD ESP,0x28
0041a1a6  81fe19030000              CMP ESI,0x319
0041a1ac  7cc7                      JL LAB_0041a175
LAB_0041a1ae:
0041a1ae  68a77f5700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[14051]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[14051]
0041a1b3  6a01                      PUSH 0x1
0041a1b5  681a030000                PUSH 0x31a
0041a1ba  6836010000                PUSH 0x136
0041a1bf  6a00                      PUSH 0x0
0041a1c1  e89aafffff                CALL FUN_00415160  ; FUN_00415160
0041a1c6  6857432f00                PUSH 0x2f4357
0041a1cb  6a01                      PUSH 0x1
0041a1cd  681a030000                PUSH 0x31a
0041a1d2  6837010000                PUSH 0x137
0041a1d7  6a00                      PUSH 0x0
0041a1d9  e882afffff                CALL FUN_00415160  ; FUN_00415160
0041a1de  68a77f5700                PUSH Rsrc_Bitmap_MENU_BACK5_404.ImageData[14051]  ; Rsrc_Bitmap_MENU_BACK5_404.ImageData[14051]
0041a1e3  6a01                      PUSH 0x1
0041a1e5  681a030000                PUSH 0x31a
0041a1ea  6822010000                PUSH 0x122
0041a1ef  6a00                      PUSH 0x0
0041a1f1  e86aafffff                CALL FUN_00415160  ; FUN_00415160
0041a1f6  6857432f00                PUSH 0x2f4357
0041a1fb  6a01                      PUSH 0x1
0041a1fd  681a030000                PUSH 0x31a
0041a202  6823010000                PUSH 0x123
0041a207  6a00                      PUSH 0x0
0041a209  e852afffff                CALL FUN_00415160  ; FUN_00415160
0041a20e  83c450                    ADD ESP,0x50
0041a211  33f6                      XOR ESI,ESI
LAB_0041a213:
0041a213  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
0041a219  8b897419d804              MOV ECX,dword ptr [ECX + 0x4d81974]
0041a21f  53                        PUSH EBX
0041a220  6a00                      PUSH 0x0
0041a222  6a00                      PUSH 0x0
0041a224  8bc6                      MOV EAX,ESI
0041a226  2b05c40b4500              SUB EAX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a22c  6aff                      PUSH -0x1
0041a22e  6886010000                PUSH 0x186
0041a233  83c00a                    ADD EAX,0xa
0041a236  50                        PUSH EAX
0041a237  e8d44d0200                CALL FUN_0043f010  ; FUN_0043f010
0041a23c  81c640010000              ADD ESI,0x140
0041a242  81fe800c0000              CMP ESI,0xc80
0041a248  7cc9                      JL LAB_0041a213
0041a24a  5f                        POP EDI
0041a24b  5e                        POP ESI
0041a24c  5b                        POP EBX
0041a24d  c20400                    RET 0x4
