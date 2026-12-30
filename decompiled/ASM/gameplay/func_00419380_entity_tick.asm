; Function: entity_tick (FUN_00419380)
; Entry: 0x00419380
; Size: 863 bytes

FUN_00419380:
00419380  51                        PUSH ECX
00419381  53                        PUSH EBX
00419382  55                        PUSH EBP
00419383  56                        PUSH ESI
00419384  8be9                      MOV EBP,ECX
00419386  57                        PUSH EDI
00419387  8d7505                    LEA ESI,[EBP + 0x5]
0041938a  8d8598010000              LEA EAX,[EBP + 0x198]
00419390  c744241050000000          MOV dword ptr [ESP + local_4],0x50
00419398  bfe9030000                MOV EDI,0x3e9
0041939d  8d4900                    LEA ECX,[ECX]
LAB_004193a0:
004193a0  807eff00                  CMP byte ptr [ESI + -0x1],0x0
004193a4  7474                      JZ LAB_0041941a
004193a6  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
004193a9  8b5170                    MOV EDX,dword ptr [ECX + 0x70]
004193ac  89517c                    MOV dword ptr [ECX + 0x7c],EDX
004193af  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
004193b2  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004193b5  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004193bb  69db78010000              IMUL EBX,EBX,0x178
004193c1  33d2                      XOR EDX,EDX
004193c3  39940bcc080000            CMP dword ptr [EBX + ECX*0x1 + 0x8cc],EDX
004193ca  7443                      JZ LAB_0041940f
004193cc  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
004193cf  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004193d2  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004193d8  69db78010000              IMUL EBX,EBX,0x178
004193de  39bc0bac070000            CMP dword ptr [EBX + ECX*0x1 + 0x7ac],EDI
004193e5  7535                      JNZ LAB_0041941c
004193e7  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
004193ea  8b89a0000000              MOV ECX,dword ptr [ECX + 0xa0]
004193f0  8b8c8d94010000            MOV ECX,dword ptr [EBP + ECX*0x4 + 0x194]
004193f7  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004193fa  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00419400  69db78010000              IMUL EBX,EBX,0x178
00419406  39940b8c080000            CMP dword ptr [EBX + ECX*0x1 + 0x88c],EDX
0041940d  750d                      JNZ LAB_0041941c
LAB_0041940f:
0041940f  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
00419412  8991ec000000              MOV dword ptr [ECX + 0xec],EDX
00419418  eb02                      JMP LAB_0041941c
LAB_0041941a:
0041941a  33d2                      XOR EDX,EDX
LAB_0041941c:
0041941c  803e00                    CMP byte ptr [ESI],0x0
0041941f  746b                      JZ LAB_0041948c
00419421  8b08                      MOV ECX,dword ptr [EAX]
00419423  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00419426  89597c                    MOV dword ptr [ECX + 0x7c],EBX
00419429  8b08                      MOV ECX,dword ptr [EAX]
0041942b  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
0041942e  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00419434  69db78010000              IMUL EBX,EBX,0x178
0041943a  39940bcc080000            CMP dword ptr [EBX + ECX*0x1 + 0x8cc],EDX
00419441  7441                      JZ LAB_00419484
00419443  8b08                      MOV ECX,dword ptr [EAX]
00419445  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00419448  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041944e  69db78010000              IMUL EBX,EBX,0x178
00419454  39bc0bac070000            CMP dword ptr [EBX + ECX*0x1 + 0x7ac],EDI
0041945b  752f                      JNZ LAB_0041948c
0041945d  8b08                      MOV ECX,dword ptr [EAX]
0041945f  8b89a0000000              MOV ECX,dword ptr [ECX + 0xa0]
00419465  8b8c8d94010000            MOV ECX,dword ptr [EBP + ECX*0x4 + 0x194]
0041946c  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
0041946f  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00419475  69db78010000              IMUL EBX,EBX,0x178
0041947b  39940b8c080000            CMP dword ptr [EBX + ECX*0x1 + 0x88c],EDX
00419482  7508                      JNZ LAB_0041948c
LAB_00419484:
00419484  8b08                      MOV ECX,dword ptr [EAX]
00419486  8991ec000000              MOV dword ptr [ECX + 0xec],EDX
LAB_0041948c:
0041948c  807e0100                  CMP byte ptr [ESI + 0x1],0x0
00419490  7470                      JZ LAB_00419502
00419492  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
00419495  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00419498  89597c                    MOV dword ptr [ECX + 0x7c],EBX
0041949b  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0041949e  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004194a1  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004194a7  69db78010000              IMUL EBX,EBX,0x178
004194ad  39940bcc080000            CMP dword ptr [EBX + ECX*0x1 + 0x8cc],EDX
004194b4  7443                      JZ LAB_004194f9
004194b6  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
004194b9  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004194bc  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004194c2  69db78010000              IMUL EBX,EBX,0x178
004194c8  39bc0bac070000            CMP dword ptr [EBX + ECX*0x1 + 0x7ac],EDI
004194cf  7531                      JNZ LAB_00419502
004194d1  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
004194d4  8b89a0000000              MOV ECX,dword ptr [ECX + 0xa0]
004194da  8b8c8d94010000            MOV ECX,dword ptr [EBP + ECX*0x4 + 0x194]
004194e1  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004194e4  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004194ea  69db78010000              IMUL EBX,EBX,0x178
004194f0  39940b8c080000            CMP dword ptr [EBX + ECX*0x1 + 0x88c],EDX
004194f7  7509                      JNZ LAB_00419502
LAB_004194f9:
004194f9  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
004194fc  8991ec000000              MOV dword ptr [ECX + 0xec],EDX
LAB_00419502:
00419502  807e0200                  CMP byte ptr [ESI + 0x2],0x0
00419506  7470                      JZ LAB_00419578
00419508  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041950b  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
0041950e  89597c                    MOV dword ptr [ECX + 0x7c],EBX
00419511  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00419514  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00419517  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
0041951d  69db78010000              IMUL EBX,EBX,0x178
00419523  39940bcc080000            CMP dword ptr [EBX + ECX*0x1 + 0x8cc],EDX
0041952a  7443                      JZ LAB_0041956f
0041952c  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041952f  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00419532  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00419538  69db78010000              IMUL EBX,EBX,0x178
0041953e  39bc0bac070000            CMP dword ptr [EBX + ECX*0x1 + 0x7ac],EDI
00419545  7531                      JNZ LAB_00419578
00419547  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041954a  8b89a0000000              MOV ECX,dword ptr [ECX + 0xa0]
00419550  8b8c8d94010000            MOV ECX,dword ptr [EBP + ECX*0x4 + 0x194]
00419557  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
0041955a  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00419560  69db78010000              IMUL EBX,EBX,0x178
00419566  39940b8c080000            CMP dword ptr [EBX + ECX*0x1 + 0x88c],EDX
0041956d  7509                      JNZ LAB_00419578
LAB_0041956f:
0041956f  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
00419572  8991ec000000              MOV dword ptr [ECX + 0xec],EDX
LAB_00419578:
00419578  807e0300                  CMP byte ptr [ESI + 0x3],0x0
0041957c  7470                      JZ LAB_004195ee
0041957e  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
00419581  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
00419584  89597c                    MOV dword ptr [ECX + 0x7c],EBX
00419587  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
0041958a  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
0041958d  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
00419593  69db78010000              IMUL EBX,EBX,0x178
00419599  39940bcc080000            CMP dword ptr [EBX + ECX*0x1 + 0x8cc],EDX
004195a0  7443                      JZ LAB_004195e5
004195a2  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
004195a5  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004195a8  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004195ae  69db78010000              IMUL EBX,EBX,0x178
004195b4  39bc0bac070000            CMP dword ptr [EBX + ECX*0x1 + 0x7ac],EDI
004195bb  7531                      JNZ LAB_004195ee
004195bd  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
004195c0  8b89a0000000              MOV ECX,dword ptr [ECX + 0xa0]
004195c6  8b8c8d94010000            MOV ECX,dword ptr [EBP + ECX*0x4 + 0x194]
004195cd  8b5970                    MOV EBX,dword ptr [ECX + 0x70]
004195d0  8b8968030000              MOV ECX,dword ptr [ECX + 0x368]
004195d6  69db78010000              IMUL EBX,EBX,0x178
004195dc  39940b8c080000            CMP dword ptr [EBX + ECX*0x1 + 0x88c],EDX
004195e3  7509                      JNZ LAB_004195ee
LAB_004195e5:
004195e5  8b480c                    MOV ECX,dword ptr [EAX + 0xc]
004195e8  8991ec000000              MOV dword ptr [ECX + 0xec],EDX
LAB_004195ee:
004195ee  83c014                    ADD EAX,0x14
004195f1  83c605                    ADD ESI,0x5
004195f4  836c241001                SUB dword ptr [ESP + local_4],0x1
004195f9  0f85a1fdffff              JNZ LAB_004193a0
004195ff  8d8594010000              LEA EAX,[EBP + 0x194]
00419605  33ff                      XOR EDI,EDI
00419607  89442410                  MOV dword ptr [ESP + local_4],EAX
0041960b  eb03                      JMP LAB_00419610
LAB_00419610:
00419610  807c2f0400                CMP byte ptr [EDI + EBP*0x1 + 0x4],0x0
00419615  0f84a2000000              JZ LAB_004196bd
0041961b  8d7701                    LEA ESI,[EDI + 0x1]
0041961e  81fe90010000              CMP ESI,0x190
00419624  0f8d93000000              JGE LAB_004196bd
0041962a  8d5804                    LEA EBX,[EAX + 0x4]
0041962d  8d4900                    LEA ECX,[ECX]
LAB_00419630:
00419630  807c2e0400                CMP byte ptr [ESI + EBP*0x1 + 0x4],0x0
00419635  7474                      JZ LAB_004196ab
00419637  8b10                      MOV EDX,dword ptr [EAX]
00419639  80bc32f000000000          CMP byte ptr [EDX + ESI*0x1 + 0xf0],0x0
00419641  7e11                      JLE LAB_00419654
00419643  8bc2                      MOV EAX,EDX
00419645  808430f0000000ff          ADD byte ptr [EAX + ESI*0x1 + 0xf0],0xff
0041964d  8d8430f0000000            LEA EAX,[EAX + ESI*0x1 + 0xf0]
LAB_00419654:
00419654  8b0b                      MOV ECX,dword ptr [EBX]
00419656  80bc39f000000000          CMP byte ptr [ECX + EDI*0x1 + 0xf0],0x0
0041965e  7e11                      JLE LAB_00419671
00419660  8bd1                      MOV EDX,ECX
00419662  80843af0000000ff          ADD byte ptr [EDX + EDI*0x1 + 0xf0],0xff
0041966a  8d843af0000000            LEA EAX,[EDX + EDI*0x1 + 0xf0]
LAB_00419671:
00419671  56                        PUSH ESI
00419672  57                        PUSH EDI
00419673  8bcd                      MOV ECX,EBP
00419675  e886dbffff                CALL FUN_00417200  ; FUN_00417200
0041967a  85c0                      TEST EAX,EAX
0041967c  740e                      JZ LAB_0041968c
0041967e  8b442418                  MOV EAX,dword ptr [ESP + Stack[0x4]]
00419682  50                        PUSH EAX
00419683  56                        PUSH ESI
00419684  57                        PUSH EDI
00419685  8bcd                      MOV ECX,EBP
00419687  e874ddffff                CALL FUN_00417400  ; FUN_00417400
LAB_0041968c:
0041968c  57                        PUSH EDI
0041968d  56                        PUSH ESI
0041968e  8bcd                      MOV ECX,EBP
00419690  e86bdbffff                CALL FUN_00417200  ; FUN_00417200
00419695  85c0                      TEST EAX,EAX
00419697  740e                      JZ LAB_004196a7
00419699  8b4c2418                  MOV ECX,dword ptr [ESP + Stack[0x4]]
0041969d  51                        PUSH ECX
0041969e  57                        PUSH EDI
0041969f  56                        PUSH ESI
004196a0  8bcd                      MOV ECX,EBP
004196a2  e859ddffff                CALL FUN_00417400  ; FUN_00417400
LAB_004196a7:
004196a7  8b442410                  MOV EAX,dword ptr [ESP + local_4]
LAB_004196ab:
004196ab  83c601                    ADD ESI,0x1
004196ae  83c304                    ADD EBX,0x4
004196b1  81fe90010000              CMP ESI,0x190
004196b7  0f8c73ffffff              JL LAB_00419630
LAB_004196bd:
004196bd  83c701                    ADD EDI,0x1
004196c0  83c004                    ADD EAX,0x4
004196c3  81ff90010000              CMP EDI,0x190
004196c9  89442410                  MOV dword ptr [ESP + local_4],EAX
004196cd  0f8c3dffffff              JL LAB_00419610
004196d3  8bcd                      MOV ECX,EBP
004196d5  e8f6cdfeff                CALL FUN_004064d0  ; FUN_004064d0
004196da  5f                        POP EDI
004196db  5e                        POP ESI
004196dc  5d                        POP EBP
004196dd  5b                        POP EBX
004196de  59                        POP ECX
004196df  c20400                    RET 0x4
