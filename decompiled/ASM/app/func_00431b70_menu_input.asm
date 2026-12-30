; Function: menu_input (FUN_00431b70)
; Entry: 0x00431b70
; Size: 245 bytes

FUN_00431b70:
00431b70  33d2                      XOR EDX,EDX
00431b72  56                        PUSH ESI
00431b73  57                        PUSH EDI
00431b74  8915bc134500              MOV dword ptr [DAT_004513bc],EDX  ; DAT_004513bc
00431b7a  8915b8134500              MOV dword ptr [DAT_004513b8],EDX  ; DAT_004513b8
00431b80  8915b4134500              MOV dword ptr [DAT_004513b4],EDX  ; DAT_004513b4
00431b86  8915b0134500              MOV dword ptr [DAT_004513b0],EDX  ; DAT_004513b0
00431b8c  8915ac134500              MOV dword ptr [DAT_004513ac],EDX  ; DAT_004513ac
00431b92  8915a8134500              MOV dword ptr [DAT_004513a8],EDX  ; DAT_004513a8
00431b98  8915a4134500              MOV dword ptr [DAT_004513a4],EDX  ; DAT_004513a4
00431b9e  b820134500                MOV EAX,DAT_00451320  ; DAT_00451320
00431ba3  8db994010000              LEA EDI,[ECX + 0x194]
00431ba9  8d7201                    LEA ESI,[EDX + 0x1]
00431bac  8d642400                  LEA ESP,[ESP]
LAB_00431bb0:
00431bb0  8b0f                      MOV ECX,dword ptr [EDI]
00431bb2  3891cd000000              CMP byte ptr [ECX + 0xcd],DL
00431bb8  7411                      JZ LAB_00431bcb
00431bba  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451320, DAT_00451324
00431bbc  7506                      JNZ LAB_00431bc4
00431bbe  8935a4134500              MOV dword ptr [DAT_004513a4],ESI  ; DAT_004513a4
LAB_00431bc4:
00431bc4  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451320, DAT_00451324
00431bc6  e986000000                JMP LAB_00431c51
LAB_00431bcb:
00431bcb  3891ce000000              CMP byte ptr [ECX + 0xce],DL
00431bd1  740e                      JZ LAB_00431be1
00431bd3  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451324
00431bd5  7506                      JNZ LAB_00431bdd
00431bd7  8935a8134500              MOV dword ptr [DAT_004513a8],ESI  ; DAT_004513a8
LAB_00431bdd:
00431bdd  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451324
00431bdf  eb70                      JMP LAB_00431c51
LAB_00431be1:
00431be1  3891d0000000              CMP byte ptr [ECX + 0xd0],DL
00431be7  740e                      JZ LAB_00431bf7
00431be9  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451324
00431beb  7506                      JNZ LAB_00431bf3
00431bed  8935b0134500              MOV dword ptr [DAT_004513b0],ESI  ; DAT_004513b0
LAB_00431bf3:
00431bf3  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451324
00431bf5  eb5a                      JMP LAB_00431c51
LAB_00431bf7:
00431bf7  3891cf000000              CMP byte ptr [ECX + 0xcf],DL
00431bfd  740e                      JZ LAB_00431c0d
00431bff  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451324
00431c01  7506                      JNZ LAB_00431c09
00431c03  8935ac134500              MOV dword ptr [DAT_004513ac],ESI  ; DAT_004513ac
LAB_00431c09:
00431c09  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451324
00431c0b  eb44                      JMP LAB_00431c51
LAB_00431c0d:
00431c0d  3891d1000000              CMP byte ptr [ECX + 0xd1],DL
00431c13  740e                      JZ LAB_00431c23
00431c15  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451324
00431c17  7506                      JNZ LAB_00431c1f
00431c19  8935b4134500              MOV dword ptr [DAT_004513b4],ESI  ; DAT_004513b4
LAB_00431c1f:
00431c1f  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451324
00431c21  eb2e                      JMP LAB_00431c51
LAB_00431c23:
00431c23  3891d2000000              CMP byte ptr [ECX + 0xd2],DL
00431c29  740e                      JZ LAB_00431c39
00431c2b  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451324
00431c2d  7506                      JNZ LAB_00431c35
00431c2f  8935b8134500              MOV dword ptr [DAT_004513b8],ESI  ; DAT_004513b8
LAB_00431c35:
00431c35  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451324
00431c37  eb18                      JMP LAB_00431c51
LAB_00431c39:
00431c39  3891d3000000              CMP byte ptr [ECX + 0xd3],DL
00431c3f  740e                      JZ LAB_00431c4f
00431c41  3910                      CMP dword ptr [EAX],EDX  ; DAT_00451324
00431c43  7506                      JNZ LAB_00431c4b
00431c45  8935bc134500              MOV dword ptr [DAT_004513bc],ESI  ; DAT_004513bc
LAB_00431c4b:
00431c4b  8930                      MOV dword ptr [EAX],ESI  ; DAT_00451324
00431c4d  eb02                      JMP LAB_00431c51
LAB_00431c4f:
00431c4f  8910                      MOV dword ptr [EAX],EDX  ; DAT_00451324
LAB_00431c51:
00431c51  83c004                    ADD EAX,0x4  ; DAT_00451328
00431c54  83c704                    ADD EDI,0x4
00431c57  3d40134500                CMP EAX,DAT_00451340  ; DAT_00451340
00431c5c  0f8c4effffff              JL LAB_00431bb0
00431c62  5f                        POP EDI
00431c63  5e                        POP ESI
00431c64  c3                        RET
