; Function: replay_read_frame (FUN_0043dc50)
; Entry: 0x0043dc50
; Size: 263 bytes

FUN_0043dc50:
0043dc50  a18c0b4500                MOV EAX,[DAT_00450b8c]  ; DAT_00450b8c
0043dc55  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dc5b  8d0480                    LEA EAX,[EAX + EAX*0x4]
0043dc5e  0fb69441382b0000          MOVZX EDX,byte ptr [ECX + EAX*0x2 + 0x2b38]
0043dc66  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0043dc6a  8810                      MOV byte ptr [EAX],DL
0043dc6c  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dc72  8b15ac884500              MOV EDX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dc78  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dc7b  0fb68c4a392b0000          MOVZX ECX,byte ptr [EDX + ECX*0x2 + 0x2b39]
0043dc83  884801                    MOV byte ptr [EAX + 0x1],CL
0043dc86  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dc8c  8d1489                    LEA EDX,[ECX + ECX*0x4]
0043dc8f  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dc95  0fb694513a2b0000          MOVZX EDX,byte ptr [ECX + EDX*0x2 + 0x2b3a]
0043dc9d  885002                    MOV byte ptr [EAX + 0x2],DL
0043dca0  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dca6  8b15ac884500              MOV EDX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dcac  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dcaf  0fb68c4a3b2b0000          MOVZX ECX,byte ptr [EDX + ECX*0x2 + 0x2b3b]
0043dcb7  884803                    MOV byte ptr [EAX + 0x3],CL
0043dcba  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dcc0  8d1489                    LEA EDX,[ECX + ECX*0x4]
0043dcc3  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dcc9  0fb694513c2b0000          MOVZX EDX,byte ptr [ECX + EDX*0x2 + 0x2b3c]
0043dcd1  885004                    MOV byte ptr [EAX + 0x4],DL
0043dcd4  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dcda  8b15ac884500              MOV EDX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dce0  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dce3  0fb68c4a3d2b0000          MOVZX ECX,byte ptr [EDX + ECX*0x2 + 0x2b3d]
0043dceb  884805                    MOV byte ptr [EAX + 0x5],CL
0043dcee  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dcf4  8d94899f150000            LEA EDX,[ECX + ECX*0x4 + 0x159f]
0043dcfb  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dd01  0fb61451                  MOVZX EDX,byte ptr [ECX + EDX*0x2]
0043dd05  885006                    MOV byte ptr [EAX + 0x6],DL
0043dd08  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dd0e  8b15ac884500              MOV EDX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dd14  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dd17  0fb68c4a3f2b0000          MOVZX ECX,byte ptr [EDX + ECX*0x2 + 0x2b3f]
0043dd1f  884807                    MOV byte ptr [EAX + 0x7],CL
0043dd22  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dd28  8d1489                    LEA EDX,[ECX + ECX*0x4]
0043dd2b  8b0dac884500              MOV ECX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dd31  0fb69451402b0000          MOVZX EDX,byte ptr [ECX + EDX*0x2 + 0x2b40]
0043dd39  885008                    MOV byte ptr [EAX + 0x8],DL
0043dd3c  8b0d8c0b4500              MOV ECX,dword ptr [DAT_00450b8c]  ; DAT_00450b8c
0043dd42  8b15ac884500              MOV EDX,dword ptr [DAT_004588ac]  ; DAT_004588ac
0043dd48  8d0c89                    LEA ECX,[ECX + ECX*0x4]
0043dd4b  0fb68c4a412b0000          MOVZX ECX,byte ptr [EDX + ECX*0x2 + 0x2b41]
0043dd53  884809                    MOV byte ptr [EAX + 0x9],CL
0043dd56  c3                        RET
