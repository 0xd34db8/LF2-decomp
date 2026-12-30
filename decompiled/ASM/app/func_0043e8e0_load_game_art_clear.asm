; Function: load_game_art_clear (FUN_0043e8e0)
; Entry: 0x0043e8e0
; Size: 85 bytes

FUN_0043e8e0:
0043e8e0  83ec20                    SUB ESP,0x20
0043e8e3  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
0043e8e8  8d1424                    LEA EDX,[ESP]
0043e8eb  c7042420000000            MOV dword ptr [ESP],0x20
0043e8f2  8b08                      MOV ECX,dword ptr [EAX]
0043e8f4  52                        PUSH EDX
0043e8f5  50                        PUSH EAX
0043e8f6  8b4154                    MOV EAX,dword ptr [ECX + 0x54]
0043e8f9  ffd0                      CALL EAX
0043e8fb  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0043e901  6a00                      PUSH 0x0
0043e903  51                        PUSH ECX
0043e904  e84729fcff                CALL FUN_00401250  ; FUN_00401250
0043e909  83c408                    ADD ESP,0x8
0043e90c  85c0                      TEST EAX,EAX
0043e90e  7d11                      JGE LAB_0043e921
0043e910  689ca14400                PUSH s_UpdateFrame:_Couldn't_fill_back_b_0044a19c  ; s_UpdateFrame:_Couldn't_fill_back_b_0044a19c, str="UpdateFrame: Couldn't fill back buffer.\n"
0043e915  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043e91b  33c0                      XOR EAX,EAX
0043e91d  83c420                    ADD ESP,0x20
0043e920  c3                        RET
LAB_0043e921:
0043e921  6880a14400                PUSH s_LoadGameArt:_Art_loaded._0044a180  ; s_LoadGameArt:_Art_loaded._0044a180, str="LoadGameArt: Art loaded.\n"
0043e926  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043e92c  b801000000                MOV EAX,0x1
0043e931  83c420                    ADD ESP,0x20
0043e934  c3                        RET
