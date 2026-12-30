; Function: render_hud_bars (FUN_0041ae60)
; Entry: 0x0041ae60
; Size: 720 bytes

FUN_0041ae60:
0041ae60  83ec08                    SUB ESP,0x8
0041ae63  53                        PUSH EBX
0041ae64  55                        PUSH EBP
0041ae65  56                        PUSH ESI
0041ae66  33f6                      XOR ESI,ESI
0041ae68  57                        PUSH EDI
0041ae69  8bf9                      MOV EDI,ECX
0041ae6b  89742410                  MOV dword ptr [ESP + local_8],ESI
0041ae6f  90                        NOP
LAB_0041ae70:
0041ae70  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041ae75  8b0da8114500              MOV ECX,dword ptr [DAT_004511a8]  ; DAT_004511a8
0041ae7b  8bee                      MOV EBP,ESI
0041ae7d  c1ed02                    SHR EBP,0x2
0041ae80  8bde                      MOV EBX,ESI
0041ae82  6bed36                    IMUL EBP,EBP,0x36
0041ae85  50                        PUSH EAX
0041ae86  83e303                    AND EBX,0x3
0041ae89  69dbc6000000              IMUL EBX,EBX,0xc6
0041ae8f  6a00                      PUSH 0x0
0041ae91  6a00                      PUSH 0x0
0041ae93  6aff                      PUSH -0x1
0041ae95  55                        PUSH EBP
0041ae96  53                        PUSH EBX
0041ae97  895c242c                  MOV dword ptr [ESP + local_4],EBX
0041ae9b  e870410200                CALL FUN_0043f010  ; FUN_0043f010
0041aea0  807c370400                CMP byte ptr [EDI + ESI*0x1 + 0x4],0x0
0041aea5  8d460a                    LEA EAX,[ESI + 0xa]
0041aea8  7408                      JZ LAB_0041aeb2
0041aeaa  8bc6                      MOV EAX,ESI
0041aeac  03f6                      ADD ESI,ESI
0041aeae  03f6                      ADD ESI,ESI
0041aeb0  eb12                      JMP LAB_0041aec4
LAB_0041aeb2:
0041aeb2  807c3e0e00                CMP byte ptr [ESI + EDI*0x1 + 0xe],0x0
0041aeb7  0f8459020000              JZ LAB_0041b116
0041aebd  8d34b528000000            LEA ESI,[ESI*0x4 + 0x28]
LAB_0041aec4:
0041aec4  83f8ff                    CMP EAX,-0x1
0041aec7  0f8445020000              JZ LAB_0041b112
0041aecd  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041aed3  51                        PUSH ECX
0041aed4  8b8c3e94010000            MOV ECX,dword ptr [ESI + EDI*0x1 + 0x194]
0041aedb  6a00                      PUSH 0x0
0041aedd  6a00                      PUSH 0x0
0041aedf  6aff                      PUSH -0x1
0041aee1  8d5507                    LEA EDX,[EBP + 0x7]
0041aee4  52                        PUSH EDX
0041aee5  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0041aeeb  8b8a28070000              MOV ECX,dword ptr [EDX + 0x728]
0041aef1  8d4309                    LEA EAX,[EBX + 0x9]
0041aef4  50                        PUSH EAX
0041aef5  e816410200                CALL FUN_0043f010  ; FUN_0043f010
0041aefa  8b843e94010000            MOV EAX,dword ptr [ESI + EDI*0x1 + 0x194]
0041af01  83b8fc02000000            CMP dword ptr [EAX + 0x2fc],0x0
0041af08  0f8e79010000              JLE LAB_0041b087
0041af0e  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041af14  8b943e94010000            MOV EDX,dword ptr [ESI + EDI*0x1 + 0x194]
0041af1b  51                        PUSH ECX
0041af1c  8d4510                    LEA EAX,[EBP + 0x10]
0041af1f  50                        PUSH EAX
0041af20  8b8200030000              MOV EAX,dword ptr [EDX + 0x300]
0041af26  8bc8                      MOV ECX,EAX
0041af28  c1e105                    SHL ECX,0x5
0041af2b  2bc8                      SUB ECX,EAX
0041af2d  b8d34d6210                MOV EAX,0x10624dd3
0041af32  f7e9                      IMUL ECX
0041af34  8b0d7cfd4400              MOV ECX,dword ptr [DAT_0044fd7c]  ; DAT_0044fd7c
0041af3a  c1fa03                    SAR EDX,0x3
0041af3d  8bc2                      MOV EAX,EDX
0041af3f  83c339                    ADD EBX,0x39
0041af42  53                        PUSH EBX
0041af43  6a0a                      PUSH 0xa
0041af45  c1e81f                    SHR EAX,0x1f
0041af48  03c2                      ADD EAX,EDX
0041af4a  50                        PUSH EAX
0041af4b  6a1e                      PUSH 0x1e
0041af4d  6a00                      PUSH 0x0
0041af4f  e8bc430200                CALL FUN_0043f310  ; FUN_0043f310
0041af54  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041af5a  8b943e94010000            MOV EDX,dword ptr [ESI + EDI*0x1 + 0x194]
0041af61  51                        PUSH ECX
0041af62  8d4510                    LEA EAX,[EBP + 0x10]
0041af65  50                        PUSH EAX
0041af66  8b82fc020000              MOV EAX,dword ptr [EDX + 0x2fc]
0041af6c  8bc8                      MOV ECX,EAX
0041af6e  c1e105                    SHL ECX,0x5
0041af71  2bc8                      SUB ECX,EAX
0041af73  b8d34d6210                MOV EAX,0x10624dd3
0041af78  f7e9                      IMUL ECX
0041af7a  8b0d7cfd4400              MOV ECX,dword ptr [DAT_0044fd7c]  ; DAT_0044fd7c
0041af80  c1fa03                    SAR EDX,0x3
0041af83  53                        PUSH EBX
0041af84  8bc2                      MOV EAX,EDX
0041af86  6a0a                      PUSH 0xa
0041af88  c1e81f                    SHR EAX,0x1f
0041af8b  03c2                      ADD EAX,EDX
0041af8d  50                        PUSH EAX
0041af8e  6a14                      PUSH 0x14
0041af90  6a00                      PUSH 0x0
0041af92  e879430200                CALL FUN_0043f310  ; FUN_0043f310
0041af97  8b8c3e94010000            MOV ECX,dword ptr [ESI + EDI*0x1 + 0x194]
0041af9e  8b89e0000000              MOV ECX,dword ptr [ECX + 0xe0]
0041afa4  b8d34d6210                MOV EAX,0x10624dd3
0041afa9  f7e9                      IMUL ECX
0041afab  c1fa06                    SAR EDX,0x6
0041afae  8bc2                      MOV EAX,EDX
0041afb0  c1e81f                    SHR EAX,0x1f
0041afb3  03c2                      ADD EAX,EDX
0041afb5  83f801                    CMP EAX,0x1
0041afb8  7410                      JZ LAB_0041afca
0041afba  8b8c3e94010000            MOV ECX,dword ptr [ESI + EDI*0x1 + 0x194]
0041afc1  83b9e400000000            CMP dword ptr [ECX + 0xe4],0x0
0041afc8  7e57                      JLE LAB_0041b021
LAB_0041afca:
0041afca  8b15d00b4500              MOV EDX,dword ptr [DAT_00450bd0]  ; DAT_00450bd0
0041afd0  81e201000080              AND EDX,0x80000001
0041afd6  7905                      JNS LAB_0041afdd
0041afd8  4a                        DEC EDX
0041afd9  83cafe                    OR EDX,0xfffffffe
0041afdc  42                        INC EDX
LAB_0041afdd:
0041afdd  7542                      JNZ LAB_0041b021
0041afdf  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041afe4  8b8c3e94010000            MOV ECX,dword ptr [ESI + EDI*0x1 + 0x194]
0041afeb  50                        PUSH EAX
0041afec  8d4510                    LEA EAX,[EBP + 0x10]
0041afef  50                        PUSH EAX
0041aff0  8b81fc020000              MOV EAX,dword ptr [ECX + 0x2fc]
0041aff6  8bc8                      MOV ECX,EAX
0041aff8  c1e105                    SHL ECX,0x5
0041affb  2bc8                      SUB ECX,EAX
0041affd  b8d34d6210                MOV EAX,0x10624dd3
0041b002  f7e9                      IMUL ECX
0041b004  8b0d7cfd4400              MOV ECX,dword ptr [DAT_0044fd7c]  ; DAT_0044fd7c
0041b00a  c1fa03                    SAR EDX,0x3
0041b00d  53                        PUSH EBX
0041b00e  8bc2                      MOV EAX,EDX
0041b010  6a0a                      PUSH 0xa
0041b012  c1e81f                    SHR EAX,0x1f
0041b015  03c2                      ADD EAX,EDX
0041b017  50                        PUSH EAX
0041b018  6a28                      PUSH 0x28
0041b01a  6a00                      PUSH 0x0
0041b01c  e8ef420200                CALL FUN_0043f310  ; FUN_0043f310
LAB_0041b021:
0041b021  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041b027  51                        PUSH ECX
0041b028  8b0d7cfd4400              MOV ECX,dword ptr [DAT_0044fd7c]  ; DAT_0044fd7c
0041b02e  8d4524                    LEA EAX,[EBP + 0x24]
0041b031  50                        PUSH EAX
0041b032  53                        PUSH EBX
0041b033  6a0a                      PUSH 0xa
0041b035  6a7c                      PUSH 0x7c
0041b037  6a0a                      PUSH 0xa
0041b039  6a00                      PUSH 0x0
0041b03b  e8d0420200                CALL FUN_0043f310  ; FUN_0043f310
0041b040  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041b046  52                        PUSH EDX
0041b047  8d4524                    LEA EAX,[EBP + 0x24]
0041b04a  50                        PUSH EAX
0041b04b  8b843e94010000            MOV EAX,dword ptr [ESI + EDI*0x1 + 0x194]
0041b052  8b8008030000              MOV EAX,dword ptr [EAX + 0x308]
0041b058  8bc8                      MOV ECX,EAX
0041b05a  c1e105                    SHL ECX,0x5
0041b05d  2bc8                      SUB ECX,EAX
0041b05f  b8d34d6210                MOV EAX,0x10624dd3
0041b064  f7e9                      IMUL ECX
0041b066  c1fa03                    SAR EDX,0x3
0041b069  53                        PUSH EBX
0041b06a  8bca                      MOV ECX,EDX
0041b06c  c1e91f                    SHR ECX,0x1f
0041b06f  6a0a                      PUSH 0xa
0041b071  03ca                      ADD ECX,EDX
0041b073  51                        PUSH ECX
0041b074  8b0d7cfd4400              MOV ECX,dword ptr [DAT_0044fd7c]  ; DAT_0044fd7c
0041b07a  6a00                      PUSH 0x0
0041b07c  6a00                      PUSH 0x0
0041b07e  e88d420200                CALL FUN_0043f310  ; FUN_0043f310
0041b083  8b5c2414                  MOV EBX,dword ptr [ESP + local_4]
LAB_0041b087:
0041b087  8b943e94010000            MOV EDX,dword ptr [ESI + EDI*0x1 + 0x194]
0041b08e  83c305                    ADD EBX,0x5
0041b091  83ba6403000001            CMP dword ptr [EDX + 0x364],0x1
0041b098  750e                      JNZ LAB_0041b0a8
0041b09a  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041b09f  8b0d88f84400              MOV ECX,dword ptr [DAT_0044f888]  ; DAT_0044f888
0041b0a5  50                        PUSH EAX
0041b0a6  eb5a                      JMP LAB_0041b102
LAB_0041b0a8:
0041b0a8  8bca                      MOV ECX,EDX
0041b0aa  83b96403000002            CMP dword ptr [ECX + 0x364],0x2
0041b0b1  750f                      JNZ LAB_0041b0c2
0041b0b3  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041b0b9  8b0dbcfc4400              MOV ECX,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
0041b0bf  52                        PUSH EDX
0041b0c0  eb40                      JMP LAB_0041b102
LAB_0041b0c2:
0041b0c2  8bc1                      MOV EAX,ECX
0041b0c4  83b86403000003            CMP dword ptr [EAX + 0x364],0x3
0041b0cb  750f                      JNZ LAB_0041b0dc
0041b0cd  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041b0d3  51                        PUSH ECX
0041b0d4  8b0d68fb4400              MOV ECX,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
0041b0da  eb26                      JMP LAB_0041b102
LAB_0041b0dc:
0041b0dc  8bd0                      MOV EDX,EAX
0041b0de  83ba6403000004            CMP dword ptr [EDX + 0x364],0x4
0041b0e5  750e                      JNZ LAB_0041b0f5
0041b0e7  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041b0ec  8b0df8fa4400              MOV ECX,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
0041b0f2  50                        PUSH EAX
0041b0f3  eb0d                      JMP LAB_0041b102
LAB_0041b0f5:
0041b0f5  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041b0fb  51                        PUSH ECX
0041b0fc  8b0df4fa4400              MOV ECX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
LAB_0041b102:
0041b102  6a00                      PUSH 0x0
0041b104  6a01                      PUSH 0x1
0041b106  68fe000000                PUSH 0xfe
0041b10b  55                        PUSH EBP
0041b10c  53                        PUSH EBX
0041b10d  e8fe3e0200                CALL FUN_0043f010  ; FUN_0043f010
LAB_0041b112:
0041b112  8b742410                  MOV ESI,dword ptr [ESP + local_8]
LAB_0041b116:
0041b116  83c601                    ADD ESI,0x1
0041b119  83fe08                    CMP ESI,0x8
0041b11c  89742410                  MOV dword ptr [ESP + local_8],ESI
0041b120  0f8c4afdffff              JL LAB_0041ae70
0041b126  5f                        POP EDI
0041b127  5e                        POP ESI
0041b128  5d                        POP EBP
0041b129  5b                        POP EBX
0041b12a  83c408                    ADD ESP,0x8
0041b12d  c20400                    RET 0x4
