; Function: fkey_f4_exit (FUN_00416cd0)
; Entry: 0x00416cd0
; Size: 243 bytes

FUN_00416cd0:
00416cd0  56                        PUSH ESI
00416cd1  57                        PUSH EDI
00416cd2  8b7c240c                  MOV EDI,dword ptr [ESP + Stack[0x4]]
00416cd6  33f6                      XOR ESI,ESI
00416cd8  3937                      CMP dword ptr [EDI],ESI
00416cda  0f85e0000000              JNZ LAB_00416dc0
00416ce0  8b442410                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00416ce4  8935fc0b4500              MOV dword ptr [DAT_00450bfc],ESI  ; DAT_00450bfc
00416cea  893560fb4400              MOV dword ptr [DAT_0044fb60],ESI  ; DAT_0044fb60
00416cf0  8935b0fc4400              MOV dword ptr [DAT_0044fcb0],ESI  ; DAT_0044fcb0
00416cf6  89352c0c4500              MOV dword ptr [DAT_00450c2c],ESI  ; DAT_00450c2c
00416cfc  c7052cd0440001000000      MOV dword ptr [DAT_0044d02c],0x1  ; DAT_0044d02c
00416d06  833805                    CMP dword ptr [EAX],0x5
00416d09  742f                      JZ LAB_00416d3a
00416d0b  3935e40b4500              CMP dword ptr [DAT_00450be4],ESI  ; DAT_00450be4
00416d11  7427                      JZ LAB_00416d3a
00416d13  3935800b4500              CMP dword ptr [DAT_00450b80],ESI  ; DAT_00450b80
00416d19  741f                      JZ LAB_00416d3a
00416d1b  833ddc0b450065            CMP dword ptr [DAT_00450bdc],0x65  ; DAT_00450bdc
00416d22  8935800b4500              MOV dword ptr [DAT_00450b80],ESI  ; DAT_00450b80
00416d28  7d10                      JGE LAB_00416d3a
00416d2a  c705700b450003000000      MOV dword ptr [DAT_00450b70],0x3  ; DAT_00450b70
00416d34  89356c0b4500              MOV dword ptr [DAT_00450b6c],ESI  ; DAT_00450b6c
LAB_00416d3a:
00416d3a  3935880b4500              CMP dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
00416d40  7453                      JZ LAB_00416d95
00416d42  c70006000000              MOV dword ptr [EAX],0x6
00416d48  3935ac884500              CMP dword ptr [DAT_004588ac],ESI  ; DAT_004588ac
00416d4e  742a                      JZ LAB_00416d7a
00416d50  3935880b4500              CMP dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
00416d56  7422                      JZ LAB_00416d7a
00416d58  e8a3710200                CALL FUN_0043df00  ; FUN_0043df00
00416d5d  a1ac884500                MOV EAX,[DAT_004588ac]  ; DAT_004588ac
00416d62  8b88b80b6300              MOV ECX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58232]
00416d68  890d28844500              MOV dword ptr [DAT_00458428],ECX  ; DAT_00458428
00416d6e  8b90bc0b6300              MOV EDX,dword ptr [EAX + Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[58236]
00416d74  89152c844500              MOV dword ptr [DAT_0045842c],EDX  ; DAT_0045842c
LAB_00416d7a:
00416d7a  8935880b4500              MOV dword ptr [DAT_00450b88],ESI  ; DAT_00450b88
00416d80  8935840b4500              MOV dword ptr [DAT_00450b84],ESI  ; DAT_00450b84
00416d86  c7070a000000              MOV dword ptr [EDI],0xa
00416d8c  5f                        POP EDI
00416d8d  8935dc0b4500              MOV dword ptr [DAT_00450bdc],ESI  ; DAT_00450bdc
00416d93  5e                        POP ESI
00416d94  c3                        RET
LAB_00416d95:
00416d95  8b00                      MOV EAX,dword ptr [EAX]
00416d97  83f802                    CMP EAX,0x2
00416d9a  7412                      JZ LAB_00416dae
00416d9c  83f803                    CMP EAX,0x3
00416d9f  740d                      JZ LAB_00416dae
00416da1  5f                        POP EDI
00416da2  c705dc0b45005e010000      MOV dword ptr [DAT_00450bdc],0x15e  ; DAT_00450bdc
00416dac  5e                        POP ESI
00416dad  c3                        RET
LAB_00416dae:
00416dae  8935dc0b4500              MOV dword ptr [DAT_00450bdc],ESI  ; DAT_00450bdc
00416db4  c7070a000000              MOV dword ptr [EDI],0xa
00416dba  893580754500              MOV dword ptr [DAT_00457580],ESI  ; DAT_00457580
LAB_00416dc0:
00416dc0  5f                        POP EDI
00416dc1  5e                        POP ESI
00416dc2  c3                        RET
