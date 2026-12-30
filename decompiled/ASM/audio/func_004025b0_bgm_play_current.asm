; Function: bgm_play_current (FUN_004025b0)
; Entry: 0x004025b0
; Size: 21 bytes

FUN_004025b0:
004025b0  803dd0ee440000            CMP byte ptr [DAT_0044eed0],0x0  ; DAT_0044eed0
004025b7  740b                      JZ LAB_004025c4
004025b9  68d0ee4400                PUSH DAT_0044eed0  ; DAT_0044eed0
004025be  e85dfaffff                CALL FUN_00402020  ; FUN_00402020
004025c3  59                        POP ECX
LAB_004025c4:
004025c4  c3                        RET
