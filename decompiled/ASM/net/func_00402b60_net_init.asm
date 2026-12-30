; Function: net_init (FUN_00402b60)
; Entry: 0x00402b60
; Size: 516 bytes

FUN_00402b60:
00402b60  81ec94020000              SUB ESP,0x294
00402b66  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00402b6b  33c4                      XOR EAX,ESP
00402b6d  89842490020000            MOV dword ptr [ESP + local_4],EAX
00402b74  53                        PUSH EBX
00402b75  8b9c249c020000            MOV EBX,dword ptr [ESP + Stack[0x4]]
00402b7c  8d442404                  LEA EAX,[ESP + 0x4]
00402b80  50                        PUSH EAX
00402b81  6801010000                PUSH 0x101
00402b86  e823c80300                CALL WSAStartup  ; WSAStartup
00402b8b  66817c24040101            CMP word ptr [ESP + local_294],0x101
00402b92  742c                      JZ LAB_00402bc0
00402b94  6a00                      PUSH 0x0
00402b96  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402b9b  6840784400                PUSH s_WSAStartup()_00447840  ; s_WSAStartup()_00447840, str="WSAStartup()"
00402ba0  6a00                      PUSH 0x0
00402ba2  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402ba8  33c0                      XOR EAX,EAX
00402baa  5b                        POP EBX
00402bab  8b8c2490020000            MOV ECX,dword ptr [ESP + local_4]
00402bb2  33cc                      XOR ECX,ESP
00402bb4  e8f9240400                CALL __security_check_cookie  ; __security_check_cookie
00402bb9  81c494020000              ADD ESP,0x294
00402bbf  c3                        RET
LAB_00402bc0:
00402bc0  6800010000                PUSH 0x100
00402bc5  8d8c2498010000            LEA ECX,[ESP + 0x198]
00402bcc  51                        PUSH ECX
00402bcd  e8d6c70300                CALL gethostname  ; gethostname
00402bd2  83f8ff                    CMP EAX,-0x1
00402bd5  752c                      JNZ LAB_00402c03
00402bd7  6a00                      PUSH 0x0
00402bd9  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402bde  6830784400                PUSH s_gethostname()_00447830  ; s_gethostname()_00447830, str="gethostname()"
00402be3  6a00                      PUSH 0x0
00402be5  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402beb  33c0                      XOR EAX,EAX
00402bed  5b                        POP EBX
00402bee  8b8c2490020000            MOV ECX,dword ptr [ESP + local_4]
00402bf5  33cc                      XOR ECX,ESP
00402bf7  e8b6240400                CALL __security_check_cookie  ; __security_check_cookie
00402bfc  81c494020000              ADD ESP,0x294
00402c02  c3                        RET
LAB_00402c03:
00402c03  8d942494010000            LEA EDX,[ESP + 0x194]
00402c0a  52                        PUSH EDX
00402c0b  e892c70300                CALL gethostbyname  ; gethostbyname
00402c10  85c0                      TEST EAX,EAX
00402c12  a3d4f24400                MOV [DAT_0044f2d4],EAX  ; DAT_0044f2d4
00402c17  752a                      JNZ LAB_00402c43
00402c19  50                        PUSH EAX
00402c1a  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402c1f  6820784400                PUSH s_gethostbyname()_00447820  ; s_gethostbyname()_00447820, str="gethostbyname()"
00402c24  50                        PUSH EAX
00402c25  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402c2b  33c0                      XOR EAX,EAX
00402c2d  5b                        POP EBX
00402c2e  8b8c2490020000            MOV ECX,dword ptr [ESP + local_4]
00402c35  33cc                      XOR ECX,ESP
00402c37  e876240400                CALL __security_check_cookie  ; __security_check_cookie
00402c3c  81c494020000              ADD ESP,0x294
00402c42  c3                        RET
LAB_00402c43:
00402c43  8b400c                    MOV EAX,dword ptr [EAX + 0xc]
00402c46  56                        PUSH ESI
00402c47  50                        PUSH EAX
00402c48  e883feffff                CALL FUN_00402ad0  ; FUN_00402ad0
00402c4d  8b0dd4f24400              MOV ECX,dword ptr [DAT_0044f2d4]  ; DAT_0044f2d4
00402c53  66c70560f244000200        MOV word ptr [DAT_0044f260],0x2  ; DAT_0044f260
00402c5c  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
00402c5f  8bf0                      MOV ESI,EAX
00402c61  8b04b2                    MOV EAX,dword ptr [EDX + ESI*0x4]
00402c64  8b08                      MOV ECX,dword ptr [EAX]
00402c66  83c404                    ADD ESP,0x4
00402c69  6888130000                PUSH 0x1388
00402c6e  890d64f24400              MOV dword ptr [DAT_0044f264],ECX  ; DAT_0044f264
00402c74  e817c70300                CALL htons  ; htons
00402c79  6a06                      PUSH 0x6
00402c7b  6a01                      PUSH 0x1
00402c7d  6a02                      PUSH 0x2
00402c7f  66a362f24400              MOV [DAT_0044f262],AX  ; DAT_0044f262
00402c85  c705b4f1440000000000      MOV dword ptr [DAT_0044f1b4],0x0  ; DAT_0044f1b4
00402c8f  c705b0f1440000000000      MOV dword ptr [DAT_0044f1b0],0x0  ; DAT_0044f1b0
00402c99  e8fec60300                CALL socket  ; socket
00402c9e  83f8ff                    CMP EAX,-0x1
00402ca1  a3b4f14400                MOV [DAT_0044f1b4],EAX  ; DAT_0044f1b4
00402ca6  752d                      JNZ LAB_00402cd5
00402ca8  6a00                      PUSH 0x0
00402caa  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402caf  6814784400                PUSH s_socket()_00447814  ; s_socket()_00447814, str="socket()"
00402cb4  6a00                      PUSH 0x0
00402cb6  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402cbc  5e                        POP ESI
00402cbd  33c0                      XOR EAX,EAX
00402cbf  5b                        POP EBX
00402cc0  8b8c2490020000            MOV ECX,dword ptr [ESP + local_4]
00402cc7  33cc                      XOR ECX,ESP
00402cc9  e8e4230400                CALL __security_check_cookie  ; __security_check_cookie
00402cce  81c494020000              ADD ESP,0x294
00402cd4  c3                        RET
LAB_00402cd5:
00402cd5  6a38                      PUSH 0x38
00402cd7  6801040000                PUSH 0x401
00402cdc  53                        PUSH EBX
00402cdd  50                        PUSH EAX
00402cde  e8b3c60300                CALL WSAAsyncSelect  ; WSAAsyncSelect
00402ce3  85c0                      TEST EAX,EAX
00402ce5  742d                      JZ LAB_00402d14
00402ce7  6a00                      PUSH 0x0
00402ce9  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
00402cee  6800784400                PUSH s_WSAAsyncSelect()_00447800  ; s_WSAAsyncSelect()_00447800, str="WSAAsyncSelect()"
00402cf3  6a00                      PUSH 0x0
00402cf5  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
00402cfb  5e                        POP ESI
00402cfc  33c0                      XOR EAX,EAX
00402cfe  5b                        POP EBX
00402cff  8b8c2490020000            MOV ECX,dword ptr [ESP + local_4]
00402d06  33cc                      XOR ECX,ESP
00402d08  e8a5230400                CALL __security_check_cookie  ; __security_check_cookie
00402d0d  81c494020000              ADD ESP,0x294
00402d13  c3                        RET
LAB_00402d14:
00402d14  8b15d4f24400              MOV EDX,dword ptr [DAT_0044f2d4]  ; DAT_0044f2d4
00402d1a  66c7058cf544000200        MOV word ptr [DAT_0044f58c],0x2  ; DAT_0044f58c
00402d23  8b420c                    MOV EAX,dword ptr [EDX + 0xc]
00402d26  8b0cb0                    MOV ECX,dword ptr [EAX + ESI*0x4]
00402d29  8b11                      MOV EDX,dword ptr [ECX]
00402d2b  6839300000                PUSH 0x3039
00402d30  891590f54400              MOV dword ptr [DAT_0044f590],EDX  ; DAT_0044f590
00402d36  e855c60300                CALL htons  ; htons
00402d3b  8b8c2498020000            MOV ECX,dword ptr [ESP + local_4]
00402d42  5e                        POP ESI
00402d43  5b                        POP EBX
00402d44  66a38ef54400              MOV [DAT_0044f58e],AX  ; DAT_0044f58e
00402d4a  33cc                      XOR ECX,ESP
00402d4c  c605aef1440000            MOV byte ptr [DAT_0044f1ae],0x0  ; DAT_0044f1ae
00402d53  b801000000                MOV EAX,0x1
00402d58  e855230400                CALL __security_check_cookie  ; __security_check_cookie
00402d5d  81c494020000              ADD ESP,0x294
00402d63  c3                        RET
