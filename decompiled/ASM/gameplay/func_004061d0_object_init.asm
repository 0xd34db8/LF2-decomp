; Function: object_init (FUN_004061d0)
; Entry: 0x004061d0
; Size: 765 bytes

FUN_004061d0:
004061d0  dd0520794400              FLD double ptr [DAT_00447920]  ; DAT_00447920
004061d6  53                        PUSH EBX
004061d7  56                        PUSH ESI
004061d8  8bf1                      MOV ESI,ECX
004061da  dd5650                    FST double ptr [ESI + 0x50]
004061dd  83c8ff                    OR EAX,0xffffffff
004061e0  33db                      XOR EBX,EBX
004061e2  dd5648                    FST double ptr [ESI + 0x48]
004061e5  dd5640                    FST double ptr [ESI + 0x40]
004061e8  8986f8030000              MOV dword ptr [ESI + 0x3f8],EAX
004061ee  dd5638                    FST double ptr [ESI + 0x38]
004061f1  895e04                    MOV dword ptr [ESI + 0x4],EBX
004061f4  dd5630                    FST double ptr [ESI + 0x30]
004061f7  891e                      MOV dword ptr [ESI],EBX
004061f9  dd5e28                    FSTP double ptr [ESI + 0x28]
004061fc  889ebc000000              MOV byte ptr [ESI + 0xbc],BL
00406202  d9ee                      FLDZ
00406204  899eb0000000              MOV dword ptr [ESI + 0xb0],EBX
0040620a  dd5668                    FST double ptr [ESI + 0x68]
0040620d  899e98000000              MOV dword ptr [ESI + 0x98],EBX
00406213  dd5660                    FST double ptr [ESI + 0x60]
00406216  899e94000000              MOV dword ptr [ESI + 0x94],EBX
0040621c  dd5e58                    FSTP double ptr [ESI + 0x58]
0040621f  899e90000000              MOV dword ptr [ESI + 0x90],EBX
00406225  899e8c000000              MOV dword ptr [ESI + 0x8c],EBX
0040622b  899e88000000              MOV dword ptr [ESI + 0x88],EBX
00406231  899e84000000              MOV dword ptr [ESI + 0x84],EBX
00406237  889e80000000              MOV byte ptr [ESI + 0x80],BL
0040623d  895e78                    MOV dword ptr [ESI + 0x78],EBX
00406240  895e74                    MOV dword ptr [ESI + 0x74],EBX
00406243  895e7c                    MOV dword ptr [ESI + 0x7c],EBX
00406246  895e70                    MOV dword ptr [ESI + 0x70],EBX
00406249  895e18                    MOV dword ptr [ESI + 0x18],EBX
0040624c  895e14                    MOV dword ptr [ESI + 0x14],EBX
0040624f  895e10                    MOV dword ptr [ESI + 0x10],EBX
00406252  895e0c                    MOV dword ptr [ESI + 0xc],EBX
00406255  889eeb000000              MOV byte ptr [ESI + 0xeb],BL
0040625b  899ea0000000              MOV dword ptr [ESI + 0xa0],EBX
00406261  899e9c000000              MOV dword ptr [ESI + 0x9c],EBX
00406267  899e64030000              MOV dword ptr [ESI + 0x364],EBX
0040626d  899eac000000              MOV dword ptr [ESI + 0xac],EBX
00406273  899ea8000000              MOV dword ptr [ESI + 0xa8],EBX
00406279  899ea4000000              MOV dword ptr [ESI + 0xa4],EBX
0040627f  895e08                    MOV dword ptr [ESI + 0x8],EBX
00406282  895e1c                    MOV dword ptr [ESI + 0x1c],EBX
00406285  889ed3000000              MOV byte ptr [ESI + 0xd3],BL
0040628b  889ed2000000              MOV byte ptr [ESI + 0xd2],BL
00406291  889ed1000000              MOV byte ptr [ESI + 0xd1],BL
00406297  889ed0000000              MOV byte ptr [ESI + 0xd0],BL
0040629d  889ecf000000              MOV byte ptr [ESI + 0xcf],BL
004062a3  889ece000000              MOV byte ptr [ESI + 0xce],BL
004062a9  889ecd000000              MOV byte ptr [ESI + 0xcd],BL
004062af  889ecc000000              MOV byte ptr [ESI + 0xcc],BL
004062b5  889ecb000000              MOV byte ptr [ESI + 0xcb],BL
004062bb  889eca000000              MOV byte ptr [ESI + 0xca],BL
004062c1  889ec9000000              MOV byte ptr [ESI + 0xc9],BL
004062c7  889ec8000000              MOV byte ptr [ESI + 0xc8],BL
004062cd  889ec7000000              MOV byte ptr [ESI + 0xc7],BL
004062d3  889ec6000000              MOV byte ptr [ESI + 0xc6],BL
004062d9  889ec1000000              MOV byte ptr [ESI + 0xc1],BL
004062df  889ec0000000              MOV byte ptr [ESI + 0xc0],BL
004062e5  889ebf000000              MOV byte ptr [ESI + 0xbf],BL
004062eb  889ebe000000              MOV byte ptr [ESI + 0xbe],BL
004062f1  889ec5000000              MOV byte ptr [ESI + 0xc5],BL
004062f7  889ec3000000              MOV byte ptr [ESI + 0xc3],BL
004062fd  889ec4000000              MOV byte ptr [ESI + 0xc4],BL
00406303  889ec2000000              MOV byte ptr [ESI + 0xc2],BL
00406309  889edc000000              MOV byte ptr [ESI + 0xdc],BL
0040630f  889edb000000              MOV byte ptr [ESI + 0xdb],BL
00406315  889eda000000              MOV byte ptr [ESI + 0xda],BL
0040631b  889ed9000000              MOV byte ptr [ESI + 0xd9],BL
00406321  889ed8000000              MOV byte ptr [ESI + 0xd8],BL
00406327  889ed7000000              MOV byte ptr [ESI + 0xd7],BL
0040632d  889ed6000000              MOV byte ptr [ESI + 0xd6],BL
00406333  889ed5000000              MOV byte ptr [ESI + 0xd5],BL
00406339  889ed4000000              MOV byte ptr [ESI + 0xd4],BL
0040633f  899ee0000000              MOV dword ptr [ESI + 0xe0],EBX
00406345  899ee4000000              MOV dword ptr [ESI + 0xe4],EBX
0040634b  899eb8000000              MOV dword ptr [ESI + 0xb8],EBX
00406351  899eb4000000              MOV dword ptr [ESI + 0xb4],EBX
00406357  889eea000000              MOV byte ptr [ESI + 0xea],BL
0040635d  8986f4020000              MOV dword ptr [ESI + 0x2f4],EAX
00406363  8986f8020000              MOV dword ptr [ESI + 0x2f8],EAX
00406369  889ee9000000              MOV byte ptr [ESI + 0xe9],BL
0040636f  889ee8000000              MOV byte ptr [ESI + 0xe8],BL
00406375  899ee8020000              MOV dword ptr [ESI + 0x2e8],EBX
0040637b  899eec000000              MOV dword ptr [ESI + 0xec],EBX
00406381  899e20030000              MOV dword ptr [ESI + 0x320],EBX
00406387  895e20                    MOV dword ptr [ESI + 0x20],EBX
0040638a  899e18030000              MOV dword ptr [ESI + 0x318],EBX
00406390  899e14030000              MOV dword ptr [ESI + 0x314],EBX
00406396  899e10030000              MOV dword ptr [ESI + 0x310],EBX
0040639c  899e0c030000              MOV dword ptr [ESI + 0x30c],EBX
004063a2  899e48030000              MOV dword ptr [ESI + 0x348],EBX
004063a8  899e4c030000              MOV dword ptr [ESI + 0x34c],EBX
004063ae  899e50030000              MOV dword ptr [ESI + 0x350],EBX
004063b4  899e58030000              MOV dword ptr [ESI + 0x358],EBX
004063ba  899e5c030000              MOV dword ptr [ESI + 0x35c],EBX
004063c0  c7865403000063000000      MOV dword ptr [ESI + 0x354],0x63
004063ca  b9f4010000                MOV ECX,0x1f4
004063cf  898efc020000              MOV dword ptr [ESI + 0x2fc],ECX
004063d5  898e04030000              MOV dword ptr [ESI + 0x304],ECX
004063db  898e00030000              MOV dword ptr [ESI + 0x300],ECX
004063e1  898e08030000              MOV dword ptr [ESI + 0x308],ECX
004063e7  898660030000              MOV dword ptr [ESI + 0x360],EAX
004063ed  899ef4030000              MOV dword ptr [ESI + 0x3f4],EBX
004063f3  899ef0030000              MOV dword ptr [ESI + 0x3f0],EBX
004063f9  899eec030000              MOV dword ptr [ESI + 0x3ec],EBX
004063ff  899ee8030000              MOV dword ptr [ESI + 0x3e8],EBX
00406405  898624030000              MOV dword ptr [ESI + 0x324],EAX
0040640b  898628030000              MOV dword ptr [ESI + 0x328],EAX
00406411  89862c030000              MOV dword ptr [ESI + 0x32c],EAX
00406417  899e38030000              MOV dword ptr [ESI + 0x338],EBX
0040641d  899e30030000              MOV dword ptr [ESI + 0x330],EBX
00406423  899e34030000              MOV dword ptr [ESI + 0x334],EBX
00406429  89863c030000              MOV dword ptr [ESI + 0x33c],EAX
0040642f  6890010000                PUSH 0x190
00406434  8d86f0000000              LEA EAX,[ESI + 0xf0]
0040643a  53                        PUSH EBX
0040643b  50                        PUSH EAX
0040643c  899e6c030000              MOV dword ptr [ESI + 0x36c],EBX
00406442  e859ec0300                CALL memset  ; memset
00406447  83c40c                    ADD ESP,0xc
0040644a  33c0                      XOR EAX,EAX
0040644c  8d8e80020000              LEA ECX,[ESI + 0x280]
LAB_00406452:
00406452  889c06d0020000            MOV byte ptr [ESI + EAX*0x1 + 0x2d0],BL
00406459  8919                      MOV dword ptr [ECX],EBX
0040645b  83c001                    ADD EAX,0x1
0040645e  83c104                    ADD ECX,0x4
00406461  83f814                    CMP EAX,0x14
00406464  7cec                      JL LAB_00406452
00406466  b8e8030000                MOV EAX,0x3e8
0040646b  8986e8020000              MOV dword ptr [ESI + 0x2e8],EAX
00406471  8986ec020000              MOV dword ptr [ESI + 0x2ec],EAX
00406477  8986f0020000              MOV dword ptr [ESI + 0x2f0],EAX
0040647d  899ee4020000              MOV dword ptr [ESI + 0x2e4],EBX
00406483  889eeb000000              MOV byte ptr [ESI + 0xeb],BL
00406489  b818fcffff                MOV EAX,0xfffffc18
0040648e  898600040000              MOV dword ptr [ESI + 0x400],EAX
00406494  8986fc030000              MOV dword ptr [ESI + 0x3fc],EAX
0040649a  899e04040000              MOV dword ptr [ESI + 0x404],EBX
004064a0  899e18040000              MOV dword ptr [ESI + 0x418],EBX
004064a6  899e14040000              MOV dword ptr [ESI + 0x414],EBX
004064ac  899e10040000              MOV dword ptr [ESI + 0x410],EBX
004064b2  899e0c040000              MOV dword ptr [ESI + 0x40c],EBX
004064b8  899e08040000              MOV dword ptr [ESI + 0x408],EBX
004064be  899e40030000              MOV dword ptr [ESI + 0x340],EBX
004064c4  899e44030000              MOV dword ptr [ESI + 0x344],EBX
004064ca  5e                        POP ESI
004064cb  5b                        POP EBX
004064cc  c3                        RET
