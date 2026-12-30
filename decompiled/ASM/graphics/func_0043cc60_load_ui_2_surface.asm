; Function: load_ui_2_surface (FUN_0043cc60)
; Entry: 0x0043cc60
; Size: 731 bytes

FUN_0043cc60:
0043cc60  6aff                      PUSH -0x1
0043cc62  68db614400                PUSH LAB_004461db
0043cc67  64a100000000              MOV EAX,FS:[0x0]  ; ExceptionList
0043cc6d  50                        PUSH EAX
0043cc6e  83ec08                    SUB ESP,0x8
0043cc71  53                        PUSH EBX
0043cc72  55                        PUSH EBP
0043cc73  56                        PUSH ESI
0043cc74  57                        PUSH EDI
0043cc75  a1a4ee4400                MOV EAX,[DAT_0044eea4]  ; DAT_0044eea4
0043cc7a  33c4                      XOR EAX,ESP
0043cc7c  50                        PUSH EAX
0043cc7d  8d44241c                  LEA EAX,[ESP + 0x1c]
0043cc81  64a300000000              MOV FS:[0x0],EAX  ; ExceptionList
0043cc87  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cc8d  33f6                      XOR ESI,ESI
0043cc8f  3bce                      CMP ECX,ESI
0043cc91  89742414                  MOV dword ptr [ESP + local_14],ESI
0043cc95  741a                      JZ LAB_0043ccb1
0043cc97  e8b4220000                CALL FUN_0043ef50  ; FUN_0043ef50
0043cc9c  a120844500                MOV EAX,[DAT_00458420]  ; DAT_00458420
0043cca1  50                        PUSH EAX
0043cca2  ff157c714400              CALL dword ptr [PTR_free_0044717c]  ; PTR_free_0044717c
0043cca8  83c404                    ADD ESP,0x4
0043ccab  893520844500              MOV dword ptr [DAT_00458420],ESI  ; DAT_00458420
LAB_0043ccb1:
0043ccb1  68501f0000                PUSH 0x1f50
0043ccb6  e8f1830000                CALL operator_new  ; operator_new
0043ccbb  83c404                    ADD ESP,0x4
0043ccbe  89442418                  MOV dword ptr [ESP + local_10],EAX
0043ccc2  3bc6                      CMP EAX,ESI
0043ccc4  89742424                  MOV dword ptr [ESP + local_4],ESI
0043ccc8  7411                      JZ LAB_0043ccdb
0043ccca  56                        PUSH ESI
0043cccb  68403d4500                PUSH DAT_00453d40  ; DAT_00453d40
0043ccd0  6a40                      PUSH 0x40
0043ccd2  8bc8                      MOV ECX,EAX
0043ccd4  e877210000                CALL FUN_0043ee50  ; FUN_0043ee50
0043ccd9  eb02                      JMP LAB_0043ccdd
LAB_0043ccdb:
0043ccdb  33c0                      XOR EAX,EAX
LAB_0043ccdd:
0043ccdd  3bc6                      CMP EAX,ESI
0043ccdf  a320844500                MOV [DAT_00458420],EAX  ; DAT_00458420
0043cce4  0f842f020000              JZ LAB_0043cf19
0043ccea  3930                      CMP dword ptr [EAX],ESI
0043ccec  0f8427020000              JZ LAB_0043cf19
0043ccf2  897010                    MOV dword ptr [EAX + 0x10],ESI
0043ccf5  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ccfb  89b1e0070000              MOV dword ptr [ECX + 0x7e0],ESI
0043cd01  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd07  b88d010000                MOV EAX,0x18d
0043cd0c  8982b00f0000              MOV dword ptr [EDX + 0xfb0],EAX
0043cd12  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd18  ba22000000                MOV EDX,0x22
0043cd1d  899180170000              MOV dword ptr [ECX + 0x1780],EDX
0043cd23  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd29  894114                    MOV dword ptr [ECX + 0x14],EAX
0043cd2c  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd32  89b1e4070000              MOV dword ptr [ECX + 0x7e4],ESI
0043cd38  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd3e  8981b40f0000              MOV dword ptr [ECX + 0xfb4],EAX
0043cd44  a120844500                MOV EAX,[DAT_00458420]  ; DAT_00458420
0043cd49  899084170000              MOV dword ptr [EAX + 0x1784],EDX
0043cd4f  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd55  897118                    MOV dword ptr [ECX + 0x18],ESI
0043cd58  a120844500                MOV EAX,[DAT_00458420]  ; DAT_00458420
0043cd5d  8990e8070000              MOV dword ptr [EAX + 0x7e8],EDX
0043cd63  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd69  b8c6000000                MOV EAX,0xc6
0043cd6e  8981b80f0000              MOV dword ptr [ECX + 0xfb8],EAX
0043cd74  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd7a  b9c2000000                MOV ECX,0xc2
0043cd7f  898f88170000              MOV dword ptr [EDI + 0x1788],ECX
0043cd85  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd8b  89471c                    MOV dword ptr [EDI + 0x1c],EAX
0043cd8e  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cd94  8997ec070000              MOV dword ptr [EDI + 0x7ec],EDX
0043cd9a  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cda0  8987bc0f0000              MOV dword ptr [EDI + 0xfbc],EAX
0043cda6  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdac  898f8c170000              MOV dword ptr [EDI + 0x178c],ECX
0043cdb2  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdb8  bb8c010000                MOV EBX,0x18c
0043cdbd  895f20                    MOV dword ptr [EDI + 0x20],EBX
0043cdc0  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdc6  8997f0070000              MOV dword ptr [EDI + 0x7f0],EDX
0043cdcc  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdd2  8987c00f0000              MOV dword ptr [EDI + 0xfc0],EAX
0043cdd8  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdde  898f90170000              MOV dword ptr [EDI + 0x1790],ECX
0043cde4  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdea  bf52020000                MOV EDI,0x252
0043cdef  897d24                    MOV dword ptr [EBP + 0x24],EDI
0043cdf2  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043cdf8  8995f4070000              MOV dword ptr [EBP + 0x7f4],EDX
0043cdfe  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce04  8982c40f0000              MOV dword ptr [EDX + 0xfc4],EAX
0043ce0a  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce10  898a94170000              MOV dword ptr [EDX + 0x1794],ECX
0043ce16  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce1c  897228                    MOV dword ptr [EDX + 0x28],ESI
0043ce1f  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce25  bae4000000                MOV EDX,0xe4
0043ce2a  8995f8070000              MOV dword ptr [EBP + 0x7f8],EDX
0043ce30  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce36  8985c80f0000              MOV dword ptr [EBP + 0xfc8],EAX
0043ce3c  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce42  898d98170000              MOV dword ptr [EBP + 0x1798],ECX
0043ce48  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce4e  89452c                    MOV dword ptr [EBP + 0x2c],EAX
0043ce51  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce57  8995fc070000              MOV dword ptr [EBP + 0x7fc],EDX
0043ce5d  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce63  8985cc0f0000              MOV dword ptr [EBP + 0xfcc],EAX
0043ce69  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce6f  898d9c170000              MOV dword ptr [EBP + 0x179c],ECX
0043ce75  8b2d20844500              MOV EBP,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce7b  895d30                    MOV dword ptr [EBP + 0x30],EBX
0043ce7e  8b1d20844500              MOV EBX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce84  899300080000              MOV dword ptr [EBX + 0x800],EDX
0043ce8a  8b1d20844500              MOV EBX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce90  8983d00f0000              MOV dword ptr [EBX + 0xfd0],EAX
0043ce96  8b1d20844500              MOV EBX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ce9c  898ba0170000              MOV dword ptr [EBX + 0x17a0],ECX
0043cea2  8b1d20844500              MOV EBX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cea8  897b34                    MOV dword ptr [EBX + 0x34],EDI
0043ceab  8b3d20844500              MOV EDI,dword ptr [DAT_00458420]  ; DAT_00458420
0043ceb1  899704080000              MOV dword ptr [EDI + 0x804],EDX
0043ceb7  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cebd  8982d40f0000              MOV dword ptr [EDX + 0xfd4],EAX
0043cec3  a120844500                MOV EAX,[DAT_00458420]  ; DAT_00458420
0043cec8  8988a4170000              MOV dword ptr [EAX + 0x17a4],ECX
0043cece  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043ced4  897138                    MOV dword ptr [ECX + 0x38],ESI
0043ced7  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cedd  c78208080000a6010000      MOV dword ptr [EDX + 0x808],0x1a6
0043cee7  a120844500                MOV EAX,[DAT_00458420]  ; DAT_00458420
0043ceec  c780d80f00001a030000      MOV dword ptr [EAX + 0xfd8],0x31a
0043cef6  8b0d20844500              MOV ECX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cefc  8b442414                  MOV EAX,dword ptr [ESP + local_14]
0043cf00  c781a817000080000000      MOV dword ptr [ECX + 0x17a8],0x80
0043cf0a  8b1520844500              MOV EDX,dword ptr [DAT_00458420]  ; DAT_00458420
0043cf10  c7420c0b000000            MOV dword ptr [EDX + 0xc],0xb
0043cf17  eb05                      JMP LAB_0043cf1e
LAB_0043cf19:
0043cf19  b801000000                MOV EAX,0x1
LAB_0043cf1e:
0043cf1e  33c9                      XOR ECX,ECX
0043cf20  3bc6                      CMP EAX,ESI
0043cf22  0f94c1                    SETZ CL
0043cf25  8bc1                      MOV EAX,ECX
0043cf27  8b4c241c                  MOV ECX,dword ptr [ESP + local_c]
0043cf2b  64890d00000000            MOV dword ptr FS:[0x0],ECX  ; ExceptionList
0043cf32  59                        POP ECX
0043cf33  5f                        POP EDI
0043cf34  5e                        POP ESI
0043cf35  5d                        POP EBP
0043cf36  5b                        POP EBX
0043cf37  83c414                    ADD ESP,0x14
0043cf3a  c3                        RET
