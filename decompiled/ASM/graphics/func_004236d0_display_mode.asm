; Function: display_mode (FUN_004236d0)
; Entry: 0x004236d0
; Size: 248 bytes

FUN_004236d0:
004236d0  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
004236d5  ff15a0704400              CALL dword ptr [PTR_EnterCriticalSection_004470a0]  ; PTR_EnterCriticalSection_004470a0
004236db  833d2484450002            CMP dword ptr [DAT_00458424],0x2  ; DAT_00458424
004236e2  0f85e0000000              JNZ LAB_004237c8
004236e8  a17cd74400                MOV EAX,[DAT_0044d77c]  ; DAT_0044d77c
004236ed  3b0578d74400              CMP EAX,dword ptr [DAT_0044d778]  ; DAT_0044d778
004236f3  c7052484450000000000      MOV dword ptr [DAT_00458424],0x0  ; DAT_00458424
004236fd  0f8e9d000000              JLE LAB_004237a0
00423703  b901000000                MOV ECX,0x1
00423708  2b0d84d74400              SUB ECX,dword ptr [DAT_0044d784]  ; DAT_0044d784
0042370e  81e101000080              AND ECX,0x80000001
00423714  7905                      JNS LAB_0042371b
00423716  49                        DEC ECX
00423717  83c9fe                    OR ECX,0xfffffffe
0042371a  41                        INC ECX
LAB_0042371b:
0042371b  890d84d74400              MOV dword ptr [DAT_0044d784],ECX  ; DAT_0044d784
00423721  e85a900100                CALL FUN_0043c780  ; FUN_0043c780
00423726  85c0                      TEST EAX,EAX
00423728  7546                      JNZ LAB_00423770
0042372a  ba01000000                MOV EDX,0x1
0042372f  2b1584d74400              SUB EDX,dword ptr [DAT_0044d784]  ; DAT_0044d784
00423735  81e201000080              AND EDX,0x80000001
0042373b  7905                      JNS LAB_00423742
0042373d  4a                        DEC EDX
0042373e  83cafe                    OR EDX,0xfffffffe
00423741  42                        INC EDX
LAB_00423742:
00423742  891584d74400              MOV dword ptr [DAT_0044d784],EDX  ; DAT_0044d784
00423748  e833900100                CALL FUN_0043c780  ; FUN_0043c780
0042374d  85c0                      TEST EAX,EAX
0042374f  7409                      JZ LAB_0042375a
LAB_00423751:
00423751  e80a950100                CALL FUN_0043cc60  ; FUN_0043cc60
00423756  85c0                      TEST EAX,EAX
00423758  7569                      JNZ LAB_004237c3
LAB_0042375a:
0042375a  e8318f0100                CALL FUN_0043c690  ; FUN_0043c690
0042375f  e8ac8f0100                CALL FUN_0043c710  ; FUN_0043c710
00423764  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
00423769  ff159c704400              CALL dword ptr [PTR_LeaveCriticalSection_0044709c]  ; PTR_LeaveCriticalSection_0044709c
0042376f  c3                        RET
LAB_00423770:
00423770  e8eb940100                CALL FUN_0043cc60  ; FUN_0043cc60
00423775  85c0                      TEST EAX,EAX
00423777  7527                      JNZ LAB_004237a0
00423779  b801000000                MOV EAX,0x1
0042377e  2b0584d74400              SUB EAX,dword ptr [DAT_0044d784]  ; DAT_0044d784
00423784  2501000080                AND EAX,0x80000001
00423789  7905                      JNS LAB_00423790
0042378b  48                        DEC EAX
0042378c  83c8fe                    OR EAX,0xfffffffe
0042378f  40                        INC EAX
LAB_00423790:
00423790  a384d74400                MOV [DAT_0044d784],EAX  ; DAT_0044d784
00423795  e8e68f0100                CALL FUN_0043c780  ; FUN_0043c780
0042379a  85c0                      TEST EAX,EAX
0042379c  75b3                      JNZ LAB_00423751
0042379e  ebba                      JMP LAB_0042375a
LAB_004237a0:
004237a0  33c0                      XOR EAX,EAX
004237a2  eb0c                      JMP LAB_004237b0
LAB_004237b0:
004237b0  8a8850834500              MOV CL,byte ptr [EAX + DAT_00458350]  ; DAT_00458350, DAT_00458351
004237b6  8888b0274500              MOV byte ptr [EAX + DAT_004527b0],CL  ; DAT_004527b0, DAT_004527b1
004237bc  83c001                    ADD EAX,0x1
004237bf  84c9                      TEST CL,CL
004237c1  75ed                      JNZ LAB_004237b0
LAB_004237c3:
004237c3  e8488f0100                CALL FUN_0043c710  ; FUN_0043c710
LAB_004237c8:
004237c8  68a4544500                PUSH DAT_004554a4  ; DAT_004554a4
004237cd  ff159c704400              CALL dword ptr [PTR_LeaveCriticalSection_0044709c]  ; PTR_LeaveCriticalSection_0044709c
004237d3  c3                        RET
