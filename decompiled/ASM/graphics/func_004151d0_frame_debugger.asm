; Function: frame_debugger (FUN_004151d0)
; Entry: 0x004151d0
; Size: 6785 bytes

FUN_004151d0:
004151d0  6aff                      PUSH -0x1
004151d2  68ee5d4400                PUSH LAB_00445dee
004151d7  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
004151dd  50                        PUSH EAX
004151de  81ec44010000              SUB ESP,0x144
004151e4  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004151e9  33c4                      XOR EAX,ESP
004151eb  89842440010000            MOV dword ptr [ESP + local_10],EAX
004151f2  53                        PUSH EBX
004151f3  55                        PUSH EBP
004151f4  56                        PUSH ESI
004151f5  57                        PUSH EDI
004151f6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
004151fb  33c4                      XOR EAX,ESP
004151fd  50                        PUSH EAX
004151fe  8d842458010000            LEA EAX,[ESP + 0x158]
00415205  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0041520b  8b84246c010000            MOV EAX,dword ptr [ESP + Stack[0x8]]
00415212  8b8c2470010000            MOV ECX,dword ptr [ESP + Stack[0xc]]
00415219  8b942474010000            MOV EDX,dword ptr [ESP + Stack[0x10]]
00415220  8bb42468010000            MOV ESI,dword ptr [ESP + Stack[0x4]]
00415227  8b9c247c010000            MOV EBX,dword ptr [ESP + Stack[0x18]]
0041522e  8944241c                  MOV dword ptr [ESP + local_148],EAX
00415232  a174f84400                MOV EAX,[DAT_0044f874]  ; DAT_0044f874
00415237  83c001                    ADD EAX,0x1
0041523a  2501000080                AND EAX,0x80000001
0041523f  894c2424                  MOV dword ptr [ESP + local_140],ECX
00415243  89542420                  MOV dword ptr [ESP + local_144],EDX
00415247  7905                      JNS LAB_0041524e
00415249  48                        DEC EAX
0041524a  83c8fe                    OR EAX,0xfffffffe
0041524d  40                        INC EAX
LAB_0041524e:
0041524e  bf01000000                MOV EDI,0x1
00415253  33ed                      XOR EBP,EBP
00415255  393d1cd04400              CMP dword ptr [DAT_0044d01c],EDI  ; DAT_0044d01c
0041525b  a374f84400                MOV [DAT_0044f874],EAX  ; DAT_0044f874
00415260  7574                      JNZ LAB_004152d6
00415262  68501f0000                PUSH 0x1f50
00415267  892d1cd04400              MOV dword ptr [DAT_0044d01c],EBP  ; DAT_0044d01c
0041526d  e83afe0200                CALL operator_new  ; operator_new
00415272  83c404                    ADD ESP,0x4
00415275  89442418                  MOV dword ptr [ESP + local_14c],EAX
00415279  3bc5                      CMP EAX,EBP
0041527b  89ac2460010000            MOV dword ptr [ESP + local_4],EBP
00415282  7411                      JZ LAB_00415295
00415284  55                        PUSH EBP
00415285  683c904400                PUSH s_LF2_CURSOR2_0044903c  ; s_LF2_CURSOR2_0044903c, str="LF2_CURSOR2"
0041528a  6a40                      PUSH 0x40
0041528c  8bc8                      MOV ECX,EAX
0041528e  e8bd9b0200                CALL FUN_0043ee50  ; FUN_0043ee50
00415293  eb02                      JMP LAB_00415297
LAB_00415295:
00415295  33c0                      XOR EAX,EAX
LAB_00415297:
00415297  6820040000                PUSH 0x420
0041529c  c7842464010000ffffffff    MOV dword ptr [ESP + local_4],0xffffffff
004152a7  a324f84400                MOV [DAT_0044f824],EAX  ; DAT_0044f824
004152ac  e8fbfd0200                CALL operator_new  ; operator_new
004152b1  8bf8                      MOV EDI,EAX
004152b3  83c404                    ADD ESP,0x4
004152b6  3bfd                      CMP EDI,EBP
004152b8  740f                      JZ LAB_004152c9
004152ba  8bcf                      MOV ECX,EDI
004152bc  e80f0fffff                CALL FUN_004061d0  ; FUN_004061d0
004152c1  89b768030000              MOV dword ptr [EDI + 0x368],ESI
004152c7  eb02                      JMP LAB_004152cb
LAB_004152c9:
004152c9  33ff                      XOR EDI,EDI
LAB_004152cb:
004152cb  893d70f84400              MOV dword ptr [DAT_0044f870],EDI  ; DAT_0044f870
004152d1  bf01000000                MOV EDI,0x1
LAB_004152d6:
004152d6  6a22                      PUSH 0x22
004152d8  e863feffff                CALL FUN_00415140  ; FUN_00415140
004152dd  83c404                    ADD ESP,0x4
004152e0  85c0                      TEST EAX,EAX
004152e2  7426                      JZ LAB_0041530a
LAB_004152e4:
004152e4  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
004152e9  03c7                      ADD EAX,EDI
004152eb  3d90010000                CMP EAX,0x190
004152f0  a36cf84400                MOV [DAT_0044f86c],EAX  ; DAT_0044f86c
004152f5  7c07                      JL LAB_004152fe
004152f7  33c0                      XOR EAX,EAX
004152f9  a36cf84400                MOV [DAT_0044f86c],EAX  ; DAT_0044f86c
LAB_004152fe:
004152fe  50                        PUSH EAX
004152ff  8bce                      MOV ECX,ESI
00415301  e83a86ffff                CALL FUN_0040d940  ; FUN_0040d940
00415306  85c0                      TEST EAX,EAX
00415308  74da                      JZ LAB_004152e4
LAB_0041530a:
0041530a  6a21                      PUSH 0x21
0041530c  e82ffeffff                CALL FUN_00415140  ; FUN_00415140
00415311  83c404                    ADD ESP,0x4
00415314  85c0                      TEST EAX,EAX
00415316  7424                      JZ LAB_0041533c
LAB_00415318:
00415318  293d6cf84400              SUB dword ptr [DAT_0044f86c],EDI  ; DAT_0044f86c
0041531e  790a                      JNS LAB_0041532a
00415320  c7056cf844008f010000      MOV dword ptr [DAT_0044f86c],0x18f  ; DAT_0044f86c
LAB_0041532a:
0041532a  8b0d6cf84400              MOV ECX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
00415330  51                        PUSH ECX
00415331  8bce                      MOV ECX,ESI
00415333  e80886ffff                CALL FUN_0040d940  ; FUN_0040d940
00415338  85c0                      TEST EAX,EAX
0041533a  74dc                      JZ LAB_00415318
LAB_0041533c:
0041533c  6a41                      PUSH 0x41
0041533e  e8fdfdffff                CALL FUN_00415140  ; FUN_00415140
00415343  83c404                    ADD ESP,0x4
00415346  85c0                      TEST EAX,EAX
00415348  7416                      JZ LAB_00415360
0041534a  a168f84400                MOV EAX,[DAT_0044f868]  ; DAT_0044f868
0041534f  83c001                    ADD EAX,0x1
00415352  99                        CDQ
00415353  b903000000                MOV ECX,0x3
00415358  f7f9                      IDIV ECX
0041535a  891568f84400              MOV dword ptr [DAT_0044f868],EDX  ; DAT_0044f868
LAB_00415360:
00415360  6a53                      PUSH 0x53
00415362  e8d9fdffff                CALL FUN_00415140  ; FUN_00415140
00415367  83c404                    ADD ESP,0x4
0041536a  85c0                      TEST EAX,EAX
0041536c  7408                      JZ LAB_00415376
0041536e  53                        PUSH EBX
0041536f  8bce                      MOV ECX,ESI
00415371  e82a7dffff                CALL FUN_0040d0a0  ; FUN_0040d0a0
LAB_00415376:
00415376  6a4d                      PUSH 0x4d
00415378  e8c3fdffff                CALL FUN_00415140  ; FUN_00415140
0041537d  83c404                    ADD ESP,0x4
00415380  85c0                      TEST EAX,EAX
00415382  740c                      JZ LAB_00415390
00415384  2b3d64f84400              SUB EDI,dword ptr [DAT_0044f864]  ; DAT_0044f864
0041538a  893d64f84400              MOV dword ptr [DAT_0044f864],EDI  ; DAT_0044f864
LAB_00415390:
00415390  6a4e                      PUSH 0x4e
00415392  e8a9fdffff                CALL FUN_00415140  ; FUN_00415140
00415397  83c404                    ADD ESP,0x4
0041539a  85c0                      TEST EAX,EAX
0041539c  7416                      JZ LAB_004153b4
0041539e  a160f84400                MOV EAX,[DAT_0044f860]  ; DAT_0044f860
004153a3  83c001                    ADD EAX,0x1
004153a6  99                        CDQ
004153a7  b905000000                MOV ECX,0x5
004153ac  f7f9                      IDIV ECX
004153ae  891560f84400              MOV dword ptr [DAT_0044f860],EDX  ; DAT_0044f860
LAB_004153b4:
004153b4  6a0d                      PUSH 0xd
004153b6  e885fdffff                CALL FUN_00415140  ; FUN_00415140
004153bb  8b0d70f84400              MOV ECX,dword ptr [DAT_0044f870]  ; DAT_0044f870
004153c1  83c404                    ADD ESP,0x4
004153c4  85c0                      TEST EAX,EAX
004153c6  740f                      JZ LAB_004153d7
004153c8  8b156cf84400              MOV EDX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
004153ce  895170                    MOV dword ptr [ECX + 0x70],EDX
004153d1  89a988000000              MOV dword ptr [ECX + 0x88],EBP
LAB_004153d7:
004153d7  55                        PUSH EBP
004153d8  55                        PUSH EBP
004153d9  e88285ffff                CALL FUN_0040d960  ; FUN_0040d960
004153de  a160f84400                MOV EAX,[DAT_0044f860]  ; DAT_0044f860
004153e3  3bc5                      CMP EAX,EBP
004153e5  8b3d6cf84400              MOV EDI,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
004153eb  0f859d000000              JNZ LAB_0041548e
004153f1  6a26                      PUSH 0x26
004153f3  e848fdffff                CALL FUN_00415140  ; FUN_00415140
004153f8  83c404                    ADD ESP,0x4
004153fb  85c0                      TEST EAX,EAX
004153fd  7417                      JZ LAB_00415416
004153ff  8bc7                      MOV EAX,EDI
00415401  69c078010000              IMUL EAX,EAX,0x178
00415407  838430f807000001          ADD dword ptr [EAX + ESI*0x1 + 0x7f8],0x1
0041540f  8d8430f8070000            LEA EAX,[EAX + ESI*0x1 + 0x7f8]
LAB_00415416:
00415416  6a28                      PUSH 0x28
00415418  e823fdffff                CALL FUN_00415140  ; FUN_00415140
0041541d  83c404                    ADD ESP,0x4
00415420  85c0                      TEST EAX,EAX
00415422  7417                      JZ LAB_0041543b
00415424  8bcf                      MOV ECX,EDI
00415426  69c978010000              IMUL ECX,ECX,0x178
0041542c  838431f8070000ff          ADD dword ptr [ECX + ESI*0x1 + 0x7f8],-0x1
00415434  8d8431f8070000            LEA EAX,[ECX + ESI*0x1 + 0x7f8]
LAB_0041543b:
0041543b  6a25                      PUSH 0x25
0041543d  e8fefcffff                CALL FUN_00415140  ; FUN_00415140
00415442  83c404                    ADD ESP,0x4
00415445  85c0                      TEST EAX,EAX
00415447  7417                      JZ LAB_00415460
00415449  8bd7                      MOV EDX,EDI
0041544b  69d278010000              IMUL EDX,EDX,0x178
00415451  838432f407000001          ADD dword ptr [EDX + ESI*0x1 + 0x7f4],0x1
00415459  8d8432f4070000            LEA EAX,[EDX + ESI*0x1 + 0x7f4]
LAB_00415460:
00415460  6a27                      PUSH 0x27
00415462  e8d9fcffff                CALL FUN_00415140  ; FUN_00415140
00415467  83c404                    ADD ESP,0x4
0041546a  85c0                      TEST EAX,EAX
0041546c  0f8410040000              JZ LAB_00415882
00415472  8bc7                      MOV EAX,EDI
00415474  69c078010000              IMUL EAX,EAX,0x178
0041547a  838430f4070000ff          ADD dword ptr [EAX + ESI*0x1 + 0x7f4],-0x1
00415482  8d8430f4070000            LEA EAX,[EAX + ESI*0x1 + 0x7f4]
00415489  e9f4030000                JMP LAB_00415882
LAB_0041548e:
0041548e  bb01000000                MOV EBX,0x1
00415493  3bc3                      CMP EAX,EBX
00415495  0f852e010000              JNZ LAB_004155c9
0041549b  6a43                      PUSH 0x43
0041549d  e89efcffff                CALL FUN_00415140  ; FUN_00415140
004154a2  83c404                    ADD ESP,0x4
004154a5  85c0                      TEST EAX,EAX
004154a7  7422                      JZ LAB_004154cb
004154a9  8bcf                      MOV ECX,EDI
004154ab  69c978010000              IMUL ECX,ECX,0x178
004154b1  8b84312c080000            MOV EAX,dword ptr [ECX + ESI*0x1 + 0x82c]
004154b8  8d8c312c080000            LEA ECX,[ECX + ESI*0x1 + 0x82c]
004154bf  03c3                      ADD EAX,EBX
004154c1  99                        CDQ
004154c2  bd03000000                MOV EBP,0x3
004154c7  f7fd                      IDIV EBP
004154c9  8911                      MOV dword ptr [ECX],EDX
LAB_004154cb:
004154cb  b264                      MOV DL,0x64
004154cd  38159e534500              CMP byte ptr [DAT_0045539e],DL  ; DAT_0045539e
004154d3  7517                      JNZ LAB_004154ec
004154d5  8bc7                      MOV EAX,EDI
004154d7  69c078010000              IMUL EAX,EAX,0x178
004154dd  83843034080000ff          ADD dword ptr [EAX + ESI*0x1 + 0x834],-0x1
004154e5  8d843034080000            LEA EAX,[EAX + ESI*0x1 + 0x834]
LAB_004154ec:
004154ec  3815a0534500              CMP byte ptr [DAT_004553a0],DL  ; DAT_004553a0
004154f2  7516                      JNZ LAB_0041550a
004154f4  8bcf                      MOV ECX,EDI
004154f6  69c978010000              IMUL ECX,ECX,0x178
004154fc  019c3134080000            ADD dword ptr [ECX + ESI*0x1 + 0x834],EBX
00415503  8d843134080000            LEA EAX,[ECX + ESI*0x1 + 0x834]
LAB_0041550a:
0041550a  38159d534500              CMP byte ptr [DAT_0045539d],DL  ; DAT_0045539d
00415510  7517                      JNZ LAB_00415529
00415512  8bc7                      MOV EAX,EDI
00415514  69c078010000              IMUL EAX,EAX,0x178
0041551a  83843030080000ff          ADD dword ptr [EAX + ESI*0x1 + 0x830],-0x1
00415522  8d843030080000            LEA EAX,[EAX + ESI*0x1 + 0x830]
LAB_00415529:
00415529  38159f534500              CMP byte ptr [DAT_0045539f],DL  ; DAT_0045539f
0041552f  7516                      JNZ LAB_00415547
00415531  8bcf                      MOV ECX,EDI
00415533  69c978010000              IMUL ECX,ECX,0x178
00415539  019c3130080000            ADD dword ptr [ECX + ESI*0x1 + 0x830],EBX
00415540  8d843130080000            LEA EAX,[ECX + ESI*0x1 + 0x830]
LAB_00415547:
00415547  68db000000                PUSH 0xdb
0041554c  e8effbffff                CALL FUN_00415140  ; FUN_00415140
00415551  83c404                    ADD ESP,0x4
00415554  85c0                      TEST EAX,EAX
00415556  742a                      JZ LAB_00415582
00415558  8bd7                      MOV EDX,EDI
0041555a  69d278010000              IMUL EDX,EDX,0x178
00415560  83843240080000ff          ADD dword ptr [EDX + ESI*0x1 + 0x840],-0x1
00415568  81bc324008000082000000    CMP dword ptr [EDX + ESI*0x1 + 0x840],0x82
00415573  8d843240080000            LEA EAX,[EDX + ESI*0x1 + 0x840]
0041557a  7d06                      JGE LAB_00415582
0041557c  c70090000000              MOV dword ptr [EAX],0x90
LAB_00415582:
00415582  68dd000000                PUSH 0xdd
00415587  e8b4fbffff                CALL FUN_00415140  ; FUN_00415140
0041558c  83c404                    ADD ESP,0x4
0041558f  85c0                      TEST EAX,EAX
00415591  0f84eb020000              JZ LAB_00415882
00415597  8bc7                      MOV EAX,EDI
00415599  69c078010000              IMUL EAX,EAX,0x178
0041559f  019c3040080000            ADD dword ptr [EAX + ESI*0x1 + 0x840],EBX
004155a6  81bc304008000090000000    CMP dword ptr [EAX + ESI*0x1 + 0x840],0x90
004155b1  8d843040080000            LEA EAX,[EAX + ESI*0x1 + 0x840]
004155b8  0f8ec4020000              JLE LAB_00415882
004155be  c70082000000              MOV dword ptr [EAX],0x82
004155c4  e9b9020000                JMP LAB_00415882
LAB_004155c9:
004155c9  83f802                    CMP EAX,0x2
004155cc  0f854d010000              JNZ LAB_0041571f
004155d2  6a57                      PUSH 0x57
004155d4  e867fbffff                CALL FUN_00415140  ; FUN_00415140
004155d9  83c404                    ADD ESP,0x4
004155dc  85c0                      TEST EAX,EAX
004155de  7427                      JZ LAB_00415607
004155e0  8bcf                      MOV ECX,EDI
004155e2  69c978010000              IMUL ECX,ECX,0x178
004155e8  8b84317c080000            MOV EAX,dword ptr [ECX + ESI*0x1 + 0x87c]
004155ef  8d8c317c080000            LEA ECX,[ECX + ESI*0x1 + 0x87c]
004155f6  03c3                      ADD EAX,EBX
004155f8  99                        CDQ
004155f9  bb03000000                MOV EBX,0x3
004155fe  f7fb                      IDIV EBX
00415600  bb01000000                MOV EBX,0x1
00415605  8911                      MOV dword ptr [ECX],EDX
LAB_00415607:
00415607  8bd7                      MOV EDX,EDI
00415609  69d278010000              IMUL EDX,EDX,0x178
0041560f  39ac3280080000            CMP dword ptr [EDX + ESI*0x1 + 0x880],EBP
00415616  8d0c32                    LEA ECX,[EDX + ESI*0x1]
00415619  7530                      JNZ LAB_0041564b
0041561b  39a984080000              CMP dword ptr [ECX + 0x884],EBP
00415621  7528                      JNZ LAB_0041564b
00415623  3bfd                      CMP EDI,EBP
00415625  7e24                      JLE LAB_0041564b
00415627  8b8108070000              MOV EAX,dword ptr [ECX + 0x708]
0041562d  898180080000              MOV dword ptr [ECX + 0x880],EAX
00415633  8b910c070000              MOV EDX,dword ptr [ECX + 0x70c]
00415639  899184080000              MOV dword ptr [ECX + 0x884],EDX
0041563f  8b8110070000              MOV EAX,dword ptr [ECX + 0x710]
00415645  898188080000              MOV dword ptr [ECX + 0x888],EAX
LAB_0041564b:
0041564b  b264                      MOV DL,0x64
0041564d  38159e534500              CMP byte ptr [DAT_0045539e],DL  ; DAT_0045539e
00415653  7507                      JNZ LAB_0041565c
00415655  838184080000ff            ADD dword ptr [ECX + 0x884],-0x1
LAB_0041565c:
0041565c  3815a0534500              CMP byte ptr [DAT_004553a0],DL  ; DAT_004553a0
00415662  7506                      JNZ LAB_0041566a
00415664  019984080000              ADD dword ptr [ECX + 0x884],EBX
LAB_0041566a:
0041566a  38159d534500              CMP byte ptr [DAT_0045539d],DL  ; DAT_0045539d
00415670  7507                      JNZ LAB_00415679
00415672  838180080000ff            ADD dword ptr [ECX + 0x880],-0x1
LAB_00415679:
00415679  38159f534500              CMP byte ptr [DAT_0045539f],DL  ; DAT_0045539f
0041567f  7506                      JNZ LAB_00415687
00415681  019980080000              ADD dword ptr [ECX + 0x880],EBX
LAB_00415687:
00415687  68db000000                PUSH 0xdb
0041568c  e8affaffff                CALL FUN_00415140  ; FUN_00415140
00415691  8b1568f84400              MOV EDX,dword ptr [DAT_0044f868]  ; DAT_0044f868
00415697  83c404                    ADD ESP,0x4
0041569a  85c0                      TEST EAX,EAX
0041569c  bb23000000                MOV EBX,0x23
004156a1  8d6bf1                    LEA EBP,[EBX + -0xf]
004156a4  742a                      JZ LAB_004156d0
004156a6  838188080000ff            ADD dword ptr [ECX + 0x888],-0x1
004156ad  83fa01                    CMP EDX,0x1
004156b0  750c                      JNZ LAB_004156be
004156b2  c781880800000a000000      MOV dword ptr [ECX + 0x888],0xa
004156bc  eb12                      JMP LAB_004156d0
LAB_004156be:
004156be  85d2                      TEST EDX,EDX
004156c0  750e                      JNZ LAB_004156d0
004156c2  39a988080000              CMP dword ptr [ECX + 0x888],EBP
004156c8  7d06                      JGE LAB_004156d0
004156ca  899988080000              MOV dword ptr [ECX + 0x888],EBX
LAB_004156d0:
004156d0  68dd000000                PUSH 0xdd
004156d5  e866faffff                CALL FUN_00415140  ; FUN_00415140
004156da  83c404                    ADD ESP,0x4
004156dd  85c0                      TEST EAX,EAX
004156df  0f849d010000              JZ LAB_00415882
004156e5  83818808000001            ADD dword ptr [ECX + 0x888],0x1
004156ec  83fa01                    CMP EDX,0x1
004156ef  750f                      JNZ LAB_00415700
004156f1  c781880800000a000000      MOV dword ptr [ECX + 0x888],0xa
004156fb  e982010000                JMP LAB_00415882
LAB_00415700:
00415700  85d2                      TEST EDX,EDX
00415702  0f857a010000              JNZ LAB_00415882
00415708  399988080000              CMP dword ptr [ECX + 0x888],EBX
0041570e  0f8e6e010000              JLE LAB_00415882
00415714  89a988080000              MOV dword ptr [ECX + 0x888],EBP
0041571a  e963010000                JMP LAB_00415882
LAB_0041571f:
0041571f  83f803                    CMP EAX,0x3
00415722  0f8585000000              JNZ LAB_004157ad
00415728  b264                      MOV DL,0x64
0041572a  38159e534500              CMP byte ptr [DAT_0045539e],DL  ; DAT_0045539e
00415730  7517                      JNZ LAB_00415749
00415732  8bcf                      MOV ECX,EDI
00415734  69c978010000              IMUL ECX,ECX,0x178
0041573a  83843104080000ff          ADD dword ptr [ECX + ESI*0x1 + 0x804],-0x1
00415742  8d843104080000            LEA EAX,[ECX + ESI*0x1 + 0x804]
LAB_00415749:
00415749  3815a0534500              CMP byte ptr [DAT_004553a0],DL  ; DAT_004553a0
0041574f  7516                      JNZ LAB_00415767
00415751  8bc7                      MOV EAX,EDI
00415753  69c078010000              IMUL EAX,EAX,0x178
00415759  019c3004080000            ADD dword ptr [EAX + ESI*0x1 + 0x804],EBX
00415760  8d843004080000            LEA EAX,[EAX + ESI*0x1 + 0x804]
LAB_00415767:
00415767  38159d534500              CMP byte ptr [DAT_0045539d],DL  ; DAT_0045539d
0041576d  7517                      JNZ LAB_00415786
0041576f  8bcf                      MOV ECX,EDI
00415771  69c978010000              IMUL ECX,ECX,0x178
00415777  83843100080000ff          ADD dword ptr [ECX + ESI*0x1 + 0x800],-0x1
0041577f  8d843100080000            LEA EAX,[ECX + ESI*0x1 + 0x800]
LAB_00415786:
00415786  38159f534500              CMP byte ptr [DAT_0045539f],DL  ; DAT_0045539f
0041578c  0f85f0000000              JNZ LAB_00415882
00415792  8bd7                      MOV EDX,EDI
00415794  69d278010000              IMUL EDX,EDX,0x178
0041579a  019c3200080000            ADD dword ptr [EDX + ESI*0x1 + 0x800],EBX
004157a1  8d843200080000            LEA EAX,[EDX + ESI*0x1 + 0x800]
004157a8  e9d5000000                JMP LAB_00415882
LAB_004157ad:
004157ad  83f804                    CMP EAX,0x4
004157b0  0f85cc000000              JNZ LAB_00415882
004157b6  b264                      MOV DL,0x64
004157b8  38159e534500              CMP byte ptr [DAT_0045539e],DL  ; DAT_0045539e
004157be  7517                      JNZ LAB_004157d7
004157c0  8bc7                      MOV EAX,EDI
004157c2  69c078010000              IMUL EAX,EAX,0x178
004157c8  83843028080000ff          ADD dword ptr [EAX + ESI*0x1 + 0x828],-0x1
004157d0  8d843028080000            LEA EAX,[EAX + ESI*0x1 + 0x828]
LAB_004157d7:
004157d7  3815a0534500              CMP byte ptr [DAT_004553a0],DL  ; DAT_004553a0
004157dd  7516                      JNZ LAB_004157f5
004157df  8bcf                      MOV ECX,EDI
004157e1  69c978010000              IMUL ECX,ECX,0x178
004157e7  019c3128080000            ADD dword ptr [ECX + ESI*0x1 + 0x828],EBX
004157ee  8d843128080000            LEA EAX,[ECX + ESI*0x1 + 0x828]
LAB_004157f5:
004157f5  38159d534500              CMP byte ptr [DAT_0045539d],DL  ; DAT_0045539d
004157fb  7517                      JNZ LAB_00415814
004157fd  8bc7                      MOV EAX,EDI
004157ff  69c078010000              IMUL EAX,EAX,0x178
00415805  83843024080000ff          ADD dword ptr [EAX + ESI*0x1 + 0x824],-0x1
0041580d  8d843024080000            LEA EAX,[EAX + ESI*0x1 + 0x824]
LAB_00415814:
00415814  38159f534500              CMP byte ptr [DAT_0045539f],DL  ; DAT_0045539f
0041581a  7516                      JNZ LAB_00415832
0041581c  8bcf                      MOV ECX,EDI
0041581e  69c978010000              IMUL ECX,ECX,0x178
00415824  019c3124080000            ADD dword ptr [ECX + ESI*0x1 + 0x824],EBX
0041582b  8d843124080000            LEA EAX,[ECX + ESI*0x1 + 0x824]
LAB_00415832:
00415832  6a42                      PUSH 0x42
00415834  e807f9ffff                CALL FUN_00415140  ; FUN_00415140
00415839  83c404                    ADD ESP,0x4
0041583c  85c0                      TEST EAX,EAX
0041583e  7442                      JZ LAB_00415882
00415840  8bd7                      MOV EDX,EDI
00415842  69d278010000              IMUL EDX,EDX,0x178
00415848  39ac3224080000            CMP dword ptr [EDX + ESI*0x1 + 0x824],EBP
0041584f  8d0432                    LEA EAX,[EDX + ESI*0x1]
00415852  7408                      JZ LAB_0041585c
00415854  89a824080000              MOV dword ptr [EAX + 0x824],EBP
0041585a  eb26                      JMP LAB_00415882
LAB_0041585c:
0041585c  3bfd                      CMP EDI,EBP
0041585e  899824080000              MOV dword ptr [EAX + 0x824],EBX
00415864  7e1c                      JLE LAB_00415882
00415866  8b88ac060000              MOV ECX,dword ptr [EAX + 0x6ac]
0041586c  3bcd                      CMP ECX,EBP
0041586e  7e12                      JLE LAB_00415882
00415870  898824080000              MOV dword ptr [EAX + 0x824],ECX
00415876  8b88b0060000              MOV ECX,dword ptr [EAX + 0x6b0]
0041587c  898828080000              MOV dword ptr [EAX + 0x828],ECX
LAB_00415882:
00415882  6a6b                      PUSH 0x6b
00415884  e8b7f8ffff                CALL FUN_00415140  ; FUN_00415140
00415889  83c404                    ADD ESP,0x4
0041588c  85c0                      TEST EAX,EAX
0041588e  7417                      JZ LAB_004158a7
00415890  8bd7                      MOV EDX,EDI
00415892  69d278010000              IMUL EDX,EDX,0x178
00415898  838432b007000001          ADD dword ptr [EDX + ESI*0x1 + 0x7b0],0x1
004158a0  8d8432b0070000            LEA EAX,[EDX + ESI*0x1 + 0x7b0]
LAB_004158a7:
004158a7  6a6d                      PUSH 0x6d
004158a9  e892f8ffff                CALL FUN_00415140  ; FUN_00415140
004158ae  83c404                    ADD ESP,0x4
004158b1  85c0                      TEST EAX,EAX
004158b3  741f                      JZ LAB_004158d4
004158b5  8bc7                      MOV EAX,EDI
004158b7  69c078010000              IMUL EAX,EAX,0x178
004158bd  838430b0070000ff          ADD dword ptr [EAX + ESI*0x1 + 0x7b0],-0x1
004158c5  8d8430b0070000            LEA EAX,[EAX + ESI*0x1 + 0x7b0]
004158cc  7506                      JNZ LAB_004158d4
004158ce  33ed                      XOR EBP,EBP
004158d0  8928                      MOV dword ptr [EAX],EBP
004158d2  eb02                      JMP LAB_004158d6
LAB_004158d4:
004158d4  33ed                      XOR EBP,EBP
LAB_004158d6:
004158d6  a164f84400                MOV EAX,[DAT_0044f864]  ; DAT_0044f864
004158db  3bc5                      CMP EAX,EBP
004158dd  0f850a020000              JNZ LAB_00415aed
004158e3  6a2d                      PUSH 0x2d
004158e5  e856f8ffff                CALL FUN_00415140  ; FUN_00415140
004158ea  83c404                    ADD ESP,0x4
004158ed  85c0                      TEST EAX,EAX
004158ef  0f849b000000              JZ LAB_00415990
004158f5  8bcf                      MOV ECX,EDI
004158f7  69c978010000              IMUL ECX,ECX,0x178
004158fd  8d1c31                    LEA EBX,[ECX + ESI*0x1]
00415900  b801000000                MOV EAX,0x1
00415905  0183cc080000              ADD dword ptr [EBX + 0x8cc],EAX
0041590b  3983cc080000              CMP dword ptr [EBX + 0x8cc],EAX
00415911  7514                      JNZ LAB_00415927
00415913  6890010000                PUSH 0x190
00415918  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
0041591e  83c404                    ADD ESP,0x4
00415921  8983d4080000              MOV dword ptr [EBX + 0x8d4],EAX
LAB_00415927:
00415927  8b83cc080000              MOV EAX,dword ptr [EBX + 0x8cc]
0041592d  33c9                      XOR ECX,ECX
0041592f  8d1480                    LEA EDX,[EAX + EAX*0x4]
00415932  8b83d4080000              MOV EAX,dword ptr [EBX + 0x8d4]
00415938  c1e204                    SHL EDX,0x4
0041593b  8d4402b0                  LEA EAX,[EDX + EAX*0x1 + -0x50]
0041593f  894814                    MOV dword ptr [EAX + 0x14],ECX
00415942  894818                    MOV dword ptr [EAX + 0x18],ECX
00415945  89481c                    MOV dword ptr [EAX + 0x1c],ECX
00415948  894820                    MOV dword ptr [EAX + 0x20],ECX
0041594b  894824                    MOV dword ptr [EAX + 0x24],ECX
0041594e  894828                    MOV dword ptr [EAX + 0x28],ECX
00415951  89482c                    MOV dword ptr [EAX + 0x2c],ECX
00415954  894830                    MOV dword ptr [EAX + 0x30],ECX
00415957  894834                    MOV dword ptr [EAX + 0x34],ECX
0041595a  894838                    MOV dword ptr [EAX + 0x38],ECX
0041595d  89483c                    MOV dword ptr [EAX + 0x3c],ECX
00415960  894840                    MOV dword ptr [EAX + 0x40],ECX
00415963  894844                    MOV dword ptr [EAX + 0x44],ECX
00415966  894848                    MOV dword ptr [EAX + 0x48],ECX
00415969  89484c                    MOV dword ptr [EAX + 0x4c],ECX
0041596c  b90a000000                MOV ECX,0xa
00415971  896808                    MOV dword ptr [EAX + 0x8],EBP
00415974  896804                    MOV dword ptr [EAX + 0x4],EBP
00415977  8928                      MOV dword ptr [EAX],EBP
00415979  894810                    MOV dword ptr [EAX + 0x10],ECX
0041597c  89480c                    MOV dword ptr [EAX + 0xc],ECX
0041597f  8b9bcc080000              MOV EBX,dword ptr [EBX + 0x8cc]
00415985  83eb01                    SUB EBX,0x1
00415988  891d5cf84400              MOV dword ptr [DAT_0044f85c],EBX  ; DAT_0044f85c
0041598e  eb06                      JMP LAB_00415996
LAB_00415990:
00415990  8b1d5cf84400              MOV EBX,dword ptr [DAT_0044f85c]  ; DAT_0044f85c
LAB_00415996:
00415996  6a2e                      PUSH 0x2e
00415998  e8a3f7ffff                CALL FUN_00415140  ; FUN_00415140
0041599d  83c404                    ADD ESP,0x4
004159a0  85c0                      TEST EAX,EAX
004159a2  0f84fd000000              JZ LAB_00415aa5
004159a8  8bcf                      MOV ECX,EDI
004159aa  69c978010000              IMUL ECX,ECX,0x178
004159b0  8b8431cc080000            MOV EAX,dword ptr [ECX + ESI*0x1 + 0x8cc]
004159b7  03ce                      ADD ECX,ESI
004159b9  3bc5                      CMP EAX,EBP
004159bb  0f8ee4000000              JLE LAB_00415aa5
004159c1  8d50ff                    LEA EDX,[EAX + -0x1]
004159c4  3bda                      CMP EBX,EDX
004159c6  0f8dc7000000              JGE LAB_00415a93
004159cc  3bd8                      CMP EBX,EAX
004159ce  895c2414                  MOV dword ptr [ESP + local_150],EBX
004159d2  0f8dc4000000              JGE LAB_00415a9c
004159d8  8d149b                    LEA EDX,[EBX + EBX*0x4]
004159db  c1e204                    SHL EDX,0x4
004159de  8bff                      MOV EDI,EDI
LAB_004159e0:
004159e0  8b81d4080000              MOV EAX,dword ptr [ECX + 0x8d4]
004159e6  03c2                      ADD EAX,EDX
004159e8  8b6850                    MOV EBP,dword ptr [EAX + 0x50]
004159eb  8928                      MOV dword ptr [EAX],EBP
004159ed  8b6854                    MOV EBP,dword ptr [EAX + 0x54]
004159f0  896804                    MOV dword ptr [EAX + 0x4],EBP
004159f3  8b6858                    MOV EBP,dword ptr [EAX + 0x58]
004159f6  896808                    MOV dword ptr [EAX + 0x8],EBP
004159f9  8b685c                    MOV EBP,dword ptr [EAX + 0x5c]
004159fc  89680c                    MOV dword ptr [EAX + 0xc],EBP
004159ff  8b6860                    MOV EBP,dword ptr [EAX + 0x60]
00415a02  896810                    MOV dword ptr [EAX + 0x10],EBP
00415a05  8b6864                    MOV EBP,dword ptr [EAX + 0x64]
00415a08  896814                    MOV dword ptr [EAX + 0x14],EBP
00415a0b  8b6868                    MOV EBP,dword ptr [EAX + 0x68]
00415a0e  896818                    MOV dword ptr [EAX + 0x18],EBP
00415a11  8b686c                    MOV EBP,dword ptr [EAX + 0x6c]
00415a14  89681c                    MOV dword ptr [EAX + 0x1c],EBP
00415a17  8b6870                    MOV EBP,dword ptr [EAX + 0x70]
00415a1a  896820                    MOV dword ptr [EAX + 0x20],EBP
00415a1d  8b6874                    MOV EBP,dword ptr [EAX + 0x74]
00415a20  896824                    MOV dword ptr [EAX + 0x24],EBP
00415a23  8b6878                    MOV EBP,dword ptr [EAX + 0x78]
00415a26  896828                    MOV dword ptr [EAX + 0x28],EBP
00415a29  8b687c                    MOV EBP,dword ptr [EAX + 0x7c]
00415a2c  89682c                    MOV dword ptr [EAX + 0x2c],EBP
00415a2f  8ba880000000              MOV EBP,dword ptr [EAX + 0x80]
00415a35  896830                    MOV dword ptr [EAX + 0x30],EBP
00415a38  8ba884000000              MOV EBP,dword ptr [EAX + 0x84]
00415a3e  896834                    MOV dword ptr [EAX + 0x34],EBP
00415a41  8ba888000000              MOV EBP,dword ptr [EAX + 0x88]
00415a47  896838                    MOV dword ptr [EAX + 0x38],EBP
00415a4a  8ba88c000000              MOV EBP,dword ptr [EAX + 0x8c]
00415a50  89683c                    MOV dword ptr [EAX + 0x3c],EBP
00415a53  8ba890000000              MOV EBP,dword ptr [EAX + 0x90]
00415a59  896840                    MOV dword ptr [EAX + 0x40],EBP
00415a5c  8ba894000000              MOV EBP,dword ptr [EAX + 0x94]
00415a62  896844                    MOV dword ptr [EAX + 0x44],EBP
00415a65  8ba898000000              MOV EBP,dword ptr [EAX + 0x98]
00415a6b  896848                    MOV dword ptr [EAX + 0x48],EBP
00415a6e  8ba89c000000              MOV EBP,dword ptr [EAX + 0x9c]
00415a74  89684c                    MOV dword ptr [EAX + 0x4c],EBP
00415a77  8b442414                  MOV EAX,dword ptr [ESP + local_150]
00415a7b  83c001                    ADD EAX,0x1
00415a7e  83c250                    ADD EDX,0x50
00415a81  3b81cc080000              CMP EAX,dword ptr [ECX + 0x8cc]
00415a87  89442414                  MOV dword ptr [ESP + local_150],EAX
00415a8b  0f8c4fffffff              JL LAB_004159e0
00415a91  eb09                      JMP LAB_00415a9c
LAB_00415a93:
00415a93  83eb01                    SUB EBX,0x1
00415a96  891d5cf84400              MOV dword ptr [DAT_0044f85c],EBX  ; DAT_0044f85c
LAB_00415a9c:
00415a9c  8381cc080000ff            ADD dword ptr [ECX + 0x8cc],-0x1
00415aa3  33ed                      XOR EBP,EBP
LAB_00415aa5:
00415aa5  6a4b                      PUSH 0x4b
00415aa7  e894f6ffff                CALL FUN_00415140  ; FUN_00415140
00415aac  83c404                    ADD ESP,0x4
00415aaf  85c0                      TEST EAX,EAX
00415ab1  0f84c9010000              JZ LAB_00415c80
00415ab7  8bc7                      MOV EAX,EDI
00415ab9  69c078010000              IMUL EAX,EAX,0x178
00415abf  03c6                      ADD EAX,ESI
00415ac1  39a8cc080000              CMP dword ptr [EAX + 0x8cc],EBP
00415ac7  0f8eb3010000              JLE LAB_00415c80
00415acd  8d1c9b                    LEA EBX,[EBX + EBX*0x4]
00415ad0  c1e304                    SHL EBX,0x4
00415ad3  0398d4080000              ADD EBX,dword ptr [EAX + 0x8d4]
00415ad9  b907000000                MOV ECX,0x7
00415ade  8b03                      MOV EAX,dword ptr [EBX]
00415ae0  83c001                    ADD EAX,0x1
00415ae3  99                        CDQ
00415ae4  f7f9                      IDIV ECX
00415ae6  8913                      MOV dword ptr [EBX],EDX
00415ae8  e993010000                JMP LAB_00415c80
LAB_00415aed:
00415aed  83f801                    CMP EAX,0x1
00415af0  0f858a010000              JNZ LAB_00415c80
00415af6  6a2d                      PUSH 0x2d
00415af8  e843f6ffff                CALL FUN_00415140  ; FUN_00415140
00415afd  83c404                    ADD ESP,0x4
00415b00  85c0                      TEST EAX,EAX
00415b02  747a                      JZ LAB_00415b7e
00415b04  8d5706                    LEA EDX,[EDI + 0x6]
00415b07  69d278010000              IMUL EDX,EDX,0x178
00415b0d  83043201                  ADD dword ptr [EDX + ESI*0x1],0x1
00415b11  833c3201                  CMP dword ptr [EDX + ESI*0x1],0x1
00415b15  8d1c32                    LEA EBX,[EDX + ESI*0x1]
00415b18  751d                      JNZ LAB_00415b37
00415b1a  68c8000000                PUSH 0xc8
00415b1f  ff1594714400              CALL dword ptr [PTR_malloc_00447194]  ; PTR_malloc_00447194
00415b25  8bcf                      MOV ECX,EDI
00415b27  83c404                    ADD ESP,0x4
00415b2a  69c978010000              IMUL ECX,ECX,0x178
00415b30  898431d8080000            MOV dword ptr [ECX + ESI*0x1 + 0x8d8],EAX
LAB_00415b37:
00415b37  8b03                      MOV EAX,dword ptr [EBX]
00415b39  8bd7                      MOV EDX,EDI
00415b3b  69d278010000              IMUL EDX,EDX,0x178
00415b41  8b8c32d8080000            MOV ECX,dword ptr [EDX + ESI*0x1 + 0x8d8]
00415b48  8d0480                    LEA EAX,[EAX + EAX*0x4]
00415b4b  8d44c1d8                  LEA EAX,[ECX + EAX*0x8 + -0x28]
00415b4f  896814                    MOV dword ptr [EAX + 0x14],EBP
00415b52  896818                    MOV dword ptr [EAX + 0x18],EBP
00415b55  89681c                    MOV dword ptr [EAX + 0x1c],EBP
00415b58  896820                    MOV dword ptr [EAX + 0x20],EBP
00415b5b  896824                    MOV dword ptr [EAX + 0x24],EBP
00415b5e  b90a000000                MOV ECX,0xa
00415b63  894810                    MOV dword ptr [EAX + 0x10],ECX
00415b66  89480c                    MOV dword ptr [EAX + 0xc],ECX
00415b69  896808                    MOV dword ptr [EAX + 0x8],EBP
00415b6c  896804                    MOV dword ptr [EAX + 0x4],EBP
00415b6f  8928                      MOV dword ptr [EAX],EBP
00415b71  8b0b                      MOV ECX,dword ptr [EBX]
00415b73  83e901                    SUB ECX,0x1
00415b76  890d58f84400              MOV dword ptr [DAT_0044f858],ECX  ; DAT_0044f858
00415b7c  eb06                      JMP LAB_00415b84
LAB_00415b7e:
00415b7e  8b0d58f84400              MOV ECX,dword ptr [DAT_0044f858]  ; DAT_0044f858
LAB_00415b84:
00415b84  6a2e                      PUSH 0x2e
00415b86  e8b5f5ffff                CALL FUN_00415140  ; FUN_00415140
00415b8b  83c404                    ADD ESP,0x4
00415b8e  85c0                      TEST EAX,EAX
00415b90  0f84a5000000              JZ LAB_00415c3b
00415b96  8d5706                    LEA EDX,[EDI + 0x6]
00415b99  69d278010000              IMUL EDX,EDX,0x178
00415b9f  8d0432                    LEA EAX,[EDX + ESI*0x1]
00415ba2  8b10                      MOV EDX,dword ptr [EAX]
00415ba4  3bd5                      CMP EDX,EBP
00415ba6  89442414                  MOV dword ptr [ESP + local_150],EAX
00415baa  0f8e8b000000              JLE LAB_00415c3b
00415bb0  8d5aff                    LEA EBX,[EDX + -0x1]
00415bb3  3bcb                      CMP ECX,EBX
00415bb5  7d76                      JGE LAB_00415c2d
00415bb7  3bca                      CMP ECX,EDX
00415bb9  8bd9                      MOV EBX,ECX
00415bbb  7d79                      JGE LAB_00415c36
00415bbd  8bc7                      MOV EAX,EDI
00415bbf  69c078010000              IMUL EAX,EAX,0x178
00415bc5  8d9430d8080000            LEA EDX,[EAX + ESI*0x1 + 0x8d8]
00415bcc  89542418                  MOV dword ptr [ESP + local_14c],EDX
00415bd0  8d1489                    LEA EDX,[ECX + ECX*0x4]
00415bd3  03d2                      ADD EDX,EDX
00415bd5  03d2                      ADD EDX,EDX
00415bd7  03d2                      ADD EDX,EDX
LAB_00415bd9:
00415bd9  8b442418                  MOV EAX,dword ptr [ESP + local_14c]
00415bdd  8b00                      MOV EAX,dword ptr [EAX]
00415bdf  8b6c1028                  MOV EBP,dword ptr [EAX + EDX*0x1 + 0x28]
00415be3  03c2                      ADD EAX,EDX
00415be5  8928                      MOV dword ptr [EAX],EBP
00415be7  8b682c                    MOV EBP,dword ptr [EAX + 0x2c]
00415bea  896804                    MOV dword ptr [EAX + 0x4],EBP
00415bed  8b6830                    MOV EBP,dword ptr [EAX + 0x30]
00415bf0  896808                    MOV dword ptr [EAX + 0x8],EBP
00415bf3  8b6834                    MOV EBP,dword ptr [EAX + 0x34]
00415bf6  89680c                    MOV dword ptr [EAX + 0xc],EBP
00415bf9  8b6838                    MOV EBP,dword ptr [EAX + 0x38]
00415bfc  896810                    MOV dword ptr [EAX + 0x10],EBP
00415bff  8b683c                    MOV EBP,dword ptr [EAX + 0x3c]
00415c02  896814                    MOV dword ptr [EAX + 0x14],EBP
00415c05  8b6840                    MOV EBP,dword ptr [EAX + 0x40]
00415c08  896818                    MOV dword ptr [EAX + 0x18],EBP
00415c0b  8b6844                    MOV EBP,dword ptr [EAX + 0x44]
00415c0e  89681c                    MOV dword ptr [EAX + 0x1c],EBP
00415c11  8b6848                    MOV EBP,dword ptr [EAX + 0x48]
00415c14  896820                    MOV dword ptr [EAX + 0x20],EBP
00415c17  8b684c                    MOV EBP,dword ptr [EAX + 0x4c]
00415c1a  896824                    MOV dword ptr [EAX + 0x24],EBP
00415c1d  8b442414                  MOV EAX,dword ptr [ESP + local_150]
00415c21  83c301                    ADD EBX,0x1
00415c24  83c228                    ADD EDX,0x28
00415c27  3b18                      CMP EBX,dword ptr [EAX]
00415c29  7cae                      JL LAB_00415bd9
00415c2b  eb09                      JMP LAB_00415c36
LAB_00415c2d:
00415c2d  83e901                    SUB ECX,0x1
00415c30  890d58f84400              MOV dword ptr [DAT_0044f858],ECX  ; DAT_0044f858
LAB_00415c36:
00415c36  8300ff                    ADD dword ptr [EAX],-0x1
00415c39  33ed                      XOR EBP,EBP
LAB_00415c3b:
00415c3b  6a4b                      PUSH 0x4b
00415c3d  e8fef4ffff                CALL FUN_00415140  ; FUN_00415140
00415c42  83c404                    ADD ESP,0x4
00415c45  85c0                      TEST EAX,EAX
00415c47  7437                      JZ LAB_00415c80
00415c49  8d5706                    LEA EDX,[EDI + 0x6]
00415c4c  69d278010000              IMUL EDX,EDX,0x178
00415c52  392c32                    CMP dword ptr [EDX + ESI*0x1],EBP
00415c55  7e29                      JLE LAB_00415c80
00415c57  8bc7                      MOV EAX,EDI
00415c59  69c078010000              IMUL EAX,EAX,0x178
00415c5f  8b9430d8080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x8d8]
00415c66  8d0c89                    LEA ECX,[ECX + ECX*0x4]
00415c69  8d04ca                    LEA EAX,[EDX + ECX*0x8]
00415c6c  8b08                      MOV ECX,dword ptr [EAX]
00415c6e  83c101                    ADD ECX,0x1
00415c71  81e103000080              AND ECX,0x80000003
00415c77  7905                      JNS LAB_00415c7e
00415c79  49                        DEC ECX
00415c7a  83c9fc                    OR ECX,0xfffffffc
00415c7d  41                        INC ECX
LAB_00415c7e:
00415c7e  8908                      MOV dword ptr [EAX],ECX
LAB_00415c80:
00415c80  8bd7                      MOV EDX,EDI
00415c82  69d278010000              IMUL EDX,EDX,0x178
00415c88  39ac32f4070000            CMP dword ptr [EDX + ESI*0x1 + 0x7f4],EBP
00415c8f  8d1c32                    LEA EBX,[EDX + ESI*0x1]
00415c92  754a                      JNZ LAB_00415cde
00415c94  39abf8070000              CMP dword ptr [EBX + 0x7f8],EBP
00415c9a  7542                      JNZ LAB_00415cde
00415c9c  57                        PUSH EDI
00415c9d  8bce                      MOV ECX,ESI
00415c9f  e88c62ffff                CALL FUN_0040bf30  ; FUN_0040bf30
00415ca4  99                        CDQ
00415ca5  2bc2                      SUB EAX,EDX
00415ca7  8bc8                      MOV ECX,EAX
00415ca9  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00415cae  8bd0                      MOV EDX,EAX
00415cb0  69d278010000              IMUL EDX,EDX,0x178
00415cb6  d1f9                      SAR ECX,0x1
00415cb8  898c32f4070000            MOV dword ptr [EDX + ESI*0x1 + 0x7f4],ECX
00415cbf  8bc8                      MOV ECX,EAX
00415cc1  69c978010000              IMUL ECX,ECX,0x178
00415cc7  8d1c31                    LEA EBX,[ECX + ESI*0x1]
00415cca  50                        PUSH EAX
00415ccb  8bce                      MOV ECX,ESI
00415ccd  e8de62ffff                CALL FUN_0040bfb0  ; FUN_0040bfb0
00415cd2  8b3d6cf84400              MOV EDI,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
00415cd8  8983f8070000              MOV dword ptr [EBX + 0x7f8],EAX
LAB_00415cde:
00415cde  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00415ce4  52                        PUSH EDX
00415ce5  55                        PUSH EBP
00415ce6  55                        PUSH EBP
00415ce7  55                        PUSH EBP
00415ce8  b8c8000000                MOV EAX,0xc8
00415ced  2b83f8070000              SUB EAX,dword ptr [EBX + 0x7f8]
00415cf3  57                        PUSH EDI
00415cf4  b9c8000000                MOV ECX,0xc8
00415cf9  2b8bf4070000              SUB ECX,dword ptr [EBX + 0x7f4]
00415cff  50                        PUSH EAX
00415d00  51                        PUSH ECX
00415d01  8bce                      MOV ECX,ESI
00415d03  e86861ffff                CALL FUN_0040be70  ; FUN_0040be70
00415d08  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00415d0d  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
00415d13  8bd0                      MOV EDX,EAX
00415d15  69d278010000              IMUL EDX,EDX,0x178
00415d1b  8d8c3200090000            LEA ECX,[EDX + ESI*0x1 + 0x900]
00415d22  51                        PUSH ECX
00415d23  50                        PUSH EAX
00415d24  8d542430                  LEA EDX,[ESP + 0x30]
00415d28  6834904400                PUSH s_%d_%s_00449034  ; s_%d_%s_00449034, str="%d   %s"
00415d2d  52                        PUSH EDX
00415d2e  ffd7                      CALL EDI
00415d30  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00415d35  69c078010000              IMUL EAX,EAX,0x178
00415d3b  03c6                      ADD EAX,ESI
00415d3d  b9a6000000                MOV ECX,0xa6
00415d42  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
00415d48  bac8000000                MOV EDX,0xc8
00415d4d  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
00415d53  51                        PUSH ECX
00415d54  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00415d5a  52                        PUSH EDX
00415d5b  68ffffff00                PUSH 0xffffff
00415d60  55                        PUSH EBP
00415d61  8d442448                  LEA EAX,[ESP + 0x48]
00415d65  50                        PUSH EAX
00415d66  51                        PUSH ECX
00415d67  e824b5feff                CALL FUN_00401290  ; FUN_00401290
00415d6c  8b156cf84400              MOV EDX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
00415d72  69d278010000              IMUL EDX,EDX,0x178
00415d78  8b8c32b4070000            MOV ECX,dword ptr [EDX + ESI*0x1 + 0x7b4]
00415d7f  8d0432                    LEA EAX,[EDX + ESI*0x1]
00415d82  8b90b0070000              MOV EDX,dword ptr [EAX + 0x7b0]
00415d88  51                        PUSH ECX
00415d89  52                        PUSH EDX
00415d8a  8d442458                  LEA EAX,[ESP + 0x58]
00415d8e  6820904400                PUSH s_wait:_%d_next:_%d_00449020  ; s_wait:_%d_next:_%d_00449020, str="wait: %d   next: %d"
00415d93  50                        PUSH EAX
00415d94  ffd7                      CALL EDI
00415d96  8b0d6cf84400              MOV ECX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
00415d9c  69c978010000              IMUL ECX,ECX,0x178
00415da2  8d0431                    LEA EAX,[ECX + ESI*0x1]
00415da5  bab7000000                MOV EDX,0xb7
00415daa  2b90f8070000              SUB EDX,dword ptr [EAX + 0x7f8]
00415db0  b9c8000000                MOV ECX,0xc8
00415db5  2b88f4070000              SUB ECX,dword ptr [EAX + 0x7f4]
00415dbb  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00415dc0  52                        PUSH EDX
00415dc1  51                        PUSH ECX
00415dc2  68ffffff00                PUSH 0xffffff
00415dc7  55                        PUSH EBP
00415dc8  8d542470                  LEA EDX,[ESP + 0x70]
00415dcc  52                        PUSH EDX
00415dcd  50                        PUSH EAX
00415dce  e8bdb4feff                CALL FUN_00401290  ; FUN_00401290
00415dd3  8b0d70f84400              MOV ECX,dword ptr [DAT_0044f870]  ; DAT_0044f870
00415dd9  8b4170                    MOV EAX,dword ptr [ECX + 0x70]
00415ddc  83c450                    ADD ESP,0x50
00415ddf  8bd0                      MOV EDX,EAX
00415de1  69d278010000              IMUL EDX,EDX,0x178
00415de7  8d0c32                    LEA ECX,[EDX + ESI*0x1]
00415dea  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00415df0  52                        PUSH EDX
00415df1  55                        PUSH EBP
00415df2  55                        PUSH EBP
00415df3  55                        PUSH EBP
00415df4  50                        PUSH EAX
00415df5  b8c8000000                MOV EAX,0xc8
00415dfa  2b81f8070000              SUB EAX,dword ptr [ECX + 0x7f8]
00415e00  ba90010000                MOV EDX,0x190
00415e05  2b91f4070000              SUB EDX,dword ptr [ECX + 0x7f4]
00415e0b  50                        PUSH EAX
00415e0c  52                        PUSH EDX
00415e0d  8bce                      MOV ECX,ESI
00415e0f  e85c60ffff                CALL FUN_0040be70  ; FUN_0040be70
00415e14  8b1d6cf84400              MOV EBX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
00415e1a  8bc3                      MOV EAX,EBX
00415e1c  69c078010000              IMUL EAX,EAX,0x178
00415e22  8bbc30cc080000            MOV EDI,dword ptr [EAX + ESI*0x1 + 0x8cc]
00415e29  3bfd                      CMP EDI,EBP
00415e2b  8d0c30                    LEA ECX,[EAX + ESI*0x1]
00415e2e  0f8e12010000              JLE LAB_00415f46
00415e34  392d64f84400              CMP dword ptr [DAT_0044f864],EBP  ; DAT_0044f864
00415e3a  0f8506010000              JNZ LAB_00415f46
00415e40  833de427450001            CMP dword ptr [DAT_004527e4],0x1  ; DAT_004527e4
00415e47  7519                      JNZ LAB_00415e62
00415e49  392d54f84400              CMP dword ptr [DAT_0044f854],EBP  ; DAT_0044f854
00415e4f  7511                      JNZ LAB_00415e62
00415e51  a15cf84400                MOV EAX,[DAT_0044f85c]  ; DAT_0044f85c
00415e56  83c001                    ADD EAX,0x1
00415e59  99                        CDQ
00415e5a  f7ff                      IDIV EDI
00415e5c  89155cf84400              MOV dword ptr [DAT_0044f85c],EDX  ; DAT_0044f85c
LAB_00415e62:
00415e62  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00415e69  0f85c1000000              JNZ LAB_00415f30
00415e6f  a150f84400                MOV EAX,[DAT_0044f850]  ; DAT_0044f850
00415e74  3bc5                      CMP EAX,EBP
00415e76  751b                      JNZ LAB_00415e93
00415e78  8b15f0464500              MOV EDX,dword ptr [DAT_004546f0]  ; DAT_004546f0
00415e7e  a1dc3c4500                MOV EAX,[DAT_00453cdc]  ; DAT_00453cdc
00415e83  89154cf84400              MOV dword ptr [DAT_0044f84c],EDX  ; DAT_0044f84c
00415e89  a348f84400                MOV [DAT_0044f848],EAX  ; DAT_0044f848
00415e8e  e99d000000                JMP LAB_00415f30
LAB_00415e93:
00415e93  83f801                    CMP EAX,0x1
00415e96  0f8594000000              JNZ LAB_00415f30
00415e9c  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00415ea1  8b154cf84400              MOV EDX,dword ptr [DAT_0044f84c]  ; DAT_0044f84c
00415ea7  3bd0                      CMP EDX,EAX
00415ea9  8b3ddc3c4500              MOV EDI,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00415eaf  a344f84400                MOV [DAT_0044f844],EAX  ; DAT_0044f844
00415eb4  893d40f84400              MOV dword ptr [DAT_0044f840],EDI  ; DAT_0044f840
00415eba  7e0a                      JLE LAB_00415ec6
00415ebc  2bd0                      SUB EDX,EAX
00415ebe  8be8                      MOV EBP,EAX
00415ec0  89542414                  MOV dword ptr [ESP + local_150],EDX
00415ec4  eb08                      JMP LAB_00415ece
LAB_00415ec6:
00415ec6  2bc2                      SUB EAX,EDX
00415ec8  8bea                      MOV EBP,EDX
00415eca  89442414                  MOV dword ptr [ESP + local_150],EAX
LAB_00415ece:
00415ece  a148f84400                MOV EAX,[DAT_0044f848]  ; DAT_0044f848
00415ed3  3bc7                      CMP EAX,EDI
00415ed5  7e0a                      JLE LAB_00415ee1
00415ed7  2bc7                      SUB EAX,EDI
00415ed9  8bd7                      MOV EDX,EDI
00415edb  89442418                  MOV dword ptr [ESP + local_14c],EAX
00415edf  eb08                      JMP LAB_00415ee9
LAB_00415ee1:
00415ee1  2bf8                      SUB EDI,EAX
00415ee3  8bd0                      MOV EDX,EAX
00415ee5  897c2418                  MOV dword ptr [ESP + local_14c],EDI
LAB_00415ee9:
00415ee9  a15cf84400                MOV EAX,[DAT_0044f85c]  ; DAT_0044f85c
00415eee  8bb9f4070000              MOV EDI,dword ptr [ECX + 0x7f4]
00415ef4  8d0480                    LEA EAX,[EAX + EAX*0x4]
00415ef7  c1e004                    SHL EAX,0x4
00415efa  0381d4080000              ADD EAX,dword ptr [ECX + 0x8d4]
00415f00  8dbc2f38ffffff            LEA EDI,[EDI + EBP*0x1 + 0xffffff38]
00415f07  897804                    MOV dword ptr [EAX + 0x4],EDI
00415f0a  8bb9f8070000              MOV EDI,dword ptr [ECX + 0x7f8]
00415f10  8d941738ffffff            LEA EDX,[EDI + EDX*0x1 + 0xffffff38]
00415f17  895008                    MOV dword ptr [EAX + 0x8],EDX
00415f1a  8b542414                  MOV EDX,dword ptr [ESP + local_150]
00415f1e  83c201                    ADD EDX,0x1
00415f21  89500c                    MOV dword ptr [EAX + 0xc],EDX
00415f24  8b542418                  MOV EDX,dword ptr [ESP + local_14c]
00415f28  83c201                    ADD EDX,0x1
00415f2b  895010                    MOV dword ptr [EAX + 0x10],EDX
00415f2e  33ed                      XOR EBP,EBP
LAB_00415f30:
00415f30  a180754500                MOV EAX,[DAT_00457580]  ; DAT_00457580
00415f35  8b15e4274500              MOV EDX,dword ptr [DAT_004527e4]  ; DAT_004527e4
00415f3b  a350f84400                MOV [DAT_0044f850],EAX  ; DAT_0044f850
00415f40  891554f84400              MOV dword ptr [DAT_0044f854],EDX  ; DAT_0044f854
LAB_00415f46:
00415f46  8d4306                    LEA EAX,[EBX + 0x6]
00415f49  69c078010000              IMUL EAX,EAX,0x178
00415f4f  8b3c30                    MOV EDI,dword ptr [EAX + ESI*0x1]
00415f52  3bfd                      CMP EDI,EBP
00415f54  0f8e1b010000              JLE LAB_00416075
00415f5a  b801000000                MOV EAX,0x1
00415f5f  390564f84400              CMP dword ptr [DAT_0044f864],EAX  ; DAT_0044f864
00415f65  0f850a010000              JNZ LAB_00416075
00415f6b  3905e4274500              CMP dword ptr [DAT_004527e4],EAX  ; DAT_004527e4
00415f71  7519                      JNZ LAB_00415f8c
00415f73  392d3cf84400              CMP dword ptr [DAT_0044f83c],EBP  ; DAT_0044f83c
00415f79  7511                      JNZ LAB_00415f8c
00415f7b  a158f84400                MOV EAX,[DAT_0044f858]  ; DAT_0044f858
00415f80  83c001                    ADD EAX,0x1
00415f83  99                        CDQ
00415f84  f7ff                      IDIV EDI
00415f86  891558f84400              MOV dword ptr [DAT_0044f858],EDX  ; DAT_0044f858
LAB_00415f8c:
00415f8c  833d8075450001            CMP dword ptr [DAT_00457580],0x1  ; DAT_00457580
00415f93  0f85c1000000              JNZ LAB_0041605a
00415f99  a138f84400                MOV EAX,[DAT_0044f838]  ; DAT_0044f838
00415f9e  3bc5                      CMP EAX,EBP
00415fa0  751d                      JNZ LAB_00415fbf
00415fa2  8b0df0464500              MOV ECX,dword ptr [DAT_004546f0]  ; DAT_004546f0
00415fa8  8b15dc3c4500              MOV EDX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00415fae  890d34f84400              MOV dword ptr [DAT_0044f834],ECX  ; DAT_0044f834
00415fb4  891530f84400              MOV dword ptr [DAT_0044f830],EDX  ; DAT_0044f830
00415fba  e99b000000                JMP LAB_0041605a
LAB_00415fbf:
00415fbf  83f801                    CMP EAX,0x1
00415fc2  0f8592000000              JNZ LAB_0041605a
00415fc8  a1f0464500                MOV EAX,[DAT_004546f0]  ; DAT_004546f0
00415fcd  8b1534f84400              MOV EDX,dword ptr [DAT_0044f834]  ; DAT_0044f834
00415fd3  3bd0                      CMP EDX,EAX
00415fd5  8b3ddc3c4500              MOV EDI,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00415fdb  a32cf84400                MOV [DAT_0044f82c],EAX  ; DAT_0044f82c
00415fe0  893d28f84400              MOV dword ptr [DAT_0044f828],EDI  ; DAT_0044f828
00415fe6  7e0a                      JLE LAB_00415ff2
00415fe8  2bd0                      SUB EDX,EAX
00415fea  8be8                      MOV EBP,EAX
00415fec  89542418                  MOV dword ptr [ESP + local_14c],EDX
00415ff0  eb08                      JMP LAB_00415ffa
LAB_00415ff2:
00415ff2  2bc2                      SUB EAX,EDX
00415ff4  8bea                      MOV EBP,EDX
00415ff6  89442418                  MOV dword ptr [ESP + local_14c],EAX
LAB_00415ffa:
00415ffa  a130f84400                MOV EAX,[DAT_0044f830]  ; DAT_0044f830
00415fff  3bc7                      CMP EAX,EDI
00416001  7e0a                      JLE LAB_0041600d
00416003  2bc7                      SUB EAX,EDI
00416005  8bd7                      MOV EDX,EDI
00416007  89442414                  MOV dword ptr [ESP + local_150],EAX
0041600b  eb08                      JMP LAB_00416015
LAB_0041600d:
0041600d  2bf8                      SUB EDI,EAX
0041600f  8bd0                      MOV EDX,EAX
00416011  897c2414                  MOV dword ptr [ESP + local_150],EDI
LAB_00416015:
00416015  8bb9d8080000              MOV EDI,dword ptr [ECX + 0x8d8]
0041601b  a158f84400                MOV EAX,[DAT_0044f858]  ; DAT_0044f858
00416020  8d0480                    LEA EAX,[EAX + EAX*0x4]
00416023  8d04c7                    LEA EAX,[EDI + EAX*0x8]
00416026  8bb9f4070000              MOV EDI,dword ptr [ECX + 0x7f4]
0041602c  8dbc2f38ffffff            LEA EDI,[EDI + EBP*0x1 + 0xffffff38]
00416033  897804                    MOV dword ptr [EAX + 0x4],EDI
00416036  8b89f8070000              MOV ECX,dword ptr [ECX + 0x7f8]
0041603c  8d941138ffffff            LEA EDX,[ECX + EDX*0x1 + 0xffffff38]
00416043  8b4c2418                  MOV ECX,dword ptr [ESP + local_14c]
00416047  895008                    MOV dword ptr [EAX + 0x8],EDX
0041604a  8b542414                  MOV EDX,dword ptr [ESP + local_150]
0041604e  83c101                    ADD ECX,0x1
00416051  83c201                    ADD EDX,0x1
00416054  89480c                    MOV dword ptr [EAX + 0xc],ECX
00416057  895010                    MOV dword ptr [EAX + 0x10],EDX
LAB_0041605a:
0041605a  a180754500                MOV EAX,[DAT_00457580]  ; DAT_00457580
0041605f  8b0de4274500              MOV ECX,dword ptr [DAT_004527e4]  ; DAT_004527e4
00416065  a338f84400                MOV [DAT_0044f838],EAX  ; DAT_0044f838
0041606a  890d3cf84400              MOV dword ptr [DAT_0044f83c],ECX  ; DAT_0044f83c
00416070  e9ee010000                JMP LAB_00416263
LAB_00416075:
00416075  392d64f84400              CMP dword ptr [DAT_0044f864],EBP  ; DAT_0044f864
0041607b  0f85e2010000              JNZ LAB_00416263
00416081  a160f84400                MOV EAX,[DAT_0044f860]  ; DAT_0044f860
00416086  83f802                    CMP EAX,0x2
00416089  0f84ca020000              JZ LAB_00416359
0041608f  83f804                    CMP EAX,0x4
00416092  0f84cb010000              JZ LAB_00416263
00416098  3bfd                      CMP EDI,EBP
0041609a  896c2414                  MOV dword ptr [ESP + local_150],EBP
0041609e  0f8edd000000              JLE LAB_00416181
004160a4  33ed                      XOR EBP,EBP
004160a6  eb08                      JMP LAB_004160b0
LAB_004160b0:
004160b0  8bd3                      MOV EDX,EBX
004160b2  69d278010000              IMUL EDX,EDX,0x178
004160b8  8bbc32d8080000            MOV EDI,dword ptr [EDX + ESI*0x1 + 0x8d8]
004160bf  8d0432                    LEA EAX,[EDX + ESI*0x1]
004160c2  03fd                      ADD EDI,EBP
004160c4  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004160cb  0f8e8e000000              JLE LAB_0041615f
004160d1  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004160d4  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
004160d7  68ff000000                PUSH 0xff
004160dc  51                        PUSH ECX
004160dd  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
004160e0  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
004160e6  52                        PUSH EDX
004160e7  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
004160ea  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
004160f0  81c1c8000000              ADD ECX,0xc8
004160f6  51                        PUSH ECX
004160f7  81c2c8000000              ADD EDX,0xc8
004160fd  52                        PUSH EDX
004160fe  e85df0ffff                CALL FUN_00415160  ; FUN_00415160
00416103  83c414                    ADD ESP,0x14
00416106  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
0041610d  7e4a                      JLE LAB_00416159
0041610f  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416114  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
00416117  69c078010000              IMUL EAX,EAX,0x178
0041611d  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
00416120  83e902                    SUB ECX,0x2
00416123  6890000000                PUSH 0x90
00416128  51                        PUSH ECX
00416129  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
0041612c  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
00416133  83ea02                    SUB EDX,0x2
00416136  52                        PUSH EDX
00416137  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
0041613a  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
00416141  03c6                      ADD EAX,ESI
00416143  81c1c9000000              ADD ECX,0xc9
00416149  51                        PUSH ECX
0041614a  81c2c9000000              ADD EDX,0xc9
00416150  52                        PUSH EDX
00416151  e80af0ffff                CALL FUN_00415160  ; FUN_00415160
00416156  83c414                    ADD ESP,0x14
LAB_00416159:
00416159  8b1d6cf84400              MOV EBX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
LAB_0041615f:
0041615f  8b442414                  MOV EAX,dword ptr [ESP + local_150]
00416163  8d4b06                    LEA ECX,[EBX + 0x6]
00416166  69c978010000              IMUL ECX,ECX,0x178
0041616c  83c001                    ADD EAX,0x1
0041616f  83c528                    ADD EBP,0x28
00416172  3b0431                    CMP EAX,dword ptr [ECX + ESI*0x1]
00416175  89442414                  MOV dword ptr [ESP + local_150],EAX
00416179  0f8c31ffffff              JL LAB_004160b0
0041617f  33ed                      XOR EBP,EBP
LAB_00416181:
00416181  8d5306                    LEA EDX,[EBX + 0x6]
00416184  69d278010000              IMUL EDX,EDX,0x178
0041618a  392c32                    CMP dword ptr [EDX + ESI*0x1],EBP
0041618d  0f8ed0000000              JLE LAB_00416263
00416193  833d64f8440001            CMP dword ptr [DAT_0044f864],0x1  ; DAT_0044f864
0041619a  0f85c3000000              JNZ LAB_00416263
004161a0  833d60f8440002            CMP dword ptr [DAT_0044f860],0x2  ; DAT_0044f860
004161a7  0f84ac010000              JZ LAB_00416359
004161ad  8b0d58f84400              MOV ECX,dword ptr [DAT_0044f858]  ; DAT_0044f858
004161b3  8bc3                      MOV EAX,EBX
004161b5  69c078010000              IMUL EAX,EAX,0x178
004161bb  8b9430d8080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x8d8]
004161c2  03c6                      ADD EAX,ESI
004161c4  392d74f84400              CMP dword ptr [DAT_0044f874],EBP  ; DAT_0044f874
004161ca  8d0c89                    LEA ECX,[ECX + ECX*0x4]
004161cd  8d3cca                    LEA EDI,[EDX + ECX*0x8]
004161d0  0f8e8d000000              JLE LAB_00416263
004161d6  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004161d9  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
004161dc  68ffffff00                PUSH 0xffffff
004161e1  51                        PUSH ECX
004161e2  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
004161e5  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
004161eb  52                        PUSH EDX
004161ec  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
004161ef  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
004161f5  81c1c8000000              ADD ECX,0xc8
004161fb  51                        PUSH ECX
004161fc  81c2c8000000              ADD EDX,0xc8
00416202  52                        PUSH EDX
00416203  e858efffff                CALL FUN_00415160  ; FUN_00415160
00416208  83c414                    ADD ESP,0x14
0041620b  392d74f84400              CMP dword ptr [DAT_0044f874],EBP  ; DAT_0044f874
00416211  7e4a                      JLE LAB_0041625d
00416213  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416218  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
0041621b  69c078010000              IMUL EAX,EAX,0x178
00416221  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
00416224  83e902                    SUB ECX,0x2
00416227  68c8000000                PUSH 0xc8
0041622c  51                        PUSH ECX
0041622d  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
00416230  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
00416237  83ea02                    SUB EDX,0x2
0041623a  52                        PUSH EDX
0041623b  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
0041623e  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
00416245  03c6                      ADD EAX,ESI
00416247  81c1c9000000              ADD ECX,0xc9
0041624d  51                        PUSH ECX
0041624e  81c2c9000000              ADD EDX,0xc9
00416254  52                        PUSH EDX
00416255  e806efffff                CALL FUN_00415160  ; FUN_00415160
0041625a  83c414                    ADD ESP,0x14
LAB_0041625d:
0041625d  8b1d6cf84400              MOV EBX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
LAB_00416263:
00416263  a160f84400                MOV EAX,[DAT_0044f860]  ; DAT_0044f860
00416268  83f802                    CMP EAX,0x2
0041626b  0f84e8000000              JZ LAB_00416359
00416271  83f804                    CMP EAX,0x4
00416274  0f84df000000              JZ LAB_00416359
0041627a  8bc3                      MOV EAX,EBX
0041627c  69c078010000              IMUL EAX,EAX,0x178
00416282  33ed                      XOR EBP,EBP
00416284  03c6                      ADD EAX,ESI
00416286  39a8cc080000              CMP dword ptr [EAX + 0x8cc],EBP
0041628c  0f8ec7000000              JLE LAB_00416359
00416292  896c2414                  MOV dword ptr [ESP + local_150],EBP
LAB_00416296:
00416296  8bb8d4080000              MOV EDI,dword ptr [EAX + 0x8d4]
0041629c  037c2414                  ADD EDI,dword ptr [ESP + local_150]
004162a0  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004162a7  0f8e8e000000              JLE LAB_0041633b
004162ad  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004162b0  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
004162b3  680000ff00                PUSH 0xff0000
004162b8  51                        PUSH ECX
004162b9  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
004162bc  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
004162c2  52                        PUSH EDX
004162c3  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
004162c6  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
004162cc  81c1c8000000              ADD ECX,0xc8
004162d2  51                        PUSH ECX
004162d3  81c2c8000000              ADD EDX,0xc8
004162d9  52                        PUSH EDX
004162da  e881eeffff                CALL FUN_00415160  ; FUN_00415160
004162df  83c414                    ADD ESP,0x14
004162e2  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004162e9  7e4a                      JLE LAB_00416335
004162eb  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
004162f0  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004162f3  69c078010000              IMUL EAX,EAX,0x178
004162f9  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
004162fc  83e902                    SUB ECX,0x2
004162ff  6800009000                PUSH 0x900000
00416304  51                        PUSH ECX
00416305  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
00416308  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
0041630f  83ea02                    SUB EDX,0x2
00416312  52                        PUSH EDX
00416313  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
00416316  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
0041631d  03c6                      ADD EAX,ESI
0041631f  81c1c9000000              ADD ECX,0xc9
00416325  51                        PUSH ECX
00416326  81c2c9000000              ADD EDX,0xc9
0041632c  52                        PUSH EDX
0041632d  e82eeeffff                CALL FUN_00415160  ; FUN_00415160
00416332  83c414                    ADD ESP,0x14
LAB_00416335:
00416335  8b1d6cf84400              MOV EBX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
LAB_0041633b:
0041633b  8344241450                ADD dword ptr [ESP + local_150],0x50
00416340  8bc3                      MOV EAX,EBX
00416342  69c078010000              IMUL EAX,EAX,0x178
00416348  83c501                    ADD EBP,0x1
0041634b  03c6                      ADD EAX,ESI
0041634d  3ba8cc080000              CMP EBP,dword ptr [EAX + 0x8cc]
00416353  0f8c3dffffff              JL LAB_00416296
LAB_00416359:
00416359  8bcb                      MOV ECX,EBX
0041635b  69c978010000              IMUL ECX,ECX,0x178
00416361  83bc31cc08000000          CMP dword ptr [ECX + ESI*0x1 + 0x8cc],0x0
00416369  8d0431                    LEA EAX,[ECX + ESI*0x1]
0041636c  0f8ed2000000              JLE LAB_00416444
00416372  833d64f8440000            CMP dword ptr [DAT_0044f864],0x0  ; DAT_0044f864
00416379  0f85c5000000              JNZ LAB_00416444
0041637f  8b0d60f84400              MOV ECX,dword ptr [DAT_0044f860]  ; DAT_0044f860
00416385  83f902                    CMP ECX,0x2
00416388  0f84a0020000              JZ LAB_0041662e
0041638e  83f904                    CMP ECX,0x4
00416391  0f8497020000              JZ LAB_0041662e
00416397  8b3d5cf84400              MOV EDI,dword ptr [DAT_0044f85c]  ; DAT_0044f85c
0041639d  8d3cbf                    LEA EDI,[EDI + EDI*0x4]
004163a0  c1e704                    SHL EDI,0x4
004163a3  03b8d4080000              ADD EDI,dword ptr [EAX + 0x8d4]
004163a9  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004163b0  0f8e78020000              JLE LAB_0041662e
004163b6  8b5710                    MOV EDX,dword ptr [EDI + 0x10]
004163b9  8b4f0c                    MOV ECX,dword ptr [EDI + 0xc]
004163bc  68ffffff00                PUSH 0xffffff
004163c1  52                        PUSH EDX
004163c2  8b5708                    MOV EDX,dword ptr [EDI + 0x8]
004163c5  2b90f8070000              SUB EDX,dword ptr [EAX + 0x7f8]
004163cb  51                        PUSH ECX
004163cc  8b4f04                    MOV ECX,dword ptr [EDI + 0x4]
004163cf  2b88f4070000              SUB ECX,dword ptr [EAX + 0x7f4]
004163d5  81c2c8000000              ADD EDX,0xc8
004163db  52                        PUSH EDX
004163dc  81c1c8000000              ADD ECX,0xc8
004163e2  51                        PUSH ECX
004163e3  e878edffff                CALL FUN_00415160  ; FUN_00415160
004163e8  83c414                    ADD ESP,0x14
004163eb  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004163f2  7e4a                      JLE LAB_0041643e
004163f4  8b156cf84400              MOV EDX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
004163fa  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004163fd  69d278010000              IMUL EDX,EDX,0x178
00416403  8d0432                    LEA EAX,[EDX + ESI*0x1]
00416406  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
00416409  83e902                    SUB ECX,0x2
0041640c  680000c800                PUSH 0xc80000
00416411  51                        PUSH ECX
00416412  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
00416415  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
0041641b  83ea02                    SUB EDX,0x2
0041641e  52                        PUSH EDX
0041641f  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
00416422  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
00416428  81c1c9000000              ADD ECX,0xc9
0041642e  51                        PUSH ECX
0041642f  81c2c9000000              ADD EDX,0xc9
00416435  52                        PUSH EDX
00416436  e825edffff                CALL FUN_00415160  ; FUN_00415160
0041643b  83c414                    ADD ESP,0x14
LAB_0041643e:
0041643e  8b1d6cf84400              MOV EBX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
LAB_00416444:
00416444  833d64f8440001            CMP dword ptr [DAT_0044f864],0x1  ; DAT_0044f864
0041644b  0f85dd010000              JNZ LAB_0041662e
00416451  a160f84400                MOV EAX,[DAT_0044f860]  ; DAT_0044f860
00416456  83f802                    CMP EAX,0x2
00416459  0f84cf010000              JZ LAB_0041662e
0041645f  83f804                    CMP EAX,0x4
00416462  0f84c6010000              JZ LAB_0041662e
00416468  8d4306                    LEA EAX,[EBX + 0x6]
0041646b  69c078010000              IMUL EAX,EAX,0x178
00416471  833c3000                  CMP dword ptr [EAX + ESI*0x1],0x0
00416475  c744241400000000          MOV dword ptr [ESP + local_150],0x0
0041647d  0f8edc000000              JLE LAB_0041655f
00416483  33ed                      XOR EBP,EBP
00416485  eb09                      JMP LAB_00416490
LAB_00416490:
00416490  8bcb                      MOV ECX,EBX
00416492  69c978010000              IMUL ECX,ECX,0x178
00416498  8bbc31d8080000            MOV EDI,dword ptr [ECX + ESI*0x1 + 0x8d8]
0041649f  8d0431                    LEA EAX,[ECX + ESI*0x1]
004164a2  03fd                      ADD EDI,EBP
004164a4  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004164ab  0f8e8e000000              JLE LAB_0041653f
004164b1  8b5710                    MOV EDX,dword ptr [EDI + 0x10]
004164b4  8b4f0c                    MOV ECX,dword ptr [EDI + 0xc]
004164b7  68ff000000                PUSH 0xff
004164bc  52                        PUSH EDX
004164bd  8b5708                    MOV EDX,dword ptr [EDI + 0x8]
004164c0  2b90f8070000              SUB EDX,dword ptr [EAX + 0x7f8]
004164c6  51                        PUSH ECX
004164c7  8b4f04                    MOV ECX,dword ptr [EDI + 0x4]
004164ca  2b88f4070000              SUB ECX,dword ptr [EAX + 0x7f4]
004164d0  81c2c8000000              ADD EDX,0xc8
004164d6  52                        PUSH EDX
004164d7  81c1c8000000              ADD ECX,0xc8
004164dd  51                        PUSH ECX
004164de  e87decffff                CALL FUN_00415160  ; FUN_00415160
004164e3  83c414                    ADD ESP,0x14
004164e6  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004164ed  7e4a                      JLE LAB_00416539
004164ef  8b156cf84400              MOV EDX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
004164f5  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004164f8  69d278010000              IMUL EDX,EDX,0x178
004164fe  8d0432                    LEA EAX,[EDX + ESI*0x1]
00416501  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
00416504  83e902                    SUB ECX,0x2
00416507  6890000000                PUSH 0x90
0041650c  51                        PUSH ECX
0041650d  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
00416510  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
00416516  83ea02                    SUB EDX,0x2
00416519  52                        PUSH EDX
0041651a  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
0041651d  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
00416523  81c1c9000000              ADD ECX,0xc9
00416529  51                        PUSH ECX
0041652a  81c2c9000000              ADD EDX,0xc9
00416530  52                        PUSH EDX
00416531  e82aecffff                CALL FUN_00415160  ; FUN_00415160
00416536  83c414                    ADD ESP,0x14
LAB_00416539:
00416539  8b1d6cf84400              MOV EBX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
LAB_0041653f:
0041653f  8b442414                  MOV EAX,dword ptr [ESP + local_150]
00416543  8d4b06                    LEA ECX,[EBX + 0x6]
00416546  69c978010000              IMUL ECX,ECX,0x178
0041654c  83c001                    ADD EAX,0x1
0041654f  83c528                    ADD EBP,0x28
00416552  3b0431                    CMP EAX,dword ptr [ECX + ESI*0x1]
00416555  89442414                  MOV dword ptr [ESP + local_150],EAX
00416559  0f8c31ffffff              JL LAB_00416490
LAB_0041655f:
0041655f  8d5306                    LEA EDX,[EBX + 0x6]
00416562  69d278010000              IMUL EDX,EDX,0x178
00416568  833c3200                  CMP dword ptr [EDX + ESI*0x1],0x0
0041656c  0f8ebc000000              JLE LAB_0041662e
00416572  833d64f8440001            CMP dword ptr [DAT_0044f864],0x1  ; DAT_0044f864
00416579  0f85af000000              JNZ LAB_0041662e
0041657f  a158f84400                MOV EAX,[DAT_0044f858]  ; DAT_0044f858
00416584  69db78010000              IMUL EBX,EBX,0x178
0041658a  8b8c33d8080000            MOV ECX,dword ptr [EBX + ESI*0x1 + 0x8d8]
00416591  03de                      ADD EBX,ESI
00416593  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
0041659a  8d0480                    LEA EAX,[EAX + EAX*0x4]
0041659d  8d3cc1                    LEA EDI,[ECX + EAX*0x8]
004165a0  0f8e88000000              JLE LAB_0041662e
004165a6  8b5710                    MOV EDX,dword ptr [EDI + 0x10]
004165a9  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
004165ac  2b8bf8070000              SUB ECX,dword ptr [EBX + 0x7f8]
004165b2  8b470c                    MOV EAX,dword ptr [EDI + 0xc]
004165b5  68ffffff00                PUSH 0xffffff
004165ba  52                        PUSH EDX
004165bb  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
004165be  2b93f4070000              SUB EDX,dword ptr [EBX + 0x7f4]
004165c4  50                        PUSH EAX
004165c5  81c1c8000000              ADD ECX,0xc8
004165cb  51                        PUSH ECX
004165cc  81c2c8000000              ADD EDX,0xc8
004165d2  52                        PUSH EDX
004165d3  e888ebffff                CALL FUN_00415160  ; FUN_00415160
004165d8  83c414                    ADD ESP,0x14
004165db  833d74f8440000            CMP dword ptr [DAT_0044f874],0x0  ; DAT_0044f874
004165e2  7e4a                      JLE LAB_0041662e
004165e4  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
004165e9  8b4f10                    MOV ECX,dword ptr [EDI + 0x10]
004165ec  69c078010000              IMUL EAX,EAX,0x178
004165f2  8b570c                    MOV EDX,dword ptr [EDI + 0xc]
004165f5  83e902                    SUB ECX,0x2
004165f8  68c8000000                PUSH 0xc8
004165fd  51                        PUSH ECX
004165fe  8b4f08                    MOV ECX,dword ptr [EDI + 0x8]
00416601  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
00416608  83ea02                    SUB EDX,0x2
0041660b  52                        PUSH EDX
0041660c  8b5704                    MOV EDX,dword ptr [EDI + 0x4]
0041660f  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
00416616  03c6                      ADD EAX,ESI
00416618  81c1c9000000              ADD ECX,0xc9
0041661e  51                        PUSH ECX
0041661f  81c2c9000000              ADD EDX,0xc9
00416625  52                        PUSH EDX
00416626  e835ebffff                CALL FUN_00415160  ; FUN_00415160
0041662b  83c414                    ADD ESP,0x14
LAB_0041662e:
0041662e  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00416633  8b0ddc3c4500              MOV ECX,dword ptr [DAT_00453cdc]  ; DAT_00453cdc
00416639  8b15f0464500              MOV EDX,dword ptr [DAT_004546f0]  ; DAT_004546f0
0041663f  50                        PUSH EAX
00416640  6a00                      PUSH 0x0
00416642  6a01                      PUSH 0x1
00416644  6aff                      PUSH -0x1
00416646  83c1f6                    ADD ECX,-0xa
00416649  51                        PUSH ECX
0041664a  8b0d24f84400              MOV ECX,dword ptr [DAT_0044f824]  ; DAT_0044f824
00416650  83c2f6                    ADD EDX,-0xa
00416653  52                        PUSH EDX
00416654  e8b7890200                CALL FUN_0043f010  ; FUN_0043f010
00416659  833d64f8440000            CMP dword ptr [DAT_0044f864],0x0  ; DAT_0044f864
00416660  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416665  7541                      JNZ LAB_004166a8
00416667  69c078010000              IMUL EAX,EAX,0x178
0041666d  8b9430cc080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x8cc]
00416674  85d2                      TEST EDX,EDX
00416676  8d0c30                    LEA ECX,[EAX + ESI*0x1]
00416679  7e6f                      JLE LAB_004166ea
0041667b  a15cf84400                MOV EAX,[DAT_0044f85c]  ; DAT_0044f85c
00416680  8b89d4080000              MOV ECX,dword ptr [ECX + 0x8d4]
00416686  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0041668c  8d0480                    LEA EAX,[EAX + EAX*0x4]
0041668f  c1e004                    SHL EAX,0x4
00416692  8b0401                    MOV EAX,dword ptr [ECX + EAX*0x1]
00416695  50                        PUSH EAX
00416696  52                        PUSH EDX
00416697  8d4c2430                  LEA ECX,[ESP + 0x30]
0041669b  6800904400                PUSH s_itr_mode_no:_%d_kind:_%d_00449000  ; s_itr_mode_no:_%d_kind:_%d_00449000, str="itr mode   no: %d   kind: %d"
004166a0  51                        PUSH ECX
004166a1  ffd7                      CALL EDI
004166a3  83c410                    ADD ESP,0x10
004166a6  eb48                      JMP LAB_004166f0
LAB_004166a8:
004166a8  8d5006                    LEA EDX,[EAX + 0x6]
004166ab  69d278010000              IMUL EDX,EDX,0x178
004166b1  8b1432                    MOV EDX,dword ptr [EDX + ESI*0x1]
004166b4  85d2                      TEST EDX,EDX
004166b6  7e32                      JLE LAB_004166ea
004166b8  8b0d58f84400              MOV ECX,dword ptr [DAT_0044f858]  ; DAT_0044f858
004166be  69c078010000              IMUL EAX,EAX,0x178
004166c4  8b8430d8080000            MOV EAX,dword ptr [EAX + ESI*0x1 + 0x8d8]
004166cb  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
004166d1  8d0c89                    LEA ECX,[ECX + ECX*0x4]
004166d4  8b0cc8                    MOV ECX,dword ptr [EAX + ECX*0x8]
004166d7  51                        PUSH ECX
004166d8  52                        PUSH EDX
004166d9  8d542430                  LEA EDX,[ESP + 0x30]
004166dd  68e08f4400                PUSH s_bdy_mode_no:_%d_kind:_%d_00448fe0  ; s_bdy_mode_no:_%d_kind:_%d_00448fe0, str="bdy mode   no: %d   kind: %d"
004166e2  52                        PUSH EDX
004166e3  ffd7                      CALL EDI
004166e5  83c410                    ADD ESP,0x10
004166e8  eb06                      JMP LAB_004166f0
LAB_004166ea:
004166ea  8b3d74714400              MOV EDI,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
LAB_004166f0:
004166f0  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
004166f6  6a32                      PUSH 0x32
004166f8  6a00                      PUSH 0x0
004166fa  68ffffff00                PUSH 0xffffff
004166ff  6a00                      PUSH 0x0
00416701  8d442438                  LEA EAX,[ESP + 0x38]
00416705  50                        PUSH EAX
00416706  51                        PUSH ECX
00416707  e884abfeff                CALL FUN_00401290  ; FUN_00401290
0041670c  83c418                    ADD ESP,0x18
0041670f  833d60f8440001            CMP dword ptr [DAT_0044f860],0x1  ; DAT_0044f860
00416716  753e                      JNZ LAB_00416756
00416718  8b156cf84400              MOV EDX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
0041671e  69d278010000              IMUL EDX,EDX,0x178
00416724  8b84322c080000            MOV EAX,dword ptr [EDX + ESI*0x1 + 0x82c]
0041672b  50                        PUSH EAX
0041672c  8d4c242c                  LEA ECX,[ESP + 0x2c]
00416730  68d08f4400                PUSH s_cpoint:_%d_00448fd0  ; s_cpoint:_%d_00448fd0, str="cpoint: %d  "
00416735  51                        PUSH ECX
00416736  ffd7                      CALL EDI
00416738  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041673d  6a46                      PUSH 0x46
0041673f  6a00                      PUSH 0x0
00416741  68ffffff00                PUSH 0xffffff
00416746  6a00                      PUSH 0x0
00416748  8d542444                  LEA EDX,[ESP + 0x44]
0041674c  52                        PUSH EDX
0041674d  50                        PUSH EAX
0041674e  e83dabfeff                CALL FUN_00401290  ; FUN_00401290
00416753  83c424                    ADD ESP,0x24
LAB_00416756:
00416756  bd02000000                MOV EBP,0x2
0041675b  392d60f84400              CMP dword ptr [DAT_0044f860],EBP  ; DAT_0044f860
00416761  7548                      JNZ LAB_004167ab
00416763  8b0d6cf84400              MOV ECX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
00416769  69c978010000              IMUL ECX,ECX,0x178
0041676f  8b943188080000            MOV EDX,dword ptr [ECX + ESI*0x1 + 0x888]
00416776  8d0431                    LEA EAX,[ECX + ESI*0x1]
00416779  8b807c080000              MOV EAX,dword ptr [EAX + 0x87c]
0041677f  52                        PUSH EDX
00416780  50                        PUSH EAX
00416781  8d4c2430                  LEA ECX,[ESP + 0x30]
00416785  68c08f4400                PUSH s_wpoint:_%d_%d_00448fc0  ; s_wpoint:_%d_%d_00448fc0, str="wpoint: %d  %d"
0041678a  51                        PUSH ECX
0041678b  ffd7                      CALL EDI
0041678d  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
00416792  6a46                      PUSH 0x46
00416794  6a00                      PUSH 0x0
00416796  68ffffff00                PUSH 0xffffff
0041679b  6a00                      PUSH 0x0
0041679d  8d542448                  LEA EDX,[ESP + 0x48]
004167a1  52                        PUSH EDX
004167a2  50                        PUSH EAX
004167a3  e8e8aafeff                CALL FUN_00401290  ; FUN_00401290
004167a8  83c428                    ADD ESP,0x28
LAB_004167ab:
004167ab  833d60f8440003            CMP dword ptr [DAT_0044f860],0x3  ; DAT_0044f860
004167b2  753f                      JNZ LAB_004167f3
004167b4  8b0d6cf84400              MOV ECX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
004167ba  69c978010000              IMUL ECX,ECX,0x178
004167c0  8b9431fc070000            MOV EDX,dword ptr [ECX + ESI*0x1 + 0x7fc]
004167c7  52                        PUSH EDX
004167c8  8d44242c                  LEA EAX,[ESP + 0x2c]
004167cc  68b08f4400                PUSH s_opoint:_%d_00448fb0  ; s_opoint:_%d_00448fb0, str="opoint: %d    "
004167d1  50                        PUSH EAX
004167d2  ffd7                      CALL EDI
004167d4  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
004167da  6a46                      PUSH 0x46
004167dc  6a00                      PUSH 0x0
004167de  68ffffff00                PUSH 0xffffff
004167e3  6a00                      PUSH 0x0
004167e5  8d4c2444                  LEA ECX,[ESP + 0x44]
004167e9  51                        PUSH ECX
004167ea  52                        PUSH EDX
004167eb  e8a0aafeff                CALL FUN_00401290  ; FUN_00401290
004167f0  83c424                    ADD ESP,0x24
LAB_004167f3:
004167f3  833d60f8440004            CMP dword ptr [DAT_0044f860],0x4  ; DAT_0044f860
004167fa  7548                      JNZ LAB_00416844
004167fc  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416801  69c078010000              IMUL EAX,EAX,0x178
00416807  8b8c3028080000            MOV ECX,dword ptr [EAX + ESI*0x1 + 0x828]
0041680e  8b943024080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x824]
00416815  03c6                      ADD EAX,ESI
00416817  51                        PUSH ECX
00416818  52                        PUSH EDX
00416819  8d442430                  LEA EAX,[ESP + 0x30]
0041681d  68a08f4400                PUSH s_bpoint:_%d_%d_00448fa0  ; s_bpoint:_%d_%d_00448fa0, str="bpoint: %d  %d"
00416822  50                        PUSH EAX
00416823  ffd7                      CALL EDI
00416825  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041682b  6a46                      PUSH 0x46
0041682d  6a00                      PUSH 0x0
0041682f  68ffffff00                PUSH 0xffffff
00416834  6a00                      PUSH 0x0
00416836  8d4c2448                  LEA ECX,[ESP + 0x48]
0041683a  51                        PUSH ECX
0041683b  52                        PUSH EDX
0041683c  e84faafeff                CALL FUN_00401290  ; FUN_00401290
00416841  83c428                    ADD ESP,0x28
LAB_00416844:
00416844  6814a50000                PUSH 0xa514
00416849  6a01                      PUSH 0x1
0041684b  6a0d                      PUSH 0xd
0041684d  68c8000000                PUSH 0xc8
00416852  68c2000000                PUSH 0xc2
00416857  e804e9ffff                CALL FUN_00415160  ; FUN_00415160
0041685c  6814a50000                PUSH 0xa514
00416861  6a0d                      PUSH 0xd
00416863  6a01                      PUSH 0x1
00416865  68c2000000                PUSH 0xc2
0041686a  68c8000000                PUSH 0xc8
0041686f  e8ece8ffff                CALL FUN_00415160  ; FUN_00415160
00416874  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416879  69c078010000              IMUL EAX,EAX,0x178
0041687f  03c6                      ADD EAX,ESI
00416881  83c428                    ADD ESP,0x28
00416884  83b8fc07000000            CMP dword ptr [EAX + 0x7fc],0x0
0041688b  0f847c000000              JZ LAB_0041690d
00416891  8b8804080000              MOV ECX,dword ptr [EAX + 0x804]
00416897  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
0041689d  8b9000080000              MOV EDX,dword ptr [EAX + 0x800]
004168a3  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
004168a9  6800f80000                PUSH 0xf800
004168ae  6a01                      PUSH 0x1
004168b0  6a0d                      PUSH 0xd
004168b2  81c1c8000000              ADD ECX,0xc8
004168b8  51                        PUSH ECX
004168b9  81c2c2000000              ADD EDX,0xc2
004168bf  52                        PUSH EDX
004168c0  e89be8ffff                CALL FUN_00415160  ; FUN_00415160
004168c5  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
004168ca  69c078010000              IMUL EAX,EAX,0x178
004168d0  8b8c3004080000            MOV ECX,dword ptr [EAX + ESI*0x1 + 0x804]
004168d7  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
004168de  8b943000080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x800]
004168e5  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
004168ec  03c6                      ADD EAX,ESI
004168ee  6800f80000                PUSH 0xf800
004168f3  6a0d                      PUSH 0xd
004168f5  6a01                      PUSH 0x1
004168f7  81c1c2000000              ADD ECX,0xc2
004168fd  51                        PUSH ECX
004168fe  81c2c8000000              ADD EDX,0xc8
00416904  52                        PUSH EDX
00416905  e856e8ffff                CALL FUN_00415160  ; FUN_00415160
0041690a  83c428                    ADD ESP,0x28
LAB_0041690d:
0041690d  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416912  69c078010000              IMUL EAX,EAX,0x178
00416918  03c6                      ADD EAX,ESI
0041691a  83b82c08000000            CMP dword ptr [EAX + 0x82c],0x0
00416921  8d982c080000              LEA EBX,[EAX + 0x82c]
00416927  0f8492010000              JZ LAB_00416abf
0041692d  8b8834080000              MOV ECX,dword ptr [EAX + 0x834]
00416933  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
00416939  8b9030080000              MOV EDX,dword ptr [EAX + 0x830]
0041693f  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
00416945  68e0070000                PUSH 0x7e0
0041694a  6a01                      PUSH 0x1
0041694c  6a0d                      PUSH 0xd
0041694e  81c1c8000000              ADD ECX,0xc8
00416954  51                        PUSH ECX
00416955  81c2c2000000              ADD EDX,0xc2
0041695b  52                        PUSH EDX
0041695c  e8ffe7ffff                CALL FUN_00415160  ; FUN_00415160
00416961  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416966  69c078010000              IMUL EAX,EAX,0x178
0041696c  8b8c3034080000            MOV ECX,dword ptr [EAX + ESI*0x1 + 0x834]
00416973  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
0041697a  8b943030080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x830]
00416981  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
00416988  03c6                      ADD EAX,ESI
0041698a  68e0070000                PUSH 0x7e0
0041698f  6a0d                      PUSH 0xd
00416991  6a01                      PUSH 0x1
00416993  81c1c2000000              ADD ECX,0xc2
00416999  51                        PUSH ECX
0041699a  81c2c8000000              ADD EDX,0xc8
004169a0  52                        PUSH EDX
004169a1  e8bae7ffff                CALL FUN_00415160  ; FUN_00415160
004169a6  8b4314                    MOV EAX,dword ptr [EBX + 0x14]
004169a9  69c078010000              IMUL EAX,EAX,0x178
004169af  83c428                    ADD ESP,0x28
004169b2  39ac302c080000            CMP dword ptr [EAX + ESI*0x1 + 0x82c],EBP
004169b9  0f8500010000              JNZ LAB_00416abf
004169bf  8b4b10                    MOV ECX,dword ptr [EBX + 0x10]
004169c2  b867666666                MOV EAX,0x66666667
004169c7  f7e9                      IMUL ECX
004169c9  c1fa02                    SAR EDX,0x2
004169cc  8bca                      MOV ECX,EDX
004169ce  c1e91f                    SHR ECX,0x1f
004169d1  03ca                      ADD ECX,EDX
004169d3  8b156cf84400              MOV EDX,dword ptr [DAT_0044f86c]  ; DAT_0044f86c
004169d9  69d278010000              IMUL EDX,EDX,0x178
004169df  83f901                    CMP ECX,0x1
004169e2  8d0432                    LEA EAX,[EDX + ESI*0x1]
004169e5  8bce                      MOV ECX,ESI
004169e7  756e                      JNZ LAB_00416a57
004169e9  8bb830080000              MOV EDI,dword ptr [EAX + 0x830]
004169ef  8ba834080000              MOV EBP,dword ptr [EAX + 0x834]
004169f5  2bb8f4070000              SUB EDI,dword ptr [EAX + 0x7f4]
004169fb  2ba8f8070000              SUB EBP,dword ptr [EAX + 0x7f8]
00416a01  8b4314                    MOV EAX,dword ptr [EBX + 0x14]
00416a04  50                        PUSH EAX
00416a05  81c7c8000000              ADD EDI,0xc8
00416a0b  81c5c8000000              ADD EBP,0xc8
00416a11  e81a55ffff                CALL FUN_0040bf30  ; FUN_0040bf30
00416a16  8b4b14                    MOV ECX,dword ptr [EBX + 0x14]
00416a19  8b5314                    MOV EDX,dword ptr [EBX + 0x14]
00416a1c  69c978010000              IMUL ECX,ECX,0x178
00416a22  2bbc3130080000            SUB EDI,dword ptr [ECX + ESI*0x1 + 0x830]
00416a29  52                        PUSH EDX
00416a2a  8bce                      MOV ECX,ESI
00416a2c  2bf8                      SUB EDI,EAX
00416a2e  e8fd54ffff                CALL FUN_0040bf30  ; FUN_0040bf30
00416a33  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
00416a39  8b5b14                    MOV EBX,dword ptr [EBX + 0x14]
00416a3c  51                        PUSH ECX
00416a3d  6a00                      PUSH 0x0
00416a3f  6a00                      PUSH 0x0
00416a41  6a01                      PUSH 0x1
00416a43  53                        PUSH EBX
00416a44  69db78010000              IMUL EBX,EBX,0x178
00416a4a  03c7                      ADD EAX,EDI
00416a4c  2bac3334080000            SUB EBP,dword ptr [EBX + ESI*0x1 + 0x834]
00416a53  55                        PUSH EBP
00416a54  50                        PUSH EAX
00416a55  eb61                      JMP LAB_00416ab8
LAB_00416a57:
00416a57  8ba830080000              MOV EBP,dword ptr [EAX + 0x830]
00416a5d  8bb834080000              MOV EDI,dword ptr [EAX + 0x834]
00416a63  2ba8f4070000              SUB EBP,dword ptr [EAX + 0x7f4]
00416a69  2bb8f8070000              SUB EDI,dword ptr [EAX + 0x7f8]
00416a6f  8b4314                    MOV EAX,dword ptr [EBX + 0x14]
00416a72  50                        PUSH EAX
00416a73  81c5c8000000              ADD EBP,0xc8
00416a79  81c7c8000000              ADD EDI,0xc8
00416a7f  e8ac54ffff                CALL FUN_0040bf30  ; FUN_0040bf30
00416a84  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
00416a8a  8b4b14                    MOV ECX,dword ptr [EBX + 0x14]
00416a8d  8b5b14                    MOV EBX,dword ptr [EBX + 0x14]
00416a90  69c978010000              IMUL ECX,ECX,0x178
00416a96  8b8c3130080000            MOV ECX,dword ptr [ECX + ESI*0x1 + 0x830]
00416a9d  52                        PUSH EDX
00416a9e  6a00                      PUSH 0x0
00416aa0  6a01                      PUSH 0x1
00416aa2  6a01                      PUSH 0x1
00416aa4  53                        PUSH EBX
00416aa5  69db78010000              IMUL EBX,EBX,0x178
00416aab  03cd                      ADD ECX,EBP
00416aad  2bc8                      SUB ECX,EAX
00416aaf  2bbc3334080000            SUB EDI,dword ptr [EBX + ESI*0x1 + 0x834]
00416ab6  57                        PUSH EDI
00416ab7  51                        PUSH ECX
LAB_00416ab8:
00416ab8  8bce                      MOV ECX,ESI
00416aba  e8b153ffff                CALL FUN_0040be70  ; FUN_0040be70
LAB_00416abf:
00416abf  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416ac4  69c078010000              IMUL EAX,EAX,0x178
00416aca  03c6                      ADD EAX,ESI
00416acc  8b887c080000              MOV ECX,dword ptr [EAX + 0x87c]
00416ad2  85c9                      TEST ECX,ECX
00416ad4  8db87c080000              LEA EDI,[EAX + 0x87c]
00416ada  0f8403010000              JZ LAB_00416be3
00416ae0  83f902                    CMP ECX,0x2
00416ae3  7576                      JNZ LAB_00416b5b
00416ae5  8b8884080000              MOV ECX,dword ptr [EAX + 0x884]
00416aeb  2b88f8070000              SUB ECX,dword ptr [EAX + 0x7f8]
00416af1  8b9080080000              MOV EDX,dword ptr [EAX + 0x880]
00416af7  2b90f4070000              SUB EDX,dword ptr [EAX + 0x7f4]
00416afd  6a1f                      PUSH 0x1f
00416aff  6a01                      PUSH 0x1
00416b01  6a0d                      PUSH 0xd
00416b03  81c1c8000000              ADD ECX,0xc8
00416b09  51                        PUSH ECX
00416b0a  81c2c2000000              ADD EDX,0xc2
00416b10  52                        PUSH EDX
00416b11  e84ae6ffff                CALL FUN_00415160  ; FUN_00415160
00416b16  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416b1b  69c078010000              IMUL EAX,EAX,0x178
00416b21  8b8c3084080000            MOV ECX,dword ptr [EAX + ESI*0x1 + 0x884]
00416b28  2b8c30f8070000            SUB ECX,dword ptr [EAX + ESI*0x1 + 0x7f8]
00416b2f  8b943080080000            MOV EDX,dword ptr [EAX + ESI*0x1 + 0x880]
00416b36  2b9430f4070000            SUB EDX,dword ptr [EAX + ESI*0x1 + 0x7f4]
00416b3d  03c6                      ADD EAX,ESI
00416b3f  6a1f                      PUSH 0x1f
00416b41  6a0d                      PUSH 0xd
00416b43  6a01                      PUSH 0x1
00416b45  81c1c2000000              ADD ECX,0xc2
00416b4b  51                        PUSH ECX
00416b4c  81c2c8000000              ADD EDX,0xc8
00416b52  52                        PUSH EDX
00416b53  e808e6ffff                CALL FUN_00415160  ; FUN_00415160
00416b58  83c428                    ADD ESP,0x28
LAB_00416b5b:
00416b5b  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416b60  69c078010000              IMUL EAX,EAX,0x178
00416b66  03c6                      ADD EAX,ESI
00416b68  83b87c08000001            CMP dword ptr [EAX + 0x87c],0x1
00416b6f  7572                      JNZ LAB_00416be3
00416b71  8b0d68f84400              MOV ECX,dword ptr [DAT_0044f868]  ; DAT_0044f868
00416b77  85c9                      TEST ECX,ECX
00416b79  7506                      JNZ LAB_00416b81
00416b7b  8b54241c                  MOV EDX,dword ptr [ESP + local_148]
00416b7f  eb0d                      JMP LAB_00416b8e
LAB_00416b81:
00416b81  83f901                    CMP ECX,0x1
00416b84  8b542424                  MOV EDX,dword ptr [ESP + local_140]
00416b88  7404                      JZ LAB_00416b8e
00416b8a  8b542420                  MOV EDX,dword ptr [ESP + local_144]
LAB_00416b8e:
00416b8e  8b7f0c                    MOV EDI,dword ptr [EDI + 0xc]
00416b91  8b1d08564500              MOV EBX,dword ptr [DAT_00455608]  ; DAT_00455608
00416b97  8bcf                      MOV ECX,EDI
00416b99  53                        PUSH EBX
00416b9a  69c978010000              IMUL ECX,ECX,0x178
00416ba0  6a00                      PUSH 0x0
00416ba2  6a00                      PUSH 0x0
00416ba4  6a01                      PUSH 0x1
00416ba6  57                        PUSH EDI
00416ba7  8bb884080000              MOV EDI,dword ptr [EAX + 0x884]
00416bad  2bbc1184080000            SUB EDI,dword ptr [ECX + EDX*0x1 + 0x884]
00416bb4  03ca                      ADD ECX,EDX
00416bb6  2bb8f8070000              SUB EDI,dword ptr [EAX + 0x7f8]
00416bbc  81c7c8000000              ADD EDI,0xc8
00416bc2  57                        PUSH EDI
00416bc3  8bb880080000              MOV EDI,dword ptr [EAX + 0x880]
00416bc9  2bb980080000              SUB EDI,dword ptr [ECX + 0x880]
00416bcf  8bca                      MOV ECX,EDX
00416bd1  2bb8f4070000              SUB EDI,dword ptr [EAX + 0x7f4]
00416bd7  81c7c8000000              ADD EDI,0xc8
00416bdd  57                        PUSH EDI
00416bde  e88d52ffff                CALL FUN_0040be70  ; FUN_0040be70
LAB_00416be3:
00416be3  a16cf84400                MOV EAX,[DAT_0044f86c]  ; DAT_0044f86c
00416be8  69c078010000              IMUL EAX,EAX,0x178
00416bee  03f0                      ADD ESI,EAX
00416bf0  8b8624080000              MOV EAX,dword ptr [ESI + 0x824]
00416bf6  85c0                      TEST EAX,EAX
00416bf8  7430                      JZ LAB_00416c2a
00416bfa  8b9628080000              MOV EDX,dword ptr [ESI + 0x828]
00416c00  2b96f8070000              SUB EDX,dword ptr [ESI + 0x7f8]
00416c06  2b86f4070000              SUB EAX,dword ptr [ESI + 0x7f4]
00416c0c  6800f80000                PUSH 0xf800
00416c11  6a03                      PUSH 0x3
00416c13  6a01                      PUSH 0x1
00416c15  81c2c8000000              ADD EDX,0xc8
00416c1b  52                        PUSH EDX
00416c1c  05c8000000                ADD EAX,0xc8
00416c21  50                        PUSH EAX
00416c22  e839e5ffff                CALL FUN_00415160  ; FUN_00415160
00416c27  83c414                    ADD ESP,0x14
LAB_00416c2a:
00416c2a  a148834500                MOV EAX,[DAT_00458348]  ; DAT_00458348
00416c2f  50                        PUSH EAX
00416c30  e80b7d0200                CALL FUN_0043e940  ; FUN_0043e940
00416c35  83c404                    ADD ESP,0x4
00416c38  8b8c2458010000            MOV ECX,dword ptr [ESP + local_c]
00416c3f  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
00416c46  59                        POP ECX
00416c47  5f                        POP EDI
00416c48  5e                        POP ESI
00416c49  5d                        POP EBP
00416c4a  5b                        POP EBX
00416c4b  8b8c2440010000            MOV ECX,dword ptr [ESP + local_10]
00416c52  33cc                      XOR ECX,ESP
00416c54  e859e40200                CALL __security_check_cookie  ; __security_check_cookie
00416c59  81c450010000              ADD ESP,0x150
00416c5f  c21800                    RET 0x18
