; Function: cpoint_chain (FUN_00418c30)
; Entry: 0x00418c30
; Size: 1860 bytes

FUN_00418c30:
00418c30  83ec0c                    SUB ESP,0xc
00418c33  dd0558904400              FLD double ptr [DAT_00449058]  ; DAT_00449058
00418c39  53                        PUSH EBX
00418c3a  dd0550904400              FLD double ptr [DAT_00449050]  ; DAT_00449050
00418c40  55                        PUSH EBP
00418c41  dd05c0794400              FLD double ptr [DAT_004479c0]  ; DAT_004479c0
00418c47  56                        PUSH ESI
00418c48  dd05d8794400              FLD double ptr [DAT_004479d8]  ; DAT_004479d8
00418c4e  8b742414                  MOV ESI,dword ptr [ESP + local_4]
00418c52  33db                      XOR EBX,EBX
00418c54  57                        PUSH EDI
00418c55  895c2414                  MOV dword ptr [ESP + local_8],EBX
00418c59  8d9194010000              LEA EDX,[ECX + 0x194]
LAB_00418c5f:
00418c5f  807c190400                CMP byte ptr [ECX + EBX*0x1 + 0x4],0x0
00418c64  0f84e4060000              JZ LAB_0041934e
00418c6a  8b02                      MOV EAX,dword ptr [EDX]
00418c6c  8b787c                    MOV EDI,dword ptr [EAX + 0x7c]
00418c6f  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418c75  69ff78010000              IMUL EDI,EDI,0x178
00418c7b  83bc072c08000001          CMP dword ptr [EDI + EAX*0x1 + 0x82c],0x1
00418c83  8dac072c080000            LEA EBP,[EDI + EAX*0x1 + 0x82c]
00418c8a  896c2410                  MOV dword ptr [ESP + local_c],EBP
00418c8e  0f8543060000              JNZ LAB_004192d7
00418c94  8b02                      MOV EAX,dword ptr [EDX]
00418c96  83b8b400000000            CMP dword ptr [EAX + 0xb4],0x0
00418c9d  0f8c34060000              JL LAB_004192d7
00418ca3  8b808c000000              MOV EAX,dword ptr [EAX + 0x8c]
00418ca9  8bbc8194010000            MOV EDI,dword ptr [ECX + EAX*0x4 + 0x194]
00418cb0  399f90000000              CMP dword ptr [EDI + 0x90],EBX
00418cb6  0f85d5000000              JNZ LAB_00418d91
00418cbc  8bf0                      MOV ESI,EAX
00418cbe  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418cc5  8b787c                    MOV EDI,dword ptr [EAX + 0x7c]
00418cc8  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418cce  69ff78010000              IMUL EDI,EDI,0x178
00418cd4  83bc072c08000002          CMP dword ptr [EDI + EAX*0x1 + 0x82c],0x2
00418cdc  0f85af000000              JNZ LAB_00418d91
00418ce2  8b7d30                    MOV EDI,dword ptr [EBP + 0x30]
00418ce5  85ff                      TEST EDI,EDI
00418ce7  7e08                      JLE LAB_00418cf1
00418ce9  8b02                      MOV EAX,dword ptr [EDX]
00418ceb  29b894000000              SUB dword ptr [EAX + 0x94],EDI
LAB_00418cf1:
00418cf1  8b7d30                    MOV EDI,dword ptr [EBP + 0x30]
00418cf4  85ff                      TEST EDI,EDI
00418cf6  0f8dc9000000              JGE LAB_00418dc5
00418cfc  8b02                      MOV EAX,dword ptr [EDX]
00418cfe  01b894000000              ADD dword ptr [EAX + 0x94],EDI
00418d04  8b02                      MOV EAX,dword ptr [EDX]
00418d06  83b89400000000            CMP dword ptr [EAX + 0x94],0x0
00418d0d  0f8db2000000              JGE LAB_00418dc5
00418d13  8bf8                      MOV EDI,EAX
00418d15  33c0                      XOR EAX,EAX
00418d17  894770                    MOV dword ptr [EDI + 0x70],EAX
00418d1a  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418d21  894770                    MOV dword ptr [EDI + 0x70],EAX
00418d24  8b3a                      MOV EDI,dword ptr [EDX]
00418d26  b801000000                MOV EAX,0x1
00418d2b  894720                    MOV dword ptr [EDI + 0x20],EAX
00418d2e  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418d35  894720                    MOV dword ptr [EDI + 0x20],EAX
00418d38  8b3a                      MOV EDI,dword ptr [EDX]
00418d3a  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418d41  8b7f10                    MOV EDI,dword ptr [EDI + 0x10]
00418d44  3b7810                    CMP EDI,dword ptr [EAX + 0x10]
00418d47  7e25                      JLE LAB_00418d6e
00418d49  d9cb                      FXCH ST3
00418d4b  dd5028                    FST double ptr [EAX + 0x28]
00418d4e  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418d55  d9ca                      FXCH ST2
00418d57  dd5030                    FST double ptr [EAX + 0x30]
00418d5a  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418d61  d9ca                      FXCH ST2
00418d63  c74070b5000000            MOV dword ptr [EAX + 0x70],0xb5
00418d6a  d9cb                      FXCH ST3
00418d6c  eb23                      JMP LAB_00418d91
LAB_00418d6e:
00418d6e  d9c9                      FXCH
00418d70  dd5028                    FST double ptr [EAX + 0x28]
00418d73  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418d7a  d9ca                      FXCH ST2
00418d7c  dd5030                    FST double ptr [EAX + 0x30]
00418d7f  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418d86  d9ca                      FXCH ST2
00418d88  c74070b5000000            MOV dword ptr [EAX + 0x70],0xb5
00418d8f  d9c9                      FXCH
LAB_00418d91:
00418d91  8b02                      MOV EAX,dword ptr [EDX]
00418d93  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
LAB_00418d9a:
00418d9a  837d2400                  CMP dword ptr [EBP + 0x24],0x0
00418d9e  0f8493040000              JZ LAB_00419237
00418da4  8b442410                  MOV EAX,dword ptr [ESP + local_c]
00418da8  8b403c                    MOV EAX,dword ptr [EAX + 0x3c]
00418dab  85c0                      TEST EAX,EAX
00418dad  0f8eea010000              JLE LAB_00418f9d
00418db3  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418dba  898720030000              MOV dword ptr [EDI + 0x320],EAX
00418dc0  e917030000                JMP LAB_004190dc
LAB_00418dc5:
00418dc5  8b02                      MOV EAX,dword ptr [EDX]
00418dc7  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
00418dce  0f848e000000              JZ LAB_00418e62
00418dd4  80b8be00000000            CMP byte ptr [EAX + 0xbe],0x0
00418ddb  0f8e81000000              JLE LAB_00418e62
00418de1  8b7d18                    MOV EDI,dword ptr [EBP + 0x18]
00418de4  85ff                      TEST EDI,EDI
00418de6  747a                      JZ LAB_00418e62
00418de8  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
00418def  7509                      JNZ LAB_00418dfa
00418df1  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
00418df8  7406                      JZ LAB_00418e00
LAB_00418dfa:
00418dfa  837d3800                  CMP dword ptr [EBP + 0x38],0x0
00418dfe  7562                      JNZ LAB_00418e62
LAB_00418e00:
00418e00  897870                    MOV dword ptr [EAX + 0x70],EDI
00418e03  8b02                      MOV EAX,dword ptr [EDX]
00418e05  83787000                  CMP dword ptr [EAX + 0x70],0x0
00418e09  7d1a                      JGE LAB_00418e25
00418e0b  8bf8                      MOV EDI,EAX
00418e0d  b001                      MOV AL,0x1
00418e0f  2a8780000000              SUB AL,byte ptr [EDI + 0x80]
00418e15  888780000000              MOV byte ptr [EDI + 0x80],AL
00418e1b  8b02                      MOV EAX,dword ptr [EDX]
00418e1d  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418e20  f7df                      NEG EDI
00418e22  897870                    MOV dword ptr [EAX + 0x70],EDI
LAB_00418e25:
00418e25  8b02                      MOV EAX,dword ptr [EDX]
00418e27  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418e2a  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418e30  69ff78010000              IMUL EDI,EDI,0x178
00418e36  8b840740080000            MOV EAX,dword ptr [EDI + EAX*0x1 + 0x840]
00418e3d  8bacb194010000            MOV EBP,dword ptr [ECX + ESI*0x4 + 0x194]
00418e44  894570                    MOV dword ptr [EBP + 0x70],EAX
00418e47  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418e4e  8b6c2410                  MOV EBP,dword ptr [ESP + local_c]
00418e52  33c0                      XOR EAX,EAX
00418e54  898788000000              MOV dword ptr [EDI + 0x88],EAX
00418e5a  8b3a                      MOV EDI,dword ptr [EDX]
00418e5c  898788000000              MOV dword ptr [EDI + 0x88],EAX
LAB_00418e62:
00418e62  8b02                      MOV EAX,dword ptr [EDX]
00418e64  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
00418e6b  0f849c000000              JZ LAB_00418f0d
00418e71  80b8be00000000            CMP byte ptr [EAX + 0xbe],0x0
00418e78  0f8e8f000000              JLE LAB_00418f0d
00418e7e  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
00418e85  751b                      JNZ LAB_00418ea2
00418e87  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
00418e8e  7512                      JNZ LAB_00418ea2
00418e90  80b8cd00000000            CMP byte ptr [EAX + 0xcd],0x0
00418e97  7509                      JNZ LAB_00418ea2
00418e99  80b8ce00000000            CMP byte ptr [EAX + 0xce],0x0
00418ea0  746b                      JZ LAB_00418f0d
LAB_00418ea2:
00418ea2  8b4538                    MOV EAX,dword ptr [EBP + 0x38]
00418ea5  85c0                      TEST EAX,EAX
00418ea7  7464                      JZ LAB_00418f0d
00418ea9  8b3a                      MOV EDI,dword ptr [EDX]
00418eab  894770                    MOV dword ptr [EDI + 0x70],EAX
00418eae  8b02                      MOV EAX,dword ptr [EDX]
00418eb0  83787000                  CMP dword ptr [EAX + 0x70],0x0
00418eb4  7d1a                      JGE LAB_00418ed0
00418eb6  8bf8                      MOV EDI,EAX
00418eb8  b001                      MOV AL,0x1
00418eba  2a8780000000              SUB AL,byte ptr [EDI + 0x80]
00418ec0  888780000000              MOV byte ptr [EDI + 0x80],AL
00418ec6  8b02                      MOV EAX,dword ptr [EDX]
00418ec8  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418ecb  f7df                      NEG EDI
00418ecd  897870                    MOV dword ptr [EAX + 0x70],EDI
LAB_00418ed0:
00418ed0  8b02                      MOV EAX,dword ptr [EDX]
00418ed2  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418ed5  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418edb  69ff78010000              IMUL EDI,EDI,0x178
00418ee1  8b840740080000            MOV EAX,dword ptr [EDI + EAX*0x1 + 0x840]
00418ee8  8bacb194010000            MOV EBP,dword ptr [ECX + ESI*0x4 + 0x194]
00418eef  894570                    MOV dword ptr [EBP + 0x70],EAX
00418ef2  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418ef9  8b6c2410                  MOV EBP,dword ptr [ESP + local_c]
00418efd  33c0                      XOR EAX,EAX
00418eff  898788000000              MOV dword ptr [EDI + 0x88],EAX
00418f05  8b3a                      MOV EDI,dword ptr [EDX]
00418f07  898788000000              MOV dword ptr [EDI + 0x88],EAX
LAB_00418f0d:
00418f0d  8b02                      MOV EAX,dword ptr [EDX]
00418f0f  80b8d200000000            CMP byte ptr [EAX + 0xd2],0x0
00418f16  0f847efeffff              JZ LAB_00418d9a
00418f1c  80b8bf00000000            CMP byte ptr [EAX + 0xbf],0x0
00418f23  0f8e71feffff              JLE LAB_00418d9a
00418f29  8b451c                    MOV EAX,dword ptr [EBP + 0x1c]
00418f2c  85c0                      TEST EAX,EAX
00418f2e  0f8466feffff              JZ LAB_00418d9a
00418f34  8b3a                      MOV EDI,dword ptr [EDX]
00418f36  894770                    MOV dword ptr [EDI + 0x70],EAX
00418f39  8b02                      MOV EAX,dword ptr [EDX]
00418f3b  83787000                  CMP dword ptr [EAX + 0x70],0x0
00418f3f  7d1a                      JGE LAB_00418f5b
00418f41  8bf8                      MOV EDI,EAX
00418f43  b001                      MOV AL,0x1
00418f45  2a8780000000              SUB AL,byte ptr [EDI + 0x80]
00418f4b  888780000000              MOV byte ptr [EDI + 0x80],AL
00418f51  8b02                      MOV EAX,dword ptr [EDX]
00418f53  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418f56  f7df                      NEG EDI
00418f58  897870                    MOV dword ptr [EAX + 0x70],EDI
LAB_00418f5b:
00418f5b  8b02                      MOV EAX,dword ptr [EDX]
00418f5d  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00418f60  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418f66  69ff78010000              IMUL EDI,EDI,0x178
00418f6c  8b840740080000            MOV EAX,dword ptr [EDI + EAX*0x1 + 0x840]
00418f73  8bacb194010000            MOV EBP,dword ptr [ECX + ESI*0x4 + 0x194]
00418f7a  894570                    MOV dword ptr [EBP + 0x70],EAX
00418f7d  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00418f84  8b6c2410                  MOV EBP,dword ptr [ESP + local_c]
00418f88  33c0                      XOR EAX,EAX
00418f8a  898788000000              MOV dword ptr [EDI + 0x88],EAX
00418f90  8b3a                      MOV EDI,dword ptr [EDX]
00418f92  898788000000              MOV dword ptr [EDI + 0x88],EAX
00418f98  e9fdfdffff                JMP LAB_00418d9a
LAB_00418f9d:
00418f9d  83f8ff                    CMP EAX,-0x1
00418fa0  0f8536010000              JNZ LAB_004190dc
00418fa6  8b02                      MOV EAX,dword ptr [EDX]
00418fa8  8bb868030000              MOV EDI,dword ptr [EAX + 0x368]
00418fae  8bbff4060000              MOV EDI,dword ptr [EDI + 0x6f4]
00418fb4  89b824030000              MOV dword ptr [EAX + 0x324],EDI
00418fba  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418fc1  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418fc7  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
00418fcd  8b3a                      MOV EDI,dword ptr [EDX]
00418fcf  89873c030000              MOV dword ptr [EDI + 0x33c],EAX
00418fd5  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00418fdc  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
00418fe2  8b3a                      MOV EDI,dword ptr [EDX]
00418fe4  898768030000              MOV dword ptr [EDI + 0x368],EAX
00418fea  8b02                      MOV EAX,dword ptr [EDX]
00418fec  c7407000000000            MOV dword ptr [EAX + 0x70],0x0
00418ff3  8d6905                    LEA EBP,[ECX + 0x5]
00418ff6  8d8198010000              LEA EAX,[ECX + 0x198]
00418ffc  c744241850000000          MOV dword ptr [ESP + local_4],0x50
LAB_00419004:
00419004  807dff00                  CMP byte ptr [EBP + -0x1],0x0
00419008  7422                      JZ LAB_0041902c
0041900a  8b78fc                    MOV EDI,dword ptr [EAX + -0x4]
0041900d  399ff4020000              CMP dword ptr [EDI + 0x2f4],EBX
00419013  7517                      JNZ LAB_0041902c
00419015  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
0041901c  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00419022  899f68030000              MOV dword ptr [EDI + 0x368],EBX
00419028  8b5c2414                  MOV EBX,dword ptr [ESP + local_8]
LAB_0041902c:
0041902c  807d0000                  CMP byte ptr [EBP],0x0
00419030  7421                      JZ LAB_00419053
00419032  8b38                      MOV EDI,dword ptr [EAX]
00419034  399ff4020000              CMP dword ptr [EDI + 0x2f4],EBX
0041903a  7517                      JNZ LAB_00419053
0041903c  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
00419043  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00419049  899f68030000              MOV dword ptr [EDI + 0x368],EBX
0041904f  8b5c2414                  MOV EBX,dword ptr [ESP + local_8]
LAB_00419053:
00419053  807d0100                  CMP byte ptr [EBP + 0x1],0x0
00419057  7422                      JZ LAB_0041907b
00419059  8b7804                    MOV EDI,dword ptr [EAX + 0x4]
0041905c  399ff4020000              CMP dword ptr [EDI + 0x2f4],EBX
00419062  7517                      JNZ LAB_0041907b
00419064  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
0041906b  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00419071  899f68030000              MOV dword ptr [EDI + 0x368],EBX
00419077  8b5c2414                  MOV EBX,dword ptr [ESP + local_8]
LAB_0041907b:
0041907b  807d0200                  CMP byte ptr [EBP + 0x2],0x0
0041907f  7422                      JZ LAB_004190a3
00419081  8b7808                    MOV EDI,dword ptr [EAX + 0x8]
00419084  399ff4020000              CMP dword ptr [EDI + 0x2f4],EBX
0041908a  7517                      JNZ LAB_004190a3
0041908c  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
00419093  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
00419099  899f68030000              MOV dword ptr [EDI + 0x368],EBX
0041909f  8b5c2414                  MOV EBX,dword ptr [ESP + local_8]
LAB_004190a3:
004190a3  807d0300                  CMP byte ptr [EBP + 0x3],0x0
004190a7  7422                      JZ LAB_004190cb
004190a9  8b780c                    MOV EDI,dword ptr [EAX + 0xc]
004190ac  399ff4020000              CMP dword ptr [EDI + 0x2f4],EBX
004190b2  7517                      JNZ LAB_004190cb
004190b4  8b9cb194010000            MOV EBX,dword ptr [ECX + ESI*0x4 + 0x194]
004190bb  8b9b68030000              MOV EBX,dword ptr [EBX + 0x368]
004190c1  899f68030000              MOV dword ptr [EDI + 0x368],EBX
004190c7  8b5c2414                  MOV EBX,dword ptr [ESP + local_8]
LAB_004190cb:
004190cb  83c014                    ADD EAX,0x14
004190ce  83c505                    ADD EBP,0x5
004190d1  836c241801                SUB dword ptr [ESP + local_4],0x1
004190d6  0f8528ffffff              JNZ LAB_00419004
LAB_004190dc:
004190dc  8b02                      MOV EAX,dword ptr [EDX]
004190de  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
004190e1  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
004190e7  69ff78010000              IMUL EDI,EDI,0x178
004190ed  8b4014                    MOV EAX,dword ptr [EAX + 0x14]
004190f0  2b842ff8070000            SUB EAX,dword ptr [EDI + EBP*0x1 + 0x7f8]
004190f7  8b7c2410                  MOV EDI,dword ptr [ESP + local_c]
004190fb  034708                    ADD EAX,dword ptr [EDI + 0x8]
004190fe  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00419105  894714                    MOV dword ptr [EDI + 0x14],EAX
00419108  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
0041910f  db4014                    FILD dword ptr [EAX + 0x14]
00419112  dd5860                    FSTP double ptr [EAX + 0x60]
00419115  8b02                      MOV EAX,dword ptr [EDX]
00419117  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
0041911a  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
00419120  69ff78010000              IMUL EDI,EDI,0x178
00419126  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
0041912d  751d                      JNZ LAB_0041914c
0041912f  8b4010                    MOV EAX,dword ptr [EAX + 0x10]
00419132  2b842ff4070000            SUB EAX,dword ptr [EDI + EBP*0x1 + 0x7f4]
00419139  8b7c2410                  MOV EDI,dword ptr [ESP + local_c]
0041913d  034704                    ADD EAX,dword ptr [EDI + 0x4]
00419140  8bbcb194010000            MOV EDI,dword ptr [ECX + ESI*0x4 + 0x194]
00419147  894710                    MOV dword ptr [EDI + 0x10],EAX
0041914a  eb1b                      JMP LAB_00419167
LAB_0041914c:
0041914c  8bbc2ff4070000            MOV EDI,dword ptr [EDI + EBP*0x1 + 0x7f4]
00419153  8b6c2410                  MOV EBP,dword ptr [ESP + local_c]
00419157  2b7d04                    SUB EDI,dword ptr [EBP + 0x4]
0041915a  037810                    ADD EDI,dword ptr [EAX + 0x10]
0041915d  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00419164  897810                    MOV dword ptr [EAX + 0x10],EDI
LAB_00419167:
00419167  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
0041916e  db4010                    FILD dword ptr [EAX + 0x10]
00419171  dd5858                    FSTP double ptr [EAX + 0x58]
00419174  8b02                      MOV EAX,dword ptr [EDX]
00419176  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00419179  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0041917f  69ff78010000              IMUL EDI,EDI,0x178
00419185  8bbc2fb4070000            MOV EDI,dword ptr [EDI + EBP*0x1 + 0x7b4]
0041918c  897870                    MOV dword ptr [EAX + 0x70],EDI
0041918f  8b02                      MOV EAX,dword ptr [EDX]
00419191  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00419194  89787c                    MOV dword ptr [EAX + 0x7c],EDI
00419197  8b02                      MOV EAX,dword ptr [EDX]
00419199  c7808800000000000000      MOV dword ptr [EAX + 0x88],0x0
004191a3  8b02                      MOV EAX,dword ptr [EDX]
004191a5  80b88000000000            CMP byte ptr [EAX + 0x80],0x0
004191ac  8b442410                  MOV EAX,dword ptr [ESP + local_c]
004191b0  7505                      JNZ LAB_004191b7
004191b2  db4024                    FILD dword ptr [EAX + 0x24]
004191b5  eb0d                      JMP LAB_004191c4
LAB_004191b7:
004191b7  8b4024                    MOV EAX,dword ptr [EAX + 0x24]
004191ba  f7d8                      NEG EAX
004191bc  89442418                  MOV dword ptr [ESP + local_4],EAX
004191c0  db442418                  FILD dword ptr [ESP + local_4]
LAB_004191c4:
004191c4  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004191cb  8b6c2410                  MOV EBP,dword ptr [ESP + local_c]
004191cf  dd5840                    FSTP double ptr [EAX + 0x40]
004191d2  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004191d9  8b7d14                    MOV EDI,dword ptr [EBP + 0x14]
004191dc  897870                    MOV dword ptr [EAX + 0x70],EDI
004191df  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004191e6  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
004191e9  89787c                    MOV dword ptr [EAX + 0x7c],EDI
004191ec  db4528                    FILD dword ptr [EBP + 0x28]
004191ef  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
004191f6  dd5848                    FSTP double ptr [EAX + 0x48]
004191f9  8b3a                      MOV EDI,dword ptr [EDX]
004191fb  8a87cd000000              MOV AL,byte ptr [EDI + 0xcd]
00419201  84c0                      TEST AL,AL
00419203  741c                      JZ LAB_00419221
00419205  80bfce00000000            CMP byte ptr [EDI + 0xce],0x0
0041920c  750f                      JNZ LAB_0041921d
0041920e  8b4540                    MOV EAX,dword ptr [EBP + 0x40]
00419211  f7d8                      NEG EAX
00419213  89442418                  MOV dword ptr [ESP + local_4],EAX
00419217  db442418                  FILD dword ptr [ESP + local_4]
0041921b  eb10                      JMP LAB_0041922d
LAB_0041921d:
0041921d  84c0                      TEST AL,AL
0041921f  7516                      JNZ LAB_00419237
LAB_00419221:
00419221  80bfce00000000            CMP byte ptr [EDI + 0xce],0x0
00419228  740d                      JZ LAB_00419237
0041922a  db4540                    FILD dword ptr [EBP + 0x40]
LAB_0041922d:
0041922d  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00419234  dd5850                    FSTP double ptr [EAX + 0x50]
LAB_00419237:
00419237  8b7c2410                  MOV EDI,dword ptr [ESP + local_c]
0041923b  837f3401                  CMP dword ptr [EDI + 0x34],0x1
0041923f  753f                      JNZ LAB_00419280
00419241  8b02                      MOV EAX,dword ptr [EDX]
00419243  83b88800000002            CMP dword ptr [EAX + 0x88],0x2
0041924a  7534                      JNZ LAB_00419280
0041924c  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
00419253  7410                      JZ LAB_00419265
00419255  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
0041925c  7507                      JNZ LAB_00419265
0041925e  c6808000000000            MOV byte ptr [EAX + 0x80],0x0
LAB_00419265:
00419265  8b02                      MOV EAX,dword ptr [EDX]
00419267  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
0041926e  7510                      JNZ LAB_00419280
00419270  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
00419277  7407                      JZ LAB_00419280
00419279  c6808000000001            MOV byte ptr [EAX + 0x80],0x1
LAB_00419280:
00419280  837f34ff                  CMP dword ptr [EDI + 0x34],-0x1
00419284  0f85c4000000              JNZ LAB_0041934e
0041928a  8b02                      MOV EAX,dword ptr [EDX]
0041928c  83b88800000002            CMP dword ptr [EAX + 0x88],0x2
00419293  0f85b5000000              JNZ LAB_0041934e
00419299  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
004192a0  7410                      JZ LAB_004192b2
004192a2  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
004192a9  7507                      JNZ LAB_004192b2
004192ab  c6808000000001            MOV byte ptr [EAX + 0x80],0x1
LAB_004192b2:
004192b2  8b02                      MOV EAX,dword ptr [EDX]
004192b4  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
004192bb  0f858d000000              JNZ LAB_0041934e
004192c1  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
004192c8  0f8480000000              JZ LAB_0041934e
004192ce  c6808000000000            MOV byte ptr [EAX + 0x80],0x0
004192d5  eb77                      JMP LAB_0041934e
LAB_004192d7:
004192d7  8b02                      MOV EAX,dword ptr [EDX]
004192d9  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
004192dc  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
004192e2  69ff78010000              IMUL EDI,EDI,0x178
004192e8  83bc072c08000002          CMP dword ptr [EDI + EAX*0x1 + 0x82c],0x2
004192f0  755c                      JNZ LAB_0041934e
004192f2  8b02                      MOV EAX,dword ptr [EDX]
004192f4  8b8090000000              MOV EAX,dword ptr [EAX + 0x90]
004192fa  8bbc8194010000            MOV EDI,dword ptr [ECX + EAX*0x4 + 0x194]
00419301  399f8c000000              CMP dword ptr [EDI + 0x8c],EBX
00419307  7522                      JNZ LAB_0041932b
00419309  8bf0                      MOV ESI,EAX
0041930b  8b84b194010000            MOV EAX,dword ptr [ECX + ESI*0x4 + 0x194]
00419312  8b7870                    MOV EDI,dword ptr [EAX + 0x70]
00419315  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041931b  69ff78010000              IMUL EDI,EDI,0x178
00419321  83bc072c08000001          CMP dword ptr [EDI + EAX*0x1 + 0x82c],0x1
00419329  7423                      JZ LAB_0041934e
LAB_0041932b:
0041932b  8b02                      MOV EAX,dword ptr [EDX]
0041932d  d9ca                      FXCH ST2
0041932f  c74070d4000000            MOV dword ptr [EAX + 0x70],0xd4
00419336  8b02                      MOV EAX,dword ptr [EDX]
00419338  dd5048                    FST double ptr [EAX + 0x48]
0041933b  8b02                      MOV EAX,dword ptr [EDX]
0041933d  d9ca                      FXCH ST2
0041933f  dc5060                    FCOM double ptr [EAX + 0x60]
00419342  dfe0                      FNSTSW AX
00419344  f6c405                    TEST AH,0x5
00419347  7a05                      JP LAB_0041934e
00419349  8b02                      MOV EAX,dword ptr [EDX]
0041934b  dd5060                    FST double ptr [EAX + 0x60]
LAB_0041934e:
0041934e  83c301                    ADD EBX,0x1
00419351  83c204                    ADD EDX,0x4
00419354  81fb90010000              CMP EBX,0x190
0041935a  895c2414                  MOV dword ptr [ESP + local_8],EBX
0041935e  0f8cfbf8ffff              JL LAB_00418c5f
00419364  ddda                      FSTP ST2
00419366  5f                        POP EDI
00419367  ddd9                      FSTP ST1
00419369  5e                        POP ESI
0041936a  ddd9                      FSTP ST1
0041936c  5d                        POP EBP
0041936d  ddd8                      FSTP ST0
0041936f  5b                        POP EBX
00419370  83c40c                    ADD ESP,0xc
00419373  c3                        RET
