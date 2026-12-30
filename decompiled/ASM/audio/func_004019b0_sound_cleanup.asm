; Function: sound_cleanup (FUN_004019b0)
; Entry: 0x004019b0
; Size: 119 bytes

FUN_004019b0:
004019b0  a1ccee4400                MOV EAX,[DAT_0044eecc]  ; DAT_0044eecc
004019b5  85c0                      TEST EAX,EAX
004019b7  746d                      JZ LAB_00401a26
004019b9  56                        PUSH ESI
004019ba  33f6                      XOR ESI,ESI
004019bc  393538844500              CMP dword ptr [DAT_00458438],ESI  ; DAT_00458438
004019c2  7e1f                      JLE LAB_004019e3
LAB_004019c4:
004019c4  8b04b548294500            MOV EAX,dword ptr [ESI*0x4 + DAT_00452948]  ; DAT_00452948, DAT_0045294c
004019cb  8b08                      MOV ECX,dword ptr [EAX]
004019cd  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
004019d0  50                        PUSH EAX
004019d1  ffd2                      CALL EDX
004019d3  83c601                    ADD ESI,0x1
004019d6  3b3538844500              CMP ESI,dword ptr [DAT_00458438]  ; DAT_00458438
004019dc  7ce6                      JL LAB_004019c4
004019de  a1ccee4400                MOV EAX,[DAT_0044eecc]  ; DAT_0044eecc
LAB_004019e3:
004019e3  33f6                      XOR ESI,ESI
004019e5  39353c844500              CMP dword ptr [DAT_0045843c],ESI  ; DAT_0045843c
004019eb  7e22                      JLE LAB_00401a0f
004019ed  8d4900                    LEA ECX,[ECX]
LAB_004019f0:
004019f0  8b04b5b01d4500            MOV EAX,dword ptr [ESI*0x4 + DAT_00451db0]  ; DAT_00451db0, DAT_00451db4
004019f7  8b08                      MOV ECX,dword ptr [EAX]
004019f9  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
004019fc  50                        PUSH EAX
004019fd  ffd2                      CALL EDX
004019ff  83c601                    ADD ESI,0x1
00401a02  3b353c844500              CMP ESI,dword ptr [DAT_0045843c]  ; DAT_0045843c
00401a08  7ce6                      JL LAB_004019f0
00401a0a  a1ccee4400                MOV EAX,[DAT_0044eecc]  ; DAT_0044eecc
LAB_00401a0f:
00401a0f  85c0                      TEST EAX,EAX
00401a11  5e                        POP ESI
00401a12  7412                      JZ LAB_00401a26
00401a14  8b08                      MOV ECX,dword ptr [EAX]
00401a16  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
00401a19  50                        PUSH EAX
00401a1a  ffd2                      CALL EDX
00401a1c  c705ccee440000000000      MOV dword ptr [DAT_0044eecc],0x0  ; DAT_0044eecc
LAB_00401a26:
00401a26  c3                        RET
