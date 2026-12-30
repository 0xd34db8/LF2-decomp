; Function: render_hud_status (FUN_0041b130)
; Entry: 0x0041b130
; Size: 598 bytes

FUN_0041b130:
0041b130  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0041b134  85c0                      TEST EAX,EAX
0041b136  7524                      JNZ LAB_0041b15c
0041b138  a1cc904400                MOV EAX,[s_VS_mode_004490cc]  ; s_VS_mode_004490cc, str="VS mode "
0041b13d  8b0dd0904400              MOV ECX,dword ptr [s_ode_004490cc+4]  ; s_ode_004490cc+4, str="ode "
0041b143  8a15d4904400              MOV DL,byte ptr [s__004490cc+8]  ; s__004490cc+8
0041b149  a3380c4500                MOV [DAT_00450c38],EAX  ; DAT_00450c38
0041b14e  890d3c0c4500              MOV dword ptr [DAT_00450c3c],ECX  ; DAT_00450c3c
0041b154  8815400c4500              MOV byte ptr [DAT_00450c40],DL  ; DAT_00450c40
0041b15a  eb75                      JMP LAB_0041b1d1
LAB_0041b15c:
0041b15c  83f801                    CMP EAX,0x1
0041b15f  0f85aa000000              JNZ LAB_0041b20f
0041b165  a1c0904400                MOV EAX,[s_Stage_mode_004490c0]  ; s_Stage_mode_004490c0, str="Stage mode "
0041b16a  8b0dc4904400              MOV ECX,dword ptr [s_e_mode_004490c0+4]  ; s_e_mode_004490c0+4, str="e mode "
0041b170  8b15c8904400              MOV EDX,dword ptr [s_de_004490c0+8]  ; s_de_004490c0+8, str="de "
0041b176  a3380c4500                MOV [DAT_00450c38],EAX  ; DAT_00450c38
0041b17b  890d3c0c4500              MOV dword ptr [DAT_00450c3c],ECX  ; DAT_00450c3c
0041b181  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0041b187  8915400c4500              MOV dword ptr [DAT_00450c40],EDX  ; DAT_00450c40
0041b18d  b867666666                MOV EAX,0x66666667
0041b192  f7e9                      IMUL ECX
0041b194  c1fa02                    SAR EDX,0x2
0041b197  8bc2                      MOV EAX,EDX
0041b199  c1e81f                    SHR EAX,0x1f
0041b19c  03c2                      ADD EAX,EDX
0041b19e  83f805                    CMP EAX,0x5
0041b1a1  752e                      JNZ LAB_0041b1d1
0041b1a3  8b0db0904400              MOV ECX,dword ptr [s_Survival_Stage_004490b0]  ; s_Survival_Stage_004490b0, str="Survival Stage "
0041b1a9  8b15b4904400              MOV EDX,dword ptr [s_ival_Stage_004490b0+4]  ; s_ival_Stage_004490b0+4, str="ival Stage "
0041b1af  a1b8904400                MOV EAX,[s_Stage_004490b0+8]  ; s_Stage_004490b0+8, str=" Stage "
0041b1b4  890d380c4500              MOV dword ptr [DAT_00450c38],ECX  ; DAT_00450c38
0041b1ba  8b0dbc904400              MOV ECX,dword ptr [s_ge_004490b0+0xc]  ; s_ge_004490b0+0xc, str="ge "
0041b1c0  890d440c4500              MOV dword ptr [DAT_00450c44],ECX  ; DAT_00450c44
LAB_0041b1c6:
0041b1c6  a3400c4500                MOV [DAT_00450c40],EAX  ; DAT_00450c40
0041b1cb  89153c0c4500              MOV dword ptr [DAT_00450c3c],EDX  ; DAT_00450c3c
LAB_0041b1d1:
0041b1d1  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
0041b1d6  85c0                      TEST EAX,EAX
0041b1d8  0f8598000000              JNZ LAB_0041b276
0041b1de  b8380c4500                MOV EAX,DAT_00450c38  ; DAT_00450c38
0041b1e3  83c0ff                    ADD EAX,-0x1
LAB_0041b1e6:
0041b1e6  8a4801                    MOV CL,byte ptr [EAX + 0x1]  ; DAT_00450c38, DAT_00450c38+1
0041b1e9  83c001                    ADD EAX,0x1
0041b1ec  84c9                      TEST CL,CL
0041b1ee  75f6                      JNZ LAB_0041b1e6
0041b1f0  8b15a4904400              MOV EDX,dword ptr [s_(Difficult)_004490a4]  ; s_(Difficult)_004490a4, str="(Difficult)"
0041b1f6  8b0da8904400              MOV ECX,dword ptr [s_ficult)_004490a4+4]  ; s_ficult)_004490a4+4, str="ficult)"
0041b1fc  8910                      MOV dword ptr [EAX],EDX  ; DAT_00450c38+1, DAT_00450c38
0041b1fe  8b15ac904400              MOV EDX,dword ptr [s_lt)_004490a4+8]  ; s_lt)_004490a4+8, str="lt)"
0041b204  894804                    MOV dword ptr [EAX + 0x4],ECX  ; DAT_00450c3c+1, DAT_00450c3c
0041b207  895008                    MOV dword ptr [EAX + 0x8],EDX  ; DAT_00450c40+1, DAT_00450c40
0041b20a  e9fa000000                JMP LAB_0041b309
LAB_0041b20f:
0041b20f  83f802                    CMP EAX,0x2
0041b212  7518                      JNZ LAB_0041b22c
0041b214  a19c904400                MOV EAX,[DAT_0044909c]  ; DAT_0044909c, str="1 on 1 "
0041b219  8b0da0904400              MOV ECX,dword ptr [DAT_004490a0]  ; DAT_004490a0, str=" 1 "
0041b21f  a3380c4500                MOV [DAT_00450c38],EAX  ; DAT_00450c38
0041b224  890d3c0c4500              MOV dword ptr [DAT_00450c3c],ECX  ; DAT_00450c3c
0041b22a  eba5                      JMP LAB_0041b1d1
LAB_0041b22c:
0041b22c  83f803                    CMP EAX,0x3
0041b22f  7518                      JNZ LAB_0041b249
0041b231  8b1594904400              MOV EDX,dword ptr [DAT_00449094]  ; DAT_00449094, str="2 on 2 "
0041b237  a198904400                MOV EAX,[DAT_00449098]  ; DAT_00449098, str=" 2 "
0041b23c  8915380c4500              MOV dword ptr [DAT_00450c38],EDX  ; DAT_00450c38
0041b242  a33c0c4500                MOV [DAT_00450c3c],EAX  ; DAT_00450c3c
0041b247  eb88                      JMP LAB_0041b1d1
LAB_0041b249:
0041b249  83f804                    CMP EAX,0x4
0041b24c  7583                      JNZ LAB_0041b1d1
0041b24e  8b0d84904400              MOV ECX,dword ptr [s_Battle_mode_00449084]  ; s_Battle_mode_00449084, str="Battle mode "
0041b254  8b1588904400              MOV EDX,dword ptr [s_le_mode_00449084+4]  ; s_le_mode_00449084+4, str="le mode "
0041b25a  a18c904400                MOV EAX,[s_ode_00449084+8]  ; s_ode_00449084+8, str="ode "
0041b25f  890d380c4500              MOV dword ptr [DAT_00450c38],ECX  ; DAT_00450c38
0041b265  8a0d90904400              MOV CL,byte ptr [s__00449084+0xc]  ; s__00449084+0xc
0041b26b  880d440c4500              MOV byte ptr [DAT_00450c44],CL  ; DAT_00450c44
0041b271  e950ffffff                JMP LAB_0041b1c6
LAB_0041b276:
0041b276  83f801                    CMP EAX,0x1
0041b279  7528                      JNZ LAB_0041b2a3
0041b27b  b8380c4500                MOV EAX,DAT_00450c38  ; DAT_00450c38
0041b280  83c0ff                    ADD EAX,-0x1
LAB_0041b283:
0041b283  8a4801                    MOV CL,byte ptr [EAX + 0x1]  ; DAT_00450c38, DAT_00450c38+1
0041b286  83c001                    ADD EAX,0x1
0041b289  84c9                      TEST CL,CL
0041b28b  75f6                      JNZ LAB_0041b283
0041b28d  8b0d78904400              MOV ECX,dword ptr [s_(Normal)_00449078]  ; s_(Normal)_00449078, str="(Normal)"
0041b293  8b157c904400              MOV EDX,dword ptr [s_mal)_00449078+4]  ; s_mal)_00449078+4, str="mal)"
0041b299  8908                      MOV dword ptr [EAX],ECX  ; DAT_00450c38+1
0041b29b  8a0d80904400              MOV CL,byte ptr [s__00449078+8]  ; s__00449078+8
0041b2a1  eb60                      JMP LAB_0041b303
LAB_0041b2a3:
0041b2a3  83f802                    CMP EAX,0x2
0041b2a6  7530                      JNZ LAB_0041b2d8
0041b2a8  b8380c4500                MOV EAX,DAT_00450c38  ; DAT_00450c38
0041b2ad  83c0ff                    ADD EAX,-0x1
LAB_0041b2b0:
0041b2b0  8a4801                    MOV CL,byte ptr [EAX + 0x1]  ; DAT_00450c38, DAT_00450c38+1
0041b2b3  83c001                    ADD EAX,0x1
0041b2b6  84c9                      TEST CL,CL
0041b2b8  75f6                      JNZ LAB_0041b2b0
0041b2ba  8b1570904400              MOV EDX,dword ptr [DAT_00449070]  ; DAT_00449070, str="(Easy)"
0041b2c0  668b0d74904400            MOV CX,word ptr [DAT_00449074]  ; DAT_00449074, str="y)"
0041b2c7  8910                      MOV dword ptr [EAX],EDX  ; DAT_00450c38+1
0041b2c9  8a1576904400              MOV DL,byte ptr [DAT_00449076]  ; DAT_00449076
0041b2cf  66894804                  MOV word ptr [EAX + 0x4],CX  ; DAT_00450c3c+1
0041b2d3  885006                    MOV byte ptr [EAX + 0x6],DL  ; DAT_00450c3c+3
0041b2d6  eb31                      JMP LAB_0041b309
LAB_0041b2d8:
0041b2d8  83f8ff                    CMP EAX,-0x1
0041b2db  752c                      JNZ LAB_0041b309
0041b2dd  b8380c4500                MOV EAX,DAT_00450c38  ; DAT_00450c38
0041b2e2  83c0ff                    ADD EAX,-0x1
LAB_0041b2e5:
0041b2e5  8a4801                    MOV CL,byte ptr [EAX + 0x1]  ; DAT_00450c38, DAT_00450c38+1
0041b2e8  83c001                    ADD EAX,0x1
0041b2eb  84c9                      TEST CL,CL
0041b2ed  75f6                      JNZ LAB_0041b2e5
0041b2ef  8b0d64904400              MOV ECX,dword ptr [DAT_00449064]  ; DAT_00449064, str="(CRAZY!)"
0041b2f5  8b1568904400              MOV EDX,dword ptr [DAT_00449068]  ; DAT_00449068, str="ZY!)"
0041b2fb  8908                      MOV dword ptr [EAX],ECX  ; DAT_00450c38+1
0041b2fd  8a0d6c904400              MOV CL,byte ptr [DAT_0044906c]  ; DAT_0044906c
LAB_0041b303:
0041b303  895004                    MOV dword ptr [EAX + 0x4],EDX  ; DAT_00450c3c+1
0041b306  884808                    MOV byte ptr [EAX + 0x8],CL  ; DAT_00450c40+1
LAB_0041b309:
0041b309  837c240800                CMP dword ptr [ESP + Stack[0x8]],0x0
0041b30e  b8380c4500                MOV EAX,DAT_00450c38  ; DAT_00450c38
0041b313  8d5001                    LEA EDX,[EAX + 0x1]  ; DAT_00450c38+1
0041b316  7538                      JNZ LAB_0041b350
LAB_0041b318:
0041b318  8a08                      MOV CL,byte ptr [EAX]  ; DAT_00450c38, DAT_00450c38+1
0041b31a  83c001                    ADD EAX,0x1
0041b31d  84c9                      TEST CL,CL
0041b31f  75f7                      JNZ LAB_0041b318
0041b321  6a00                      PUSH 0x0
0041b323  6a00                      PUSH 0x0
0041b325  2bc2                      SUB EAX,EDX
0041b327  6a04                      PUSH 0x4
0041b329  8d14c500000000            LEA EDX,[EAX*0x8 + 0x0]
0041b330  6a40                      PUSH 0x40
0041b332  b816030000                MOV EAX,0x316
0041b337  6813020000                PUSH 0x213
0041b33c  2bc2                      SUB EAX,EDX
0041b33e  50                        PUSH EAX
0041b33f  68380c4500                PUSH DAT_00450c38  ; DAT_00450c38
0041b344  e827870000                CALL FUN_00423a70  ; FUN_00423a70
0041b349  83c41c                    ADD ESP,0x1c
0041b34c  c20800                    RET 0x8
LAB_0041b350:
0041b350  8a08                      MOV CL,byte ptr [EAX]  ; DAT_00450c38, DAT_00450c38+1
0041b352  83c001                    ADD EAX,0x1
0041b355  84c9                      TEST CL,CL
0041b357  75f7                      JNZ LAB_0041b350
0041b359  6a00                      PUSH 0x0
0041b35b  6a00                      PUSH 0x0
0041b35d  2bc2                      SUB EAX,EDX
0041b35f  6a04                      PUSH 0x4
0041b361  6a40                      PUSH 0x40
0041b363  8d0cc500000000            LEA ECX,[EAX*0x8 + 0x0]
0041b36a  ba16030000                MOV EDX,0x316
0041b36f  68fe010000                PUSH 0x1fe
0041b374  2bd1                      SUB EDX,ECX
0041b376  52                        PUSH EDX
0041b377  68380c4500                PUSH DAT_00450c38  ; DAT_00450c38
0041b37c  e8ef860000                CALL FUN_00423a70  ; FUN_00423a70
0041b381  83c41c                    ADD ESP,0x1c
0041b384  c20800                    RET 0x8
