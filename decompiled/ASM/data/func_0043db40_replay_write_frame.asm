; Function: replay_write_frame (FUN_0043db40)
; Entry: 0x0043db40
; Size: 264 bytes

FUN_0043db40:
0043db40  a18c0b4500                MOV EAX,[DAT_00450b8c]  ; DAT_00450b8c
0043db45  56                        PUSH ESI
0043db46  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043db4c  8d0c80                    LEA ECX,[EAX + EAX*0x4]
0043db4f  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0043db53  0fb610                    MOVZX EDX,byte ptr [EAX]
0043db56  88944e382b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b38],DL
0043db5d  0fb65001                  MOVZX EDX,byte ptr [EAX + 0x1]
0043db61  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043db67  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043db6d  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043db70  88944e392b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b39],DL
0043db77  0fb65002                  MOVZX EDX,byte ptr [EAX + 0x2]
0043db7b  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043db81  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043db87  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043db8a  88944e3a2b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b3a],DL
0043db91  0fb65003                  MOVZX EDX,byte ptr [EAX + 0x3]
0043db95  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043db9b  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043dba1  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dba4  88944e3b2b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b3b],DL
0043dbab  0fb65004                  MOVZX EDX,byte ptr [EAX + 0x4]
0043dbaf  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dbb5  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043dbbb  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dbbe  88944e3c2b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b3c],DL
0043dbc5  0fb65005                  MOVZX EDX,byte ptr [EAX + 0x5]
0043dbc9  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dbcf  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043dbd5  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dbd8  88944e3d2b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b3d],DL
0043dbdf  0fb65006                  MOVZX EDX,byte ptr [EAX + 0x6]
0043dbe3  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dbe9  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043dbef  8d8c899f150000            LEA ECX,[ECX + ECX*0x4 + 0x159f]
0043dbf6  88144e                    MOV byte ptr [ESI + ECX*0x2],DL
0043dbf9  0fb65007                  MOVZX EDX,byte ptr [EAX + 0x7]
0043dbfd  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dc03  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043dc09  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dc0c  88944e3f2b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b3f],DL
0043dc13  0fb65008                  MOVZX EDX,byte ptr [EAX + 0x8]
0043dc17  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dc1d  8b35a8884500              MOV ESI,dword ptr [DAT_004588a8]  ; DAT_004588a8
0043dc23  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dc26  88944e402b0000            MOV byte ptr [ESI + ECX*0x2 + 0x2b40],DL
0043dc2d  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dc33  0fb65009                  MOVZX EDX,byte ptr [EAX + 0x9]
0043dc37  a1a8884500                MOV EAX,[DAT_004588a8]  ; DAT_004588a8
0043dc3c  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dc3f  889448412b0000            MOV byte ptr [EAX + ECX*0x2 + 0x2b41],DL
0043dc46  5e                        POP ESI
0043dc47  c3                        RET
