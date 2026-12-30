; Function: load_bmp_surface (FUN_0043ee50)
; Entry: 0x0043ee50
; Size: 244 bytes

FUN_0043ee50:
0043ee50  81ecd4000000              SUB ESP,0xd4
0043ee56  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043ee5b  33c4                      XOR EAX,ESP
0043ee5d  898424d0000000            MOV dword ptr [ESP + local_4],EAX
0043ee64  8b8424dc000000            MOV EAX,dword ptr [ESP + Stack[0x8]]
0043ee6b  8d542408                  LEA EDX,[ESP + 0x8]
0043ee6f  56                        PUSH ESI
0043ee70  8bf1                      MOV ESI,ECX
0043ee72  c744240400000000          MOV dword ptr [ESP + local_d4],0x0
0043ee7a  c744240800000000          MOV dword ptr [ESP + local_d0],0x0
0043ee82  2bd0                      SUB EDX,EAX
LAB_0043ee84:
0043ee84  8a08                      MOV CL,byte ptr [EAX]
0043ee86  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
0043ee89  83c001                    ADD EAX,0x1
0043ee8c  84c9                      TEST CL,CL
0043ee8e  75f4                      JNZ LAB_0043ee84
0043ee90  8b9424dc000000            MOV EDX,dword ptr [ESP + Stack[0x4]]
0043ee97  57                        PUSH EDI
0043ee98  8d4608                    LEA EAX,[ESI + 0x8]
0043ee9b  50                        PUSH EAX
0043ee9c  a178754500                MOV EAX,[DAT_00457578]  ; DAT_00457578
0043eea1  8d4e04                    LEA ECX,[ESI + 0x4]
0043eea4  51                        PUSH ECX
0043eea5  6a00                      PUSH 0x0
0043eea7  52                        PUSH EDX
0043eea8  50                        PUSH EAX
0043eea9  33c0                      XOR EAX,EAX
0043eeab  33c9                      XOR ECX,ECX
0043eead  8d7c2424                  LEA EDI,[ESP + 0x24]
0043eeb1  e85afeffff                CALL FUN_0043ed10  ; FUN_0043ed10
0043eeb6  83c414                    ADD ESP,0x14
0043eeb9  85c0                      TEST EAX,EAX
0043eebb  8906                      MOV dword ptr [ESI],EAX
0043eebd  5f                        POP EDI
0043eebe  7528                      JNZ LAB_0043eee8
0043eec0  398424e4000000            CMP dword ptr [ESP + Stack[0xc]],EAX
0043eec7  7561                      JNZ LAB_0043ef2a
0043eec9  50                        PUSH EAX
0043eeca  8d4c2410                  LEA ECX,[ESP + 0x10]
0043eece  51                        PUSH ECX
0043eecf  6834a24400                PUSH s_Couldn't_create_art_surface._0044a234  ; s_Couldn't_create_art_surface._0044a234, str="Couldn't create art surface."
0043eed4  50                        PUSH EAX
0043eed5  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0043eedb  6814a24400                PUSH s_Couldn't_create_art_surface._0044a214  ; s_Couldn't_create_art_surface._0044a214, str="Couldn't create art surface.\n"
0043eee0  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043eee6  eb42                      JMP LAB_0043ef2a
LAB_0043eee8:
0043eee8  8b10                      MOV EDX,dword ptr [EAX]
0043eeea  8b5274                    MOV EDX,dword ptr [EDX + 0x74]
0043eeed  8d4c2404                  LEA ECX,[ESP + 0x4]
0043eef1  51                        PUSH ECX
0043eef2  6a08                      PUSH 0x8
0043eef4  50                        PUSH EAX
0043eef5  ffd2                      CALL EDX
0043eef7  85c0                      TEST EAX,EAX
0043eef9  7d2f                      JGE LAB_0043ef2a
0043eefb  6a00                      PUSH 0x0
0043eefd  6850784400                PUSH s_Error_00447850  ; s_Error_00447850, str="Error"
0043ef02  68f8a14400                PUSH s_Couldn't_set_the_color_key._0044a1f8  ; s_Couldn't_set_the_color_key._0044a1f8, str="Couldn't set the color key."
0043ef07  6a00                      PUSH 0x0
0043ef09  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0043ef0f  68d8a14400                PUSH s_Couldn't_set_the_color_key._0044a1d8  ; s_Couldn't_set_the_color_key._0044a1d8, str="Couldn't set the color key.\n"
0043ef14  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043ef1a  8b06                      MOV EAX,dword ptr [ESI]
0043ef1c  8b08                      MOV ECX,dword ptr [EAX]
0043ef1e  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0043ef21  50                        PUSH EAX
0043ef22  ffd2                      CALL EDX
0043ef24  c70600000000              MOV dword ptr [ESI],0x0
LAB_0043ef2a:
0043ef2a  8b8c24d4000000            MOV ECX,dword ptr [ESP + local_4]
0043ef31  8bc6                      MOV EAX,ESI
0043ef33  5e                        POP ESI
0043ef34  33cc                      XOR ECX,ESP
0043ef36  e877610000                CALL __security_check_cookie  ; __security_check_cookie
0043ef3b  81c4d4000000              ADD ESP,0xd4
0043ef41  c20c00                    RET 0xc
