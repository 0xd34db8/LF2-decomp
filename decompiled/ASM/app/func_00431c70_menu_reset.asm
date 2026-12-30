; Function: menu_reset (FUN_00431c70)
; Entry: 0x00431c70
; Size: 152 bytes

FUN_00431c70:
00431c70  33d2                      XOR EDX,EDX
00431c72  56                        PUSH ESI
00431c73  8915bc134500              MOV dword ptr [DAT_004513bc],EDX  ; DAT_004513bc
00431c79  8915b8134500              MOV dword ptr [DAT_004513b8],EDX  ; DAT_004513b8
00431c7f  8915b4134500              MOV dword ptr [DAT_004513b4],EDX  ; DAT_004513b4
00431c85  8915b0134500              MOV dword ptr [DAT_004513b0],EDX  ; DAT_004513b0
00431c8b  8915ac134500              MOV dword ptr [DAT_004513ac],EDX  ; DAT_004513ac
00431c91  8915a8134500              MOV dword ptr [DAT_004513a8],EDX  ; DAT_004513a8
00431c97  8915a4134500              MOV dword ptr [DAT_004513a4],EDX  ; DAT_004513a4
00431c9d  be20134500                MOV ESI,DAT_00451320  ; DAT_00451320
00431ca2  8d8194010000              LEA EAX,[ECX + 0x194]
00431ca8  eb06                      JMP LAB_00431cb0
LAB_00431cb0:
00431cb0  8916                      MOV dword ptr [ESI],EDX  ; DAT_00451320, DAT_00451324
00431cb2  8b08                      MOV ECX,dword ptr [EAX]
00431cb4  8891d3000000              MOV byte ptr [ECX + 0xd3],DL
00431cba  8b08                      MOV ECX,dword ptr [EAX]
00431cbc  8891d2000000              MOV byte ptr [ECX + 0xd2],DL
00431cc2  8b08                      MOV ECX,dword ptr [EAX]
00431cc4  8891d1000000              MOV byte ptr [ECX + 0xd1],DL
00431cca  8b08                      MOV ECX,dword ptr [EAX]
00431ccc  8891cf000000              MOV byte ptr [ECX + 0xcf],DL
00431cd2  8b08                      MOV ECX,dword ptr [EAX]
00431cd4  8891d0000000              MOV byte ptr [ECX + 0xd0],DL
00431cda  8b08                      MOV ECX,dword ptr [EAX]
00431cdc  8891ce000000              MOV byte ptr [ECX + 0xce],DL
00431ce2  8b08                      MOV ECX,dword ptr [EAX]
00431ce4  83c604                    ADD ESI,0x4
00431ce7  83c004                    ADD EAX,0x4
00431cea  81fe40134500              CMP ESI,DAT_00451340  ; DAT_00451340
00431cf0  8891cd000000              MOV byte ptr [ECX + 0xcd],DL
00431cf6  7cb8                      JL LAB_00431cb0
00431cf8  682c010000                PUSH 0x12c
00431cfd  6a75                      PUSH 0x75
00431cff  6878534500                PUSH DAT_00455378  ; DAT_00455378
00431d04  e897330100                CALL memset  ; memset
00431d09  83c40c                    ADD ESP,0xc
00431d0c  5e                        POP ESI
00431d0d  c3                        RET
