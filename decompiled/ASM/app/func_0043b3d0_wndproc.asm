; Function: wndproc (FUN_0043b3d0)
; Entry: 0x0043b3d0
; Size: 2161 bytes

FUN_0043b3d0:
0043b3d0  8b442408                  MOV EAX,dword ptr [ESP + 0x8]
0043b3d4  3d00020000                CMP EAX,0x200
0043b3d9  8b4c2410                  MOV ECX,dword ptr [ESP + 0x10]
0043b3dd  53                        PUSH EBX
0043b3de  8b5c2410                  MOV EBX,dword ptr [ESP + 0x10]
0043b3e2  55                        PUSH EBP
0043b3e3  56                        PUSH ESI
0043b3e4  8b742410                  MOV ESI,dword ptr [ESP + 0x10]
0043b3e8  57                        PUSH EDI
0043b3e9  0f87d7040000              JA LAB_0043b8c6
0043b3ef  0f84ba040000              JZ LAB_0043b8af
0043b3f5  83f820                    CMP EAX,0x20
0043b3f8  0f87ff000000              JA LAB_0043b4fd
0043b3fe  0f84df000000              JZ LAB_0043b4e3
0043b404  83c0fe                    ADD EAX,-0x2
0043b407  83f81a                    CMP EAX,0x1a
0043b40a  0f8714080000              JA caseD_4  ; caseD_4
0043b410  0fb68058bc4300            MOVZX EAX,byte ptr [EAX + 0x43bc58]  ; PTR_caseD_4_0043bc54+2
switchD:
0043b417  ff248544bc4300            JMP dword ptr [EAX*0x4 + switchdataD_0043bc44]  ; caseD_2, caseD_3, caseD_4, caseD_5, caseD_1c, switchdataD_0043bc44
caseD_1c:
0043b41e  680c9f4400                PUSH s_Active_App!_00449f0c  ; s_Active_App!_00449f0c, str="Active App!\n "
0043b423  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043b429  e9f6070000                JMP caseD_4  ; caseD_4
caseD_5:
0043b42e  b801000000                MOV EAX,0x1
0043b433  3944241c                  CMP dword ptr [ESP + 0x1c],EAX
0043b437  751f                      JNZ LAB_0043b458
0043b439  50                        PUSH EAX
0043b43a  6a00                      PUSH 0x0
0043b43c  8bce                      MOV ECX,ESI
0043b43e  51                        PUSH ECX
0043b43f  ff1514724400              CALL dword ptr [PTR_InvalidateRect_00447214]  ; PTR_InvalidateRect_00447214
0043b445  5f                        POP EDI
0043b446  5e                        POP ESI
0043b447  5d                        POP EBP
0043b448  c705ac1d450000000000      MOV dword ptr [DAT_00451dac],0x0  ; DAT_00451dac
0043b452  33c0                      XOR EAX,EAX
0043b454  5b                        POP EBX
0043b455  c21000                    RET 0x10
LAB_0043b458:
0043b458  5f                        POP EDI
0043b459  5e                        POP ESI
0043b45a  5d                        POP EBP
0043b45b  a3ac1d4500                MOV [DAT_00451dac],EAX  ; DAT_00451dac
0043b460  33c0                      XOR EAX,EAX
0043b462  5b                        POP EBX
0043b463  c21000                    RET 0x10
caseD_3:
0043b466  833d3084450000            CMP dword ptr [DAT_00458430],0x0  ; DAT_00458430
0043b46d  7424                      JZ LAB_0043b493
0043b46f  8b35e4714400              MOV ESI,dword ptr [PTR_GetSystemMetrics_004471e4]  ; PTR_GetSystemMetrics_004471e4
0043b475  6a01                      PUSH 0x1
0043b477  ffd6                      CALL ESI
0043b479  50                        PUSH EAX
0043b47a  6a00                      PUSH 0x0
0043b47c  ffd6                      CALL ESI
0043b47e  50                        PUSH EAX
0043b47f  6a00                      PUSH 0x0
0043b481  6a00                      PUSH 0x0
0043b483  68cc3c4500                PUSH DAT_00453ccc  ; DAT_00453ccc
0043b488  ff1518724400              CALL dword ptr [PTR_SetRect_00447218]  ; PTR_SetRect_00447218
0043b48e  e991070000                JMP caseD_4  ; caseD_4
LAB_0043b493:
0043b493  68cc3c4500                PUSH DAT_00453ccc  ; DAT_00453ccc
0043b498  56                        PUSH ESI
0043b499  ff1500724400              CALL dword ptr [PTR_GetClientRect_00447200]  ; PTR_GetClientRect_00447200
0043b49f  8b3dfc714400              MOV EDI,dword ptr [PTR_ClientToScreen_004471fc]  ; PTR_ClientToScreen_004471fc
0043b4a5  68cc3c4500                PUSH DAT_00453ccc  ; DAT_00453ccc
0043b4aa  56                        PUSH ESI
0043b4ab  ffd7                      CALL EDI
0043b4ad  68d43c4500                PUSH DAT_00453cd4  ; DAT_00453cd4
0043b4b2  56                        PUSH ESI
0043b4b3  ffd7                      CALL EDI
0043b4b5  e96a070000                JMP caseD_4  ; caseD_4
caseD_2:
0043b4ba  e8f164fcff                CALL FUN_004019b0  ; FUN_004019b0
0043b4bf  e86c68fcff                CALL FUN_00401d30  ; FUN_00401d30
0043b4c4  e8d71d0000                CALL FUN_0043d2a0  ; FUN_0043d2a0
0043b4c9  833d3484450000            CMP dword ptr [DAT_00458434],0x0  ; DAT_00458434
0043b4d0  7508                      JNZ LAB_0043b4da
0043b4d2  6a00                      PUSH 0x0
0043b4d4  ff15f0714400              CALL dword ptr [PTR_PostQuitMessage_004471f0]  ; PTR_PostQuitMessage_004471f0
LAB_0043b4da:
0043b4da  5f                        POP EDI
0043b4db  5e                        POP ESI
0043b4dc  5d                        POP EBP
0043b4dd  33c0                      XOR EAX,EAX
0043b4df  5b                        POP EBX
0043b4e0  c21000                    RET 0x10
LAB_0043b4e3:
0043b4e3  833d3084450000            CMP dword ptr [DAT_00458430],0x0  ; DAT_00458430
0043b4ea  7408                      JZ LAB_0043b4f4
0043b4ec  6a00                      PUSH 0x0
0043b4ee  ff15f8714400              CALL dword ptr [PTR_SetCursor_004471f8]  ; PTR_SetCursor_004471f8
LAB_0043b4f4:
0043b4f4  5f                        POP EDI
0043b4f5  5e                        POP ESI
0043b4f6  5d                        POP EBP
0043b4f7  33c0                      XOR EAX,EAX
0043b4f9  5b                        POP EBX
0043b4fa  c21000                    RET 0x10
LAB_0043b4fd:
0043b4fd  0500ffffff                ADD EAX,0xffffff00
0043b502  83f812                    CMP EAX,0x12
0043b505  0f8719070000              JA caseD_4  ; caseD_4
0043b50b  0fb69088bc4300            MOVZX EDX,byte ptr [EAX + switchdataD_0043bc88]  ; switchdataD_0043bc88
switchD:
0043b512  ff249574bc4300            JMP dword ptr [EDX*0x4 + switchdataD_0043bc74]  ; caseD_100, caseD_101, caseD_4, caseD_105, caseD_112, switchdataD_0043bc74
caseD_112:
0043b519  81fb00f10000              CMP EBX,0xf100
0043b51f  0f85ff060000              JNZ caseD_4  ; caseD_4
0043b525  5f                        POP EDI
0043b526  5e                        POP ESI
0043b527  5d                        POP EBP
0043b528  b801000000                MOV EAX,0x1
0043b52d  5b                        POP EBX
0043b52e  c21000                    RET 0x10
caseD_100:
0043b531  bd01000000                MOV EBP,0x1
0043b536  392d40844500              CMP dword ptr [DAT_00458440],EBP  ; DAT_00458440
0043b53c  750b                      JNZ LAB_0043b549
0043b53e  53                        PUSH EBX
0043b53f  b940844500                MOV ECX,DAT_00458440  ; DAT_00458440
0043b544  e8877cfcff                CALL FUN_004031d0  ; FUN_004031d0
LAB_0043b549:
0043b549  a17c854500                MOV EAX,[DAT_0045857c]  ; DAT_0045857c
0043b54e  85c0                      TEST EAX,EAX
0043b550  b902000000                MOV ECX,0x2
0043b555  b264                      MOV DL,0x64
0043b557  889378534500              MOV byte ptr [EBX + DAT_00455378],DL  ; DAT_00455378
0043b55d  8d7101                    LEA ESI,[ECX + 0x1]
0043b560  8d7903                    LEA EDI,[ECX + 0x3]
0043b563  7514                      JNZ LAB_0043b579
0043b565  83fb4c                    CMP EBX,0x4c
0043b568  0f85a2000000              JNZ LAB_0043b610
0043b56e  892d7c854500              MOV dword ptr [DAT_0045857c],EBP  ; DAT_0045857c
0043b574  e9a1000000                JMP LAB_0043b61a
LAB_0043b579:
0043b579  3bc5                      CMP EAX,EBP
0043b57b  7510                      JNZ LAB_0043b58d
0043b57d  83fb46                    CMP EBX,0x46
0043b580  756d                      JNZ LAB_0043b5ef
0043b582  890d7c854500              MOV dword ptr [DAT_0045857c],ECX  ; DAT_0045857c
0043b588  e98d000000                JMP LAB_0043b61a
LAB_0043b58d:
0043b58d  3bc1                      CMP EAX,ECX
0043b58f  750d                      JNZ LAB_0043b59e
0043b591  83fb32                    CMP EBX,0x32
0043b594  755e                      JNZ LAB_0043b5f4
0043b596  89357c854500              MOV dword ptr [DAT_0045857c],ESI  ; DAT_0045857c
0043b59c  eb7c                      JMP LAB_0043b61a
LAB_0043b59e:
0043b59e  3bc6                      CMP EAX,ESI
0043b5a0  7514                      JNZ LAB_0043b5b6
0043b5a2  81fbbe000000              CMP EBX,0xbe
0043b5a8  754f                      JNZ LAB_0043b5f9
0043b5aa  c7057c85450004000000      MOV dword ptr [DAT_0045857c],0x4  ; DAT_0045857c
0043b5b4  eb64                      JMP LAB_0043b61a
LAB_0043b5b6:
0043b5b6  83f804                    CMP EAX,0x4
0043b5b9  750d                      JNZ LAB_0043b5c8
0043b5bb  83fb4e                    CMP EBX,0x4e
0043b5be  753e                      JNZ LAB_0043b5fe
0043b5c0  893d7c854500              MOV dword ptr [DAT_0045857c],EDI  ; DAT_0045857c
0043b5c6  eb52                      JMP LAB_0043b61a
LAB_0043b5c8:
0043b5c8  3bc7                      CMP EAX,EDI
0043b5ca  7511                      JNZ LAB_0043b5dd
0043b5cc  83fb45                    CMP EBX,0x45
0043b5cf  7535                      JNZ LAB_0043b606
0043b5d1  c7057c85450006000000      MOV dword ptr [DAT_0045857c],0x6  ; DAT_0045857c
0043b5db  eb3d                      JMP LAB_0043b61a
LAB_0043b5dd:
0043b5dd  83f806                    CMP EAX,0x6
0043b5e0  752e                      JNZ LAB_0043b610
0043b5e2  83fb54                    CMP EBX,0x54
0043b5e5  7524                      JNZ LAB_0043b60b
0043b5e7  881571544500              MOV byte ptr [DAT_00455471],DL  ; DAT_00455471
0043b5ed  eb2b                      JMP LAB_0043b61a
LAB_0043b5ef:
0043b5ef  83fb4c                    CMP EBX,0x4c
0043b5f2  eb1a                      JMP LAB_0043b60e
LAB_0043b5f4:
0043b5f4  83fb46                    CMP EBX,0x46
0043b5f7  eb15                      JMP LAB_0043b60e
LAB_0043b5f9:
0043b5f9  83fb32                    CMP EBX,0x32
0043b5fc  eb10                      JMP LAB_0043b60e
LAB_0043b5fe:
0043b5fe  81fbbe000000              CMP EBX,0xbe
0043b604  eb08                      JMP LAB_0043b60e
LAB_0043b606:
0043b606  83fb4e                    CMP EBX,0x4e
0043b609  eb03                      JMP LAB_0043b60e
LAB_0043b60b:
0043b60b  83fb45                    CMP EBX,0x45
LAB_0043b60e:
0043b60e  740a                      JZ LAB_0043b61a
LAB_0043b610:
0043b610  c7057c85450000000000      MOV dword ptr [DAT_0045857c],0x0  ; DAT_0045857c
LAB_0043b61a:
0043b61a  a178854500                MOV EAX,[DAT_00458578]  ; DAT_00458578
0043b61f  85c0                      TEST EAX,EAX
0043b621  7514                      JNZ LAB_0043b637
0043b623  83fb48                    CMP EBX,0x48
0043b626  0f85a5010000              JNZ LAB_0043b7d1
0043b62c  892d78854500              MOV dword ptr [DAT_00458578],EBP  ; DAT_00458578
0043b632  e9a4010000                JMP LAB_0043b7db
LAB_0043b637:
0043b637  3bc5                      CMP EAX,EBP
0043b639  7514                      JNZ LAB_0043b64f
0043b63b  83fb45                    CMP EBX,0x45
0043b63e  0f8558010000              JNZ LAB_0043b79c
0043b644  890d78854500              MOV dword ptr [DAT_00458578],ECX  ; DAT_00458578
0043b64a  e98c010000                JMP LAB_0043b7db
LAB_0043b64f:
0043b64f  3bc1                      CMP EAX,ECX
0043b651  7514                      JNZ LAB_0043b667
0043b653  83fb52                    CMP EBX,0x52
0043b656  0f8545010000              JNZ LAB_0043b7a1
0043b65c  893578854500              MOV dword ptr [DAT_00458578],ESI  ; DAT_00458578
0043b662  e974010000                JMP LAB_0043b7db
LAB_0043b667:
0043b667  3bc6                      CMP EAX,ESI
0043b669  7518                      JNZ LAB_0043b683
0043b66b  83fb4f                    CMP EBX,0x4f
0043b66e  0f8532010000              JNZ LAB_0043b7a6
0043b674  c7057885450004000000      MOV dword ptr [DAT_00458578],0x4  ; DAT_00458578
0043b67e  e958010000                JMP LAB_0043b7db
LAB_0043b683:
0043b683  83f804                    CMP EAX,0x4
0043b686  7514                      JNZ LAB_0043b69c
0043b688  83fb46                    CMP EBX,0x46
0043b68b  0f853b010000              JNZ LAB_0043b7cc
0043b691  893d78854500              MOV dword ptr [DAT_00458578],EDI  ; DAT_00458578
0043b697  e93f010000                JMP LAB_0043b7db
LAB_0043b69c:
0043b69c  3bc7                      CMP EAX,EDI
0043b69e  7518                      JNZ LAB_0043b6b8
0043b6a0  83fb49                    CMP EBX,0x49
0043b6a3  0f8502010000              JNZ LAB_0043b7ab
0043b6a9  c7057885450006000000      MOV dword ptr [DAT_00458578],0x6  ; DAT_00458578
0043b6b3  e923010000                JMP LAB_0043b7db
LAB_0043b6b8:
0043b6b8  83f806                    CMP EAX,0x6
0043b6bb  7518                      JNZ LAB_0043b6d5
0043b6bd  83fb47                    CMP EBX,0x47
0043b6c0  0f85ea000000              JNZ LAB_0043b7b0
0043b6c6  c7057885450007000000      MOV dword ptr [DAT_00458578],0x7  ; DAT_00458578
0043b6d0  e906010000                JMP LAB_0043b7db
LAB_0043b6d5:
0043b6d5  83f807                    CMP EAX,0x7
0043b6d8  7518                      JNZ LAB_0043b6f2
0043b6da  83fb48                    CMP EBX,0x48
0043b6dd  0f85d2000000              JNZ LAB_0043b7b5
0043b6e3  c7057885450008000000      MOV dword ptr [DAT_00458578],0x8  ; DAT_00458578
0043b6ed  e9e9000000                JMP LAB_0043b7db
LAB_0043b6f2:
0043b6f2  83f808                    CMP EAX,0x8
0043b6f5  7518                      JNZ LAB_0043b70f
0043b6f7  83fb54                    CMP EBX,0x54
0043b6fa  0f859c000000              JNZ LAB_0043b79c
0043b700  c7057885450009000000      MOV dword ptr [DAT_00458578],0x9  ; DAT_00458578
0043b70a  e9cc000000                JMP LAB_0043b7db
LAB_0043b70f:
0043b70f  83f809                    CMP EAX,0x9
0043b712  7518                      JNZ LAB_0043b72c
0043b714  83fb45                    CMP EBX,0x45
0043b717  0f859d000000              JNZ LAB_0043b7ba
0043b71d  c705788545000a000000      MOV dword ptr [DAT_00458578],0xa  ; DAT_00458578
0043b727  e9af000000                JMP LAB_0043b7db
LAB_0043b72c:
0043b72c  83f80a                    CMP EAX,0xa
0043b72f  7514                      JNZ LAB_0043b745
0043b731  83fb52                    CMP EBX,0x52
0043b734  756b                      JNZ LAB_0043b7a1
0043b736  c705788545000b000000      MOV dword ptr [DAT_00458578],0xb  ; DAT_00458578
0043b740  e996000000                JMP LAB_0043b7db
LAB_0043b745:
0043b745  83f80b                    CMP EAX,0xb
0043b748  7514                      JNZ LAB_0043b75e
0043b74a  81fbbe000000              CMP EBX,0xbe
0043b750  7554                      JNZ LAB_0043b7a6
0043b752  c705788545000c000000      MOV dword ptr [DAT_00458578],0xc  ; DAT_00458578
0043b75c  eb7d                      JMP LAB_0043b7db
LAB_0043b75e:
0043b75e  83f80c                    CMP EAX,0xc
0043b761  7511                      JNZ LAB_0043b774
0043b763  83fb43                    CMP EBX,0x43
0043b766  7557                      JNZ LAB_0043b7bf
0043b768  c705788545000d000000      MOV dword ptr [DAT_00458578],0xd  ; DAT_00458578
0043b772  eb67                      JMP LAB_0043b7db
LAB_0043b774:
0043b774  83f80d                    CMP EAX,0xd
0043b777  7511                      JNZ LAB_0043b78a
0043b779  83fb4f                    CMP EBX,0x4f
0043b77c  7549                      JNZ LAB_0043b7c7
0043b77e  c705788545000e000000      MOV dword ptr [DAT_00458578],0xe  ; DAT_00458578
0043b788  eb51                      JMP LAB_0043b7db
LAB_0043b78a:
0043b78a  83f80e                    CMP EAX,0xe
0043b78d  7542                      JNZ LAB_0043b7d1
0043b78f  83fb4d                    CMP EBX,0x4d
0043b792  7538                      JNZ LAB_0043b7cc
0043b794  881570544500              MOV byte ptr [DAT_00455470],DL  ; DAT_00455470
0043b79a  eb3f                      JMP LAB_0043b7db
LAB_0043b79c:
0043b79c  83fb48                    CMP EBX,0x48
0043b79f  eb2e                      JMP LAB_0043b7cf
LAB_0043b7a1:
0043b7a1  83fb45                    CMP EBX,0x45
0043b7a4  eb29                      JMP LAB_0043b7cf
LAB_0043b7a6:
0043b7a6  83fb52                    CMP EBX,0x52
0043b7a9  eb24                      JMP LAB_0043b7cf
LAB_0043b7ab:
0043b7ab  83fb46                    CMP EBX,0x46
0043b7ae  eb1f                      JMP LAB_0043b7cf
LAB_0043b7b0:
0043b7b0  83fb49                    CMP EBX,0x49
0043b7b3  eb1a                      JMP LAB_0043b7cf
LAB_0043b7b5:
0043b7b5  83fb47                    CMP EBX,0x47
0043b7b8  eb15                      JMP LAB_0043b7cf
LAB_0043b7ba:
0043b7ba  83fb54                    CMP EBX,0x54
0043b7bd  eb10                      JMP LAB_0043b7cf
LAB_0043b7bf:
0043b7bf  81fbbe000000              CMP EBX,0xbe
0043b7c5  eb08                      JMP LAB_0043b7cf
LAB_0043b7c7:
0043b7c7  83fb43                    CMP EBX,0x43
0043b7ca  eb03                      JMP LAB_0043b7cf
LAB_0043b7cc:
0043b7cc  83fb4f                    CMP EBX,0x4f
LAB_0043b7cf:
0043b7cf  740a                      JZ LAB_0043b7db
LAB_0043b7d1:
0043b7d1  c7057885450000000000      MOV dword ptr [DAT_00458578],0x0  ; DAT_00458578
LAB_0043b7db:
0043b7db  8bc3                      MOV EAX,EBX
0043b7dd  83e81b                    SUB EAX,0x1b
0043b7e0  7410                      JZ LAB_0043b7f2
0043b7e2  83e875                    SUB EAX,0x75
0043b7e5  0f8539040000              JNZ caseD_4  ; caseD_4
0043b7eb  5f                        POP EDI
0043b7ec  5e                        POP ESI
0043b7ed  5d                        POP EBP
0043b7ee  5b                        POP EBX
0043b7ef  c21000                    RET 0x10
LAB_0043b7f2:
0043b7f2  8b742414                  MOV ESI,dword ptr [ESP + 0x14]
0043b7f6  6a04                      PUSH 0x4
0043b7f8  68089f4400                PUSH DAT_00449f08  ; DAT_00449f08, str="LF2"
0043b7fd  68f09e4400                PUSH s_Are_you_sure_to_quit?_00449ef0  ; s_Are_you_sure_to_quit?_00449ef0, str="Are you sure to quit?"
0043b802  56                        PUSH ESI
0043b803  ff15c8714400              CALL dword ptr [PTR_MessageBoxA_004471c8]  ; PTR_MessageBoxA_004471c8
0043b809  83f806                    CMP EAX,0x6
0043b80c  751c                      JNZ LAB_0043b82a
0043b80e  e89d61fcff                CALL FUN_004019b0  ; FUN_004019b0
0043b813  e81865fcff                CALL FUN_00401d30  ; FUN_00401d30
0043b818  e8831a0000                CALL FUN_0043d2a0  ; FUN_0043d2a0
0043b81d  6a00                      PUSH 0x0
0043b81f  6a00                      PUSH 0x0
0043b821  6a10                      PUSH 0x10
0043b823  56                        PUSH ESI
0043b824  ff15ec714400              CALL dword ptr [PTR_PostMessageA_004471ec]  ; PTR_PostMessageA_004471ec
LAB_0043b82a:
0043b82a  5f                        POP EDI
0043b82b  5e                        POP ESI
0043b82c  5d                        POP EBP
0043b82d  33c0                      XOR EAX,EAX
0043b82f  5b                        POP EBX
0043b830  c21000                    RET 0x10
caseD_101:
0043b833  c6837853450075            MOV byte ptr [EBX + DAT_00455378],0x75  ; DAT_00455378
0043b83a  e9e5030000                JMP caseD_4  ; caseD_4
caseD_105:
0043b83f  83fb0d                    CMP EBX,0xd
0043b842  0f85dc030000              JNZ caseD_4  ; caseD_4
0043b848  8b3580704400              MOV ESI,dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043b84e  68e09e4400                PUSH s_Alt_enter..._00449ee0  ; s_Alt_enter..._00449ee0, str="Alt enter...\n"
0043b853  ffd6                      CALL ESI
0043b855  833d94d7440000            CMP dword ptr [DAT_0044d794],0x0  ; DAT_0044d794
0043b85c  0f84c2030000              JZ caseD_4  ; caseD_4
0043b862  33c0                      XOR EAX,EAX
0043b864  390530844500              CMP dword ptr [DAT_00458430],EAX  ; DAT_00458430
0043b86a  c7053484450001000000      MOV dword ptr [DAT_00458434],0x1  ; DAT_00458434
0043b874  0f94c0                    SETZ AL
0043b877  a330844500                MOV [DAT_00458430],EAX  ; DAT_00458430
0043b87c  e85f62fcff                CALL FUN_00401ae0  ; FUN_00401ae0
0043b881  e84a050000                CALL FUN_0043bdd0  ; FUN_0043bdd0
0043b886  85c0                      TEST EAX,EAX
0043b888  7d07                      JGE LAB_0043b891
0043b88a  68c49e4400                PUSH s_Reinitialization_failed._00449ec4  ; s_Reinitialization_failed._00449ec4, str="Reinitialization failed.\n"
0043b88f  ffd6                      CALL ESI
LAB_0043b891:
0043b891  8b0df4464500              MOV ECX,dword ptr [DAT_004546f4]  ; DAT_004546f4
0043b897  6a05                      PUSH 0x5
0043b899  51                        PUSH ECX
0043b89a  ff150c724400              CALL dword ptr [PTR_ShowWindow_0044720c]  ; PTR_ShowWindow_0044720c
0043b8a0  c7053484450000000000      MOV dword ptr [DAT_00458434],0x0  ; DAT_00458434
0043b8aa  e975030000                JMP caseD_4  ; caseD_4
LAB_0043b8af:
0043b8af  0fb7d1                    MOVZX EDX,CX
0043b8b2  c1e910                    SHR ECX,0x10
0043b8b5  8915f0464500              MOV dword ptr [DAT_004546f0],EDX  ; DAT_004546f0
0043b8bb  890ddc3c4500              MOV dword ptr [DAT_00453cdc],ECX  ; DAT_00453cdc
0043b8c1  e95e030000                JMP caseD_4  ; caseD_4
LAB_0043b8c6:
0043b8c6  3d0f030000                CMP EAX,0x30f
0043b8cb  0f87a0000000              JA LAB_0043b971
0043b8d1  7451                      JZ LAB_0043b924
0043b8d3  05fffdffff                ADD EAX,0xfffffdff
0043b8d8  83f804                    CMP EAX,0x4
0043b8db  0f8743030000              JA caseD_4  ; caseD_4
switchD:
0043b8e1  ff24859cbc4300            JMP dword ptr [EAX*0x4 + switchdataD_0043bc9c]  ; caseD_201, caseD_202, caseD_4, caseD_204, caseD_205, switchdataD_0043bc9c
caseD_202:
0043b8e8  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
0043b8f2  e92d030000                JMP caseD_4  ; caseD_4
caseD_201:
0043b8f7  c7058075450001000000      MOV dword ptr [DAT_00457580],0x1  ; DAT_00457580
0043b901  e91e030000                JMP caseD_4  ; caseD_4
caseD_205:
0043b906  c705e427450000000000      MOV dword ptr [DAT_004527e4],0x0  ; DAT_004527e4
0043b910  e90f030000                JMP caseD_4  ; caseD_4
caseD_204:
0043b915  c705e427450001000000      MOV dword ptr [DAT_004527e4],0x1  ; DAT_004527e4
0043b91f  e900030000                JMP caseD_4  ; caseD_4
LAB_0043b924:
0043b924  833d3456450000            CMP dword ptr [DAT_00455634],0x0  ; DAT_00455634
0043b92b  742d                      JZ LAB_0043b95a
0043b92d  833dc454450000            CMP dword ptr [DAT_004554c4],0x0  ; DAT_004554c4
0043b934  7424                      JZ LAB_0043b95a
0043b936  68ac9e4400                PUSH s_We_have_the_palette._00449eac  ; s_We_have_the_palette._00449eac, str="We have the palette.\n"
0043b93b  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043b941  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
0043b946  8b15c4544500              MOV EDX,dword ptr [DAT_004554c4]  ; DAT_004554c4
0043b94c  8b08                      MOV ECX,dword ptr [EAX]
0043b94e  52                        PUSH EDX
0043b94f  50                        PUSH EAX
0043b950  8b417c                    MOV EAX,dword ptr [ECX + 0x7c]
0043b953  ffd0                      CALL EAX
0043b955  e9ca020000                JMP caseD_4  ; caseD_4
LAB_0043b95a:
0043b95a  68909e4400                PUSH s_Ignoring_palette_message._00449e90  ; s_Ignoring_palette_message._00449e90, str="Ignoring palette message.\n"
0043b95f  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043b965  5f                        POP EDI
0043b966  5e                        POP ESI
0043b967  5d                        POP EBP
0043b968  b801000000                MOV EAX,0x1
0043b96d  5b                        POP EBX
0043b96e  c21000                    RET 0x10
LAB_0043b971:
0043b971  05effcffff                ADD EAX,0xfffffcef
0043b976  3df0000000                CMP EAX,0xf0
0043b97b  0f87a3020000              JA caseD_4  ; caseD_4
0043b981  0fb690d8bc4300            MOVZX EDX,byte ptr [EAX + switchdataD_0043bcd8]  ; switchdataD_0043bcd8
switchD:
0043b988  ff2495b0bc4300            JMP dword ptr [EDX*0x4 + switchdataD_0043bcb0]  ; caseD_311, caseD_4, caseD_3a0, caseD_3a1, caseD_3b5, caseD_3b6, caseD_3b7, caseD_3b8, caseD_400, caseD_401, switchdataD_0043bcb0
caseD_401:
0043b98f  51                        PUSH ECX
0043b990  53                        PUSH EBX
0043b991  56                        PUSH ESI
0043b992  e82975fcff                CALL FUN_00402ec0  ; FUN_00402ec0
0043b997  83c40c                    ADD ESP,0xc
0043b99a  e985020000                JMP caseD_4  ; caseD_4
caseD_311:
0043b99f  3bde                      CMP EBX,ESI
0043b9a1  0f847d020000              JZ caseD_4  ; caseD_4
0043b9a7  68809e4400                PUSH s_Palette_lost._00449e80  ; s_Palette_lost._00449e80, str="Palette lost.\n"
0043b9ac  ff1580704400              CALL dword ptr [PTR_OutputDebugStringA_00447080]  ; PTR_OutputDebugStringA_00447080
0043b9b2  a134564500                MOV EAX,[DAT_00455634]  ; DAT_00455634
0043b9b7  8b15c4544500              MOV EDX,dword ptr [DAT_004554c4]  ; DAT_004554c4
0043b9bd  8b08                      MOV ECX,dword ptr [EAX]
0043b9bf  52                        PUSH EDX
0043b9c0  50                        PUSH EAX
0043b9c1  8b417c                    MOV EAX,dword ptr [ECX + 0x7c]
0043b9c4  ffd0                      CALL EAX
0043b9c6  e959020000                JMP caseD_4  ; caseD_4
caseD_3b5:
0043b9cb  f6c301                    TEST BL,0x1
0043b9ce  7407                      JZ LAB_0043b9d7
0043b9d0  c605f43f450001            MOV byte ptr [DAT_00453ff4],0x1  ; DAT_00453ff4
LAB_0043b9d7:
0043b9d7  f6c302                    TEST BL,0x2
0043b9da  7407                      JZ LAB_0043b9e3
0043b9dc  c605f53f450001            MOV byte ptr [DAT_00453ff4+1],0x1  ; DAT_00453ff4+1
LAB_0043b9e3:
0043b9e3  f6c304                    TEST BL,0x4
0043b9e6  7407                      JZ LAB_0043b9ef
0043b9e8  c605f63f450001            MOV byte ptr [DAT_00453ff4+2],0x1  ; DAT_00453ff4+2
LAB_0043b9ef:
0043b9ef  f6c308                    TEST BL,0x8
0043b9f2  0f842c020000              JZ caseD_4  ; caseD_4
0043b9f8  c605f73f450001            MOV byte ptr [DAT_00453ff4+3],0x1  ; DAT_00453ff4+3
0043b9ff  e920020000                JMP caseD_4  ; caseD_4
caseD_3b7:
0043ba04  f6c301                    TEST BL,0x1
0043ba07  7507                      JNZ LAB_0043ba10
0043ba09  c605f43f450000            MOV byte ptr [DAT_00453ff4],0x0  ; DAT_00453ff4
LAB_0043ba10:
0043ba10  f6c302                    TEST BL,0x2
0043ba13  7507                      JNZ LAB_0043ba1c
0043ba15  c605f53f450000            MOV byte ptr [DAT_00453ff4+1],0x0  ; DAT_00453ff4+1
LAB_0043ba1c:
0043ba1c  f6c304                    TEST BL,0x4
0043ba1f  7507                      JNZ LAB_0043ba28
0043ba21  c605f63f450000            MOV byte ptr [DAT_00453ff4+2],0x0  ; DAT_00453ff4+2
LAB_0043ba28:
0043ba28  f6c308                    TEST BL,0x8
0043ba2b  0f85f3010000              JNZ caseD_4  ; caseD_4
0043ba31  c605f73f450000            MOV byte ptr [DAT_00453ff4+3],0x0  ; DAT_00453ff4+3
0043ba38  e9e7010000                JMP caseD_4  ; caseD_4
caseD_3a0:
0043ba3d  8b3dd83f4500              MOV EDI,dword ptr [DAT_00453fd8]  ; DAT_00453fd8
0043ba43  8b2de03f4500              MOV EBP,dword ptr [DAT_00453fe0]  ; DAT_00453fe0
0043ba49  8d447d00                  LEA EAX,[EBP + EDI*0x2]
0043ba4d  03c7                      ADD EAX,EDI
0043ba4f  99                        CDQ
0043ba50  83e203                    AND EDX,0x3
0043ba53  0fb7f1                    MOVZX ESI,CX
0043ba56  03c2                      ADD EAX,EDX
0043ba58  c1e910                    SHR ECX,0x10
0043ba5b  c1f802                    SAR EAX,0x2
0043ba5e  3bf0                      CMP ESI,EAX
0043ba60  8935e83f4500              MOV dword ptr [DAT_00453fe8],ESI  ; DAT_00453fe8
0043ba66  890dec3f4500              MOV dword ptr [DAT_00453fec],ECX  ; DAT_00453fec
0043ba6c  c605f23f450000            MOV byte ptr [DAT_00453ff2],0x0  ; DAT_00453ff2
0043ba73  c605f33f450000            MOV byte ptr [DAT_00453ff3],0x0  ; DAT_00453ff3
0043ba7a  c605f13f450000            MOV byte ptr [DAT_00453ff1],0x0  ; DAT_00453ff1
0043ba81  c605f03f450000            MOV byte ptr [DAT_00453ff0],0x0  ; DAT_00453ff0
0043ba88  7d09                      JGE LAB_0043ba93
0043ba8a  c605f33f450001            MOV byte ptr [DAT_00453ff3],0x1  ; DAT_00453ff3
0043ba91  eb19                      JMP LAB_0043baac
LAB_0043ba93:
0043ba93  8d046f                    LEA EAX,[EDI + EBP*0x2]
0043ba96  03c5                      ADD EAX,EBP
0043ba98  99                        CDQ
0043ba99  83e203                    AND EDX,0x3
0043ba9c  03c2                      ADD EAX,EDX
0043ba9e  c1f802                    SAR EAX,0x2
0043baa1  3bf0                      CMP ESI,EAX
0043baa3  7e07                      JLE LAB_0043baac
0043baa5  c605f23f450001            MOV byte ptr [DAT_00453ff2],0x1  ; DAT_00453ff2
LAB_0043baac:
0043baac  8b35dc3f4500              MOV ESI,dword ptr [DAT_00453fdc]  ; DAT_00453fdc
0043bab2  8b3de43f4500              MOV EDI,dword ptr [DAT_00453fe4]  ; DAT_00453fe4
0043bab8  8d0477                    LEA EAX,[EDI + ESI*0x2]
0043babb  03c6                      ADD EAX,ESI
0043babd  99                        CDQ
0043babe  83e203                    AND EDX,0x3
0043bac1  03c2                      ADD EAX,EDX
0043bac3  c1f802                    SAR EAX,0x2
0043bac6  3bc8                      CMP ECX,EAX
0043bac8  7d0c                      JGE LAB_0043bad6
0043baca  c605f03f450001            MOV byte ptr [DAT_00453ff0],0x1  ; DAT_00453ff0
0043bad1  e94e010000                JMP caseD_4  ; caseD_4
LAB_0043bad6:
0043bad6  8d047e                    LEA EAX,[ESI + EDI*0x2]
0043bad9  03c7                      ADD EAX,EDI
0043badb  99                        CDQ
0043badc  83e203                    AND EDX,0x3
0043badf  03c2                      ADD EAX,EDX
0043bae1  c1f802                    SAR EAX,0x2
0043bae4  3bc8                      CMP ECX,EAX
0043bae6  0f8e38010000              JLE caseD_4  ; caseD_4
0043baec  c605f13f450001            MOV byte ptr [DAT_00453ff1],0x1  ; DAT_00453ff1
0043baf3  e92c010000                JMP caseD_4  ; caseD_4
caseD_3b6:
0043baf8  f6c301                    TEST BL,0x1
0043bafb  7407                      JZ LAB_0043bb04
0043bafd  c6052440450001            MOV byte ptr [DAT_00454024],0x1  ; DAT_00454024
LAB_0043bb04:
0043bb04  f6c302                    TEST BL,0x2
0043bb07  7407                      JZ LAB_0043bb10
0043bb09  c6052540450001            MOV byte ptr [DAT_00454024+1],0x1  ; DAT_00454024+1
LAB_0043bb10:
0043bb10  f6c304                    TEST BL,0x4
0043bb13  7407                      JZ LAB_0043bb1c
0043bb15  c6052640450001            MOV byte ptr [DAT_00454024+2],0x1  ; DAT_00454024+2
LAB_0043bb1c:
0043bb1c  f6c308                    TEST BL,0x8
0043bb1f  0f84ff000000              JZ caseD_4  ; caseD_4
0043bb25  c6052740450001            MOV byte ptr [DAT_00454024+3],0x1  ; DAT_00454024+3
0043bb2c  e9f3000000                JMP caseD_4  ; caseD_4
caseD_3b8:
0043bb31  f6c301                    TEST BL,0x1
0043bb34  7507                      JNZ LAB_0043bb3d
0043bb36  c6052440450000            MOV byte ptr [DAT_00454024],0x0  ; DAT_00454024
LAB_0043bb3d:
0043bb3d  f6c302                    TEST BL,0x2
0043bb40  7507                      JNZ LAB_0043bb49
0043bb42  c6052540450000            MOV byte ptr [DAT_00454024+1],0x0  ; DAT_00454024+1
LAB_0043bb49:
0043bb49  f6c304                    TEST BL,0x4
0043bb4c  7507                      JNZ LAB_0043bb55
0043bb4e  c6052640450000            MOV byte ptr [DAT_00454024+2],0x0  ; DAT_00454024+2
LAB_0043bb55:
0043bb55  f6c308                    TEST BL,0x8
0043bb58  0f85c6000000              JNZ caseD_4  ; caseD_4
0043bb5e  c6052740450000            MOV byte ptr [DAT_00454024+3],0x0  ; DAT_00454024+3
0043bb65  e9ba000000                JMP caseD_4  ; caseD_4
caseD_3a1:
0043bb6a  8b3d08404500              MOV EDI,dword ptr [DAT_00454008]  ; DAT_00454008
0043bb70  8b2d10404500              MOV EBP,dword ptr [DAT_00454010]  ; DAT_00454010
0043bb76  8b4c2420                  MOV ECX,dword ptr [ESP + 0x20]
0043bb7a  8d447d00                  LEA EAX,[EBP + EDI*0x2]
0043bb7e  03c7                      ADD EAX,EDI
0043bb80  99                        CDQ
0043bb81  83e203                    AND EDX,0x3
0043bb84  0fb7f1                    MOVZX ESI,CX
0043bb87  03c2                      ADD EAX,EDX
0043bb89  c1e910                    SHR ECX,0x10
0043bb8c  c1f802                    SAR EAX,0x2
0043bb8f  3bf0                      CMP ESI,EAX
0043bb91  893518404500              MOV dword ptr [DAT_00454018],ESI  ; DAT_00454018
0043bb97  890d1c404500              MOV dword ptr [DAT_0045401c],ECX  ; DAT_0045401c
0043bb9d  c6052240450000            MOV byte ptr [DAT_00454022],0x0  ; DAT_00454022
0043bba4  c6052340450000            MOV byte ptr [DAT_00454023],0x0  ; DAT_00454023
0043bbab  c6052140450000            MOV byte ptr [DAT_00454021],0x0  ; DAT_00454021
0043bbb2  c6052040450000            MOV byte ptr [DAT_00454020],0x0  ; DAT_00454020
0043bbb9  7d09                      JGE LAB_0043bbc4
0043bbbb  c6052340450001            MOV byte ptr [DAT_00454023],0x1  ; DAT_00454023
0043bbc2  eb19                      JMP LAB_0043bbdd
LAB_0043bbc4:
0043bbc4  8d046f                    LEA EAX,[EDI + EBP*0x2]
0043bbc7  03c5                      ADD EAX,EBP
0043bbc9  99                        CDQ
0043bbca  83e203                    AND EDX,0x3
0043bbcd  03c2                      ADD EAX,EDX
0043bbcf  c1f802                    SAR EAX,0x2
0043bbd2  3bf0                      CMP ESI,EAX
0043bbd4  7e07                      JLE LAB_0043bbdd
0043bbd6  c6052240450001            MOV byte ptr [DAT_00454022],0x1  ; DAT_00454022
LAB_0043bbdd:
0043bbdd  8b350c404500              MOV ESI,dword ptr [DAT_0045400c]  ; DAT_0045400c
0043bbe3  8b3d14404500              MOV EDI,dword ptr [DAT_00454014]  ; DAT_00454014
0043bbe9  8d0477                    LEA EAX,[EDI + ESI*0x2]
0043bbec  03c6                      ADD EAX,ESI
0043bbee  99                        CDQ
0043bbef  83e203                    AND EDX,0x3
0043bbf2  03c2                      ADD EAX,EDX
0043bbf4  c1f802                    SAR EAX,0x2
0043bbf7  3bc8                      CMP ECX,EAX
0043bbf9  7d09                      JGE LAB_0043bc04
0043bbfb  c6052040450001            MOV byte ptr [DAT_00454020],0x1  ; DAT_00454020
0043bc02  eb20                      JMP caseD_4  ; caseD_4
LAB_0043bc04:
0043bc04  8d047e                    LEA EAX,[ESI + EDI*0x2]
0043bc07  03c7                      ADD EAX,EDI
0043bc09  99                        CDQ
0043bc0a  83e203                    AND EDX,0x3
0043bc0d  03c2                      ADD EAX,EDX
0043bc0f  c1f802                    SAR EAX,0x2
0043bc12  3bc8                      CMP ECX,EAX
0043bc14  7e0e                      JLE caseD_4  ; caseD_4
0043bc16  c6052140450001            MOV byte ptr [DAT_00454021],0x1  ; DAT_00454021
0043bc1d  eb05                      JMP caseD_4  ; caseD_4
caseD_400:
0043bc1f  e86c62fcff                CALL FUN_00401e90  ; FUN_00401e90
caseD_4:
caseD_6:
caseD_7:
caseD_8:
caseD_9:
caseD_a:
caseD_b:
caseD_c:
caseD_d:
caseD_e:
caseD_f:
caseD_10:
caseD_11:
caseD_12:
caseD_13:
caseD_14:
caseD_15:
caseD_16:
caseD_17:
caseD_18:
caseD_19:
caseD_1a:
caseD_1b:
caseD_102:
caseD_103:
caseD_104:
caseD_106:
caseD_107:
caseD_108:
caseD_109:
caseD_10a:
caseD_10b:
caseD_10c:
caseD_10d:
caseD_10e:
caseD_10f:
caseD_110:
caseD_111:
caseD_203:
caseD_312:
caseD_313:
caseD_314:
caseD_315:
caseD_316:
caseD_317:
caseD_318:
caseD_319:
caseD_31a:
caseD_31b:
caseD_31c:
caseD_31d:
caseD_31e:
caseD_31f:
caseD_320:
caseD_321:
caseD_322:
caseD_323:
caseD_324:
caseD_325:
caseD_326:
caseD_327:
caseD_328:
caseD_329:
caseD_32a:
caseD_32b:
caseD_32c:
caseD_32d:
caseD_32e:
caseD_32f:
caseD_330:
caseD_331:
caseD_332:
caseD_333:
caseD_334:
caseD_335:
caseD_336:
caseD_337:
caseD_338:
caseD_339:
caseD_33a:
caseD_33b:
caseD_33c:
caseD_33d:
caseD_33e:
caseD_33f:
caseD_340:
caseD_341:
caseD_342:
caseD_343:
caseD_344:
caseD_345:
caseD_346:
caseD_347:
caseD_348:
caseD_349:
caseD_34a:
caseD_34b:
caseD_34c:
caseD_34d:
caseD_34e:
caseD_34f:
caseD_350:
caseD_351:
caseD_352:
caseD_353:
caseD_354:
caseD_355:
caseD_356:
caseD_357:
caseD_358:
caseD_359:
caseD_35a:
caseD_35b:
caseD_35c:
caseD_35d:
caseD_35e:
caseD_35f:
caseD_360:
caseD_361:
caseD_362:
caseD_363:
caseD_364:
caseD_365:
caseD_366:
caseD_367:
caseD_368:
caseD_369:
caseD_36a:
caseD_36b:
caseD_36c:
caseD_36d:
caseD_36e:
caseD_36f:
caseD_370:
caseD_371:
caseD_372:
caseD_373:
caseD_374:
caseD_375:
caseD_376:
caseD_377:
caseD_378:
caseD_379:
caseD_37a:
caseD_37b:
caseD_37c:
caseD_37d:
caseD_37e:
caseD_37f:
caseD_380:
caseD_381:
caseD_382:
caseD_383:
caseD_384:
caseD_385:
caseD_386:
caseD_387:
caseD_388:
caseD_389:
caseD_38a:
caseD_38b:
caseD_38c:
caseD_38d:
caseD_38e:
caseD_38f:
caseD_390:
caseD_391:
caseD_392:
caseD_393:
caseD_394:
caseD_395:
caseD_396:
caseD_397:
caseD_398:
caseD_399:
caseD_39a:
caseD_39b:
caseD_39c:
caseD_39d:
caseD_39e:
caseD_39f:
caseD_3a2:
caseD_3a3:
caseD_3a4:
caseD_3a5:
caseD_3a6:
caseD_3a7:
caseD_3a8:
caseD_3a9:
caseD_3aa:
caseD_3ab:
caseD_3ac:
caseD_3ad:
caseD_3ae:
caseD_3af:
caseD_3b0:
caseD_3b1:
caseD_3b2:
caseD_3b3:
caseD_3b4:
caseD_3b9:
caseD_3ba:
caseD_3bb:
caseD_3bc:
caseD_3bd:
caseD_3be:
caseD_3bf:
caseD_3c0:
caseD_3c1:
caseD_3c2:
caseD_3c3:
caseD_3c4:
caseD_3c5:
caseD_3c6:
caseD_3c7:
caseD_3c8:
caseD_3c9:
caseD_3ca:
caseD_3cb:
caseD_3cc:
caseD_3cd:
caseD_3ce:
caseD_3cf:
caseD_3d0:
caseD_3d1:
caseD_3d2:
caseD_3d3:
caseD_3d4:
caseD_3d5:
caseD_3d6:
caseD_3d7:
caseD_3d8:
caseD_3d9:
caseD_3da:
caseD_3db:
caseD_3dc:
caseD_3dd:
caseD_3de:
caseD_3df:
caseD_3e0:
caseD_3e1:
caseD_3e2:
caseD_3e3:
caseD_3e4:
caseD_3e5:
caseD_3e6:
caseD_3e7:
caseD_3e8:
caseD_3e9:
caseD_3ea:
caseD_3eb:
caseD_3ec:
caseD_3ed:
caseD_3ee:
caseD_3ef:
caseD_3f0:
caseD_3f1:
caseD_3f2:
caseD_3f3:
caseD_3f4:
caseD_3f5:
caseD_3f6:
caseD_3f7:
caseD_3f8:
caseD_3f9:
caseD_3fa:
caseD_3fb:
caseD_3fc:
caseD_3fd:
caseD_3fe:
caseD_3ff:
0043bc24  8b4c2420                  MOV ECX,dword ptr [ESP + 0x20]
0043bc28  8b542418                  MOV EDX,dword ptr [ESP + 0x18]
0043bc2c  8b442414                  MOV EAX,dword ptr [ESP + 0x14]
0043bc30  51                        PUSH ECX
0043bc31  53                        PUSH EBX
0043bc32  52                        PUSH EDX
0043bc33  50                        PUSH EAX
0043bc34  ff15f4714400              CALL dword ptr [PTR_DefWindowProcA_004471f4]  ; PTR_DefWindowProcA_004471f4
0043bc3a  5f                        POP EDI
0043bc3b  5e                        POP ESI
0043bc3c  5d                        POP EBP
0043bc3d  5b                        POP EBX
0043bc3e  c21000                    RET 0x10
