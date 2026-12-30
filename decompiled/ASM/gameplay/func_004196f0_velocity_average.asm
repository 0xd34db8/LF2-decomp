; Function: velocity_average (FUN_004196f0)
; Entry: 0x004196f0
; Size: 169 bytes

FUN_004196f0:
004196f0  51                        PUSH ECX
004196f1  dd05e0794400              FLD double ptr [DAT_004479e0]  ; DAT_004479e0
004196f7  56                        PUSH ESI
004196f8  d9ee                      FLDZ
004196fa  57                        PUSH EDI
004196fb  33f6                      XOR ESI,ESI
004196fd  8d8194010000              LEA EAX,[ECX + 0x194]
LAB_00419703:
00419703  807c310400                CMP byte ptr [ECX + ESI*0x1 + 0x4],0x0
00419708  7475                      JZ LAB_0041977f
0041970a  8b10                      MOV EDX,dword ptr [EAX]
0041970c  83bab400000000            CMP dword ptr [EDX + 0xb4],0x0
00419713  756a                      JNZ LAB_0041977f
00419715  837a2000                  CMP dword ptr [EDX + 0x20],0x0
00419719  7457                      JZ LAB_00419772
0041971b  8b7a20                    MOV EDI,dword ptr [EDX + 0x20]
0041971e  dd4228                    FLD double ptr [EDX + 0x28]
00419721  d8ca                      FMUL ST2
00419723  83c701                    ADD EDI,0x1
00419726  897c2408                  MOV dword ptr [ESP + local_4],EDI
0041972a  db442408                  FILD dword ptr [ESP + local_4]
0041972e  def9                      FDIVP
00419730  dd5a40                    FSTP double ptr [EDX + 0x40]
00419733  8b10                      MOV EDX,dword ptr [EAX]
00419735  dd4230                    FLD double ptr [EDX + 0x30]
00419738  8b7a20                    MOV EDI,dword ptr [EDX + 0x20]
0041973b  d8ca                      FMUL ST2
0041973d  83c701                    ADD EDI,0x1
00419740  897c2408                  MOV dword ptr [ESP + local_4],EDI
00419744  db442408                  FILD dword ptr [ESP + local_4]
00419748  def9                      FDIVP
0041974a  dd5a48                    FSTP double ptr [EDX + 0x48]
0041974d  8b10                      MOV EDX,dword ptr [EAX]
0041974f  dd4238                    FLD double ptr [EDX + 0x38]
00419752  8b7a20                    MOV EDI,dword ptr [EDX + 0x20]
00419755  d8ca                      FMUL ST2
00419757  83c701                    ADD EDI,0x1
0041975a  897c2408                  MOV dword ptr [ESP + local_4],EDI
0041975e  db442408                  FILD dword ptr [ESP + local_4]
00419762  def9                      FDIVP
00419764  dd5a50                    FSTP double ptr [EDX + 0x50]
00419767  8b10                      MOV EDX,dword ptr [EAX]
00419769  c7422000000000            MOV dword ptr [EDX + 0x20],0x0
00419770  8b10                      MOV EDX,dword ptr [EAX]
LAB_00419772:
00419772  dd5228                    FST double ptr [EDX + 0x28]
00419775  8b10                      MOV EDX,dword ptr [EAX]
00419777  dd5230                    FST double ptr [EDX + 0x30]
0041977a  8b10                      MOV EDX,dword ptr [EAX]
0041977c  dd5238                    FST double ptr [EDX + 0x38]
LAB_0041977f:
0041977f  83c601                    ADD ESI,0x1
00419782  83c004                    ADD EAX,0x4
00419785  81fe90010000              CMP ESI,0x190
0041978b  0f8c72ffffff              JL LAB_00419703
00419791  ddd8                      FSTP ST0
00419793  5f                        POP EDI
00419794  ddd8                      FSTP ST0
00419796  5e                        POP ESI
00419797  59                        POP ECX
00419798  c3                        RET
