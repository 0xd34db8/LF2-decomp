; Function: replay_restore_cfg (FUN_0043df00)
; Entry: 0x0043df00
; Size: 123 bytes

FUN_0043df00:
0043df00  0fbe057c874500            MOVSX EAX,byte ptr [DAT_0045877c]  ; DAT_0045877c
0043df07  56                        PUSH ESI
0043df08  a3300c4500                MOV [DAT_00450c30],EAX  ; DAT_00450c30
0043df0d  33f6                      XOR ESI,ESI
0043df0f  90                        NOP
LAB_0043df10:
0043df10  8d8650884500              LEA EAX,[ESI + DAT_00458850]  ; DAT_00458850
0043df16  8bce                      MOV ECX,ESI
0043df18  2bc8                      SUB ECX,EAX
0043df1a  8d91c0fc4400              LEA EDX,[ECX + DAT_0044fcc0]  ; DAT_0044fcc0
LAB_0043df20:
0043df20  8a08                      MOV CL,byte ptr [EAX]  ; DAT_00458850, DAT_0045885b, DAT_0045885c
0043df22  880c02                    MOV byte ptr [EDX + EAX*0x1],CL  ; DAT_0044fcc0, DAT_0044fccb, DAT_0044fccc
0043df25  83c001                    ADD EAX,0x1
0043df28  84c9                      TEST CL,CL
0043df2a  75f4                      JNZ LAB_0043df20
0043df2c  83c60b                    ADD ESI,0xb
0043df2f  83fe58                    CMP ESI,0x58
0043df32  7cdc                      JL LAB_0043df10
0043df34  33c0                      XOR EAX,EAX
0043df36  5e                        POP ESI
0043df37  eb07                      JMP LAB_0043df40
LAB_0043df40:
0043df40  8a88e8874500              MOV CL,byte ptr [EAX + DAT_004587e8]  ; DAT_004587e8, DAT_004587e9
0043df46  888818fd4400              MOV byte ptr [EAX + DAT_0044fd18],CL  ; DAT_0044fd18, DAT_0044fd19
0043df4c  83c001                    ADD EAX,0x1
0043df4f  84c9                      TEST CL,CL
0043df51  75ed                      JNZ LAB_0043df40
0043df53  33c0                      XOR EAX,EAX
0043df55  eb09                      JMP LAB_0043df60
LAB_0043df60:
0043df60  8a8888854500              MOV CL,byte ptr [EAX + DAT_00458588]  ; DAT_00458588, DAT_00458589
0043df66  888800f94400              MOV byte ptr [EAX + DAT_0044f900],CL  ; DAT_0044f900, DAT_0044f901
0043df6c  83c001                    ADD EAX,0x1
0043df6f  84c9                      TEST CL,CL
0043df71  75ed                      JNZ LAB_0043df60
0043df73  33c0                      XOR EAX,EAX
0043df75  eb09                      JMP LAB_0043df80
LAB_0043df80:
0043df80  8a8880874500              MOV CL,byte ptr [EAX + DAT_00458780]  ; DAT_00458780, DAT_00458781
0043df86  888890f84400              MOV byte ptr [EAX + DAT_0044f890],CL  ; DAT_0044f890, DAT_0044f891
0043df8c  83c001                    ADD EAX,0x1
0043df8f  84c9                      TEST CL,CL
0043df91  75ed                      JNZ LAB_0043df80
0043df93  c3                        RET
