; Function: object_physics_tick (FUN_0040e490)
; Entry: 0x0040e490
; Size: 2779 bytes

FUN_0040e490:
0040e490  51                        PUSH ECX
0040e491  56                        PUSH ESI
0040e492  8bf1                      MOV ESI,ECX
0040e494  8b86b4000000              MOV EAX,dword ptr [ESI + 0xb4]
0040e49a  85c0                      TEST EAX,EAX
0040e49c  7425                      JZ LAB_0040e4c3
0040e49e  7e09                      JLE LAB_0040e4a9
0040e4a0  83c0ff                    ADD EAX,-0x1
0040e4a3  8986b4000000              MOV dword ptr [ESI + 0xb4],EAX
LAB_0040e4a9:
0040e4a9  8b86b4000000              MOV EAX,dword ptr [ESI + 0xb4]
0040e4af  85c0                      TEST EAX,EAX
0040e4b1  0f8db10a0000              JGE LAB_0040ef68
0040e4b7  83c001                    ADD EAX,0x1
0040e4ba  8986b4000000              MOV dword ptr [ESI + 0xb4],EAX
0040e4c0  5e                        POP ESI
0040e4c1  59                        POP ECX
0040e4c2  c3                        RET
LAB_0040e4c3:
0040e4c3  83be9800000000            CMP dword ptr [ESI + 0x98],0x0
0040e4ca  0f8c980a0000              JL LAB_0040ef68
0040e4d0  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e4d3  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040e4d9  69c078010000              IMUL EAX,EAX,0x178
0040e4df  83bc082c08000002          CMP dword ptr [EAX + ECX*0x1 + 0x82c],0x2
0040e4e7  8d1408                    LEA EDX,[EAX + ECX*0x1]
0040e4ea  0f84780a0000              JZ LAB_0040ef68
0040e4f0  d9ee                      FLDZ
0040e4f2  53                        PUSH EBX
0040e4f3  dc5640                    FCOM double ptr [ESI + 0x40]
0040e4f6  57                        PUSH EDI
0040e4f7  bb01000000                MOV EBX,0x1
0040e4fc  dfe0                      FNSTSW AX
0040e4fe  f6c405                    TEST AH,0x5
0040e501  7a08                      JP LAB_0040e50b
0040e503  399ef4030000              CMP dword ptr [ESI + 0x3f4],EBX
0040e509  741b                      JZ LAB_0040e526
LAB_0040e50b:
0040e50b  dc5640                    FCOM double ptr [ESI + 0x40]
0040e50e  dfe0                      FNSTSW AX
0040e510  f6c441                    TEST AH,0x41
0040e513  7508                      JNZ LAB_0040e51d
0040e515  399ef0030000              CMP dword ptr [ESI + 0x3f0],EBX
0040e51b  7409                      JZ LAB_0040e526
LAB_0040e51d:
0040e51d  dd4658                    FLD double ptr [ESI + 0x58]
0040e520  dc4640                    FADD double ptr [ESI + 0x40]
0040e523  dd5e58                    FSTP double ptr [ESI + 0x58]
LAB_0040e526:
0040e526  83b9f806000004            CMP dword ptr [ECX + 0x6f8],0x4
0040e52d  dd0590834400              FLD double ptr [DAT_00448390]  ; DAT_00448390
0040e533  bf78000000                MOV EDI,0x78
0040e538  7408                      JZ LAB_0040e542
0040e53a  39b9f4060000              CMP dword ptr [ECX + 0x6f4],EDI
0040e540  750b                      JNZ LAB_0040e54d
LAB_0040e542:
0040e542  dd4640                    FLD double ptr [ESI + 0x40]
0040e545  d8c9                      FMUL ST1
0040e547  dc4658                    FADD double ptr [ESI + 0x58]
0040e54a  dd5e58                    FSTP double ptr [ESI + 0x58]
LAB_0040e54d:
0040e54d  83b9f406000065            CMP dword ptr [ECX + 0x6f4],0x65
0040e554  750b                      JNZ LAB_0040e561
0040e556  dc4e40                    FMUL double ptr [ESI + 0x40]
0040e559  dc6e58                    FSUBR double ptr [ESI + 0x58]
0040e55c  dd5e58                    FSTP double ptr [ESI + 0x58]
0040e55f  eb02                      JMP LAB_0040e563
LAB_0040e561:
0040e561  ddd8                      FSTP ST0
LAB_0040e563:
0040e563  dc5650                    FCOM double ptr [ESI + 0x50]
0040e566  dfe0                      FNSTSW AX
0040e568  f6c405                    TEST AH,0x5
0040e56b  7a08                      JP LAB_0040e575
0040e56d  399eec030000              CMP dword ptr [ESI + 0x3ec],EBX
0040e573  741b                      JZ LAB_0040e590
LAB_0040e575:
0040e575  dc5650                    FCOM double ptr [ESI + 0x50]
0040e578  dfe0                      FNSTSW AX
0040e57a  f6c441                    TEST AH,0x41
0040e57d  7508                      JNZ LAB_0040e587
0040e57f  399ee8030000              CMP dword ptr [ESI + 0x3e8],EBX
0040e585  7409                      JZ LAB_0040e590
LAB_0040e587:
0040e587  dd4668                    FLD double ptr [ESI + 0x68]
0040e58a  dc4650                    FADD double ptr [ESI + 0x50]
0040e58d  dd5e68                    FSTP double ptr [ESI + 0x68]
LAB_0040e590:
0040e590  33c0                      XOR EAX,EAX
0040e592  8986ec030000              MOV dword ptr [ESI + 0x3ec],EAX
0040e598  8986e8030000              MOV dword ptr [ESI + 0x3e8],EAX
0040e59e  8986f0030000              MOV dword ptr [ESI + 0x3f0],EAX
0040e5a4  8986f4030000              MOV dword ptr [ESI + 0x3f4],EAX
0040e5aa  83b9f806000003            CMP dword ptr [ECX + 0x6f8],0x3
0040e5b1  751d                      JNZ LAB_0040e5d0
0040e5b3  8b82d0070000              MOV EAX,dword ptr [EDX + 0x7d0]
0040e5b9  85c0                      TEST EAX,EAX
0040e5bb  7e11                      JLE LAB_0040e5ce
0040e5bd  83c0ce                    ADD EAX,-0x32
0040e5c0  8944240c                  MOV dword ptr [ESP + local_4],EAX
0040e5c4  db44240c                  FILD dword ptr [ESP + local_4]
0040e5c8  dc4668                    FADD double ptr [ESI + 0x68]
0040e5cb  dd5e68                    FSTP double ptr [ESI + 0x68]
LAB_0040e5ce:
0040e5ce  33c0                      XOR EAX,EAX
LAB_0040e5d0:
0040e5d0  394614                    CMP dword ptr [ESI + 0x14],EAX
0040e5d3  dd0588834400              FLD double ptr [DAT_00448388]  ; DAT_00448388
0040e5d9  d9e8                      FLD1
0040e5db  dd0580834400              FLD double ptr [DAT_00448380]  ; DAT_00448380
0040e5e1  0f8c90000000              JL LAB_0040e677
0040e5e7  d9ca                      FXCH ST2
0040e5e9  dc5640                    FCOM double ptr [ESI + 0x40]
0040e5ec  dfe0                      FNSTSW AX
0040e5ee  f6c405                    TEST AH,0x5
0040e5f1  7a18                      JP LAB_0040e60b
0040e5f3  dd4640                    FLD double ptr [ESI + 0x40]
0040e5f6  d8e2                      FSUB ST0,ST2
0040e5f8  dd5640                    FST double ptr [ESI + 0x40]
0040e5fb  d8d9                      FCOMP
0040e5fd  dfe0                      FNSTSW AX
0040e5ff  f6c405                    TEST AH,0x5
0040e602  7a07                      JP LAB_0040e60b
0040e604  d9cb                      FXCH ST3
0040e606  dd5640                    FST double ptr [ESI + 0x40]
0040e609  d9cb                      FXCH ST3
LAB_0040e60b:
0040e60b  d9ca                      FXCH ST2
0040e60d  dc5640                    FCOM double ptr [ESI + 0x40]
0040e610  dfe0                      FNSTSW AX
0040e612  f6c441                    TEST AH,0x41
0040e615  7518                      JNZ LAB_0040e62f
0040e617  dd4640                    FLD double ptr [ESI + 0x40]
0040e61a  d8c2                      FADD ST0,ST2
0040e61c  dd5640                    FST double ptr [ESI + 0x40]
0040e61f  d8db                      FCOMP ST3
0040e621  dfe0                      FNSTSW AX
0040e623  f6c441                    TEST AH,0x41
0040e626  7507                      JNZ LAB_0040e62f
0040e628  d9cb                      FXCH ST3
0040e62a  dd5640                    FST double ptr [ESI + 0x40]
0040e62d  d9cb                      FXCH ST3
LAB_0040e62f:
0040e62f  d9ca                      FXCH ST2
0040e631  dc5650                    FCOM double ptr [ESI + 0x50]
0040e634  dfe0                      FNSTSW AX
0040e636  f6c405                    TEST AH,0x5
0040e639  7a18                      JP LAB_0040e653
0040e63b  dd4650                    FLD double ptr [ESI + 0x50]
0040e63e  d8e2                      FSUB ST0,ST2
0040e640  dd5650                    FST double ptr [ESI + 0x50]
0040e643  d8d9                      FCOMP
0040e645  dfe0                      FNSTSW AX
0040e647  f6c405                    TEST AH,0x5
0040e64a  7a07                      JP LAB_0040e653
0040e64c  d9cb                      FXCH ST3
0040e64e  dd5650                    FST double ptr [ESI + 0x50]
0040e651  d9cb                      FXCH ST3
LAB_0040e653:
0040e653  d9ca                      FXCH ST2
0040e655  dc5650                    FCOM double ptr [ESI + 0x50]
0040e658  dfe0                      FNSTSW AX
0040e65a  f6c441                    TEST AH,0x41
0040e65d  7518                      JNZ LAB_0040e677
0040e65f  dd4650                    FLD double ptr [ESI + 0x50]
0040e662  d8c2                      FADD ST0,ST2
0040e664  dd5650                    FST double ptr [ESI + 0x50]
0040e667  d8db                      FCOMP ST3
0040e669  dfe0                      FNSTSW AX
0040e66b  f6c441                    TEST AH,0x41
0040e66e  7507                      JNZ LAB_0040e677
0040e670  d9cb                      FXCH ST3
0040e672  dd5650                    FST double ptr [ESI + 0x50]
0040e675  d9cb                      FXCH ST3
LAB_0040e677:
0040e677  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
0040e67d  dd0578834400              FLD double ptr [DAT_00448378]  ; DAT_00448378
0040e683  83f804                    CMP EAX,0x4
0040e686  dd0570834400              FLD double ptr [DAT_00448370]  ; DAT_00448370
0040e68c  7405                      JZ LAB_0040e693
0040e68e  83f806                    CMP EAX,0x6
0040e691  752f                      JNZ LAB_0040e6c2
LAB_0040e693:
0040e693  81baac070000e8030000      CMP dword ptr [EDX + 0x7ac],0x3e8
0040e69d  7523                      JNZ LAB_0040e6c2
0040e69f  d9c9                      FXCH
0040e6a1  dc5640                    FCOM double ptr [ESI + 0x40]
0040e6a4  dfe0                      FNSTSW AX
0040e6a6  f6c405                    TEST AH,0x5
0040e6a9  7b0e                      JNP LAB_0040e6b9
0040e6ab  d9c9                      FXCH
0040e6ad  dc5640                    FCOM double ptr [ESI + 0x40]
0040e6b0  dfe0                      FNSTSW AX
0040e6b2  f6c441                    TEST AH,0x41
0040e6b5  750b                      JNZ LAB_0040e6c2
0040e6b7  d9c9                      FXCH
LAB_0040e6b9:
0040e6b9  c7467028000000            MOV dword ptr [ESI + 0x70],0x28
0040e6c0  d9c9                      FXCH
LAB_0040e6c2:
0040e6c2  dd4660                    FLD double ptr [ESI + 0x60]
0040e6c5  dc4648                    FADD double ptr [ESI + 0x48]
0040e6c8  dd5660                    FST double ptr [ESI + 0x60]
0040e6cb  d8d3                      FCOM ST3
0040e6cd  dfe0                      FNSTSW AX
0040e6cf  f6c405                    TEST AH,0x5
0040e6d2  0f8af9010000              JP LAB_0040e8d1
0040e6d8  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
0040e6de  dddd                      FSTP ST5
0040e6e0  83f803                    CMP EAX,0x3
0040e6e3  dddc                      FSTP ST4
0040e6e5  dddc                      FSTP ST4
0040e6e7  dddb                      FSTP ST3
0040e6e9  ddda                      FSTP ST2
0040e6eb  ddd8                      FSTP ST0
0040e6ed  0f84a1000000              JZ LAB_0040e794
0040e6f3  83f806                    CMP EAX,0x6
0040e6f6  750e                      JNZ LAB_0040e706
0040e6f8  dd4648                    FLD double ptr [ESI + 0x48]
0040e6fb  dc0568834400              FADD double ptr [DAT_00448368]  ; DAT_00448368
0040e701  e98b000000                JMP LAB_0040e791
LAB_0040e706:
0040e706  83f804                    CMP EAX,0x4
0040e709  750b                      JNZ LAB_0040e716
0040e70b  dd4648                    FLD double ptr [ESI + 0x48]
0040e70e  dc05207a4400              FADD double ptr [DAT_00447a20]  ; DAT_00447a20
0040e714  eb7b                      JMP LAB_0040e791
LAB_0040e716:
0040e716  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040e719  69d278010000              IMUL EDX,EDX,0x178
0040e71f  8b840aac070000            MOV EAX,dword ptr [EDX + ECX*0x1 + 0x7ac]
0040e726  3dea030000                CMP EAX,0x3ea
0040e72b  755b                      JNZ LAB_0040e788
0040e72d  83b9f40600007c            CMP dword ptr [ECX + 0x6f4],0x7c
0040e734  750b                      JNZ LAB_0040e741
0040e736  dd4648                    FLD double ptr [ESI + 0x48]
0040e739  dc0560834400              FADD double ptr [DAT_00448360]  ; DAT_00448360
0040e73f  eb50                      JMP LAB_0040e791
LAB_0040e741:
0040e741  3dea030000                CMP EAX,0x3ea
0040e746  7540                      JNZ LAB_0040e788
0040e748  39b9f4060000              CMP dword ptr [ECX + 0x6f4],EDI
0040e74e  750b                      JNZ LAB_0040e75b
0040e750  dd4648                    FLD double ptr [ESI + 0x48]
0040e753  dc0558834400              FADD double ptr [DAT_00448358]  ; DAT_00448358
0040e759  eb36                      JMP LAB_0040e791
LAB_0040e75b:
0040e75b  3dea030000                CMP EAX,0x3ea
0040e760  7526                      JNZ LAB_0040e788
0040e762  83b9f406000065            CMP dword ptr [ECX + 0x6f4],0x65
0040e769  750b                      JNZ LAB_0040e776
0040e76b  dd4648                    FLD double ptr [ESI + 0x48]
0040e76e  dc0568834400              FADD double ptr [DAT_00448368]  ; DAT_00448368
0040e774  eb1b                      JMP LAB_0040e791
LAB_0040e776:
0040e776  3dea030000                CMP EAX,0x3ea
0040e77b  750b                      JNZ LAB_0040e788
0040e77d  dd4648                    FLD double ptr [ESI + 0x48]
0040e780  dc0550834400              FADD double ptr [DAT_00448350]  ; DAT_00448350
0040e786  eb09                      JMP LAB_0040e791
LAB_0040e788:
0040e788  dd4648                    FLD double ptr [ESI + 0x48]
0040e78b  dc0548834400              FADD double ptr [DAT_00448348]  ; DAT_00448348
LAB_0040e791:
0040e791  dd5e48                    FSTP double ptr [ESI + 0x48]
LAB_0040e794:
0040e794  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0040e79b  0f857f070000              JNZ LAB_0040ef20
0040e7a1  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e7a4  8bd0                      MOV EDX,EAX
0040e7a6  69d278010000              IMUL EDX,EDX,0x178
0040e7ac  83bc0aac0700000c          CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0xc
0040e7b4  0f85d9000000              JNZ LAB_0040e893
0040e7ba  3db9000000                CMP EAX,0xb9
0040e7bf  7d78                      JGE LAB_0040e839
0040e7c1  dd0540834400              FLD double ptr [DAT_00448340]  ; DAT_00448340
0040e7c7  bfb5000000                MOV EDI,0xb5
0040e7cc  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e7cf  8d5701                    LEA EDX,[EDI + 0x1]
0040e7d2  dfe0                      FNSTSW AX
0040e7d4  f6c441                    TEST AH,0x41
0040e7d7  7509                      JNZ LAB_0040e7e2
0040e7d9  c74670b4000000            MOV dword ptr [ESI + 0x70],0xb4
0040e7e0  eb2b                      JMP LAB_0040e80d
LAB_0040e7e2:
0040e7e2  dc5648                    FCOM double ptr [ESI + 0x48]
0040e7e5  dfe0                      FNSTSW AX
0040e7e7  f6c441                    TEST AH,0x41
0040e7ea  7505                      JNZ LAB_0040e7f1
0040e7ec  897e70                    MOV dword ptr [ESI + 0x70],EDI
0040e7ef  eb1c                      JMP LAB_0040e80d
LAB_0040e7f1:
0040e7f1  dd0580794400              FLD double ptr [DAT_00447980]  ; DAT_00447980
0040e7f7  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e7fa  dfe0                      FNSTSW AX
0040e7fc  f6c441                    TEST AH,0x41
0040e7ff  7505                      JNZ LAB_0040e806
0040e801  895670                    MOV dword ptr [ESI + 0x70],EDX
0040e804  eb07                      JMP LAB_0040e80d
LAB_0040e806:
0040e806  c74670b7000000            MOV dword ptr [ESI + 0x70],0xb7
LAB_0040e80d:
0040e80d  83be2003000000            CMP dword ptr [ESI + 0x320],0x0
0040e814  7d7d                      JGE LAB_0040e893
0040e816  dd0538834400              FLD double ptr [DAT_00448338]  ; DAT_00448338
0040e81c  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e81f  dfe0                      FNSTSW AX
0040e821  f6c441                    TEST AH,0x41
0040e824  7b0e                      JNP LAB_0040e834
0040e826  833dd00b450006            CMP dword ptr [DAT_00450bd0],0x6  ; DAT_00450bd0
0040e82d  7c05                      JL LAB_0040e834
0040e82f  895670                    MOV dword ptr [ESI + 0x70],EDX
0040e832  eb5f                      JMP LAB_0040e893
LAB_0040e834:
0040e834  897e70                    MOV dword ptr [ESI + 0x70],EDI
0040e837  eb5a                      JMP LAB_0040e893
LAB_0040e839:
0040e839  3dbf000000                CMP EAX,0xbf
0040e83e  7d53                      JGE LAB_0040e893
0040e840  3db9000000                CMP EAX,0xb9
0040e845  7e4c                      JLE LAB_0040e893
0040e847  dd0540834400              FLD double ptr [DAT_00448340]  ; DAT_00448340
0040e84d  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e850  dfe0                      FNSTSW AX
0040e852  f6c441                    TEST AH,0x41
0040e855  7509                      JNZ LAB_0040e860
0040e857  c74670ba000000            MOV dword ptr [ESI + 0x70],0xba
0040e85e  eb33                      JMP LAB_0040e893
LAB_0040e860:
0040e860  dc5648                    FCOM double ptr [ESI + 0x48]
0040e863  dfe0                      FNSTSW AX
0040e865  f6c441                    TEST AH,0x41
0040e868  7509                      JNZ LAB_0040e873
0040e86a  c74670bb000000            MOV dword ptr [ESI + 0x70],0xbb
0040e871  eb20                      JMP LAB_0040e893
LAB_0040e873:
0040e873  dd0580794400              FLD double ptr [DAT_00447980]  ; DAT_00447980
0040e879  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e87c  dfe0                      FNSTSW AX
0040e87e  f6c441                    TEST AH,0x41
0040e881  7509                      JNZ LAB_0040e88c
0040e883  c74670bc000000            MOV dword ptr [ESI + 0x70],0xbc
0040e88a  eb07                      JMP LAB_0040e893
LAB_0040e88c:
0040e88c  c74670bd000000            MOV dword ptr [ESI + 0x70],0xbd
LAB_0040e893:
0040e893  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e896  8bd0                      MOV EDX,EAX
0040e898  69d278010000              IMUL EDX,EDX,0x178
0040e89e  83bc0aac07000012          CMP dword ptr [EDX + ECX*0x1 + 0x7ac],0x12
0040e8a6  0f8574060000              JNZ LAB_0040ef20
0040e8ac  3dcd000000                CMP EAX,0xcd
0040e8b1  0f8d69060000              JGE LAB_0040ef20
0040e8b7  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e8ba  dfe0                      FNSTSW AX
0040e8bc  f6c405                    TEST AH,0x5
0040e8bf  0f8a5d060000              JP LAB_0040ef22
0040e8c5  c74670cd000000            MOV dword ptr [ESI + 0x70],0xcd
0040e8cc  e951060000                JMP LAB_0040ef22
LAB_0040e8d1:
0040e8d1  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e8d4  dddc                      FSTP ST4
0040e8d6  69c078010000              IMUL EAX,EAX,0x178
0040e8dc  83bc082c08000002          CMP dword ptr [EAX + ECX*0x1 + 0x82c],0x2
0040e8e4  8d1408                    LEA EDX,[EAX + ECX*0x1]
0040e8e7  0f8425060000              JZ LAB_0040ef12
0040e8ed  8b81f8060000              MOV EAX,dword ptr [ECX + 0x6f8]
0040e8f3  33ff                      XOR EDI,EDI
0040e8f5  3bc7                      CMP EAX,EDI
0040e8f7  0f8556030000              JNZ LAB_0040ec53
0040e8fd  ddda                      FSTP ST2
0040e8ff  d9ca                      FXCH ST2
0040e901  d8db                      FCOMP ST3
0040e903  dfe0                      FNSTSW AX
0040e905  dd05407a4400              FLD double ptr [DAT_00447a40]  ; DAT_00447a40
0040e90b  f6c441                    TEST AH,0x41
0040e90e  dd05507a4400              FLD double ptr [DAT_00447a50]  ; DAT_00447a50
0040e914  dd0530834400              FLD double ptr [DAT_00448330]  ; DAT_00448330
0040e91a  0f8565010000              JNZ LAB_0040ea85
0040e920  d9cd                      FXCH ST5
0040e922  dc5648                    FCOM double ptr [ESI + 0x48]
0040e925  dfe0                      FNSTSW AX
0040e927  f6c405                    TEST AH,0x5
0040e92a  0f8a62010000              JP LAB_0040ea92
0040e930  83baac0700000d            CMP dword ptr [EDX + 0x7ac],0xd
0040e937  0f8555010000              JNZ LAB_0040ea92
0040e93d  dd0550794400              FLD double ptr [DAT_00447950]  ; DAT_00447950
0040e943  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040e946  dfe0                      FNSTSW AX
0040e948  f6c405                    TEST AH,0x5
0040e94b  7b32                      JNP LAB_0040e97f
0040e94d  d9cc                      FXCH ST4
0040e94f  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040e952  dfe0                      FNSTSW AX
0040e954  f6c405                    TEST AH,0x5
0040e957  7b28                      JNP LAB_0040e981
0040e959  d9ca                      FXCH ST2
0040e95b  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040e95e  dfe0                      FNSTSW AX
0040e960  f6c441                    TEST AH,0x41
0040e963  741e                      JZ LAB_0040e983
0040e965  ddd9                      FSTP ST1
0040e967  ddda                      FSTP ST2
0040e969  d9ca                      FXCH ST2
0040e96b  dd5660                    FST double ptr [ESI + 0x60]
0040e96e  dd5648                    FST double ptr [ESI + 0x48]
0040e971  dd4640                    FLD double ptr [ESI + 0x40]
0040e974  d8f2                      FDIV ST0,ST2
0040e976  dd5e40                    FSTP double ptr [ESI + 0x40]
0040e979  d9ca                      FXCH ST2
0040e97b  d9c9                      FXCH
0040e97d  eb64                      JMP LAB_0040e9e3
LAB_0040e97f:
0040e97f  dddc                      FSTP ST4
LAB_0040e981:
0040e981  ddda                      FSTP ST2
LAB_0040e983:
0040e983  8bbe40030000              MOV EDI,dword ptr [ESI + 0x340]
0040e989  85ff                      TEST EDI,EDI
0040e98b  7509                      JNZ LAB_0040e996
0040e98d  8386fc020000f6            ADD dword ptr [ESI + 0x2fc],-0xa
0040e994  eb0e                      JMP LAB_0040e9a4
LAB_0040e996:
0040e996  b818fcffff                MOV EAX,0xfffffc18
0040e99b  99                        CDQ
0040e99c  f7ff                      IDIV EDI
0040e99e  0186fc020000              ADD dword ptr [ESI + 0x2fc],EAX
LAB_0040e9a4:
0040e9a4  d9cc                      FXCH ST4
0040e9a6  dd5660                    FST double ptr [ESI + 0x60]
0040e9a9  dd0528834400              FLD double ptr [DAT_00448328]  ; DAT_00448328
0040e9af  dd5e48                    FSTP double ptr [ESI + 0x48]
0040e9b2  d9c9                      FXCH
0040e9b4  dc5640                    FCOM double ptr [ESI + 0x40]
0040e9b7  dfe0                      FNSTSW AX
0040e9b9  f6c405                    TEST AH,0x5
0040e9bc  7a05                      JP LAB_0040e9c3
0040e9be  dd5e40                    FSTP double ptr [ESI + 0x40]
0040e9c1  eb02                      JMP LAB_0040e9c5
LAB_0040e9c3:
0040e9c3  ddd8                      FSTP ST0
LAB_0040e9c5:
0040e9c5  d9ca                      FXCH ST2
0040e9c7  dc5640                    FCOM double ptr [ESI + 0x40]
0040e9ca  dfe0                      FNSTSW AX
0040e9cc  f6c441                    TEST AH,0x41
0040e9cf  7505                      JNZ LAB_0040e9d6
0040e9d1  dd5e40                    FSTP double ptr [ESI + 0x40]
0040e9d4  eb02                      JMP LAB_0040e9d8
LAB_0040e9d6:
0040e9d6  ddd8                      FSTP ST0
LAB_0040e9d8:
0040e9d8  d9c9                      FXCH
0040e9da  c74670b9000000            MOV dword ptr [ESI + 0x70],0xb9
0040e9e1  d9ca                      FXCH ST2
LAB_0040e9e3:
0040e9e3  d9ca                      FXCH ST2
0040e9e5  dc5660                    FCOM double ptr [ESI + 0x60]
0040e9e8  dfe0                      FNSTSW AX
0040e9ea  f6c405                    TEST AH,0x5
0040e9ed  7a18                      JP LAB_0040ea07
0040e9ef  dc5648                    FCOM double ptr [ESI + 0x48]
0040e9f2  dfe0                      FNSTSW AX
0040e9f4  f6c444                    TEST AH,0x44
0040e9f7  7a0e                      JP LAB_0040ea07
0040e9f9  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040e9fc  3dd4000000                CMP EAX,0xd4
0040ea01  0f8498000000              JZ LAB_0040ea9f
LAB_0040ea07:
0040ea07  d9c9                      FXCH
0040ea09  bf12000000                MOV EDI,0x12
0040ea0e  dc5660                    FCOM double ptr [ESI + 0x60]
0040ea11  dfe0                      FNSTSW AX
0040ea13  f6c405                    TEST AH,0x5
0040ea16  0f8abf000000              JP LAB_0040eadb
0040ea1c  dc5648                    FCOM double ptr [ESI + 0x48]
0040ea1f  dfe0                      FNSTSW AX
0040ea21  f6c405                    TEST AH,0x5
0040ea24  0f8ab1000000              JP LAB_0040eadb
0040ea2a  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040ea2d  8bd0                      MOV EDX,EAX
0040ea2f  69d278010000              IMUL EDX,EDX,0x178
0040ea35  8b940aac070000            MOV EDX,dword ptr [EDX + ECX*0x1 + 0x7ac]
0040ea3c  83fa0c                    CMP EDX,0xc
0040ea3f  0f8496000000              JZ LAB_0040eadb
0040ea45  3bd7                      CMP EDX,EDI
0040ea47  0f848e000000              JZ LAB_0040eadb
0040ea4d  ddd8                      FSTP ST0
LAB_0040ea4f:
0040ea4f  dd5660                    FST double ptr [ESI + 0x60]
0040ea52  8bd0                      MOV EDX,EAX
0040ea54  dd5e48                    FSTP double ptr [ESI + 0x48]
0040ea57  69d278010000              IMUL EDX,EDX,0x178
0040ea5d  dc7e40                    FDIVR double ptr [ESI + 0x40]
0040ea60  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ea63  8b8c0aac070000            MOV ECX,dword ptr [EDX + ECX*0x1 + 0x7ac]
0040ea6a  83f964                    CMP ECX,0x64
0040ea6d  7534                      JNZ LAB_0040eaa3
0040ea6f  c746705e000000            MOV dword ptr [ESI + 0x70],0x5e
0040ea76  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
0040ea80  e99d040000                JMP LAB_0040ef22
LAB_0040ea85:
0040ea85  ddd9                      FSTP ST1
0040ea87  ddd8                      FSTP ST0
0040ea89  ddda                      FSTP ST2
0040ea8b  ddd8                      FSTP ST0
0040ea8d  e951ffffff                JMP LAB_0040e9e3
LAB_0040ea92:
0040ea92  ddd9                      FSTP ST1
0040ea94  dddc                      FSTP ST4
0040ea96  ddda                      FSTP ST2
0040ea98  ddd8                      FSTP ST0
0040ea9a  e944ffffff                JMP LAB_0040e9e3
LAB_0040ea9f:
0040ea9f  ddd9                      FSTP ST1
0040eaa1  ebac                      JMP LAB_0040ea4f
LAB_0040eaa3:
0040eaa3  3dd4000000                CMP EAX,0xd4
0040eaa8  741b                      JZ LAB_0040eac5
0040eaaa  83f906                    CMP ECX,0x6
0040eaad  7416                      JZ LAB_0040eac5
0040eaaf  c74670db000000            MOV dword ptr [ESI + 0x70],0xdb
0040eab6  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
0040eac0  e95d040000                JMP LAB_0040ef22
LAB_0040eac5:
0040eac5  c74670d7000000            MOV dword ptr [ESI + 0x70],0xd7
0040eacc  c7868800000000000000      MOV dword ptr [ESI + 0x88],0x0
0040ead6  e947040000                JMP LAB_0040ef22
LAB_0040eadb:
0040eadb  ddd9                      FSTP ST1
0040eadd  ddd9                      FSTP ST1
0040eadf  dc5660                    FCOM double ptr [ESI + 0x60]
0040eae2  dfe0                      FNSTSW AX
0040eae4  f6c405                    TEST AH,0x5
0040eae7  0f8a33040000              JP LAB_0040ef20
0040eaed  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040eaf0  dfe0                      FNSTSW AX
0040eaf2  f6c405                    TEST AH,0x5
0040eaf5  0f8a27040000              JP LAB_0040ef22
0040eafb  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040eafe  69c078010000              IMUL EAX,EAX,0x178
0040eb04  8b8c08ac070000            MOV ECX,dword ptr [EAX + ECX*0x1 + 0x7ac]
0040eb0b  83f90c                    CMP ECX,0xc
0040eb0e  7408                      JZ LAB_0040eb18
0040eb10  3bcf                      CMP ECX,EDI
0040eb12  0f850a040000              JNZ LAB_0040ef22
LAB_0040eb18:
0040eb18  8b4e10                    MOV ECX,dword ptr [ESI + 0x10]
0040eb1b  6a06                      PUSH 0x6
0040eb1d  51                        PUSH ECX
0040eb1e  e86d850000                CALL FUN_00417090  ; FUN_00417090
0040eb23  8b8620030000              MOV EAX,dword ptr [ESI + 0x320]
0040eb29  33db                      XOR EBX,EBX
0040eb2b  83c408                    ADD ESP,0x8
0040eb2e  3bc3                      CMP EAX,EBX
0040eb30  7432                      JZ LAB_0040eb64
0040eb32  7d08                      JGE LAB_0040eb3c
0040eb34  f7d8                      NEG EAX
0040eb36  898620030000              MOV dword ptr [ESI + 0x320],EAX
LAB_0040eb3c:
0040eb3c  8b8e40030000              MOV ECX,dword ptr [ESI + 0x340]
0040eb42  3bcb                      CMP ECX,EBX
0040eb44  8b8620030000              MOV EAX,dword ptr [ESI + 0x320]
0040eb4a  7e06                      JLE LAB_0040eb52
0040eb4c  6bc064                    IMUL EAX,EAX,0x64
0040eb4f  99                        CDQ
0040eb50  f7f9                      IDIV ECX
LAB_0040eb52:
0040eb52  2986fc020000              SUB dword ptr [ESI + 0x2fc],EAX
0040eb58  298600030000              SUB dword ptr [ESI + 0x300],EAX
0040eb5e  899e20030000              MOV dword ptr [ESI + 0x320],EBX
LAB_0040eb64:
0040eb64  dd0520834400              FLD double ptr [DAT_00448320]  ; DAT_00448320
0040eb6a  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040eb6d  dfe0                      FNSTSW AX
0040eb6f  f6c405                    TEST AH,0x5
0040eb72  7b6c                      JNP LAB_0040ebe0
0040eb74  dd0578834400              FLD double ptr [DAT_00448378]  ; DAT_00448378
0040eb7a  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040eb7d  dfe0                      FNSTSW AX
0040eb7f  f6c405                    TEST AH,0x5
0040eb82  7b5c                      JNP LAB_0040ebe0
0040eb84  dd0570834400              FLD double ptr [DAT_00448370]  ; DAT_00448370
0040eb8a  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040eb8d  dfe0                      FNSTSW AX
0040eb8f  f6c441                    TEST AH,0x41
0040eb92  744c                      JZ LAB_0040ebe0
0040eb94  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040eb97  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040eb9d  8bd0                      MOV EDX,EAX
0040eb9f  69d278010000              IMUL EDX,EDX,0x178
0040eba5  39bc0aac070000            CMP dword ptr [EDX + ECX*0x1 + 0x7ac],EDI
0040ebac  7432                      JZ LAB_0040ebe0
0040ebae  d9ee                      FLDZ
0040ebb0  33d2                      XOR EDX,EDX
0040ebb2  dd5660                    FST double ptr [ESI + 0x60]
0040ebb5  3dba000000                CMP EAX,0xba
0040ebba  dd5e48                    FSTP double ptr [ESI + 0x48]
0040ebbd  0f9dc2                    SETGE DL
0040ebc0  dd4640                    FLD double ptr [ESI + 0x40]
0040ebc3  899e88000000              MOV dword ptr [ESI + 0x88],EBX
0040ebc9  dc35407a4400              FDIV double ptr [DAT_00447a40]  ; DAT_00447a40
0040ebcf  81c2e6000000              ADD EDX,0xe6
0040ebd5  895670                    MOV dword ptr [ESI + 0x70],EDX
0040ebd8  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ebdb  e942030000                JMP LAB_0040ef22
LAB_0040ebe0:
0040ebe0  d9ee                      FLDZ
0040ebe2  dd5e60                    FSTP double ptr [ESI + 0x60]
0040ebe5  dd0528834400              FLD double ptr [DAT_00448328]  ; DAT_00448328
0040ebeb  dd5e48                    FSTP double ptr [ESI + 0x48]
0040ebee  dd05507a4400              FLD double ptr [DAT_00447a50]  ; DAT_00447a50
0040ebf4  dc5640                    FCOM double ptr [ESI + 0x40]
0040ebf7  dfe0                      FNSTSW AX
0040ebf9  f6c405                    TEST AH,0x5
0040ebfc  7a05                      JP LAB_0040ec03
0040ebfe  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ec01  eb02                      JMP LAB_0040ec05
LAB_0040ec03:
0040ec03  ddd8                      FSTP ST0
LAB_0040ec05:
0040ec05  dd0530834400              FLD double ptr [DAT_00448330]  ; DAT_00448330
0040ec0b  dc5640                    FCOM double ptr [ESI + 0x40]
0040ec0e  dfe0                      FNSTSW AX
0040ec10  f6c441                    TEST AH,0x41
0040ec13  7505                      JNZ LAB_0040ec1a
0040ec15  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ec18  eb02                      JMP LAB_0040ec1c
LAB_0040ec1a:
0040ec1a  ddd8                      FSTP ST0
LAB_0040ec1c:
0040ec1c  8b4670                    MOV EAX,dword ptr [ESI + 0x70]
0040ec1f  3dba000000                CMP EAX,0xba
0040ec24  7c21                      JL LAB_0040ec47
0040ec26  8b8e68030000              MOV ECX,dword ptr [ESI + 0x368]
0040ec2c  69c078010000              IMUL EAX,EAX,0x178
0040ec32  39bc08ac070000            CMP dword ptr [EAX + ECX*0x1 + 0x7ac],EDI
0040ec39  740c                      JZ LAB_0040ec47
0040ec3b  c74670bf000000            MOV dword ptr [ESI + 0x70],0xbf
0040ec42  e9db020000                JMP LAB_0040ef22
LAB_0040ec47:
0040ec47  c74670b9000000            MOV dword ptr [ESI + 0x70],0xb9
0040ec4e  e9cf020000                JMP LAB_0040ef22
LAB_0040ec53:
0040ec53  3bc3                      CMP EAX,EBX
0040ec55  ddd8                      FSTP ST0
0040ec57  0f85b9000000              JNZ LAB_0040ed16
0040ec5d  ddd8                      FSTP ST0
0040ec5f  ddd8                      FSTP ST0
0040ec61  d8d9                      FCOMP
0040ec63  dfe0                      FNSTSW AX
0040ec65  f6c441                    TEST AH,0x41
0040ec68  0f85b0020000              JNZ LAB_0040ef1e
0040ec6e  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040ec71  dfe0                      FNSTSW AX
0040ec73  f6c405                    TEST AH,0x5
0040ec76  0f8aa4020000              JP LAB_0040ef20
0040ec7c  8b8194000000              MOV EAX,dword ptr [ECX + 0x94]
0040ec82  dd5660                    FST double ptr [ESI + 0x60]
0040ec85  dd0518834400              FLD double ptr [DAT_00448318]  ; DAT_00448318
0040ec8b  29861c030000              SUB dword ptr [ESI + 0x31c],EAX
0040ec91  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040ec94  dfe0                      FNSTSW AX
0040ec96  f6c405                    TEST AH,0x5
0040ec99  7a57                      JP LAB_0040ecf2
0040ec9b  81baac070000ea030000      CMP dword ptr [EDX + 0x7ac],0x3ea
0040eca5  7563                      JNZ LAB_0040ed0a
0040eca7  2a9e80000000              SUB BL,byte ptr [ESI + 0x80]
0040ecad  ddd8                      FSTP ST0
0040ecaf  dd0540834400              FLD double ptr [DAT_00448340]  ; DAT_00448340
0040ecb5  c7467007000000            MOV dword ptr [ESI + 0x70],0x7
0040ecbc  dd5e48                    FSTP double ptr [ESI + 0x48]
0040ecbf  889e80000000              MOV byte ptr [ESI + 0x80],BL
0040ecc5  dd4640                    FLD double ptr [ESI + 0x40]
0040ecc8  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
LAB_0040ecce:
0040ecce  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ecd1  8b89a8000000              MOV ECX,dword ptr [ECX + 0xa8]
0040ecd7  83f9ff                    CMP ECX,-0x1
0040ecda  0f8e42020000              JLE LAB_0040ef22
0040ece0  51                        PUSH ECX
0040ece1  8b4e10                    MOV ECX,dword ptr [ESI + 0x10]
0040ece4  51                        PUSH ECX
0040ece5  e8c6820000                CALL FUN_00416fb0  ; FUN_00416fb0
0040ecea  83c408                    ADD ESP,0x8
0040eced  e930020000                JMP LAB_0040ef22
LAB_0040ecf2:
0040ecf2  81baac070000ea030000      CMP dword ptr [EDX + 0x7ac],0x3ea
0040ecfc  750c                      JNZ LAB_0040ed0a
0040ecfe  c7467046000000            MOV dword ptr [ESI + 0x70],0x46
0040ed05  e9b5000000                JMP LAB_0040edbf
LAB_0040ed0a:
0040ed0a  c746703c000000            MOV dword ptr [ESI + 0x70],0x3c
0040ed11  e9a9000000                JMP LAB_0040edbf
LAB_0040ed16:
0040ed16  83f804                    CMP EAX,0x4
0040ed19  0f84f6000000              JZ LAB_0040ee15
0040ed1f  83f806                    CMP EAX,0x6
0040ed22  0f84ed000000              JZ LAB_0040ee15
0040ed28  83f802                    CMP EAX,0x2
0040ed2b  0f85a8000000              JNZ LAB_0040edd9
0040ed31  ddd9                      FSTP ST1
0040ed33  d9c9                      FXCH
0040ed35  d8da                      FCOMP ST2
0040ed37  dfe0                      FNSTSW AX
0040ed39  ddd9                      FSTP ST1
0040ed3b  f6c441                    TEST AH,0x41
0040ed3e  0f85d6010000              JNZ LAB_0040ef1a
0040ed44  83861c030000ff            ADD dword ptr [ESI + 0x31c],-0x1
0040ed4b  d9c9                      FXCH
0040ed4d  8b961c030000              MOV EDX,dword ptr [ESI + 0x31c]
0040ed53  dd5660                    FST double ptr [ESI + 0x60]
0040ed56  d9c9                      FXCH
0040ed58  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040ed5b  dfe0                      FNSTSW AX
0040ed5d  f6c405                    TEST AH,0x5
0040ed60  7a40                      JP LAB_0040eda2
0040ed62  8b89a8000000              MOV ECX,dword ptr [ECX + 0xa8]
0040ed68  ddd8                      FSTP ST0
0040ed6a  83f9ff                    CMP ECX,-0x1
0040ed6d  7e0d                      JLE LAB_0040ed7c
0040ed6f  8b5610                    MOV EDX,dword ptr [ESI + 0x10]
0040ed72  51                        PUSH ECX
0040ed73  52                        PUSH EDX
0040ed74  e837820000                CALL FUN_00416fb0  ; FUN_00416fb0
0040ed79  83c408                    ADD ESP,0x8
LAB_0040ed7c:
0040ed7c  dd0508834400              FLD double ptr [DAT_00448308]  ; DAT_00448308
0040ed82  2a9e80000000              SUB BL,byte ptr [ESI + 0x80]
0040ed88  dd5e48                    FSTP double ptr [ESI + 0x48]
0040ed8b  dd4640                    FLD double ptr [ESI + 0x40]
0040ed8e  889e80000000              MOV byte ptr [ESI + 0x80],BL
0040ed94  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
0040ed9a  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ed9d  e980010000                JMP LAB_0040ef22
LAB_0040eda2:
0040eda2  8bc2                      MOV EAX,EDX
0040eda4  2b8194000000              SUB EAX,dword ptr [ECX + 0x94]
0040edaa  89861c030000              MOV dword ptr [ESI + 0x31c],EAX
0040edb0  7906                      JNS LAB_0040edb8
0040edb2  89be1c030000              MOV dword ptr [ESI + 0x31c],EDI
LAB_0040edb8:
0040edb8  c7467014000000            MOV dword ptr [ESI + 0x70],0x14
LAB_0040edbf:
0040edbf  dd5e48                    FSTP double ptr [ESI + 0x48]
0040edc2  89be88000000              MOV dword ptr [ESI + 0x88],EDI
0040edc8  dd4640                    FLD double ptr [ESI + 0x40]
0040edcb  dc0d10834400              FMUL double ptr [DAT_00448310]  ; DAT_00448310
0040edd1  dd5e40                    FSTP double ptr [ESI + 0x40]
0040edd4  e949010000                JMP LAB_0040ef22
LAB_0040edd9:
0040edd9  81b9f4060000e7030000      CMP dword ptr [ECX + 0x6f4],0x3e7
0040ede3  dddb                      FSTP ST3
0040ede5  ddda                      FSTP ST2
0040ede7  0f852b010000              JNZ LAB_0040ef18
0040eded  ded9                      FCOMPP
0040edef  dfe0                      FNSTSW AX
0040edf1  f6c441                    TEST AH,0x41
0040edf4  0f8526010000              JNZ LAB_0040ef20
0040edfa  dd5660                    FST double ptr [ESI + 0x60]
0040edfd  c7467065000000            MOV dword ptr [ESI + 0x70],0x65
0040ee04  dd5648                    FST double ptr [ESI + 0x48]
0040ee07  89be88000000              MOV dword ptr [ESI + 0x88],EDI
0040ee0d  dd5e40                    FSTP double ptr [ESI + 0x40]
0040ee10  e90d010000                JMP LAB_0040ef22
LAB_0040ee15:
0040ee15  ddd8                      FSTP ST0
0040ee17  ddd8                      FSTP ST0
0040ee19  d8d9                      FCOMP
0040ee1b  dfe0                      FNSTSW AX
0040ee1d  f6c441                    TEST AH,0x41
0040ee20  0f85f8000000              JNZ LAB_0040ef1e
0040ee26  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040ee29  dfe0                      FNSTSW AX
0040ee2b  f6c405                    TEST AH,0x5
0040ee2e  0f8aec000000              JP LAB_0040ef20
0040ee34  8b8194000000              MOV EAX,dword ptr [ECX + 0x94]
0040ee3a  29861c030000              SUB dword ptr [ESI + 0x31c],EAX
0040ee40  83b9f806000006            CMP dword ptr [ECX + 0x6f8],0x6
0040ee47  7512                      JNZ LAB_0040ee5b
0040ee49  39befc020000              CMP dword ptr [ESI + 0x2fc],EDI
0040ee4f  7f0a                      JG LAB_0040ee5b
0040ee51  c7861c030000ffffffff      MOV dword ptr [ESI + 0x31c],0xffffffff
LAB_0040ee5b:
0040ee5b  dd5660                    FST double ptr [ESI + 0x60]
0040ee5e  dd0500834400              FLD double ptr [DAT_00448300]  ; DAT_00448300
0040ee64  dc5e48                    FCOMP double ptr [ESI + 0x48]
0040ee67  dfe0                      FNSTSW AX
0040ee69  dd05f8824400              FLD double ptr [DAT_004482f8]  ; DAT_004482f8
0040ee6f  f6c405                    TEST AH,0x5
0040ee72  7b1a                      JNP LAB_0040ee8e
0040ee74  dc5640                    FCOM double ptr [ESI + 0x40]
0040ee77  dfe0                      FNSTSW AX
0040ee79  f6c441                    TEST AH,0x41
0040ee7c  7410                      JZ LAB_0040ee8e
0040ee7e  dd05007a4400              FLD double ptr [DAT_00447a00]  ; DAT_00447a00
0040ee84  dc5e40                    FCOMP double ptr [ESI + 0x40]
0040ee87  dfe0                      FNSTSW AX
0040ee89  f6c405                    TEST AH,0x5
0040ee8c  7a14                      JP LAB_0040eea2
LAB_0040ee8e:
0040ee8e  8b82ac070000              MOV EAX,dword ptr [EDX + 0x7ac]
0040ee94  3dea030000                CMP EAX,0x3ea
0040ee99  743c                      JZ LAB_0040eed7
0040ee9b  3de8030000                CMP EAX,0x3e8
0040eea0  7435                      JZ LAB_0040eed7
LAB_0040eea2:
0040eea2  81baac070000ea030000      CMP dword ptr [EDX + 0x7ac],0x3ea
0040eeac  ddd8                      FSTP ST0
0040eeae  dd5e48                    FSTP double ptr [ESI + 0x48]
0040eeb1  89be88000000              MOV dword ptr [ESI + 0x88],EDI
0040eeb7  dd4640                    FLD double ptr [ESI + 0x40]
0040eeba  dc0dd0794400              FMUL double ptr [DAT_004479d0]  ; DAT_004479d0
0040eec0  dd5e40                    FSTP double ptr [ESI + 0x40]
0040eec3  7509                      JNZ LAB_0040eece
0040eec5  c7467046000000            MOV dword ptr [ESI + 0x70],0x46
0040eecc  eb54                      JMP LAB_0040ef22
LAB_0040eece:
0040eece  c746703c000000            MOV dword ptr [ESI + 0x70],0x3c
0040eed5  eb4b                      JMP LAB_0040ef22
LAB_0040eed7:
0040eed7  ddd9                      FSTP ST1
0040eed9  897e70                    MOV dword ptr [ESI + 0x70],EDI
0040eedc  dd4648                    FLD double ptr [ESI + 0x48]
0040eedf  dc0df0824400              FMUL double ptr [DAT_004482f0]  ; DAT_004482f0
0040eee5  dd5648                    FST double ptr [ESI + 0x48]
0040eee8  d8d9                      FCOMP
0040eeea  dfe0                      FNSTSW AX
0040eeec  f6c405                    TEST AH,0x5
0040eeef  7a11                      JP LAB_0040ef02
0040eef1  dd5e48                    FSTP double ptr [ESI + 0x48]
0040eef4  dd4640                    FLD double ptr [ESI + 0x40]
0040eef7  dc0dd0794400              FMUL double ptr [DAT_004479d0]  ; DAT_004479d0
0040eefd  e9ccfdffff                JMP LAB_0040ecce
LAB_0040ef02:
0040ef02  ddd8                      FSTP ST0
0040ef04  dd4640                    FLD double ptr [ESI + 0x40]
0040ef07  dc0dd0794400              FMUL double ptr [DAT_004479d0]  ; DAT_004479d0
0040ef0d  e9bcfdffff                JMP LAB_0040ecce
LAB_0040ef12:
0040ef12  dddc                      FSTP ST4
0040ef14  ddda                      FSTP ST2
0040ef16  dddb                      FSTP ST3
LAB_0040ef18:
0040ef18  ddd8                      FSTP ST0
LAB_0040ef1a:
0040ef1a  ddd9                      FSTP ST1
0040ef1c  eb02                      JMP LAB_0040ef20
LAB_0040ef1e:
0040ef1e  ddd8                      FSTP ST0
LAB_0040ef20:
0040ef20  ddd8                      FSTP ST0
LAB_0040ef22:
0040ef22  dd4658                    FLD double ptr [ESI + 0x58]
0040ef25  e8a6610300                CALL FUN_004450d0  ; FUN_004450d0
0040ef2a  dd4660                    FLD double ptr [ESI + 0x60]
0040ef2d  894610                    MOV dword ptr [ESI + 0x10],EAX
0040ef30  e89b610300                CALL FUN_004450d0  ; FUN_004450d0
0040ef35  dd4668                    FLD double ptr [ESI + 0x68]
0040ef38  894614                    MOV dword ptr [ESI + 0x14],EAX
0040ef3b  e890610300                CALL FUN_004450d0  ; FUN_004450d0
0040ef40  8b5670                    MOV EDX,dword ptr [ESI + 0x70]
0040ef43  69d278010000              IMUL EDX,EDX,0x178
0040ef49  894618                    MOV dword ptr [ESI + 0x18],EAX
0040ef4c  8b8668030000              MOV EAX,dword ptr [ESI + 0x368]
0040ef52  83bc02ac0700000c          CMP dword ptr [EDX + EAX*0x1 + 0x7ac],0xc
0040ef5a  5f                        POP EDI
0040ef5b  5b                        POP EBX
0040ef5c  740a                      JZ LAB_0040ef68
0040ef5e  c7862003000000000000      MOV dword ptr [ESI + 0x320],0x0
LAB_0040ef68:
0040ef68  5e                        POP ESI
0040ef69  59                        POP ECX
0040ef6a  c3                        RET
