; Function: clip_rect (FUN_0043ef70)
; Entry: 0x0043ef70
; Size: 145 bytes

FUN_0043ef70:
0043ef70  8b01                      MOV EAX,dword ptr [ECX]
0043ef72  85c0                      TEST EAX,EAX
0043ef74  55                        PUSH EBP
0043ef75  8b6c2418                  MOV EBP,dword ptr [ESP + Stack[0x14]]
0043ef79  7d06                      JGE LAB_0043ef81
0043ef7b  837d0000                  CMP dword ptr [EBP],0x0
0043ef7f  7c29                      JL LAB_0043efaa
LAB_0043ef81:
0043ef81  3bc6                      CMP EAX,ESI
0043ef83  7e05                      JLE LAB_0043ef8a
0043ef85  397500                    CMP dword ptr [EBP],ESI
0043ef88  7f20                      JG LAB_0043efaa
LAB_0043ef8a:
0043ef8a  8b17                      MOV EDX,dword ptr [EDI]
0043ef8c  85d2                      TEST EDX,EDX
0043ef8e  7d0e                      JGE LAB_0043ef9e
0043ef90  8b6c241c                  MOV EBP,dword ptr [ESP + Stack[0x18]]
0043ef94  837d0000                  CMP dword ptr [EBP],0x0
0043ef98  7c10                      JL LAB_0043efaa
0043ef9a  8b6c2418                  MOV EBP,dword ptr [ESP + Stack[0x14]]
LAB_0043ef9e:
0043ef9e  3bd3                      CMP EDX,EBX
0043efa0  7e0c                      JLE LAB_0043efae
0043efa2  8b54241c                  MOV EDX,dword ptr [ESP + Stack[0x18]]
0043efa6  391a                      CMP dword ptr [EDX],EBX
0043efa8  7e04                      JLE LAB_0043efae
LAB_0043efaa:
0043efaa  33c0                      XOR EAX,EAX
0043efac  5d                        POP EBP
0043efad  c3                        RET
LAB_0043efae:
0043efae  85c0                      TEST EAX,EAX
0043efb0  7d0c                      JGE LAB_0043efbe
0043efb2  8b542408                  MOV EDX,dword ptr [ESP + Stack[0x4]]
0043efb6  2902                      SUB dword ptr [EDX],EAX
0043efb8  c70100000000              MOV dword ptr [ECX],0x0
LAB_0043efbe:
0043efbe  8b07                      MOV EAX,dword ptr [EDI]
0043efc0  85c0                      TEST EAX,EAX
0043efc2  7d0c                      JGE LAB_0043efd0
0043efc4  8b4c240c                  MOV ECX,dword ptr [ESP + Stack[0x8]]
0043efc8  2901                      SUB dword ptr [ECX],EAX
0043efca  c70700000000              MOV dword ptr [EDI],0x0
LAB_0043efd0:
0043efd0  8b4500                    MOV EAX,dword ptr [EBP]
0043efd3  3bc6                      CMP EAX,ESI
0043efd5  7e0d                      JLE LAB_0043efe4
0043efd7  8bce                      MOV ECX,ESI
0043efd9  2bc8                      SUB ECX,EAX
0043efdb  8b442410                  MOV EAX,dword ptr [ESP + Stack[0xc]]
0043efdf  0108                      ADD dword ptr [EAX],ECX
0043efe1  897500                    MOV dword ptr [EBP],ESI
LAB_0043efe4:
0043efe4  8b4c241c                  MOV ECX,dword ptr [ESP + Stack[0x18]]
0043efe8  8b01                      MOV EAX,dword ptr [ECX]
0043efea  3bc3                      CMP EAX,EBX
0043efec  7e0c                      JLE LAB_0043effa
0043efee  8bd3                      MOV EDX,EBX
0043eff0  2bd0                      SUB EDX,EAX
0043eff2  8b442414                  MOV EAX,dword ptr [ESP + Stack[0x10]]
0043eff6  0110                      ADD dword ptr [EAX],EDX
0043eff8  8919                      MOV dword ptr [ECX],EBX
LAB_0043effa:
0043effa  b801000000                MOV EAX,0x1
0043efff  5d                        POP EBP
0043f000  c3                        RET
