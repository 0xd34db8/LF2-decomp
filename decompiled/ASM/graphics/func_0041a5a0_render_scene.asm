; Function: render_scene (FUN_0041a5a0)
; Entry: 0x0041a5a0
; Size: 2173 bytes

FUN_0041a5a0:
0041a5a0  81ec74060000              SUB ESP,0x674
0041a5a6  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0041a5ab  33c4                      XOR EAX,ESP
0041a5ad  89842470060000            MOV dword ptr [ESP + local_4],EAX
0041a5b4  53                        PUSH EBX
0041a5b5  55                        PUSH EBP
0041a5b6  56                        PUSH ESI
0041a5b7  57                        PUSH EDI
0041a5b8  8bbc2488060000            MOV EDI,dword ptr [ESP + Stack[0x4]]
0041a5bf  33d2                      XOR EDX,EDX
0041a5c1  8bd9                      MOV EBX,ECX
0041a5c3  897c2420                  MOV dword ptr [ESP + local_664],EDI
0041a5c7  33c0                      XOR EAX,EAX
0041a5c9  8da42400000000            LEA ESP,[ESP]
LAB_0041a5d0:
0041a5d0  807c030400                CMP byte ptr [EBX + EAX*0x1 + 0x4],0x0
0041a5d5  7407                      JZ LAB_0041a5de
0041a5d7  8944942c                  MOV dword ptr [ESP + EDX*0x4 + local_654],EAX
0041a5db  83c201                    ADD EDX,0x1
LAB_0041a5de:
0041a5de  83c001                    ADD EAX,0x1
0041a5e1  3d90010000                CMP EAX,0x190
0041a5e6  7ce8                      JL LAB_0041a5d0
0041a5e8  85d2                      TEST EDX,EDX
0041a5ea  8954241c                  MOV dword ptr [ESP + local_668],EDX
0041a5ee  7e5e                      JLE LAB_0041a64e
0041a5f0  8d4aff                    LEA ECX,[EDX + -0x1]
0041a5f3  85c9                      TEST ECX,ECX
0041a5f5  894c2418                  MOV dword ptr [ESP + local_66c],ECX
0041a5f9  7c53                      JL LAB_0041a64e
0041a5fb  eb03                      JMP LAB_0041a600
LAB_0041a600:
0041a600  33c0                      XOR EAX,EAX
0041a602  85c9                      TEST ECX,ECX
0041a604  7e3f                      JLE LAB_0041a645
0041a606  eb08                      JMP LAB_0041a610
LAB_0041a610:
0041a610  8b54842c                  MOV EDX,dword ptr [ESP + EAX*0x4 + local_654]
0041a614  8b4c8430                  MOV ECX,dword ptr [ESP + EAX*0x4 + local_650]
0041a618  8bac9394010000            MOV EBP,dword ptr [EBX + EDX*0x4 + 0x194]
0041a61f  8bb48b94010000            MOV ESI,dword ptr [EBX + ECX*0x4 + 0x194]
0041a626  8b6d18                    MOV EBP,dword ptr [EBP + 0x18]
0041a629  3b6e18                    CMP EBP,dword ptr [ESI + 0x18]
0041a62c  7e08                      JLE LAB_0041a636
0041a62e  894c842c                  MOV dword ptr [ESP + EAX*0x4 + local_654],ECX
0041a632  89548430                  MOV dword ptr [ESP + EAX*0x4 + local_650],EDX
LAB_0041a636:
0041a636  8b4c2418                  MOV ECX,dword ptr [ESP + local_66c]
0041a63a  83c001                    ADD EAX,0x1
0041a63d  3bc1                      CMP EAX,ECX
0041a63f  7ccf                      JL LAB_0041a610
0041a641  8b54241c                  MOV EDX,dword ptr [ESP + local_668]
LAB_0041a645:
0041a645  83e901                    SUB ECX,0x1
0041a648  894c2418                  MOV dword ptr [ESP + local_66c],ECX
0041a64c  79b2                      JNS LAB_0041a600
LAB_0041a64e:
0041a64e  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
0041a653  89442428                  MOV dword ptr [ESP + local_65c],EAX
0041a657  33c0                      XOR EAX,EAX
0041a659  85d2                      TEST EDX,EDX
0041a65b  89442418                  MOV dword ptr [ESP + local_66c],EAX
0041a65f  0f8ed3070000              JLE LAB_0041ae38
0041a665  eb09                      JMP LAB_0041a670
LAB_0041a670:
0041a670  8b6c842c                  MOV EBP,dword ptr [ESP + EAX*0x4 + 0x2c]
0041a674  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a67b  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0041a67e  85c9                      TEST ECX,ECX
0041a680  894c2410                  MOV dword ptr [ESP + local_674],ECX
0041a684  894c2414                  MOV dword ptr [ESP + local_670],ECX
0041a688  7d06                      JGE LAB_0041a690
0041a68a  f7d9                      NEG ECX
0041a68c  894c2414                  MOV dword ptr [ESP + local_670],ECX
LAB_0041a690:
0041a690  83b89800000000            CMP dword ptr [EAX + 0x98],0x0
0041a697  0f8cd3000000              JL LAB_0041a770
0041a69d  8bd0                      MOV EDX,EAX
0041a69f  8b7270                    MOV ESI,dword ptr [EDX + 0x70]
0041a6a2  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041a6a8  69f678010000              IMUL ESI,ESI,0x178
0041a6ae  81bc16ac070000bd0b0000    CMP dword ptr [ESI + EDX*0x1 + 0x7ac],0xbbd
0041a6b9  0f84b1000000              JZ LAB_0041a770
0041a6bf  8bd0                      MOV EDX,EAX
0041a6c1  8b7270                    MOV ESI,dword ptr [EDX + 0x70]
0041a6c4  8b9268030000              MOV EDX,dword ptr [EDX + 0x368]
0041a6ca  69f678010000              IMUL ESI,ESI,0x178
0041a6d0  81bc16ac0700000d270000    CMP dword ptr [ESI + EDX*0x1 + 0x7ac],0x270d
0041a6db  0f848f000000              JZ LAB_0041a770
0041a6e1  8b8068030000              MOV EAX,dword ptr [EAX + 0x368]
0041a6e7  8b80f4060000              MOV EAX,dword ptr [EAX + 0x6f4]
0041a6ed  3ddf000000                CMP EAX,0xdf
0041a6f2  747c                      JZ LAB_0041a770
0041a6f4  3de0000000                CMP EAX,0xe0
0041a6f9  7475                      JZ LAB_0041a770
0041a6fb  837c2410ba                CMP dword ptr [ESP + local_674],-0x46
0041a700  7e6e                      JLE LAB_0041a770
0041a702  8bd1                      MOV EDX,ECX
0041a704  81e203000080              AND EDX,0x80000003
0041a70a  7905                      JNS LAB_0041a711
0041a70c  4a                        DEC EDX
0041a70d  83cafc                    OR EDX,0xfffffffc
0041a710  42                        INC EDX
LAB_0041a711:
0041a711  83fa02                    CMP EDX,0x2
0041a714  7d5a                      JGE LAB_0041a770
0041a716  8b442428                  MOV EAX,dword ptr [ESP + local_65c]
0041a71a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0041a720  69c090090000              IMUL EAX,EAX,0x990
0041a726  8bb4ab94010000            MOV ESI,dword ptr [EBX + EBP*0x4 + 0x194]
0041a72d  03c8                      ADD ECX,EAX
0041a72f  8b81c85dd404              MOV EAX,dword ptr [ECX + 0x4d45dc8]
0041a735  99                        CDQ
0041a736  2bc2                      SUB EAX,EDX
0041a738  8b5618                    MOV EDX,dword ptr [ESI + 0x18]
0041a73b  57                        PUSH EDI
0041a73c  6a00                      PUSH 0x0
0041a73e  d1f8                      SAR EAX,0x1
0041a740  2bd0                      SUB EDX,EAX
0041a742  8b81c45dd404              MOV EAX,dword ptr [ECX + 0x4d45dc4]
0041a748  8b893c67d404              MOV ECX,dword ptr [ECX + 0x4d4673c]
0041a74e  6a01                      PUSH 0x1
0041a750  6aff                      PUSH -0x1
0041a752  52                        PUSH EDX
0041a753  99                        CDQ
0041a754  2bc2                      SUB EAX,EDX
0041a756  8b561c                    MOV EDX,dword ptr [ESI + 0x1c]
0041a759  d1f8                      SAR EAX,0x1
0041a75b  2bd0                      SUB EDX,EAX
0041a75d  035610                    ADD EDX,dword ptr [ESI + 0x10]
0041a760  2b15c40b4500              SUB EDX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a766  52                        PUSH EDX
0041a767  e8a4480200                CALL FUN_0043f010  ; FUN_0043f010
0041a76c  8b4c2414                  MOV ECX,dword ptr [ESP + local_670]
LAB_0041a770:
0041a770  81e103000080              AND ECX,0x80000003
0041a776  7905                      JNS LAB_0041a77d
0041a778  49                        DEC ECX
0041a779  83c9fc                    OR ECX,0xfffffffc
0041a77c  41                        INC ECX
LAB_0041a77d:
0041a77d  83f902                    CMP ECX,0x2
0041a780  7d22                      JGE LAB_0041a7a4
0041a782  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a789  837908e7                  CMP dword ptr [ECX + 0x8],-0x19
0041a78d  7e15                      JLE LAB_0041a7a4
0041a78f  8b84248c060000            MOV EAX,dword ptr [ESP + Stack[0x8]]
0041a796  8b15c40b4500              MOV EDX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a79c  50                        PUSH EAX
0041a79d  57                        PUSH EDI
0041a79e  52                        PUSH EDX
0041a79f  e88c36ffff                CALL FUN_0040de30  ; FUN_0040de30
LAB_0041a7a4:
0041a7a4  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a7ab  8b800c030000              MOV EAX,dword ptr [EAX + 0x30c]
0041a7b1  83f801                    CMP EAX,0x1
0041a7b4  0f8e05010000              JLE LAB_0041a8bf
0041a7ba  83f809                    CMP EAX,0x9
0041a7bd  c744241078202000          MOV dword ptr [ESP + local_674],0x202078
0041a7c5  7e2b                      JLE LAB_0041a7f2
0041a7c7  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a7ce  8b810c030000              MOV EAX,dword ptr [ECX + 0x30c]
0041a7d4  99                        CDQ
0041a7d5  b90a000000                MOV ECX,0xa
0041a7da  f7f9                      IDIV ECX
0041a7dc  be0a000000                MOV ESI,0xa
0041a7e1  8bca                      MOV ECX,EDX
0041a7e3  99                        CDQ
0041a7e4  f7fe                      IDIV ESI
0041a7e6  80c230                    ADD DL,0x30
0041a7e9  80c130                    ADD CL,0x30
0041a7ec  884c2412                  MOV byte ptr [ESP + local_674+0x2],CL
0041a7f0  eb10                      JMP LAB_0041a802
LAB_0041a7f2:
0041a7f2  99                        CDQ
0041a7f3  b90a000000                MOV ECX,0xa
0041a7f8  f7f9                      IDIV ECX
0041a7fa  c644241200                MOV byte ptr [ESP + local_674+0x2],0x0
0041a7ff  80c230                    ADD DL,0x30
LAB_0041a802:
0041a802  8d442410                  LEA EAX,[ESP + 0x10]
0041a806  88542411                  MOV byte ptr [ESP + local_674+0x1],DL
0041a80a  8d5001                    LEA EDX,[EAX + 0x1]
0041a80d  8d4900                    LEA ECX,[ECX]
LAB_0041a810:
0041a810  8a08                      MOV CL,byte ptr [EAX]
0041a812  83c001                    ADD EAX,0x1
0041a815  84c9                      TEST CL,CL
0041a817  75f7                      JNZ LAB_0041a810
0041a819  2bc2                      SUB EAX,EDX
0041a81b  8bc8                      MOV ECX,EAX
0041a81d  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a824  8b701c                    MOV ESI,dword ptr [EAX + 0x1c]
0041a827  8b7818                    MOV EDI,dword ptr [EAX + 0x18]
0041a82a  8d14c9                    LEA EDX,[ECX + ECX*0x8]
0041a82d  8b4870                    MOV ECX,dword ptr [EAX + 0x70]
0041a830  69c978010000              IMUL ECX,ECX,0x178
0041a836  d1ea                      SHR EDX,0x1
0041a838  2bf2                      SUB ESI,EDX
0041a83a  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041a840  037010                    ADD ESI,dword ptr [EAX + 0x10]
0041a843  2bbc11f8070000            SUB EDI,dword ptr [ECX + EDX*0x1 + 0x7f8]
0041a84a  8b4014                    MOV EAX,dword ptr [EAX + 0x14]
0041a84d  2b35c40b4500              SUB ESI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a853  8d4c07f9                  LEA ECX,[EDI + EAX*0x1 + -0x7]
0041a857  8d442410                  LEA EAX,[ESP + 0x10]
0041a85b  894c2414                  MOV dword ptr [ESP + local_670],ECX
0041a85f  33ff                      XOR EDI,EDI
0041a861  8d4801                    LEA ECX,[EAX + 0x1]
LAB_0041a864:
0041a864  8a10                      MOV DL,byte ptr [EAX]
0041a866  83c001                    ADD EAX,0x1
0041a869  84d2                      TEST DL,DL
0041a86b  75f7                      JNZ LAB_0041a864
0041a86d  2bc1                      SUB EAX,ECX
0041a86f  85c0                      TEST EAX,EAX
0041a871  7e4c                      JLE LAB_0041a8bf
0041a873  eb0b                      JMP LAB_0041a880
LAB_0041a880:
0041a880  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041a886  0fbe443c10                MOVSX EAX,byte ptr [ESP + EDI*0x1 + local_674+0x1]
0041a88b  8b4c2414                  MOV ECX,dword ptr [ESP + local_670]
0041a88f  52                        PUSH EDX
0041a890  6a00                      PUSH 0x0
0041a892  6a01                      PUSH 0x1
0041a894  50                        PUSH EAX
0041a895  51                        PUSH ECX
0041a896  8b0df4fa4400              MOV ECX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
0041a89c  56                        PUSH ESI
0041a89d  e86e470200                CALL FUN_0043f010  ; FUN_0043f010
0041a8a2  8d442410                  LEA EAX,[ESP + 0x10]
0041a8a6  83c609                    ADD ESI,0x9
0041a8a9  83c701                    ADD EDI,0x1
0041a8ac  8d5001                    LEA EDX,[EAX + 0x1]
0041a8af  90                        NOP
LAB_0041a8b0:
0041a8b0  8a08                      MOV CL,byte ptr [EAX]
0041a8b2  83c001                    ADD EAX,0x1
0041a8b5  84c9                      TEST CL,CL
0041a8b7  75f7                      JNZ LAB_0041a8b0
0041a8b9  2bc2                      SUB EAX,EDX
0041a8bb  3bf8                      CMP EDI,EAX
0041a8bd  7cc1                      JL LAB_0041a880
LAB_0041a8bf:
0041a8bf  83fd14                    CMP EBP,0x14
0041a8c2  7c27                      JL LAB_0041a8eb
0041a8c4  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a8cb  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
0041a8d2  0f8473020000              JZ LAB_0041ab4b
0041a8d8  8b9068030000              MOV EDX,dword ptr [EAX + 0x368]
0041a8de  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0041a8e5  0f8560020000              JNZ LAB_0041ab4b
LAB_0041a8eb:
0041a8eb  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a8f2  837808e7                  CMP dword ptr [EAX + 0x8],-0x19
0041a8f6  0f8e4f020000              JLE LAB_0041ab4b
0041a8fc  33c0                      XOR EAX,EAX
0041a8fe  83fd0a                    CMP EBP,0xa
0041a901  c784246c060000436f6d00    MOV dword ptr [ESP + local_18],Rsrc_Bitmap_MENU_CLIP7_404.ImageData[165123]  ; Rsrc_Bitmap_MENU_CLIP7_404.ImageData[165123]
0041a90c  89842470060000            MOV dword ptr [ESP + local_14],EAX
0041a913  89842474060000            MOV dword ptr [ESP + local_10],EAX
0041a91a  89842478060000            MOV dword ptr [ESP + local_c],EAX
0041a921  8984247c060000            MOV dword ptr [ESP + local_8],EAX
0041a928  7d0d                      JGE LAB_0041a937
0041a92a  8bfd                      MOV EDI,EBP
0041a92c  6bff0b                    IMUL EDI,EDI,0xb
0041a92f  81c7c0fc4400              ADD EDI,DAT_0044fcc0  ; DAT_0044fcc0
0041a935  eb07                      JMP LAB_0041a93e
LAB_0041a937:
0041a937  8dbc246c060000            LEA EDI,[ESP + 0x66c]
LAB_0041a93e:
0041a93e  83fd0a                    CMP EBP,0xa
0041a941  897c2410                  MOV dword ptr [ESP + local_674],EDI  ; DAT_0044fccb
0041a945  7d70                      JGE LAB_0041a9b7
0041a947  833cad4c0b4500ff          CMP dword ptr [EBP*0x4 + 0x450b4c],-0x1  ; DAT_00450b50
0041a94f  7566                      JNZ LAB_0041a9b7
0041a951  8bc7                      MOV EAX,EDI
0041a953  66c784246c0600005b00      MOV word ptr [ESP + local_18],0x5b
0041a95d  8bf0                      MOV ESI,EAX
0041a95f  90                        NOP
LAB_0041a960:
0041a960  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fccb, DAT_0044fccc
0041a962  83c001                    ADD EAX,0x1
0041a965  84c9                      TEST CL,CL
0041a967  75f7                      JNZ LAB_0041a960
0041a969  8dbc246c060000            LEA EDI,[ESP + 0x66c]
0041a970  2bc6                      SUB EAX,ESI
0041a972  83c7ff                    ADD EDI,-0x1
LAB_0041a975:
0041a975  8a4f01                    MOV CL,byte ptr [EDI + local_18]
0041a978  83c701                    ADD EDI,0x1
0041a97b  84c9                      TEST CL,CL
0041a97d  75f6                      JNZ LAB_0041a975
0041a97f  8bc8                      MOV ECX,EAX
0041a981  c1e902                    SHR ECX,0x2
0041a984  f3a5                      MOVSD.REP ES:EDI,ESI  ; DAT_0044fccb
0041a986  8bc8                      MOV ECX,EAX
0041a988  83e103                    AND ECX,0x3
0041a98b  f3a4                      MOVSB.REP ES:EDI,ESI  ; DAT_0044fccb
0041a98d  8dbc246c060000            LEA EDI,[ESP + 0x66c]
0041a994  83c7ff                    ADD EDI,-0x1
LAB_0041a997:
0041a997  8a4701                    MOV AL,byte ptr [EDI + local_18]
0041a99a  83c701                    ADD EDI,0x1
0041a99d  84c0                      TEST AL,AL
0041a99f  75f6                      JNZ LAB_0041a997
0041a9a1  66a160904400              MOV AX,[DAT_00449060]  ; DAT_00449060
0041a9a7  8d8c246c060000            LEA ECX,[ESP + 0x66c]
0041a9ae  668907                    MOV word ptr [EDI],AX
0041a9b1  894c2410                  MOV dword ptr [ESP + local_674],ECX
0041a9b5  8bf9                      MOV EDI,ECX
LAB_0041a9b7:
0041a9b7  8bc7                      MOV EAX,EDI
0041a9b9  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_0044fccc
0041a9bc  8d642400                  LEA ESP,[ESP]
LAB_0041a9c0:
0041a9c0  8a08                      MOV CL,byte ptr [EAX]  ; DAT_0044fccb
0041a9c2  83c001                    ADD EAX,0x1
0041a9c5  84c9                      TEST CL,CL
0041a9c7  75f7                      JNZ LAB_0041a9c0
0041a9c9  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041a9d0  8b711c                    MOV ESI,dword ptr [ECX + 0x1c]
0041a9d3  2bc2                      SUB EAX,EDX
0041a9d5  8d14c0                    LEA EDX,[EAX + EAX*0x8]
0041a9d8  d1ea                      SHR EDX,0x1
0041a9da  2bf2                      SUB ESI,EDX
0041a9dc  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041a9df  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0041a9e2  2b35c40b4500              SUB ESI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041a9e8  83c103                    ADD ECX,0x3
0041a9eb  85f6                      TEST ESI,ESI
0041a9ed  894c2414                  MOV dword ptr [ESP + local_670],ECX
0041a9f1  7d02                      JGE LAB_0041a9f5
0041a9f3  33f6                      XOR ESI,ESI
LAB_0041a9f5:
0041a9f5  8bc7                      MOV EAX,EDI
0041a9f7  8d5001                    LEA EDX,[EAX + 0x1]
0041a9fa  8d9b00000000              LEA EBX,[EBX]
LAB_0041aa00:
0041aa00  8a08                      MOV CL,byte ptr [EAX]
0041aa02  83c001                    ADD EAX,0x1
0041aa05  84c9                      TEST CL,CL
0041aa07  75f7                      JNZ LAB_0041aa00
0041aa09  2bc2                      SUB EAX,EDX
0041aa0b  8d04c0                    LEA EAX,[EAX + EAX*0x8]
0041aa0e  b91a030000                MOV ECX,0x31a
0041aa13  2bc8                      SUB ECX,EAX
0041aa15  3bf1                      CMP ESI,ECX
0041aa17  7e1c                      JLE LAB_0041aa35
0041aa19  8bc7                      MOV EAX,EDI
0041aa1b  8d5001                    LEA EDX,[EAX + 0x1]
0041aa1e  8bff                      MOV EDI,EDI
LAB_0041aa20:
0041aa20  8a08                      MOV CL,byte ptr [EAX]
0041aa22  83c001                    ADD EAX,0x1
0041aa25  84c9                      TEST CL,CL
0041aa27  75f7                      JNZ LAB_0041aa20
0041aa29  2bc2                      SUB EAX,EDX
0041aa2b  8d14c0                    LEA EDX,[EAX + EAX*0x8]
0041aa2e  be1a030000                MOV ESI,0x31a
0041aa33  2bf2                      SUB ESI,EDX
LAB_0041aa35:
0041aa35  8b442410                  MOV EAX,dword ptr [ESP + local_674]
0041aa39  33ff                      XOR EDI,EDI
0041aa3b  8d5001                    LEA EDX,[EAX + 0x1]
0041aa3e  8bff                      MOV EDI,EDI
LAB_0041aa40:
0041aa40  8a08                      MOV CL,byte ptr [EAX]
0041aa42  83c001                    ADD EAX,0x1
0041aa45  84c9                      TEST CL,CL
0041aa47  75f7                      JNZ LAB_0041aa40
0041aa49  2bc2                      SUB EAX,EDX
0041aa4b  85c0                      TEST EAX,EAX
0041aa4d  0f8e2c020000              JLE LAB_0041ac7f
0041aa53  eb0b                      JMP LAB_0041aa60
LAB_0041aa60:
0041aa60  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041aa67  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0041aa6d  83f801                    CMP EAX,0x1
0041aa70  7523                      JNZ LAB_0041aa95
0041aa72  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041aa78  8b542410                  MOV EDX,dword ptr [ESP + local_674]
0041aa7c  51                        PUSH ECX
0041aa7d  8b4c2418                  MOV ECX,dword ptr [ESP + local_670]
0041aa81  6a00                      PUSH 0x0
0041aa83  50                        PUSH EAX
0041aa84  0fbe043a                  MOVSX EAX,byte ptr [EDX + EDI*0x1]
0041aa88  50                        PUSH EAX
0041aa89  51                        PUSH ECX
0041aa8a  8b0d88f84400              MOV ECX,dword ptr [DAT_0044f888]  ; DAT_0044f888
0041aa90  e98b000000                JMP LAB_0041ab20
LAB_0041aa95:
0041aa95  83f802                    CMP EAX,0x2
0041aa98  751c                      JNZ LAB_0041aab6
0041aa9a  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041aaa0  8b442410                  MOV EAX,dword ptr [ESP + local_674]
0041aaa4  0fbe0c38                  MOVSX ECX,byte ptr [EAX + EDI*0x1]
0041aaa8  52                        PUSH EDX
0041aaa9  6a00                      PUSH 0x0
0041aaab  6a01                      PUSH 0x1
0041aaad  51                        PUSH ECX
0041aaae  8b0dbcfc4400              MOV ECX,dword ptr [DAT_0044fcbc]  ; DAT_0044fcbc
0041aab4  eb65                      JMP LAB_0041ab1b
LAB_0041aab6:
0041aab6  83f803                    CMP EAX,0x3
0041aab9  7520                      JNZ LAB_0041aadb
0041aabb  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041aac0  8b4c2410                  MOV ECX,dword ptr [ESP + local_674]
0041aac4  0fbe1439                  MOVSX EDX,byte ptr [ECX + EDI*0x1]
0041aac8  8b0d68fb4400              MOV ECX,dword ptr [DAT_0044fb68]  ; DAT_0044fb68
0041aace  50                        PUSH EAX
0041aacf  8b442418                  MOV EAX,dword ptr [ESP + local_670]
0041aad3  6a00                      PUSH 0x0
0041aad5  6a01                      PUSH 0x1
0041aad7  52                        PUSH EDX
0041aad8  50                        PUSH EAX
0041aad9  eb45                      JMP LAB_0041ab20
LAB_0041aadb:
0041aadb  83f804                    CMP EAX,0x4
0041aade  7521                      JNZ LAB_0041ab01
0041aae0  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0041aae6  8b542410                  MOV EDX,dword ptr [ESP + local_674]
0041aaea  0fbe043a                  MOVSX EAX,byte ptr [EDX + EDI*0x1]
0041aaee  51                        PUSH ECX
0041aaef  8b4c2418                  MOV ECX,dword ptr [ESP + local_670]
0041aaf3  6a00                      PUSH 0x0
0041aaf5  6a01                      PUSH 0x1
0041aaf7  50                        PUSH EAX
0041aaf8  51                        PUSH ECX
0041aaf9  8b0df8fa4400              MOV ECX,dword ptr [DAT_0044faf8]  ; DAT_0044faf8
0041aaff  eb1f                      JMP LAB_0041ab20
LAB_0041ab01:
0041ab01  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0041ab07  8b442410                  MOV EAX,dword ptr [ESP + local_674]
0041ab0b  0fbe0c38                  MOVSX ECX,byte ptr [EAX + EDI*0x1]
0041ab0f  52                        PUSH EDX
0041ab10  6a00                      PUSH 0x0
0041ab12  6a01                      PUSH 0x1
0041ab14  51                        PUSH ECX
0041ab15  8b0df4fa4400              MOV ECX,dword ptr [DAT_0044faf4]  ; DAT_0044faf4
LAB_0041ab1b:
0041ab1b  8b542424                  MOV EDX,dword ptr [ESP + local_670]
0041ab1f  52                        PUSH EDX
LAB_0041ab20:
0041ab20  56                        PUSH ESI
0041ab21  e8ea440200                CALL FUN_0043f010  ; FUN_0043f010
0041ab26  8b442410                  MOV EAX,dword ptr [ESP + local_674]
0041ab2a  83c609                    ADD ESI,0x9
0041ab2d  83c701                    ADD EDI,0x1
0041ab30  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0041ab33:
0041ab33  8a08                      MOV CL,byte ptr [EAX]
0041ab35  83c001                    ADD EAX,0x1
0041ab38  84c9                      TEST CL,CL
0041ab3a  75f7                      JNZ LAB_0041ab33
0041ab3c  2bc2                      SUB EAX,EDX
0041ab3e  3bf8                      CMP EDI,EAX
0041ab40  0f8c1affffff              JL LAB_0041aa60
0041ab46  e934010000                JMP LAB_0041ac7f
LAB_0041ab4b:
0041ab4b  83fd14                    CMP EBP,0x14
0041ab4e  0f8c2b010000              JL LAB_0041ac7f
0041ab54  837808e7                  CMP dword ptr [EAX + 0x8],-0x19
0041ab58  0f8e21010000              JLE LAB_0041ac7f
0041ab5e  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0041ab64  83b9f806000000            CMP dword ptr [ECX + 0x6f8],0x0
0041ab6b  0f850e010000              JNZ LAB_0041ac7f
0041ab71  83b86403000005            CMP dword ptr [EAX + 0x364],0x5
0041ab78  0f8501010000              JNZ LAB_0041ac7f
0041ab7e  8b81f4060000              MOV EAX,dword ptr [ECX + 0x6f4]
0041ab84  83f81e                    CMP EAX,0x1e
0041ab87  7c0e                      JL LAB_0041ab97
0041ab89  83f832                    CMP EAX,0x32
0041ab8c  7d09                      JGE LAB_0041ab97
0041ab8e  83f826                    CMP EAX,0x26
0041ab91  0f85e8000000              JNZ LAB_0041ac7f
LAB_0041ab97:
0041ab97  8d442410                  LEA EAX,[ESP + 0x10]
0041ab9b  c7442410436f6d00          MOV dword ptr [ESP + local_674],Rsrc_Bitmap_MENU_CLIP7_404.ImageData[165123]  ; Rsrc_Bitmap_MENU_CLIP7_404.ImageData[165123]
0041aba3  8d5001                    LEA EDX,[EAX + 0x1]
LAB_0041aba6:
0041aba6  8a08                      MOV CL,byte ptr [EAX]
0041aba8  83c001                    ADD EAX,0x1
0041abab  84c9                      TEST CL,CL
0041abad  75f7                      JNZ LAB_0041aba6
0041abaf  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041abb6  8b711c                    MOV ESI,dword ptr [ECX + 0x1c]
0041abb9  2bc2                      SUB EAX,EDX
0041abbb  8d04c0                    LEA EAX,[EAX + EAX*0x8]
0041abbe  d1e8                      SHR EAX,0x1
0041abc0  2bf0                      SUB ESI,EAX
0041abc2  037110                    ADD ESI,dword ptr [ECX + 0x10]
0041abc5  8b4918                    MOV ECX,dword ptr [ECX + 0x18]
0041abc8  2b35c40b4500              SUB ESI,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041abce  83c103                    ADD ECX,0x3
0041abd1  85f6                      TEST ESI,ESI
0041abd3  894c2424                  MOV dword ptr [ESP + local_660],ECX
0041abd7  7d02                      JGE LAB_0041abdb
0041abd9  33f6                      XOR ESI,ESI
LAB_0041abdb:
0041abdb  8d442410                  LEA EAX,[ESP + 0x10]
0041abdf  8d7801                    LEA EDI,[EAX + 0x1]
LAB_0041abe2:
0041abe2  8a10                      MOV DL,byte ptr [EAX]
0041abe4  83c001                    ADD EAX,0x1
0041abe7  84d2                      TEST DL,DL
0041abe9  75f7                      JNZ LAB_0041abe2
0041abeb  2bc7                      SUB EAX,EDI
0041abed  8d14c0                    LEA EDX,[EAX + EAX*0x8]
0041abf0  b81a030000                MOV EAX,0x31a
0041abf5  2bc2                      SUB EAX,EDX
0041abf7  3bf0                      CMP ESI,EAX
0041abf9  7e1c                      JLE LAB_0041ac17
0041abfb  8d442410                  LEA EAX,[ESP + 0x10]
0041abff  8d7001                    LEA ESI,[EAX + 0x1]
LAB_0041ac02:
0041ac02  8a10                      MOV DL,byte ptr [EAX]
0041ac04  83c001                    ADD EAX,0x1
0041ac07  84d2                      TEST DL,DL
0041ac09  75f7                      JNZ LAB_0041ac02
0041ac0b  2bc6                      SUB EAX,ESI
0041ac0d  8d14c0                    LEA EDX,[EAX + EAX*0x8]
0041ac10  be1a030000                MOV ESI,0x31a
0041ac15  2bf2                      SUB ESI,EDX
LAB_0041ac17:
0041ac17  8d442410                  LEA EAX,[ESP + 0x10]
0041ac1b  8d5001                    LEA EDX,[EAX + 0x1]
0041ac1e  33ff                      XOR EDI,EDI
0041ac20  89542414                  MOV dword ptr [ESP + local_670],EDX
LAB_0041ac24:
0041ac24  8a10                      MOV DL,byte ptr [EAX]
0041ac26  83c001                    ADD EAX,0x1
0041ac29  84d2                      TEST DL,DL
0041ac2b  75f7                      JNZ LAB_0041ac24
0041ac2d  2b442414                  SUB EAX,dword ptr [ESP + local_670]
0041ac31  85c0                      TEST EAX,EAX
0041ac33  7e4a                      JLE LAB_0041ac7f
0041ac35  eb0d                      JMP LAB_0041ac44
LAB_0041ac40:
0041ac40  8b4c2424                  MOV ECX,dword ptr [ESP + local_660]
LAB_0041ac44:
0041ac44  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0041ac49  0fbe543c10                MOVSX EDX,byte ptr [ESP + EDI*0x1 + 0x10]
0041ac4e  50                        PUSH EAX
0041ac4f  6a00                      PUSH 0x0
0041ac51  6a01                      PUSH 0x1
0041ac53  52                        PUSH EDX
0041ac54  51                        PUSH ECX
0041ac55  8b0d80fd4400              MOV ECX,dword ptr [DAT_0044fd80]  ; DAT_0044fd80
0041ac5b  56                        PUSH ESI
0041ac5c  e8af430200                CALL FUN_0043f010  ; FUN_0043f010
0041ac61  8d442410                  LEA EAX,[ESP + 0x10]
0041ac65  83c609                    ADD ESI,0x9
0041ac68  83c701                    ADD EDI,0x1
0041ac6b  8d5001                    LEA EDX,[EAX + 0x1]
0041ac6e  8bff                      MOV EDI,EDI
LAB_0041ac70:
0041ac70  8a08                      MOV CL,byte ptr [EAX]
0041ac72  83c001                    ADD EAX,0x1
0041ac75  84c9                      TEST CL,CL
0041ac77  75f7                      JNZ LAB_0041ac70
0041ac79  2bc2                      SUB EAX,EDX
0041ac7b  3bf8                      CMP EDI,EAX
0041ac7d  7cc1                      JL LAB_0041ac40
LAB_0041ac7f:
0041ac7f  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041ac86  8b886c030000              MOV ECX,dword ptr [EAX + 0x36c]
0041ac8c  85c9                      TEST ECX,ECX
0041ac8e  0f8e8b010000              JLE LAB_0041ae1f
0041ac94  33d2                      XOR EDX,EDX
0041ac96  85c9                      TEST ECX,ECX
0041ac98  89542414                  MOV dword ptr [ESP + local_670],EDX
0041ac9c  0f8e7d010000              JLE LAB_0041ae1f
0041aca2  8b7c2420                  MOV EDI,dword ptr [ESP + local_664]
0041aca6  bec0030000                MOV ESI,0x3c0
0041acab  eb03                      JMP LAB_0041acb0
LAB_0041acb0:
0041acb0  8b0430                    MOV EAX,dword ptr [EAX + ESI*0x1]
0041acb3  83f805                    CMP EAX,0x5
0041acb6  7d29                      JGE LAB_0041ace1
0041acb8  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041acbf  8b0c30                    MOV ECX,dword ptr [EAX + ESI*0x1]
0041acc2  8b5430d8                  MOV EDX,dword ptr [EAX + ESI*0x1 + -0x28]
0041acc6  57                        PUSH EDI
0041acc7  6a00                      PUSH 0x0
0041acc9  6a01                      PUSH 0x1
0041accb  51                        PUSH ECX
0041accc  8b4c30b0                  MOV ECX,dword ptr [EAX + ESI*0x1 + -0x50]
0041acd0  03481c                    ADD ECX,dword ptr [EAX + 0x1c]
0041acd3  83ea28                    SUB EDX,0x28
0041acd6  2b0dc40b4500              SUB ECX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041acdc  83e933                    SUB ECX,0x33
0041acdf  eb34                      JMP LAB_0041ad15
LAB_0041ace1:
0041ace1  83f80a                    CMP EAX,0xa
0041ace4  7c4f                      JL LAB_0041ad35
0041ace6  83f80f                    CMP EAX,0xf
0041ace9  7d4a                      JGE LAB_0041ad35
0041aceb  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041acf2  8b0c30                    MOV ECX,dword ptr [EAX + ESI*0x1]
0041acf5  8b5430d8                  MOV EDX,dword ptr [EAX + ESI*0x1 + -0x28]
0041acf9  57                        PUSH EDI
0041acfa  83e905                    SUB ECX,0x5
0041acfd  6a00                      PUSH 0x0
0041acff  6a01                      PUSH 0x1
0041ad01  51                        PUSH ECX
0041ad02  8b4c30b0                  MOV ECX,dword ptr [EAX + ESI*0x1 + -0x50]
0041ad06  03481c                    ADD ECX,dword ptr [EAX + 0x1c]
0041ad09  83ea18                    SUB EDX,0x18
0041ad0c  2b0dc40b4500              SUB ECX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041ad12  83e91e                    SUB ECX,0x1e
LAB_0041ad15:
0041ad15  52                        PUSH EDX
0041ad16  51                        PUSH ECX
0041ad17  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
0041ad1d  e8ee420200                CALL FUN_0043f010  ; FUN_0043f010
0041ad22  8b94ab94010000            MOV EDX,dword ptr [EBX + EBP*0x4 + 0x194]
0041ad29  83043201                  ADD dword ptr [EDX + ESI*0x1],0x1
0041ad2d  8d0432                    LEA EAX,[EDX + ESI*0x1]
0041ad30  e9c5000000                JMP LAB_0041adfa
LAB_0041ad35:
0041ad35  83f814                    CMP EAX,0x14
0041ad38  7c52                      JL LAB_0041ad8c
0041ad3a  83f81d                    CMP EAX,0x1d
0041ad3d  7d4d                      JGE LAB_0041ad8c
0041ad3f  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041ad46  8b0431                    MOV EAX,dword ptr [ECX + ESI*0x1]
0041ad49  83e814                    SUB EAX,0x14
0041ad4c  99                        CDQ
0041ad4d  2bc2                      SUB EAX,EDX
0041ad4f  8b5431b0                  MOV EDX,dword ptr [ECX + ESI*0x1 + -0x50]
0041ad53  03511c                    ADD EDX,dword ptr [ECX + 0x1c]
0041ad56  57                        PUSH EDI
0041ad57  2b15c40b4500              SUB EDX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041ad5d  6a00                      PUSH 0x0
0041ad5f  d1f8                      SAR EAX,0x1
0041ad61  6a01                      PUSH 0x1
0041ad63  83c00a                    ADD EAX,0xa
0041ad66  50                        PUSH EAX
0041ad67  8b4431d8                  MOV EAX,dword ptr [ECX + ESI*0x1 + -0x28]
0041ad6b  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
0041ad71  83e828                    SUB EAX,0x28
0041ad74  50                        PUSH EAX
0041ad75  83ea33                    SUB EDX,0x33
0041ad78  52                        PUSH EDX
0041ad79  e892420200                CALL FUN_0043f010  ; FUN_0043f010
0041ad7e  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041ad85  03c6                      ADD EAX,ESI
0041ad87  830001                    ADD dword ptr [EAX],0x1
0041ad8a  eb6e                      JMP LAB_0041adfa
LAB_0041ad8c:
0041ad8c  83f81e                    CMP EAX,0x1e
0041ad8f  7c54                      JL LAB_0041ade5
0041ad91  83f827                    CMP EAX,0x27
0041ad94  7d4f                      JGE LAB_0041ade5
0041ad96  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041ad9d  8b0431                    MOV EAX,dword ptr [ECX + ESI*0x1]
0041ada0  83e81e                    SUB EAX,0x1e
0041ada3  99                        CDQ
0041ada4  2bc2                      SUB EAX,EDX
0041ada6  8b5431d8                  MOV EDX,dword ptr [ECX + ESI*0x1 + -0x28]
0041adaa  57                        PUSH EDI
0041adab  d1f8                      SAR EAX,0x1
0041adad  6a00                      PUSH 0x0
0041adaf  83c00f                    ADD EAX,0xf
0041adb2  6a01                      PUSH 0x1
0041adb4  50                        PUSH EAX
0041adb5  8b4431b0                  MOV EAX,dword ptr [ECX + ESI*0x1 + -0x50]
0041adb9  03411c                    ADD EAX,dword ptr [ECX + 0x1c]
0041adbc  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
0041adc2  2b05c40b4500              SUB EAX,dword ptr [DAT_00450bc4]  ; DAT_00450bc4
0041adc8  83ea18                    SUB EDX,0x18
0041adcb  52                        PUSH EDX
0041adcc  83e81e                    SUB EAX,0x1e
0041adcf  50                        PUSH EAX
0041add0  e83b420200                CALL FUN_0043f010  ; FUN_0043f010
0041add5  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0041addc  83043101                  ADD dword ptr [ECX + ESI*0x1],0x1
0041ade0  8d0431                    LEA EAX,[ECX + ESI*0x1]
0041ade3  eb15                      JMP LAB_0041adfa
LAB_0041ade5:
0041ade5  83c1ff                    ADD ECX,-0x1
0041ade8  3bd1                      CMP EDX,ECX
0041adea  750e                      JNZ LAB_0041adfa
0041adec  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041adf3  83806c030000ff            ADD dword ptr [EAX + 0x36c],-0x1
LAB_0041adfa:
0041adfa  8b542414                  MOV EDX,dword ptr [ESP + local_670]
0041adfe  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0041ae05  8b886c030000              MOV ECX,dword ptr [EAX + 0x36c]
0041ae0b  83c201                    ADD EDX,0x1
0041ae0e  83c604                    ADD ESI,0x4
0041ae11  3bd1                      CMP EDX,ECX
0041ae13  89542414                  MOV dword ptr [ESP + local_670],EDX
0041ae17  0f8c93feffff              JL LAB_0041acb0
0041ae1d  eb04                      JMP LAB_0041ae23
LAB_0041ae1f:
0041ae1f  8b7c2420                  MOV EDI,dword ptr [ESP + local_664]
LAB_0041ae23:
0041ae23  8b442418                  MOV EAX,dword ptr [ESP + local_66c]
0041ae27  83c001                    ADD EAX,0x1
0041ae2a  3b44241c                  CMP EAX,dword ptr [ESP + local_668]
0041ae2e  89442418                  MOV dword ptr [ESP + local_66c],EAX
0041ae32  0f8c38f8ffff              JL LAB_0041a670
LAB_0041ae38:
0041ae38  8b8c2480060000            MOV ECX,dword ptr [ESP + local_4]
0041ae3f  5f                        POP EDI
0041ae40  5e                        POP ESI
0041ae41  5d                        POP EBP
0041ae42  5b                        POP EBX
0041ae43  33cc                      XOR ECX,ESP
0041ae45  e868a20200                CALL __security_check_cookie  ; __security_check_cookie
0041ae4a  81c474060000              ADD ESP,0x674
0041ae50  c20c00                    RET 0xc
