; Function: display_validate (FUN_004237e0)
; Entry: 0x004237e0
; Size: 95 bytes

FUN_004237e0:
004237e0  833d88d744009d            CMP dword ptr [DAT_0044d788],-0x63  ; DAT_0044d788
004237e7  7450                      JZ LAB_00423839
004237e9  56                        PUSH ESI
004237ea  57                        PUSH EDI
004237eb  bf94964400                MOV EDI,DAT_00449694  ; DAT_00449694, str="now"
004237f0  beb0274500                MOV ESI,DAT_004527b0  ; DAT_004527b0
004237f5  b904000000                MOV ECX,0x4
004237fa  33c0                      XOR EAX,EAX
004237fc  f3a6                      CMPSB.REPE ES:EDI,ESI  ; DAT_00449694, str="now", DAT_004527b0, DAT_00449695, str="ow", DAT_004527b1
004237fe  5f                        POP EDI
004237ff  5e                        POP ESI
00423800  7437                      JZ LAB_00423839
00423802  b9481d4500                MOV ECX,DAT_00451d48  ; DAT_00451d48
00423807  b8b0274500                MOV EAX,DAT_004527b0  ; DAT_004527b0
0042380c  8d642400                  LEA ESP,[ESP]
LAB_00423810:
00423810  8a10                      MOV DL,byte ptr [EAX]  ; DAT_004527b0, DAT_004527b2
00423812  3a11                      CMP DL,byte ptr [ECX]  ; DAT_00451d48, DAT_00451d4a
00423814  751a                      JNZ LAB_00423830
00423816  84d2                      TEST DL,DL
00423818  7412                      JZ LAB_0042382c
0042381a  8a5001                    MOV DL,byte ptr [EAX + 0x1]  ; DAT_004527b1, DAT_004527b3
0042381d  3a5101                    CMP DL,byte ptr [ECX + 0x1]  ; DAT_00451d49, DAT_00451d4b
00423820  750e                      JNZ LAB_00423830
00423822  83c002                    ADD EAX,0x2
00423825  83c102                    ADD ECX,0x2
00423828  84d2                      TEST DL,DL
0042382a  75e4                      JNZ LAB_00423810
LAB_0042382c:
0042382c  33c0                      XOR EAX,EAX
0042382e  eb05                      JMP LAB_00423835
LAB_00423830:
00423830  1bc0                      SBB EAX,EAX
00423832  83d8ff                    SBB EAX,-0x1
LAB_00423835:
00423835  85c0                      TEST EAX,EAX
00423837  7f05                      JG LAB_0042383e
LAB_00423839:
00423839  e9128c0100                JMP FUN_0043c450  ; FUN_0043c450
LAB_0042383e:
0042383e  c3                        RET
