; Function: input_history_push (FUN_0040e450)
; Entry: 0x0040e450
; Size: 61 bytes

FUN_0040e450:
0040e450  8b810c040000              MOV EAX,dword ptr [ECX + 0x40c]
0040e456  8b9110040000              MOV EDX,dword ptr [ECX + 0x410]
0040e45c  898108040000              MOV dword ptr [ECX + 0x408],EAX
0040e462  8b8114040000              MOV EAX,dword ptr [ECX + 0x414]
0040e468  89910c040000              MOV dword ptr [ECX + 0x40c],EDX
0040e46e  8b9118040000              MOV EDX,dword ptr [ECX + 0x418]
0040e474  898110040000              MOV dword ptr [ECX + 0x410],EAX
0040e47a  8b442404                  MOV EAX,dword ptr [ESP + Stack[0x4]]
0040e47e  899114040000              MOV dword ptr [ECX + 0x414],EDX
0040e484  898118040000              MOV dword ptr [ECX + 0x418],EAX
0040e48a  c20400                    RET 0x4
