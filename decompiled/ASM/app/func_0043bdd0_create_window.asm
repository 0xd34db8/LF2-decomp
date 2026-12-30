; Function: create_window (FUN_0043bdd0)
; Entry: 0x0043bdd0
; Size: 234 bytes

FUN_0043bdd0:
0043bdd0  833d3084450000            CMP dword ptr [DAT_00458430],0x0  ; DAT_00458430
0043bdd7  a1c0544500                MOV EAX,[DAT_004554c0]  ; DAT_004554c0
0043bddc  7410                      JZ LAB_0043bdee
0043bdde  68d0b34300                PUSH FUN_0043b3d0  ; FUN_0043b3d0
0043bde3  50                        PUSH EAX
0043bde4  e8075efcff                CALL FUN_00401bf0  ; FUN_00401bf0
0043bde9  83c408                    ADD ESP,0x8
0043bdec  eb1c                      JMP LAB_0043be0a
LAB_0043bdee:
0043bdee  8b0d90d74400              MOV ECX,dword ptr [DAT_0044d790]  ; DAT_0044d790
0043bdf4  8b158cd74400              MOV EDX,dword ptr [DAT_0044d78c]  ; DAT_0044d78c
0043bdfa  51                        PUSH ECX
0043bdfb  52                        PUSH EDX
0043bdfc  68d0b34300                PUSH FUN_0043b3d0  ; FUN_0043b3d0
0043be01  50                        PUSH EAX
0043be02  e8f95cfcff                CALL FUN_00401b00  ; FUN_00401b00
0043be07  83c410                    ADD ESP,0x10
LAB_0043be0a:
0043be0a  85c0                      TEST EAX,EAX
0043be0c  a3f4464500                MOV [DAT_004546f4],EAX  ; DAT_004546f4
0043be11  7426                      JZ LAB_0043be39
0043be13  8b0d30844500              MOV ECX,dword ptr [DAT_00458430]  ; DAT_00458430
0043be19  51                        PUSH ECX
0043be1a  50                        PUSH EAX
0043be1b  6a00                      PUSH 0x0
0043be1d  6878754500                PUSH DAT_00457578  ; DAT_00457578
0043be22  e8d951fcff                CALL FUN_00401000  ; FUN_00401000
0043be27  83c410                    ADD ESP,0x10
0043be2a  85c0                      TEST EAX,EAX
0043be2c  7d0e                      JGE LAB_0043be3c
0043be2e  681c9f4400                PUSH s_DDStartup_failed._00449f1c  ; s_DDStartup_failed._00449f1c, str="DDStartup failed.\n"
0043be33  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
LAB_0043be39:
0043be39  33c0                      XOR EAX,EAX
0043be3b  c3                        RET
LAB_0043be3c:
0043be3c  833d3084450000            CMP dword ptr [DAT_00458430],0x0  ; DAT_00458430
0043be43  742d                      JZ LAB_0043be72
0043be45  8b1578754500              MOV EDX,dword ptr [DAT_00457578]  ; DAT_00457578
0043be4b  6808564500                PUSH DAT_00455608  ; DAT_00455608
0043be50  6834564500                PUSH DAT_00455634  ; DAT_00455634
0043be55  52                        PUSH EDX
0043be56  e8a554fcff                CALL FUN_00401300  ; FUN_00401300
0043be5b  83c40c                    ADD ESP,0xc
0043be5e  85c0                      TEST EAX,EAX
0043be60  7cd7                      JL LAB_0043be39
0043be62  c7054883450002000000      MOV dword ptr [DAT_00458348],0x2  ; DAT_00458348
0043be6c  b801000000                MOV EAX,0x1
0043be71  c3                        RET
LAB_0043be72:
0043be72  a1f4464500                MOV EAX,[DAT_004546f4]  ; DAT_004546f4
0043be77  8b0d78754500              MOV ECX,dword ptr [DAT_00457578]  ; DAT_00457578
0043be7d  50                        PUSH EAX
0043be7e  680c3e4500                PUSH DAT_00453e0c  ; DAT_00453e0c
0043be83  6884754500                PUSH DAT_00457584  ; DAT_00457584
0043be88  6808564500                PUSH DAT_00455608  ; DAT_00455608
0043be8d  6834564500                PUSH DAT_00455634  ; DAT_00455634
0043be92  51                        PUSH ECX
0043be93  e83853fcff                CALL FUN_004011d0  ; FUN_004011d0
0043be98  83c418                    ADD ESP,0x18
0043be9b  85c0                      TEST EAX,EAX
0043be9d  7c9a                      JL LAB_0043be39
0043be9f  33d2                      XOR EDX,EDX
0043bea1  39150c3e4500              CMP dword ptr [DAT_00453e0c],EDX  ; DAT_00453e0c
0043bea7  b801000000                MOV EAX,0x1
0043beac  0f94c2                    SETZ DL
0043beaf  8d541201                  LEA EDX,[EDX + EDX*0x1 + 0x1]
0043beb3  891548834500              MOV dword ptr [DAT_00458348],EDX  ; DAT_00458348
0043beb9  c3                        RET
