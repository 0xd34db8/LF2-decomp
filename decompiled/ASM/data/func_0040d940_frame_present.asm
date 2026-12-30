; Function: frame_present (FUN_0040d940)
; Entry: 0x0040d940
; Size: 28 bytes

FUN_0040d940:
0040d940  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040d944  69c078010000              IMUL EAX,EAX,0x178
0040d94a  33d2                      XOR EDX,EDX
0040d94c  80bc08a407000001          CMP byte ptr [EAX + ECX*0x1 + 0x7a4],0x1
0040d954  0f94c2                    SETZ DL
0040d957  8bc2                      MOV EAX,EDX
0040d959  c20400                    RET 0x4
