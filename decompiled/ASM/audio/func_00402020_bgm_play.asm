; Function: bgm_play (FUN_00402020)
; Entry: 0x00402020
; Size: 215 bytes

FUN_00402020:
00402020  833d10d0440000            CMP dword ptr [DAT_0044d010],0x0  ; DAT_0044d010
00402027  0f84c9000000              JZ LAB_004020f6
0040202d  57                        PUSH EDI
0040202e  8b7c2408                  MOV EDI,dword ptr [ESP + Stack[0x4]]
00402032  8bcf                      MOV ECX,EDI
00402034  b804ef4400                MOV EAX,DAT_0044ef04  ; DAT_0044ef04
00402039  8da42400000000            LEA ESP,[ESP]
LAB_00402040:
00402040  8a10                      MOV DL,byte ptr [EAX]  ; DAT_0044ef04, DAT_0044ef06
00402042  3a11                      CMP DL,byte ptr [ECX]
00402044  751a                      JNZ LAB_00402060
00402046  84d2                      TEST DL,DL
00402048  7412                      JZ LAB_0040205c
0040204a  8a5001                    MOV DL,byte ptr [EAX + 0x1]  ; DAT_0044ef05, DAT_0044ef07
0040204d  3a5101                    CMP DL,byte ptr [ECX + 0x1]
00402050  750e                      JNZ LAB_00402060
00402052  83c002                    ADD EAX,0x2
00402055  83c102                    ADD ECX,0x2
00402058  84d2                      TEST DL,DL
0040205a  75e4                      JNZ LAB_00402040
LAB_0040205c:
0040205c  33c0                      XOR EAX,EAX
0040205e  eb05                      JMP LAB_00402065
LAB_00402060:
00402060  1bc0                      SBB EAX,EAX
00402062  83d8ff                    SBB EAX,-0x1
LAB_00402065:
00402065  85c0                      TEST EAX,EAX
00402067  7517                      JNZ LAB_00402080
00402069  a144f04400                MOV EAX,[DAT_0044f044]  ; DAT_0044f044
0040206e  85c0                      TEST EAX,EAX
00402070  0f847f000000              JZ LAB_004020f5
00402076  8b08                      MOV ECX,dword ptr [EAX]
00402078  8b511c                    MOV EDX,dword ptr [ECX + 0x1c]
0040207b  50                        PUSH EAX
0040207c  ffd2                      CALL EDX
0040207e  5f                        POP EDI
0040207f  c3                        RET
LAB_00402080:
00402080  e8abfcffff                CALL FUN_00401d30  ; FUN_00401d30
00402085  e806fcffff                CALL FUN_00401c90  ; FUN_00401c90
0040208a  85c0                      TEST EAX,EAX
0040208c  740e                      JZ LAB_0040209c
0040208e  6a00                      PUSH 0x0
00402090  68a0764400                PUSH s_ERROR_004476a0  ; s_ERROR_004476a0, str="ERROR"
00402095  687c764400                PUSH s_Could_not_initialize_DirectShow!_0044767c  ; s_Could_not_initialize_DirectShow!_0044767c, str="Could not initialize DirectShow!"
0040209a  eb19                      JMP LAB_004020b5
LAB_0040209c:
0040209c  57                        PUSH EDI
0040209d  e8fefcffff                CALL FUN_00401da0  ; FUN_00401da0
004020a2  83c404                    ADD ESP,0x4
004020a5  85c0                      TEST EAX,EAX
004020a7  7414                      JZ LAB_004020bd
004020a9  6a00                      PUSH 0x0
004020ab  68a0764400                PUSH s_ERROR_004476a0  ; s_ERROR_004476a0, str="ERROR"
004020b0  684c764400                PUSH s_Could_not_create_a_filter_graph_f_0044764c  ; s_Could_not_create_a_filter_graph_f_0044764c, str="Could not create a filter graph for this file!"
LAB_004020b5:
004020b5  6a00                      PUSH 0x0
004020b7  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
LAB_004020bd:
004020bd  a100d04400                MOV EAX,[DAT_0044d000]  ; DAT_0044d000
004020c2  56                        PUSH ESI
004020c3  50                        PUSH EAX
004020c4  e867feffff                CALL FUN_00401f30  ; FUN_00401f30
004020c9  8b3544f04400              MOV ESI,dword ptr [DAT_0044f044]  ; DAT_0044f044
004020cf  83c404                    ADD ESP,0x4
004020d2  85f6                      TEST ESI,ESI
004020d4  741e                      JZ LAB_004020f4
004020d6  ba04ef4400                MOV EDX,DAT_0044ef04  ; DAT_0044ef04
004020db  8bc7                      MOV EAX,EDI
004020dd  2bd7                      SUB EDX,EDI
004020df  90                        NOP
LAB_004020e0:
004020e0  8a08                      MOV CL,byte ptr [EAX]
004020e2  880c02                    MOV byte ptr [EDX + EAX*0x1],CL
004020e5  83c001                    ADD EAX,0x1
004020e8  84c9                      TEST CL,CL
004020ea  75f4                      JNZ LAB_004020e0
004020ec  8b0e                      MOV ECX,dword ptr [ESI]
004020ee  8b511c                    MOV EDX,dword ptr [ECX + 0x1c]
004020f1  56                        PUSH ESI
004020f2  ffd2                      CALL EDX
LAB_004020f4:
004020f4  5e                        POP ESI
LAB_004020f5:
004020f5  5f                        POP EDI
LAB_004020f6:
004020f6  c3                        RET
