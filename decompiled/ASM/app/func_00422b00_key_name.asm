; Function: key_name (FUN_00422b00)
; Entry: 0x00422b00
; Size: 1114 bytes

FUN_00422b00:
00422b00  8b0d70884400              MOV ECX,dword ptr [DAT_00448870]  ; DAT_00448870, str="none"
00422b06  8b442408                  MOV EAX,dword ptr [ESP + Stack[0x8]]
00422b0a  8908                      MOV dword ptr [EAX],ECX
00422b0c  8a1574884400              MOV DL,byte ptr [DAT_00448874]  ; DAT_00448874
00422b12  8b4c240c                  MOV ECX,dword ptr [ESP + Stack[0xc]]
00422b16  885004                    MOV byte ptr [EAX + 0x4],DL
00422b19  8b542404                  MOV EDX,dword ptr [ESP + Stack[0x4]]
00422b1d  83fa20                    CMP EDX,0x20
00422b20  c70108000000              MOV dword ptr [ECX],0x8
00422b26  751a                      JNZ LAB_00422b42
00422b28  8b1550964400              MOV EDX,dword ptr [s_Space_00449650]  ; s_Space_00449650, str="Space"
00422b2e  8910                      MOV dword ptr [EAX],EDX
00422b30  668b1554964400            MOV DX,word ptr [s_e_00449650+4]  ; s_e_00449650+4
00422b37  66895004                  MOV word ptr [EAX + 0x4],DX
00422b3b  c7010a000000              MOV dword ptr [ECX],0xa
00422b41  c3                        RET
LAB_00422b42:
00422b42  83fa0d                    CMP EDX,0xd
00422b45  751a                      JNZ LAB_00422b61
00422b47  8b1548964400              MOV EDX,dword ptr [s_Enter_00449648]  ; s_Enter_00449648, str="Enter"
00422b4d  8910                      MOV dword ptr [EAX],EDX
00422b4f  668b154c964400            MOV DX,word ptr [s_r_00449648+4]  ; s_r_00449648+4
00422b56  66895004                  MOV word ptr [EAX + 0x4],DX
00422b5a  c7010a000000              MOV dword ptr [ECX],0xa
00422b60  c3                        RET
LAB_00422b61:
00422b61  83fa41                    CMP EDX,0x41
00422b64  7c31                      JL LAB_00422b97
00422b66  83fa5a                    CMP EDX,0x5a
00422b69  7f2c                      JG LAB_00422b97
00422b6b  c6400100                  MOV byte ptr [EAX + 0x1],0x0
00422b6f  8810                      MOV byte ptr [EAX],DL
00422b71  c70100000000              MOV dword ptr [ECX],0x0
LAB_00422b77:
00422b77  83fa30                    CMP EDX,0x30
00422b7a  0f8c1d010000              JL LAB_00422c9d
00422b80  83fa39                    CMP EDX,0x39
00422b83  0f8f14010000              JG LAB_00422c9d
00422b89  66c7002e00                MOV word ptr [EAX],0x2e
00422b8e  8810                      MOV byte ptr [EAX],DL
00422b90  c70100000000              MOV dword ptr [ECX],0x0
00422b96  c3                        RET
LAB_00422b97:
00422b97  83fa60                    CMP EDX,0x60
00422b9a  7c35                      JL LAB_00422bd1
00422b9c  83fa69                    CMP EDX,0x69
00422b9f  7f30                      JG LAB_00422bd1
00422ba1  53                        PUSH EBX
00422ba2  56                        PUSH ESI
00422ba3  8b353c964400              MOV ESI,dword ptr [DAT_0044963c]  ; DAT_0044963c, str="Keypad:  "
00422ba9  8930                      MOV dword ptr [EAX],ESI
00422bab  8b3540964400              MOV ESI,dword ptr [DAT_00449640]  ; DAT_00449640, str="ad:  "
00422bb1  897004                    MOV dword ptr [EAX + 0x4],ESI
00422bb4  668b3544964400            MOV SI,word ptr [DAT_00449644]  ; DAT_00449644
00422bbb  8ada                      MOV BL,DL
00422bbd  66897008                  MOV word ptr [EAX + 0x8],SI
00422bc1  80eb30                    SUB BL,0x30
00422bc4  c7010f000000              MOV dword ptr [ECX],0xf
00422bca  5e                        POP ESI
00422bcb  885808                    MOV byte ptr [EAX + 0x8],BL
00422bce  5b                        POP EBX
00422bcf  eba6                      JMP LAB_00422b77
LAB_00422bd1:
00422bd1  83fa6b                    CMP EDX,0x6b
00422bd4  7523                      JNZ LAB_00422bf9
00422bd6  8b1530964400              MOV EDX,dword ptr [s_Keypad:_+_00449630]  ; s_Keypad:_+_00449630, str="Keypad: +"
00422bdc  8910                      MOV dword ptr [EAX],EDX
00422bde  8b1534964400              MOV EDX,dword ptr [s_ad:_+_00449630+4]  ; s_ad:_+_00449630+4, str="ad: +"
00422be4  895004                    MOV dword ptr [EAX + 0x4],EDX
00422be7  668b1538964400            MOV DX,word ptr [s_+_00449630+8]  ; s_+_00449630+8
00422bee  66895008                  MOV word ptr [EAX + 0x8],DX
00422bf2  c7010f000000              MOV dword ptr [ECX],0xf
00422bf8  c3                        RET
LAB_00422bf9:
00422bf9  83fa6d                    CMP EDX,0x6d
00422bfc  7523                      JNZ LAB_00422c21
00422bfe  8b1524964400              MOV EDX,dword ptr [s_Keypad:_-_00449624]  ; s_Keypad:_-_00449624, str="Keypad: -"
00422c04  8910                      MOV dword ptr [EAX],EDX
00422c06  8b1528964400              MOV EDX,dword ptr [s_ad:_-_00449624+4]  ; s_ad:_-_00449624+4, str="ad: -"
00422c0c  895004                    MOV dword ptr [EAX + 0x4],EDX
00422c0f  668b152c964400            MOV DX,word ptr [s_-_00449624+8]  ; s_-_00449624+8
00422c16  66895008                  MOV word ptr [EAX + 0x8],DX
00422c1a  c7010f000000              MOV dword ptr [ECX],0xf
00422c20  c3                        RET
LAB_00422c21:
00422c21  83fa6a                    CMP EDX,0x6a
00422c24  7523                      JNZ LAB_00422c49
00422c26  8b1518964400              MOV EDX,dword ptr [s_Keypad:_*_00449618]  ; s_Keypad:_*_00449618, str="Keypad: *"
00422c2c  8910                      MOV dword ptr [EAX],EDX
00422c2e  8b151c964400              MOV EDX,dword ptr [s_ad:_*_00449618+4]  ; s_ad:_*_00449618+4, str="ad: *"
00422c34  895004                    MOV dword ptr [EAX + 0x4],EDX
00422c37  668b1520964400            MOV DX,word ptr [s_*_00449618+8]  ; s_*_00449618+8
00422c3e  66895008                  MOV word ptr [EAX + 0x8],DX
00422c42  c7010f000000              MOV dword ptr [ECX],0xf
00422c48  c3                        RET
LAB_00422c49:
00422c49  83fa6f                    CMP EDX,0x6f
00422c4c  7523                      JNZ LAB_00422c71
00422c4e  8b150c964400              MOV EDX,dword ptr [s_Keypad:_/_0044960c]  ; s_Keypad:_/_0044960c, str="Keypad: /"
00422c54  8910                      MOV dword ptr [EAX],EDX
00422c56  8b1510964400              MOV EDX,dword ptr [s_ad:_/_0044960c+4]  ; s_ad:_/_0044960c+4, str="ad: /"
00422c5c  895004                    MOV dword ptr [EAX + 0x4],EDX
00422c5f  668b1514964400            MOV DX,word ptr [s_/_0044960c+8]  ; s_/_0044960c+8
00422c66  66895008                  MOV word ptr [EAX + 0x8],DX
00422c6a  c7010f000000              MOV dword ptr [ECX],0xf
00422c70  c3                        RET
LAB_00422c71:
00422c71  83fa6e                    CMP EDX,0x6e
00422c74  0f85fdfeffff              JNZ LAB_00422b77
00422c7a  8b1500964400              MOV EDX,dword ptr [s_Keypad:_._00449600]  ; s_Keypad:_._00449600, str="Keypad: ."
00422c80  8910                      MOV dword ptr [EAX],EDX
00422c82  8b1504964400              MOV EDX,dword ptr [s_ad:_._00449600+4]  ; s_ad:_._00449600+4, str="ad: ."
00422c88  895004                    MOV dword ptr [EAX + 0x4],EDX
00422c8b  668b1508964400            MOV DX,word ptr [s_._00449600+8]  ; s_._00449600+8
00422c92  66895008                  MOV word ptr [EAX + 0x8],DX
00422c96  c7010f000000              MOV dword ptr [ECX],0xf
00422c9c  c3                        RET
LAB_00422c9d:
00422c9d  81fabd000000              CMP EDX,0xbd
00422ca3  750c                      JNZ LAB_00422cb1
00422ca5  c70100000000              MOV dword ptr [ECX],0x0
00422cab  66c7002d00                MOV word ptr [EAX],0x2d
00422cb0  c3                        RET
LAB_00422cb1:
00422cb1  81fabb000000              CMP EDX,0xbb
00422cb7  750c                      JNZ LAB_00422cc5
00422cb9  c70100000000              MOV dword ptr [ECX],0x0
00422cbf  66c7003d00                MOV word ptr [EAX],0x3d
00422cc4  c3                        RET
LAB_00422cc5:
00422cc5  81fadb000000              CMP EDX,0xdb
00422ccb  750c                      JNZ LAB_00422cd9
00422ccd  c70100000000              MOV dword ptr [ECX],0x0
00422cd3  66c7005b00                MOV word ptr [EAX],0x5b
00422cd8  c3                        RET
LAB_00422cd9:
00422cd9  81fadd000000              CMP EDX,0xdd
00422cdf  750c                      JNZ LAB_00422ced
00422ce1  c70100000000              MOV dword ptr [ECX],0x0
00422ce7  66c7005d00                MOV word ptr [EAX],0x5d
00422cec  c3                        RET
LAB_00422ced:
00422ced  81faba000000              CMP EDX,0xba
00422cf3  750c                      JNZ LAB_00422d01
00422cf5  c70100000000              MOV dword ptr [ECX],0x0
00422cfb  66c7003b00                MOV word ptr [EAX],0x3b
00422d00  c3                        RET
LAB_00422d01:
00422d01  81fade000000              CMP EDX,0xde
00422d07  750c                      JNZ LAB_00422d15
00422d09  c70100000000              MOV dword ptr [ECX],0x0
00422d0f  66c7002700                MOV word ptr [EAX],0x27
00422d14  c3                        RET
LAB_00422d15:
00422d15  81fadc000000              CMP EDX,0xdc
00422d1b  750c                      JNZ LAB_00422d29
00422d1d  c70100000000              MOV dword ptr [ECX],0x0
00422d23  66c7005c00                MOV word ptr [EAX],0x5c
00422d28  c3                        RET
LAB_00422d29:
00422d29  81fabc000000              CMP EDX,0xbc
00422d2f  750c                      JNZ LAB_00422d3d
00422d31  c70100000000              MOV dword ptr [ECX],0x0
00422d37  66c7002c00                MOV word ptr [EAX],0x2c
00422d3c  c3                        RET
LAB_00422d3d:
00422d3d  81fabe000000              CMP EDX,0xbe
00422d43  750c                      JNZ LAB_00422d51
00422d45  c70100000000              MOV dword ptr [ECX],0x0
00422d4b  66c7002e00                MOV word ptr [EAX],0x2e
00422d50  c3                        RET
LAB_00422d51:
00422d51  81fabf000000              CMP EDX,0xbf
00422d57  750c                      JNZ LAB_00422d65
00422d59  c70100000000              MOV dword ptr [ECX],0x0
00422d5f  66c7002f00                MOV word ptr [EAX],0x2f
00422d64  c3                        RET
LAB_00422d65:
00422d65  81fac0000000              CMP EDX,0xc0
00422d6b  750c                      JNZ LAB_00422d79
00422d6d  c70100000000              MOV dword ptr [ECX],0x0
00422d73  66c7006000                MOV word ptr [EAX],0x60
00422d78  c3                        RET
LAB_00422d79:
00422d79  83fa11                    CMP EDX,0x11
00422d7c  7518                      JNZ LAB_00422d96
00422d7e  c70107000000              MOV dword ptr [ECX],0x7
00422d84  8b0df8954400              MOV ECX,dword ptr [DAT_004495f8]  ; DAT_004495f8, str="Ctrl"
00422d8a  8908                      MOV dword ptr [EAX],ECX
00422d8c  8a15fc954400              MOV DL,byte ptr [DAT_004495fc]  ; DAT_004495fc
00422d92  885004                    MOV byte ptr [EAX + 0x4],DL
00422d95  c3                        RET
LAB_00422d96:
00422d96  83fa10                    CMP EDX,0x10
00422d99  751a                      JNZ LAB_00422db5
00422d9b  c70107000000              MOV dword ptr [ECX],0x7
00422da1  8b0df0954400              MOV ECX,dword ptr [s_Shift_004495f0]  ; s_Shift_004495f0, str="Shift"
00422da7  8908                      MOV dword ptr [EAX],ECX
00422da9  668b15f4954400            MOV DX,word ptr [s_t_004495f0+4]  ; s_t_004495f0+4
00422db0  66895004                  MOV word ptr [EAX + 0x4],DX
00422db4  c3                        RET
LAB_00422db5:
00422db5  83fa09                    CMP EDX,0x9
00422db8  750d                      JNZ LAB_00422dc7
00422dba  c70105000000              MOV dword ptr [ECX],0x5
00422dc0  c70054616200              MOV dword ptr [EAX],Rsrc_Bitmap_MENU_CLIP3_404.ImageData[14612]  ; Rsrc_Bitmap_MENU_CLIP3_404.ImageData[14612]
00422dc6  c3                        RET
LAB_00422dc7:
00422dc7  83fa08                    CMP EDX,0x8
00422dca  7523                      JNZ LAB_00422def
00422dcc  c7010d000000              MOV dword ptr [ECX],0xd
00422dd2  8b0de4954400              MOV ECX,dword ptr [s_Backspace_004495e4]  ; s_Backspace_004495e4, str="Backspace"
00422dd8  8908                      MOV dword ptr [EAX],ECX
00422dda  8b15e8954400              MOV EDX,dword ptr [s_space_004495e4+4]  ; s_space_004495e4+4, str="space"
00422de0  895004                    MOV dword ptr [EAX + 0x4],EDX
00422de3  668b0dec954400            MOV CX,word ptr [s_e_004495e4+8]  ; s_e_004495e4+8
00422dea  66894808                  MOV word ptr [EAX + 0x8],CX
00422dee  c3                        RET
LAB_00422def:
00422def  83fa2d                    CMP EDX,0x2d
00422df2  7523                      JNZ LAB_00422e17
00422df4  c70108000000              MOV dword ptr [ECX],0x8
00422dfa  8b15dc954400              MOV EDX,dword ptr [s_Insert_004495dc]  ; s_Insert_004495dc, str="Insert"
00422e00  8910                      MOV dword ptr [EAX],EDX
00422e02  668b0de0954400            MOV CX,word ptr [s_rt_004495dc+4]  ; s_rt_004495dc+4, str="rt"
00422e09  66894804                  MOV word ptr [EAX + 0x4],CX
00422e0d  8a15e2954400              MOV DL,byte ptr [s__004495dc+6]  ; s__004495dc+6
00422e13  885006                    MOV byte ptr [EAX + 0x6],DL
00422e16  c3                        RET
LAB_00422e17:
00422e17  83fa2e                    CMP EDX,0x2e
00422e1a  7523                      JNZ LAB_00422e3f
00422e1c  c70108000000              MOV dword ptr [ECX],0x8
00422e22  8b0dcc754400              MOV ECX,dword ptr [s_Delete_004475cc]  ; s_Delete_004475cc, str="Delete"
00422e28  8908                      MOV dword ptr [EAX],ECX
00422e2a  668b15d0754400            MOV DX,word ptr [s_te_004475cc+4]  ; s_te_004475cc+4, str="te"
00422e31  66895004                  MOV word ptr [EAX + 0x4],DX
00422e35  8a0dd2754400              MOV CL,byte ptr [s__004475cc+6]  ; s__004475cc+6
00422e3b  884806                    MOV byte ptr [EAX + 0x6],CL
00422e3e  c3                        RET
LAB_00422e3f:
00422e3f  83fa24                    CMP EDX,0x24
00422e42  7518                      JNZ LAB_00422e5c
00422e44  c70106000000              MOV dword ptr [ECX],0x6
00422e4a  8b15d4954400              MOV EDX,dword ptr [DAT_004495d4]  ; DAT_004495d4, str="Home"
00422e50  8910                      MOV dword ptr [EAX],EDX
00422e52  8a0dd8954400              MOV CL,byte ptr [DAT_004495d8]  ; DAT_004495d8
00422e58  884804                    MOV byte ptr [EAX + 0x4],CL
00422e5b  c3                        RET
LAB_00422e5c:
00422e5c  83fa23                    CMP EDX,0x23
00422e5f  750d                      JNZ LAB_00422e6e
00422e61  c70105000000              MOV dword ptr [ECX],0x5
00422e67  c700456e6400              MOV dword ptr [EAX],Rsrc_Bitmap_MENU_CLIP5_404.ImageData[4649]  ; Rsrc_Bitmap_MENU_CLIP5_404.ImageData[4649]
00422e6d  c3                        RET
LAB_00422e6e:
00422e6e  83fa21                    CMP EDX,0x21
00422e71  7523                      JNZ LAB_00422e96
00422e73  c7010a000000              MOV dword ptr [ECX],0xa
00422e79  8b15cc954400              MOV EDX,dword ptr [s_PageUp_004495cc]  ; s_PageUp_004495cc, str="PageUp"
00422e7f  8910                      MOV dword ptr [EAX],EDX
00422e81  668b0dd0954400            MOV CX,word ptr [s_Up_004495cc+4]  ; s_Up_004495cc+4, str="Up"
00422e88  66894804                  MOV word ptr [EAX + 0x4],CX
00422e8c  8a15d2954400              MOV DL,byte ptr [s__004495cc+6]  ; s__004495cc+6
00422e92  885006                    MOV byte ptr [EAX + 0x6],DL
00422e95  c3                        RET
LAB_00422e96:
00422e96  83fa22                    CMP EDX,0x22
00422e99  7521                      JNZ LAB_00422ebc
00422e9b  c7010e000000              MOV dword ptr [ECX],0xe
00422ea1  8b0dc0954400              MOV ECX,dword ptr [s_PageDown_004495c0]  ; s_PageDown_004495c0, str="PageDown"
00422ea7  8908                      MOV dword ptr [EAX],ECX
00422ea9  8b15c4954400              MOV EDX,dword ptr [s_Down_004495c0+4]  ; s_Down_004495c0+4, str="Down"
00422eaf  895004                    MOV dword ptr [EAX + 0x4],EDX
00422eb2  8a0dc8954400              MOV CL,byte ptr [s__004495c0+8]  ; s__004495c0+8
00422eb8  884808                    MOV byte ptr [EAX + 0x8],CL
00422ebb  c3                        RET
LAB_00422ebc:
00422ebc  83fa26                    CMP EDX,0x26
00422ebf  751a                      JNZ LAB_00422edb
00422ec1  c70102000000              MOV dword ptr [ECX],0x2
00422ec7  668b15bc954400            MOV DX,word ptr [DAT_004495bc]  ; DAT_004495bc, str="Up"
00422ece  668910                    MOV word ptr [EAX],DX
00422ed1  8a0dbe954400              MOV CL,byte ptr [DAT_004495be]  ; DAT_004495be
00422ed7  884802                    MOV byte ptr [EAX + 0x2],CL
00422eda  c3                        RET
LAB_00422edb:
00422edb  83fa25                    CMP EDX,0x25
00422ede  7518                      JNZ LAB_00422ef8
00422ee0  c70104000000              MOV dword ptr [ECX],0x4
00422ee6  8b15b4954400              MOV EDX,dword ptr [DAT_004495b4]  ; DAT_004495b4, str="Left"
00422eec  8910                      MOV dword ptr [EAX],EDX
00422eee  8a0db8954400              MOV CL,byte ptr [DAT_004495b8]  ; DAT_004495b8
00422ef4  884804                    MOV byte ptr [EAX + 0x4],CL
00422ef7  c3                        RET
LAB_00422ef8:
00422ef8  83fa28                    CMP EDX,0x28
00422efb  7518                      JNZ LAB_00422f15
00422efd  c70105000000              MOV dword ptr [ECX],0x5
00422f03  8b15ac954400              MOV EDX,dword ptr [DAT_004495ac]  ; DAT_004495ac, str="Down"
00422f09  8910                      MOV dword ptr [EAX],EDX
00422f0b  8a0db0954400              MOV CL,byte ptr [DAT_004495b0]  ; DAT_004495b0
00422f11  884804                    MOV byte ptr [EAX + 0x4],CL
00422f14  c3                        RET
LAB_00422f15:
00422f15  83fa27                    CMP EDX,0x27
00422f18  751a                      JNZ LAB_00422f34
00422f1a  c70106000000              MOV dword ptr [ECX],0x6
00422f20  8b15a4954400              MOV EDX,dword ptr [s_Right_004495a4]  ; s_Right_004495a4, str="Right"
00422f26  8910                      MOV dword ptr [EAX],EDX
00422f28  668b0da8954400            MOV CX,word ptr [s_t_004495a4+4]  ; s_t_004495a4+4
00422f2f  66894804                  MOV word ptr [EAX + 0x4],CX
00422f33  c3                        RET
LAB_00422f34:
00422f34  83fa14                    CMP EDX,0x14
00422f37  7520                      JNZ LAB_00422f59
00422f39  c70110000000              MOV dword ptr [ECX],0x10
00422f3f  8b1598954400              MOV EDX,dword ptr [s_CapsLock_00449598]  ; s_CapsLock_00449598, str="CapsLock"
00422f45  8910                      MOV dword ptr [EAX],EDX
00422f47  8b0d9c954400              MOV ECX,dword ptr [s_Lock_00449598+4]  ; s_Lock_00449598+4, str="Lock"
00422f4d  894804                    MOV dword ptr [EAX + 0x4],ECX
00422f50  8a15a0954400              MOV DL,byte ptr [s__00449598+8]  ; s__00449598+8
00422f56  885008                    MOV byte ptr [EAX + 0x8],DL
LAB_00422f59:
00422f59  c3                        RET
