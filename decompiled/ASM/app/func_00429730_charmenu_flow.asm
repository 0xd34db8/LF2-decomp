; Function: charmenu_flow (FUN_00429730)
; Entry: 0x00429730
; Size: 18823 bytes

FUN_00429730:
00429730  6aff                      PUSH -0x1
00429732  684a614400                PUSH LAB_0044614a
00429737  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0042973d  50                        PUSH EAX
0042973e  81ec840a0000              SUB ESP,0xa84
00429744  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
00429749  33c4                      XOR EAX,ESP
0042974b  898424800a0000            MOV dword ptr [ESP + local_10],EAX
00429752  53                        PUSH EBX
00429753  55                        PUSH EBP
00429754  56                        PUSH ESI
00429755  57                        PUSH EDI
00429756  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0042975b  33c4                      XOR EAX,ESP
0042975d  50                        PUSH EAX
0042975e  8d8424980a0000            LEA EAX,[ESP + 0xa98]
00429765  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0042976b  833dcc1245000a            CMP dword ptr [DAT_004512cc],0xa  ; DAT_004512cc
00429772  8b8424a80a0000            MOV EAX,dword ptr [ESP + Stack[0x4]]
00429779  8bac24ac0a0000            MOV EBP,dword ptr [ESP + Stack[0x8]]
00429780  8bf9                      MOV EDI,ECX
00429782  8b8c24b00a0000            MOV ECX,dword ptr [ESP + Stack[0xc]]
00429789  897c2414                  MOV dword ptr [ESP + local_a90],EDI
0042978d  89442424                  MOV dword ptr [ESP + local_a80],EAX
00429791  896c2440                  MOV dword ptr [ESP + local_a64],EBP
00429795  894c241c                  MOV dword ptr [ESP + local_a88],ECX
00429799  7413                      JZ LAB_004297ae
0042979b  837d000a                  CMP dword ptr [EBP],0xa
0042979f  750d                      JNZ LAB_004297ae
004297a1  6844774400                PUSH DAT_00447744  ; DAT_00447744, str="bgm\\main.wma"
004297a6  e87588fdff                CALL FUN_00402020  ; FUN_00402020
004297ab  83c404                    ADD ESP,0x4
LAB_004297ae:
004297ae  8b5500                    MOV EDX,dword ptr [EBP]
004297b1  a1c8124500                MOV EAX,[DAT_004512c8]  ; DAT_004512c8
004297b6  33f6                      XOR ESI,ESI
004297b8  83cbff                    OR EBX,0xffffffff
004297bb  39357cd04400              CMP dword ptr [DAT_0044d07c],ESI  ; DAT_0044d07c
004297c1  8915cc124500              MOV dword ptr [DAT_004512cc],EDX  ; DAT_004512cc
004297c7  89742434                  MOV dword ptr [ESP + local_a70],ESI
004297cb  89742420                  MOV dword ptr [ESP + local_a84],ESI
004297cf  89742438                  MOV dword ptr [ESP + local_a6c],ESI
004297d3  89742428                  MOV dword ptr [ESP + local_a7c],ESI
004297d7  8944243c                  MOV dword ptr [ESP + local_a68],EAX
004297db  8d5601                    LEA EDX,[ESI + 0x1]
004297de  8d4e02                    LEA ECX,[ESI + 0x2]
004297e1  0f8473060000              JZ LAB_00429e5a
004297e7  68501f0000                PUSH 0x1f50
004297ec  e8bbb80100                CALL operator_new  ; operator_new
004297f1  83c404                    ADD ESP,0x4
004297f4  89442418                  MOV dword ptr [ESP + local_a8c],EAX
004297f8  3bc6                      CMP EAX,ESI
004297fa  89b424a00a0000            MOV dword ptr [ESP + local_4],ESI
00429801  7411                      JZ LAB_00429814
00429803  56                        PUSH ESI
00429804  68d09a4400                PUSH s_CHARMENU_00449ad0  ; s_CHARMENU_00449ad0, str="CHARMENU"
00429809  6a40                      PUSH 0x40
0042980b  8bc8                      MOV ECX,EAX
0042980d  e83e560100                CALL FUN_0043ee50  ; FUN_0043ee50
00429812  eb02                      JMP LAB_00429816
LAB_00429814:
00429814  33c0                      XOR EAX,EAX
LAB_00429816:
00429816  68501f0000                PUSH 0x1f50
0042981b  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
00429822  a3c4124500                MOV [DAT_004512c4],EAX  ; DAT_004512c4
00429827  e880b80100                CALL operator_new  ; operator_new
0042982c  83c404                    ADD ESP,0x4
0042982f  89442418                  MOV dword ptr [ESP + local_a8c],EAX
00429833  3bc6                      CMP EAX,ESI
00429835  c78424a00a000001000000    MOV dword ptr [ESP + local_4],0x1
00429840  7411                      JZ LAB_00429853
00429842  56                        PUSH ESI
00429843  68cc9a4400                PUSH DAT_00449acc  ; DAT_00449acc, str="CM1"
00429848  6a40                      PUSH 0x40
0042984a  8bc8                      MOV ECX,EAX
0042984c  e8ff550100                CALL FUN_0043ee50  ; FUN_0043ee50
00429851  eb02                      JMP LAB_00429855
LAB_00429853:
00429853  33c0                      XOR EAX,EAX
LAB_00429855:
00429855  68501f0000                PUSH 0x1f50
0042985a  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
00429861  a3b0124500                MOV [DAT_004512b0],EAX  ; DAT_004512b0
00429866  e841b80100                CALL operator_new  ; operator_new
0042986b  83c404                    ADD ESP,0x4
0042986e  89442418                  MOV dword ptr [ESP + local_a8c],EAX
00429872  3bc6                      CMP EAX,ESI
00429874  c78424a00a000002000000    MOV dword ptr [ESP + local_4],0x2
0042987f  7411                      JZ LAB_00429892
00429881  56                        PUSH ESI
00429882  68c89a4400                PUSH DAT_00449ac8  ; DAT_00449ac8, str="CM2"
00429887  6a40                      PUSH 0x40
00429889  8bc8                      MOV ECX,EAX
0042988b  e8c0550100                CALL FUN_0043ee50  ; FUN_0043ee50
00429890  eb02                      JMP LAB_00429894
LAB_00429892:
00429892  33c0                      XOR EAX,EAX
LAB_00429894:
00429894  68501f0000                PUSH 0x1f50
00429899  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
004298a0  a3b4124500                MOV [DAT_004512b4],EAX  ; DAT_004512b4
004298a5  e802b80100                CALL operator_new  ; operator_new
004298aa  83c404                    ADD ESP,0x4
004298ad  89442418                  MOV dword ptr [ESP + local_a8c],EAX
004298b1  3bc6                      CMP EAX,ESI
004298b3  c78424a00a000003000000    MOV dword ptr [ESP + local_4],0x3
004298be  7411                      JZ LAB_004298d1
004298c0  56                        PUSH ESI
004298c1  68c49a4400                PUSH DAT_00449ac4  ; DAT_00449ac4, str="CM3"
004298c6  6a40                      PUSH 0x40
004298c8  8bc8                      MOV ECX,EAX
004298ca  e881550100                CALL FUN_0043ee50  ; FUN_0043ee50
004298cf  eb02                      JMP LAB_004298d3
LAB_004298d1:
004298d1  33c0                      XOR EAX,EAX
LAB_004298d3:
004298d3  68501f0000                PUSH 0x1f50
004298d8  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
004298df  a3b8124500                MOV [DAT_004512b8],EAX  ; DAT_004512b8
004298e4  e8c3b70100                CALL operator_new  ; operator_new
004298e9  83c404                    ADD ESP,0x4
004298ec  89442418                  MOV dword ptr [ESP + local_a8c],EAX
004298f0  3bc6                      CMP EAX,ESI
004298f2  c78424a00a000004000000    MOV dword ptr [ESP + local_4],0x4
004298fd  7411                      JZ LAB_00429910
004298ff  56                        PUSH ESI
00429900  68c09a4400                PUSH DAT_00449ac0  ; DAT_00449ac0, str="CM4"
00429905  6a40                      PUSH 0x40
00429907  8bc8                      MOV ECX,EAX
00429909  e842550100                CALL FUN_0043ee50  ; FUN_0043ee50
0042990e  eb02                      JMP LAB_00429912
LAB_00429910:
00429910  33c0                      XOR EAX,EAX
LAB_00429912:
00429912  68501f0000                PUSH 0x1f50
00429917  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
0042991e  a3bc124500                MOV [DAT_004512bc],EAX  ; DAT_004512bc
00429923  e884b70100                CALL operator_new  ; operator_new
00429928  83c404                    ADD ESP,0x4
0042992b  89442418                  MOV dword ptr [ESP + local_a8c],EAX
0042992f  3bc6                      CMP EAX,ESI
00429931  c78424a00a000005000000    MOV dword ptr [ESP + local_4],0x5
0042993c  7411                      JZ LAB_0042994f
0042993e  56                        PUSH ESI
0042993f  68bc9a4400                PUSH DAT_00449abc  ; DAT_00449abc, str="CM5"
00429944  6a40                      PUSH 0x40
00429946  8bc8                      MOV ECX,EAX
00429948  e803550100                CALL FUN_0043ee50  ; FUN_0043ee50
0042994d  eb02                      JMP LAB_00429951
LAB_0042994f:
0042994f  33c0                      XOR EAX,EAX
LAB_00429951:
00429951  68501f0000                PUSH 0x1f50
00429956  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
0042995d  a3c0124500                MOV [DAT_004512c0],EAX  ; DAT_004512c0
00429962  e845b70100                CALL operator_new  ; operator_new
00429967  83c404                    ADD ESP,0x4
0042996a  89442418                  MOV dword ptr [ESP + local_a8c],EAX
0042996e  3bc6                      CMP EAX,ESI
00429970  c78424a00a000006000000    MOV dword ptr [ESP + local_4],0x6
0042997b  7411                      JZ LAB_0042998e
0042997d  56                        PUSH ESI
0042997e  68b89a4400                PUSH DAT_00449ab8  ; DAT_00449ab8, str="CMA"
00429983  6a40                      PUSH 0x40
00429985  8bc8                      MOV ECX,EAX
00429987  e8c4540100                CALL FUN_0043ee50  ; FUN_0043ee50
0042998c  eb02                      JMP LAB_00429990
LAB_0042998e:
0042998e  33c0                      XOR EAX,EAX
LAB_00429990:
00429990  68501f0000                PUSH 0x1f50
00429995  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
0042999c  a3ac124500                MOV [DAT_004512ac],EAX  ; DAT_004512ac
004299a1  e806b70100                CALL operator_new  ; operator_new
004299a6  83c404                    ADD ESP,0x4
004299a9  89442418                  MOV dword ptr [ESP + local_a8c],EAX
004299ad  3bc6                      CMP EAX,ESI
004299af  c78424a00a000007000000    MOV dword ptr [ESP + local_4],0x7
004299ba  7411                      JZ LAB_004299cd
004299bc  56                        PUSH ESI
004299bd  68b09a4400                PUSH DAT_00449ab0  ; DAT_00449ab0, str="CMA2"
004299c2  6a40                      PUSH 0x40
004299c4  8bc8                      MOV ECX,EAX
004299c6  e885540100                CALL FUN_0043ee50  ; FUN_0043ee50
004299cb  eb02                      JMP LAB_004299cf
LAB_004299cd:
004299cd  33c0                      XOR EAX,EAX
LAB_004299cf:
004299cf  68501f0000                PUSH 0x1f50
004299d4  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
004299db  a3a8124500                MOV [DAT_004512a8],EAX  ; DAT_004512a8
004299e0  e8c7b60100                CALL operator_new  ; operator_new
004299e5  83c404                    ADD ESP,0x4
004299e8  89442418                  MOV dword ptr [ESP + local_a8c],EAX
004299ec  3bc6                      CMP EAX,ESI
004299ee  c78424a00a000008000000    MOV dword ptr [ESP + local_4],0x8
004299f9  7411                      JZ LAB_00429a0c
004299fb  56                        PUSH ESI
004299fc  68ac9a4400                PUSH DAT_00449aac  ; DAT_00449aac, str="CMC"
00429a01  6a40                      PUSH 0x40
00429a03  8bc8                      MOV ECX,EAX
00429a05  e846540100                CALL FUN_0043ee50  ; FUN_0043ee50
00429a0a  eb02                      JMP LAB_00429a0e
LAB_00429a0c:
00429a0c  33c0                      XOR EAX,EAX
LAB_00429a0e:
00429a0e  68501f0000                PUSH 0x1f50
00429a13  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
00429a1a  a388fd4400                MOV [DAT_0044fd88],EAX  ; DAT_0044fd88
00429a1f  e888b60100                CALL operator_new  ; operator_new
00429a24  83c404                    ADD ESP,0x4
00429a27  89442418                  MOV dword ptr [ESP + local_a8c],EAX
00429a2b  3bc6                      CMP EAX,ESI
00429a2d  c78424a00a000009000000    MOV dword ptr [ESP + local_4],0x9
00429a38  7411                      JZ LAB_00429a4b
00429a3a  56                        PUSH ESI
00429a3b  68a49a4400                PUSH s_RFACE_00449aa4  ; s_RFACE_00449aa4, str="RFACE"
00429a40  6a40                      PUSH 0x40
00429a42  8bc8                      MOV ECX,EAX
00429a44  e807540100                CALL FUN_0043ee50  ; FUN_0043ee50
00429a49  eb02                      JMP LAB_00429a4d
LAB_00429a4b:
00429a4b  33c0                      XOR EAX,EAX
LAB_00429a4d:
00429a4d  68501f0000                PUSH 0x1f50
00429a52  899c24a40a0000            MOV dword ptr [ESP + local_4],EBX
00429a59  a384fd4400                MOV [DAT_0044fd84],EAX  ; DAT_0044fd84
00429a5e  e849b60100                CALL operator_new  ; operator_new
00429a63  83c404                    ADD ESP,0x4
00429a66  89442418                  MOV dword ptr [ESP + local_a8c],EAX
00429a6a  3bc6                      CMP EAX,ESI
00429a6c  c78424a00a00000a000000    MOV dword ptr [ESP + local_4],0xa
00429a77  7411                      JZ LAB_00429a8a
00429a79  56                        PUSH ESI
00429a7a  689c9a4400                PUSH s_SPARK_00449a9c  ; s_SPARK_00449a9c, str="SPARK"
00429a7f  6a40                      PUSH 0x40
00429a81  8bc8                      MOV ECX,EAX
00429a83  e8c8530100                CALL FUN_0043ee50  ; FUN_0043ee50
00429a88  eb02                      JMP LAB_00429a8c
LAB_00429a8a:
00429a8a  33c0                      XOR EAX,EAX
LAB_00429a8c:
00429a8c  a3fcf84400                MOV [DAT_0044f8fc],EAX  ; DAT_0044f8fc
00429a91  893588124500              MOV dword ptr [DAT_00451288],ESI  ; DAT_00451288
00429a97  893568124500              MOV dword ptr [DAT_00451268],ESI  ; DAT_00451268
00429a9d  891d48124500              MOV dword ptr [DAT_00451248],EBX  ; DAT_00451248
00429aa3  89358c124500              MOV dword ptr [DAT_0045128c],ESI  ; DAT_0045128c
00429aa9  89356c124500              MOV dword ptr [DAT_0045126c],ESI  ; DAT_0045126c
00429aaf  891d4c124500              MOV dword ptr [DAT_0045124c],EBX  ; DAT_0045124c
00429ab5  893590124500              MOV dword ptr [DAT_00451290],ESI  ; DAT_00451290
00429abb  893570124500              MOV dword ptr [DAT_00451270],ESI  ; DAT_00451270
00429ac1  891d50124500              MOV dword ptr [DAT_00451250],EBX  ; DAT_00451250
00429ac7  893594124500              MOV dword ptr [DAT_00451294],ESI  ; DAT_00451294
00429acd  893574124500              MOV dword ptr [DAT_00451274],ESI  ; DAT_00451274
00429ad3  891d54124500              MOV dword ptr [DAT_00451254],EBX  ; DAT_00451254
00429ad9  893598124500              MOV dword ptr [DAT_00451298],ESI  ; DAT_00451298
00429adf  893578124500              MOV dword ptr [DAT_00451278],ESI  ; DAT_00451278
00429ae5  891d58124500              MOV dword ptr [DAT_00451258],EBX  ; DAT_00451258
00429aeb  89359c124500              MOV dword ptr [DAT_0045129c],ESI  ; DAT_0045129c
00429af1  89357c124500              MOV dword ptr [DAT_0045127c],ESI  ; DAT_0045127c
00429af7  891d5c124500              MOV dword ptr [DAT_0045125c],EBX  ; DAT_0045125c
00429afd  8935a0124500              MOV dword ptr [DAT_004512a0],ESI  ; DAT_004512a0
00429b03  893580124500              MOV dword ptr [DAT_00451280],ESI  ; DAT_00451280
00429b09  891d60124500              MOV dword ptr [DAT_00451260],EBX  ; DAT_00451260
00429b0f  8935a4124500              MOV dword ptr [DAT_004512a4],ESI  ; DAT_004512a4
00429b15  893584124500              MOV dword ptr [DAT_00451284],ESI  ; DAT_00451284
00429b1b  891d64124500              MOV dword ptr [DAT_00451264],EBX  ; DAT_00451264
00429b21  c7400c14000000            MOV dword ptr [EAX + 0xc],0x14
00429b28  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b2e  b866000000                MOV EAX,0x66
00429b33  894114                    MOV dword ptr [ECX + 0x14],EAX
00429b36  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b3c  89b2e4070000              MOV dword ptr [EDX + 0x7e4],ESI
00429b42  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b48  8981b40f0000              MOV dword ptr [ECX + 0xfb4],EAX
00429b4e  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b54  bf50000000                MOV EDI,0x50
00429b59  89ba84170000              MOV dword ptr [EDX + 0x1784],EDI
00429b5f  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b65  89413c                    MOV dword ptr [ECX + 0x3c],EAX
00429b68  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b6e  b980000000                MOV ECX,0x80
00429b73  898a0c080000              MOV dword ptr [EDX + 0x80c],ECX
00429b79  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b7f  8982dc0f0000              MOV dword ptr [EDX + 0xfdc],EAX
00429b85  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b8b  89baac170000              MOV dword ptr [EDX + 0x17ac],EDI
00429b91  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429b97  bacc000000                MOV EDX,0xcc
00429b9c  895518                    MOV dword ptr [EBP + 0x18],EDX
00429b9f  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429ba5  89b5e8070000              MOV dword ptr [EBP + 0x7e8],ESI
00429bab  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bb1  8985b80f0000              MOV dword ptr [EBP + 0xfb8],EAX
00429bb7  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bbd  89bd88170000              MOV dword ptr [EBP + 0x1788],EDI
00429bc3  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bc9  895540                    MOV dword ptr [EBP + 0x40],EDX
00429bcc  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bd2  898a10080000              MOV dword ptr [EDX + 0x810],ECX
00429bd8  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bde  8982e00f0000              MOV dword ptr [EDX + 0xfe0],EAX
00429be4  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bea  89bab0170000              MOV dword ptr [EDX + 0x17b0],EDI
00429bf0  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429bf6  ba32010000                MOV EDX,0x132
00429bfb  89551c                    MOV dword ptr [EBP + 0x1c],EDX
00429bfe  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c04  89b5ec070000              MOV dword ptr [EBP + 0x7ec],ESI
00429c0a  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c10  8985bc0f0000              MOV dword ptr [EBP + 0xfbc],EAX
00429c16  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c1c  89bd8c170000              MOV dword ptr [EBP + 0x178c],EDI
00429c22  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c28  895544                    MOV dword ptr [EBP + 0x44],EDX
00429c2b  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c31  898a14080000              MOV dword ptr [EDX + 0x814],ECX
00429c37  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c3d  8982e40f0000              MOV dword ptr [EDX + 0xfe4],EAX
00429c43  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c49  899c24a00a0000            MOV dword ptr [ESP + local_4],EBX
00429c50  89357cd04400              MOV dword ptr [DAT_0044d07c],ESI  ; DAT_0044d07c
00429c56  89bab4170000              MOV dword ptr [EDX + 0x17b4],EDI
00429c5c  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c62  ba98010000                MOV EDX,0x198
00429c67  895520                    MOV dword ptr [EBP + 0x20],EDX
00429c6a  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c70  89b5f0070000              MOV dword ptr [EBP + 0x7f0],ESI
00429c76  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c7c  8985c00f0000              MOV dword ptr [EBP + 0xfc0],EAX
00429c82  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c88  89bd90170000              MOV dword ptr [EBP + 0x1790],EDI
00429c8e  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c94  895548                    MOV dword ptr [EBP + 0x48],EDX
00429c97  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429c9d  898a18080000              MOV dword ptr [EDX + 0x818],ECX
00429ca3  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429ca9  8981e80f0000              MOV dword ptr [ECX + 0xfe8],EAX
00429caf  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429cb5  89bab8170000              MOV dword ptr [EDX + 0x17b8],EDI
00429cbb  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429cc1  b83d000000                MOV EAX,0x3d
00429cc6  894128                    MOV dword ptr [ECX + 0x28],EAX
00429cc9  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429ccf  89baf8070000              MOV dword ptr [EDX + 0x7f8],EDI
00429cd5  8b0dfcf84400              MOV ECX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429cdb  8981c80f0000              MOV dword ptr [ECX + 0xfc8],EAX
00429ce1  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429ce7  b930000000                MOV ECX,0x30
00429cec  898a98170000              MOV dword ptr [EDX + 0x1798],ECX
00429cf2  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429cf8  894250                    MOV dword ptr [EDX + 0x50],EAX
00429cfb  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d01  bad0000000                MOV EDX,0xd0
00429d06  899720080000              MOV dword ptr [EDI + 0x820],EDX
00429d0c  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d12  8987f00f0000              MOV dword ptr [EDI + 0xff0],EAX
00429d18  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d1e  898fc0170000              MOV dword ptr [EDI + 0x17c0],ECX
00429d24  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d2a  bf7a000000                MOV EDI,0x7a
00429d2f  897d2c                    MOV dword ptr [EBP + 0x2c],EDI
00429d32  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d38  c785fc07000050000000      MOV dword ptr [EBP + 0x7fc],0x50
00429d42  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d48  8985cc0f0000              MOV dword ptr [EBP + 0xfcc],EAX
00429d4e  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d54  898d9c170000              MOV dword ptr [EBP + 0x179c],ECX
00429d5a  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d60  897d54                    MOV dword ptr [EBP + 0x54],EDI
00429d63  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d69  899724080000              MOV dword ptr [EDI + 0x824],EDX
00429d6f  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d75  8987f40f0000              MOV dword ptr [EDI + 0xff4],EAX
00429d7b  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d81  898fc4170000              MOV dword ptr [EDI + 0x17c4],ECX
00429d87  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d8d  bfb7000000                MOV EDI,0xb7
00429d92  897d30                    MOV dword ptr [EBP + 0x30],EDI
00429d95  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429d9b  c7850008000050000000      MOV dword ptr [EBP + 0x800],0x50
00429da5  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429dab  8985d00f0000              MOV dword ptr [EBP + 0xfd0],EAX
00429db1  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429db7  898da0170000              MOV dword ptr [EBP + 0x17a0],ECX
00429dbd  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429dc3  897d58                    MOV dword ptr [EBP + 0x58],EDI
00429dc6  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429dcc  899728080000              MOV dword ptr [EDI + 0x828],EDX
00429dd2  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429dd8  8987f80f0000              MOV dword ptr [EDI + 0xff8],EAX
00429dde  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429de4  898fc8170000              MOV dword ptr [EDI + 0x17c8],ECX
00429dea  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429df0  bff4000000                MOV EDI,0xf4
00429df5  897d34                    MOV dword ptr [EBP + 0x34],EDI
00429df8  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429dfe  c7850408000050000000      MOV dword ptr [EBP + 0x804],0x50
00429e08  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429e0e  8985d40f0000              MOV dword ptr [EBP + 0xfd4],EAX
00429e14  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429e1a  898da4170000              MOV dword ptr [EBP + 0x17a4],ECX
00429e20  8b2dfcf84400              MOV EBP,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429e26  897d5c                    MOV dword ptr [EBP + 0x5c],EDI
00429e29  8b3dfcf84400              MOV EDI,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429e2f  8b6c2440                  MOV EBP,dword ptr [ESP + local_a64]
00429e33  89972c080000              MOV dword ptr [EDI + 0x82c],EDX
00429e39  8b15fcf84400              MOV EDX,dword ptr [DAT_0044f8fc]  ; DAT_0044f8fc
00429e3f  8b7c2414                  MOV EDI,dword ptr [ESP + local_a90]
00429e43  8982fc0f0000              MOV dword ptr [EDX + 0xffc],EAX
00429e49  a1fcf84400                MOV EAX,[DAT_0044f8fc]  ; DAT_0044f8fc
00429e4e  8d51d1                    LEA EDX,[ECX + -0x2f]
00429e51  8988cc170000              MOV dword ptr [EAX + 0x17cc],ECX
00429e57  8d4a01                    LEA ECX,[EDX + 0x1]
LAB_00429e5a:
00429e5a  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
00429e5e  833805                    CMP dword ptr [EAX],0x5
00429e61  7517                      JNZ LAB_00429e7a
00429e63  39352c0c4500              CMP dword ptr [DAT_00450c2c],ESI  ; DAT_00450c2c
00429e69  750f                      JNZ LAB_00429e7a
00429e6b  89152cd04400              MOV dword ptr [DAT_0044d02c],EDX  ; DAT_0044d02c
00429e71  c745000a000000            MOV dword ptr [EBP],0xa
00429e78  eb26                      JMP LAB_00429ea0
LAB_00429e7a:
00429e7a  8b4500                    MOV EAX,dword ptr [EBP]
00429e7d  3d2c010000                CMP EAX,0x12c
00429e82  7517                      JNZ LAB_00429e9b
00429e84  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
00429e88  8b542424                  MOV EDX,dword ptr [ESP + local_a80]
00429e8c  51                        PUSH ECX
00429e8d  55                        PUSH EBP
00429e8e  52                        PUSH EDX
00429e8f  8bcf                      MOV ECX,EDI
00429e91  e88ad30000                CALL FUN_00437220  ; FUN_00437220
00429e96  e937420000                JMP LAB_0042e0d2
LAB_00429e9b:
00429e9b  83f80a                    CMP EAX,0xa
00429e9e  751c                      JNZ LAB_00429ebc
LAB_00429ea0:
00429ea0  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
00429ea4  8b4c2424                  MOV ECX,dword ptr [ESP + local_a80]
00429ea8  68c8124500                PUSH DAT_004512c8  ; DAT_004512c8
00429ead  50                        PUSH EAX
00429eae  55                        PUSH EBP
00429eaf  51                        PUSH ECX
00429eb0  8bcf                      MOV ECX,EDI
00429eb2  e8597e0000                CALL FUN_00431d10  ; FUN_00431d10
00429eb7  e916420000                JMP LAB_0042e0d2
LAB_00429ebc:
00429ebc  83f814                    CMP EAX,0x14
00429ebf  7c1c                      JL LAB_00429edd
00429ec1  83f832                    CMP EAX,0x32
00429ec4  7f17                      JG LAB_00429edd
00429ec6  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
00429eca  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
00429ece  52                        PUSH EDX
00429ecf  55                        PUSH EBP
00429ed0  50                        PUSH EAX
00429ed1  8bcf                      MOV ECX,EDI
00429ed3  e8d88b0000                CALL FUN_00432ab0  ; FUN_00432ab0
00429ed8  e9f5410000                JMP LAB_0042e0d2
LAB_00429edd:
00429edd  83f878                    CMP EAX,0x78
00429ee0  7c1e                      JL LAB_00429f00
00429ee2  3d96000000                CMP EAX,0x96
00429ee7  7f17                      JG LAB_00429f00
00429ee9  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
00429eed  8b542424                  MOV EDX,dword ptr [ESP + local_a80]
00429ef1  51                        PUSH ECX
00429ef2  55                        PUSH EBP
00429ef3  52                        PUSH EDX
00429ef4  8bcf                      MOV ECX,EDI
00429ef6  e8b5ab0000                CALL FUN_00434ab0  ; FUN_00434ab0
00429efb  e9d2410000                JMP LAB_0042e0d2
LAB_00429f00:
00429f00  83f803                    CMP EAX,0x3
00429f03  0f8597010000              JNZ LAB_0042a0a0
00429f09  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
00429f0d  893588124500              MOV dword ptr [DAT_00451288],ESI  ; DAT_00451288
00429f13  891d48124500              MOV dword ptr [DAT_00451248],EBX  ; DAT_00451248
00429f19  891568124500              MOV dword ptr [DAT_00451268],EDX  ; DAT_00451268
00429f1f  89358c124500              MOV dword ptr [DAT_0045128c],ESI  ; DAT_0045128c
00429f25  891d4c124500              MOV dword ptr [DAT_0045124c],EBX  ; DAT_0045124c
00429f2b  89156c124500              MOV dword ptr [DAT_0045126c],EDX  ; DAT_0045126c
00429f31  893590124500              MOV dword ptr [DAT_00451290],ESI  ; DAT_00451290
00429f37  891d50124500              MOV dword ptr [DAT_00451250],EBX  ; DAT_00451250
00429f3d  891570124500              MOV dword ptr [DAT_00451270],EDX  ; DAT_00451270
00429f43  893594124500              MOV dword ptr [DAT_00451294],ESI  ; DAT_00451294
00429f49  891d54124500              MOV dword ptr [DAT_00451254],EBX  ; DAT_00451254
00429f4f  891574124500              MOV dword ptr [DAT_00451274],EDX  ; DAT_00451274
00429f55  893598124500              MOV dword ptr [DAT_00451298],ESI  ; DAT_00451298
00429f5b  891d58124500              MOV dword ptr [DAT_00451258],EBX  ; DAT_00451258
00429f61  891578124500              MOV dword ptr [DAT_00451278],EDX  ; DAT_00451278
00429f67  89359c124500              MOV dword ptr [DAT_0045129c],ESI  ; DAT_0045129c
00429f6d  891d5c124500              MOV dword ptr [DAT_0045125c],EBX  ; DAT_0045125c
00429f73  89157c124500              MOV dword ptr [DAT_0045127c],EDX  ; DAT_0045127c
00429f79  8935a0124500              MOV dword ptr [DAT_004512a0],ESI  ; DAT_004512a0
00429f7f  891d60124500              MOV dword ptr [DAT_00451260],EBX  ; DAT_00451260
00429f85  891580124500              MOV dword ptr [DAT_00451280],EDX  ; DAT_00451280
00429f8b  8935a4124500              MOV dword ptr [DAT_004512a4],ESI  ; DAT_004512a4
00429f91  891d64124500              MOV dword ptr [DAT_00451264],EBX  ; DAT_00451264
00429f97  891584124500              MOV dword ptr [DAT_00451284],EDX  ; DAT_00451284
00429f9d  3910                      CMP dword ptr [EAX],EDX
00429f9f  752a                      JNZ LAB_00429fcb
00429fa1  8d8794010000              LEA EAX,[EDI + 0x194]
00429fa7  b914000000                MOV ECX,0x14
00429fac  8d642400                  LEA ESP,[ESP]
LAB_00429fb0:
00429fb0  8b10                      MOV EDX,dword ptr [EAX]
00429fb2  c7826403000001000000      MOV dword ptr [EDX + 0x364],0x1
00429fbc  ba01000000                MOV EDX,0x1
00429fc1  83c004                    ADD EAX,0x4
00429fc4  2bca                      SUB ECX,EDX
00429fc6  75e8                      JNZ LAB_00429fb0
00429fc8  8d4a01                    LEA ECX,[EDX + 0x1]
LAB_00429fcb:
00429fcb  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
00429fcf  833804                    CMP dword ptr [EAX],0x4
00429fd2  0f85c0000000              JNZ LAB_0042a098
00429fd8  8b87bc010000              MOV EAX,dword ptr [EDI + 0x1bc]
00429fde  899064030000              MOV dword ptr [EAX + 0x364],EDX
00429fe4  8b8794010000              MOV EAX,dword ptr [EDI + 0x194]
00429fea  899064030000              MOV dword ptr [EAX + 0x364],EDX
00429ff0  8b87c0010000              MOV EAX,dword ptr [EDI + 0x1c0]
00429ff6  899064030000              MOV dword ptr [EAX + 0x364],EDX
00429ffc  8b8798010000              MOV EAX,dword ptr [EDI + 0x198]
0042a002  899064030000              MOV dword ptr [EAX + 0x364],EDX
0042a008  8b87c4010000              MOV EAX,dword ptr [EDI + 0x1c4]
0042a00e  899064030000              MOV dword ptr [EAX + 0x364],EDX
0042a014  8b879c010000              MOV EAX,dword ptr [EDI + 0x19c]
0042a01a  899064030000              MOV dword ptr [EAX + 0x364],EDX
0042a020  8b87c8010000              MOV EAX,dword ptr [EDI + 0x1c8]
0042a026  899064030000              MOV dword ptr [EAX + 0x364],EDX
0042a02c  8b87a0010000              MOV EAX,dword ptr [EDI + 0x1a0]
0042a032  899064030000              MOV dword ptr [EAX + 0x364],EDX
0042a038  8b87cc010000              MOV EAX,dword ptr [EDI + 0x1cc]
0042a03e  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a044  8b87a4010000              MOV EAX,dword ptr [EDI + 0x1a4]
0042a04a  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a050  8b87d0010000              MOV EAX,dword ptr [EDI + 0x1d0]
0042a056  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a05c  8b87a8010000              MOV EAX,dword ptr [EDI + 0x1a8]
0042a062  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a068  8b87d4010000              MOV EAX,dword ptr [EDI + 0x1d4]
0042a06e  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a074  8b87ac010000              MOV EAX,dword ptr [EDI + 0x1ac]
0042a07a  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a080  8b87d8010000              MOV EAX,dword ptr [EDI + 0x1d8]
0042a086  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042a08c  8b87b0010000              MOV EAX,dword ptr [EDI + 0x1b0]
0042a092  898864030000              MOV dword ptr [EAX + 0x364],ECX
LAB_0042a098:
0042a098  8935c8124500              MOV dword ptr [DAT_004512c8],ESI  ; DAT_004512c8
0042a09e  eb0e                      JMP LAB_0042a0ae
LAB_0042a0a0:
0042a0a0  3bc1                      CMP EAX,ECX
0042a0a2  7511                      JNZ LAB_0042a0b5
0042a0a4  c705c812450003000000      MOV dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
LAB_0042a0ae:
0042a0ae  895500                    MOV dword ptr [EBP],EDX
0042a0b1  8974243c                  MOV dword ptr [ESP + local_a68],ESI
LAB_0042a0b5:
0042a0b5  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
0042a0b9  833904                    CMP dword ptr [ECX],0x4
0042a0bc  751c                      JNZ LAB_0042a0da
0042a0be  833dc812450003            CMP dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
0042a0c5  7513                      JNZ LAB_0042a0da
0042a0c7  8b4500                    MOV EAX,dword ptr [EBP]
0042a0ca  3dc8000000                CMP EAX,0xc8
0042a0cf  7d13                      JGE LAB_0042a0e4
0042a0d1  c74500c8000000            MOV dword ptr [EBP],0xc8
0042a0d8  eb11                      JMP LAB_0042a0eb
LAB_0042a0da:
0042a0da  8b4500                    MOV EAX,dword ptr [EBP]
0042a0dd  3dc8000000                CMP EAX,0xc8
0042a0e2  7c30                      JL LAB_0042a114
LAB_0042a0e4:
0042a0e4  3d2c010000                CMP EAX,0x12c
0042a0e9  7d29                      JGE LAB_0042a114
LAB_0042a0eb:
0042a0eb  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042a0ef  6828124500                PUSH DAT_00451228  ; DAT_00451228
0042a0f4  6848124500                PUSH DAT_00451248  ; DAT_00451248
0042a0f9  6888124500                PUSH DAT_00451288  ; DAT_00451288
0042a0fe  68c8124500                PUSH DAT_004512c8  ; DAT_004512c8
0042a103  8bd1                      MOV EDX,ECX
0042a105  52                        PUSH EDX
0042a106  55                        PUSH EBP
0042a107  50                        PUSH EAX
0042a108  8bcf                      MOV ECX,EDI
0042a10a  e831ea0000                CALL FUN_00438b40  ; FUN_00438b40
0042a10f  e9be3f0000                JMP LAB_0042e0d2
LAB_0042a114:
0042a114  a124124500                MOV EAX,[DAT_00451224]  ; DAT_00451224
0042a119  83c001                    ADD EAX,0x1
0042a11c  99                        CDQ
0042a11d  b91e000000                MOV ECX,0x1e
0042a122  f7f9                      IDIV ECX
0042a124  8d8798010000              LEA EAX,[EDI + 0x198]
0042a12a  8d7932                    LEA EDI,[ECX + 0x32]
0042a12d  8d69e3                    LEA EBP,[ECX + -0x1d]
0042a130  891524124500              MOV dword ptr [DAT_00451224],EDX  ; DAT_00451224
0042a136  eb08                      JMP LAB_0042a140
LAB_0042a140:
0042a140  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]
0042a143  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042a149  3bce                      CMP ECX,ESI
0042a14b  7c05                      JL LAB_0042a152
0042a14d  83f904                    CMP ECX,0x4
0042a150  7e06                      JLE LAB_0042a158
LAB_0042a152:
0042a152  89b264030000              MOV dword ptr [EDX + 0x364],ESI
LAB_0042a158:
0042a158  8b10                      MOV EDX,dword ptr [EAX]
0042a15a  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042a160  3bce                      CMP ECX,ESI
0042a162  7c05                      JL LAB_0042a169
0042a164  83f904                    CMP ECX,0x4
0042a167  7e06                      JLE LAB_0042a16f
LAB_0042a169:
0042a169  89b264030000              MOV dword ptr [EDX + 0x364],ESI
LAB_0042a16f:
0042a16f  8b5004                    MOV EDX,dword ptr [EAX + 0x4]
0042a172  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042a178  3bce                      CMP ECX,ESI
0042a17a  7c05                      JL LAB_0042a181
0042a17c  83f904                    CMP ECX,0x4
0042a17f  7e06                      JLE LAB_0042a187
LAB_0042a181:
0042a181  89b264030000              MOV dword ptr [EDX + 0x364],ESI
LAB_0042a187:
0042a187  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0042a18a  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042a190  3bce                      CMP ECX,ESI
0042a192  7c05                      JL LAB_0042a199
0042a194  83f904                    CMP ECX,0x4
0042a197  7e06                      JLE LAB_0042a19f
LAB_0042a199:
0042a199  89b264030000              MOV dword ptr [EDX + 0x364],ESI
LAB_0042a19f:
0042a19f  8b500c                    MOV EDX,dword ptr [EAX + 0xc]
0042a1a2  8b8a64030000              MOV ECX,dword ptr [EDX + 0x364]
0042a1a8  3bce                      CMP ECX,ESI
0042a1aa  7c05                      JL LAB_0042a1b1
0042a1ac  83f904                    CMP ECX,0x4
0042a1af  7e06                      JLE LAB_0042a1b7
LAB_0042a1b1:
0042a1b1  89b264030000              MOV dword ptr [EDX + 0x364],ESI
LAB_0042a1b7:
0042a1b7  83c014                    ADD EAX,0x14
0042a1ba  2bfd                      SUB EDI,EBP
0042a1bc  7582                      JNZ LAB_0042a140
0042a1be  56                        PUSH ESI
0042a1bf  6826020000                PUSH 0x226
0042a1c4  681a030000                PUSH 0x31a
0042a1c9  56                        PUSH ESI
0042a1ca  56                        PUSH ESI
0042a1cb  e890affeff                CALL FUN_00415160  ; FUN_00415160
0042a1d0  8b542438                  MOV EDX,dword ptr [ESP + local_a80]
0042a1d4  8b0dc4124500              MOV ECX,dword ptr [DAT_004512c4]  ; DAT_004512c4
0042a1da  83c414                    ADD ESP,0x14
0042a1dd  52                        PUSH EDX
0042a1de  56                        PUSH ESI
0042a1df  56                        PUSH ESI
0042a1e0  53                        PUSH EBX
0042a1e1  6a21                      PUSH 0x21
0042a1e3  6a28                      PUSH 0x28
0042a1e5  e8264e0100                CALL FUN_0043f010  ; FUN_0043f010
0042a1ea  3935c8124500              CMP dword ptr [DAT_004512c8],ESI  ; DAT_004512c8
0042a1f0  7562                      JNZ LAB_0042a254
0042a1f2  393588124500              CMP dword ptr [DAT_00451288],ESI  ; DAT_00451288
0042a1f8  7504                      JNZ LAB_0042a1fe
0042a1fa  896c2428                  MOV dword ptr [ESP + local_a7c],EBP
LAB_0042a1fe:
0042a1fe  39358c124500              CMP dword ptr [DAT_0045128c],ESI  ; DAT_0045128c
0042a204  7504                      JNZ LAB_0042a20a
0042a206  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
LAB_0042a20a:
0042a20a  393590124500              CMP dword ptr [DAT_00451290],ESI  ; DAT_00451290
0042a210  7504                      JNZ LAB_0042a216
0042a212  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
LAB_0042a216:
0042a216  393594124500              CMP dword ptr [DAT_00451294],ESI  ; DAT_00451294
0042a21c  7504                      JNZ LAB_0042a222
0042a21e  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
LAB_0042a222:
0042a222  393598124500              CMP dword ptr [DAT_00451298],ESI  ; DAT_00451298
0042a228  7504                      JNZ LAB_0042a22e
0042a22a  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
LAB_0042a22e:
0042a22e  39359c124500              CMP dword ptr [DAT_0045129c],ESI  ; DAT_0045129c
0042a234  7504                      JNZ LAB_0042a23a
0042a236  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
LAB_0042a23a:
0042a23a  3935a0124500              CMP dword ptr [DAT_004512a0],ESI  ; DAT_004512a0
0042a240  7504                      JNZ LAB_0042a246
0042a242  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
LAB_0042a246:
0042a246  3935a4124500              CMP dword ptr [DAT_004512a4],ESI  ; DAT_004512a4
0042a24c  750a                      JNZ LAB_0042a258
0042a24e  016c2428                  ADD dword ptr [ESP + local_a7c],EBP
0042a252  eb04                      JMP LAB_0042a258
LAB_0042a254:
0042a254  895c2428                  MOV dword ptr [ESP + local_a7c],EBX
LAB_0042a258:
0042a258  33ed                      XOR EBP,EBP
LAB_0042a25a:
0042a25a  8b04ad88124500            MOV EAX,dword ptr [EBP*0x4 + DAT_00451288]  ; DAT_00451288, DAT_0045128c
0042a261  85c0                      TEST EAX,EAX
0042a263  8bfd                      MOV EDI,EBP
0042a265  0f8e9a000000              JLE LAB_0042a305
0042a26b  83f80b                    CMP EAX,0xb
0042a26e  8bc5                      MOV EAX,EBP
0042a270  99                        CDQ
0042a271  7d50                      JGE LAB_0042a2c3
0042a273  83e203                    AND EDX,0x3
0042a276  03c2                      ADD EAX,EDX
0042a278  8bf0                      MOV ESI,EAX
0042a27a  c1fe02                    SAR ESI,0x2
0042a27d  69f6d4000000              IMUL ESI,ESI,0xd4
0042a283  81e703000080              AND EDI,0x80000003
0042a289  7905                      JNS LAB_0042a290
0042a28b  4f                        DEC EDI
0042a28c  83cffc                    OR EDI,0xfffffffc
0042a28f  47                        INC EDI
LAB_0042a290:
0042a290  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042a296  69ff99000000              IMUL EDI,EDI,0x99
0042a29c  8bcd                      MOV ECX,EBP
0042a29e  6bc90b                    IMUL ECX,ECX,0xb
0042a2a1  8d86db000000              LEA EAX,[ESI + 0xdb]
0042a2a7  50                        PUSH EAX
0042a2a8  8d9fb1000000              LEA EBX,[EDI + 0xb1]
0042a2ae  53                        PUSH EBX
0042a2af  68ffffff00                PUSH 0xffffff
0042a2b4  6a00                      PUSH 0x0
0042a2b6  81c1c0fc4400              ADD ECX,DAT_0044fcc0  ; DAT_0044fcc0
0042a2bc  51                        PUSH ECX  ; DAT_0044fccb
0042a2bd  52                        PUSH EDX
0042a2be  e9ff000000                JMP LAB_0042a3c2
LAB_0042a2c3:
0042a2c3  83e203                    AND EDX,0x3
0042a2c6  03c2                      ADD EAX,EDX
0042a2c8  8bf0                      MOV ESI,EAX
0042a2ca  c1fe02                    SAR ESI,0x2
0042a2cd  69f6d4000000              IMUL ESI,ESI,0xd4
0042a2d3  81e703000080              AND EDI,0x80000003
0042a2d9  7905                      JNS LAB_0042a2e0
0042a2db  4f                        DEC EDI
0042a2dc  83cffc                    OR EDI,0xfffffffc
0042a2df  47                        INC EDI
LAB_0042a2e0:
0042a2e0  69ff99000000              IMUL EDI,EDI,0x99
0042a2e6  8d86db000000              LEA EAX,[ESI + 0xdb]
0042a2ec  50                        PUSH EAX
0042a2ed  8d9fb1000000              LEA EBX,[EDI + 0xb1]
0042a2f3  53                        PUSH EBX
0042a2f4  68ff9b9b00                PUSH 0x9b9bff
0042a2f9  6a00                      PUSH 0x0
0042a2fb  68909a4400                PUSH s_Computer_00449a90  ; s_Computer_00449a90, str="Computer"
0042a300  e9b6000000                JMP LAB_0042a3bb
LAB_0042a305:
0042a305  8bc5                      MOV EAX,EBP
0042a307  99                        CDQ
0042a308  83e203                    AND EDX,0x3
0042a30b  03c2                      ADD EAX,EDX
0042a30d  8bf0                      MOV ESI,EAX
0042a30f  c1fe02                    SAR ESI,0x2
0042a312  69f6d4000000              IMUL ESI,ESI,0xd4
0042a318  833dc812450000            CMP dword ptr [DAT_004512c8],0x0  ; DAT_004512c8
0042a31f  756d                      JNZ LAB_0042a38e
0042a321  81e703000080              AND EDI,0x80000003
0042a327  7905                      JNS LAB_0042a32e
0042a329  4f                        DEC EDI
0042a32a  83cffc                    OR EDI,0xfffffffc
0042a32d  47                        INC EDI
LAB_0042a32e:
0042a32e  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042a333  69ff99000000              IMUL EDI,EDI,0x99
0042a339  f72d24124500              IMUL dword ptr [DAT_00451224]  ; DAT_00451224
0042a33f  8bc2                      MOV EAX,EDX
0042a341  c1e81f                    SHR EAX,0x1f
0042a344  03c2                      ADD EAX,EDX
0042a346  b24c                      MOV DL,0x4c
0042a348  f6ea                      IMUL DL
0042a34a  8ac8                      MOV CL,AL
0042a34c  a024124500                MOV AL,[DAT_00451224]  ; DAT_00451224
0042a351  b21e                      MOV DL,0x1e
0042a353  f6ea                      IMUL DL
0042a355  02c8                      ADD CL,AL
0042a357  8ad1                      MOV DL,CL
0042a359  8d86db000000              LEA EAX,[ESI + 0xdb]
0042a35f  50                        PUSH EAX
0042a360  80c246                    ADD DL,0x46
0042a363  0fb6c2                    MOVZX EAX,DL
0042a366  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042a36c  80c119                    ADD CL,0x19
0042a36f  0d00ff0000                OR EAX,0xff00
0042a374  0fb6c9                    MOVZX ECX,CL
0042a377  8d9fb1000000              LEA EBX,[EDI + 0xb1]
0042a37d  53                        PUSH EBX
0042a37e  c1e008                    SHL EAX,0x8
0042a381  0bc1                      OR EAX,ECX
0042a383  50                        PUSH EAX
0042a384  6a00                      PUSH 0x0
0042a386  68849a4400                PUSH s_Join?_00449a84  ; s_Join?_00449a84, str="   Join?"
0042a38b  52                        PUSH EDX
0042a38c  eb34                      JMP LAB_0042a3c2
LAB_0042a38e:
0042a38e  81e703000080              AND EDI,0x80000003
0042a394  7905                      JNS LAB_0042a39b
0042a396  4f                        DEC EDI
0042a397  83cffc                    OR EDI,0xfffffffc
0042a39a  47                        INC EDI
LAB_0042a39b:
0042a39b  69ff99000000              IMUL EDI,EDI,0x99
0042a3a1  8d86db000000              LEA EAX,[ESI + 0xdb]
0042a3a7  50                        PUSH EAX
0042a3a8  8d9fb1000000              LEA EBX,[EDI + 0xb1]
0042a3ae  53                        PUSH EBX
0042a3af  68ffffff00                PUSH 0xffffff
0042a3b4  6a00                      PUSH 0x0
0042a3b6  68789a4400                PUSH s_----_00449a78  ; s_----_00449a78, str="     ----"
LAB_0042a3bb:
0042a3bb  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042a3c1  51                        PUSH ECX
LAB_0042a3c2:
0042a3c2  e8c96efdff                CALL FUN_00401290  ; FUN_00401290
0042a3c7  83c418                    ADD ESP,0x18
0042a3ca  833cad8812450000          CMP dword ptr [EBP*0x4 + DAT_00451288],0x0  ; DAT_00451288, DAT_0045128c
0042a3d2  0f8540010000              JNZ LAB_0042a518
0042a3d8  833dc812450000            CMP dword ptr [DAT_004512c8],0x0  ; DAT_004512c8
0042a3df  0f8533010000              JNZ LAB_0042a518
0042a3e5  8b0d78d04400              MOV ECX,dword ptr [DAT_0044d078]  ; DAT_0044d078
0042a3eb  81f996000000              CMP ECX,0x96
0042a3f1  7546                      JNZ LAB_0042a439
0042a3f3  8b0d24124500              MOV ECX,dword ptr [DAT_00451224]  ; DAT_00451224
0042a3f9  b867666666                MOV EAX,0x66666667
0042a3fe  f7e9                      IMUL ECX
0042a400  d1fa                      SAR EDX,0x1
0042a402  8bc2                      MOV EAX,EDX
0042a404  c1e81f                    SHR EAX,0x1f
0042a407  03c2                      ADD EAX,EDX
0042a409  8d1480                    LEA EDX,[EAX + EAX*0x4]
0042a40c  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042a410  50                        PUSH EAX
0042a411  6a00                      PUSH 0x0
0042a413  2bca                      SUB ECX,EDX
0042a415  6a00                      PUSH 0x0
0042a417  6aff                      PUSH -0x1
0042a419  83f903                    CMP ECX,0x3
0042a41c  8d4e78                    LEA ECX,[ESI + 0x78]
0042a41f  8d9793000000              LEA EDX,[EDI + 0x93]
0042a425  51                        PUSH ECX
0042a426  52                        PUSH EDX
0042a427  7d08                      JGE LAB_0042a431
0042a429  8b0dac124500              MOV ECX,dword ptr [DAT_004512ac]  ; DAT_004512ac
0042a42f  eb3c                      JMP LAB_0042a46d
LAB_0042a431:
0042a431  8b0da8124500              MOV ECX,dword ptr [DAT_004512a8]  ; DAT_004512a8
0042a437  eb34                      JMP LAB_0042a46d
LAB_0042a439:
0042a439  85c9                      TEST ECX,ECX
0042a43b  7c35                      JL LAB_0042a472
0042a43d  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042a441  50                        PUSH EAX
0042a442  6a00                      PUSH 0x0
0042a444  6a00                      PUSH 0x0
0042a446  6aff                      PUSH -0x1
0042a448  8d567d                    LEA EDX,[ESI + 0x7d]
0042a44b  52                        PUSH EDX
0042a44c  8d87b5000000              LEA EAX,[EDI + 0xb5]
0042a452  50                        PUSH EAX
0042a453  b889888888                MOV EAX,0x88888889
0042a458  f7e9                      IMUL ECX
0042a45a  03d1                      ADD EDX,ECX
0042a45c  c1fa04                    SAR EDX,0x4
0042a45f  8bca                      MOV ECX,EDX
0042a461  c1e91f                    SHR ECX,0x1f
0042a464  03ca                      ADD ECX,EDX
0042a466  8b0c8db0124500            MOV ECX,dword ptr [ECX*0x4 + 0x4512b0]  ; DAT_004512c4
LAB_0042a46d:
0042a46d  e89e4b0100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042a472:
0042a472  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042a476  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042a47d  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
0042a484  7437                      JZ LAB_0042a4bd
0042a486  833cad6812450000          CMP dword ptr [EBP*0x4 + DAT_00451268],0x0  ; DAT_00451268, DAT_0045126c
0042a48e  7520                      JNZ LAB_0042a4b0
0042a490  833d74d0440000            CMP dword ptr [DAT_0044d074],0x0  ; DAT_0044d074
0042a497  7517                      JNZ LAB_0042a4b0
0042a499  6a00                      PUSH 0x0
0042a49b  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0042a4a0  c704ad8812450001000000    MOV dword ptr [EBP*0x4 + 0x451288],0x1  ; DAT_0045128c
0042a4ab  e88075fdff                CALL FUN_00401a30  ; FUN_00401a30
LAB_0042a4b0:
0042a4b0  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + DAT_00451268],0x1  ; DAT_00451268, DAT_0045126c
0042a4bb  eb5b                      JMP LAB_0042a518
LAB_0042a4bd:
0042a4bd  80b8d200000000            CMP byte ptr [EAX + 0xd2],0x0
0042a4c4  7447                      JZ LAB_0042a50d
0042a4c6  837c242808                CMP dword ptr [ESP + local_a7c],0x8
0042a4cb  7540                      JNZ LAB_0042a50d
0042a4cd  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042a4d5  7529                      JNZ LAB_0042a500
0042a4d7  6a00                      PUSH 0x0
0042a4d9  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042a4de  e84d75fdff                CALL FUN_00401a30  ; FUN_00401a30
0042a4e3  8b442440                  MOV EAX,dword ptr [ESP + local_a64]
0042a4e7  8b4c2414                  MOV ECX,dword ptr [ESP + local_a90]
0042a4eb  c7000a000000              MOV dword ptr [EAX],0xa
0042a4f1  c7058075450000000000      MOV dword ptr [DAT_00457580],0x0  ; DAT_00457580
0042a4fb  e870770000                CALL FUN_00431c70  ; FUN_00431c70
LAB_0042a500:
0042a500  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a50b  eb0b                      JMP LAB_0042a518
LAB_0042a50d:
0042a50d  c704ad6812450000000000    MOV dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
LAB_0042a518:
0042a518  833cad8812450001          CMP dword ptr [EBP*0x4 + DAT_00451288],0x1  ; DAT_00451288, DAT_0045128c
0042a520  0f8573030000              JNZ LAB_0042a899
0042a526  833cad4812450000          CMP dword ptr [EBP*0x4 + 0x451248],0x0  ; DAT_0045124c
0042a52e  0f8c97000000              JL LAB_0042a5cb
0042a534  8b4c2424                  MOV ECX,dword ptr [ESP + local_a80]
0042a538  51                        PUSH ECX
0042a539  8b4c2418                  MOV ECX,dword ptr [ESP + local_a90]
0042a53d  6a00                      PUSH 0x0
0042a53f  6a00                      PUSH 0x0
0042a541  6aff                      PUSH -0x1
0042a543  8d565e                    LEA EDX,[ESI + 0x5e]
0042a546  52                        PUSH EDX
0042a547  8b94a994010000            MOV EDX,dword ptr [ECX + EBP*0x4 + 0x194]
0042a54e  8d8793000000              LEA EAX,[EDI + 0x93]
0042a554  50                        PUSH EAX
0042a555  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042a55b  8b88fc060000              MOV ECX,dword ptr [EAX + 0x6fc]
0042a561  e8aa4a0100                CALL FUN_0043f010  ; FUN_0043f010
0042a566  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042a56c  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042a571  f7eb                      IMUL EBX
0042a573  8bc2                      MOV EAX,EDX
0042a575  c1e81f                    SHR EAX,0x1f
0042a578  03c2                      ADD EAX,EDX
0042a57a  b14c                      MOV CL,0x4c
0042a57c  f6e9                      IMUL CL
0042a57e  8ac8                      MOV CL,AL
0042a580  b21e                      MOV DL,0x1e
0042a582  8ac3                      MOV AL,BL
0042a584  f6ea                      IMUL DL
0042a586  02c8                      ADD CL,AL
0042a588  8ad1                      MOV DL,CL
0042a58a  8d86f1000000              LEA EAX,[ESI + 0xf1]
0042a590  50                        PUSH EAX
0042a591  8d87b1000000              LEA EAX,[EDI + 0xb1]
0042a597  50                        PUSH EAX
0042a598  80c246                    ADD DL,0x46
0042a59b  0fb6c2                    MOVZX EAX,DL
0042a59e  8b54241c                  MOV EDX,dword ptr [ESP + local_a90]
0042a5a2  80c119                    ADD CL,0x19
0042a5a5  0d00ff0000                OR EAX,0xff00
0042a5aa  0fb6c9                    MOVZX ECX,CL
0042a5ad  c1e008                    SHL EAX,0x8
0042a5b0  0bc1                      OR EAX,ECX
0042a5b2  50                        PUSH EAX
0042a5b3  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042a5ba  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042a5c0  6a00                      PUSH 0x0
0042a5c2  81c124530200              ADD ECX,0x25324
0042a5c8  51                        PUSH ECX
0042a5c9  eb6c                      JMP LAB_0042a637
LAB_0042a5cb:
0042a5cb  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042a5cf  50                        PUSH EAX
0042a5d0  6a00                      PUSH 0x0
0042a5d2  6a00                      PUSH 0x0
0042a5d4  6aff                      PUSH -0x1
0042a5d6  8d4e5e                    LEA ECX,[ESI + 0x5e]
0042a5d9  51                        PUSH ECX
0042a5da  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
0042a5e0  8d9793000000              LEA EDX,[EDI + 0x93]
0042a5e6  52                        PUSH EDX
0042a5e7  e8244a0100                CALL FUN_0043f010  ; FUN_0043f010
0042a5ec  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042a5f1  f72d24124500              IMUL dword ptr [DAT_00451224]  ; DAT_00451224
0042a5f7  8bc2                      MOV EAX,EDX
0042a5f9  c1e81f                    SHR EAX,0x1f
0042a5fc  03c2                      ADD EAX,EDX
0042a5fe  b14c                      MOV CL,0x4c
0042a600  f6e9                      IMUL CL
0042a602  8ac8                      MOV CL,AL
0042a604  a024124500                MOV AL,[DAT_00451224]  ; DAT_00451224
0042a609  b21e                      MOV DL,0x1e
0042a60b  f6ea                      IMUL DL
0042a60d  02c8                      ADD CL,AL
0042a60f  8ad1                      MOV DL,CL
0042a611  8d86f1000000              LEA EAX,[ESI + 0xf1]
0042a617  50                        PUSH EAX
0042a618  80c246                    ADD DL,0x46
0042a61b  0fb6c2                    MOVZX EAX,DL
0042a61e  80c119                    ADD CL,0x19
0042a621  0d00ff0000                OR EAX,0xff00
0042a626  0fb6c9                    MOVZX ECX,CL
0042a629  53                        PUSH EBX
0042a62a  c1e008                    SHL EAX,0x8
0042a62d  0bc1                      OR EAX,ECX
0042a62f  50                        PUSH EAX
0042a630  6a00                      PUSH 0x0
0042a632  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
LAB_0042a637:
0042a637  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042a63d  52                        PUSH EDX
0042a63e  e84d6cfdff                CALL FUN_00401290  ; FUN_00401290
0042a643  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042a647  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0042a64e  83c418                    ADD ESP,0x18
0042a651  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
0042a658  0f84ab000000              JZ LAB_0042a709
0042a65e  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042a666  7576                      JNZ LAB_0042a6de
0042a668  eb06                      JMP LAB_0042a670
LAB_0042a670:
0042a670  8304ad4812450001          ADD dword ptr [EBP*0x4 + 0x451248],0x1  ; DAT_0045124c
0042a678  8b0cad48124500            MOV ECX,dword ptr [EBP*0x4 + 0x451248]  ; DAT_0045124c
0042a67f  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0042a685  3b888023d804              CMP ECX,dword ptr [EAX + 0x4d82380]
0042a68b  7d61                      JGE LAB_0042a6ee
0042a68d  83f9ff                    CMP ECX,-0x1
0042a690  744c                      JZ LAB_0042a6de
0042a692  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
0042a695  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042a69c  75d2                      JNZ LAB_0042a670
0042a69e  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
0042a6a4  b867666666                MOV EAX,0x66666667
0042a6a9  f7ea                      IMUL EDX
0042a6ab  c1fa02                    SAR EDX,0x2
0042a6ae  8bc2                      MOV EAX,EDX
0042a6b0  c1e81f                    SHR EAX,0x1f
0042a6b3  03c2                      ADD EAX,EDX
0042a6b5  83f805                    CMP EAX,0x5
0042a6b8  7405                      JZ LAB_0042a6bf
0042a6ba  83f803                    CMP EAX,0x3
0042a6bd  7509                      JNZ LAB_0042a6c8
LAB_0042a6bf:
0042a6bf  833d2884450001            CMP dword ptr [DAT_00458428],0x1  ; DAT_00458428
0042a6c6  75a8                      JNZ LAB_0042a670
LAB_0042a6c8:
0042a6c8  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0042a6ce  8b94ab94010000            MOV EDX,dword ptr [EBX + EBP*0x4 + 0x194]
0042a6d5  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
0042a6d8  898268030000              MOV dword ptr [EDX + 0x368],EAX
LAB_0042a6de:
0042a6de  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a6e9  e9ab010000                JMP LAB_0042a899
LAB_0042a6ee:
0042a6ee  c704ad48124500ffffffff    MOV dword ptr [EBP*0x4 + 0x451248],0xffffffff  ; DAT_0045124c
0042a6f9  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a704  e990010000                JMP LAB_0042a899
LAB_0042a709:
0042a709  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
0042a710  0f84d0000000              JZ LAB_0042a7e6
0042a716  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042a71e  0f85b2000000              JNZ LAB_0042a7d6
0042a724  83c8ff                    OR EAX,0xffffffff
0042a727  0104ad48124500            ADD dword ptr [EBP*0x4 + 0x451248],EAX  ; DAT_0045124c
0042a72e  3904ad48124500            CMP dword ptr [EBP*0x4 + 0x451248],EAX  ; DAT_0045124c
0042a735  0f849b000000              JZ LAB_0042a7d6
LAB_0042a73b:
0042a73b  7d16                      JGE LAB_0042a753
0042a73d  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042a743  8b918023d804              MOV EDX,dword ptr [ECX + 0x4d82380]
0042a749  83ea01                    SUB EDX,0x1
0042a74c  8914ad48124500            MOV dword ptr [EBP*0x4 + 0x451248],EDX  ; DAT_0045124c
LAB_0042a753:
0042a753  8b04ad48124500            MOV EAX,dword ptr [EBP*0x4 + 0x451248]  ; DAT_0045124c
0042a75a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042a760  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0042a763  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042a76a  752a                      JNZ LAB_0042a796
0042a76c  8b88f4060000              MOV ECX,dword ptr [EAX + 0x6f4]
0042a772  b867666666                MOV EAX,0x66666667
0042a777  f7e9                      IMUL ECX
0042a779  c1fa02                    SAR EDX,0x2
0042a77c  8bc2                      MOV EAX,EDX
0042a77e  c1e81f                    SHR EAX,0x1f
0042a781  03c2                      ADD EAX,EDX
0042a783  83f805                    CMP EAX,0x5
0042a786  7405                      JZ LAB_0042a78d
0042a788  83f803                    CMP EAX,0x3
0042a78b  752c                      JNZ LAB_0042a7b9
LAB_0042a78d:
0042a78d  833d2884450001            CMP dword ptr [DAT_00458428],0x1  ; DAT_00458428
0042a794  7423                      JZ LAB_0042a7b9
LAB_0042a796:
0042a796  83c8ff                    OR EAX,0xffffffff
0042a799  0104ad48124500            ADD dword ptr [EBP*0x4 + 0x451248],EAX  ; DAT_0045124c
0042a7a0  3904ad48124500            CMP dword ptr [EBP*0x4 + 0x451248],EAX  ; DAT_0045124c
0042a7a7  7592                      JNZ LAB_0042a73b
0042a7a9  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a7b4  e9e0000000                JMP LAB_0042a899
LAB_0042a7b9:
0042a7b9  8b14ad48124500            MOV EDX,dword ptr [EBP*0x4 + 0x451248]  ; DAT_0045124c
0042a7c0  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0042a7c6  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0042a7cd  8b1490                    MOV EDX,dword ptr [EAX + EDX*0x4]
0042a7d0  899168030000              MOV dword ptr [ECX + 0x368],EDX
LAB_0042a7d6:
0042a7d6  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a7e1  e9b3000000                JMP LAB_0042a899
LAB_0042a7e6:
0042a7e6  80b8cd00000000            CMP byte ptr [EAX + 0xcd],0x0
0042a7ed  7425                      JZ LAB_0042a814
0042a7ef  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042a7f7  750b                      JNZ LAB_0042a804
0042a7f9  c704ad48124500ffffffff    MOV dword ptr [EBP*0x4 + 0x451248],0xffffffff  ; DAT_0045124c
LAB_0042a804:
0042a804  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a80f  e985000000                JMP LAB_0042a899
LAB_0042a814:
0042a814  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
0042a81b  743a                      JZ LAB_0042a857
0042a81d  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042a825  7523                      JNZ LAB_0042a84a
0042a827  6a00                      PUSH 0x0
0042a829  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0042a82e  e8fd71fdff                CALL FUN_00401a30  ; FUN_00401a30
0042a833  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
0042a837  8b08                      MOV ECX,dword ptr [EAX]
0042a839  83e901                    SUB ECX,0x1
0042a83c  f7d9                      NEG ECX
0042a83e  1bc9                      SBB ECX,ECX
0042a840  83c103                    ADD ECX,0x3
0042a843  890cad88124500            MOV dword ptr [EBP*0x4 + 0x451288],ECX  ; DAT_0045128c
LAB_0042a84a:
0042a84a  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a855  eb42                      JMP LAB_0042a899
LAB_0042a857:
0042a857  80b8d200000000            CMP byte ptr [EAX + 0xd2],0x0
0042a85e  742e                      JZ LAB_0042a88e
0042a860  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042a868  7517                      JNZ LAB_0042a881
0042a86a  6a00                      PUSH 0x0
0042a86c  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042a871  e8ba71fdff                CALL FUN_00401a30  ; FUN_00401a30
0042a876  c704ad8812450000000000    MOV dword ptr [EBP*0x4 + 0x451288],0x0  ; DAT_0045128c
LAB_0042a881:
0042a881  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042a88c  eb0b                      JMP LAB_0042a899
LAB_0042a88e:
0042a88e  c704ad6812450000000000    MOV dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
LAB_0042a899:
0042a899  833cad8812450002          CMP dword ptr [EBP*0x4 + DAT_00451288],0x2  ; DAT_00451288, DAT_0045128c
0042a8a1  0f85de060000              JNZ LAB_0042af85
0042a8a7  b903000000                MOV ECX,0x3
0042a8ac  33d2                      XOR EDX,EDX
0042a8ae  33c0                      XOR EAX,EAX
0042a8b0  390d88124500              CMP dword ptr [DAT_00451288],ECX  ; DAT_00451288
0042a8b6  7503                      JNZ LAB_0042a8bb
0042a8b8  8d4201                    LEA EAX,[EDX + 0x1]
LAB_0042a8bb:
0042a8bb  390d8c124500              CMP dword ptr [DAT_0045128c],ECX  ; DAT_0045128c
0042a8c1  7503                      JNZ LAB_0042a8c6
0042a8c3  83c001                    ADD EAX,0x1
LAB_0042a8c6:
0042a8c6  390d90124500              CMP dword ptr [DAT_00451290],ECX  ; DAT_00451290
0042a8cc  7503                      JNZ LAB_0042a8d1
0042a8ce  83c001                    ADD EAX,0x1
LAB_0042a8d1:
0042a8d1  390d94124500              CMP dword ptr [DAT_00451294],ECX  ; DAT_00451294
0042a8d7  7503                      JNZ LAB_0042a8dc
0042a8d9  83c001                    ADD EAX,0x1
LAB_0042a8dc:
0042a8dc  390d98124500              CMP dword ptr [DAT_00451298],ECX  ; DAT_00451298
0042a8e2  7503                      JNZ LAB_0042a8e7
0042a8e4  83c001                    ADD EAX,0x1
LAB_0042a8e7:
0042a8e7  390d9c124500              CMP dword ptr [DAT_0045129c],ECX  ; DAT_0045129c
0042a8ed  7503                      JNZ LAB_0042a8f2
0042a8ef  83c001                    ADD EAX,0x1
LAB_0042a8f2:
0042a8f2  390da0124500              CMP dword ptr [DAT_004512a0],ECX  ; DAT_004512a0
0042a8f8  7503                      JNZ LAB_0042a8fd
0042a8fa  83c001                    ADD EAX,0x1
LAB_0042a8fd:
0042a8fd  390da4124500              CMP dword ptr [DAT_004512a4],ECX  ; DAT_004512a4
0042a903  7503                      JNZ LAB_0042a908
0042a905  83c001                    ADD EAX,0x1
LAB_0042a908:
0042a908  83f807                    CMP EAX,0x7
0042a90b  7505                      JNZ LAB_0042a912
0042a90d  ba01000000                MOV EDX,0x1
LAB_0042a912:
0042a912  83cbff                    OR EBX,0xffffffff
0042a915  83fa01                    CMP EDX,0x1
0042a918  895c242c                  MOV dword ptr [ESP + local_a78],EBX
0042a91c  0f8569010000              JNZ LAB_0042aa8b
0042a922  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042a926  8b02                      MOV EAX,dword ptr [EDX]
0042a928  85c0                      TEST EAX,EAX
0042a92a  7409                      JZ LAB_0042a935
0042a92c  83f804                    CMP EAX,0x4
0042a92f  0f8556010000              JNZ LAB_0042aa8b
LAB_0042a935:
0042a935  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042a939  0598010000                ADD EAX,0x198
0042a93e  c744242c02000000          MOV dword ptr [ESP + local_a78],0x2
0042a946  c74424308c124500          MOV dword ptr [ESP + local_a74],DAT_0045128c  ; DAT_0045128c
0042a94e  89442418                  MOV dword ptr [ESP + local_a8c],EAX
LAB_0042a952:
0042a952  8b442430                  MOV EAX,dword ptr [ESP + local_a74]
0042a956  8b40fc                    MOV EAX,dword ptr [EAX + -0x4]  ; DAT_00451288, DAT_00451298
0042a959  99                        CDQ
0042a95a  b90a000000                MOV ECX,0xa
0042a95f  f7f9                      IDIV ECX
0042a961  83fa03                    CMP EDX,0x3
0042a964  7532                      JNZ LAB_0042a998
0042a966  8b54242c                  MOV EDX,dword ptr [ESP + local_a78]
0042a96a  83c2fe                    ADD EDX,-0x2
0042a96d  3bd5                      CMP EDX,EBP
0042a96f  7427                      JZ LAB_0042a998
0042a971  8b442418                  MOV EAX,dword ptr [ESP + local_a8c]
0042a975  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0042a978  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042a97e  85c0                      TEST EAX,EAX
0042a980  7411                      JZ LAB_0042a993
0042a982  83fbff                    CMP EBX,-0x1
0042a985  7504                      JNZ LAB_0042a98b
0042a987  8bd8                      MOV EBX,EAX
0042a989  eb0d                      JMP LAB_0042a998
LAB_0042a98b:
0042a98b  85db                      TEST EBX,EBX
0042a98d  7c09                      JL LAB_0042a998
0042a98f  3bc3                      CMP EAX,EBX
0042a991  7405                      JZ LAB_0042a998
LAB_0042a993:
0042a993  bbfeffffff                MOV EBX,0xfffffffe
LAB_0042a998:
0042a998  8b542430                  MOV EDX,dword ptr [ESP + local_a74]
0042a99c  8b02                      MOV EAX,dword ptr [EDX]  ; DAT_0045128c, DAT_0045129c
0042a99e  99                        CDQ
0042a99f  b90a000000                MOV ECX,0xa
0042a9a4  f7f9                      IDIV ECX
0042a9a6  83fa03                    CMP EDX,0x3
0042a9a9  7531                      JNZ LAB_0042a9dc
0042a9ab  8b54242c                  MOV EDX,dword ptr [ESP + local_a78]
0042a9af  83c2ff                    ADD EDX,-0x1
0042a9b2  3bd5                      CMP EDX,EBP
0042a9b4  7426                      JZ LAB_0042a9dc
0042a9b6  8b442418                  MOV EAX,dword ptr [ESP + local_a8c]
0042a9ba  8b08                      MOV ECX,dword ptr [EAX]
0042a9bc  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042a9c2  85c0                      TEST EAX,EAX
0042a9c4  7411                      JZ LAB_0042a9d7
0042a9c6  83fbff                    CMP EBX,-0x1
0042a9c9  7504                      JNZ LAB_0042a9cf
0042a9cb  8bd8                      MOV EBX,EAX
0042a9cd  eb0d                      JMP LAB_0042a9dc
LAB_0042a9cf:
0042a9cf  85db                      TEST EBX,EBX
0042a9d1  7c09                      JL LAB_0042a9dc
0042a9d3  3bc3                      CMP EAX,EBX
0042a9d5  7405                      JZ LAB_0042a9dc
LAB_0042a9d7:
0042a9d7  bbfeffffff                MOV EBX,0xfffffffe
LAB_0042a9dc:
0042a9dc  8b542430                  MOV EDX,dword ptr [ESP + local_a74]
0042a9e0  8b4204                    MOV EAX,dword ptr [EDX + 0x4]  ; DAT_00451290, DAT_004512a0
0042a9e3  99                        CDQ
0042a9e4  b90a000000                MOV ECX,0xa
0042a9e9  f7f9                      IDIV ECX
0042a9eb  83fa03                    CMP EDX,0x3
0042a9ee  752d                      JNZ LAB_0042aa1d
0042a9f0  396c242c                  CMP dword ptr [ESP + local_a78],EBP
0042a9f4  7427                      JZ LAB_0042aa1d
0042a9f6  8b542418                  MOV EDX,dword ptr [ESP + local_a8c]
0042a9fa  8b4204                    MOV EAX,dword ptr [EDX + 0x4]
0042a9fd  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0042aa03  85c0                      TEST EAX,EAX
0042aa05  7411                      JZ LAB_0042aa18
0042aa07  83fbff                    CMP EBX,-0x1
0042aa0a  7504                      JNZ LAB_0042aa10
0042aa0c  8bd8                      MOV EBX,EAX
0042aa0e  eb0d                      JMP LAB_0042aa1d
LAB_0042aa10:
0042aa10  85db                      TEST EBX,EBX
0042aa12  7c09                      JL LAB_0042aa1d
0042aa14  3bc3                      CMP EAX,EBX
0042aa16  7405                      JZ LAB_0042aa1d
LAB_0042aa18:
0042aa18  bbfeffffff                MOV EBX,0xfffffffe
LAB_0042aa1d:
0042aa1d  8b4c2430                  MOV ECX,dword ptr [ESP + local_a74]
0042aa21  8b4108                    MOV EAX,dword ptr [ECX + 0x8]  ; DAT_00451294, DAT_004512a4
0042aa24  99                        CDQ
0042aa25  b90a000000                MOV ECX,0xa
0042aa2a  f7f9                      IDIV ECX
0042aa2c  83fa03                    CMP EDX,0x3
0042aa2f  7532                      JNZ LAB_0042aa63
0042aa31  8b54242c                  MOV EDX,dword ptr [ESP + local_a78]
0042aa35  83c201                    ADD EDX,0x1
0042aa38  3bd5                      CMP EDX,EBP
0042aa3a  7427                      JZ LAB_0042aa63
0042aa3c  8b442418                  MOV EAX,dword ptr [ESP + local_a8c]
0042aa40  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0042aa43  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042aa49  85c0                      TEST EAX,EAX
0042aa4b  7411                      JZ LAB_0042aa5e
0042aa4d  83fbff                    CMP EBX,-0x1
0042aa50  7504                      JNZ LAB_0042aa56
0042aa52  8bd8                      MOV EBX,EAX
0042aa54  eb0d                      JMP LAB_0042aa63
LAB_0042aa56:
0042aa56  85db                      TEST EBX,EBX
0042aa58  7c09                      JL LAB_0042aa63
0042aa5a  3bc3                      CMP EAX,EBX
0042aa5c  7405                      JZ LAB_0042aa63
LAB_0042aa5e:
0042aa5e  bbfeffffff                MOV EBX,0xfffffffe
LAB_0042aa63:
0042aa63  8b44242c                  MOV EAX,dword ptr [ESP + local_a78]
0042aa67  83c004                    ADD EAX,0x4
0042aa6a  b910000000                MOV ECX,0x10
0042aa6f  014c2430                  ADD dword ptr [ESP + local_a74],ECX  ; DAT_0045129c, DAT_004512ac
0042aa73  014c2418                  ADD dword ptr [ESP + local_a8c],ECX
0042aa77  8944242c                  MOV dword ptr [ESP + local_a78],EAX
0042aa7b  83c0fe                    ADD EAX,-0x2
0042aa7e  83f808                    CMP EAX,0x8
0042aa81  0f8ccbfeffff              JL LAB_0042a952
0042aa87  895c242c                  MOV dword ptr [ESP + local_a78],EBX
LAB_0042aa8b:
0042aa8b  833cad4812450000          CMP dword ptr [EBP*0x4 + 0x451248],0x0  ; DAT_0045124c
0042aa93  7c67                      JL LAB_0042aafc
0042aa95  8b542424                  MOV EDX,dword ptr [ESP + local_a80]
0042aa99  52                        PUSH EDX
0042aa9a  8b542418                  MOV EDX,dword ptr [ESP + local_a90]
0042aa9e  6a00                      PUSH 0x0
0042aaa0  6a00                      PUSH 0x0
0042aaa2  6aff                      PUSH -0x1
0042aaa4  8d465e                    LEA EAX,[ESI + 0x5e]
0042aaa7  50                        PUSH EAX
0042aaa8  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042aaaf  8d8f93000000              LEA ECX,[EDI + 0x93]
0042aab5  51                        PUSH ECX
0042aab6  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042aabc  8b89fc060000              MOV ECX,dword ptr [ECX + 0x6fc]
0042aac2  e849450100                CALL FUN_0043f010  ; FUN_0043f010
0042aac7  8d96f1000000              LEA EDX,[ESI + 0xf1]
0042aacd  52                        PUSH EDX
0042aace  8d87b1000000              LEA EAX,[EDI + 0xb1]
0042aad4  50                        PUSH EAX
0042aad5  8b44241c                  MOV EAX,dword ptr [ESP + local_a90]
0042aad9  8b8ca894010000            MOV ECX,dword ptr [EAX + EBP*0x4 + 0x194]
0042aae0  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042aae6  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042aaeb  68ffffff00                PUSH 0xffffff
0042aaf0  6a00                      PUSH 0x0
0042aaf2  81c224530200              ADD EDX,0x25324
0042aaf8  52                        PUSH EDX
0042aaf9  50                        PUSH EAX
0042aafa  eb42                      JMP LAB_0042ab3e
LAB_0042aafc:
0042aafc  8b4c2424                  MOV ECX,dword ptr [ESP + local_a80]
0042ab00  51                        PUSH ECX
0042ab01  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
0042ab07  6a00                      PUSH 0x0
0042ab09  6a00                      PUSH 0x0
0042ab0b  6aff                      PUSH -0x1
0042ab0d  8d565e                    LEA EDX,[ESI + 0x5e]
0042ab10  52                        PUSH EDX
0042ab11  8d8793000000              LEA EAX,[EDI + 0x93]
0042ab17  50                        PUSH EAX
0042ab18  e8f3440100                CALL FUN_0043f010  ; FUN_0043f010
0042ab1d  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042ab23  8d8ef1000000              LEA ECX,[ESI + 0xf1]
0042ab29  51                        PUSH ECX
0042ab2a  8d87b1000000              LEA EAX,[EDI + 0xb1]
0042ab30  50                        PUSH EAX
0042ab31  68ffffff00                PUSH 0xffffff
0042ab36  6a00                      PUSH 0x0
0042ab38  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
0042ab3d  52                        PUSH EDX
LAB_0042ab3e:
0042ab3e  e84d67fdff                CALL FUN_00401290  ; FUN_00401290
0042ab43  83c418                    ADD ESP,0x18
0042ab46  eb08                      JMP LAB_0042ab50
LAB_0042ab50:
0042ab50  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042ab54  8b8ca894010000            MOV ECX,dword ptr [EAX + EBP*0x4 + 0x194]
0042ab5b  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042ab61  3bc3                      CMP EAX,EBX
0042ab63  7412                      JZ LAB_0042ab77
0042ab65  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042ab69  833a04                    CMP dword ptr [EDX],0x4
0042ab6c  7520                      JNZ LAB_0042ab8e
0042ab6e  85c0                      TEST EAX,EAX
0042ab70  7405                      JZ LAB_0042ab77
0042ab72  83f802                    CMP EAX,0x2
0042ab75  7e17                      JLE LAB_0042ab8e
LAB_0042ab77:
0042ab77  83c001                    ADD EAX,0x1
0042ab7a  99                        CDQ
0042ab7b  bb05000000                MOV EBX,0x5
0042ab80  f7fb                      IDIV EBX
0042ab82  8b5c242c                  MOV EBX,dword ptr [ESP + local_a78]
0042ab86  899164030000              MOV dword ptr [ECX + 0x364],EDX
0042ab8c  ebc2                      JMP LAB_0042ab50
LAB_0042ab8e:
0042ab8e  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042ab92  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ab99  83b86403000001            CMP dword ptr [EAX + 0x364],0x1
0042aba0  7567                      JNZ LAB_0042ac09
0042aba2  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042aba8  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042abad  f7eb                      IMUL EBX
0042abaf  8bc2                      MOV EAX,EDX
0042abb1  c1e81f                    SHR EAX,0x1f
0042abb4  03c2                      ADD EAX,EDX
0042abb6  b14c                      MOV CL,0x4c
0042abb8  f6e9                      IMUL CL
0042abba  8ac8                      MOV CL,AL
0042abbc  8ac3                      MOV AL,BL
0042abbe  b21e                      MOV DL,0x1e
0042abc0  f6ea                      IMUL DL
0042abc2  02c8                      ADD CL,AL
0042abc4  8d8607010000              LEA EAX,[ESI + 0x107]
0042abca  50                        PUSH EAX
0042abcb  8ac1                      MOV AL,CL
0042abcd  8d97bb000000              LEA EDX,[EDI + 0xbb]
0042abd3  52                        PUSH EDX
0042abd4  0446                      ADD AL,0x46
0042abd6  0fb6d0                    MOVZX EDX,AL
0042abd9  80c119                    ADD CL,0x19
0042abdc  81ca00ff0000              OR EDX,0xff00
0042abe2  0fb6c1                    MOVZX EAX,CL
0042abe5  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042abeb  c1e208                    SHL EDX,0x8
0042abee  0bd0                      OR EDX,EAX
0042abf0  52                        PUSH EDX
0042abf1  6a00                      PUSH 0x0
0042abf3  68689a4400                PUSH s_Team_1_00449a68  ; s_Team_1_00449a68, str="Team 1"
0042abf8  51                        PUSH ECX
0042abf9  e89266fdff                CALL FUN_00401290  ; FUN_00401290
0042abfe  8b5c2444                  MOV EBX,dword ptr [ESP + local_a78]
0042ac02  8b54242c                  MOV EDX,dword ptr [ESP + local_a90]
0042ac06  83c418                    ADD ESP,0x18
LAB_0042ac09:
0042ac09  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ac10  83b86403000002            CMP dword ptr [EAX + 0x364],0x2
0042ac17  7567                      JNZ LAB_0042ac80
0042ac19  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042ac1f  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042ac24  f7eb                      IMUL EBX
0042ac26  8bc2                      MOV EAX,EDX
0042ac28  c1e81f                    SHR EAX,0x1f
0042ac2b  03c2                      ADD EAX,EDX
0042ac2d  b14c                      MOV CL,0x4c
0042ac2f  f6e9                      IMUL CL
0042ac31  8ac8                      MOV CL,AL
0042ac33  8ac3                      MOV AL,BL
0042ac35  b21e                      MOV DL,0x1e
0042ac37  f6ea                      IMUL DL
0042ac39  02c8                      ADD CL,AL
0042ac3b  8d8607010000              LEA EAX,[ESI + 0x107]
0042ac41  50                        PUSH EAX
0042ac42  8ac1                      MOV AL,CL
0042ac44  8d97bb000000              LEA EDX,[EDI + 0xbb]
0042ac4a  52                        PUSH EDX
0042ac4b  0446                      ADD AL,0x46
0042ac4d  0fb6d0                    MOVZX EDX,AL
0042ac50  80c119                    ADD CL,0x19
0042ac53  81ca00ff0000              OR EDX,0xff00
0042ac59  0fb6c1                    MOVZX EAX,CL
0042ac5c  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042ac62  c1e208                    SHL EDX,0x8
0042ac65  0bd0                      OR EDX,EAX
0042ac67  52                        PUSH EDX
0042ac68  6a00                      PUSH 0x0
0042ac6a  68609a4400                PUSH s_Team_2_00449a60  ; s_Team_2_00449a60, str="Team 2"
0042ac6f  51                        PUSH ECX
0042ac70  e81b66fdff                CALL FUN_00401290  ; FUN_00401290
0042ac75  8b5c2444                  MOV EBX,dword ptr [ESP + local_a78]
0042ac79  8b54242c                  MOV EDX,dword ptr [ESP + local_a90]
0042ac7d  83c418                    ADD ESP,0x18
LAB_0042ac80:
0042ac80  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ac87  83b86403000003            CMP dword ptr [EAX + 0x364],0x3
0042ac8e  7567                      JNZ LAB_0042acf7
0042ac90  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042ac96  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042ac9b  f7eb                      IMUL EBX
0042ac9d  8bc2                      MOV EAX,EDX
0042ac9f  c1e81f                    SHR EAX,0x1f
0042aca2  03c2                      ADD EAX,EDX
0042aca4  b14c                      MOV CL,0x4c
0042aca6  f6e9                      IMUL CL
0042aca8  8ac8                      MOV CL,AL
0042acaa  8ac3                      MOV AL,BL
0042acac  b21e                      MOV DL,0x1e
0042acae  f6ea                      IMUL DL
0042acb0  02c8                      ADD CL,AL
0042acb2  8d8607010000              LEA EAX,[ESI + 0x107]
0042acb8  50                        PUSH EAX
0042acb9  8ac1                      MOV AL,CL
0042acbb  8d97bb000000              LEA EDX,[EDI + 0xbb]
0042acc1  52                        PUSH EDX
0042acc2  0446                      ADD AL,0x46
0042acc4  0fb6d0                    MOVZX EDX,AL
0042acc7  80c119                    ADD CL,0x19
0042acca  81ca00ff0000              OR EDX,0xff00
0042acd0  0fb6c1                    MOVZX EAX,CL
0042acd3  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042acd9  c1e208                    SHL EDX,0x8
0042acdc  0bd0                      OR EDX,EAX
0042acde  52                        PUSH EDX
0042acdf  6a00                      PUSH 0x0
0042ace1  68589a4400                PUSH s_Team_3_00449a58  ; s_Team_3_00449a58, str="Team 3"
0042ace6  51                        PUSH ECX
0042ace7  e8a465fdff                CALL FUN_00401290  ; FUN_00401290
0042acec  8b5c2444                  MOV EBX,dword ptr [ESP + local_a78]
0042acf0  8b54242c                  MOV EDX,dword ptr [ESP + local_a90]
0042acf4  83c418                    ADD ESP,0x18
LAB_0042acf7:
0042acf7  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042acfe  83b86403000004            CMP dword ptr [EAX + 0x364],0x4
0042ad05  7567                      JNZ LAB_0042ad6e
0042ad07  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042ad0d  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042ad12  f7eb                      IMUL EBX
0042ad14  8bc2                      MOV EAX,EDX
0042ad16  c1e81f                    SHR EAX,0x1f
0042ad19  03c2                      ADD EAX,EDX
0042ad1b  b14c                      MOV CL,0x4c
0042ad1d  f6e9                      IMUL CL
0042ad1f  8ac8                      MOV CL,AL
0042ad21  8ac3                      MOV AL,BL
0042ad23  b21e                      MOV DL,0x1e
0042ad25  f6ea                      IMUL DL
0042ad27  02c8                      ADD CL,AL
0042ad29  8d8607010000              LEA EAX,[ESI + 0x107]
0042ad2f  50                        PUSH EAX
0042ad30  8ac1                      MOV AL,CL
0042ad32  8d97bb000000              LEA EDX,[EDI + 0xbb]
0042ad38  52                        PUSH EDX
0042ad39  0446                      ADD AL,0x46
0042ad3b  0fb6d0                    MOVZX EDX,AL
0042ad3e  80c119                    ADD CL,0x19
0042ad41  81ca00ff0000              OR EDX,0xff00
0042ad47  0fb6c1                    MOVZX EAX,CL
0042ad4a  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042ad50  c1e208                    SHL EDX,0x8
0042ad53  0bd0                      OR EDX,EAX
0042ad55  52                        PUSH EDX
0042ad56  6a00                      PUSH 0x0
0042ad58  68509a4400                PUSH s_Team_4_00449a50  ; s_Team_4_00449a50, str="Team 4"
0042ad5d  51                        PUSH ECX
0042ad5e  e82d65fdff                CALL FUN_00401290  ; FUN_00401290
0042ad63  8b5c2444                  MOV EBX,dword ptr [ESP + local_a78]
0042ad67  8b54242c                  MOV EDX,dword ptr [ESP + local_a90]
0042ad6b  83c418                    ADD ESP,0x18
LAB_0042ad6e:
0042ad6e  8b8caa94010000            MOV ECX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ad75  33c0                      XOR EAX,EAX
0042ad77  398164030000              CMP dword ptr [ECX + 0x364],EAX
0042ad7d  7569                      JNZ LAB_0042ade8
0042ad7f  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042ad85  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042ad8a  f7eb                      IMUL EBX
0042ad8c  8bc2                      MOV EAX,EDX
0042ad8e  c1e81f                    SHR EAX,0x1f
0042ad91  03c2                      ADD EAX,EDX
0042ad93  b24c                      MOV DL,0x4c
0042ad95  f6ea                      IMUL DL
0042ad97  8ac8                      MOV CL,AL
0042ad99  8ac3                      MOV AL,BL
0042ad9b  b21e                      MOV DL,0x1e
0042ad9d  f6ea                      IMUL DL
0042ad9f  02c8                      ADD CL,AL
0042ada1  8d8607010000              LEA EAX,[ESI + 0x107]
0042ada7  50                        PUSH EAX
0042ada8  8ac1                      MOV AL,CL
0042adaa  8d97a7000000              LEA EDX,[EDI + 0xa7]
0042adb0  52                        PUSH EDX
0042adb1  0446                      ADD AL,0x46
0042adb3  0fb6d0                    MOVZX EDX,AL
0042adb6  80c119                    ADD CL,0x19
0042adb9  81ca00ff0000              OR EDX,0xff00
0042adbf  0fb6c1                    MOVZX EAX,CL
0042adc2  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042adc8  c1e208                    SHL EDX,0x8
0042adcb  0bd0                      OR EDX,EAX
0042adcd  52                        PUSH EDX
0042adce  6a00                      PUSH 0x0
0042add0  68449a4400                PUSH s_Independent_00449a44  ; s_Independent_00449a44, str="Independent"
0042add5  51                        PUSH ECX
0042add6  e8b564fdff                CALL FUN_00401290  ; FUN_00401290
0042addb  8b5c2444                  MOV EBX,dword ptr [ESP + local_a78]
0042addf  8b54242c                  MOV EDX,dword ptr [ESP + local_a90]
0042ade3  83c418                    ADD ESP,0x18
0042ade6  33c0                      XOR EAX,EAX
LAB_0042ade8:
0042ade8  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
0042adec  833902                    CMP dword ptr [ECX],0x2
0042adef  7522                      JNZ LAB_0042ae13
0042adf1  8b8caa94010000            MOV ECX,dword ptr [EDX + EBP*0x4 + 0x194]
0042adf8  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042adfe  8b8caa94010000            MOV ECX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ae05  c681d100000001            MOV byte ptr [ECX + 0xd1],0x1
0042ae0c  8904ad68124500            MOV dword ptr [EBP*0x4 + 0x451268],EAX  ; DAT_0045126c
LAB_0042ae13:
0042ae13  8b8caa94010000            MOV ECX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ae1a  80b9d000000000            CMP byte ptr [ECX + 0xd0],0x0
0042ae21  7459                      JZ LAB_0042ae7c
0042ae23  3904ad68124500            CMP dword ptr [EBP*0x4 + 0x451268],EAX  ; DAT_0045126c
0042ae2a  7540                      JNZ LAB_0042ae6c
0042ae2c  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
LAB_0042ae32:
0042ae32  83c001                    ADD EAX,0x1
0042ae35  99                        CDQ
0042ae36  bb05000000                MOV EBX,0x5
0042ae3b  f7fb                      IDIV EBX
0042ae3d  899164030000              MOV dword ptr [ECX + 0x364],EDX
0042ae43  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042ae47  8b8caa94010000            MOV ECX,dword ptr [EDX + EBP*0x4 + 0x194]
0042ae4e  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042ae54  3b44242c                  CMP EAX,dword ptr [ESP + local_a78]
0042ae58  74d8                      JZ LAB_0042ae32
0042ae5a  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042ae5e  833a04                    CMP dword ptr [EDX],0x4
0042ae61  7509                      JNZ LAB_0042ae6c
0042ae63  85c0                      TEST EAX,EAX
0042ae65  74cb                      JZ LAB_0042ae32
0042ae67  83f802                    CMP EAX,0x2
0042ae6a  7fc6                      JG LAB_0042ae32
LAB_0042ae6c:
0042ae6c  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042ae77  e909010000                JMP LAB_0042af85
LAB_0042ae7c:
0042ae7c  80b9cf00000000            CMP byte ptr [ECX + 0xcf],0x0
0042ae83  0f8489000000              JZ LAB_0042af12
0042ae89  3904ad68124500            CMP dword ptr [EBP*0x4 + 0x451268],EAX  ; DAT_0045126c
0042ae90  0f85db000000              JNZ LAB_0042af71
0042ae96  838164030000ff            ADD dword ptr [ECX + 0x364],-0x1
0042ae9d  8b8caa94010000            MOV ECX,dword ptr [EDX + EBP*0x4 + 0x194]
0042aea4  398164030000              CMP dword ptr [ECX + 0x364],EAX
0042aeaa  7d14                      JGE LAB_0042aec0
0042aeac  c7816403000004000000      MOV dword ptr [ECX + 0x364],0x4
0042aeb6  eb08                      JMP LAB_0042aec0
LAB_0042aec0:
0042aec0  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042aec7  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
0042aecd  3bcb                      CMP ECX,EBX
0042aecf  741e                      JZ LAB_0042aeef
0042aed1  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042aed5  833a04                    CMP dword ptr [EDX],0x4
0042aed8  0f8593000000              JNZ LAB_0042af71
0042aede  85c9                      TEST ECX,ECX
0042aee0  7409                      JZ LAB_0042aeeb
0042aee2  83f902                    CMP ECX,0x2
0042aee5  0f8e86000000              JLE LAB_0042af71
LAB_0042aeeb:
0042aeeb  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
LAB_0042aeef:
0042aeef  838064030000ff            ADD dword ptr [EAX + 0x364],-0x1
0042aef6  8b84aa94010000            MOV EAX,dword ptr [EDX + EBP*0x4 + 0x194]
0042aefd  83b86403000000            CMP dword ptr [EAX + 0x364],0x0
0042af04  7dba                      JGE LAB_0042aec0
0042af06  c7806403000004000000      MOV dword ptr [EAX + 0x364],0x4
0042af10  ebae                      JMP LAB_0042aec0
LAB_0042af12:
0042af12  80b9d100000000            CMP byte ptr [ECX + 0xd1],0x0
0042af19  742d                      JZ LAB_0042af48
0042af1b  3904ad68124500            CMP dword ptr [EBP*0x4 + 0x451268],EAX  ; DAT_0045126c
0042af22  7517                      JNZ LAB_0042af3b
0042af24  6a00                      PUSH 0x0
0042af26  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0042af2b  e8006bfdff                CALL FUN_00401a30  ; FUN_00401a30
0042af30  c704ad8812450003000000    MOV dword ptr [EBP*0x4 + 0x451288],0x3  ; DAT_0045128c
LAB_0042af3b:
0042af3b  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042af46  eb3d                      JMP LAB_0042af85
LAB_0042af48:
0042af48  80b9d200000000            CMP byte ptr [ECX + 0xd2],0x0
0042af4f  742d                      JZ LAB_0042af7e
0042af51  3904ad68124500            CMP dword ptr [EBP*0x4 + 0x451268],EAX  ; DAT_0045126c
0042af58  7517                      JNZ LAB_0042af71
0042af5a  6a00                      PUSH 0x0
0042af5c  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042af61  c704ad8812450001000000    MOV dword ptr [EBP*0x4 + 0x451288],0x1  ; DAT_0045128c
0042af6c  e8bf6afdff                CALL FUN_00401a30  ; FUN_00401a30
LAB_0042af71:
0042af71  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042af7c  eb07                      JMP LAB_0042af85
LAB_0042af7e:
0042af7e  8904ad68124500            MOV dword ptr [EBP*0x4 + 0x451268],EAX  ; DAT_0045126c
LAB_0042af85:
0042af85  833cad8812450003          CMP dword ptr [EBP*0x4 + DAT_00451288],0x3  ; DAT_00451288, DAT_0045128c
0042af8d  0f8584020000              JNZ LAB_0042b217
0042af93  833cad4812450000          CMP dword ptr [EBP*0x4 + 0x451248],0x0  ; DAT_0045124c
0042af9b  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042af9f  50                        PUSH EAX
0042afa0  6a00                      PUSH 0x0
0042afa2  6a00                      PUSH 0x0
0042afa4  6aff                      PUSH -0x1
0042afa6  8d4e5e                    LEA ECX,[ESI + 0x5e]
0042afa9  8d9793000000              LEA EDX,[EDI + 0x93]
0042afaf  51                        PUSH ECX
0042afb0  52                        PUSH EDX
0042afb1  7c53                      JL LAB_0042b006
0042afb3  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042afb7  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0042afbe  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042afc4  8b89fc060000              MOV ECX,dword ptr [ECX + 0x6fc]
0042afca  e841400100                CALL FUN_0043f010  ; FUN_0043f010
0042afcf  8d96f1000000              LEA EDX,[ESI + 0xf1]
0042afd5  52                        PUSH EDX
0042afd6  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042afdc  8d87b1000000              LEA EAX,[EDI + 0xb1]
0042afe2  50                        PUSH EAX
0042afe3  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0042afea  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042aff0  68ffffff00                PUSH 0xffffff
0042aff5  6a00                      PUSH 0x0
0042aff7  81c124530200              ADD ECX,0x25324
0042affd  51                        PUSH ECX
0042affe  52                        PUSH EDX
0042afff  e88c62fdff                CALL FUN_00401290  ; FUN_00401290
0042b004  eb35                      JMP LAB_0042b03b
LAB_0042b006:
0042b006  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
0042b00c  e8ff3f0100                CALL FUN_0043f010  ; FUN_0043f010
0042b011  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042b017  8d86f1000000              LEA EAX,[ESI + 0xf1]
0042b01d  50                        PUSH EAX
0042b01e  8d87b1000000              LEA EAX,[EDI + 0xb1]
0042b024  50                        PUSH EAX
0042b025  68ffffff00                PUSH 0xffffff
0042b02a  6a00                      PUSH 0x0
0042b02c  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
0042b031  51                        PUSH ECX
0042b032  e85962fdff                CALL FUN_00401290  ; FUN_00401290
0042b037  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
LAB_0042b03b:
0042b03b  8b94ab94010000            MOV EDX,dword ptr [EBX + EBP*0x4 + 0x194]
0042b042  83c418                    ADD ESP,0x18
0042b045  83ba6403000000            CMP dword ptr [EDX + 0x364],0x0
0042b04c  7529                      JNZ LAB_0042b077
0042b04e  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042b054  8d8607010000              LEA EAX,[ESI + 0x107]
0042b05a  50                        PUSH EAX
0042b05b  8d8fa7000000              LEA ECX,[EDI + 0xa7]
0042b061  51                        PUSH ECX
0042b062  68ffffff00                PUSH 0xffffff
0042b067  6a00                      PUSH 0x0
0042b069  68449a4400                PUSH s_Independent_00449a44  ; s_Independent_00449a44, str="Independent"
0042b06e  52                        PUSH EDX
0042b06f  e81c62fdff                CALL FUN_00401290  ; FUN_00401290
0042b074  83c418                    ADD ESP,0x18
LAB_0042b077:
0042b077  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0042b07e  83b86403000001            CMP dword ptr [EAX + 0x364],0x1
0042b085  7528                      JNZ LAB_0042b0af
0042b087  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042b08c  8d8e07010000              LEA ECX,[ESI + 0x107]
0042b092  51                        PUSH ECX
0042b093  8d97bb000000              LEA EDX,[EDI + 0xbb]
0042b099  52                        PUSH EDX
0042b09a  68ffffff00                PUSH 0xffffff
0042b09f  6a00                      PUSH 0x0
0042b0a1  68689a4400                PUSH s_Team_1_00449a68  ; s_Team_1_00449a68, str="Team 1"
0042b0a6  50                        PUSH EAX
0042b0a7  e8e461fdff                CALL FUN_00401290  ; FUN_00401290
0042b0ac  83c418                    ADD ESP,0x18
LAB_0042b0af:
0042b0af  8b8cab94010000            MOV ECX,dword ptr [EBX + EBP*0x4 + 0x194]
0042b0b6  83b96403000002            CMP dword ptr [ECX + 0x364],0x2
0042b0bd  7529                      JNZ LAB_0042b0e8
0042b0bf  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042b0c5  8d9607010000              LEA EDX,[ESI + 0x107]
0042b0cb  52                        PUSH EDX
0042b0cc  8d87bb000000              LEA EAX,[EDI + 0xbb]
0042b0d2  50                        PUSH EAX
0042b0d3  68ffffff00                PUSH 0xffffff
0042b0d8  6a00                      PUSH 0x0
0042b0da  68609a4400                PUSH s_Team_2_00449a60  ; s_Team_2_00449a60, str="Team 2"
0042b0df  51                        PUSH ECX
0042b0e0  e8ab61fdff                CALL FUN_00401290  ; FUN_00401290
0042b0e5  83c418                    ADD ESP,0x18
LAB_0042b0e8:
0042b0e8  8b94ab94010000            MOV EDX,dword ptr [EBX + EBP*0x4 + 0x194]
0042b0ef  83ba6403000003            CMP dword ptr [EDX + 0x364],0x3
0042b0f6  7529                      JNZ LAB_0042b121
0042b0f8  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042b0fe  8d8607010000              LEA EAX,[ESI + 0x107]
0042b104  50                        PUSH EAX
0042b105  8d8fbb000000              LEA ECX,[EDI + 0xbb]
0042b10b  51                        PUSH ECX
0042b10c  68ffffff00                PUSH 0xffffff
0042b111  6a00                      PUSH 0x0
0042b113  68589a4400                PUSH s_Team_3_00449a58  ; s_Team_3_00449a58, str="Team 3"
0042b118  52                        PUSH EDX
0042b119  e87261fdff                CALL FUN_00401290  ; FUN_00401290
0042b11e  83c418                    ADD ESP,0x18
LAB_0042b121:
0042b121  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0042b128  83b86403000004            CMP dword ptr [EAX + 0x364],0x4
0042b12f  7529                      JNZ LAB_0042b15a
0042b131  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042b137  81c607010000              ADD ESI,0x107
0042b13d  56                        PUSH ESI
0042b13e  81c7bb000000              ADD EDI,0xbb
0042b144  57                        PUSH EDI
0042b145  68ffffff00                PUSH 0xffffff
0042b14a  6a00                      PUSH 0x0
0042b14c  68509a4400                PUSH s_Team_4_00449a50  ; s_Team_4_00449a50, str="Team 4"
0042b151  51                        PUSH ECX
0042b152  e83961fdff                CALL FUN_00401290  ; FUN_00401290
0042b157  83c418                    ADD ESP,0x18
LAB_0042b15a:
0042b15a  833dc812450000            CMP dword ptr [DAT_004512c8],0x0  ; DAT_004512c8
0042b161  0f8590000000              JNZ LAB_0042b1f7
0042b167  8b94ab94010000            MOV EDX,dword ptr [EBX + EBP*0x4 + 0x194]
0042b16e  8a82d2000000              MOV AL,byte ptr [EDX + 0xd2]
0042b174  84c0                      TEST AL,AL
0042b176  7474                      JZ LAB_0042b1ec
0042b178  813d78d0440096000000      CMP dword ptr [DAT_0044d078],0x96  ; DAT_0044d078
0042b182  7539                      JNZ LAB_0042b1bd
0042b184  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042b18c  7522                      JNZ LAB_0042b1b0
0042b18e  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
0042b192  33c0                      XOR EAX,EAX
0042b194  833901                    CMP dword ptr [ECX],0x1
0042b197  6a00                      PUSH 0x0
0042b199  0f95c0                    SETNZ AL
0042b19c  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042b1a1  83c001                    ADD EAX,0x1
0042b1a4  8904ad88124500            MOV dword ptr [EBP*0x4 + 0x451288],EAX  ; DAT_0045128c
0042b1ab  e88068fdff                CALL FUN_00401a30  ; FUN_00401a30
LAB_0042b1b0:
0042b1b0  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042b1bb  eb3a                      JMP LAB_0042b1f7
LAB_0042b1bd:
0042b1bd  84c0                      TEST AL,AL
0042b1bf  742b                      JZ LAB_0042b1ec
0042b1c1  813d78d0440096000000      CMP dword ptr [DAT_0044d078],0x96  ; DAT_0044d078
0042b1cb  7d1f                      JGE LAB_0042b1ec
0042b1cd  833cad6812450000          CMP dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
0042b1d5  7508                      JNZ LAB_0042b1df
0042b1d7  c744243401000000          MOV dword ptr [ESP + local_a70],0x1
LAB_0042b1df:
0042b1df  c704ad6812450001000000    MOV dword ptr [EBP*0x4 + 0x451268],0x1  ; DAT_0045126c
0042b1ea  eb0b                      JMP LAB_0042b1f7
LAB_0042b1ec:
0042b1ec  c704ad6812450000000000    MOV dword ptr [EBP*0x4 + 0x451268],0x0  ; DAT_0045126c
LAB_0042b1f7:
0042b1f7  833cad8812450003          CMP dword ptr [EBP*0x4 + 0x451288],0x3  ; DAT_0045128c
0042b1ff  7516                      JNZ LAB_0042b217
0042b201  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042b205  83c004                    ADD EAX,0x4
0042b208  b901000000                MOV ECX,0x1
0042b20d  014c2438                  ADD dword ptr [ESP + local_a6c],ECX
0042b211  c6042801                  MOV byte ptr [EAX + EBP*0x1],0x1
0042b215  eb10                      JMP LAB_0042b227
LAB_0042b217:
0042b217  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042b21b  83c004                    ADD EAX,0x4
0042b21e  c6042800                  MOV byte ptr [EAX + EBP*0x1],0x0
0042b222  b901000000                MOV ECX,0x1
LAB_0042b227:
0042b227  8b04ad88124500            MOV EAX,dword ptr [EBP*0x4 + DAT_00451288]  ; DAT_00451288, DAT_0045128c
0042b22e  85c0                      TEST EAX,EAX
0042b230  7405                      JZ LAB_0042b237
0042b232  83f803                    CMP EAX,0x3
0042b235  7504                      JNZ LAB_0042b23b
LAB_0042b237:
0042b237  014c2420                  ADD dword ptr [ESP + local_a84],ECX
LAB_0042b23b:
0042b23b  03e9                      ADD EBP,ECX
0042b23d  83fd08                    CMP EBP,0x8
0042b240  0f8c14f0ffff              JL LAB_0042a25a
0042b246  8b442438                  MOV EAX,dword ptr [ESP + local_a6c]
0042b24a  85c0                      TEST EAX,EAX
0042b24c  7e2c                      JLE LAB_0042b27a
0042b24e  837c242008                CMP dword ptr [ESP + local_a84],0x8
0042b253  7525                      JNZ LAB_0042b27a
0042b255  290d78d04400              SUB dword ptr [DAT_0044d078],ECX  ; DAT_0044d078
0042b25b  837c243400                CMP dword ptr [ESP + local_a70],0x0
0042b260  7407                      JZ LAB_0042b269
0042b262  832d78d044001e            SUB dword ptr [DAT_0044d078],0x1e  ; DAT_0044d078
LAB_0042b269:
0042b269  83f808                    CMP EAX,0x8
0042b26c  7516                      JNZ LAB_0042b284
0042b26e  c70578d0440000000000      MOV dword ptr [DAT_0044d078],0x0  ; DAT_0044d078
0042b278  eb0a                      JMP LAB_0042b284
LAB_0042b27a:
0042b27a  c70578d0440096000000      MOV dword ptr [DAT_0044d078],0x96  ; DAT_0044d078
LAB_0042b284:
0042b284  a1c8124500                MOV EAX,[DAT_004512c8]  ; DAT_004512c8
0042b289  3bc1                      CMP EAX,ECX
0042b28b  a374d04400                MOV [DAT_0044d074],EAX  ; DAT_0044d074
0042b290  0f85b7060000              JNZ LAB_0042b94d
0042b296  8b542424                  MOV EDX,dword ptr [ESP + local_a80]
0042b29a  8b0d88fd4400              MOV ECX,dword ptr [DAT_0044fd88]  ; DAT_0044fd88
0042b2a0  52                        PUSH EDX
0042b2a1  33db                      XOR EBX,EBX
0042b2a3  53                        PUSH EBX
0042b2a4  53                        PUSH EBX
0042b2a5  6aff                      PUSH -0x1
0042b2a7  68d7000000                PUSH 0xd7
0042b2ac  68da000000                PUSH 0xda
0042b2b1  891d20124500              MOV dword ptr [DAT_00451220],EBX  ; DAT_00451220
0042b2b7  e8543d0100                CALL FUN_0043f010  ; FUN_0043f010
0042b2bc  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042b2c0  33ed                      XOR EBP,EBP
0042b2c2  8d5005                    LEA EDX,[EAX + 0x5]
0042b2c5  899c2414080000            MOV dword ptr [ESP + local_290],EBX
0042b2cc  899c2418080000            MOV dword ptr [ESP + local_28c],EBX
0042b2d3  899c241c080000            MOV dword ptr [ESP + local_288],EBX
0042b2da  899c2420080000            MOV dword ptr [ESP + local_284],EBX
0042b2e1  899c2424080000            MOV dword ptr [ESP + local_280],EBX
0042b2e8  0598010000                ADD EAX,0x198
0042b2ed  8d7302                    LEA ESI,[EBX + 0x2]
LAB_0042b2f0:
0042b2f0  807aff00                  CMP byte ptr [EDX + -0x1],0x0
0042b2f4  7430                      JZ LAB_0042b326
0042b2f6  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0042b2f9  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b2ff  3bcb                      CMP ECX,EBX
0042b301  7409                      JZ LAB_0042b30c
0042b303  399c8c14080000            CMP dword ptr [ESP + ECX*0x4 + 0x814],EBX
0042b30a  751d                      JNZ LAB_0042b329
LAB_0042b30c:
0042b30c  8b48fc                    MOV ECX,dword ptr [EAX + -0x4]
0042b30f  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b315  83848c1408000001          ADD dword ptr [ESP + ECX*0x4 + 0x814],0x1
0042b31d  8d8c8c14080000            LEA ECX,[ESP + ECX*0x4 + 0x814]
0042b324  eb03                      JMP LAB_0042b329
LAB_0042b326:
0042b326  83c501                    ADD EBP,0x1
LAB_0042b329:
0042b329  803a00                    CMP byte ptr [EDX],0x0
0042b32c  7436                      JZ LAB_0042b364
0042b32e  8b08                      MOV ECX,dword ptr [EAX]
0042b330  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b336  3bcb                      CMP ECX,EBX
0042b338  7409                      JZ LAB_0042b343
0042b33a  399c8c14080000            CMP dword ptr [ESP + ECX*0x4 + 0x814],EBX
0042b341  7524                      JNZ LAB_0042b367
LAB_0042b343:
0042b343  8b08                      MOV ECX,dword ptr [EAX]
0042b345  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0042b34b  8bbcbc14080000            MOV EDI,dword ptr [ESP + EDI*0x4 + 0x814]
0042b352  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b358  83c701                    ADD EDI,0x1
0042b35b  89bc8c14080000            MOV dword ptr [ESP + ECX*0x4 + 0x814],EDI
0042b362  eb03                      JMP LAB_0042b367
LAB_0042b364:
0042b364  83c501                    ADD EBP,0x1
LAB_0042b367:
0042b367  807a0100                  CMP byte ptr [EDX + 0x1],0x0
0042b36b  7438                      JZ LAB_0042b3a5
0042b36d  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0042b370  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b376  3bcb                      CMP ECX,EBX
0042b378  7409                      JZ LAB_0042b383
0042b37a  399c8c14080000            CMP dword ptr [ESP + ECX*0x4 + 0x814],EBX
0042b381  7525                      JNZ LAB_0042b3a8
LAB_0042b383:
0042b383  8b4804                    MOV ECX,dword ptr [EAX + 0x4]
0042b386  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0042b38c  8bbcbc14080000            MOV EDI,dword ptr [ESP + EDI*0x4 + 0x814]
0042b393  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b399  83c701                    ADD EDI,0x1
0042b39c  89bc8c14080000            MOV dword ptr [ESP + ECX*0x4 + 0x814],EDI
0042b3a3  eb03                      JMP LAB_0042b3a8
LAB_0042b3a5:
0042b3a5  83c501                    ADD EBP,0x1
LAB_0042b3a8:
0042b3a8  807a0200                  CMP byte ptr [EDX + 0x2],0x0
0042b3ac  7438                      JZ LAB_0042b3e6
0042b3ae  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0042b3b1  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b3b7  3bcb                      CMP ECX,EBX
0042b3b9  7409                      JZ LAB_0042b3c4
0042b3bb  399c8c14080000            CMP dword ptr [ESP + ECX*0x4 + 0x814],EBX
0042b3c2  7525                      JNZ LAB_0042b3e9
LAB_0042b3c4:
0042b3c4  8b4808                    MOV ECX,dword ptr [EAX + 0x8]
0042b3c7  8bb964030000              MOV EDI,dword ptr [ECX + 0x364]
0042b3cd  8bbcbc14080000            MOV EDI,dword ptr [ESP + EDI*0x4 + 0x814]
0042b3d4  8b8964030000              MOV ECX,dword ptr [ECX + 0x364]
0042b3da  83c701                    ADD EDI,0x1
0042b3dd  89bc8c14080000            MOV dword ptr [ESP + ECX*0x4 + 0x814],EDI
0042b3e4  eb03                      JMP LAB_0042b3e9
LAB_0042b3e6:
0042b3e6  83c501                    ADD EBP,0x1
LAB_0042b3e9:
0042b3e9  83c010                    ADD EAX,0x10
0042b3ec  83c204                    ADD EDX,0x4
0042b3ef  83ee01                    SUB ESI,0x1
0042b3f2  0f85f8feffff              JNZ LAB_0042b2f0
0042b3f8  3beb                      CMP EBP,EBX
0042b3fa  896c2418                  MOV dword ptr [ESP + local_a8c],EBP
0042b3fe  750a                      JNZ LAB_0042b40a
0042b400  c705c812450003000000      MOV dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
LAB_0042b40a:
0042b40a  8b942424080000            MOV EDX,dword ptr [ESP + local_280]
0042b411  8b842420080000            MOV EAX,dword ptr [ESP + local_284]
0042b418  8b7c241c                  MOV EDI,dword ptr [ESP + local_a88]
0042b41c  03d0                      ADD EDX,EAX
0042b41e  0394241c080000            ADD EDX,dword ptr [ESP + local_288]
0042b425  03942418080000            ADD EDX,dword ptr [ESP + local_28c]
0042b42c  03942414080000            ADD EDX,dword ptr [ESP + local_290]
0042b433  83fa02                    CMP EDX,0x2
0042b436  7d0c                      JGE LAB_0042b444
0042b438  833f01                    CMP dword ptr [EDI],0x1
0042b43b  7407                      JZ LAB_0042b444
0042b43d  b801000000                MOV EAX,0x1
0042b442  eb02                      JMP LAB_0042b446
LAB_0042b444:
0042b444  33c0                      XOR EAX,EAX
LAB_0042b446:
0042b446  8b0d70d04400              MOV ECX,dword ptr [DAT_0044d070]  ; DAT_0044d070
0042b44c  83f99c                    CMP ECX,-0x64
0042b44f  89442430                  MOV dword ptr [ESP + local_a74],EAX
0042b453  7408                      JZ LAB_0042b45d
0042b455  3bc8                      CMP ECX,EAX
0042b457  7c04                      JL LAB_0042b45d
0042b459  3bcd                      CMP ECX,EBP
0042b45b  7e08                      JLE LAB_0042b465
LAB_0042b45d:
0042b45d  8bc8                      MOV ECX,EAX
0042b45f  890d70d04400              MOV dword ptr [DAT_0044d070],ECX  ; DAT_0044d070
LAB_0042b465:
0042b465  8b6c2414                  MOV EBP,dword ptr [ESP + local_a90]
0042b469  33f6                      XOR ESI,ESI
0042b46b  81c594010000              ADD EBP,0x194
0042b471  8bd5                      MOV EDX,EBP
0042b473  eb0b                      JMP LAB_0042b480
LAB_0042b480:
0042b480  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042b484  807c300400                CMP byte ptr [EAX + ESI*0x1 + 0x4],0x0
0042b489  0f84aa000000              JZ LAB_0042b539
0042b48f  8b02                      MOV EAX,dword ptr [EDX]
0042b491  80b8d000000000            CMP byte ptr [EAX + 0xd0],0x0
0042b498  7427                      JZ LAB_0042b4c1
0042b49a  391cb568124500            CMP dword ptr [ESI*0x4 + DAT_00451268],EBX  ; DAT_00451268, DAT_0045126c
0042b4a1  0f8587000000              JNZ LAB_0042b52e
0042b4a7  837c243c01                CMP dword ptr [ESP + local_a68],0x1
0042b4ac  0f857c000000              JNZ LAB_0042b52e
0042b4b2  83c101                    ADD ECX,0x1
0042b4b5  3b4c2418                  CMP ECX,dword ptr [ESP + local_a8c]
0042b4b9  7e73                      JLE LAB_0042b52e
0042b4bb  8b4c2430                  MOV ECX,dword ptr [ESP + local_a74]
0042b4bf  eb6d                      JMP LAB_0042b52e
LAB_0042b4c1:
0042b4c1  80b8cf00000000            CMP byte ptr [EAX + 0xcf],0x0
0042b4c8  741f                      JZ LAB_0042b4e9
0042b4ca  391cb568124500            CMP dword ptr [ESI*0x4 + 0x451268],EBX  ; DAT_0045126c
0042b4d1  755b                      JNZ LAB_0042b52e
0042b4d3  837c243c01                CMP dword ptr [ESP + local_a68],0x1
0042b4d8  7554                      JNZ LAB_0042b52e
0042b4da  83e901                    SUB ECX,0x1
0042b4dd  3b4c2430                  CMP ECX,dword ptr [ESP + local_a74]
0042b4e1  7d4b                      JGE LAB_0042b52e
0042b4e3  8b4c2418                  MOV ECX,dword ptr [ESP + local_a8c]
0042b4e7  eb45                      JMP LAB_0042b52e
LAB_0042b4e9:
0042b4e9  80b8d100000000            CMP byte ptr [EAX + 0xd1],0x0
0042b4f0  7515                      JNZ LAB_0042b507
0042b4f2  8b07                      MOV EAX,dword ptr [EDI]
0042b4f4  83f802                    CMP EAX,0x2
0042b4f7  741a                      JZ LAB_0042b513
0042b4f9  83f803                    CMP EAX,0x3
0042b4fc  7409                      JZ LAB_0042b507
0042b4fe  891cb568124500            MOV dword ptr [ESI*0x4 + 0x451268],EBX  ; DAT_0045126c
0042b505  eb32                      JMP LAB_0042b539
LAB_0042b507:
0042b507  8b07                      MOV EAX,dword ptr [EDI]
0042b509  83f802                    CMP EAX,0x2
0042b50c  7405                      JZ LAB_0042b513
0042b50e  83f803                    CMP EAX,0x3
0042b511  750b                      JNZ LAB_0042b51e
LAB_0042b513:
0042b513  8b4c2418                  MOV ECX,dword ptr [ESP + local_a8c]
0042b517  891cb568124500            MOV dword ptr [ESI*0x4 + 0x451268],EBX  ; DAT_0045126c
LAB_0042b51e:
0042b51e  391cb568124500            CMP dword ptr [ESI*0x4 + 0x451268],EBX  ; DAT_0045126c
0042b525  7507                      JNZ LAB_0042b52e
0042b527  837c243c01                CMP dword ptr [ESP + local_a68],0x1
0042b52c  7425                      JZ LAB_0042b553
LAB_0042b52e:
0042b52e  c704b56812450001000000    MOV dword ptr [ESI*0x4 + DAT_00451268],0x1  ; DAT_00451268, DAT_0045126c
LAB_0042b539:
0042b539  83c601                    ADD ESI,0x1
0042b53c  83c204                    ADD EDX,0x4
0042b53f  83fe08                    CMP ESI,0x8
0042b542  0f8c38ffffff              JL LAB_0042b480
0042b548  890d70d04400              MOV dword ptr [DAT_0044d070],ECX  ; DAT_0044d070
0042b54e  e917030000                JMP LAB_0042b86a
LAB_0042b553:
0042b553  8b07                      MOV EAX,dword ptr [EDI]
0042b555  83f802                    CMP EAX,0x2
0042b558  890d70d04400              MOV dword ptr [DAT_0044d070],ECX  ; DAT_0044d070
0042b55e  7416                      JZ LAB_0042b576
0042b560  83f803                    CMP EAX,0x3
0042b563  7411                      JZ LAB_0042b576
0042b565  53                        PUSH EBX
0042b566  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042b56b  e8c064fdff                CALL FUN_00401a30  ; FUN_00401a30
0042b570  8b0d70d04400              MOV ECX,dword ptr [DAT_0044d070]  ; DAT_0044d070
LAB_0042b576:
0042b576  3bcb                      CMP ECX,EBX
0042b578  b802000000                MOV EAX,0x2
0042b57d  a3c8124500                MOV [DAT_004512c8],EAX  ; DAT_004512c8
0042b582  0f85b4010000              JNZ LAB_0042b73c
0042b588  33c9                      XOR ECX,ECX
0042b58a  390d48124500              CMP dword ptr [DAT_00451248],ECX  ; DAT_00451248
0042b590  a36cd04400                MOV [DAT_0044d06c],EAX  ; DAT_0044d06c
0042b595  0f9cc1                    SETL CL
0042b598  33d2                      XOR EDX,EDX
0042b59a  39154c124500              CMP dword ptr [DAT_0045124c],EDX  ; DAT_0045124c
0042b5a0  8bdd                      MOV EBX,EBP
0042b5a2  0f9cc2                    SETL DL
0042b5a5  33c0                      XOR EAX,EAX
0042b5a7  390550124500              CMP dword ptr [DAT_00451250],EAX  ; DAT_00451250
0042b5ad  890d28124500              MOV dword ptr [DAT_00451228],ECX  ; DAT_00451228
0042b5b3  0f9cc0                    SETL AL
0042b5b6  33c9                      XOR ECX,ECX
0042b5b8  390d54124500              CMP dword ptr [DAT_00451254],ECX  ; DAT_00451254
0042b5be  89152c124500              MOV dword ptr [DAT_0045122c],EDX  ; DAT_0045122c
0042b5c4  0f9cc1                    SETL CL
0042b5c7  33d2                      XOR EDX,EDX
0042b5c9  391558124500              CMP dword ptr [DAT_00451258],EDX  ; DAT_00451258
0042b5cf  a330124500                MOV [DAT_00451230],EAX  ; DAT_00451230
0042b5d4  0f9cc2                    SETL DL
0042b5d7  33c0                      XOR EAX,EAX
0042b5d9  39055c124500              CMP dword ptr [DAT_0045125c],EAX  ; DAT_0045125c
0042b5df  890d34124500              MOV dword ptr [DAT_00451234],ECX  ; DAT_00451234
0042b5e5  0f9cc0                    SETL AL
0042b5e8  33c9                      XOR ECX,ECX
0042b5ea  390d60124500              CMP dword ptr [DAT_00451260],ECX  ; DAT_00451260
0042b5f0  891538124500              MOV dword ptr [DAT_00451238],EDX  ; DAT_00451238
0042b5f6  0f9cc1                    SETL CL
0042b5f9  33d2                      XOR EDX,EDX
0042b5fb  391564124500              CMP dword ptr [DAT_00451264],EDX  ; DAT_00451264
0042b601  c705c812450003000000      MOV dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
0042b60b  0f9cc2                    SETL DL
0042b60e  a33c124500                MOV [DAT_0045123c],EAX  ; DAT_0045123c
0042b613  33ed                      XOR EBP,EBP
0042b615  890d40124500              MOV dword ptr [DAT_00451240],ECX  ; DAT_00451240
0042b61b  891544124500              MOV dword ptr [DAT_00451244],EDX  ; DAT_00451244
LAB_0042b621:
0042b621  83bd2812450000            CMP dword ptr [EBP + DAT_00451228],0x0  ; DAT_00451228, DAT_0045122c
0042b628  0f84f8000000              JZ LAB_0042b726
0042b62e  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042b632  8b8ad4070000              MOV ECX,dword ptr [EDX + 0x7d4]
0042b638  b801000000                MOV EAX,0x1
0042b63d  33f6                      XOR ESI,ESI
0042b63f  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0042b645  0f8eae000000              JLE LAB_0042b6f9
0042b64b  8bd1                      MOV EDX,ECX
0042b64d  8b928023d804              MOV EDX,dword ptr [EDX + 0x4d82380]
0042b653  89542420                  MOV dword ptr [ESP + local_a84],EDX
0042b657  8d7904                    LEA EDI,[ECX + 0x4]
0042b65a  8d9b00000000              LEA EBX,[EBX]
LAB_0042b660:
0042b660  33c9                      XOR ECX,ECX
0042b662  390548124500              CMP dword ptr [DAT_00451248],EAX  ; DAT_00451248
0042b668  7505                      JNZ LAB_0042b66f
0042b66a  b901000000                MOV ECX,0x1
LAB_0042b66f:
0042b66f  39054c124500              CMP dword ptr [DAT_0045124c],EAX  ; DAT_0045124c
0042b675  7505                      JNZ LAB_0042b67c
0042b677  b901000000                MOV ECX,0x1
LAB_0042b67c:
0042b67c  390550124500              CMP dword ptr [DAT_00451250],EAX  ; DAT_00451250
0042b682  7505                      JNZ LAB_0042b689
0042b684  b901000000                MOV ECX,0x1
LAB_0042b689:
0042b689  390554124500              CMP dword ptr [DAT_00451254],EAX  ; DAT_00451254
0042b68f  7505                      JNZ LAB_0042b696
0042b691  b901000000                MOV ECX,0x1
LAB_0042b696:
0042b696  390558124500              CMP dword ptr [DAT_00451258],EAX  ; DAT_00451258
0042b69c  7505                      JNZ LAB_0042b6a3
0042b69e  b901000000                MOV ECX,0x1
LAB_0042b6a3:
0042b6a3  39055c124500              CMP dword ptr [DAT_0045125c],EAX  ; DAT_0045125c
0042b6a9  7505                      JNZ LAB_0042b6b0
0042b6ab  b901000000                MOV ECX,0x1
LAB_0042b6b0:
0042b6b0  390560124500              CMP dword ptr [DAT_00451260],EAX  ; DAT_00451260
0042b6b6  7505                      JNZ LAB_0042b6bd
0042b6b8  b901000000                MOV ECX,0x1
LAB_0042b6bd:
0042b6bd  390564124500              CMP dword ptr [DAT_00451264],EAX  ; DAT_00451264
0042b6c3  7505                      JNZ LAB_0042b6ca
0042b6c5  b901000000                MOV ECX,0x1
LAB_0042b6ca:
0042b6ca  8b17                      MOV EDX,dword ptr [EDI]
0042b6cc  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042b6d3  7514                      JNZ LAB_0042b6e9
0042b6d5  85c9                      TEST ECX,ECX
0042b6d7  7510                      JNZ LAB_0042b6e9
0042b6d9  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
0042b6e0  7d07                      JGE LAB_0042b6e9
0042b6e2  8944b444                  MOV dword ptr [ESP + ESI*0x4 + 0x44],EAX
0042b6e6  83c601                    ADD ESI,0x1
LAB_0042b6e9:
0042b6e9  83c001                    ADD EAX,0x1
0042b6ec  83c704                    ADD EDI,0x4
0042b6ef  3b442420                  CMP EAX,dword ptr [ESP + local_a84]
0042b6f3  0f8c67ffffff              JL LAB_0042b660
LAB_0042b6f9:
0042b6f9  56                        PUSH ESI
0042b6fa  68d7000000                PUSH 0xd7
0042b6ff  e86cbafeff                CALL FUN_00417170  ; FUN_00417170
0042b704  8b44844c                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x4c]
0042b708  8b4c241c                  MOV ECX,dword ptr [ESP + local_a90]
0042b70c  898548124500              MOV dword ptr [EBP + DAT_00451248],EAX  ; DAT_00451248
0042b712  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
0042b718  8b0b                      MOV ECX,dword ptr [EBX]
0042b71a  8b1482                    MOV EDX,dword ptr [EDX + EAX*0x4]
0042b71d  83c408                    ADD ESP,0x8
0042b720  899168030000              MOV dword ptr [ECX + 0x368],EDX
LAB_0042b726:
0042b726  83c504                    ADD EBP,0x4
0042b729  83c304                    ADD EBX,0x4
0042b72c  83fd20                    CMP EBP,0x20
0042b72f  0f8cecfeffff              JL LAB_0042b621
0042b735  33db                      XOR EBX,EBX
0042b737  e92e010000                JMP LAB_0042b86a
LAB_0042b73c:
0042b73c  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042b740  807a0400                  CMP byte ptr [EDX + 0x4],0x0
0042b744  8bc1                      MOV EAX,ECX
0042b746  751f                      JNZ LAB_0042b767
0042b748  3bcb                      CMP ECX,EBX
0042b74a  7e1b                      JLE LAB_0042b767
0042b74c  8d41ff                    LEA EAX,[ECX + -0x1]
0042b74f  8bd1                      MOV EDX,ECX
0042b751  2bd0                      SUB EDX,EAX
0042b753  891c95fc114500            MOV dword ptr [EDX*0x4 + 0x4511fc],EBX  ; DAT_00451200
0042b75a  ba0b000000                MOV EDX,0xb
0042b75f  891588124500              MOV dword ptr [DAT_00451288],EDX  ; DAT_00451288
0042b765  eb05                      JMP LAB_0042b76c
LAB_0042b767:
0042b767  ba0b000000                MOV EDX,0xb
LAB_0042b76c:
0042b76c  8b7c2414                  MOV EDI,dword ptr [ESP + local_a90]
0042b770  807f0500                  CMP byte ptr [EDI + 0x5],0x0
0042b774  751c                      JNZ LAB_0042b792
0042b776  3bc3                      CMP EAX,EBX
0042b778  7e18                      JLE LAB_0042b792
0042b77a  83e801                    SUB EAX,0x1
0042b77d  8be9                      MOV EBP,ECX
0042b77f  2be8                      SUB EBP,EAX
0042b781  c704adfc11450001000000    MOV dword ptr [EBP*0x4 + 0x4511fc],0x1  ; DAT_00451204, DAT_00451200
0042b78c  89158c124500              MOV dword ptr [DAT_0045128c],EDX  ; DAT_0045128c
LAB_0042b792:
0042b792  807f0600                  CMP byte ptr [EDI + 0x6],0x0
0042b796  751c                      JNZ LAB_0042b7b4
0042b798  3bc3                      CMP EAX,EBX
0042b79a  7e18                      JLE LAB_0042b7b4
0042b79c  83e801                    SUB EAX,0x1
0042b79f  8be9                      MOV EBP,ECX
0042b7a1  2be8                      SUB EBP,EAX
0042b7a3  c704adfc11450002000000    MOV dword ptr [EBP*0x4 + 0x4511fc],0x2  ; DAT_00451204
0042b7ae  891590124500              MOV dword ptr [DAT_00451290],EDX  ; DAT_00451290
LAB_0042b7b4:
0042b7b4  807f0700                  CMP byte ptr [EDI + 0x7],0x0
0042b7b8  751c                      JNZ LAB_0042b7d6
0042b7ba  3bc3                      CMP EAX,EBX
0042b7bc  7e18                      JLE LAB_0042b7d6
0042b7be  83e801                    SUB EAX,0x1
0042b7c1  8be9                      MOV EBP,ECX
0042b7c3  2be8                      SUB EBP,EAX
0042b7c5  c704adfc11450003000000    MOV dword ptr [EBP*0x4 + 0x4511fc],0x3  ; DAT_00451204
0042b7d0  891594124500              MOV dword ptr [DAT_00451294],EDX  ; DAT_00451294
LAB_0042b7d6:
0042b7d6  807f0800                  CMP byte ptr [EDI + 0x8],0x0
0042b7da  751c                      JNZ LAB_0042b7f8
0042b7dc  3bc3                      CMP EAX,EBX
0042b7de  7e18                      JLE LAB_0042b7f8
0042b7e0  83e801                    SUB EAX,0x1
0042b7e3  8be9                      MOV EBP,ECX
0042b7e5  2be8                      SUB EBP,EAX
0042b7e7  c704adfc11450004000000    MOV dword ptr [EBP*0x4 + 0x4511fc],0x4  ; DAT_00451204
0042b7f2  891598124500              MOV dword ptr [DAT_00451298],EDX  ; DAT_00451298
LAB_0042b7f8:
0042b7f8  807f0900                  CMP byte ptr [EDI + 0x9],0x0
0042b7fc  751c                      JNZ LAB_0042b81a
0042b7fe  3bc3                      CMP EAX,EBX
0042b800  7e18                      JLE LAB_0042b81a
0042b802  83e801                    SUB EAX,0x1
0042b805  8be9                      MOV EBP,ECX
0042b807  2be8                      SUB EBP,EAX
0042b809  c704adfc11450005000000    MOV dword ptr [EBP*0x4 + 0x4511fc],0x5  ; DAT_00451204
0042b814  89159c124500              MOV dword ptr [DAT_0045129c],EDX  ; DAT_0045129c
LAB_0042b81a:
0042b81a  807f0a00                  CMP byte ptr [EDI + 0xa],0x0
0042b81e  751c                      JNZ LAB_0042b83c
0042b820  3bc3                      CMP EAX,EBX
0042b822  7e18                      JLE LAB_0042b83c
0042b824  83e801                    SUB EAX,0x1
0042b827  8be9                      MOV EBP,ECX
0042b829  2be8                      SUB EBP,EAX
0042b82b  c704adfc11450006000000    MOV dword ptr [EBP*0x4 + 0x4511fc],0x6  ; DAT_00451204
0042b836  8915a0124500              MOV dword ptr [DAT_004512a0],EDX  ; DAT_004512a0
LAB_0042b83c:
0042b83c  807f0b00                  CMP byte ptr [EDI + 0xb],0x0
0042b840  7517                      JNZ LAB_0042b859
0042b842  3bc3                      CMP EAX,EBX
0042b844  7e13                      JLE LAB_0042b859
0042b846  2bc8                      SUB ECX,EAX
0042b848  c7048d0012450007000000    MOV dword ptr [ECX*0x4 + 0x451200],0x7  ; DAT_00451204
0042b853  8915a4124500              MOV dword ptr [DAT_004512a4],EDX  ; DAT_004512a4
LAB_0042b859:
0042b859  891dfc114500              MOV dword ptr [DAT_004511fc],EBX  ; DAT_004511fc
0042b85f  c704b56812450001000000    MOV dword ptr [ESI*0x4 + 0x451268],0x1  ; DAT_0045126c
LAB_0042b86a:
0042b86a  8b5c2430                  MOV EBX,dword ptr [ESP + local_a74]
0042b86e  8b6c2418                  MOV EBP,dword ptr [ESP + local_a8c]
0042b872  33ff                      XOR EDI,EDI
0042b874  be18010000                MOV ESI,0x118
0042b879  8da42400000000            LEA ESP,[ESP]
LAB_0042b880:
0042b880  57                        PUSH EDI
0042b881  8d842418080000            LEA EAX,[ESP + 0x818]
0042b888  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0042b88d  50                        PUSH EAX
0042b88e  ff1574714400              CALL dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0042b894  83c40c                    ADD ESP,0xc
0042b897  3bfb                      CMP EDI,EBX
0042b899  7c14                      JL LAB_0042b8af
0042b89b  3bfd                      CMP EDI,EBP
0042b89d  7f10                      JG LAB_0042b8af
0042b89f  681e010000                PUSH 0x11e
0042b8a4  8d4e06                    LEA ECX,[ESI + 0x6]
0042b8a7  51                        PUSH ECX
0042b8a8  68ffffff00                PUSH 0xffffff
0042b8ad  eb0e                      JMP LAB_0042b8bd
LAB_0042b8af:
0042b8af  681e010000                PUSH 0x11e
0042b8b4  8d4e06                    LEA ECX,[ESI + 0x6]
0042b8b7  51                        PUSH ECX
0042b8b8  685068c000                PUSH 0xc06850
LAB_0042b8bd:
0042b8bd  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042b8c2  682f479f00                PUSH 0x9f472f
0042b8c7  8d942424080000            LEA EDX,[ESP + 0x824]
0042b8ce  52                        PUSH EDX
0042b8cf  50                        PUSH EAX
0042b8d0  e8bb59fdff                CALL FUN_00401290  ; FUN_00401290
0042b8d5  83c418                    ADD ESP,0x18
0042b8d8  393d70d04400              CMP dword ptr [DAT_0044d070],EDI  ; DAT_0044d070
0042b8de  7556                      JNZ LAB_0042b936
0042b8e0  68ffffff00                PUSH 0xffffff
0042b8e5  6a01                      PUSH 0x1
0042b8e7  6a15                      PUSH 0x15
0042b8e9  681b010000                PUSH 0x11b
0042b8ee  56                        PUSH ESI
0042b8ef  e86c98feff                CALL FUN_00415160  ; FUN_00415160
0042b8f4  68ffffff00                PUSH 0xffffff
0042b8f9  6a15                      PUSH 0x15
0042b8fb  6a01                      PUSH 0x1
0042b8fd  681b010000                PUSH 0x11b
0042b902  56                        PUSH ESI
0042b903  e85898feff                CALL FUN_00415160  ; FUN_00415160
0042b908  68ffffff00                PUSH 0xffffff
0042b90d  6a01                      PUSH 0x1
0042b90f  6a15                      PUSH 0x15
0042b911  682f010000                PUSH 0x12f
0042b916  56                        PUSH ESI
0042b917  e84498feff                CALL FUN_00415160  ; FUN_00415160
0042b91c  68ffffff00                PUSH 0xffffff
0042b921  6a15                      PUSH 0x15
0042b923  6a01                      PUSH 0x1
0042b925  8d4e14                    LEA ECX,[ESI + 0x14]
0042b928  681b010000                PUSH 0x11b
0042b92d  51                        PUSH ECX
0042b92e  e82d98feff                CALL FUN_00415160  ; FUN_00415160
0042b933  83c450                    ADD ESP,0x50
LAB_0042b936:
0042b936  83c61e                    ADD ESI,0x1e
0042b939  83c701                    ADD EDI,0x1
0042b93c  81feea010000              CMP ESI,0x1ea
0042b942  0f8e38ffffff              JLE LAB_0042b880
0042b948  a1c8124500                MOV EAX,[DAT_004512c8]  ; DAT_004512c8
LAB_0042b94d:
0042b94d  83f802                    CMP EAX,0x2
0042b950  8b7c243c                  MOV EDI,dword ptr [ESP + local_a68]
0042b954  740e                      JZ LAB_0042b964
0042b956  83f803                    CMP EAX,0x3
0042b959  0f8557270000              JNZ LAB_0042e0b6
0042b95f  a1c8124500                MOV EAX,[DAT_004512c8]  ; DAT_004512c8
LAB_0042b964:
0042b964  33c9                      XOR ECX,ECX
0042b966  83f802                    CMP EAX,0x2
0042b969  894c2434                  MOV dword ptr [ESP + local_a70],ECX
0042b96d  894c2428                  MOV dword ptr [ESP + local_a7c],ECX
0042b971  894c2438                  MOV dword ptr [ESP + local_a6c],ECX
0042b975  894c242c                  MOV dword ptr [ESP + local_a78],ECX
0042b979  894c2430                  MOV dword ptr [ESP + local_a74],ECX
0042b97d  0f85ff000000              JNZ LAB_0042ba82
0042b983  8b4c2414                  MOV ECX,dword ptr [ESP + local_a90]
0042b987  8d4104                    LEA EAX,[ECX + 0x4]
0042b98a  8bf0                      MOV ESI,EAX
0042b98c  b868124500                MOV EAX,DAT_00451268  ; DAT_00451268
0042b991  8d9194010000              LEA EDX,[ECX + 0x194]
LAB_0042b997:
0042b997  803e00                    CMP byte ptr [ESI],0x0
0042b99a  0f84ce000000              JZ LAB_0042ba6e
0042b9a0  8b0a                      MOV ECX,dword ptr [EDX]
0042b9a2  80b9cd00000000            CMP byte ptr [ECX + 0xcd],0x0
0042b9a9  741d                      JZ LAB_0042b9c8
0042b9ab  833800                    CMP dword ptr [EAX],0x0  ; DAT_00451268, DAT_0045126c
0042b9ae  750d                      JNZ LAB_0042b9bd
0042b9b0  83ff02                    CMP EDI,0x2
0042b9b3  7508                      JNZ LAB_0042b9bd
0042b9b5  c744243401000000          MOV dword ptr [ESP + local_a70],0x1
LAB_0042b9bd:
0042b9bd  c70001000000              MOV dword ptr [EAX],0x1  ; DAT_00451268, DAT_0045126c
0042b9c3  e9a6000000                JMP LAB_0042ba6e
LAB_0042b9c8:
0042b9c8  80b9ce00000000            CMP byte ptr [ECX + 0xce],0x0
0042b9cf  740b                      JZ LAB_0042b9dc
0042b9d1  c70001000000              MOV dword ptr [EAX],0x1  ; DAT_0045126c
0042b9d7  e992000000                JMP LAB_0042ba6e
LAB_0042b9dc:
0042b9dc  80b9d000000000            CMP byte ptr [ECX + 0xd0],0x0
0042b9e3  741a                      JZ LAB_0042b9ff
0042b9e5  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042b9e8  750d                      JNZ LAB_0042b9f7
0042b9ea  83ff02                    CMP EDI,0x2
0042b9ed  7508                      JNZ LAB_0042b9f7
0042b9ef  c744243801000000          MOV dword ptr [ESP + local_a6c],0x1
LAB_0042b9f7:
0042b9f7  c70001000000              MOV dword ptr [EAX],0x1  ; DAT_0045126c
0042b9fd  eb6f                      JMP LAB_0042ba6e
LAB_0042b9ff:
0042b9ff  80b9cf00000000            CMP byte ptr [ECX + 0xcf],0x0
0042ba06  741a                      JZ LAB_0042ba22
0042ba08  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042ba0b  750d                      JNZ LAB_0042ba1a
0042ba0d  83ff02                    CMP EDI,0x2
0042ba10  7508                      JNZ LAB_0042ba1a
0042ba12  c744242801000000          MOV dword ptr [ESP + local_a7c],0x1
LAB_0042ba1a:
0042ba1a  c70001000000              MOV dword ptr [EAX],0x1  ; DAT_0045126c
0042ba20  eb4c                      JMP LAB_0042ba6e
LAB_0042ba22:
0042ba22  80b9d100000000            CMP byte ptr [ECX + 0xd1],0x0
0042ba29  741a                      JZ LAB_0042ba45
0042ba2b  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042ba2e  750d                      JNZ LAB_0042ba3d
0042ba30  83ff02                    CMP EDI,0x2
0042ba33  7508                      JNZ LAB_0042ba3d
0042ba35  c744242c01000000          MOV dword ptr [ESP + local_a78],0x1
LAB_0042ba3d:
0042ba3d  c70001000000              MOV dword ptr [EAX],0x1  ; DAT_0045126c
0042ba43  eb29                      JMP LAB_0042ba6e
LAB_0042ba45:
0042ba45  80b9d200000000            CMP byte ptr [ECX + 0xd2],0x0
0042ba4c  741a                      JZ LAB_0042ba68
0042ba4e  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042ba51  750d                      JNZ LAB_0042ba60
0042ba53  83ff02                    CMP EDI,0x2
0042ba56  7508                      JNZ LAB_0042ba60
0042ba58  c744243001000000          MOV dword ptr [ESP + local_a74],0x1
LAB_0042ba60:
0042ba60  c70001000000              MOV dword ptr [EAX],0x1  ; DAT_0045126c
0042ba66  eb06                      JMP LAB_0042ba6e
LAB_0042ba68:
0042ba68  c70000000000              MOV dword ptr [EAX],0x0  ; DAT_0045126c
LAB_0042ba6e:
0042ba6e  83c004                    ADD EAX,0x4
0042ba71  83c601                    ADD ESI,0x1
0042ba74  83c204                    ADD EDX,0x4
0042ba77  3d88124500                CMP EAX,DAT_00451288  ; DAT_00451288
0042ba7c  0f8c15ffffff              JL LAB_0042b997
LAB_0042ba82:
0042ba82  33db                      XOR EBX,EBX
0042ba84  391d70d04400              CMP dword ptr [DAT_0044d070],EBX  ; DAT_0044d070
0042ba8a  0f8e00030000              JLE LAB_0042bd90
0042ba90  8b7c2414                  MOV EDI,dword ptr [ESP + local_a90]
LAB_0042ba94:
0042ba94  8b349d00124500            MOV ESI,dword ptr [EBX*0x4 + DAT_00451200]  ; DAT_00451200, DAT_00451204
0042ba9b  833cb5881245000b          CMP dword ptr [ESI*0x4 + DAT_00451288],0xb  ; DAT_00451288
0042baa3  0f8efa000000              JLE LAB_0042bba3
0042baa9  8bc6                      MOV EAX,ESI
0042baab  99                        CDQ
0042baac  83e203                    AND EDX,0x3
0042baaf  03c2                      ADD EAX,EDX
0042bab1  8bf8                      MOV EDI,EAX
0042bab3  c1ff02                    SAR EDI,0x2
0042bab6  69ffd4000000              IMUL EDI,EDI,0xd4
0042babc  833cb54812450000          CMP dword ptr [ESI*0x4 + DAT_00451248],0x0  ; DAT_00451248
0042bac4  8bee                      MOV EBP,ESI
0042bac6  7c7b                      JL LAB_0042bb43
0042bac8  81e503000080              AND EBP,0x80000003
0042bace  7905                      JNS LAB_0042bad5
0042bad0  4d                        DEC EBP
0042bad1  83cdfc                    OR EBP,0xfffffffc
0042bad4  45                        INC EBP
LAB_0042bad5:
0042bad5  8b542424                  MOV EDX,dword ptr [ESP + local_a80]
0042bad9  69ed99000000              IMUL EBP,EBP,0x99
0042badf  52                        PUSH EDX
0042bae0  8b542418                  MOV EDX,dword ptr [ESP + local_a90]
0042bae4  6a00                      PUSH 0x0
0042bae6  6a00                      PUSH 0x0
0042bae8  6aff                      PUSH -0x1
0042baea  8d475e                    LEA EAX,[EDI + 0x5e]
0042baed  50                        PUSH EAX
0042baee  8b84b294010000            MOV EAX,dword ptr [EDX + ESI*0x4 + 0x194]
0042baf5  8d8d93000000              LEA ECX,[EBP + 0x93]
0042bafb  51                        PUSH ECX
0042bafc  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042bb02  8b89fc060000              MOV ECX,dword ptr [ECX + 0x6fc]
0042bb08  e803350100                CALL FUN_0043f010  ; FUN_0043f010
0042bb0d  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042bb11  8b84b294010000            MOV EAX,dword ptr [EDX + ESI*0x4 + 0x194]
0042bb18  8b8868030000              MOV ECX,dword ptr [EAX + 0x368]
0042bb1e  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042bb24  81c7f1000000              ADD EDI,0xf1
0042bb2a  57                        PUSH EDI
0042bb2b  81c5b1000000              ADD EBP,0xb1
0042bb31  55                        PUSH EBP
0042bb32  68ff9b9b00                PUSH 0x9b9bff
0042bb37  6a00                      PUSH 0x0
0042bb39  81c124530200              ADD ECX,0x25324
0042bb3f  51                        PUSH ECX
0042bb40  52                        PUSH EDX
0042bb41  eb54                      JMP LAB_0042bb97
LAB_0042bb43:
0042bb43  81e503000080              AND EBP,0x80000003
0042bb49  7905                      JNS LAB_0042bb50
0042bb4b  4d                        DEC EBP
0042bb4c  83cdfc                    OR EBP,0xfffffffc
0042bb4f  45                        INC EBP
LAB_0042bb50:
0042bb50  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042bb54  69ed99000000              IMUL EBP,EBP,0x99
0042bb5a  50                        PUSH EAX
0042bb5b  6a00                      PUSH 0x0
0042bb5d  6a00                      PUSH 0x0
0042bb5f  6aff                      PUSH -0x1
0042bb61  8d4f5e                    LEA ECX,[EDI + 0x5e]
0042bb64  51                        PUSH ECX
0042bb65  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
0042bb6b  8d9593000000              LEA EDX,[EBP + 0x93]
0042bb71  52                        PUSH EDX
0042bb72  e899340100                CALL FUN_0043f010  ; FUN_0043f010
0042bb77  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042bb7c  81c7f1000000              ADD EDI,0xf1
0042bb82  57                        PUSH EDI
0042bb83  81c5b1000000              ADD EBP,0xb1
0042bb89  55                        PUSH EBP
0042bb8a  68ff9b9b00                PUSH 0x9b9bff
0042bb8f  6a00                      PUSH 0x0
0042bb91  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
0042bb96  50                        PUSH EAX
LAB_0042bb97:
0042bb97  e8f456fdff                CALL FUN_00401290  ; FUN_00401290
0042bb9c  8b7c242c                  MOV EDI,dword ptr [ESP + local_a90]
0042bba0  83c418                    ADD ESP,0x18
LAB_0042bba3:
0042bba3  833cb5881245000c          CMP dword ptr [ESI*0x4 + DAT_00451288],0xc  ; DAT_00451288
0042bbab  0f8ed0010000              JLE LAB_0042bd81
0042bbb1  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
0042bbb8  83b96403000000            CMP dword ptr [ECX + 0x364],0x0
0042bbbf  754d                      JNZ LAB_0042bc0e
0042bbc1  8bc6                      MOV EAX,ESI
0042bbc3  99                        CDQ
0042bbc4  83e203                    AND EDX,0x3
0042bbc7  03c2                      ADD EAX,EDX
0042bbc9  c1f802                    SAR EAX,0x2
0042bbcc  69c0d4000000              IMUL EAX,EAX,0xd4
0042bbd2  0507010000                ADD EAX,0x107
0042bbd7  8bd6                      MOV EDX,ESI
0042bbd9  81e203000080              AND EDX,0x80000003
0042bbdf  50                        PUSH EAX
0042bbe0  7905                      JNS LAB_0042bbe7
0042bbe2  4a                        DEC EDX
0042bbe3  83cafc                    OR EDX,0xfffffffc
0042bbe6  42                        INC EDX
LAB_0042bbe7:
0042bbe7  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042bbec  69d299000000              IMUL EDX,EDX,0x99
0042bbf2  81c2a7000000              ADD EDX,0xa7
0042bbf8  52                        PUSH EDX
0042bbf9  68ff9b9b00                PUSH 0x9b9bff
0042bbfe  6a00                      PUSH 0x0
0042bc00  68449a4400                PUSH s_Independent_00449a44  ; s_Independent_00449a44, str="Independent"
0042bc05  50                        PUSH EAX
0042bc06  e88556fdff                CALL FUN_00401290  ; FUN_00401290
0042bc0b  83c418                    ADD ESP,0x18
LAB_0042bc0e:
0042bc0e  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
0042bc15  83b96403000001            CMP dword ptr [ECX + 0x364],0x1
0042bc1c  754d                      JNZ LAB_0042bc6b
0042bc1e  8bc6                      MOV EAX,ESI
0042bc20  99                        CDQ
0042bc21  83e203                    AND EDX,0x3
0042bc24  03c2                      ADD EAX,EDX
0042bc26  c1f802                    SAR EAX,0x2
0042bc29  69c0d4000000              IMUL EAX,EAX,0xd4
0042bc2f  0507010000                ADD EAX,0x107
0042bc34  8bd6                      MOV EDX,ESI
0042bc36  81e203000080              AND EDX,0x80000003
0042bc3c  50                        PUSH EAX
0042bc3d  7905                      JNS LAB_0042bc44
0042bc3f  4a                        DEC EDX
0042bc40  83cafc                    OR EDX,0xfffffffc
0042bc43  42                        INC EDX
LAB_0042bc44:
0042bc44  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042bc49  69d299000000              IMUL EDX,EDX,0x99
0042bc4f  81c2bb000000              ADD EDX,0xbb
0042bc55  52                        PUSH EDX
0042bc56  68ff9b9b00                PUSH 0x9b9bff
0042bc5b  6a00                      PUSH 0x0
0042bc5d  68689a4400                PUSH s_Team_1_00449a68  ; s_Team_1_00449a68, str="Team 1"
0042bc62  50                        PUSH EAX
0042bc63  e82856fdff                CALL FUN_00401290  ; FUN_00401290
0042bc68  83c418                    ADD ESP,0x18
LAB_0042bc6b:
0042bc6b  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
0042bc72  83b96403000002            CMP dword ptr [ECX + 0x364],0x2
0042bc79  754d                      JNZ LAB_0042bcc8
0042bc7b  8bc6                      MOV EAX,ESI
0042bc7d  99                        CDQ
0042bc7e  83e203                    AND EDX,0x3
0042bc81  03c2                      ADD EAX,EDX
0042bc83  c1f802                    SAR EAX,0x2
0042bc86  69c0d4000000              IMUL EAX,EAX,0xd4
0042bc8c  0507010000                ADD EAX,0x107
0042bc91  8bd6                      MOV EDX,ESI
0042bc93  81e203000080              AND EDX,0x80000003
0042bc99  50                        PUSH EAX
0042bc9a  7905                      JNS LAB_0042bca1
0042bc9c  4a                        DEC EDX
0042bc9d  83cafc                    OR EDX,0xfffffffc
0042bca0  42                        INC EDX
LAB_0042bca1:
0042bca1  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042bca6  69d299000000              IMUL EDX,EDX,0x99
0042bcac  81c2bb000000              ADD EDX,0xbb
0042bcb2  52                        PUSH EDX
0042bcb3  68ff9b9b00                PUSH 0x9b9bff
0042bcb8  6a00                      PUSH 0x0
0042bcba  68609a4400                PUSH s_Team_2_00449a60  ; s_Team_2_00449a60, str="Team 2"
0042bcbf  50                        PUSH EAX
0042bcc0  e8cb55fdff                CALL FUN_00401290  ; FUN_00401290
0042bcc5  83c418                    ADD ESP,0x18
LAB_0042bcc8:
0042bcc8  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
0042bccf  83b96403000003            CMP dword ptr [ECX + 0x364],0x3
0042bcd6  754d                      JNZ LAB_0042bd25
0042bcd8  8bc6                      MOV EAX,ESI
0042bcda  99                        CDQ
0042bcdb  83e203                    AND EDX,0x3
0042bcde  03c2                      ADD EAX,EDX
0042bce0  c1f802                    SAR EAX,0x2
0042bce3  69c0d4000000              IMUL EAX,EAX,0xd4
0042bce9  0507010000                ADD EAX,0x107
0042bcee  8bd6                      MOV EDX,ESI
0042bcf0  81e203000080              AND EDX,0x80000003
0042bcf6  50                        PUSH EAX
0042bcf7  7905                      JNS LAB_0042bcfe
0042bcf9  4a                        DEC EDX
0042bcfa  83cafc                    OR EDX,0xfffffffc
0042bcfd  42                        INC EDX
LAB_0042bcfe:
0042bcfe  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042bd03  69d299000000              IMUL EDX,EDX,0x99
0042bd09  81c2bb000000              ADD EDX,0xbb
0042bd0f  52                        PUSH EDX
0042bd10  68ff9b9b00                PUSH 0x9b9bff
0042bd15  6a00                      PUSH 0x0
0042bd17  68589a4400                PUSH s_Team_3_00449a58  ; s_Team_3_00449a58, str="Team 3"
0042bd1c  50                        PUSH EAX
0042bd1d  e86e55fdff                CALL FUN_00401290  ; FUN_00401290
0042bd22  83c418                    ADD ESP,0x18
LAB_0042bd25:
0042bd25  8b8cb794010000            MOV ECX,dword ptr [EDI + ESI*0x4 + 0x194]
0042bd2c  83b96403000004            CMP dword ptr [ECX + 0x364],0x4
0042bd33  754c                      JNZ LAB_0042bd81
0042bd35  8bc6                      MOV EAX,ESI
0042bd37  99                        CDQ
0042bd38  83e203                    AND EDX,0x3
0042bd3b  03c2                      ADD EAX,EDX
0042bd3d  c1f802                    SAR EAX,0x2
0042bd40  69c0d4000000              IMUL EAX,EAX,0xd4
0042bd46  0507010000                ADD EAX,0x107
0042bd4b  81e603000080              AND ESI,0x80000003
0042bd51  50                        PUSH EAX
0042bd52  7905                      JNS LAB_0042bd59
0042bd54  4e                        DEC ESI
0042bd55  83cefc                    OR ESI,0xfffffffc
0042bd58  46                        INC ESI
LAB_0042bd59:
0042bd59  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042bd5f  69f699000000              IMUL ESI,ESI,0x99
0042bd65  81c6bb000000              ADD ESI,0xbb
0042bd6b  56                        PUSH ESI
0042bd6c  68ff9b9b00                PUSH 0x9b9bff
0042bd71  6a00                      PUSH 0x0
0042bd73  68509a4400                PUSH s_Team_4_00449a50  ; s_Team_4_00449a50, str="Team 4"
0042bd78  52                        PUSH EDX
0042bd79  e81255fdff                CALL FUN_00401290  ; FUN_00401290
0042bd7e  83c418                    ADD ESP,0x18
LAB_0042bd81:
0042bd81  83c301                    ADD EBX,0x1
0042bd84  3b1d70d04400              CMP EBX,dword ptr [DAT_0044d070]  ; DAT_0044d070
0042bd8a  0f8c04fdffff              JL LAB_0042ba94
LAB_0042bd90:
0042bd90  a1fc114500                MOV EAX,[DAT_004511fc]  ; DAT_004511fc
0042bd95  8b2c8500124500            MOV EBP,dword ptr [EAX*0x4 + DAT_00451200]  ; DAT_00451200
0042bd9c  833cad881245000b          CMP dword ptr [EBP*0x4 + DAT_00451288],0xb  ; DAT_00451288
0042bda4  0f8515060000              JNZ LAB_0042c3bf
0042bdaa  8bc5                      MOV EAX,EBP
0042bdac  99                        CDQ
0042bdad  83e203                    AND EDX,0x3
0042bdb0  03c2                      ADD EAX,EDX
0042bdb2  8bf0                      MOV ESI,EAX
0042bdb4  c1fe02                    SAR ESI,0x2
0042bdb7  69f6d4000000              IMUL ESI,ESI,0xd4
0042bdbd  833cad4812450000          CMP dword ptr [EBP*0x4 + DAT_00451248],0x0  ; DAT_00451248
0042bdc5  8bfd                      MOV EDI,EBP
0042bdc7  0f8cac000000              JL LAB_0042be79
0042bdcd  81e703000080              AND EDI,0x80000003
0042bdd3  7905                      JNS LAB_0042bdda
0042bdd5  4f                        DEC EDI
0042bdd6  83cffc                    OR EDI,0xfffffffc
0042bdd9  47                        INC EDI
LAB_0042bdda:
0042bdda  8b442424                  MOV EAX,dword ptr [ESP + local_a80]
0042bdde  69ff99000000              IMUL EDI,EDI,0x99
0042bde4  50                        PUSH EAX
0042bde5  8b442418                  MOV EAX,dword ptr [ESP + local_a90]
0042bde9  6a00                      PUSH 0x0
0042bdeb  6a00                      PUSH 0x0
0042bded  6aff                      PUSH -0x1
0042bdef  8d4e5e                    LEA ECX,[ESI + 0x5e]
0042bdf2  51                        PUSH ECX
0042bdf3  8b8ca894010000            MOV ECX,dword ptr [EAX + EBP*0x4 + 0x194]
0042bdfa  8d9793000000              LEA EDX,[EDI + 0x93]
0042be00  52                        PUSH EDX
0042be01  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042be07  8b8afc060000              MOV ECX,dword ptr [EDX + 0x6fc]
0042be0d  e8fe310100                CALL FUN_0043f010  ; FUN_0043f010
0042be12  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042be18  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042be1d  f7eb                      IMUL EBX
0042be1f  8bc2                      MOV EAX,EDX
0042be21  c1e81f                    SHR EAX,0x1f
0042be24  03c2                      ADD EAX,EDX
0042be26  b14c                      MOV CL,0x4c
0042be28  f6e9                      IMUL CL
0042be2a  8ac8                      MOV CL,AL
0042be2c  8ac3                      MOV AL,BL
0042be2e  b21e                      MOV DL,0x1e
0042be30  f6ea                      IMUL DL
0042be32  02c8                      ADD CL,AL
0042be34  8ac1                      MOV AL,CL
0042be36  0446                      ADD AL,0x46
0042be38  0fb6d0                    MOVZX EDX,AL
0042be3b  80c119                    ADD CL,0x19
0042be3e  81ca00ff0000              OR EDX,0xff00
0042be44  0fb6c1                    MOVZX EAX,CL
0042be47  8b4c2414                  MOV ECX,dword ptr [ESP + local_a90]
0042be4b  81c6f1000000              ADD ESI,0xf1
0042be51  56                        PUSH ESI
0042be52  c1e208                    SHL EDX,0x8
0042be55  81c7b1000000              ADD EDI,0xb1
0042be5b  0bd0                      OR EDX,EAX
0042be5d  57                        PUSH EDI
0042be5e  52                        PUSH EDX
0042be5f  8b94a994010000            MOV EDX,dword ptr [ECX + EBP*0x4 + 0x194]
0042be66  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042be6c  6a00                      PUSH 0x0
0042be6e  0524530200                ADD EAX,0x25324
0042be73  50                        PUSH EAX
0042be74  e984000000                JMP LAB_0042befd
LAB_0042be79:
0042be79  81e703000080              AND EDI,0x80000003
0042be7f  7905                      JNS LAB_0042be86
0042be81  4f                        DEC EDI
0042be82  83cffc                    OR EDI,0xfffffffc
0042be85  47                        INC EDI
LAB_0042be86:
0042be86  8b542424                  MOV EDX,dword ptr [ESP + local_a80]
0042be8a  69ff99000000              IMUL EDI,EDI,0x99
0042be90  52                        PUSH EDX
0042be91  6a00                      PUSH 0x0
0042be93  6a00                      PUSH 0x0
0042be95  6aff                      PUSH -0x1
0042be97  8d465e                    LEA EAX,[ESI + 0x5e]
0042be9a  50                        PUSH EAX
0042be9b  8d8f93000000              LEA ECX,[EDI + 0x93]
0042bea1  51                        PUSH ECX
0042bea2  8b0d84fd4400              MOV ECX,dword ptr [DAT_0044fd84]  ; DAT_0044fd84
0042bea8  e863310100                CALL FUN_0043f010  ; FUN_0043f010
0042bead  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042beb3  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042beb8  f7eb                      IMUL EBX
0042beba  8bc2                      MOV EAX,EDX
0042bebc  c1e81f                    SHR EAX,0x1f
0042bebf  03c2                      ADD EAX,EDX
0042bec1  b24c                      MOV DL,0x4c
0042bec3  f6ea                      IMUL DL
0042bec5  8ac8                      MOV CL,AL
0042bec7  8ac3                      MOV AL,BL
0042bec9  b21e                      MOV DL,0x1e
0042becb  f6ea                      IMUL DL
0042becd  02c8                      ADD CL,AL
0042becf  8ac1                      MOV AL,CL
0042bed1  0446                      ADD AL,0x46
0042bed3  0fb6d0                    MOVZX EDX,AL
0042bed6  80c119                    ADD CL,0x19
0042bed9  81c6f1000000              ADD ESI,0xf1
0042bedf  56                        PUSH ESI
0042bee0  81ca00ff0000              OR EDX,0xff00
0042bee6  0fb6c1                    MOVZX EAX,CL
0042bee9  81c7b1000000              ADD EDI,0xb1
0042beef  57                        PUSH EDI
0042bef0  c1e208                    SHL EDX,0x8
0042bef3  0bd0                      OR EDX,EAX
0042bef5  52                        PUSH EDX
0042bef6  6a00                      PUSH 0x0
0042bef8  68709a4400                PUSH s_Random_00449a70  ; s_Random_00449a70, str=" Random"
LAB_0042befd:
0042befd  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042bf03  51                        PUSH ECX
0042bf04  e88753fdff                CALL FUN_00401290  ; FUN_00401290
0042bf09  8b3d28844500              MOV EDI,dword ptr [DAT_00458428]  ; DAT_00458428
0042bf0f  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042bf13  83c418                    ADD ESP,0x18
0042bf16  83ceff                    OR ESI,0xffffffff
0042bf19  837c243800                CMP dword ptr [ESP + local_a6c],0x0
0042bf1e  7473                      JZ LAB_0042bf93
LAB_0042bf20:
0042bf20  8304ad4812450001          ADD dword ptr [EBP*0x4 + DAT_00451248],0x1  ; DAT_00451248
0042bf28  8b0cad48124500            MOV ECX,dword ptr [EBP*0x4 + DAT_00451248]  ; DAT_00451248
0042bf2f  8b83d4070000              MOV EAX,dword ptr [EBX + 0x7d4]
0042bf35  3b888023d804              CMP ECX,dword ptr [EAX + 0x4d82380]
0042bf3b  0f8dda000000              JGE LAB_0042c01b
0042bf41  3bce                      CMP ECX,ESI
0042bf43  744e                      JZ LAB_0042bf93
0042bf45  8b0488                    MOV EAX,dword ptr [EAX + ECX*0x4]
0042bf48  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042bf4f  75cf                      JNZ LAB_0042bf20
0042bf51  8b90f4060000              MOV EDX,dword ptr [EAX + 0x6f4]
0042bf57  b867666666                MOV EAX,0x66666667
0042bf5c  f7ea                      IMUL EDX
0042bf5e  c1fa02                    SAR EDX,0x2
0042bf61  8bc2                      MOV EAX,EDX
0042bf63  c1e81f                    SHR EAX,0x1f
0042bf66  03c2                      ADD EAX,EDX
0042bf68  83f805                    CMP EAX,0x5
0042bf6b  7405                      JZ LAB_0042bf72
0042bf6d  83f803                    CMP EAX,0x3
0042bf70  7505                      JNZ LAB_0042bf77
LAB_0042bf72:
0042bf72  83ff01                    CMP EDI,0x1
0042bf75  75a9                      JNZ LAB_0042bf20
LAB_0042bf77:
0042bf77  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0042bf7d  8b84ab94010000            MOV EAX,dword ptr [EBX + EBP*0x4 + 0x194]
0042bf84  8b0c8a                    MOV ECX,dword ptr [EDX + ECX*0x4]
0042bf87  898868030000              MOV dword ptr [EAX + 0x368],ECX
0042bf8d  8b3d28844500              MOV EDI,dword ptr [DAT_00458428]  ; DAT_00458428
LAB_0042bf93:
0042bf93  837c242800                CMP dword ptr [ESP + local_a7c],0x0
0042bf98  0f84a6000000              JZ LAB_0042c044
0042bf9e  0134ad48124500            ADD dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
0042bfa5  3934ad48124500            CMP dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
0042bfac  0f8492000000              JZ LAB_0042c044
LAB_0042bfb2:
0042bfb2  7d16                      JGE LAB_0042bfca
0042bfb4  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0042bfba  8b828023d804              MOV EAX,dword ptr [EDX + 0x4d82380]
0042bfc0  83e801                    SUB EAX,0x1
0042bfc3  8904ad48124500            MOV dword ptr [EBP*0x4 + DAT_00451248],EAX  ; DAT_00451248
LAB_0042bfca:
0042bfca  8b0cad48124500            MOV ECX,dword ptr [EBP*0x4 + DAT_00451248]  ; DAT_00451248
0042bfd1  8b93d4070000              MOV EDX,dword ptr [EBX + 0x7d4]
0042bfd7  8b048a                    MOV EAX,dword ptr [EDX + ECX*0x4]
0042bfda  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042bfe1  7526                      JNZ LAB_0042c009
0042bfe3  8b88f4060000              MOV ECX,dword ptr [EAX + 0x6f4]
0042bfe9  b867666666                MOV EAX,0x66666667
0042bfee  f7e9                      IMUL ECX
0042bff0  c1fa02                    SAR EDX,0x2
0042bff3  8bc2                      MOV EAX,EDX
0042bff5  c1e81f                    SHR EAX,0x1f
0042bff8  03c2                      ADD EAX,EDX
0042bffa  83f805                    CMP EAX,0x5
0042bffd  7405                      JZ LAB_0042c004
0042bfff  83f803                    CMP EAX,0x3
0042c002  7523                      JNZ LAB_0042c027
LAB_0042c004:
0042c004  83ff01                    CMP EDI,0x1
0042c007  741e                      JZ LAB_0042c027
LAB_0042c009:
0042c009  0134ad48124500            ADD dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
0042c010  3934ad48124500            CMP dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
0042c017  7599                      JNZ LAB_0042bfb2
0042c019  eb29                      JMP LAB_0042c044
LAB_0042c01b:
0042c01b  8934ad48124500            MOV dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
0042c022  e96cffffff                JMP LAB_0042bf93
LAB_0042c027:
0042c027  8b04ad48124500            MOV EAX,dword ptr [EBP*0x4 + DAT_00451248]  ; DAT_00451248
0042c02e  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042c034  8b94ab94010000            MOV EDX,dword ptr [EBX + EBP*0x4 + 0x194]
0042c03b  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0042c03e  898268030000              MOV dword ptr [EDX + 0x368],EAX
LAB_0042c044:
0042c044  837c243400                CMP dword ptr [ESP + local_a70],0x0
0042c049  7407                      JZ LAB_0042c052
0042c04b  8934ad48124500            MOV dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
LAB_0042c052:
0042c052  833d2012450001            CMP dword ptr [DAT_00451220],0x1  ; DAT_00451220
0042c059  8b7c241c                  MOV EDI,dword ptr [ESP + local_a88]
0042c05d  7530                      JNZ LAB_0042c08f
0042c05f  8934ad48124500            MOV dword ptr [EBP*0x4 + DAT_00451248],ESI  ; DAT_00451248
0042c066  833f02                    CMP dword ptr [EDI],0x2
0042c069  be0b000000                MOV ESI,0xb
0042c06e  7407                      JZ LAB_0042c077
0042c070  8934ad88124500            MOV dword ptr [EBP*0x4 + DAT_00451288],ESI  ; DAT_00451288
LAB_0042c077:
0042c077  833f01                    CMP dword ptr [EDI],0x1
0042c07a  7507                      JNZ LAB_0042c083
0042c07c  8934ad88124500            MOV dword ptr [EBP*0x4 + DAT_00451288],ESI  ; DAT_00451288
LAB_0042c083:
0042c083  c7052012450000000000      MOV dword ptr [DAT_00451220],0x0  ; DAT_00451220
0042c08d  eb05                      JMP LAB_0042c094
LAB_0042c08f:
0042c08f  be0b000000                MOV ESI,0xb
LAB_0042c094:
0042c094  837c242c00                CMP dword ptr [ESP + local_a78],0x0
0042c099  0f8448020000              JZ LAB_0042c2e7
0042c09f  6a00                      PUSH 0x0
0042c0a1  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0042c0a6  e88559fdff                CALL FUN_00401a30  ; FUN_00401a30
0042c0ab  8d2cad88124500            LEA EBP,[EBP*0x4 + DAT_00451288]  ; DAT_00451288
0042c0b2  c745000c000000            MOV dword ptr [EBP],offset DAT_00451288  ; DAT_00451288
0042c0b9  833f01                    CMP dword ptr [EDI],0x1
0042c0bc  c744242c00000000          MOV dword ptr [ESP + local_a78],0x0
0042c0c4  0f851d020000              JNZ LAB_0042c2e7
0042c0ca  a1fc114500                MOV EAX,[DAT_004511fc]  ; DAT_004511fc
0042c0cf  8b0c8500124500            MOV ECX,dword ptr [EAX*0x4 + DAT_00451200]  ; DAT_00451200
0042c0d6  c745000d000000            MOV dword ptr [EBP],offset DAT_00451288  ; DAT_00451288
0042c0dd  33ed                      XOR EBP,EBP
0042c0df  392c8d48124500            CMP dword ptr [ECX*0x4 + DAT_00451248],EBP  ; DAT_00451248
0042c0e6  892d20124500              MOV dword ptr [DAT_00451220],EBP  ; DAT_00451220
0042c0ec  7d0a                      JGE LAB_0042c0f8
0042c0ee  c7052012450001000000      MOV dword ptr [DAT_00451220],0x1  ; DAT_00451220
LAB_0042c0f8:
0042c0f8  83c001                    ADD EAX,0x1
0042c0fb  3b0570d04400              CMP EAX,dword ptr [DAT_0044d070]  ; DAT_0044d070
0042c101  a3fc114500                MOV [DAT_004511fc],EAX  ; DAT_004511fc
0042c106  0f8ccb010000              JL LAB_0042c2d7
0042c10c  33d2                      XOR EDX,EDX
0042c10e  392d48124500              CMP dword ptr [DAT_00451248],EBP  ; DAT_00451248
0042c114  896c2430                  MOV dword ptr [ESP + local_a74],EBP
0042c118  0f9cc2                    SETL DL
0042c11b  33c0                      XOR EAX,EAX
0042c11d  392d4c124500              CMP dword ptr [DAT_0045124c],EBP  ; DAT_0045124c
0042c123  0f9cc0                    SETL AL
0042c126  33c9                      XOR ECX,ECX
0042c128  392d50124500              CMP dword ptr [DAT_00451250],EBP  ; DAT_00451250
0042c12e  891528124500              MOV dword ptr [DAT_00451228],EDX  ; DAT_00451228
0042c134  0f9cc1                    SETL CL
0042c137  33d2                      XOR EDX,EDX
0042c139  392d54124500              CMP dword ptr [DAT_00451254],EBP  ; DAT_00451254
0042c13f  a32c124500                MOV [DAT_0045122c],EAX  ; DAT_0045122c
0042c144  0f9cc2                    SETL DL
0042c147  33c0                      XOR EAX,EAX
0042c149  392d58124500              CMP dword ptr [DAT_00451258],EBP  ; DAT_00451258
0042c14f  890d30124500              MOV dword ptr [DAT_00451230],ECX  ; DAT_00451230
0042c155  0f9cc0                    SETL AL
0042c158  33c9                      XOR ECX,ECX
0042c15a  392d5c124500              CMP dword ptr [DAT_0045125c],EBP  ; DAT_0045125c
0042c160  891534124500              MOV dword ptr [DAT_00451234],EDX  ; DAT_00451234
0042c166  0f9cc1                    SETL CL
0042c169  33d2                      XOR EDX,EDX
0042c16b  392d60124500              CMP dword ptr [DAT_00451260],EBP  ; DAT_00451260
0042c171  a338124500                MOV [DAT_00451238],EAX  ; DAT_00451238
0042c176  0f9cc2                    SETL DL
0042c179  33c0                      XOR EAX,EAX
0042c17b  392d64124500              CMP dword ptr [DAT_00451264],EBP  ; DAT_00451264
0042c181  890d3c124500              MOV dword ptr [DAT_0045123c],ECX  ; DAT_0045123c
0042c187  0f9cc0                    SETL AL
0042c18a  8d8b94010000              LEA ECX,[EBX + 0x194]
0042c190  894c2420                  MOV dword ptr [ESP + local_a84],ECX
0042c194  891540124500              MOV dword ptr [DAT_00451240],EDX  ; DAT_00451240
0042c19a  a344124500                MOV [DAT_00451244],EAX  ; DAT_00451244
LAB_0042c19f:
0042c19f  83bd2812450000            CMP dword ptr [EBP + DAT_00451228],0x0  ; DAT_00451228, DAT_0045122c
0042c1a6  0f84fc000000              JZ LAB_0042c2a8
0042c1ac  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042c1b2  b801000000                MOV EAX,0x1
0042c1b7  33f6                      XOR ESI,ESI
0042c1b9  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0042c1bf  0f8eb6000000              JLE LAB_0042c27b
0042c1c5  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042c1c9  8b92d4070000              MOV EDX,dword ptr [EDX + 0x7d4]
0042c1cf  8b9a8023d804              MOV EBX,dword ptr [EDX + 0x4d82380]
0042c1d5  8d7904                    LEA EDI,[ECX + 0x4]
0042c1d8  eb06                      JMP LAB_0042c1e0
LAB_0042c1e0:
0042c1e0  33c9                      XOR ECX,ECX
0042c1e2  390548124500              CMP dword ptr [DAT_00451248],EAX  ; DAT_00451248
0042c1e8  7505                      JNZ LAB_0042c1ef
0042c1ea  b901000000                MOV ECX,0x1
LAB_0042c1ef:
0042c1ef  39054c124500              CMP dword ptr [DAT_0045124c],EAX  ; DAT_0045124c
0042c1f5  7505                      JNZ LAB_0042c1fc
0042c1f7  b901000000                MOV ECX,0x1
LAB_0042c1fc:
0042c1fc  390550124500              CMP dword ptr [DAT_00451250],EAX  ; DAT_00451250
0042c202  7505                      JNZ LAB_0042c209
0042c204  b901000000                MOV ECX,0x1
LAB_0042c209:
0042c209  390554124500              CMP dword ptr [DAT_00451254],EAX  ; DAT_00451254
0042c20f  7505                      JNZ LAB_0042c216
0042c211  b901000000                MOV ECX,0x1
LAB_0042c216:
0042c216  390558124500              CMP dword ptr [DAT_00451258],EAX  ; DAT_00451258
0042c21c  7505                      JNZ LAB_0042c223
0042c21e  b901000000                MOV ECX,0x1
LAB_0042c223:
0042c223  39055c124500              CMP dword ptr [DAT_0045125c],EAX  ; DAT_0045125c
0042c229  7505                      JNZ LAB_0042c230
0042c22b  b901000000                MOV ECX,0x1
LAB_0042c230:
0042c230  390560124500              CMP dword ptr [DAT_00451260],EAX  ; DAT_00451260
0042c236  7505                      JNZ LAB_0042c23d
0042c238  b901000000                MOV ECX,0x1
LAB_0042c23d:
0042c23d  390564124500              CMP dword ptr [DAT_00451264],EAX  ; DAT_00451264
0042c243  7505                      JNZ LAB_0042c24a
0042c245  b901000000                MOV ECX,0x1
LAB_0042c24a:
0042c24a  8b17                      MOV EDX,dword ptr [EDI]
0042c24c  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042c253  7514                      JNZ LAB_0042c269
0042c255  85c9                      TEST ECX,ECX
0042c257  7510                      JNZ LAB_0042c269
0042c259  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
0042c260  7d07                      JGE LAB_0042c269
0042c262  8944b444                  MOV dword ptr [ESP + ESI*0x4 + 0x44],EAX
0042c266  83c601                    ADD ESI,0x1
LAB_0042c269:
0042c269  83c001                    ADD EAX,0x1
0042c26c  83c704                    ADD EDI,0x4
0042c26f  3bc3                      CMP EAX,EBX
0042c271  0f8c69ffffff              JL LAB_0042c1e0
0042c277  8b5c2414                  MOV EBX,dword ptr [ESP + local_a90]
LAB_0042c27b:
0042c27b  56                        PUSH ESI
0042c27c  68d8000000                PUSH 0xd8
0042c281  e8eaaefeff                CALL FUN_00417170  ; FUN_00417170
0042c286  8b44844c                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x4c]
0042c28a  8b542428                  MOV EDX,dword ptr [ESP + local_a84]
0042c28e  898548124500              MOV dword ptr [EBP + DAT_00451248],EAX  ; DAT_00451248
0042c294  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042c29a  8b12                      MOV EDX,dword ptr [EDX]
0042c29c  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0042c29f  83c408                    ADD ESP,0x8
0042c2a2  898268030000              MOV dword ptr [EDX + 0x368],EAX
LAB_0042c2a8:
0042c2a8  8344242004                ADD dword ptr [ESP + local_a84],0x4
0042c2ad  83c504                    ADD EBP,0x4
0042c2b0  83fd20                    CMP EBP,0x20
0042c2b3  0f8ce6feffff              JL LAB_0042c19f
0042c2b9  a1fc114500                MOV EAX,[DAT_004511fc]  ; DAT_004511fc
0042c2be  c7056cd0440002000000      MOV dword ptr [DAT_0044d06c],0x2  ; DAT_0044d06c
0042c2c8  c705c812450003000000      MOV dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
0042c2d2  e9e8000000                JMP LAB_0042c3bf
LAB_0042c2d7:
0042c2d7  8b0c8500124500            MOV ECX,dword ptr [EAX*0x4 + DAT_00451200]  ; DAT_00451200
0042c2de  89348d88124500            MOV dword ptr [ECX*0x4 + DAT_00451288],ESI  ; DAT_00451288
0042c2e5  eb05                      JMP LAB_0042c2ec
LAB_0042c2e7:
0042c2e7  a1fc114500                MOV EAX,[DAT_004511fc]  ; DAT_004511fc
LAB_0042c2ec:
0042c2ec  837c243000                CMP dword ptr [ESP + local_a74],0x0
0042c2f1  0f84c8000000              JZ LAB_0042c3bf
0042c2f7  33db                      XOR EBX,EBX
0042c2f9  53                        PUSH EBX
0042c2fa  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042c2ff  e82c57fdff                CALL FUN_00401a30  ; FUN_00401a30
0042c304  a1fc114500                MOV EAX,[DAT_004511fc]  ; DAT_004511fc
0042c309  3bc3                      CMP EAX,EBX
0042c30b  895c2430                  MOV dword ptr [ESP + local_a74],EBX
0042c30f  757c                      JNZ LAB_0042c38d
0042c311  393588124500              CMP dword ptr [DAT_00451288],ESI  ; DAT_00451288
0042c317  c705c812450001000000      MOV dword ptr [DAT_004512c8],0x1  ; DAT_004512c8
0042c321  7506                      JNZ LAB_0042c329
0042c323  891d88124500              MOV dword ptr [DAT_00451288],EBX  ; DAT_00451288
LAB_0042c329:
0042c329  39358c124500              CMP dword ptr [DAT_0045128c],ESI  ; DAT_0045128c
0042c32f  7506                      JNZ LAB_0042c337
0042c331  891d8c124500              MOV dword ptr [DAT_0045128c],EBX  ; DAT_0045128c
LAB_0042c337:
0042c337  393590124500              CMP dword ptr [DAT_00451290],ESI  ; DAT_00451290
0042c33d  7506                      JNZ LAB_0042c345
0042c33f  891d90124500              MOV dword ptr [DAT_00451290],EBX  ; DAT_00451290
LAB_0042c345:
0042c345  393594124500              CMP dword ptr [DAT_00451294],ESI  ; DAT_00451294
0042c34b  7506                      JNZ LAB_0042c353
0042c34d  891d94124500              MOV dword ptr [DAT_00451294],EBX  ; DAT_00451294
LAB_0042c353:
0042c353  393598124500              CMP dword ptr [DAT_00451298],ESI  ; DAT_00451298
0042c359  7506                      JNZ LAB_0042c361
0042c35b  891d98124500              MOV dword ptr [DAT_00451298],EBX  ; DAT_00451298
LAB_0042c361:
0042c361  39359c124500              CMP dword ptr [DAT_0045129c],ESI  ; DAT_0045129c
0042c367  7506                      JNZ LAB_0042c36f
0042c369  891d9c124500              MOV dword ptr [DAT_0045129c],EBX  ; DAT_0045129c
LAB_0042c36f:
0042c36f  3935a0124500              CMP dword ptr [DAT_004512a0],ESI  ; DAT_004512a0
0042c375  7506                      JNZ LAB_0042c37d
0042c377  891da0124500              MOV dword ptr [DAT_004512a0],EBX  ; DAT_004512a0
LAB_0042c37d:
0042c37d  3935a4124500              CMP dword ptr [DAT_004512a4],ESI  ; DAT_004512a4
0042c383  753a                      JNZ LAB_0042c3bf
0042c385  891da4124500              MOV dword ptr [DAT_004512a4],EBX  ; DAT_004512a4
0042c38b  eb32                      JMP LAB_0042c3bf
LAB_0042c38d:
0042c38d  8b0c85fc114500            MOV ECX,dword ptr [EAX*0x4 + DAT_004511fc]  ; DAT_004511fc
0042c394  83e801                    SUB EAX,0x1
0042c397  c7048d881245000c000000    MOV dword ptr [ECX*0x4 + DAT_00451288],0xc  ; DAT_00451288
0042c3a2  833f01                    CMP dword ptr [EDI],0x1
0042c3a5  a3fc114500                MOV [DAT_004511fc],EAX  ; DAT_004511fc
0042c3aa  7507                      JNZ LAB_0042c3b3
0042c3ac  89348d88124500            MOV dword ptr [ECX*0x4 + DAT_00451288],ESI  ; DAT_00451288
LAB_0042c3b3:
0042c3b3  833f02                    CMP dword ptr [EDI],0x2
0042c3b6  7507                      JNZ LAB_0042c3bf
0042c3b8  89348d88124500            MOV dword ptr [ECX*0x4 + DAT_00451288],ESI  ; DAT_00451288
LAB_0042c3bf:
0042c3bf  8b348500124500            MOV ESI,dword ptr [EAX*0x4 + DAT_00451200]  ; DAT_00451200
0042c3c6  833cb5881245000c          CMP dword ptr [ESI*0x4 + DAT_00451288],0xc  ; DAT_00451288
0042c3ce  0f85a1070000              JNZ LAB_0042cb75
0042c3d4  8b1570d04400              MOV EDX,dword ptr [DAT_0044d070]  ; DAT_0044d070
0042c3da  83cfff                    OR EDI,0xffffffff
0042c3dd  03d7                      ADD EDX,EDI
0042c3df  3bc2                      CMP EAX,EDX
0042c3e1  0f8526010000              JNZ LAB_0042c50d
0042c3e7  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
0042c3eb  8b00                      MOV EAX,dword ptr [EAX]
0042c3ed  85c0                      TEST EAX,EAX
0042c3ef  7409                      JZ LAB_0042c3fa
0042c3f1  83f804                    CMP EAX,0x4
0042c3f4  0f8513010000              JNZ LAB_0042c50d
LAB_0042c3fa:
0042c3fa  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042c3fe  0598010000                ADD EAX,0x198
0042c403  b902000000                MOV ECX,0x2
0042c408  bd8c124500                MOV EBP,DAT_0045128c  ; DAT_0045128c
0042c40d  89442418                  MOV dword ptr [ESP + local_a8c],EAX
LAB_0042c411:
0042c411  8b45fc                    MOV EAX,dword ptr [EBP + -0x4]  ; DAT_00451288, DAT_00451298
0042c414  99                        CDQ
0042c415  bb0a000000                MOV EBX,0xa
0042c41a  f7fb                      IDIV EBX
0042c41c  83fa03                    CMP EDX,0x3
0042c41f  752e                      JNZ LAB_0042c44f
0042c421  8d51fe                    LEA EDX,[ECX + -0x2]
0042c424  3bd6                      CMP EDX,ESI
0042c426  7427                      JZ LAB_0042c44f
0042c428  8b442418                  MOV EAX,dword ptr [ESP + local_a8c]
0042c42c  8b50fc                    MOV EDX,dword ptr [EAX + -0x4]
0042c42f  8b8264030000              MOV EAX,dword ptr [EDX + 0x364]
0042c435  85c0                      TEST EAX,EAX
0042c437  7411                      JZ LAB_0042c44a
0042c439  83ffff                    CMP EDI,-0x1
0042c43c  7504                      JNZ LAB_0042c442
0042c43e  8bf8                      MOV EDI,EAX
0042c440  eb0d                      JMP LAB_0042c44f
LAB_0042c442:
0042c442  85ff                      TEST EDI,EDI
0042c444  7c09                      JL LAB_0042c44f
0042c446  3bc7                      CMP EAX,EDI
0042c448  7405                      JZ LAB_0042c44f
LAB_0042c44a:
0042c44a  bffeffffff                MOV EDI,0xfffffffe
LAB_0042c44f:
0042c44f  8b4500                    MOV EAX,dword ptr [EBP]  ; DAT_0045128c, DAT_0045129c
0042c452  99                        CDQ
0042c453  f7fb                      IDIV EBX
0042c455  83fa03                    CMP EDX,0x3
0042c458  752d                      JNZ LAB_0042c487
0042c45a  8d41ff                    LEA EAX,[ECX + -0x1]
0042c45d  3bc6                      CMP EAX,ESI
0042c45f  7426                      JZ LAB_0042c487
0042c461  8b542418                  MOV EDX,dword ptr [ESP + local_a8c]
0042c465  8b02                      MOV EAX,dword ptr [EDX]
0042c467  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0042c46d  85c0                      TEST EAX,EAX
0042c46f  7411                      JZ LAB_0042c482
0042c471  83ffff                    CMP EDI,-0x1
0042c474  7504                      JNZ LAB_0042c47a
0042c476  8bf8                      MOV EDI,EAX
0042c478  eb0d                      JMP LAB_0042c487
LAB_0042c47a:
0042c47a  85ff                      TEST EDI,EDI
0042c47c  7c09                      JL LAB_0042c487
0042c47e  3bc7                      CMP EAX,EDI
0042c480  7405                      JZ LAB_0042c487
LAB_0042c482:
0042c482  bffeffffff                MOV EDI,0xfffffffe
LAB_0042c487:
0042c487  8b4504                    MOV EAX,dword ptr [EBP + 0x4]  ; DAT_00451290, DAT_004512a0
0042c48a  99                        CDQ
0042c48b  f7fb                      IDIV EBX
0042c48d  83fa03                    CMP EDX,0x3
0042c490  752b                      JNZ LAB_0042c4bd
0042c492  3bce                      CMP ECX,ESI
0042c494  7427                      JZ LAB_0042c4bd
0042c496  8b542418                  MOV EDX,dword ptr [ESP + local_a8c]
0042c49a  8b4204                    MOV EAX,dword ptr [EDX + 0x4]
0042c49d  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0042c4a3  85c0                      TEST EAX,EAX
0042c4a5  7411                      JZ LAB_0042c4b8
0042c4a7  83ffff                    CMP EDI,-0x1
0042c4aa  7504                      JNZ LAB_0042c4b0
0042c4ac  8bf8                      MOV EDI,EAX
0042c4ae  eb0d                      JMP LAB_0042c4bd
LAB_0042c4b0:
0042c4b0  85ff                      TEST EDI,EDI
0042c4b2  7c09                      JL LAB_0042c4bd
0042c4b4  3bc7                      CMP EAX,EDI
0042c4b6  7405                      JZ LAB_0042c4bd
LAB_0042c4b8:
0042c4b8  bffeffffff                MOV EDI,0xfffffffe
LAB_0042c4bd:
0042c4bd  8b4508                    MOV EAX,dword ptr [EBP + 0x8]  ; DAT_00451294, DAT_004512a4
0042c4c0  99                        CDQ
0042c4c1  f7fb                      IDIV EBX
0042c4c3  83fa03                    CMP EDX,0x3
0042c4c6  752e                      JNZ LAB_0042c4f6
0042c4c8  8d5101                    LEA EDX,[ECX + 0x1]
0042c4cb  3bd6                      CMP EDX,ESI
0042c4cd  7427                      JZ LAB_0042c4f6
0042c4cf  8b442418                  MOV EAX,dword ptr [ESP + local_a8c]
0042c4d3  8b5008                    MOV EDX,dword ptr [EAX + 0x8]
0042c4d6  8b8264030000              MOV EAX,dword ptr [EDX + 0x364]
0042c4dc  85c0                      TEST EAX,EAX
0042c4de  7411                      JZ LAB_0042c4f1
0042c4e0  83ffff                    CMP EDI,-0x1
0042c4e3  7504                      JNZ LAB_0042c4e9
0042c4e5  8bf8                      MOV EDI,EAX
0042c4e7  eb0d                      JMP LAB_0042c4f6
LAB_0042c4e9:
0042c4e9  85ff                      TEST EDI,EDI
0042c4eb  7c09                      JL LAB_0042c4f6
0042c4ed  3bc7                      CMP EAX,EDI
0042c4ef  7405                      JZ LAB_0042c4f6
LAB_0042c4f1:
0042c4f1  bffeffffff                MOV EDI,0xfffffffe
LAB_0042c4f6:
0042c4f6  8344241810                ADD dword ptr [ESP + local_a8c],0x10
0042c4fb  83c104                    ADD ECX,0x4
0042c4fe  8d41fe                    LEA EAX,[ECX + -0x2]
0042c501  83c510                    ADD EBP,0x10
0042c504  83f808                    CMP EAX,0x8
0042c507  0f8c04ffffff              JL LAB_0042c411
LAB_0042c50d:
0042c50d  8b5c2414                  MOV EBX,dword ptr [ESP + local_a90]
LAB_0042c511:
0042c511  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c518  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042c51e  3bc7                      CMP EAX,EDI
0042c520  7412                      JZ LAB_0042c534
0042c522  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042c526  833a04                    CMP dword ptr [EDX],0x4
0042c529  7522                      JNZ LAB_0042c54d
0042c52b  85c0                      TEST EAX,EAX
0042c52d  7405                      JZ LAB_0042c534
0042c52f  83f802                    CMP EAX,0x2
0042c532  7e19                      JLE LAB_0042c54d
LAB_0042c534:
0042c534  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042c53a  83c001                    ADD EAX,0x1
0042c53d  99                        CDQ
0042c53e  bd05000000                MOV EBP,0x5
0042c543  f7fd                      IDIV EBP
0042c545  899164030000              MOV dword ptr [ECX + 0x364],EDX
0042c54b  ebc4                      JMP LAB_0042c511
LAB_0042c54d:
0042c54d  8bc1                      MOV EAX,ECX
0042c54f  83b86403000000            CMP dword ptr [EAX + 0x364],0x0
0042c556  0f8586000000              JNZ LAB_0042c5e2
0042c55c  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042c562  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042c567  f7eb                      IMUL EBX
0042c569  8bc2                      MOV EAX,EDX
0042c56b  c1e81f                    SHR EAX,0x1f
0042c56e  03c2                      ADD EAX,EDX
0042c570  b14c                      MOV CL,0x4c
0042c572  f6e9                      IMUL CL
0042c574  8ac8                      MOV CL,AL
0042c576  8ac3                      MOV AL,BL
0042c578  b21e                      MOV DL,0x1e
0042c57a  f6ea                      IMUL DL
0042c57c  02c8                      ADD CL,AL
0042c57e  8bc6                      MOV EAX,ESI
0042c580  99                        CDQ
0042c581  83e203                    AND EDX,0x3
0042c584  03c2                      ADD EAX,EDX
0042c586  c1f802                    SAR EAX,0x2
0042c589  69c0d4000000              IMUL EAX,EAX,0xd4
0042c58f  0507010000                ADD EAX,0x107
0042c594  50                        PUSH EAX
0042c595  8bc6                      MOV EAX,ESI
0042c597  2503000080                AND EAX,0x80000003
0042c59c  7905                      JNS LAB_0042c5a3
0042c59e  48                        DEC EAX
0042c59f  83c8fc                    OR EAX,0xfffffffc
0042c5a2  40                        INC EAX
LAB_0042c5a3:
0042c5a3  69c099000000              IMUL EAX,EAX,0x99
0042c5a9  05a7000000                ADD EAX,0xa7
0042c5ae  50                        PUSH EAX
0042c5af  8ad1                      MOV DL,CL
0042c5b1  80c246                    ADD DL,0x46
0042c5b4  0fb6c2                    MOVZX EAX,DL
0042c5b7  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042c5bd  80c119                    ADD CL,0x19
0042c5c0  0d00ff0000                OR EAX,0xff00
0042c5c5  0fb6c9                    MOVZX ECX,CL
0042c5c8  c1e008                    SHL EAX,0x8
0042c5cb  0bc1                      OR EAX,ECX
0042c5cd  50                        PUSH EAX
0042c5ce  6a00                      PUSH 0x0
0042c5d0  68449a4400                PUSH s_Independent_00449a44  ; s_Independent_00449a44, str="Independent"
0042c5d5  52                        PUSH EDX
0042c5d6  e8b54cfdff                CALL FUN_00401290  ; FUN_00401290
0042c5db  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042c5df  83c418                    ADD ESP,0x18
LAB_0042c5e2:
0042c5e2  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c5e9  83b86403000001            CMP dword ptr [EAX + 0x364],0x1
0042c5f0  0f8586000000              JNZ LAB_0042c67c
0042c5f6  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042c5fc  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042c601  f7eb                      IMUL EBX
0042c603  8bc2                      MOV EAX,EDX
0042c605  c1e81f                    SHR EAX,0x1f
0042c608  03c2                      ADD EAX,EDX
0042c60a  b14c                      MOV CL,0x4c
0042c60c  f6e9                      IMUL CL
0042c60e  8ac8                      MOV CL,AL
0042c610  8ac3                      MOV AL,BL
0042c612  b21e                      MOV DL,0x1e
0042c614  f6ea                      IMUL DL
0042c616  02c8                      ADD CL,AL
0042c618  8bc6                      MOV EAX,ESI
0042c61a  99                        CDQ
0042c61b  83e203                    AND EDX,0x3
0042c61e  03c2                      ADD EAX,EDX
0042c620  c1f802                    SAR EAX,0x2
0042c623  69c0d4000000              IMUL EAX,EAX,0xd4
0042c629  0507010000                ADD EAX,0x107
0042c62e  50                        PUSH EAX
0042c62f  8bc6                      MOV EAX,ESI
0042c631  2503000080                AND EAX,0x80000003
0042c636  7905                      JNS LAB_0042c63d
0042c638  48                        DEC EAX
0042c639  83c8fc                    OR EAX,0xfffffffc
0042c63c  40                        INC EAX
LAB_0042c63d:
0042c63d  69c099000000              IMUL EAX,EAX,0x99
0042c643  05bb000000                ADD EAX,0xbb
0042c648  50                        PUSH EAX
0042c649  8ad1                      MOV DL,CL
0042c64b  80c246                    ADD DL,0x46
0042c64e  0fb6c2                    MOVZX EAX,DL
0042c651  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042c657  80c119                    ADD CL,0x19
0042c65a  0d00ff0000                OR EAX,0xff00
0042c65f  0fb6c9                    MOVZX ECX,CL
0042c662  c1e008                    SHL EAX,0x8
0042c665  0bc1                      OR EAX,ECX
0042c667  50                        PUSH EAX
0042c668  6a00                      PUSH 0x0
0042c66a  68689a4400                PUSH s_Team_1_00449a68  ; s_Team_1_00449a68, str="Team 1"
0042c66f  52                        PUSH EDX
0042c670  e81b4cfdff                CALL FUN_00401290  ; FUN_00401290
0042c675  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042c679  83c418                    ADD ESP,0x18
LAB_0042c67c:
0042c67c  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c683  83b86403000002            CMP dword ptr [EAX + 0x364],0x2
0042c68a  0f8586000000              JNZ LAB_0042c716
0042c690  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042c696  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042c69b  f7eb                      IMUL EBX
0042c69d  8bc2                      MOV EAX,EDX
0042c69f  c1e81f                    SHR EAX,0x1f
0042c6a2  03c2                      ADD EAX,EDX
0042c6a4  b14c                      MOV CL,0x4c
0042c6a6  f6e9                      IMUL CL
0042c6a8  8ac8                      MOV CL,AL
0042c6aa  8ac3                      MOV AL,BL
0042c6ac  b21e                      MOV DL,0x1e
0042c6ae  f6ea                      IMUL DL
0042c6b0  02c8                      ADD CL,AL
0042c6b2  8bc6                      MOV EAX,ESI
0042c6b4  99                        CDQ
0042c6b5  83e203                    AND EDX,0x3
0042c6b8  03c2                      ADD EAX,EDX
0042c6ba  c1f802                    SAR EAX,0x2
0042c6bd  69c0d4000000              IMUL EAX,EAX,0xd4
0042c6c3  0507010000                ADD EAX,0x107
0042c6c8  50                        PUSH EAX
0042c6c9  8bc6                      MOV EAX,ESI
0042c6cb  2503000080                AND EAX,0x80000003
0042c6d0  7905                      JNS LAB_0042c6d7
0042c6d2  48                        DEC EAX
0042c6d3  83c8fc                    OR EAX,0xfffffffc
0042c6d6  40                        INC EAX
LAB_0042c6d7:
0042c6d7  69c099000000              IMUL EAX,EAX,0x99
0042c6dd  05bb000000                ADD EAX,0xbb
0042c6e2  50                        PUSH EAX
0042c6e3  8ad1                      MOV DL,CL
0042c6e5  80c246                    ADD DL,0x46
0042c6e8  0fb6c2                    MOVZX EAX,DL
0042c6eb  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042c6f1  80c119                    ADD CL,0x19
0042c6f4  0d00ff0000                OR EAX,0xff00
0042c6f9  0fb6c9                    MOVZX ECX,CL
0042c6fc  c1e008                    SHL EAX,0x8
0042c6ff  0bc1                      OR EAX,ECX
0042c701  50                        PUSH EAX
0042c702  6a00                      PUSH 0x0
0042c704  68609a4400                PUSH s_Team_2_00449a60  ; s_Team_2_00449a60, str="Team 2"
0042c709  52                        PUSH EDX
0042c70a  e8814bfdff                CALL FUN_00401290  ; FUN_00401290
0042c70f  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042c713  83c418                    ADD ESP,0x18
LAB_0042c716:
0042c716  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c71d  83b86403000003            CMP dword ptr [EAX + 0x364],0x3
0042c724  0f8586000000              JNZ LAB_0042c7b0
0042c72a  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042c730  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042c735  f7eb                      IMUL EBX
0042c737  8bc2                      MOV EAX,EDX
0042c739  c1e81f                    SHR EAX,0x1f
0042c73c  03c2                      ADD EAX,EDX
0042c73e  b14c                      MOV CL,0x4c
0042c740  f6e9                      IMUL CL
0042c742  8ac8                      MOV CL,AL
0042c744  8ac3                      MOV AL,BL
0042c746  b21e                      MOV DL,0x1e
0042c748  f6ea                      IMUL DL
0042c74a  02c8                      ADD CL,AL
0042c74c  8bc6                      MOV EAX,ESI
0042c74e  99                        CDQ
0042c74f  83e203                    AND EDX,0x3
0042c752  03c2                      ADD EAX,EDX
0042c754  c1f802                    SAR EAX,0x2
0042c757  69c0d4000000              IMUL EAX,EAX,0xd4
0042c75d  0507010000                ADD EAX,0x107
0042c762  50                        PUSH EAX
0042c763  8bc6                      MOV EAX,ESI
0042c765  2503000080                AND EAX,0x80000003
0042c76a  7905                      JNS LAB_0042c771
0042c76c  48                        DEC EAX
0042c76d  83c8fc                    OR EAX,0xfffffffc
0042c770  40                        INC EAX
LAB_0042c771:
0042c771  69c099000000              IMUL EAX,EAX,0x99
0042c777  05bb000000                ADD EAX,0xbb
0042c77c  50                        PUSH EAX
0042c77d  8ad1                      MOV DL,CL
0042c77f  80c246                    ADD DL,0x46
0042c782  0fb6c2                    MOVZX EAX,DL
0042c785  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042c78b  80c119                    ADD CL,0x19
0042c78e  0d00ff0000                OR EAX,0xff00
0042c793  0fb6c9                    MOVZX ECX,CL
0042c796  c1e008                    SHL EAX,0x8
0042c799  0bc1                      OR EAX,ECX
0042c79b  50                        PUSH EAX
0042c79c  6a00                      PUSH 0x0
0042c79e  68589a4400                PUSH s_Team_3_00449a58  ; s_Team_3_00449a58, str="Team 3"
0042c7a3  52                        PUSH EDX
0042c7a4  e8e74afdff                CALL FUN_00401290  ; FUN_00401290
0042c7a9  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042c7ad  83c418                    ADD ESP,0x18
LAB_0042c7b0:
0042c7b0  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c7b7  83b86403000004            CMP dword ptr [EAX + 0x364],0x4
0042c7be  0f8586000000              JNZ LAB_0042c84a
0042c7c4  8b1d24124500              MOV EBX,dword ptr [DAT_00451224]  ; DAT_00451224
0042c7ca  b8abaaaa2a                MOV EAX,0x2aaaaaab
0042c7cf  f7eb                      IMUL EBX
0042c7d1  8bc2                      MOV EAX,EDX
0042c7d3  c1e81f                    SHR EAX,0x1f
0042c7d6  03c2                      ADD EAX,EDX
0042c7d8  b14c                      MOV CL,0x4c
0042c7da  f6e9                      IMUL CL
0042c7dc  8ac8                      MOV CL,AL
0042c7de  8ac3                      MOV AL,BL
0042c7e0  b21e                      MOV DL,0x1e
0042c7e2  f6ea                      IMUL DL
0042c7e4  02c8                      ADD CL,AL
0042c7e6  8bc6                      MOV EAX,ESI
0042c7e8  99                        CDQ
0042c7e9  83e203                    AND EDX,0x3
0042c7ec  03c2                      ADD EAX,EDX
0042c7ee  c1f802                    SAR EAX,0x2
0042c7f1  69c0d4000000              IMUL EAX,EAX,0xd4
0042c7f7  0507010000                ADD EAX,0x107
0042c7fc  50                        PUSH EAX
0042c7fd  8bc6                      MOV EAX,ESI
0042c7ff  2503000080                AND EAX,0x80000003
0042c804  7905                      JNS LAB_0042c80b
0042c806  48                        DEC EAX
0042c807  83c8fc                    OR EAX,0xfffffffc
0042c80a  40                        INC EAX
LAB_0042c80b:
0042c80b  69c099000000              IMUL EAX,EAX,0x99
0042c811  05bb000000                ADD EAX,0xbb
0042c816  50                        PUSH EAX
0042c817  8ad1                      MOV DL,CL
0042c819  80c246                    ADD DL,0x46
0042c81c  0fb6c2                    MOVZX EAX,DL
0042c81f  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042c825  80c119                    ADD CL,0x19
0042c828  0d00ff0000                OR EAX,0xff00
0042c82d  0fb6c9                    MOVZX ECX,CL
0042c830  c1e008                    SHL EAX,0x8
0042c833  0bc1                      OR EAX,ECX
0042c835  50                        PUSH EAX
0042c836  6a00                      PUSH 0x0
0042c838  68509a4400                PUSH s_Team_4_00449a50  ; s_Team_4_00449a50, str="Team 4"
0042c83d  52                        PUSH EDX
0042c83e  e84d4afdff                CALL FUN_00401290  ; FUN_00401290
0042c843  8b5c242c                  MOV EBX,dword ptr [ESP + local_a90]
0042c847  83c418                    ADD ESP,0x18
LAB_0042c84a:
0042c84a  837c243800                CMP dword ptr [ESP + local_a6c],0x0
0042c84f  7441                      JZ LAB_0042c892
0042c851  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c858  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042c85e  83c001                    ADD EAX,0x1
0042c861  99                        CDQ
0042c862  bd05000000                MOV EBP,0x5
0042c867  f7fd                      IDIV EBP
0042c869  899164030000              MOV dword ptr [ECX + 0x364],EDX
0042c86f  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c876  39b864030000              CMP dword ptr [EAX + 0x364],EDI
0042c87c  7514                      JNZ LAB_0042c892
0042c87e  8bc8                      MOV ECX,EAX
0042c880  8b8164030000              MOV EAX,dword ptr [ECX + 0x364]
0042c886  83c001                    ADD EAX,0x1
0042c889  99                        CDQ
0042c88a  f7fd                      IDIV EBP
0042c88c  899164030000              MOV dword ptr [ECX + 0x364],EDX
LAB_0042c892:
0042c892  33ed                      XOR EBP,EBP
0042c894  396c2428                  CMP dword ptr [ESP + local_a7c],EBP
0042c898  7479                      JZ LAB_0042c913
0042c89a  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c8a1  83caff                    OR EDX,0xffffffff
0042c8a4  019064030000              ADD dword ptr [EAX + 0x364],EDX
0042c8aa  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c8b1  39a964030000              CMP dword ptr [ECX + 0x364],EBP
0042c8b7  8d6a05                    LEA EBP,[EDX + 0x5]
0042c8ba  7d08                      JGE LAB_0042c8c4
0042c8bc  8bc1                      MOV EAX,ECX
0042c8be  89a864030000              MOV dword ptr [EAX + 0x364],EBP
LAB_0042c8c4:
0042c8c4  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
0042c8c8  eb06                      JMP LAB_0042c8d0
LAB_0042c8d0:
0042c8d0  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c8d7  8b8064030000              MOV EAX,dword ptr [EAX + 0x364]
0042c8dd  3bc7                      CMP EAX,EDI
0042c8df  740d                      JZ LAB_0042c8ee
0042c8e1  3929                      CMP dword ptr [ECX],EBP
0042c8e3  7534                      JNZ LAB_0042c919
0042c8e5  85c0                      TEST EAX,EAX
0042c8e7  7405                      JZ LAB_0042c8ee
0042c8e9  83f802                    CMP EAX,0x2
0042c8ec  7e2b                      JLE LAB_0042c919
LAB_0042c8ee:
0042c8ee  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c8f5  019064030000              ADD dword ptr [EAX + 0x364],EDX
0042c8fb  8b84b394010000            MOV EAX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c902  83b86403000000            CMP dword ptr [EAX + 0x364],0x0
0042c909  7dc5                      JGE LAB_0042c8d0
0042c90b  89a864030000              MOV dword ptr [EAX + 0x364],EBP
0042c911  ebbd                      JMP LAB_0042c8d0
LAB_0042c913:
0042c913  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
0042c917  eb02                      JMP LAB_0042c91b
LAB_0042c919:
0042c919  33ed                      XOR EBP,EBP
LAB_0042c91b:
0042c91b  833902                    CMP dword ptr [ECX],0x2
0042c91e  750f                      JNZ LAB_0042c92f
0042c920  8b8cb394010000            MOV ECX,dword ptr [EBX + ESI*0x4 + 0x194]
0042c927  89a964030000              MOV dword ptr [ECX + 0x364],EBP
0042c92d  eb0a                      JMP LAB_0042c939
LAB_0042c92f:
0042c92f  396c242c                  CMP dword ptr [ESP + local_a78],EBP
0042c933  0f841a020000              JZ LAB_0042cb53
LAB_0042c939:
0042c939  55                        PUSH EBP
0042c93a  b90c564500                MOV ECX,DAT_0045560c  ; DAT_0045560c
0042c93f  e8ec50fdff                CALL FUN_00401a30  ; FUN_00401a30
0042c944  a1fc114500                MOV EAX,[DAT_004511fc]  ; DAT_004511fc
0042c949  8b148500124500            MOV EDX,dword ptr [EAX*0x4 + DAT_00451200]  ; DAT_00451200
0042c950  392c9548124500            CMP dword ptr [EDX*0x4 + DAT_00451248],EBP  ; DAT_00451248
0042c957  c704b5881245000d000000    MOV dword ptr [ESI*0x4 + DAT_00451288],0xd  ; DAT_00451288
0042c962  892d20124500              MOV dword ptr [DAT_00451220],EBP  ; DAT_00451220
0042c968  7d0a                      JGE LAB_0042c974
0042c96a  c7052012450001000000      MOV dword ptr [DAT_00451220],0x1  ; DAT_00451220
LAB_0042c974:
0042c974  83c001                    ADD EAX,0x1
0042c977  3b0570d04400              CMP EAX,dword ptr [DAT_0044d070]  ; DAT_0044d070
0042c97d  a3fc114500                MOV [DAT_004511fc],EAX  ; DAT_004511fc
0042c982  0f8cb9010000              JL LAB_0042cb41
0042c988  33c0                      XOR EAX,EAX
0042c98a  390548124500              CMP dword ptr [DAT_00451248],EAX  ; DAT_00451248
0042c990  8b5c2414                  MOV EBX,dword ptr [ESP + local_a90]
0042c994  0f9cc0                    SETL AL
0042c997  33c9                      XOR ECX,ECX
0042c999  390d4c124500              CMP dword ptr [DAT_0045124c],ECX  ; DAT_0045124c
0042c99f  0f9cc1                    SETL CL
0042c9a2  33d2                      XOR EDX,EDX
0042c9a4  391550124500              CMP dword ptr [DAT_00451250],EDX  ; DAT_00451250
0042c9aa  a328124500                MOV [DAT_00451228],EAX  ; DAT_00451228
0042c9af  0f9cc2                    SETL DL
0042c9b2  33c0                      XOR EAX,EAX
0042c9b4  390554124500              CMP dword ptr [DAT_00451254],EAX  ; DAT_00451254
0042c9ba  890d2c124500              MOV dword ptr [DAT_0045122c],ECX  ; DAT_0045122c
0042c9c0  0f9cc0                    SETL AL
0042c9c3  33c9                      XOR ECX,ECX
0042c9c5  390d58124500              CMP dword ptr [DAT_00451258],ECX  ; DAT_00451258
0042c9cb  891530124500              MOV dword ptr [DAT_00451230],EDX  ; DAT_00451230
0042c9d1  0f9cc1                    SETL CL
0042c9d4  33d2                      XOR EDX,EDX
0042c9d6  39155c124500              CMP dword ptr [DAT_0045125c],EDX  ; DAT_0045125c
0042c9dc  a334124500                MOV [DAT_00451234],EAX  ; DAT_00451234
0042c9e1  0f9cc2                    SETL DL
0042c9e4  33c0                      XOR EAX,EAX
0042c9e6  390560124500              CMP dword ptr [DAT_00451260],EAX  ; DAT_00451260
0042c9ec  890d38124500              MOV dword ptr [DAT_00451238],ECX  ; DAT_00451238
0042c9f2  0f9cc0                    SETL AL
0042c9f5  33c9                      XOR ECX,ECX
0042c9f7  390d64124500              CMP dword ptr [DAT_00451264],ECX  ; DAT_00451264
0042c9fd  89153c124500              MOV dword ptr [DAT_0045123c],EDX  ; DAT_0045123c
0042ca03  0f9cc1                    SETL CL
0042ca06  8d9394010000              LEA EDX,[EBX + 0x194]
0042ca0c  89542438                  MOV dword ptr [ESP + local_a6c],EDX
0042ca10  a340124500                MOV [DAT_00451240],EAX  ; DAT_00451240
0042ca15  33ed                      XOR EBP,EBP
0042ca17  890d44124500              MOV dword ptr [DAT_00451244],ECX  ; DAT_00451244
LAB_0042ca1d:
0042ca1d  83bd2812450000            CMP dword ptr [EBP + DAT_00451228],0x0  ; DAT_00451228, DAT_0045122c
0042ca24  0f84ee000000              JZ LAB_0042cb18
0042ca2a  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042ca30  b801000000                MOV EAX,0x1
0042ca35  33f6                      XOR ESI,ESI
0042ca37  39818023d804              CMP dword ptr [ECX + 0x4d82380],EAX
0042ca3d  0f8ea8000000              JLE LAB_0042caeb
0042ca43  8bd1                      MOV EDX,ECX
0042ca45  8b928023d804              MOV EDX,dword ptr [EDX + 0x4d82380]
0042ca4b  89542420                  MOV dword ptr [ESP + local_a84],EDX
0042ca4f  8d7904                    LEA EDI,[ECX + 0x4]
LAB_0042ca52:
0042ca52  33c9                      XOR ECX,ECX
0042ca54  390548124500              CMP dword ptr [DAT_00451248],EAX  ; DAT_00451248
0042ca5a  7505                      JNZ LAB_0042ca61
0042ca5c  b901000000                MOV ECX,0x1
LAB_0042ca61:
0042ca61  39054c124500              CMP dword ptr [DAT_0045124c],EAX  ; DAT_0045124c
0042ca67  7505                      JNZ LAB_0042ca6e
0042ca69  b901000000                MOV ECX,0x1
LAB_0042ca6e:
0042ca6e  390550124500              CMP dword ptr [DAT_00451250],EAX  ; DAT_00451250
0042ca74  7505                      JNZ LAB_0042ca7b
0042ca76  b901000000                MOV ECX,0x1
LAB_0042ca7b:
0042ca7b  390554124500              CMP dword ptr [DAT_00451254],EAX  ; DAT_00451254
0042ca81  7505                      JNZ LAB_0042ca88
0042ca83  b901000000                MOV ECX,0x1
LAB_0042ca88:
0042ca88  390558124500              CMP dword ptr [DAT_00451258],EAX  ; DAT_00451258
0042ca8e  7505                      JNZ LAB_0042ca95
0042ca90  b901000000                MOV ECX,0x1
LAB_0042ca95:
0042ca95  39055c124500              CMP dword ptr [DAT_0045125c],EAX  ; DAT_0045125c
0042ca9b  7505                      JNZ LAB_0042caa2
0042ca9d  b901000000                MOV ECX,0x1
LAB_0042caa2:
0042caa2  390560124500              CMP dword ptr [DAT_00451260],EAX  ; DAT_00451260
0042caa8  7505                      JNZ LAB_0042caaf
0042caaa  b901000000                MOV ECX,0x1
LAB_0042caaf:
0042caaf  390564124500              CMP dword ptr [DAT_00451264],EAX  ; DAT_00451264
0042cab5  7505                      JNZ LAB_0042cabc
0042cab7  b901000000                MOV ECX,0x1
LAB_0042cabc:
0042cabc  8b17                      MOV EDX,dword ptr [EDI]
0042cabe  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042cac5  7514                      JNZ LAB_0042cadb
0042cac7  85c9                      TEST ECX,ECX
0042cac9  7510                      JNZ LAB_0042cadb
0042cacb  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
0042cad2  7d07                      JGE LAB_0042cadb
0042cad4  8944b444                  MOV dword ptr [ESP + ESI*0x4 + 0x44],EAX
0042cad8  83c601                    ADD ESI,0x1
LAB_0042cadb:
0042cadb  83c001                    ADD EAX,0x1
0042cade  83c704                    ADD EDI,0x4
0042cae1  3b442420                  CMP EAX,dword ptr [ESP + local_a84]
0042cae5  0f8c67ffffff              JL LAB_0042ca52
LAB_0042caeb:
0042caeb  56                        PUSH ESI
0042caec  68d9000000                PUSH 0xd9
0042caf1  e87aa6feff                CALL FUN_00417170  ; FUN_00417170
0042caf6  8b44844c                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x4c]
0042cafa  8b542440                  MOV EDX,dword ptr [ESP + local_a6c]
0042cafe  898548124500              MOV dword ptr [EBP + DAT_00451248],EAX  ; DAT_00451248
0042cb04  8b8bd4070000              MOV ECX,dword ptr [EBX + 0x7d4]
0042cb0a  8b12                      MOV EDX,dword ptr [EDX]
0042cb0c  8b0481                    MOV EAX,dword ptr [ECX + EAX*0x4]
0042cb0f  83c408                    ADD ESP,0x8
0042cb12  898268030000              MOV dword ptr [EDX + 0x368],EAX
LAB_0042cb18:
0042cb18  8344243804                ADD dword ptr [ESP + local_a6c],0x4
0042cb1d  83c504                    ADD EBP,0x4
0042cb20  83fd20                    CMP EBP,0x20
0042cb23  0f8cf4feffff              JL LAB_0042ca1d
0042cb29  c7056cd0440002000000      MOV dword ptr [DAT_0044d06c],0x2  ; DAT_0044d06c
0042cb33  c705c812450003000000      MOV dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
0042cb3d  8beb                      MOV EBP,EBX
0042cb3f  eb45                      JMP LAB_0042cb86
LAB_0042cb41:
0042cb41  8b0c8500124500            MOV ECX,dword ptr [EAX*0x4 + DAT_00451200]  ; DAT_00451200
0042cb48  c7048d881245000b000000    MOV dword ptr [ECX*0x4 + DAT_00451288],0xb  ; DAT_00451288
LAB_0042cb53:
0042cb53  396c2430                  CMP dword ptr [ESP + local_a74],EBP
0042cb57  741c                      JZ LAB_0042cb75
0042cb59  55                        PUSH EBP
0042cb5a  b914564500                MOV ECX,DAT_00455614  ; DAT_00455614
0042cb5f  e8cc4efdff                CALL FUN_00401a30  ; FUN_00401a30
0042cb64  c704b5881245000b000000    MOV dword ptr [ESI*0x4 + DAT_00451288],0xb  ; DAT_00451288
0042cb6f  892d20124500              MOV dword ptr [DAT_00451220],EBP  ; DAT_00451220
LAB_0042cb75:
0042cb75  833dc812450003            CMP dword ptr [DAT_004512c8],0x3  ; DAT_004512c8
0042cb7c  0f8534150000              JNZ LAB_0042e0b6
0042cb82  8b6c2414                  MOV EBP,dword ptr [ESP + local_a90]
LAB_0042cb86:
0042cb86  8b7c241c                  MOV EDI,dword ptr [ESP + local_a88]
0042cb8a  33f6                      XOR ESI,ESI
0042cb8c  833f04                    CMP dword ptr [EDI],0x4
0042cb8f  0f8421150000              JZ LAB_0042e0b6
0042cb95  8b5c2424                  MOV EBX,dword ptr [ESP + local_a80]
0042cb99  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cb9f  53                        PUSH EBX
0042cba0  56                        PUSH ESI
0042cba1  56                        PUSH ESI
0042cba2  6a08                      PUSH 0x8
0042cba4  6a03                      PUSH 0x3
0042cba6  6a03                      PUSH 0x3
0042cba8  8974244c                  MOV dword ptr [ESP + local_a70],ESI
0042cbac  89742438                  MOV dword ptr [ESP + local_a84],ESI
0042cbb0  89742448                  MOV dword ptr [ESP + local_a74],ESI
0042cbb4  89742450                  MOV dword ptr [ESP + local_a6c],ESI
0042cbb8  89742430                  MOV dword ptr [ESP + local_a8c],ESI
0042cbbc  e84f240100                CALL FUN_0043f010  ; FUN_0043f010
0042cbc1  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cbc7  53                        PUSH EBX
0042cbc8  56                        PUSH ESI
0042cbc9  6a01                      PUSH 0x1
0042cbcb  6a0f                      PUSH 0xf
0042cbcd  689f000000                PUSH 0x9f
0042cbd2  6a03                      PUSH 0x3
0042cbd4  e837240100                CALL FUN_0043f010  ; FUN_0043f010
0042cbd9  39356cd04400              CMP dword ptr [DAT_0044d06c],ESI  ; DAT_0044d06c
0042cbdf  7514                      JNZ LAB_0042cbf5
0042cbe1  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cbe7  53                        PUSH EBX
0042cbe8  56                        PUSH ESI
0042cbe9  56                        PUSH ESI
0042cbea  6a09                      PUSH 0x9
0042cbec  6a10                      PUSH 0x10
0042cbee  6a5c                      PUSH 0x5c
0042cbf0  e81b240100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cbf5:
0042cbf5  833d6cd0440001            CMP dword ptr [DAT_0044d06c],0x1  ; DAT_0044d06c
0042cbfc  7514                      JNZ LAB_0042cc12
0042cbfe  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cc04  53                        PUSH EBX
0042cc05  56                        PUSH ESI
0042cc06  56                        PUSH ESI
0042cc07  6a0a                      PUSH 0xa
0042cc09  6a27                      PUSH 0x27
0042cc0b  6a40                      PUSH 0x40
0042cc0d  e8fe230100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cc12:
0042cc12  833d6cd0440002            CMP dword ptr [DAT_0044d06c],0x2  ; DAT_0044d06c
0042cc19  7514                      JNZ LAB_0042cc2f
0042cc1b  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cc21  53                        PUSH EBX
0042cc22  56                        PUSH ESI
0042cc23  56                        PUSH ESI
0042cc24  6a0b                      PUSH 0xb
0042cc26  6a40                      PUSH 0x40
0042cc28  6a28                      PUSH 0x28
0042cc2a  e8e1230100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cc2f:
0042cc2f  833d6cd0440003            CMP dword ptr [DAT_0044d06c],0x3  ; DAT_0044d06c
0042cc36  7514                      JNZ LAB_0042cc4c
0042cc38  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cc3e  53                        PUSH EBX
0042cc3f  56                        PUSH ESI
0042cc40  56                        PUSH ESI
0042cc41  6a0c                      PUSH 0xc
0042cc43  6a57                      PUSH 0x57
0042cc45  6a0f                      PUSH 0xf
0042cc47  e8c4230100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cc4c:
0042cc4c  833d6cd0440004            CMP dword ptr [DAT_0044d06c],0x4  ; DAT_0044d06c
0042cc53  7514                      JNZ LAB_0042cc69
0042cc55  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cc5b  53                        PUSH EBX
0042cc5c  56                        PUSH ESI
0042cc5d  56                        PUSH ESI
0042cc5e  6a0d                      PUSH 0xd
0042cc60  6a6f                      PUSH 0x6f
0042cc62  6a25                      PUSH 0x25
0042cc64  e8a7230100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cc69:
0042cc69  833d6cd0440005            CMP dword ptr [DAT_0044d06c],0x5  ; DAT_0044d06c
0042cc70  7517                      JNZ LAB_0042cc89
0042cc72  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cc78  53                        PUSH EBX
0042cc79  56                        PUSH ESI
0042cc7a  56                        PUSH ESI
0042cc7b  6a0e                      PUSH 0xe
0042cc7d  6889000000                PUSH 0x89
0042cc82  6a65                      PUSH 0x65
0042cc84  e887230100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cc89:
0042cc89  833d28d0440001            CMP dword ptr [DAT_0044d028],0x1  ; DAT_0044d028
0042cc90  750c                      JNZ LAB_0042cc9e
0042cc92  b864000000                MOV EAX,0x64
0042cc97  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0042cc9c  eb05                      JMP LAB_0042cca3
LAB_0042cc9e:
0042cc9e  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_0042cca3:
0042cca3  833f01                    CMP dword ptr [EDI],0x1
0042cca6  742d                      JZ LAB_0042ccd5
0042cca8  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
0042ccae  69c090090000              IMUL EAX,EAX,0x990
0042ccb4  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042ccba  6a5b                      PUSH 0x5b
0042ccbc  68ae000000                PUSH 0xae
0042ccc1  689b9bff00                PUSH 0xff9b9b
0042ccc6  56                        PUSH ESI
0042ccc7  8d84027c61d404            LEA EAX,[EDX + EAX*0x1 + 0x4d4617c]
0042ccce  50                        PUSH EAX
0042cccf  51                        PUSH ECX
0042ccd0  e9e0000000                JMP LAB_0042cdb5
LAB_0042ccd5:
0042ccd5  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0042ccdb  b867666666                MOV EAX,0x66666667
0042cce0  f7e9                      IMUL ECX
0042cce2  c1fa02                    SAR EDX,0x2
0042cce5  8bc2                      MOV EAX,EDX
0042cce7  c1e81f                    SHR EAX,0x1f
0042ccea  03c2                      ADD EAX,EDX
0042ccec  8d0480                    LEA EAX,[EAX + EAX*0x4]
0042ccef  03c0                      ADD EAX,EAX
0042ccf1  2bc8                      SUB ECX,EAX
0042ccf3  7405                      JZ LAB_0042ccfa
0042ccf5  a3940b4500                MOV [DAT_00450b94],EAX  ; DAT_00450b94
LAB_0042ccfa:
0042ccfa  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cd00  53                        PUSH EBX
0042cd01  56                        PUSH ESI
0042cd02  56                        PUSH ESI
0042cd03  6a17                      PUSH 0x17
0042cd05  6a57                      PUSH 0x57
0042cd07  6a0f                      PUSH 0xf
0042cd09  e802230100                CALL FUN_0043f010  ; FUN_0043f010
0042cd0e  833d6cd0440003            CMP dword ptr [DAT_0044d06c],0x3  ; DAT_0044d06c
0042cd15  7514                      JNZ LAB_0042cd2b
0042cd17  8b0d78114500              MOV ECX,dword ptr [DAT_00451178]  ; DAT_00451178
0042cd1d  53                        PUSH EBX
0042cd1e  56                        PUSH ESI
0042cd1f  56                        PUSH ESI
0042cd20  6a16                      PUSH 0x16
0042cd22  6a57                      PUSH 0x57
0042cd24  6a0f                      PUSH 0xf
0042cd26  e8e5220100                CALL FUN_0043f010  ; FUN_0043f010
LAB_0042cd2b:
0042cd2b  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0042cd31  b867666666                MOV EAX,0x66666667
0042cd36  f7e9                      IMUL ECX
0042cd38  c1fa02                    SAR EDX,0x2
0042cd3b  8bc2                      MOV EAX,EDX
0042cd3d  c1e81f                    SHR EAX,0x1f
0042cd40  03c2                      ADD EAX,EDX
0042cd42  83f805                    CMP EAX,0x5
0042cd45  6a5b                      PUSH 0x5b
0042cd47  7d2c                      JGE LAB_0042cd75
0042cd49  68c2000000                PUSH 0xc2
0042cd4e  689b9bff00                PUSH 0xff9b9b
0042cd53  0431                      ADD AL,0x31
0042cd55  56                        PUSH ESI
0042cd56  8d94244c080000            LEA EDX,[ESP + 0x84c]
0042cd5d  8884244c080000            MOV byte ptr [ESP + local_268],AL
0042cd64  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042cd69  52                        PUSH EDX
0042cd6a  c684245108000000          MOV byte ptr [ESP + local_268+0x1],0x0
0042cd72  50                        PUSH EAX
0042cd73  eb40                      JMP LAB_0042cdb5
LAB_0042cd75:
0042cd75  8b0d389a4400              MOV ECX,dword ptr [s_Survival_00449a38]  ; s_Survival_00449a38, str="Survival"
0042cd7b  8b153c9a4400              MOV EDX,dword ptr [s_ival_00449a38+4]  ; s_ival_00449a38+4, str="ival"
0042cd81  a0409a4400                MOV AL,[s__00449a38+8]  ; s__00449a38+8
0042cd86  68ae000000                PUSH 0xae
0042cd8b  689b9bff00                PUSH 0xff9b9b
0042cd90  898c2448080000            MOV dword ptr [ESP + local_268],ECX
0042cd97  56                        PUSH ESI
0042cd98  8d8c244c080000            LEA ECX,[ESP + 0x84c]
0042cd9f  89942450080000            MOV dword ptr [ESP + local_264],EDX
0042cda6  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042cdac  51                        PUSH ECX
0042cdad  88842458080000            MOV byte ptr [ESP + local_260],AL
0042cdb4  52                        PUSH EDX
LAB_0042cdb5:
0042cdb5  e8d644fdff                CALL FUN_00401290  ; FUN_00401290
0042cdba  a1300c4500                MOV EAX,[DAT_00450c30]  ; DAT_00450c30
0042cdbf  83c418                    ADD ESP,0x18
0042cdc2  83f802                    CMP EAX,0x2
0042cdc5  7514                      JNZ LAB_0042cddb
0042cdc7  6a73                      PUSH 0x73
0042cdc9  68ae000000                PUSH 0xae
0042cdce  689b9bff00                PUSH 0xff9b9b
0042cdd3  56                        PUSH ESI
0042cdd4  68309a4400                PUSH DAT_00449a30  ; DAT_00449a30, str="Easy"
0042cdd9  eb56                      JMP LAB_0042ce31
LAB_0042cddb:
0042cddb  83f801                    CMP EAX,0x1
0042cdde  751b                      JNZ LAB_0042cdfb
0042cde0  8b0d08564500              MOV ECX,dword ptr [DAT_00455608]  ; DAT_00455608
0042cde6  6a73                      PUSH 0x73
0042cde8  68ae000000                PUSH 0xae
0042cded  689b9bff00                PUSH 0xff9b9b
0042cdf2  56                        PUSH ESI
0042cdf3  68289a4400                PUSH s_Normal_00449a28  ; s_Normal_00449a28, str="Normal"
0042cdf8  51                        PUSH ECX
0042cdf9  eb3c                      JMP LAB_0042ce37
LAB_0042cdfb:
0042cdfb  3bc6                      CMP EAX,ESI
0042cdfd  751b                      JNZ LAB_0042ce1a
0042cdff  8b1508564500              MOV EDX,dword ptr [DAT_00455608]  ; DAT_00455608
0042ce05  6a73                      PUSH 0x73
0042ce07  68ae000000                PUSH 0xae
0042ce0c  689b9bff00                PUSH 0xff9b9b
0042ce11  56                        PUSH ESI
0042ce12  681c9a4400                PUSH s_Difficult_00449a1c  ; s_Difficult_00449a1c, str="Difficult"
0042ce17  52                        PUSH EDX
0042ce18  eb1d                      JMP LAB_0042ce37
LAB_0042ce1a:
0042ce1a  83f8ff                    CMP EAX,-0x1
0042ce1d  7520                      JNZ LAB_0042ce3f
0042ce1f  6a73                      PUSH 0x73
0042ce21  68ae000000                PUSH 0xae
0042ce26  689b9bff00                PUSH 0xff9b9b
0042ce2b  56                        PUSH ESI
0042ce2c  68149a4400                PUSH s_CRAZY!_00449a14  ; s_CRAZY!_00449a14, str="CRAZY!"
LAB_0042ce31:
0042ce31  a108564500                MOV EAX,[DAT_00455608]  ; DAT_00455608
0042ce36  50                        PUSH EAX
LAB_0042ce37:
0042ce37  e85444fdff                CALL FUN_00401290  ; FUN_00401290
0042ce3c  83c418                    ADD ESP,0x18
LAB_0042ce3f:
0042ce3f  8d4504                    LEA EAX,[EBP + 0x4]
0042ce42  8d8d94010000              LEA ECX,[EBP + 0x194]
0042ce48  8b6c243c                  MOV EBP,dword ptr [ESP + local_a68]
0042ce4c  8bf8                      MOV EDI,EAX
0042ce4e  b868124500                MOV EAX,DAT_00451268  ; DAT_00451268
0042ce53  8bf1                      MOV ESI,ECX
0042ce55  ba01000000                MOV EDX,0x1
0042ce5a  8d9b00000000              LEA EBX,[EBX]
LAB_0042ce60:
0042ce60  803f00                    CMP byte ptr [EDI],0x0
0042ce63  0f849e000000              JZ LAB_0042cf07
0042ce69  8b0e                      MOV ECX,dword ptr [ESI]
0042ce6b  80b9cd00000000            CMP byte ptr [ECX + 0xcd],0x0
0042ce72  7415                      JZ LAB_0042ce89
0042ce74  833800                    CMP dword ptr [EAX],0x0  ; DAT_00451268, DAT_0045126c
0042ce77  7509                      JNZ LAB_0042ce82
0042ce79  83fd03                    CMP EBP,0x3
0042ce7c  7504                      JNZ LAB_0042ce82
0042ce7e  89542434                  MOV dword ptr [ESP + local_a70],EDX
LAB_0042ce82:
0042ce82  8910                      MOV dword ptr [EAX],EDX  ; DAT_00451268, DAT_0045126c
0042ce84  e97e000000                JMP LAB_0042cf07
LAB_0042ce89:
0042ce89  80b9ce00000000            CMP byte ptr [ECX + 0xce],0x0
0042ce90  7412                      JZ LAB_0042cea4
0042ce92  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042ce95  7509                      JNZ LAB_0042cea0
0042ce97  83fd03                    CMP EBP,0x3
0042ce9a  7504                      JNZ LAB_0042cea0
0042ce9c  89542420                  MOV dword ptr [ESP + local_a84],EDX
LAB_0042cea0:
0042cea0  8910                      MOV dword ptr [EAX],EDX  ; DAT_0045126c
0042cea2  eb63                      JMP LAB_0042cf07
LAB_0042cea4:
0042cea4  80b9d000000000            CMP byte ptr [ECX + 0xd0],0x0
0042ceab  7412                      JZ LAB_0042cebf
0042cead  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042ceb0  7509                      JNZ LAB_0042cebb
0042ceb2  83fd03                    CMP EBP,0x3
0042ceb5  7504                      JNZ LAB_0042cebb
0042ceb7  89542438                  MOV dword ptr [ESP + local_a6c],EDX
LAB_0042cebb:
0042cebb  8910                      MOV dword ptr [EAX],EDX  ; DAT_0045126c
0042cebd  eb48                      JMP LAB_0042cf07
LAB_0042cebf:
0042cebf  80b9cf00000000            CMP byte ptr [ECX + 0xcf],0x0
0042cec6  7412                      JZ LAB_0042ceda
0042cec8  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042cecb  7509                      JNZ LAB_0042ced6
0042cecd  83fd03                    CMP EBP,0x3
0042ced0  7504                      JNZ LAB_0042ced6
0042ced2  89542430                  MOV dword ptr [ESP + local_a74],EDX
LAB_0042ced6:
0042ced6  8910                      MOV dword ptr [EAX],EDX  ; DAT_0045126c
0042ced8  eb2d                      JMP LAB_0042cf07
LAB_0042ceda:
0042ceda  80b9d100000000            CMP byte ptr [ECX + 0xd1],0x0
0042cee1  7412                      JZ LAB_0042cef5
0042cee3  833800                    CMP dword ptr [EAX],0x0  ; DAT_0045126c
0042cee6  7509                      JNZ LAB_0042cef1
0042cee8  83fd03                    CMP EBP,0x3
0042ceeb  7504                      JNZ LAB_0042cef1
0042ceed  89542418                  MOV dword ptr [ESP + local_a8c],EDX
LAB_0042cef1:
0042cef1  8910                      MOV dword ptr [EAX],EDX  ; DAT_0045126c
0042cef3  eb12                      JMP LAB_0042cf07
LAB_0042cef5:
0042cef5  33d2                      XOR EDX,EDX
0042cef7  3891d2000000              CMP byte ptr [ECX + 0xd2],DL
0042cefd  0f95c2                    SETNZ DL
0042cf00  8910                      MOV dword ptr [EAX],EDX  ; DAT_0045126c
0042cf02  ba01000000                MOV EDX,0x1
LAB_0042cf07:
0042cf07  83c004                    ADD EAX,0x4
0042cf0a  03fa                      ADD EDI,EDX
0042cf0c  83c604                    ADD ESI,0x4
0042cf0f  3d88124500                CMP EAX,DAT_00451288  ; DAT_00451288
0042cf14  0f8c46ffffff              JL LAB_0042ce60
0042cf1a  837c243400                CMP dword ptr [ESP + local_a70],0x0
0042cf1f  7412                      JZ LAB_0042cf33
0042cf21  29156cd04400              SUB dword ptr [DAT_0044d06c],EDX  ; DAT_0044d06c
0042cf27  790a                      JNS LAB_0042cf33
0042cf29  c7056cd0440005000000      MOV dword ptr [DAT_0044d06c],0x5  ; DAT_0044d06c
LAB_0042cf33:
0042cf33  837c242000                CMP dword ptr [ESP + local_a84],0x0
0042cf38  7416                      JZ LAB_0042cf50
0042cf3a  a16cd04400                MOV EAX,[DAT_0044d06c]  ; DAT_0044d06c
0042cf3f  83c001                    ADD EAX,0x1
0042cf42  99                        CDQ
0042cf43  b906000000                MOV ECX,0x6
0042cf48  f7f9                      IDIV ECX
0042cf4a  89156cd04400              MOV dword ptr [DAT_0044d06c],EDX  ; DAT_0044d06c
LAB_0042cf50:
0042cf50  8b542438                  MOV EDX,dword ptr [ESP + local_a6c]
0042cf54  8b442430                  MOV EAX,dword ptr [ESP + local_a74]
0042cf58  8b74241c                  MOV ESI,dword ptr [ESP + local_a88]
0042cf5c  8b0e                      MOV ECX,dword ptr [ESI]
0042cf5e  53                        PUSH EBX
0042cf5f  52                        PUSH EDX
0042cf60  50                        PUSH EAX
0042cf61  51                        PUSH ECX
0042cf62  e8c951fdff                CALL FUN_00402130  ; FUN_00402130
0042cf67  33ff                      XOR EDI,EDI
0042cf69  83c410                    ADD ESP,0x10
0042cf6c  393d980b4500              CMP dword ptr [DAT_00450b98],EDI  ; DAT_00450b98
0042cf72  7516                      JNZ LAB_0042cf8a
0042cf74  397c2418                  CMP dword ptr [ESP + local_a8c],EDI
0042cf78  0f840b080000              JZ LAB_0042d789
0042cf7e  393d6cd04400              CMP dword ptr [DAT_0044d06c],EDI  ; DAT_0044d06c
0042cf84  0f857c070000              JNZ LAB_0042d706
LAB_0042cf8a:
0042cf8a  893db00b4500              MOV dword ptr [DAT_00450bb0],EDI  ; DAT_00450bb0
0042cf90  893db40b4500              MOV dword ptr [DAT_00450bb4],EDI  ; DAT_00450bb4
0042cf96  833e01                    CMP dword ptr [ESI],0x1
0042cf99  0f85a9000000              JNZ LAB_0042d048
0042cf9f  a1940b4500                MOV EAX,[DAT_00450b94]  ; DAT_00450b94
0042cfa4  3bc7                      CMP EAX,EDI
0042cfa6  c7059c0b450046000000      MOV dword ptr [DAT_00450b9c],0x46  ; DAT_00450b9c
0042cfb0  893da80b4500              MOV dword ptr [DAT_00450ba8],EDI  ; DAT_00450ba8
0042cfb6  893dac0b4500              MOV dword ptr [DAT_00450bac],EDI  ; DAT_00450bac
0042cfbc  893da40b4500              MOV dword ptr [DAT_00450ba4],EDI  ; DAT_00450ba4
0042cfc2  893d28d04400              MOV dword ptr [DAT_0044d028],EDI  ; DAT_0044d028
0042cfc8  750c                      JNZ LAB_0042cfd6
0042cfca  c70524d0440001000000      MOV dword ptr [DAT_0044d024],0x1  ; DAT_0044d024
0042cfd4  eb53                      JMP LAB_0042d029
LAB_0042cfd6:
0042cfd6  83f80a                    CMP EAX,0xa
0042cfd9  750c                      JNZ LAB_0042cfe7
0042cfdb  c70524d0440002000000      MOV dword ptr [DAT_0044d024],0x2  ; DAT_0044d024
0042cfe5  eb42                      JMP LAB_0042d029
LAB_0042cfe7:
0042cfe7  83f814                    CMP EAX,0x14
0042cfea  750c                      JNZ LAB_0042cff8
0042cfec  c70524d0440003000000      MOV dword ptr [DAT_0044d024],0x3  ; DAT_0044d024
0042cff6  eb31                      JMP LAB_0042d029
LAB_0042cff8:
0042cff8  83f81e                    CMP EAX,0x1e
0042cffb  750c                      JNZ LAB_0042d009
0042cffd  c70524d0440004000000      MOV dword ptr [DAT_0044d024],0x4  ; DAT_0044d024
0042d007  eb20                      JMP LAB_0042d029
LAB_0042d009:
0042d009  83f828                    CMP EAX,0x28
0042d00c  750c                      JNZ LAB_0042d01a
0042d00e  c70524d0440005000000      MOV dword ptr [DAT_0044d024],0x5  ; DAT_0044d024
0042d018  eb0f                      JMP LAB_0042d029
LAB_0042d01a:
0042d01a  83f832                    CMP EAX,0x32
0042d01d  750a                      JNZ LAB_0042d029
0042d01f  c70524d0440006000000      MOV dword ptr [DAT_0044d024],0x6  ; DAT_0044d024
LAB_0042d029:
0042d029  83c8ff                    OR EAX,0xffffffff
0042d02c  a36cfb4400                MOV [DAT_0044fb6c],EAX  ; DAT_0044fb6c
0042d031  893da00b4500              MOV dword ptr [DAT_00450ba0],EDI  ; DAT_00450ba0
0042d037  a380f84400                MOV [DAT_0044f880],EAX  ; DAT_0044f880
0042d03c  893dc80b4500              MOV dword ptr [DAT_00450bc8],EDI  ; DAT_00450bc8
0042d042  893dc40b4500              MOV dword ptr [DAT_00450bc4],EDI  ; DAT_00450bc4
LAB_0042d048:
0042d048  8b542440                  MOV EDX,dword ptr [ESP + local_a64]
0042d04c  8d842414080000            LEA EAX,[ESP + 0x814]
0042d053  50                        PUSH EAX
0042d054  893a                      MOV dword ptr [EDX],EDI
0042d056  ff15a4704400              CALL dword ptr [PTR_GetLocalTime_004470a4]  ; PTR_GetLocalTime_004470a4
0042d05c  0fb78c2420080000          MOVZX ECX,word ptr [ESP + local_284]
0042d064  0fb794241e080000          MOVZX EDX,word ptr [ESP + local_288+0x2]
0042d06c  0fb784241c080000          MOVZX EAX,word ptr [ESP + local_288]
0042d074  8b2d74714400              MOV EBP,dword ptr [PTR_sprintf_00447174]  ; PTR_sprintf_00447174
0042d07a  51                        PUSH ECX
0042d07b  0fb78c241e080000          MOVZX ECX,word ptr [ESP + local_28c+0x2]
0042d083  52                        PUSH EDX
0042d084  0fb794241e080000          MOVZX EDX,word ptr [ESP + local_290+0x2]
0042d08c  50                        PUSH EAX
0042d08d  0fb7842420080000          MOVZX EAX,word ptr [ESP + local_290]
0042d095  51                        PUSH ECX
0042d096  52                        PUSH EDX
0042d097  50                        PUSH EAX
0042d098  8d8c24b8080000            LEA ECX,[ESP + 0x8b8]
0042d09f  68f8994400                PUSH s_%4d%02d%02d_%02d%02d%02d_004499f8  ; s_%4d%02d%02d_%02d%02d%02d_004499f8, str="%4d%02d%02d_%02d%02d%02d"
0042d0a4  51                        PUSH ECX
0042d0a5  ffd5                      CALL EBP
0042d0a7  83c420                    ADD ESP,0x20
0042d0aa  833e01                    CMP dword ptr [ESI],0x1
0042d0ad  0f85c9000000              JNZ LAB_0042d17c
0042d0b3  8b0d940b4500              MOV ECX,dword ptr [DAT_00450b94]  ; DAT_00450b94
0042d0b9  b867666666                MOV EAX,0x66666667
0042d0be  f7e9                      IMUL ECX
0042d0c0  c1fa02                    SAR EDX,0x2
0042d0c3  8bc2                      MOV EAX,EDX
0042d0c5  c1e81f                    SHR EAX,0x1f
0042d0c8  03c2                      ADD EAX,EDX
0042d0ca  83f805                    CMP EAX,0x5
0042d0cd  0f8d79000000              JGE LAB_0042d14c
0042d0d3  83c001                    ADD EAX,0x1
0042d0d6  50                        PUSH EAX
0042d0d7  8d94242c080000            LEA EDX,[ESP + 0x82c]
0042d0de  68087b4400                PUSH DAT_00447b08  ; DAT_00447b08, str="%d"
0042d0e3  52                        PUSH EDX
0042d0e4  ffd5                      CALL EBP
0042d0e6  8d8424ac080000            LEA EAX,[ESP + 0x8ac]
0042d0ed  83c40c                    ADD ESP,0xc
0042d0f0  83c0ff                    ADD EAX,-0x1
LAB_0042d0f3:
0042d0f3  8a4801                    MOV CL,byte ptr [EAX + local_204]
0042d0f6  83c001                    ADD EAX,0x1
0042d0f9  84c9                      TEST CL,CL
0042d0fb  75f6                      JNZ LAB_0042d0f3
0042d0fd  8b0df0994400              MOV ECX,dword ptr [s__Stage__004499f0]  ; s__Stage__004499f0, str="_Stage_"
0042d103  8b15f4994400              MOV EDX,dword ptr [s_ge__004499f0+4]  ; s_ge__004499f0+4, str="ge_"
0042d109  8908                      MOV dword ptr [EAX],ECX
0042d10b  895004                    MOV dword ptr [EAX + local_200],EDX  ; Rsrc_Bitmap_MENU_CLIP_404.ImageData[29031], str="oo"
0042d10e  8d842428080000            LEA EAX,[ESP + 0x828]
0042d115  8bd0                      MOV EDX,EAX
LAB_0042d117:
0042d117  8a08                      MOV CL,byte ptr [EAX]
0042d119  83c001                    ADD EAX,0x1
0042d11c  84c9                      TEST CL,CL
0042d11e  75f7                      JNZ LAB_0042d117
0042d120  8dbc24a0080000            LEA EDI,[ESP + 0x8a0]
0042d127  2bc2                      SUB EAX,EDX
0042d129  83c7ff                    ADD EDI,-0x1
0042d12c  8d642400                  LEA ESP,[ESP]
LAB_0042d130:
0042d130  8a4f01                    MOV CL,byte ptr [EDI + local_204]
0042d133  83c701                    ADD EDI,0x1
0042d136  84c9                      TEST CL,CL
0042d138  75f6                      JNZ LAB_0042d130
0042d13a  8bc8                      MOV ECX,EAX
0042d13c  c1e902                    SHR ECX,0x2
0042d13f  8bf2                      MOV ESI,EDX
0042d141  f3a5                      MOVSD.REP ES:EDI,ESI
0042d143  8bc8                      MOV ECX,EAX
0042d145  83e103                    AND ECX,0x3
0042d148  f3a4                      MOVSB.REP ES:EDI,ESI
0042d14a  eb30                      JMP LAB_0042d17c
LAB_0042d14c:
0042d14c  8d8424a0080000            LEA EAX,[ESP + 0x8a0]
0042d153  83c0ff                    ADD EAX,-0x1
LAB_0042d156:
0042d156  8a4801                    MOV CL,byte ptr [EAX + local_204]
0042d159  83c001                    ADD EAX,0x1
0042d15c  84c9                      TEST CL,CL
0042d15e  75f6                      JNZ LAB_0042d156
0042d160  8b0de4994400              MOV ECX,dword ptr [s__Survival_004499e4]  ; s__Survival_004499e4, str="_Survival"
0042d166  8b15e8994400              MOV EDX,dword ptr [s_vival_004499e4+4]  ; s_vival_004499e4+4, str="vival"
0042d16c  8908                      MOV dword ptr [EAX],ECX
0042d16e  668b0dec994400            MOV CX,word ptr [s_l_004499e4+8]  ; s_l_004499e4+8
0042d175  895004                    MOV dword ptr [EAX + local_200],EDX
0042d178  66894808                  MOV word ptr [EAX + local_1fc],CX
LAB_0042d17c:
0042d17c  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042d180  33db                      XOR EBX,EBX
0042d182  391a                      CMP dword ptr [EDX],EBX
0042d184  751b                      JNZ LAB_0042d1a1
0042d186  8dbc24a0080000            LEA EDI,[ESP + 0x8a0]
0042d18d  83c7ff                    ADD EDI,-0x1
LAB_0042d190:
0042d190  8a4701                    MOV AL,byte ptr [EDI + local_204]
0042d193  83c701                    ADD EDI,0x1
0042d196  84c0                      TEST AL,AL
0042d198  75f6                      JNZ LAB_0042d190
0042d19a  a1e0994400                MOV EAX,[DAT_004499e0]  ; DAT_004499e0, str="_VS"
0042d19f  8907                      MOV dword ptr [EDI],EAX  ; Rsrc_Bitmap_MENU_BACK2_404.ImageData[64319]
LAB_0042d1a1:
0042d1a1  8d8c24a0080000            LEA ECX,[ESP + 0x8a0]
0042d1a8  51                        PUSH ECX
0042d1a9  68d8994400                PUSH s_%s.lfr_004499d8  ; s_%s.lfr_004499d8, str="%s.lfr"
0042d1ae  6898fd4400                PUSH DAT_0044fd98  ; DAT_0044fd98
0042d1b3  ffd5                      CALL EBP
0042d1b5  83c40c                    ADD ESP,0xc
0042d1b8  391de40b4500              CMP dword ptr [DAT_00450be4],EBX  ; DAT_00450be4
0042d1be  891d6c0b4500              MOV dword ptr [DAT_00450b6c],EBX  ; DAT_00450b6c
0042d1c4  740a                      JZ LAB_0042d1d0
0042d1c6  c705700b450001000000      MOV dword ptr [DAT_00450b70],0x1  ; DAT_00450b70
LAB_0042d1d0:
0042d1d0  391d980b4500              CMP dword ptr [DAT_00450b98],EBX  ; DAT_00450b98
0042d1d6  53                        PUSH EBX
0042d1d7  741c                      JZ LAB_0042d1f5
0042d1d9  6826020000                PUSH 0x226
0042d1de  681a030000                PUSH 0x31a
0042d1e3  53                        PUSH EBX
0042d1e4  53                        PUSH EBX
0042d1e5  e8767ffeff                CALL FUN_00415160  ; FUN_00415160
0042d1ea  83c414                    ADD ESP,0x14
0042d1ed  891d980b4500              MOV dword ptr [DAT_00450b98],EBX  ; DAT_00450b98
0042d1f3  eb0a                      JMP LAB_0042d1ff
LAB_0042d1f5:
0042d1f5  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042d1fa  e83148fdff                CALL FUN_00401a30  ; FUN_00401a30
LAB_0042d1ff:
0042d1ff  8b742414                  MOV ESI,dword ptr [ESP + local_a90]
0042d203  6886010000                PUSH 0x186
0042d208  8d460e                    LEA EAX,[ESI + 0xe]
0042d20b  53                        PUSH EBX
0042d20c  50                        PUSH EAX
0042d20d  e88e7e0100                CALL memset  ; memset
0042d212  83c40c                    ADD ESP,0xc
0042d215  833d28d0440001            CMP dword ptr [DAT_0044d028],0x1  ; DAT_0044d028
0042d21c  7541                      JNZ LAB_0042d25f
0042d21e  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0042d224  8b828423d804              MOV EAX,dword ptr [EDX + 0x4d82384]
0042d22a  83e802                    SUB EAX,0x2
0042d22d  50                        PUSH EAX
0042d22e  68da000000                PUSH 0xda
0042d233  e8389ffeff                CALL FUN_00417170  ; FUN_00417170
0042d238  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0042d23d  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042d243  8b918423d804              MOV EDX,dword ptr [ECX + 0x4d82384]
0042d249  83ea03                    SUB EDX,0x3
0042d24c  83c408                    ADD ESP,0x8
0042d24f  3bc2                      CMP EAX,EDX
0042d251  7511                      JNZ LAB_0042d264
0042d253  b863000000                MOV EAX,0x63
0042d258  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0042d25d  eb05                      JMP LAB_0042d264
LAB_0042d25f:
0042d25f  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
LAB_0042d264:
0042d264  8bfe                      MOV EDI,ESI
0042d266  33ed                      XOR EBP,EBP
0042d268  89442434                  MOV dword ptr [ESP + local_a70],EAX
0042d26c  33db                      XOR EBX,EBX
0042d26e  8db794010000              LEA ESI,[EDI + 0x194]
0042d274  eb0a                      JMP LAB_0042d280
LAB_0042d280:
0042d280  8b049d88124500            MOV EAX,dword ptr [EBX*0x4 + DAT_00451288]  ; DAT_00451288, DAT_0045128c
0042d287  83f80a                    CMP EAX,0xa
0042d28a  0f8e42010000              JLE LAB_0042d3d2
0042d290  8b06                      MOV EAX,dword ptr [ESI]
0042d292  8b8864030000              MOV ECX,dword ptr [EAX + 0x364]
0042d298  8b7e28                    MOV EDI,dword ptr [ESI + 0x28]
0042d29b  8ba868030000              MOV EBP,dword ptr [EAX + 0x368]
0042d2a1  894c2420                  MOV dword ptr [ESP + local_a84],ECX
0042d2a5  8bcf                      MOV ECX,EDI
0042d2a7  e8248ffdff                CALL FUN_004061d0  ; FUN_004061d0
0042d2ac  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
0042d2b2  8b4c2420                  MOV ECX,dword ptr [ESP + local_a84]
0042d2b6  89af68030000              MOV dword ptr [EDI + 0x368],EBP
0042d2bc  8b9590000000              MOV EDX,dword ptr [EBP + 0x90]
0042d2c2  dd5f58                    FSTP double ptr [EDI + 0x58]
0042d2c5  d9ee                      FLDZ
0042d2c7  8b6c2414                  MOV EBP,dword ptr [ESP + local_a90]
0042d2cb  dd5f60                    FSTP double ptr [EDI + 0x60]
0042d2ce  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
0042d2d4  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0042d2da  dd5f68                    FSTP double ptr [EDI + 0x68]
0042d2dd  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0042d2e0  8b7c2434                  MOV EDI,dword ptr [ESP + local_a70]
0042d2e4  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042d2ea  69ff90090000              IMUL EDI,EDI,0x990
0042d2f0  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042d2f4  83c00e                    ADD EAX,0xe
0042d2f7  c6041801                  MOV byte ptr [EAX + EBX*0x1],0x1
0042d2fb  8b5628                    MOV EDX,dword ptr [ESI + 0x28]
0042d2fe  c742084b000000            MOV dword ptr [EDX + 0x8],0x4b
0042d305  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
0042d30b  8b8438b05dd404            MOV EAX,dword ptr [EAX + EDI*0x1 + 0x4d45db0]
0042d312  99                        CDQ
0042d313  2bc2                      SUB EAX,EDX
0042d315  d1f8                      SAR EAX,0x1
0042d317  50                        PUSH EAX
0042d318  68db000000                PUSH 0xdb
0042d31d  e84e9efeff                CALL FUN_00417170  ; FUN_00417170
0042d322  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
0042d328  8bc8                      MOV ECX,EAX
0042d32a  8b843ab05dd404            MOV EAX,dword ptr [EDX + EDI*0x1 + 0x4d45db0]
0042d331  99                        CDQ
0042d332  83e203                    AND EDX,0x3
0042d335  03c2                      ADD EAX,EDX
0042d337  c1f802                    SAR EAX,0x2
0042d33a  03c8                      ADD ECX,EAX
0042d33c  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0042d33f  894810                    MOV dword ptr [EAX + 0x10],ECX
0042d342  8b8dd4070000              MOV ECX,dword ptr [EBP + 0x7d4]
0042d348  8b9439b85dd404            MOV EDX,dword ptr [ECX + EDI*0x1 + 0x4d45db8]
0042d34f  2b9439b45dd404            SUB EDX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
0042d356  8d0439                    LEA EAX,[ECX + EDI*0x1]
0042d359  52                        PUSH EDX
0042d35a  68dc000000                PUSH 0xdc
0042d35f  e80c9efeff                CALL FUN_00417170  ; FUN_00417170
0042d364  8b8dd4070000              MOV ECX,dword ptr [EBP + 0x7d4]
0042d36a  038439b45dd404            ADD EAX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
0042d371  8b5628                    MOV EDX,dword ptr [ESI + 0x28]
0042d374  894218                    MOV dword ptr [EDX + 0x18],EAX
0042d377  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0042d37a  c7401400000000            MOV dword ptr [EAX + 0x14],0x0
0042d381  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0042d384  83c410                    ADD ESP,0x10
0042d387  db4010                    FILD dword ptr [EAX + 0x10]
0042d38a  dd5858                    FSTP double ptr [EAX + 0x58]
0042d38d  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0042d390  db4018                    FILD dword ptr [EAX + 0x18]
0042d393  dd5868                    FSTP double ptr [EAX + 0x68]
0042d396  8b4e28                    MOV ECX,dword ptr [ESI + 0x28]
0042d399  d9ee                      FLDZ
0042d39b  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
0042d39f  dd5960                    FSTP double ptr [ECX + 0x60]
0042d3a2  8b5628                    MOV EDX,dword ptr [ESI + 0x28]
0042d3a5  c78208030000c8000000      MOV dword ptr [EDX + 0x308],0xc8
0042d3af  833801                    CMP dword ptr [EAX],0x1
0042d3b2  750d                      JNZ LAB_0042d3c1
0042d3b4  8b4e28                    MOV ECX,dword ptr [ESI + 0x28]
0042d3b7  c78108030000f4010000      MOV dword ptr [ECX + 0x308],0x1f4
LAB_0042d3c1:
0042d3c1  8b4628                    MOV EAX,dword ptr [ESI + 0x28]
0042d3c4  8d530a                    LEA EDX,[EBX + 0xa]
0042d3c7  899054030000              MOV dword ptr [EAX + 0x354],EDX
0042d3cd  e938010000                JMP LAB_0042d50a
LAB_0042d3d2:
0042d3d2  3bc5                      CMP EAX,EBP
0042d3d4  0f8e34010000              JLE LAB_0042d50e
0042d3da  8b3e                      MOV EDI,dword ptr [ESI]
0042d3dc  8b8f64030000              MOV ECX,dword ptr [EDI + 0x364]
0042d3e2  8baf68030000              MOV EBP,dword ptr [EDI + 0x368]
0042d3e8  894c2420                  MOV dword ptr [ESP + local_a84],ECX
0042d3ec  8bcf                      MOV ECX,EDI
0042d3ee  e8dd8dfdff                CALL FUN_004061d0  ; FUN_004061d0
0042d3f3  dd05c8994400              FLD double ptr [DAT_004499c8]  ; DAT_004499c8
0042d3f9  8b4c2420                  MOV ECX,dword ptr [ESP + local_a84]
0042d3fd  89af68030000              MOV dword ptr [EDI + 0x368],EBP
0042d403  8b9590000000              MOV EDX,dword ptr [EBP + 0x90]
0042d409  dd5f58                    FSTP double ptr [EDI + 0x58]
0042d40c  dd05c0994400              FLD double ptr [DAT_004499c0]  ; DAT_004499c0
0042d412  8b6c2414                  MOV EBP,dword ptr [ESP + local_a90]
0042d416  dd5f60                    FSTP double ptr [EDI + 0x60]
0042d419  89971c030000              MOV dword ptr [EDI + 0x31c],EDX
0042d41f  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0042d425  dd5f68                    FSTP double ptr [EDI + 0x68]
0042d428  8b06                      MOV EAX,dword ptr [ESI]
0042d42a  8b7c2434                  MOV EDI,dword ptr [ESP + local_a70]
0042d42e  898864030000              MOV dword ptr [EAX + 0x364],ECX
0042d434  69ff90090000              IMUL EDI,EDI,0x990
0042d43a  8b442414                  MOV EAX,dword ptr [ESP + local_a90]
0042d43e  83c004                    ADD EAX,0x4
0042d441  c6041801                  MOV byte ptr [EAX + EBX*0x1],0x1
0042d445  8b16                      MOV EDX,dword ptr [ESI]
0042d447  c742084b000000            MOV dword ptr [EDX + 0x8],0x4b
0042d44e  8b85d4070000              MOV EAX,dword ptr [EBP + 0x7d4]
0042d454  8b8438b05dd404            MOV EAX,dword ptr [EAX + EDI*0x1 + 0x4d45db0]
0042d45b  99                        CDQ
0042d45c  2bc2                      SUB EAX,EDX
0042d45e  d1f8                      SAR EAX,0x1
0042d460  50                        PUSH EAX
0042d461  68dd000000                PUSH 0xdd
0042d466  e8059dfeff                CALL FUN_00417170  ; FUN_00417170
0042d46b  8b95d4070000              MOV EDX,dword ptr [EBP + 0x7d4]
0042d471  8bc8                      MOV ECX,EAX
0042d473  8b843ab05dd404            MOV EAX,dword ptr [EDX + EDI*0x1 + 0x4d45db0]
0042d47a  99                        CDQ
0042d47b  83e203                    AND EDX,0x3
0042d47e  03c2                      ADD EAX,EDX
0042d480  c1f802                    SAR EAX,0x2
0042d483  03c8                      ADD ECX,EAX
0042d485  8b06                      MOV EAX,dword ptr [ESI]
0042d487  894810                    MOV dword ptr [EAX + 0x10],ECX
0042d48a  8b8dd4070000              MOV ECX,dword ptr [EBP + 0x7d4]
0042d490  8b9439b85dd404            MOV EDX,dword ptr [ECX + EDI*0x1 + 0x4d45db8]
0042d497  2b9439b45dd404            SUB EDX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
0042d49e  8d0439                    LEA EAX,[ECX + EDI*0x1]
0042d4a1  52                        PUSH EDX
0042d4a2  68de000000                PUSH 0xde
0042d4a7  e8c49cfeff                CALL FUN_00417170  ; FUN_00417170
0042d4ac  8b8dd4070000              MOV ECX,dword ptr [EBP + 0x7d4]
0042d4b2  038439b45dd404            ADD EAX,dword ptr [ECX + EDI*0x1 + 0x4d45db4]
0042d4b9  8b16                      MOV EDX,dword ptr [ESI]
0042d4bb  894218                    MOV dword ptr [EDX + 0x18],EAX
0042d4be  8b06                      MOV EAX,dword ptr [ESI]
0042d4c0  c7401400000000            MOV dword ptr [EAX + 0x14],0x0
0042d4c7  8b06                      MOV EAX,dword ptr [ESI]
0042d4c9  83c410                    ADD ESP,0x10
0042d4cc  db4010                    FILD dword ptr [EAX + 0x10]
0042d4cf  dd5858                    FSTP double ptr [EAX + 0x58]
0042d4d2  8b06                      MOV EAX,dword ptr [ESI]
0042d4d4  db4018                    FILD dword ptr [EAX + 0x18]
0042d4d7  dd5868                    FSTP double ptr [EAX + 0x68]
0042d4da  8b0e                      MOV ECX,dword ptr [ESI]
0042d4dc  d9ee                      FLDZ
0042d4de  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
0042d4e2  dd5960                    FSTP double ptr [ECX + 0x60]
0042d4e5  8b16                      MOV EDX,dword ptr [ESI]
0042d4e7  c78208030000c8000000      MOV dword ptr [EDX + 0x308],0xc8
0042d4f1  833801                    CMP dword ptr [EAX],0x1
0042d4f4  750c                      JNZ LAB_0042d502
0042d4f6  8b0e                      MOV ECX,dword ptr [ESI]
0042d4f8  c78108030000f4010000      MOV dword ptr [ECX + 0x308],0x1f4
LAB_0042d502:
0042d502  8b16                      MOV EDX,dword ptr [ESI]
0042d504  899a54030000              MOV dword ptr [EDX + 0x354],EBX
LAB_0042d50a:
0042d50a  8bfd                      MOV EDI,EBP
0042d50c  33ed                      XOR EBP,EBP
LAB_0042d50e:
0042d50e  83c301                    ADD EBX,0x1
0042d511  83c604                    ADD ESI,0x4
0042d514  83fb08                    CMP EBX,0x8
0042d517  0f8c63fdffff              JL LAB_0042d280
0042d51d  b80a000000                MOV EAX,0xa
0042d522  8d8f98010000              LEA ECX,[EDI + 0x198]
0042d528  8d7046                    LEA ESI,[EAX + 0x46]
0042d52b  eb03                      JMP LAB_0042d530
LAB_0042d530:
0042d530  807c07fa00                CMP byte ptr [EDI + EAX*0x1 + -0x6],0x0
0042d535  7411                      JZ LAB_0042d548
0042d537  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
0042d53a  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042d540  7506                      JNZ LAB_0042d548
0042d542  898264030000              MOV dword ptr [EDX + 0x364],EAX
LAB_0042d548:
0042d548  807c07fb00                CMP byte ptr [EDI + EAX*0x1 + -0x5],0x0
0042d54d  7413                      JZ LAB_0042d562
0042d54f  8b11                      MOV EDX,dword ptr [ECX]
0042d551  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042d557  7509                      JNZ LAB_0042d562
0042d559  8d5801                    LEA EBX,[EAX + 0x1]
0042d55c  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042d562:
0042d562  807c07fc00                CMP byte ptr [EDI + EAX*0x1 + -0x4],0x0
0042d567  7414                      JZ LAB_0042d57d
0042d569  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0042d56c  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042d572  7509                      JNZ LAB_0042d57d
0042d574  8d5802                    LEA EBX,[EAX + 0x2]
0042d577  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042d57d:
0042d57d  807c07fd00                CMP byte ptr [EDI + EAX*0x1 + -0x3],0x0
0042d582  7414                      JZ LAB_0042d598
0042d584  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0042d587  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042d58d  7509                      JNZ LAB_0042d598
0042d58f  8d5803                    LEA EBX,[EAX + 0x3]
0042d592  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042d598:
0042d598  807c07fe00                CMP byte ptr [EDI + EAX*0x1 + -0x2],0x0
0042d59d  7414                      JZ LAB_0042d5b3
0042d59f  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
0042d5a2  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042d5a8  7509                      JNZ LAB_0042d5b3
0042d5aa  8d5804                    LEA EBX,[EAX + 0x4]
0042d5ad  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042d5b3:
0042d5b3  83c114                    ADD ECX,0x14
0042d5b6  83c005                    ADD EAX,0x5
0042d5b9  83ee01                    SUB ESI,0x1
0042d5bc  0f856effffff              JNZ LAB_0042d530
0042d5c2  892d240c4500              MOV dword ptr [DAT_00450c24],EBP  ; DAT_00450c24
0042d5c8  892d200c4500              MOV dword ptr [DAT_00450c20],EBP  ; DAT_00450c20
0042d5ce  892d1c0c4500              MOV dword ptr [DAT_00450c1c],EBP  ; DAT_00450c1c
0042d5d4  892d180c4500              MOV dword ptr [DAT_00450c18],EBP  ; DAT_00450c18
0042d5da  892d140c4500              MOV dword ptr [DAT_00450c14],EBP  ; DAT_00450c14
0042d5e0  892d100c4500              MOV dword ptr [DAT_00450c10],EBP  ; DAT_00450c10
0042d5e6  892d0c0c4500              MOV dword ptr [DAT_00450c0c],EBP  ; DAT_00450c0c
0042d5ec  892d080c4500              MOV dword ptr [DAT_00450c08],EBP  ; DAT_00450c08
0042d5f2  892d040c4500              MOV dword ptr [DAT_00450c04],EBP  ; DAT_00450c04
0042d5f8  892d280c4500              MOV dword ptr [DAT_00450c28],EBP  ; DAT_00450c28
0042d5fe  8b87d4070000              MOV EAX,dword ptr [EDI + 0x7d4]
0042d604  39a88423d804              CMP dword ptr [EAX + 0x4d82384],EBP
0042d60a  7e21                      JLE LAB_0042d62d
0042d60c  8d642400                  LEA ESP,[ESP]
LAB_0042d610:
0042d610  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
0042d616  56                        PUSH ESI
0042d617  e8c4eafdff                CALL FUN_0040c0e0  ; FUN_0040c0e0
0042d61c  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
0042d622  83c601                    ADD ESI,0x1
0042d625  3bb18423d804              CMP ESI,dword ptr [ECX + 0x4d82384]
0042d62b  7ce3                      JL LAB_0042d610
LAB_0042d62d:
0042d62d  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
0042d632  83f863                    CMP EAX,0x63
0042d635  740c                      JZ LAB_0042d643
0042d637  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
0042d63d  50                        PUSH EAX
0042d63e  e8ede9fdff                CALL FUN_0040c030  ; FUN_0040c030
LAB_0042d643:
0042d643  8b6c241c                  MOV EBP,dword ptr [ESP + local_a88]
0042d647  33db                      XOR EBX,EBX
0042d649  c70534d0440001000000      MOV dword ptr [DAT_0044d034],0x1  ; DAT_0044d034
0042d653  891dbc0b4500              MOV dword ptr [DAT_00450bbc],EBX  ; DAT_00450bbc
0042d659  891ddc0b4500              MOV dword ptr [DAT_00450bdc],EBX  ; DAT_00450bdc
0042d65f  837d0001                  CMP dword ptr [EBP],0x1
0042d663  754b                      JNZ LAB_0042d6b0
0042d665  8db794010000              LEA ESI,[EDI + 0x194]
LAB_0042d66b:
0042d66b  807c1f0400                CMP byte ptr [EDI + EBX*0x1 + 0x4],0x0
0042d670  7430                      JZ LAB_0042d6a2
0042d672  8b16                      MOV EDX,dword ptr [ESI]
0042d674  8b8268030000              MOV EAX,dword ptr [EDX + 0x368]
0042d67a  83b8f806000000            CMP dword ptr [EAX + 0x6f8],0x0
0042d681  751f                      JNZ LAB_0042d6a2
0042d683  6a1e                      PUSH 0x1e
0042d685  68df000000                PUSH 0xdf
0042d68a  e8e19afeff                CALL FUN_00417170  ; FUN_00417170
0042d68f  8b0e                      MOV ECX,dword ptr [ESI]
0042d691  83c408                    ADD ESP,0x8
0042d694  83c032                    ADD EAX,0x32
0042d697  894110                    MOV dword ptr [ECX + 0x10],EAX
0042d69a  8b06                      MOV EAX,dword ptr [ESI]
0042d69c  db4010                    FILD dword ptr [EAX + 0x10]
0042d69f  dd5858                    FSTP double ptr [EAX + 0x58]
LAB_0042d6a2:
0042d6a2  83c301                    ADD EBX,0x1
0042d6a5  83c604                    ADD ESI,0x4
0042d6a8  81fb90010000              CMP EBX,0x190
0042d6ae  7cbb                      JL LAB_0042d66b
LAB_0042d6b0:
0042d6b0  837d0000                  CMP dword ptr [EBP],0x0
0042d6b4  7505                      JNZ LAB_0042d6bb
0042d6b6  e8f54efdff                CALL FUN_004025b0  ; FUN_004025b0
LAB_0042d6bb:
0042d6bb  bb14000000                MOV EBX,0x14
0042d6c0  8dafe4010000              LEA EBP,[EDI + 0x1e4]
LAB_0042d6c6:
0042d6c6  807c1f0400                CMP byte ptr [EDI + EBX*0x1 + 0x4],0x0
0042d6cb  8d7704                    LEA ESI,[EDI + 0x4]
0042d6ce  7508                      JNZ LAB_0042d6d8
0042d6d0  8b4d00                    MOV ECX,dword ptr [EBP]
0042d6d3  e8f88afdff                CALL FUN_004061d0  ; FUN_004061d0
LAB_0042d6d8:
0042d6d8  83c301                    ADD EBX,0x1
0042d6db  83c504                    ADD EBP,0x4
0042d6de  81fb90010000              CMP EBX,0x190
0042d6e4  7ce0                      JL LAB_0042d6c6
0042d6e6  8bcf                      MOV ECX,EDI
0042d6e8  e883450000                CALL FUN_00431c70  ; FUN_00431c70
0042d6ed  8b54241c                  MOV EDX,dword ptr [ESP + local_a88]
0042d6f1  8b02                      MOV EAX,dword ptr [EDX]
0042d6f3  81c794010000              ADD EDI,0x194
0042d6f9  57                        PUSH EDI
0042d6fa  56                        PUSH ESI
0042d6fb  50                        PUSH EAX
0042d6fc  e8bffb0000                CALL FUN_0043d2c0  ; FUN_0043d2c0
0042d701  83c40c                    ADD ESP,0xc
0042d704  33ff                      XOR EDI,EDI
LAB_0042d706:
0042d706  397c2418                  CMP dword ptr [ESP + local_a8c],EDI
0042d70a  bb01000000                MOV EBX,0x1
0042d70f  0f8479000000              JZ LAB_0042d78e
0042d715  833d6cd0440004            CMP dword ptr [DAT_0044d06c],0x4  ; DAT_0044d06c
0042d71c  7537                      JNZ LAB_0042d755
0042d71e  291d300c4500              SUB dword ptr [DAT_00450c30],EBX  ; DAT_00450c30
0042d724  7908                      JNS LAB_0042d72e
0042d726  393d28844500              CMP dword ptr [DAT_00458428],EDI  ; DAT_00458428
0042d72c  740d                      JZ LAB_0042d73b
LAB_0042d72e:
0042d72e  83cdff                    OR EBP,0xffffffff
0042d731  392d300c4500              CMP dword ptr [DAT_00450c30],EBP  ; DAT_00450c30
0042d737  7d0f                      JGE LAB_0042d748
0042d739  eb03                      JMP LAB_0042d73e
LAB_0042d73b:
0042d73b  83cdff                    OR EBP,0xffffffff
LAB_0042d73e:
0042d73e  c705300c450002000000      MOV dword ptr [DAT_00450c30],0x2  ; DAT_00450c30
LAB_0042d748:
0042d748  57                        PUSH EDI
0042d749  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042d74e  e8dd42fdff                CALL FUN_00401a30  ; FUN_00401a30
0042d753  eb03                      JMP LAB_0042d758
LAB_0042d755:
0042d755  83cdff                    OR EBP,0xffffffff
LAB_0042d758:
0042d758  833d6cd0440005            CMP dword ptr [DAT_0044d06c],0x5  ; DAT_0044d06c
0042d75f  7530                      JNZ LAB_0042d791
0042d761  57                        PUSH EDI
0042d762  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042d767  e8c442fdff                CALL FUN_00401a30  ; FUN_00401a30
0042d76c  8b4c2440                  MOV ECX,dword ptr [ESP + local_a64]
0042d770  8b742414                  MOV ESI,dword ptr [ESP + local_a90]
0042d774  c7010a000000              MOV dword ptr [ECX],0xa
0042d77a  8bce                      MOV ECX,ESI
0042d77c  893d80754500              MOV dword ptr [DAT_00457580],EDI  ; DAT_00457580
0042d782  e8e9440000                CALL FUN_00431c70  ; FUN_00431c70
0042d787  eb0c                      JMP LAB_0042d795
LAB_0042d789:
0042d789  bb01000000                MOV EBX,0x1
LAB_0042d78e:
0042d78e  83cdff                    OR EBP,0xffffffff
LAB_0042d791:
0042d791  8b742414                  MOV ESI,dword ptr [ESP + local_a90]
LAB_0042d795:
0042d795  391d2c0c4500              CMP dword ptr [DAT_00450c2c],EBX  ; DAT_00450c2c
0042d79b  0f8519060000              JNZ LAB_0042ddba
0042d7a1  e82a4efdff                CALL FUN_004025d0  ; FUN_004025d0
0042d7a6  8b542440                  MOV EDX,dword ptr [ESP + local_a64]
0042d7aa  6890010000                PUSH 0x190
0042d7af  8d4604                    LEA EAX,[ESI + 0x4]
0042d7b2  57                        PUSH EDI
0042d7b3  50                        PUSH EAX
0042d7b4  893a                      MOV dword ptr [EDX],EDI
0042d7b6  e8e5780100                CALL memset  ; memset
0042d7bb  891d28d04400              MOV dword ptr [DAT_0044d028],EBX  ; DAT_0044d028
0042d7c1  8b86d4070000              MOV EAX,dword ptr [ESI + 0x7d4]
0042d7c7  8b888423d804              MOV ECX,dword ptr [EAX + 0x4d82384]
0042d7cd  83e902                    SUB ECX,0x2
0042d7d0  51                        PUSH ECX
0042d7d1  68e0000000                PUSH 0xe0
0042d7d6  e89599feff                CALL FUN_00417170  ; FUN_00417170
0042d7db  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0042d7e0  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0042d7e6  8b8a8423d804              MOV ECX,dword ptr [EDX + 0x4d82384]
0042d7ec  83e903                    SUB ECX,0x3
0042d7ef  83c414                    ADD ESP,0x14
0042d7f2  3bc1                      CMP EAX,ECX
0042d7f4  750a                      JNZ LAB_0042d800
0042d7f6  c70524d0440063000000      MOV dword ptr [DAT_0044d024],0x63  ; DAT_0044d024
LAB_0042d800:
0042d800  8d8694010000              LEA EAX,[ESI + 0x194]
0042d806  bd48124500                MOV EBP,DAT_00451248  ; DAT_00451248
0042d80b  89442434                  MOV dword ptr [ESP + local_a70],EAX
0042d80f  eb07                      JMP LAB_0042d818
LAB_0042d811:
0042d811  33ff                      XOR EDI,EDI
0042d813  bb01000000                MOV EBX,0x1
LAB_0042d818:
0042d818  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042d81e  39998023d804              CMP dword ptr [ECX + 0x4d82380],EBX
0042d824  8bc3                      MOV EAX,EBX
0042d826  0f8eab000000              JLE LAB_0042d8d7
0042d82c  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042d830  8b92d4070000              MOV EDX,dword ptr [EDX + 0x7d4]
0042d836  8b9a8023d804              MOV EBX,dword ptr [EDX + 0x4d82380]
0042d83c  8d7104                    LEA ESI,[ECX + 0x4]
0042d83f  90                        NOP
LAB_0042d840:
0042d840  33c9                      XOR ECX,ECX
0042d842  390548124500              CMP dword ptr [DAT_00451248],EAX  ; DAT_00451248
0042d848  7505                      JNZ LAB_0042d84f
0042d84a  b901000000                MOV ECX,0x1
LAB_0042d84f:
0042d84f  39054c124500              CMP dword ptr [DAT_0045124c],EAX  ; DAT_0045124c
0042d855  7505                      JNZ LAB_0042d85c
0042d857  b901000000                MOV ECX,0x1
LAB_0042d85c:
0042d85c  390550124500              CMP dword ptr [DAT_00451250],EAX  ; DAT_00451250
0042d862  7505                      JNZ LAB_0042d869
0042d864  b901000000                MOV ECX,0x1
LAB_0042d869:
0042d869  390554124500              CMP dword ptr [DAT_00451254],EAX  ; DAT_00451254
0042d86f  7505                      JNZ LAB_0042d876
0042d871  b901000000                MOV ECX,0x1
LAB_0042d876:
0042d876  390558124500              CMP dword ptr [DAT_00451258],EAX  ; DAT_00451258
0042d87c  7505                      JNZ LAB_0042d883
0042d87e  b901000000                MOV ECX,0x1
LAB_0042d883:
0042d883  39055c124500              CMP dword ptr [DAT_0045125c],EAX  ; DAT_0045125c
0042d889  7505                      JNZ LAB_0042d890
0042d88b  b901000000                MOV ECX,0x1
LAB_0042d890:
0042d890  390560124500              CMP dword ptr [DAT_00451260],EAX  ; DAT_00451260
0042d896  7505                      JNZ LAB_0042d89d
0042d898  b901000000                MOV ECX,0x1
LAB_0042d89d:
0042d89d  390564124500              CMP dword ptr [DAT_00451264],EAX  ; DAT_00451264
0042d8a3  7505                      JNZ LAB_0042d8aa
0042d8a5  b901000000                MOV ECX,0x1
LAB_0042d8aa:
0042d8aa  8b16                      MOV EDX,dword ptr [ESI]
0042d8ac  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042d8b3  7514                      JNZ LAB_0042d8c9
0042d8b5  85c9                      TEST ECX,ECX
0042d8b7  7510                      JNZ LAB_0042d8c9
0042d8b9  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
0042d8c0  7d07                      JGE LAB_0042d8c9
0042d8c2  8944bc44                  MOV dword ptr [ESP + EDI*0x4 + 0x44],EAX
0042d8c6  83c701                    ADD EDI,0x1
LAB_0042d8c9:
0042d8c9  83c001                    ADD EAX,0x1
0042d8cc  83c604                    ADD ESI,0x4
0042d8cf  3bc3                      CMP EAX,EBX
0042d8d1  0f8c69ffffff              JL LAB_0042d840
LAB_0042d8d7:
0042d8d7  57                        PUSH EDI
0042d8d8  68e1000000                PUSH 0xe1
0042d8dd  e88e98feff                CALL FUN_00417170  ; FUN_00417170
0042d8e2  8b44844c                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x4c]
0042d8e6  8b4c241c                  MOV ECX,dword ptr [ESP + local_a90]
0042d8ea  894500                    MOV dword ptr [EBP],EAX  ; DAT_00451248
0042d8ed  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
0042d8f3  8b4c243c                  MOV ECX,dword ptr [ESP + local_a70]
0042d8f7  8b31                      MOV ESI,dword ptr [ECX]
0042d8f9  8b0482                    MOV EAX,dword ptr [EDX + EAX*0x4]
0042d8fc  83c504                    ADD EBP,0x4
0042d8ff  83c104                    ADD ECX,0x4
0042d902  83c408                    ADD ESP,0x8
0042d905  81fd68124500              CMP EBP,DAT_00451268  ; DAT_00451268
0042d90b  898668030000              MOV dword ptr [ESI + 0x368],EAX
0042d911  8b742414                  MOV ESI,dword ptr [ESP + local_a90]
0042d915  894c2434                  MOV dword ptr [ESP + local_a70],ECX
0042d919  0f8cf2feffff              JL LAB_0042d811
0042d91f  8b2d24d04400              MOV EBP,dword ptr [DAT_0044d024]  ; DAT_0044d024
0042d925  33db                      XOR EBX,EBX
0042d927  69ed90090000              IMUL EBP,EBP,0x990
0042d92d  c7052c0c450001000000      MOV dword ptr [DAT_00450c2c],0x1  ; DAT_00450c2c
0042d937  81c6bc010000              ADD ESI,0x1bc
0042d93d  8d4900                    LEA ECX,[ECX]
LAB_0042d940:
0042d940  8b4ed8                    MOV ECX,dword ptr [ESI + -0x28]
0042d943  8b9168030000              MOV EDX,dword ptr [ECX + 0x368]
0042d949  8b3e                      MOV EDI,dword ptr [ESI]
0042d94b  8bcf                      MOV ECX,EDI
0042d94d  89542434                  MOV dword ptr [ESP + local_a70],EDX
0042d951  e87a88fdff                CALL FUN_004061d0  ; FUN_004061d0
0042d956  dd05d0994400              FLD double ptr [DAT_004499d0]  ; DAT_004499d0
0042d95c  8b442434                  MOV EAX,dword ptr [ESP + local_a70]
0042d960  898768030000              MOV dword ptr [EDI + 0x368],EAX
0042d966  8b8090000000              MOV EAX,dword ptr [EAX + 0x90]
0042d96c  dd5f58                    FSTP double ptr [EDI + 0x58]
0042d96f  d9ee                      FLDZ
0042d971  89871c030000              MOV dword ptr [EDI + 0x31c],EAX
0042d977  dd5f60                    FSTP double ptr [EDI + 0x60]
0042d97a  dd0528794400              FLD double ptr [DAT_00447928]  ; DAT_00447928
0042d980  dd5f68                    FSTP double ptr [EDI + 0x68]
0042d983  8b0e                      MOV ECX,dword ptr [ESI]
0042d985  8b7c2414                  MOV EDI,dword ptr [ESP + local_a90]
0042d989  c741084b000000            MOV dword ptr [ECX + 0x8],0x4b
0042d990  8b97d4070000              MOV EDX,dword ptr [EDI + 0x7d4]
0042d996  8b842ab05dd404            MOV EAX,dword ptr [EDX + EBP*0x1 + 0x4d45db0]
0042d99d  99                        CDQ
0042d99e  2bc2                      SUB EAX,EDX
0042d9a0  d1f8                      SAR EAX,0x1
0042d9a2  50                        PUSH EAX
0042d9a3  68e2000000                PUSH 0xe2
0042d9a8  e8c397feff                CALL FUN_00417170  ; FUN_00417170
0042d9ad  8b97d4070000              MOV EDX,dword ptr [EDI + 0x7d4]
0042d9b3  8bc8                      MOV ECX,EAX
0042d9b5  8b842ab05dd404            MOV EAX,dword ptr [EDX + EBP*0x1 + 0x4d45db0]
0042d9bc  99                        CDQ
0042d9bd  83e203                    AND EDX,0x3
0042d9c0  03c2                      ADD EAX,EDX
0042d9c2  c1f802                    SAR EAX,0x2
0042d9c5  03c8                      ADD ECX,EAX
0042d9c7  8b06                      MOV EAX,dword ptr [ESI]
0042d9c9  894810                    MOV dword ptr [EAX + 0x10],ECX
0042d9cc  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
0042d9d2  8b9429b85dd404            MOV EDX,dword ptr [ECX + EBP*0x1 + 0x4d45db8]
0042d9d9  2b9429b45dd404            SUB EDX,dword ptr [ECX + EBP*0x1 + 0x4d45db4]
0042d9e0  8d0429                    LEA EAX,[ECX + EBP*0x1]
0042d9e3  52                        PUSH EDX
0042d9e4  68e3000000                PUSH 0xe3
0042d9e9  e88297feff                CALL FUN_00417170  ; FUN_00417170
0042d9ee  8b8fd4070000              MOV ECX,dword ptr [EDI + 0x7d4]
0042d9f4  038429b45dd404            ADD EAX,dword ptr [ECX + EBP*0x1 + 0x4d45db4]
0042d9fb  8b16                      MOV EDX,dword ptr [ESI]
0042d9fd  894218                    MOV dword ptr [EDX + 0x18],EAX
0042da00  8b06                      MOV EAX,dword ptr [ESI]
0042da02  db4010                    FILD dword ptr [EAX + 0x10]
0042da05  8d4b0a                    LEA ECX,[EBX + 0xa]
0042da08  83c301                    ADD EBX,0x1
0042da0b  83c410                    ADD ESP,0x10
0042da0e  dd5858                    FSTP double ptr [EAX + 0x58]
0042da11  8b06                      MOV EAX,dword ptr [ESI]
0042da13  db4018                    FILD dword ptr [EAX + 0x18]
0042da16  83c604                    ADD ESI,0x4
0042da19  83fb08                    CMP EBX,0x8
0042da1c  dd5868                    FSTP double ptr [EAX + 0x68]
0042da1f  8b46fc                    MOV EAX,dword ptr [ESI + -0x4]
0042da22  c78008030000c8000000      MOV dword ptr [EAX + 0x308],0xc8
0042da2c  8b56fc                    MOV EDX,dword ptr [ESI + -0x4]
0042da2f  898a54030000              MOV dword ptr [EDX + 0x354],ECX
0042da35  0f8c05ffffff              JL LAB_0042d940
0042da3b  6a1e                      PUSH 0x1e
0042da3d  68e4000000                PUSH 0xe4
0042da42  e82997feff                CALL FUN_00417170  ; FUN_00417170
0042da47  83c408                    ADD ESP,0x8
0042da4a  83f807                    CMP EAX,0x7
0042da4d  8bf7                      MOV ESI,EDI
0042da4f  7d4b                      JGE LAB_0042da9c
0042da51  8b86bc010000              MOV EAX,dword ptr [ESI + 0x1bc]
0042da57  33ed                      XOR EBP,EBP
0042da59  c6460e01                  MOV byte ptr [ESI + 0xe],0x1
0042da5d  89a864030000              MOV dword ptr [EAX + 0x364],EBP
0042da63  8d7d01                    LEA EDI,[EBP + 0x1]
0042da66  8d9ec0010000              LEA EBX,[ESI + 0x1c0]
0042da6c  8d642400                  LEA ESP,[ESP]
LAB_0042da70:
0042da70  6a05                      PUSH 0x5
0042da72  68e5000000                PUSH 0xe5
0042da77  e8f496feff                CALL FUN_00417170  ; FUN_00417170
0042da7c  8b0b                      MOV ECX,dword ptr [EBX]
0042da7e  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042da84  c6443e0e01                MOV byte ptr [ESI + EDI*0x1 + 0xe],0x1
0042da89  83c701                    ADD EDI,0x1
0042da8c  83c408                    ADD ESP,0x8
0042da8f  83c304                    ADD EBX,0x4
0042da92  83ff08                    CMP EDI,0x8
0042da95  7cd9                      JL LAB_0042da70
0042da97  e9c1010000                JMP LAB_0042dc5d
LAB_0042da9c:
0042da9c  83f812                    CMP EAX,0x12
0042da9f  0f8dc8000000              JGE LAB_0042db6d
0042daa5  8b96bc010000              MOV EDX,dword ptr [ESI + 0x1bc]
0042daab  b801000000                MOV EAX,0x1
0042dab0  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042dab6  8b8ec0010000              MOV ECX,dword ptr [ESI + 0x1c0]
0042dabc  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042dac2  8b96c4010000              MOV EDX,dword ptr [ESI + 0x1c4]
0042dac8  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042dace  8b8ec8010000              MOV ECX,dword ptr [ESI + 0x1c8]
0042dad4  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042dada  8b96cc010000              MOV EDX,dword ptr [ESI + 0x1cc]
0042dae0  b802000000                MOV EAX,0x2
0042dae5  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042daeb  8b8ed0010000              MOV ECX,dword ptr [ESI + 0x1d0]
0042daf1  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042daf7  8b96d4010000              MOV EDX,dword ptr [ESI + 0x1d4]
0042dafd  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042db03  8b8ed8010000              MOV ECX,dword ptr [ESI + 0x1d8]
0042db09  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042db0f  b801010101                MOV EAX,0x1010101
0042db14  bf03000000                MOV EDI,0x3
0042db19  57                        PUSH EDI
0042db1a  89460e                    MOV dword ptr [ESI + 0xe],EAX
0042db1d  68e6000000                PUSH 0xe6
0042db22  894612                    MOV dword ptr [ESI + 0x12],EAX
0042db25  e84696feff                CALL FUN_00417170  ; FUN_00417170
0042db2a  83c408                    ADD ESP,0x8
0042db2d  85c0                      TEST EAX,EAX
0042db2f  7506                      JNZ LAB_0042db37
0042db31  884615                    MOV byte ptr [ESI + 0x15],AL
0042db34  884611                    MOV byte ptr [ESI + 0x11],AL
LAB_0042db37:
0042db37  6a06                      PUSH 0x6
0042db39  68e7000000                PUSH 0xe7
0042db3e  e82d96feff                CALL FUN_00417170  ; FUN_00417170
0042db43  83c408                    ADD ESP,0x8
0042db46  33ed                      XOR EBP,EBP
0042db48  85c0                      TEST EAX,EAX
0042db4a  0f850d010000              JNZ LAB_0042dc5d
0042db50  8b96d8010000              MOV EDX,dword ptr [ESI + 0x1d8]
0042db56  89ba64030000              MOV dword ptr [EDX + 0x364],EDI
0042db5c  8b86c8010000              MOV EAX,dword ptr [ESI + 0x1c8]
0042db62  89b864030000              MOV dword ptr [EAX + 0x364],EDI
0042db68  e9f0000000                JMP LAB_0042dc5d
LAB_0042db6d:
0042db6d  83f819                    CMP EAX,0x19
0042db70  0f8d90000000              JGE LAB_0042dc06
0042db76  8b8ebc010000              MOV ECX,dword ptr [ESI + 0x1bc]
0042db7c  bf01000000                MOV EDI,0x1
0042db81  89b964030000              MOV dword ptr [ECX + 0x364],EDI
0042db87  8b96c0010000              MOV EDX,dword ptr [ESI + 0x1c0]
0042db8d  89ba64030000              MOV dword ptr [EDX + 0x364],EDI
0042db93  8b8ec4010000              MOV ECX,dword ptr [ESI + 0x1c4]
0042db99  b802000000                MOV EAX,0x2
0042db9e  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042dba4  8b96c8010000              MOV EDX,dword ptr [ESI + 0x1c8]
0042dbaa  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042dbb0  8b8ecc010000              MOV ECX,dword ptr [ESI + 0x1cc]
0042dbb6  b803000000                MOV EAX,0x3
0042dbbb  898164030000              MOV dword ptr [ECX + 0x364],EAX
0042dbc1  8b96d0010000              MOV EDX,dword ptr [ESI + 0x1d0]
0042dbc7  898264030000              MOV dword ptr [EDX + 0x364],EAX
0042dbcd  8b96d4010000              MOV EDX,dword ptr [ESI + 0x1d4]
0042dbd3  b904000000                MOV ECX,0x4
0042dbd8  898a64030000              MOV dword ptr [EDX + 0x364],ECX
0042dbde  8b96d8010000              MOV EDX,dword ptr [ESI + 0x1d8]
0042dbe4  50                        PUSH EAX
0042dbe5  68e8000000                PUSH 0xe8
0042dbea  898a64030000              MOV dword ptr [EDX + 0x364],ECX
0042dbf0  e87b95feff                CALL FUN_00417170  ; FUN_00417170
0042dbf5  8d440004                  LEA EAX,[EAX + EAX*0x1 + 0x4]
0042dbf9  33ed                      XOR EBP,EBP
0042dbfb  83c408                    ADD ESP,0x8
0042dbfe  3bc5                      CMP EAX,EBP
0042dc00  7e5b                      JLE LAB_0042dc5d
0042dc02  50                        PUSH EAX
0042dc03  57                        PUSH EDI
0042dc04  eb4b                      JMP LAB_0042dc51
LAB_0042dc06:
0042dc06  8b86bc010000              MOV EAX,dword ptr [ESI + 0x1bc]
0042dc0c  33ed                      XOR EBP,EBP
0042dc0e  89a864030000              MOV dword ptr [EAX + 0x364],EBP
0042dc14  8b8ec0010000              MOV ECX,dword ptr [ESI + 0x1c0]
0042dc1a  89a964030000              MOV dword ptr [ECX + 0x364],EBP
0042dc20  8b96c4010000              MOV EDX,dword ptr [ESI + 0x1c4]
0042dc26  89aa64030000              MOV dword ptr [EDX + 0x364],EBP
0042dc2c  8b86c8010000              MOV EAX,dword ptr [ESI + 0x1c8]
0042dc32  6a03                      PUSH 0x3
0042dc34  68e9000000                PUSH 0xe9
0042dc39  89a864030000              MOV dword ptr [EAX + 0x364],EBP
0042dc3f  e82c95feff                CALL FUN_00417170  ; FUN_00417170
0042dc44  83c002                    ADD EAX,0x2
0042dc47  83c408                    ADD ESP,0x8
0042dc4a  3bc5                      CMP EAX,EBP
0042dc4c  7e0f                      JLE LAB_0042dc5d
0042dc4e  50                        PUSH EAX
0042dc4f  6a01                      PUSH 0x1
LAB_0042dc51:
0042dc51  8d4e0e                    LEA ECX,[ESI + 0xe]
0042dc54  51                        PUSH ECX
0042dc55  e846740100                CALL memset  ; memset
0042dc5a  83c40c                    ADD ESP,0xc
LAB_0042dc5d:
0042dc5d  b80a000000                MOV EAX,0xa
0042dc62  8d8e98010000              LEA ECX,[ESI + 0x198]
0042dc68  8d7846                    LEA EDI,[EAX + 0x46]
0042dc6b  eb03                      JMP LAB_0042dc70
LAB_0042dc70:
0042dc70  807c30fa00                CMP byte ptr [EAX + ESI*0x1 + -0x6],0x0
0042dc75  7411                      JZ LAB_0042dc88
0042dc77  8b51fc                    MOV EDX,dword ptr [ECX + -0x4]
0042dc7a  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042dc80  7506                      JNZ LAB_0042dc88
0042dc82  898264030000              MOV dword ptr [EDX + 0x364],EAX
LAB_0042dc88:
0042dc88  807c30fb00                CMP byte ptr [EAX + ESI*0x1 + -0x5],0x0
0042dc8d  7413                      JZ LAB_0042dca2
0042dc8f  8b11                      MOV EDX,dword ptr [ECX]
0042dc91  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042dc97  7509                      JNZ LAB_0042dca2
0042dc99  8d5801                    LEA EBX,[EAX + 0x1]
0042dc9c  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042dca2:
0042dca2  807c30fc00                CMP byte ptr [EAX + ESI*0x1 + -0x4],0x0
0042dca7  7414                      JZ LAB_0042dcbd
0042dca9  8b5104                    MOV EDX,dword ptr [ECX + 0x4]
0042dcac  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042dcb2  7509                      JNZ LAB_0042dcbd
0042dcb4  8d5802                    LEA EBX,[EAX + 0x2]
0042dcb7  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042dcbd:
0042dcbd  807c30fd00                CMP byte ptr [EAX + ESI*0x1 + -0x3],0x0
0042dcc2  7414                      JZ LAB_0042dcd8
0042dcc4  8b5108                    MOV EDX,dword ptr [ECX + 0x8]
0042dcc7  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042dccd  7509                      JNZ LAB_0042dcd8
0042dccf  8d5803                    LEA EBX,[EAX + 0x3]
0042dcd2  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042dcd8:
0042dcd8  807c30fe00                CMP byte ptr [EAX + ESI*0x1 + -0x2],0x0
0042dcdd  7414                      JZ LAB_0042dcf3
0042dcdf  8b510c                    MOV EDX,dword ptr [ECX + 0xc]
0042dce2  39aa64030000              CMP dword ptr [EDX + 0x364],EBP
0042dce8  7509                      JNZ LAB_0042dcf3
0042dcea  8d5804                    LEA EBX,[EAX + 0x4]
0042dced  899a64030000              MOV dword ptr [EDX + 0x364],EBX
LAB_0042dcf3:
0042dcf3  83c114                    ADD ECX,0x14
0042dcf6  83c005                    ADD EAX,0x5
0042dcf9  83ef01                    SUB EDI,0x1
0042dcfc  0f856effffff              JNZ LAB_0042dc70
0042dd02  892d240c4500              MOV dword ptr [DAT_00450c24],EBP  ; DAT_00450c24
0042dd08  892d200c4500              MOV dword ptr [DAT_00450c20],EBP  ; DAT_00450c20
0042dd0e  892d1c0c4500              MOV dword ptr [DAT_00450c1c],EBP  ; DAT_00450c1c
0042dd14  892d180c4500              MOV dword ptr [DAT_00450c18],EBP  ; DAT_00450c18
0042dd1a  892d140c4500              MOV dword ptr [DAT_00450c14],EBP  ; DAT_00450c14
0042dd20  892d100c4500              MOV dword ptr [DAT_00450c10],EBP  ; DAT_00450c10
0042dd26  892d0c0c4500              MOV dword ptr [DAT_00450c0c],EBP  ; DAT_00450c0c
0042dd2c  892d080c4500              MOV dword ptr [DAT_00450c08],EBP  ; DAT_00450c08
0042dd32  892d040c4500              MOV dword ptr [DAT_00450c04],EBP  ; DAT_00450c04
0042dd38  892d280c4500              MOV dword ptr [DAT_00450c28],EBP  ; DAT_00450c28
0042dd3e  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042dd44  39a98423d804              CMP dword ptr [ECX + 0x4d82384],EBP
0042dd4a  7e21                      JLE LAB_0042dd6d
0042dd4c  8d642400                  LEA ESP,[ESP]
LAB_0042dd50:
0042dd50  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042dd56  57                        PUSH EDI
0042dd57  e884e3fdff                CALL FUN_0040c0e0  ; FUN_0040c0e0
0042dd5c  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0042dd62  83c701                    ADD EDI,0x1
0042dd65  3bba8423d804              CMP EDI,dword ptr [EDX + 0x4d82384]
0042dd6b  7ce3                      JL LAB_0042dd50
LAB_0042dd6d:
0042dd6d  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
0042dd72  83f863                    CMP EAX,0x63
0042dd75  740c                      JZ LAB_0042dd83
0042dd77  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042dd7d  50                        PUSH EAX
0042dd7e  e8ade2fdff                CALL FUN_0040c030  ; FUN_0040c030
LAB_0042dd83:
0042dd83  55                        PUSH EBP
0042dd84  6826020000                PUSH 0x226
0042dd89  681a030000                PUSH 0x31a
0042dd8e  55                        PUSH EBP
0042dd8f  55                        PUSH EBP
0042dd90  c70534d0440001000000      MOV dword ptr [DAT_0044d034],0x1  ; DAT_0044d034
0042dd9a  892dbc0b4500              MOV dword ptr [DAT_00450bbc],EBP  ; DAT_00450bbc
0042dda0  e8bb73feff                CALL FUN_00415160  ; FUN_00415160
0042dda5  8b742428                  MOV ESI,dword ptr [ESP + local_a90]
0042dda9  892ddc0b4500              MOV dword ptr [DAT_00450bdc],EBP  ; DAT_00450bdc
0042ddaf  83cdff                    OR EBP,0xffffffff
0042ddb2  83c414                    ADD ESP,0x14
0042ddb5  33ff                      XOR EDI,EDI
0042ddb7  8d5d02                    LEA EBX,[EBP + 0x2]
LAB_0042ddba:
0042ddba  397c2418                  CMP dword ptr [ESP + local_a8c],EDI
0042ddbe  0f84f2020000              JZ LAB_0042e0b6
0042ddc4  391d6cd04400              CMP dword ptr [DAT_0044d06c],EBX  ; DAT_0044d06c
0042ddca  0f85eb000000              JNZ LAB_0042debb
0042ddd0  57                        PUSH EDI
0042ddd1  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042ddd6  e8553cfdff                CALL FUN_00401a30  ; FUN_00401a30
0042dddb  391d28124500              CMP dword ptr [DAT_00451228],EBX  ; DAT_00451228
0042dde1  893d88124500              MOV dword ptr [DAT_00451288],EDI  ; DAT_00451288
0042dde7  891d68124500              MOV dword ptr [DAT_00451268],EBX  ; DAT_00451268
0042dded  7506                      JNZ LAB_0042ddf5
0042ddef  892d48124500              MOV dword ptr [DAT_00451248],EBP  ; DAT_00451248
LAB_0042ddf5:
0042ddf5  391d2c124500              CMP dword ptr [DAT_0045122c],EBX  ; DAT_0045122c
0042ddfb  893d8c124500              MOV dword ptr [DAT_0045128c],EDI  ; DAT_0045128c
0042de01  891d6c124500              MOV dword ptr [DAT_0045126c],EBX  ; DAT_0045126c
0042de07  7506                      JNZ LAB_0042de0f
0042de09  892d4c124500              MOV dword ptr [DAT_0045124c],EBP  ; DAT_0045124c
LAB_0042de0f:
0042de0f  391d30124500              CMP dword ptr [DAT_00451230],EBX  ; DAT_00451230
0042de15  893d90124500              MOV dword ptr [DAT_00451290],EDI  ; DAT_00451290
0042de1b  891d70124500              MOV dword ptr [DAT_00451270],EBX  ; DAT_00451270
0042de21  7506                      JNZ LAB_0042de29
0042de23  892d50124500              MOV dword ptr [DAT_00451250],EBP  ; DAT_00451250
LAB_0042de29:
0042de29  391d34124500              CMP dword ptr [DAT_00451234],EBX  ; DAT_00451234
0042de2f  893d94124500              MOV dword ptr [DAT_00451294],EDI  ; DAT_00451294
0042de35  891d74124500              MOV dword ptr [DAT_00451274],EBX  ; DAT_00451274
0042de3b  7506                      JNZ LAB_0042de43
0042de3d  892d54124500              MOV dword ptr [DAT_00451254],EBP  ; DAT_00451254
LAB_0042de43:
0042de43  391d38124500              CMP dword ptr [DAT_00451238],EBX  ; DAT_00451238
0042de49  893d98124500              MOV dword ptr [DAT_00451298],EDI  ; DAT_00451298
0042de4f  891d78124500              MOV dword ptr [DAT_00451278],EBX  ; DAT_00451278
0042de55  7506                      JNZ LAB_0042de5d
0042de57  892d58124500              MOV dword ptr [DAT_00451258],EBP  ; DAT_00451258
LAB_0042de5d:
0042de5d  391d3c124500              CMP dword ptr [DAT_0045123c],EBX  ; DAT_0045123c
0042de63  893d9c124500              MOV dword ptr [DAT_0045129c],EDI  ; DAT_0045129c
0042de69  891d7c124500              MOV dword ptr [DAT_0045127c],EBX  ; DAT_0045127c
0042de6f  7506                      JNZ LAB_0042de77
0042de71  892d5c124500              MOV dword ptr [DAT_0045125c],EBP  ; DAT_0045125c
LAB_0042de77:
0042de77  391d40124500              CMP dword ptr [DAT_00451240],EBX  ; DAT_00451240
0042de7d  893da0124500              MOV dword ptr [DAT_004512a0],EDI  ; DAT_004512a0
0042de83  891d80124500              MOV dword ptr [DAT_00451280],EBX  ; DAT_00451280
0042de89  7506                      JNZ LAB_0042de91
0042de8b  892d60124500              MOV dword ptr [DAT_00451260],EBP  ; DAT_00451260
LAB_0042de91:
0042de91  391d44124500              CMP dword ptr [DAT_00451244],EBX  ; DAT_00451244
0042de97  893da4124500              MOV dword ptr [DAT_004512a4],EDI  ; DAT_004512a4
0042de9d  891d84124500              MOV dword ptr [DAT_00451284],EBX  ; DAT_00451284
0042dea3  7506                      JNZ LAB_0042deab
0042dea5  892d64124500              MOV dword ptr [DAT_00451264],EBP  ; DAT_00451264
LAB_0042deab:
0042deab  c70578d0440096000000      MOV dword ptr [DAT_0044d078],0x96  ; DAT_0044d078
0042deb5  893dc8124500              MOV dword ptr [DAT_004512c8],EDI  ; DAT_004512c8
LAB_0042debb:
0042debb  bd03000000                MOV EBP,0x3
0042dec0  392d6cd04400              CMP dword ptr [DAT_0044d06c],EBP  ; DAT_0044d06c
0042dec6  0f8598000000              JNZ LAB_0042df64
0042decc  8b44241c                  MOV EAX,dword ptr [ESP + local_a88]
0042ded0  3918                      CMP dword ptr [EAX],EBX
0042ded2  752b                      JNZ LAB_0042deff
0042ded4  57                        PUSH EDI
0042ded5  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042deda  e8513bfdff                CALL FUN_00401a30  ; FUN_00401a30
0042dedf  a1940b4500                MOV EAX,[DAT_00450b94]  ; DAT_00450b94
0042dee4  83c00a                    ADD EAX,0xa
0042dee7  83f83c                    CMP EAX,0x3c
0042deea  a3940b4500                MOV [DAT_00450b94],EAX  ; DAT_00450b94
0042deef  7506                      JNZ LAB_0042def7
0042def1  893d940b4500              MOV dword ptr [DAT_00450b94],EDI  ; DAT_00450b94
LAB_0042def7:
0042def7  392d6cd04400              CMP dword ptr [DAT_0044d06c],EBP  ; DAT_0044d06c
0042defd  7565                      JNZ LAB_0042df64
LAB_0042deff:
0042deff  8b4c241c                  MOV ECX,dword ptr [ESP + local_a88]
0042df03  3919                      CMP dword ptr [ECX],EBX
0042df05  0f84ab010000              JZ LAB_0042e0b6
0042df0b  57                        PUSH EDI
0042df0c  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042df11  e81a3bfdff                CALL FUN_00401a30  ; FUN_00401a30
0042df16  a124d04400                MOV EAX,[DAT_0044d024]  ; DAT_0044d024
0042df1b  83f864                    CMP EAX,0x64
0042df1e  893d28d04400              MOV dword ptr [DAT_0044d028],EDI  ; DAT_0044d028
0042df24  750c                      JNZ LAB_0042df32
0042df26  c70524d0440063000000      MOV dword ptr [DAT_0044d024],0x63  ; DAT_0044d024
0042df30  eb32                      JMP LAB_0042df64
LAB_0042df32:
0042df32  83f863                    CMP EAX,0x63
0042df35  7508                      JNZ LAB_0042df3f
0042df37  893d24d04400              MOV dword ptr [DAT_0044d024],EDI  ; DAT_0044d024
0042df3d  eb25                      JMP LAB_0042df64
LAB_0042df3f:
0042df3f  03c3                      ADD EAX,EBX
0042df41  a324d04400                MOV [DAT_0044d024],EAX  ; DAT_0044d024
0042df46  8b96d4070000              MOV EDX,dword ptr [ESI + 0x7d4]
0042df4c  3b828423d804              CMP EAX,dword ptr [EDX + 0x4d82384]
0042df52  7510                      JNZ LAB_0042df64
0042df54  c70524d0440064000000      MOV dword ptr [DAT_0044d024],0x64  ; DAT_0044d024
0042df5e  891d28d04400              MOV dword ptr [DAT_0044d028],EBX  ; DAT_0044d028
LAB_0042df64:
0042df64  833d6cd0440002            CMP dword ptr [DAT_0044d06c],0x2  ; DAT_0044d06c
0042df6b  0f8545010000              JNZ LAB_0042e0b6
0042df71  57                        PUSH EDI
0042df72  b910564500                MOV ECX,DAT_00455610  ; DAT_00455610
0042df77  e8b43afdff                CALL FUN_00401a30  ; FUN_00401a30
0042df7c  8d8694010000              LEA EAX,[ESI + 0x194]
0042df82  33ed                      XOR EBP,EBP
0042df84  89442420                  MOV dword ptr [ESP + local_a84],EAX
0042df88  896c2434                  MOV dword ptr [ESP + local_a70],EBP
0042df8c  8d642400                  LEA ESP,[ESP]
LAB_0042df90:
0042df90  39bd28124500              CMP dword ptr [EBP + DAT_00451228],EDI  ; DAT_00451228, DAT_0045122c
0042df96  0f8405010000              JZ LAB_0042e0a1
0042df9c  8b8ed4070000              MOV ECX,dword ptr [ESI + 0x7d4]
0042dfa2  39998023d804              CMP dword ptr [ECX + 0x4d82380],EBX
0042dfa8  8bc3                      MOV EAX,EBX
0042dfaa  0f8eb7000000              JLE LAB_0042e067
0042dfb0  8b542414                  MOV EDX,dword ptr [ESP + local_a90]
0042dfb4  8b92d4070000              MOV EDX,dword ptr [EDX + 0x7d4]
0042dfba  8b9a8023d804              MOV EBX,dword ptr [EDX + 0x4d82380]
0042dfc0  8b2d48124500              MOV EBP,dword ptr [DAT_00451248]  ; DAT_00451248
0042dfc6  8d7104                    LEA ESI,[ECX + 0x4]
0042dfc9  8da42400000000            LEA ESP,[ESP]
LAB_0042dfd0:
0042dfd0  33c9                      XOR ECX,ECX
0042dfd2  3be8                      CMP EBP,EAX
0042dfd4  7505                      JNZ LAB_0042dfdb
0042dfd6  b901000000                MOV ECX,0x1
LAB_0042dfdb:
0042dfdb  39054c124500              CMP dword ptr [DAT_0045124c],EAX  ; DAT_0045124c
0042dfe1  7505                      JNZ LAB_0042dfe8
0042dfe3  b901000000                MOV ECX,0x1
LAB_0042dfe8:
0042dfe8  390550124500              CMP dword ptr [DAT_00451250],EAX  ; DAT_00451250
0042dfee  7505                      JNZ LAB_0042dff5
0042dff0  b901000000                MOV ECX,0x1
LAB_0042dff5:
0042dff5  390554124500              CMP dword ptr [DAT_00451254],EAX  ; DAT_00451254
0042dffb  7505                      JNZ LAB_0042e002
0042dffd  b901000000                MOV ECX,0x1
LAB_0042e002:
0042e002  390558124500              CMP dword ptr [DAT_00451258],EAX  ; DAT_00451258
0042e008  7505                      JNZ LAB_0042e00f
0042e00a  b901000000                MOV ECX,0x1
LAB_0042e00f:
0042e00f  39055c124500              CMP dword ptr [DAT_0045125c],EAX  ; DAT_0045125c
0042e015  7505                      JNZ LAB_0042e01c
0042e017  b901000000                MOV ECX,0x1
LAB_0042e01c:
0042e01c  390560124500              CMP dword ptr [DAT_00451260],EAX  ; DAT_00451260
0042e022  7505                      JNZ LAB_0042e029
0042e024  b901000000                MOV ECX,0x1
LAB_0042e029:
0042e029  390564124500              CMP dword ptr [DAT_00451264],EAX  ; DAT_00451264
0042e02f  7505                      JNZ LAB_0042e036
0042e031  b901000000                MOV ECX,0x1
LAB_0042e036:
0042e036  8b16                      MOV EDX,dword ptr [ESI]
0042e038  83baf806000000            CMP dword ptr [EDX + 0x6f8],0x0
0042e03f  7514                      JNZ LAB_0042e055
0042e041  85c9                      TEST ECX,ECX
0042e043  7510                      JNZ LAB_0042e055
0042e045  83baf40600001e            CMP dword ptr [EDX + 0x6f4],0x1e
0042e04c  7d07                      JGE LAB_0042e055
0042e04e  8944bc44                  MOV dword ptr [ESP + EDI*0x4 + 0x44],EAX
0042e052  83c701                    ADD EDI,0x1
LAB_0042e055:
0042e055  83c001                    ADD EAX,0x1
0042e058  83c604                    ADD ESI,0x4
0042e05b  3bc3                      CMP EAX,EBX
0042e05d  0f8c6dffffff              JL LAB_0042dfd0
0042e063  8b6c2434                  MOV EBP,dword ptr [ESP + local_a70]
LAB_0042e067:
0042e067  57                        PUSH EDI
0042e068  68ea000000                PUSH 0xea
0042e06d  e8fe90feff                CALL FUN_00417170  ; FUN_00417170
0042e072  8b44844c                  MOV EAX,dword ptr [ESP + EAX*0x4 + 0x4c]
0042e076  8b4c241c                  MOV ECX,dword ptr [ESP + local_a90]
0042e07a  8b74241c                  MOV ESI,dword ptr [ESP + local_a90]
0042e07e  898548124500              MOV dword ptr [EBP + DAT_00451248],EAX  ; DAT_00451248
0042e084  8b91d4070000              MOV EDX,dword ptr [ECX + 0x7d4]
0042e08a  8b4c2428                  MOV ECX,dword ptr [ESP + local_a84]
0042e08e  8b09                      MOV ECX,dword ptr [ECX]
0042e090  8b1482                    MOV EDX,dword ptr [EDX + EAX*0x4]
0042e093  83c408                    ADD ESP,0x8
0042e096  33ff                      XOR EDI,EDI
0042e098  899168030000              MOV dword ptr [ECX + 0x368],EDX
0042e09e  8d5f01                    LEA EBX,[EDI + 0x1]
LAB_0042e0a1:
0042e0a1  8344242004                ADD dword ptr [ESP + local_a84],0x4
0042e0a6  83c504                    ADD EBP,0x4
0042e0a9  83fd20                    CMP EBP,0x20
0042e0ac  896c2434                  MOV dword ptr [ESP + local_a70],EBP
0042e0b0  0f8cdafeffff              JL LAB_0042df90
LAB_0042e0b6:
0042e0b6  833d78d0440000            CMP dword ptr [DAT_0044d078],0x0  ; DAT_0044d078
0042e0bd  7f13                      JG LAB_0042e0d2
0042e0bf  833dc812450000            CMP dword ptr [DAT_004512c8],0x0  ; DAT_004512c8
0042e0c6  750a                      JNZ LAB_0042e0d2
0042e0c8  c705c812450001000000      MOV dword ptr [DAT_004512c8],0x1  ; DAT_004512c8
LAB_0042e0d2:
0042e0d2  8b8c24980a0000            MOV ECX,dword ptr [ESP + local_c]
0042e0d9  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0042e0e0  59                        POP ECX
0042e0e1  5f                        POP EDI
0042e0e2  5e                        POP ESI
0042e0e3  5d                        POP EBP
0042e0e4  5b                        POP EBX
0042e0e5  8b8c24800a0000            MOV ECX,dword ptr [ESP + local_10]
0042e0ec  33cc                      XOR ECX,ESP
0042e0ee  e8bf6f0100                CALL __security_check_cookie  ; __security_check_cookie
0042e0f3  81c4900a0000              ADD ESP,0xa90
0042e0f9  c20c00                    RET 0xc
