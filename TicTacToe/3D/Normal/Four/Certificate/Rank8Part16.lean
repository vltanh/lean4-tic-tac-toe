module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2806400089_111124000010800 : Winning 25 0x2806400089 0x111124000010800 :=
  nodePacked 60 1 false
    [(0xeee6ed97e9b6f776, .fork 19 28 51),
    (0x8000010080000, .force 2 1 (.force 42 62 (.force 21 63 (.fork 20 23 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400089_1011124000010800 : Winning 25 0x2806400089 0x1011124000010800 :=
  nodePacked 56 1 false
    [(0xeee6ed97e9b6e776, .fork 19 28 51),
    (0x1000, .force 28 19 (.force 2 1 (.force 42 62 (.force 8 59 (.fork 24 27 40))))),
    (0x8000000080000, .force 2 1 (.force 24 27 (.force 42 62 (.fork 8 40 59))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812405001_e10400408000a,
     True.intro⟩

public theorem win_2806401088_111124000080800 : Winning 25 0x2806401088 0x111124000080800 :=
  nodePacked 60 0 false
    [(0xeee0cd97b9b30777, .force 13 49 (.force 15 14 (.fork 30 18 45))),
    (0xe20004004e000, .force 6 9 (.force 5 4 (.force 21 53 (.force 20 23 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806401088_111124010000800 : Winning 25 0x2806401088 0x111124010000800 :=
  nodePacked 60 0 false
    [(0xeeec0d97a9bb0777, .force 30 18 (.force 15 45 (.fork 13 14 49))),
    (0x2e0004004e000, .force 6 9 (.force 5 4 (.force 21 53 (.force 20 23 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806401088_111124080000800 : Winning 25 0x2806401088 0x111124080000800 :=
  nodePacked 60 0 false
    [(0xeee6ed9769b7e777, .fork 19 28 51),
    (0x8000010080000, .force 30 18 (.force 15 45 (.fork 13 14 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806401088_1011124000080800 : Winning 25 0x2806401088 0x1011124000080800 :=
  nodePacked 56 0 false
    [(0x10109100371, .force 13 49 (.force 14 15 (.force 30 18 (.force 46 62 (.force 29 63 (.force 61 45 (.force 31 28 (.fork 21 16 17)))))))),
    (0x1a402, .force 24 27 (.force 6 9 (.force 8 40 (.fork 4 0 5)))),
    (0xeeeeec96f0a64004, .force 6 9 (.force 4 5 (.force 8 0 (.fork 24 27 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806401088_1011124010000800 : Winning 25 0x2806401088 0x1011124010000800 :=
  nodePacked 56 0 false
    [(0xeee4ed17e0b70777, .force 51 19 (.force 13 49 (.force 15 14 (.fork 27 24 39)))),
    (0xa00800908e000, .force 6 9 (.force 5 4 (.force 21 53 (.force 16 31 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806401088_1011124080000800 : Winning 25 0x2806401088 0x1011124080000800 :=
  nodePacked 56 0 false
    [(0xeee6ed9769b7e777, .fork 19 28 51),
    (0x8000010080000, .force 6 9 (.force 4 5 (.force 8 0 (.fork 24 27 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403001_7124000014000 : Winning 25 0x2806403001 0x7124000014000 :=
  nodePacked 51 1 false
    [(0xfff0ed97e9b68ff6, .fork 19 3 28),
    (0x10080008, .force 8 4 (.force 17 34 (.force 42 59 (.fork 21 29 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403001_b124000014000 : Winning 25 0x2806403001 0xb124000014000 :=
  nodePacked 50 1 false
    [(0xb770a993b99a8eea, .force 8 4 (.force 18 30 (.force 2 34 (.fork 42 59 62)))),
    (0x4880440440040004, .force 4 8 (.force 19 28 (.force 52 7 (.force 20 36 (.force 23 21 (.fork 27 24 31)))))),
    (0x200110, .force 18 30 (.force 2 34 (.force 1 3 (.force 5 9 (.force 10 15 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403008_7124000084000 : Winning 25 0x2806403008 0x7124000084000 :=
  nodePacked 51 0 false
    [(0xffe0ed17f0b70777, .force 27 24 (.force 15 39 (.fork 7 11 52))),
    (0x10008009008880, .force 9 6 (.force 5 1 (.force 21 53 (.force 23 20 (.force 63 43 (.fork 29 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403008_b124000084000 : Winning 25 0x2806403008 0xb124000084000 :=
  nodePacked 50 0 false
    [(0x440060267, .force 7 52 (.force 11 15 (.force 27 24 (.force 43 59 (.force 39 47 (.fork 23 55 63)))))),
    (0xbff0a993b9b18d90, .force 18 30 (.force 2 34 (.force 9 6 (.fork 1 0 5)))),
    (0x4000440000000000, .force 9 6 (.force 1 5 (.force 2 0 (.fork 18 30 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403008_b124010004000 : Winning 25 0x2806403008 0xb124010004000 :=
  nodePacked 50 0 false
    [(0x440060267, .force 7 52 (.force 11 15 (.force 27 24 (.force 43 59 (.force 39 47 (.fork 23 55 63)))))),
    (0xbff0a99309b98d90, .force 18 30 (.force 2 34 (.force 9 6 (.fork 1 0 5)))),
    (0x40004400a0000000, .force 9 6 (.force 1 5 (.force 2 0 (.fork 18 30 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403008_b124080004000 : Winning 25 0x2806403008 0xb124080004000 :=
  nodePacked 50 0 false
    [(0x440060013, .force 7 52 (.force 11 15 (.force 27 24 (.force 59 43 (.force 9 6 (.fork 8 10 42)))))),
    (0x4, .force 7 52 (.force 11 15 (.force 27 24 (.force 59 43 (.force 6 9 (.force 4 5 (.fork 8 0 42))))))),
    (0x1000186e0, .force 18 30 (.force 2 34 (.force 0 1 (.force 8 4 (.fork 42 59 62))))),
    (0xfff0ed9239b80900, .force 9 6 (.force 1 5 (.force 2 0 (.fork 18 30 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806e10000_90000901c0008 : Winning 25 0x2806e10000 0x90000901c0008 :=
  nodePacked 33 0 false
    [(0xfff4ffd50900dff5, .force 49 13 (.fork 17 1 29)),
    (0x40000002, .force 29 17 (.force 45 41 (.fork 13 49 61))),
    (0x22000, .force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))]
    [29, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a06e10000_90000b01c0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a06e10000_b0000901c0008,
     True.intro⟩

public theorem win_2806e10000_b000090180008 : Winning 25 0x2806e10000 0xb000090180008 :=
  nodePacked 50 0 false
    [(0x90009000020093, .force 38 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 30 34))))),
    (0xff60ff014900bf64, .force 29 17 (.force 38 14 (.force 55 4 (.fork 39 7 36)))),
    (0x4400004000, .force 53 5 (.force 7 52 (.force 39 55 (.force 47 43 (.force 42 32 (.force 62 2 (.fork 58 10 54)))))))]
    [18, 29, 33] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2886620800_8000038098088,
     moveForcesPacked 30 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2887620800_8000038198088),
     moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_288e720800_8008031898088)),
     True.intro⟩

public theorem win_280a630000_80000a108000b : Winning 25 0x280a630000 0x80000a108000b :=
  nodePacked 2 4 false
    [(0xb7f773560494f6f0, .force 42 62 (.force 47 32 (.force 43 39 (.fork 59 8 11)))),
    (0x48008c0100000900, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x8000000000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630004_80000b108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630004_80000e108000b,
     True.intro⟩

public theorem win_280a630000_80000a108000d : Winning 25 0x280a630000 0x80000a108000d :=
  nodePacked 1 4 false
    [(0xfff5ffd50494dff0, .fork 49 13 33),
    (0x2000200002000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630002_80000b108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630002_80000e108000d,
     True.intro⟩

public theorem win_280a630000_80000b1080009 : Winning 25 0x280a630000 0x80000b1080009 :=
  nodePacked 30 1 false
    [(0xddd4ddd50490dfd0, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.force 33 34 (.fork 49 1 13))))))),
    (0x2203220200042000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x20000000000000, .force 20 23 (.force 26 18 (.force 52 7 (.force 36 4 (.force 39 38 (.force 43 47 (.force 11 59 (.force 56 41 (.fork 48 15 60)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284a630000_80000b108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284a630000_80000b108000d,
     True.intro⟩

public theorem win_280a630000_80000e1080009 : Winning 25 0x280a630000 0x80000e1080009 :=
  nodePacked 28 1 false
    [(0xddd4ddd50490dfd0, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.force 33 34 (.fork 49 1 13))))))),
    (0x2203220200042000, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))]
    [1, 2, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281a630000_80000e108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281a630000_80000e108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281a630000_280000e1080009,
     True.intro⟩

public theorem win_280a630000_280000a1080009 : Winning 25 0x280a630000 0x280000a1080009 :=
  nodePacked 1 2 false
    [(0xffd5ffd50494dff4, .fork 49 13 33),
    (0x2000, .force 33 49 (.fork 41 45 61)),
    (0x2000200000000, .force 7 52 (.force 23 20 (.force 41 61 (.force 57 9 (.force 38 44 (.fork 39 36 55))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630002_280000b1080009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630002_280000e1080009,
     True.intro⟩

public theorem win_280e480008_8024211808000 : Winning 25 0x280e480008 0x8024211808000 :=
  nodePacked 16 0 false
    [(0xfff7fd95a0307ff7, .fork 18 17 30),
    (0x60000, .force 7 52 (.force 21 31 (.force 5 53 (.force 6 4 (.force 9 12 (.fork 13 1 49)))))),
    (0x40000000, .force 17 18 (.fork 21 29 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_280e480008_8024211810000 : Winning 25 0x280e480008 0x8024211810000 :=
  nodePacked 20 0 false
    [(0xffe6fd95e0267777, .force 7 52 (.fork 15 11 48)),
    (0x10000000000880, .force 30 18 (.force 15 48 (.force 60 45 (.force 0 40 (.force 1 2 (.force 5 10 (.fork 13 9 49))))))),
    (0x1000000000000, .force 7 52 (.force 15 11 (.force 30 18 (.force 60 45 (.force 0 40 (.force 1 2 (.force 5 10 (.fork 13 9 49))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280e580008_8024211818000,
     True.intro⟩

public theorem win_280e480008_8024211900000 : Winning 25 0x280e480008 0x8024211900000 :=
  nodePacked 16 0 false
    [(0xfff7fd95a020fff7, .fork 18 17 30),
    (0x40060000, .force 7 52 (.fork 15 11 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812000249_1048124000401000 : Winning 25 0x2812000249 0x1048124000401000 :=
  nodePacked 57 1 false
    [(0x6, .force 49 13 (.force 53 61 (.force 21 5 (.force 29 17 (.force 31 30 (.force 26 16 (.force 15 48 (.fork 63 42 47)))))))),
    (0xadb5e997edbfcd90, .force 1 2 (.fork 13 5 49)),
    (0x20, .force 1 2 (.force 49 13 (.force 33 17 (.force 32 34 (.fork 48 16 18))))),
    (0x4002040000002000, .force 2 1 (.force 10 14 (.force 15 5 (.fork 11 7 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812008203_1000124000203010 : Winning 25 0x2812008203 0x1000124000203010 :=
  nodePacked 55 2 false
    [(0xc, .force 22 19 (.force 10 5 (.force 8 11 (.force 42 59 (.fork 26 48 58))))),
    (0xef77ed97ed974de0, .force 3 2 (.fork 19 22 51)),
    (0x8000000480000, .force 3 2 (.force 11 7 (.fork 10 5 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812008203_1080124000203000 : Winning 25 0x2812008203 0x1080124000203000 :=
  nodePacked 4 2 false
    [(0xc, .force 22 19 (.force 5 10 (.fork 7 6 52))),
    (0xef77ed97ed974de0, .force 3 2 (.fork 19 22 51)),
    (0x8000000480000, .force 3 2 (.force 10 5 (.fork 11 7 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812008209_1000124000403040 : Winning 25 0x2812008209 0x1000124000403040 :=
  nodePacked 54 1 false
    [(0xefbfed97edbf4006, .force 11 7 (.fork 10 5 8)),
    (0xdb0, .force 51 19 (.force 27 39 (.fork 26 24 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812008209_1040124000403000 : Winning 25 0x2812008209 0x1040124000403000 :=
  nodePacked 6 1 false
    [(0xedb7ed97edbf4016, .force 10 5 (.fork 11 7 8)),
    (0x200000000000da0, .force 51 19 (.force 27 39 (.fork 26 24 48)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812008249_1048124000403000,
     True.intro⟩

public theorem win_2812008209_1048124000001400 : Winning 25 0x2812008209 0x1048124000001400 :=
  nodePacked 57 1 false
    [(0xeda7ed97edb76176, .force 22 19 (.fork 7 11 52)),
    (0x10000000080880, .force 1 2 (.fork 13 5 49))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_14004c08007_b0040e0000200008,
     True.intro⟩

public theorem win_2812008209_1208124000001400 : Winning 25 0x2812008209 0x1208124000001400 :=
  nodePacked 54 1 false
    [(0xeda7ed97edb76176, .force 22 19 (.fork 7 11 52)),
    (0x10000000480880, .force 1 2 (.fork 13 5 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812008248_1048124000401000 : Winning 25 0x2812008248 0x1048124000401000 :=
  nodePacked 57 0 false
    [(0xecb0ed97e9bf4505, .force 13 49 (.force 7 11 (.fork 5 1 4))),
    (0x107000004002032, .force 11 7 (.force 8 10 (.force 42 59 (.force 47 32 (.force 63 31 (.fork 43 23 39)))))),
    (0x880, .force 49 13 (.force 53 61 (.force 21 5 (.force 29 17 (.force 31 30 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281220004a_1048124000401000 : Winning 25 0x281220004a 0x1048124000401000 :=
  nodePacked 57 0 false
    [(0x6db5ad95cd9dcfb5, .force 17 29 (.fork 49 13 33)),
    (0x8002400220022000, .force 5 53 (.force 7 4 (.force 0 2 (.fork 15 10 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281220004a_1048124000402000 : Winning 25 0x281220004a 0x1048124000402000 :=
  nodePacked 57 0 false
    [(0xcd95cd95cd9ddf95, .force 53 5 (.force 17 29 (.fork 49 33 61))),
    (0x2022200220020020, .force 12 9 (.force 0 2 (.force 8 4 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28122000c8_1048124000401000 : Winning 25 0x28122000c8 0x1048124000401000 :=
  nodePacked 57 0 false
    [(0xed97ed97ed9fef07, .fork 5 4 53),
    (0x20000000000030, .force 29 17 (.force 15 11 (.force 31 30 (.fork 26 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812200209_1000124000401042 : Winning 25 0x2812200209 0x1000124000401042 :=
  nodePacked 54 2 false
    [(0xefb7ed93cd95edb4, .force 51 19 (.fork 17 29 34)),
    (0x80004200a0000, .force 5 53 (.force 10 15 (.force 8 11 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812200209_1040124000401002 : Winning 25 0x2812200209 0x1040124000401002 :=
  nodePacked 6 2 false
    [(0xefb7ed93cd95edb4, .force 51 19 (.fork 17 29 34)),
    (0x4200a0000, .force 5 53 (.force 7 4 (.fork 15 10 11)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812200249_1048124000401002,
     True.intro⟩

public theorem win_2812620002_800012009000d : Winning 25 0x2812620002 0x800012009000d :=
  nodePacked 48 4 false
    [(0xfff4ffd4cd94dff0, .fork 49 13 33),
    (0x2000200002000, .force 52 7 (.force 60 56 (.force 44 12 (.fork 41 38 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812620002_900002009000d : Winning 25 0x2812620002 0x900002009000d :=
  nodePacked 32 4 false
    [(0xfff0ffd0cd94fff0, .fork 33 34 49),
    (0x4000400000000, .fork 49 13 33)]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620002_900022009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620002_b00002009000d,
     True.intro⟩

public theorem win_2812620004_800012009000b : Winning 25 0x2812620004 0x800012009000b :=
  nodePacked 48 4 false
    [(0xeee0ef96c9940f70, .force 13 49 (.force 15 26 (.force 12 14 (.force 52 7 (.fork 60 44 56))))),
    (0x10004000001080, .force 62 42 (.force 53 5 (.force 63 58 (.force 61 60 (.fork 49 13 57))))),
    (0x110610000400e000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812620004_900002009000b : Winning 25 0x2812620004 0x900002009000b :=
  nodePacked 32 4 false
    [(0xbff07bd0cd94fff0, .force 33 34 (.fork 42 47 62)),
    (0x4004840400000000, .force 49 13 (.force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620004_900022009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620004_b00002009000b,
     True.intro⟩

public theorem win_2812e08000_8088800080180008 : Winning 25 0x2812e08000 0x8088800080180008 :=
  nodePacked 59 0 false
    [(0x66646dd769070777, .force 52 7 (.force 48 26 (.force 60 56 (.force 13 49 (.fork 12 14 44))))),
    (0x111100004005880, .force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x1002020000002000, .force 8 42 (.force 5 53 (.force 0 10 (.force 4 12 (.fork 7 6 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812e08000_8808800080180008 : Winning 25 0x2812e08000 0x8808800080180008 :=
  nodePacked 55 0 false
    [(0x77677f576d077f77, .fork 7 39 52),
    (0x10008000000080, .force 13 49 (.force 12 14 (.force 44 60 (.fork 38 4 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2813600001_1008000004091048 : Winning 25 0x2813600001 0x1008000004091048 :=
  nodePacked 9 1 false
    [(0x22000000002022, .force 42 63 (.force 47 32 (.force 43 39 (.fork 41 40 57)))),
    (0x6d95bfd7c894cd94, .force 17 29 (.force 5 53 (.fork 13 1 49))),
    (0x8040400020000000, .force 57 41 (.force 5 53 (.fork 13 1 49)))]
    [17, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813600201_10080000040b1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813600201_1208000004091048,
     True.intro⟩

public theorem win_2813600001_1008000004091208 : Winning 25 0x2813600001 0x1008000004091208 :=
  nodePacked 6 1 false
    [(0xef83ff97e890ad06, .force 54 38 (.force 5 53 (.fork 7 4 52))),
    (0x300000000000b0, .force 42 63 (.force 32 47 (.force 34 33 (.fork 38 46 54)))),
    (0x4004000044000, .force 17 29 (.force 5 53 (.fork 7 4 52)))]
    [17, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813600041_10080000040b1208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813600041_1048000004091208,
     True.intro⟩

public theorem win_2813600001_10080000040b1008 : Winning 25 0x2813600001 0x10080000040b1008 :=
  nodePacked 18 1 false
    [(0xec06ff07e0006d06, .force 5 53 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))),
    (0x1b100d0081000b0, .force 42 63 (.force 59 8 (.force 32 47 (.force 34 33 (.fork 2 50 62))))),
    (0x8000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.fork 42 32 63))))),
    (0x800000, .force 5 53 (.force 7 52 (.force 6 4 (.force 10 15 (.force 2 14 (.force 13 49 (.fork 42 62 63)))))))]
    [6, 9, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640001_10080000040b1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640001_10080000040b1208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640001_10480000040b1008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640001_12080000040b1008,
     True.intro⟩

public theorem win_2813600001_1008000004181048 : Winning 25 0x2813600001 0x1008000004181048 :=
  nodePacked 9 1 false
    [(0x22000000002022, .force 42 63 (.force 32 47 (.force 33 34 (.fork 41 45 57)))),
    (0xed95ffd7e887cd94, .force 5 53 (.fork 13 1 49)),
    (0x40000000000000, .force 57 41 (.force 5 53 (.fork 13 1 49)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813600201_1208000004181048,
     True.intro⟩

public theorem win_2813600001_1008000004181208 : Winning 25 0x2813600001 0x1008000004181208 :=
  nodePacked 6 1 false
    [(0xef83ff97e887ad06, .force 54 38 (.force 5 53 (.fork 7 4 52))),
    (0x340040000040b0, .force 42 63 (.force 47 32 (.force 43 39 (.force 40 41 (.fork 8 56 59)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813600041_1048000004181208,
     True.intro⟩

public theorem win_2813600001_1048000004091008 : Winning 25 0x2813600001 0x1048000004091008 :=
  nodePacked 57 1 false
    [(0x4d95bfd7c894cd96, .force 17 29 (.force 53 5 (.fork 49 13 61))),
    (0x22000000002020, .force 42 63 (.force 47 32 (.force 43 39 (.fork 41 9 40)))),
    (0xa000400020000040, .force 9 41 (.force 13 49 (.fork 5 1 53)))]
    [9, 17] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008011205009_1004007006102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008011205009_1004007006100010,
     True.intro⟩

public theorem win_2813600001_1048000004181008 : Winning 25 0x2813600001 0x1048000004181008 :=
  nodePacked 57 1 false
    [(0xcd95ffd7e887cd96, .force 53 5 (.fork 49 13 61)),
    (0x22000000002020, .force 42 63 (.force 47 32 (.force 43 39 (.fork 41 9 40)))),
    (0x2000000000000040, .force 9 41 (.force 5 53 (.fork 13 1 49)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008011205009_1004007006012000,
     True.intro⟩

public theorem win_2813600001_1208000004091008 : Winning 25 0x2813600001 0x1208000004091008 :=
  nodePacked 54 1 false
    [(0x6d07bfd7c894ed16, .force 17 29 (.force 53 5 (.fork 52 7 55))),
    (0x300000000000a0, .force 42 63 (.force 32 47 (.force 34 33 (.fork 38 6 46)))),
    (0x8080400020000200, .force 6 38 (.force 7 52 (.fork 5 4 53)))]
    [6, 17] (by decide +kernel)
    ⟨transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_1026c10200200_1208140100001048,
     transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_1026c10200200_1008141100001048,
     True.intro⟩

public theorem win_2813600001_1208000004181008 : Winning 25 0x2813600001 0x1208000004181008 :=
  nodePacked 54 1 false
    [(0xcd81ff97e887af06, .force 6 38 (.force 5 53 (.fork 7 4 52))),
    (0x20360040000040b0, .force 42 63 (.force 62 2 (.force 47 32 (.force 43 39 (.force 40 41 (.fork 8 56 59))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_1026c10200200_1208140200001048,
     True.intro⟩

public theorem win_2816401002_2001124000280010 : Winning 25 0x2816401002 0x2001124000280010 :=
  nodePacked 55 0 false
    [(0xce60ed07e0070f6d, .force 27 24 (.force 7 52 (.force 39 23 (.force 15 51 (.fork 13 14 49))))),
    (0x110009009900080, .force 30 18 (.force 13 49 (.force 14 15 (.force 46 62 (.fork 29 31 63))))),
    (0x1006000000006000, .force 27 24 (.force 30 18 (.force 29 31 (.force 63 46 (.force 51 59 (.force 39 15 (.fork 7 23 52))))))),
    (0x8000000008000, .force 7 52 (.force 27 24 (.force 39 23 (.force 47 43 (.force 49 13 (.force 33 17 (.fork 32 34 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401002_2081124000280000 : Winning 25 0x2816401002 0x2081124000280000 :=
  nodePacked 4 0 false
    [(0xdf6eed076006ef6d, .force 24 27 (.force 52 7 (.fork 20 16 36))),
    (0x10009089910080, .force 0 8 (.force 3 2 (.force 9 6 (.fork 13 5 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401010_1124000284002 : Winning 25 0x2816401010 0x1124000284002 :=
  nodePacked 61 0 false
    [(0xdfeeec86e086af6d, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0x10011109110080, .force 13 49 (.force 29 45 (.fork 30 18 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401010_1124000288002 : Winning 25 0x2816401010 0x1124000288002 :=
  nodePacked 61 0 false
    [(0xdfeeec86e0866765, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0x10011109110888, .force 13 49 (.force 29 45 (.fork 30 18 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401010_81124000280002 : Winning 25 0x2816401010 0x81124000280002 :=
  nodePacked 61 0 false
    [(0xdf6eec06e006ef6d, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0x10019109910080, .force 13 49 (.force 29 45 (.fork 30 18 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401010_2001124000284000 : Winning 25 0x2816401010 0x2001124000284000 :=
  nodePacked 1 0 false
    [(0xdfeeec86e086af6d, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0x10011109110080, .force 13 49 (.force 0 8 (.force 9 5 (.fork 3 2 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401010_2001124000288000 : Winning 25 0x2816401010 0x2001124000288000 :=
  nodePacked 1 0 false
    [(0xceeced97e9974d0d, .force 7 52 (.force 5 6 (.fork 13 9 49))),
    (0x1102000000002260, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0x10000000000080, .force 0 8 (.force 3 2 (.force 9 6 (.fork 13 5 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401010_2081124000280000 : Winning 25 0x2816401010 0x2081124000280000 :=
  nodePacked 1 0 false
    [(0xdf6eed076006ef6d, .force 24 27 (.force 52 7 (.fork 20 16 36))),
    (0x10009089910080, .force 0 8 (.force 3 2 (.force 9 6 (.fork 13 5 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816600004_80000210a000b : Winning 25 0x2816600004 0x80000210a000b :=
  nodePacked 34 4 false
    [(0xfff1ffd18891fff0, .fork 18 30 50),
    (0x4000040040000, .force 16 31 (.force 42 62 (.fork 32 33 47))),
    (0x200000000, .force 49 13 (.fork 18 30 50)),
    (0x2000000000000, .force 33 32 (.fork 18 30 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816600004_800042108000b : Winning 25 0x2816600004 0x800042108000b :=
  nodePacked 17 4 false
    [(0xbf667352c804ff70, .force 42 62 (.force 7 52 (.force 47 32 (.force 39 43 (.fork 23 20 55))))),
    (0x90888100910080, .force 13 49 (.force 42 62 (.force 10 58 (.force 14 6 (.fork 15 12 48))))),
    (0x4001040000000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816640000_80200400b0009 : Winning 25 0x2816640000 0x80200400b0009 :=
  nodePacked 34 1 false
    [(0x2, .force 2 50 (.force 42 62 (.fork 32 33 47))),
    (0xbff179d0a990fff0, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x4006840300000000, .force 48 15 (.force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c16640000_80200400b000d,
     True.intro⟩

public theorem win_2816640000_80204400b0008 : Winning 25 0x2816640000 0x80204400b0008 :=
  nodePacked 0 1 false
    [(0xffd6fdd3a9907bd6, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 27 24 (.force 42 63 (.force 47 32 (.force 43 39 (.fork 59 8 11)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
