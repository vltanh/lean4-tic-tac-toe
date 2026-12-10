module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_209080_2040000028 : Winning 29 0x209080 0x2040000028 :=
  nodePacked 25 0 false
    [(0x7777bf1f15556f57, .force 51 38 (.force 39 27 (.force 29 17 (.force 55 23 (.fork 63 46 59))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 31 16 (.force 55 4 (.force 23 39 (.fork 27 19 24))))))),
    (0x800008088880000, .force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))),
    (0x4000000000, .force 29 17 (.force 63 46 (.force 31 47 (.force 26 16 (.force 27 24 (.force 39 51 (.fork 23 19 55))))))),
    (0x88000000000000, .force 29 17 (.force 63 46 (.force 31 47 (.force 26 16 (.force 24 27 (.force 48 36 (.force 58 53 (.fork 42 0 10))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2080000028 : Winning 29 0x209080 0x2080000028 :=
  nodePacked 25 0 false
    [(0x7777bb1b55556f57, .force 51 38 (.force 39 27 (.force 29 17 (.force 63 46 (.fork 55 23 59))))),
    (0x8000400000020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 55 4 (.force 23 39 (.force 22 20 (.force 30 18 (.force 60 45 (.fork 28 19 44))))))))),
    (0x88804c408880000, .force 13 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63)))))),
    (0x20000000, .force 14 13 (.force 38 51 (.force 4 55 (.force 8 0 (.force 26 50 (.force 24 27 (.force 56 40 (.force 41 11 (.force 35 44 (.force 59 42 (.fork 57 9 58)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2100000028 : Winning 29 0x209080 0x2100000028 :=
  nodePacked 25 0 false
    [(0x77773b1ad55d6f57, .force 29 17 (.force 63 46 (.force 51 38 (.force 39 27 (.fork 55 23 59))))),
    (0x8000400020020000, .force 38 51 (.force 55 4 (.force 23 39 (.force 14 13 (.force 26 50 (.force 27 24 (.fork 31 16 19))))))),
    (0x88800c408800000, .force 13 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63))))))]
    [42, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_24800008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_104800008040,
     True.intro⟩

public theorem win_209080_2200000028 : Winning 29 0x209080 0x2200000028 :=
  nodePacked 0 1 false
    [(0x77769199fd596e46, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888084402820110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.force 25 51 (.force 29 17 (.fork 63 46 47)))))))),
    (0x400000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.force 25 51 (.force 29 17 (.fork 63 42 47)))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))))]
    [18, 41, 45, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_2200040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_22200000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_202200000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1002200000028,
     True.intro⟩

public theorem win_209080_2400000028 : Winning 29 0x209080 0x2400000028 :=
  nodePacked 63 0 false
    [(0x2fff0ddb0f9f0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000b200d0406000, .force 29 46 (.force 25 17 (.force 42 0 (.force 51 38 (.fork 59 8 55))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2800000028 : Winning 29 0x209080 0x2800000028 :=
  nodePacked 63 0 false
    [(0x880044402020107, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7777bb93ddd56e50, .force 42 0 (.force 29 46 (.force 25 17 (.force 59 8 (.fork 51 38 55))))),
    (0x400020000000, .force 14 13 (.force 0 42 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 31 16 47))))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_e000000c00000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_d000000c00000,
     True.intro⟩

public theorem win_209080_3000000028 : Winning 29 0x209080 0x3000000028 :=
  nodePacked 38 0 false
    [(0x7f67f70ff54f6f47, .force 55 4 (.force 39 23 (.fork 51 25 27))),
    (0x80008008800010, .force 14 13 (.force 25 51 (.force 29 17 (.force 63 46 (.force 31 47 (.fork 26 16 50)))))),
    (0x8010080000100000, .force 51 25 (.force 39 27 (.fork 55 4 23))),
    (0x2000000, .force 55 4 (.force 39 23 (.force 13 14 (.force 51 27 (.force 63 59 (.force 46 29 (.fork 42 0 34))))))),
    (0x8000000000000, .force 4 55 (.force 0 8 (.force 14 13 (.force 26 50 (.force 31 16 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_6000000028 : Winning 29 0x209080 0x6000000028 :=
  nodePacked 63 0 false
    [(0x2fff0d070f9f0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000020040406000, .force 31 47 (.force 29 46 (.force 25 17 (.force 26 16 (.force 27 24 (.force 39 51 (.fork 23 19 55))))))),
    (0x10000000, .force 29 46 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 47 (.force 25 17 (.force 26 16 (.force 42 0 (.force 59 8 (.force 51 55 (.fork 27 24 39))))))))))),
    (0x700820000000, .force 42 0 (.force 31 47 (.force 26 16 (.force 10 58 (.force 14 13 (.force 2 6 (.force 22 62 (.force 23 20 (.force 39 55 (.fork 27 19 51)))))))))),
    (0x80000000, .force 29 46 (.force 13 14 (.force 61 45 (.force 62 60 (.force 25 17 (.force 41 1 (.force 57 9 (.force 42 0 (.force 2 22 (.force 59 8 (.force 58 56 (.fork 53 48 49)))))))))))),
    (0x800000000000, .force 29 46 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.force 25 17 (.force 26 16 (.force 42 0 (.force 59 8 (.force 51 55 (.fork 27 24 39)))))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_8000044c00000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_8000004c40000,
     True.intro⟩

public theorem win_209080_a000000028 : Winning 29 0x209080 0xa000000028 :=
  nodePacked 25 0 false
    [(0x888040800080111, .force 13 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63)))))),
    (0x7777bb17ddd56e46, .force 38 51 (.force 4 55 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 24 27 (.force 16 31 (.force 48 36 (.force 0 32 (.fork 4 8 55))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_444000008040,
     True.intro⟩

public theorem win_209080_12000000028 : Winning 29 0x209080 0x12000000028 :=
  nodePacked 63 0 false
    [(0x400020000001, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59)))))),
    (0x7f77ba93ddd56e46, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42))))),
    (0x88044c020a0110, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_22000000028 : Winning 29 0x209080 0x22000000028 :=
  nodePacked 0 1 false
    [(0x67779995dd956e46, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888004800080110, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))),
    (0x400022020000, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))))]
    [22, 33, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_22000400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_22200000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_222000000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1000022000000028,
     True.intro⟩

public theorem win_209080_42000000028 : Winning 29 0x209080 0x42000000028 :=
  nodePacked 25 0 false
    [(0x77773b1a55556f57, .force 29 17 (.force 51 38 (.force 39 27 (.force 55 23 (.fork 63 46 59))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 31 16 (.force 55 4 (.force 23 39 (.fork 27 19 24))))))),
    (0x88800c488880000, .force 13 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_24800008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_124000008040,
     True.intro⟩

public theorem win_209080_82000000028 : Winning 29 0x209080 0x82000000028 :=
  nodePacked 63 0 false
    [(0x2fff05df0f9f0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000b200d0406000, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42))))),
    (0x400020000000, .force 31 47 (.force 26 16 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_102000000028 : Winning 29 0x209080 0x102000000028 :=
  nodePacked 63 0 false
    [(0x888044402020017, .force 29 46 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7777ab9bdddd6f40, .force 46 29 (.force 42 0 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 14 13 (.force 0 42 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_202000000028 : Winning 29 0x209080 0x202000000028 :=
  nodePacked 0 1 false
    [(0x7777d11d77576e46, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x80000000000110, .force 63 42 (.force 14 13 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x88088880000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x4000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 39 27 (.force 23 55 (.force 22 20 (.force 19 28 (.force 16 18 (.force 48 32 (.force 50 49 (.force 62 2 (.force 58 54 (.fork 26 10 31))))))))))))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x808000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))))]
    [33, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_202200000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_222000000028,
     True.intro⟩

public theorem win_209080_402000000028 : Winning 29 0x209080 0x402000000028 :=
  nodePacked 25 0 false
    [(0x88000c1420020101, .force 14 13 (.force 38 51 (.force 55 4 (.force 23 39 (.force 26 50 (.force 27 24 (.fork 31 16 19))))))),
    (0x77f7b30bdd5d6e46, .force 17 29 (.force 51 38 (.force 0 34 (.force 42 63 (.fork 8 4 59))))),
    (0xc000800010, .force 13 14 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.force 26 16 (.force 24 27 (.force 63 47 (.force 42 0 (.force 58 10 (.fork 48 36 53))))))))))),
    (0x8000000000000, .force 13 14 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.force 26 16 (.force 24 27 (.force 48 36 (.force 63 47 (.force 58 53 (.fork 42 0 10)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_802000000028 : Winning 29 0x209080 0x802000000028 :=
  nodePacked 25 0 false
    [(0x888004800080111, .force 14 13 (.force 29 17 (.force 46 63 (.force 30 62 (.force 28 31 (.fork 60 44 45)))))),
    (0x77773b96ddd56e46, .force 38 51 (.force 4 55 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 31 16 (.force 55 4 (.force 23 39 (.fork 27 19 24)))))))]
    [32, 42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_104800008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_124000008040,
     True.intro⟩

public theorem win_209080_1002000000028 : Winning 29 0x209080 0x1002000000028 :=
  nodePacked 0 1 false
    [(0x7776f31d77536e46, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x88808c008880110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x40080000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63)))))))))]
    [18, 33, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1002000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1002200000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_8001002000000028,
     True.intro⟩

public theorem win_209080_2002000000028 : Winning 29 0x209080 0x2002000000028 :=
  nodePacked 25 0 false
    [(0x80804d400000111, .force 13 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63)))))),
    (0x77f5bb0bdddd6e46, .force 17 29 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 19 28 (.force 31 27 (.fork 26 16 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_4002000000028 : Winning 29 0x209080 0x4002000000028 :=
  nodePacked 63 0 false
    [(0x888044402020107, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x7773bb9bdddd6e50, .force 42 0 (.force 29 46 (.force 25 17 (.force 59 8 (.fork 51 38 55))))),
    (0x400020000000, .force 42 0 (.force 31 47 (.force 26 16 (.force 58 10 (.force 48 53 (.force 24 36 (.force 25 27 (.force 59 8 (.fork 51 38 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_8002000000028 : Winning 29 0x209080 0x8002000000028 :=
  nodePacked 63 0 false
    [(0x2db70dd70f970f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x6000, .force 31 47 (.force 29 46 (.force 25 17 (.force 26 16 (.force 27 24 (.force 19 23 (.fork 28 22 30))))))),
    (0x5240720070400000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 0 8 42)))))),
    (0x80000000, .force 46 29 (.force 14 13 (.force 30 62 (.force 0 42 (.force 4 8 (.force 38 55 (.force 26 50 (.force 22 18 (.force 54 6 (.force 20 23 (.fork 60 40 45))))))))))),
    (0x800000000000, .force 46 29 (.force 14 13 (.force 62 30 (.force 42 0 (.force 2 22 (.force 10 6 (.force 26 58 (.fork 38 34 50))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_b000000c00000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_d000000c00000,
     True.intro⟩

public theorem win_209080_10002000000028 : Winning 29 0x209080 0x10002000000028 :=
  nodePacked 63 0 false
    [(0x7767bb1bd55d6f57, .force 29 46 (.force 25 17 (.force 51 38 (.force 39 27 (.fork 55 23 59))))),
    (0x88804c40a820000, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_20002000000028 : Winning 29 0x209080 0x20002000000028 :=
  nodePacked 63 0 false
    [(0x2fdf0ddf0f9f0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000b200d0406000, .force 42 0 (.force 29 46 (.force 25 17 (.force 59 8 (.fork 51 38 55))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_40002000000028 : Winning 29 0x209080 0x40002000000028 :=
  nodePacked 63 0 false
    [(0x880044402020107, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7737bb9bdddd6e50, .force 29 46 (.force 25 17 (.force 42 0 (.force 59 8 (.fork 51 38 55))))),
    (0x8400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_80002000000028 : Winning 29 0x209080 0x80002000000028 :=
  nodePacked 63 0 false
    [(0xf7f1ddf0f9f0f57, .force 29 46 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7000020050406000, .force 29 46 (.force 25 17 (.force 42 0 (.force 51 38 (.force 31 47 (.force 26 16 (.fork 27 24 39))))))),
    (0x600020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 25 51 (.force 42 0 (.force 58 10 (.force 24 27 (.fork 48 36 53))))))))),
    (0x80000000, .force 29 46 (.force 13 14 (.force 61 45 (.force 25 17 (.force 41 1 (.force 57 9 (.force 51 38 (.fork 60 54 62)))))))),
    (0x800000000000, .force 29 46 (.force 25 17 (.force 38 51 (.force 14 13 (.force 26 50 (.force 27 24 (.force 31 16 (.force 28 30 (.fork 19 22 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_100002000000028 : Winning 29 0x209080 0x100002000000028 :=
  nodePacked 63 0 false
    [(0x888044402020017, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7677bb9bdddd6f40, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 31 47 (.force 26 16 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_200002000000028 : Winning 29 0x209080 0x200002000000028 :=
  nodePacked 63 0 false
    [(0x880044402020017, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x7577bb9bdddd6f40, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x8400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_400002000000028 : Winning 29 0x209080 0x400002000000028 :=
  nodePacked 63 0 false
    [(0x2bff0ddf0f9f0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000b200d0406000, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_800002000000028 : Winning 29 0x209080 0x800002000000028 :=
  nodePacked 63 0 false
    [(0x88044c020a0111, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7777bb93ddd56e46, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_1000002000000028 : Winning 29 0x209080 0x1000002000000028 :=
  nodePacked 0 1 false
    [(0x6777f11f77176e46, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x80000000000110, .force 14 13 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x800088088880000, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x4000000000, .force 8 4 (.force 14 13 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 39 27 (.force 23 55 (.force 22 20 (.force 19 28 (.force 62 2 (.force 30 46 (.fork 18 16 26))))))))))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x8000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))))]
    [22, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1000002000400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1000022000000028,
     True.intro⟩

public theorem win_209080_2000002000000028 : Winning 29 0x209080 0x2000002000000028 :=
  nodePacked 63 0 false
    [(0x5777bb1bd55d6f57, .force 29 46 (.force 25 17 (.force 51 38 (.force 39 27 (.fork 55 23 59))))),
    (0x88804c40a820000, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x20000000, .force 0 42 (.force 4 8 (.force 55 38 (.force 39 23 (.fork 51 27 59))))),
    (0x400000000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_4000002000000028 : Winning 29 0x209080 0x4000002000000028 :=
  nodePacked 25 0 false
    [(0x80804d400000111, .force 29 17 (.force 46 63 (.force 13 14 (.force 45 61 (.force 60 30 (.fork 44 28 47)))))),
    (0x37f7bb0bdddd6e46, .force 17 29 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 31 16 (.force 55 4 (.force 23 39 (.fork 27 19 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_8000002000000028 : Winning 29 0x209080 0x8000002000000028 :=
  nodePacked 23 0 false
    [(0x7f70ff1770560d45, .force 14 13 (.force 55 39 (.force 38 4 (.force 25 51 (.force 26 50 (.force 31 16 (.fork 27 19 24))))))),
    (0xe00008e086202, .force 55 39 (.force 20 22 (.force 4 38 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.fork 0 8 40)))))))),
    (0x1000801010010, .force 13 14 (.force 39 55 (.force 51 27 (.force 25 38 (.force 29 17 (.force 45 61 (.force 60 30 (.force 22 20 (.fork 28 19 44)))))))))]
    [38, 39, 55] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2a8008_8000004c00001,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2a8008_8000000c40001,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2a8008_8000000c10001,
     True.intro⟩

public theorem win_210041_4004404 : Winning 29 0x210041 0x4004404 :=
  nodePacked 38 1 false
    [(0xfb0ffb8ffb0ebb0a, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62)))))),
    (0x470003000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_228081_8088008000800000,
     True.intro⟩

public theorem win_210041_80004404 : Winning 29 0x210041 0x80004404 :=
  nodePacked 38 1 false
    [(0xff2fff8f7f0ebb0a, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0xd0003000d000b0, .force 32 48 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 33 (.force 12 25 (.fork 3 9 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_100004404 : Winning 29 0x210041 0x100004404 :=
  nodePacked 22 1 false
    [(0xfffffffe2800bbba, .force 20 23 (.force 28 24 (.force 19 25 (.force 26 31 (.fork 18 17 30))))),
    (0xd70e0000, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 42 63 (.force 51 25 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_2000004404 : Winning 29 0x210041 0x2000004404 :=
  nodePacked 22 1 false
    [(0xfffdffdf28009bba, .force 20 23 (.force 28 24 (.force 19 25 (.force 26 31 (.fork 18 17 30))))),
    (0x20000d30e2000, .force 63 42 (.force 20 23 (.force 60 40 (.force 41 3 (.fork 61 1 62))))),
    (0x4900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 42 63 (.force 51 25 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_1000000004404 : Winning 29 0x210041 0x1000000004404 :=
  nodePacked 22 1 false
    [(0xff0eff8fff0ebb0a, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xf00070000000b0, .force 26 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_20000000004404 : Winning 29 0x210041 0x20000000004404 :=
  nodePacked 25 1 false
    [(0xffdfffff4000bbba, .force 26 31 (.force 24 27 (.force 28 20 (.force 17 29 (.fork 19 18 22))))),
    (0x20020000, .force 26 31 (.force 24 27 (.force 48 32 (.force 12 36 (.force 8 4 (.fork 42 59 63)))))),
    (0x9ddc0000, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_40004000408000 : Winning 29 0x210041 0x40004000408000 :=
  nodePacked 12 1 false
    [(0x840084008400662e, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x7bbf7bbf7b9e0990, .force 3 9 (.force 2 1 (.force 10 14 (.force 26 31 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_40004004400000 : Winning 29 0x210041 0x40004004400000 :=
  nodePacked 18 1 false
    [(0x40000000e, .force 42 63 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0xffb2ffb0e990bfb0, .force 17 19 (.force 48 32 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0x80000120a0000, .force 48 32 (.force 3 33 (.force 12 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14))))))),
    (0x1000b00000000, .force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 3 9 (.force 2 1 (.fork 34 50 51))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_240051_4004044400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_240051_4044404000,
     True.intro⟩

public theorem win_210041_40004080400000 : Winning 29 0x210041 0x40004080400000 :=
  nodePacked 5 1 false
    [(0x7b0e7b9e7f9eff9e, .force 32 48 (.force 37 53 (.fork 42 47 63))),
    (0x84b1842100000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_41004000400000 : Winning 29 0x210041 0x41004000400000 :=
  nodePacked 15 1 false
    [(0x3fbe3bbb7b9e7fba, .force 63 42 (.fork 31 26 47)),
    (0xc000c40484000004, .force 5 10 (.force 4 7 (.force 12 8 (.force 9 3 (.fork 13 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_8000000000004404 : Winning 29 0x210041 0x8000000000004404 :=
  nodePacked 22 1 false
    [(0x6effe0ffee0ea8b2, .force 20 23 (.force 28 24 (.force 60 40 (.force 3 41 (.fork 12 9 44))))),
    (0x11001f0011901308, .force 48 32 (.force 26 31 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 37 15 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210801_4000700 : Winning 29 0x210801 0x4000700 :=
  nodePacked 41 1 false
    [(0x3000000000d0000e, .force 32 48 (.force 42 63 (.force 37 47 (.force 33 45 (.force 35 34 (.force 44 38 (.fork 40 36 43))))))),
    (0x4ffff0fffb0ef0f0, .force 42 63 (.force 40 43 (.force 60 20 (.force 1 61 (.fork 3 2 22))))),
    (0x8000090000000000, .force 1 61 (.force 48 32 (.force 3 2 (.force 33 18 (.force 45 37 (.force 15 7 (.fork 60 22 30)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_203001008_b000000020002,
     True.intro⟩

public theorem win_210801_80000700 : Winning 29 0x210801 0x80000700 :=
  nodePacked 41 1 false
    [(0x20000020000040ce, .force 48 32 (.force 42 63 (.force 56 26 (.force 60 52 (.fork 40 20 43))))),
    (0xdefefdde7bde3030, .force 1 61 (.force 3 2 (.force 15 7 (.force 48 32 (.fork 26 37 56))))),
    (0x101000104008000, .force 1 61 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_800080080020 : Winning 29 0x218001 0x800080080020 :=
  nodePacked 23 1 false
    [(0xa0000c880000000e, .force 48 32 (.force 37 26 (.force 20 22 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))),
    (0x4ffe70767f067fd0, .force 22 20 (.force 32 48 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))),
    (0x1000000000500000, .force 48 32 (.force 37 26 (.force 63 42 (.force 3 43 (.force 2 1 (.force 7 11 (.force 18 33 (.force 34 50 (.force 39 55 (.fork 51 17 27)))))))))),
    (0x1030100000000, .force 22 20 (.force 42 63 (.force 2 62 (.force 3 1 (.force 7 11 (.force 55 39 (.force 38 4 (.force 54 6 (.fork 52 37 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_800080880000 : Winning 29 0x218001 0x800080880000 :=
  nodePacked 27 1 false
    [(0xffde7fde73567bde, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 51 39 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_800084080000 : Winning 29 0x218001 0x800084080000 :=
  nodePacked 23 1 false
    [(0xfb4f73077b067b0e, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x10001000500010, .force 10 5 (.force 63 42 (.force 3 43 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12))))))),
    (0x4a008e8000004e0, .force 20 22 (.force 42 63 (.force 48 32 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))),
    (0x40000000000, .force 10 5 (.force 20 22 (.force 28 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_800088080000 : Winning 29 0x218001 0x800088080000 :=
  nodePacked 23 1 false
    [(0xffde7fde73567bde, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x20002004000420, .force 22 20 (.force 32 48 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))),
    (0x1000100000000, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_800180080000 : Winning 29 0x218001 0x800180080000 :=
  nodePacked 23 1 false
    [(0xff0f7b1e7f063b0a, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xe0000040d4, .force 42 63 (.force 10 5 (.force 20 22 (.force 26 58 (.force 24 28 (.force 25 27 (.force 8 59 (.fork 40 56 60)))))))),
    (0xa0000000000420, .force 42 63 (.force 22 20 (.force 2 62 (.force 3 1 (.force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))))))),
    (0x50000000500000, .force 5 10 (.force 37 53 (.force 63 42 (.force 3 43 (.force 7 11 (.force 4 6 (.fork 55 38 39)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_581008_120810010000,
     True.intro⟩

public theorem win_218001_802080080000 : Winning 29 0x218001 0x802080080000 :=
  nodePacked 23 1 false
    [(0x20000a880000000e, .force 20 22 (.force 42 63 (.force 48 32 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))),
    (0x4ffe70567f067ff0, .force 22 20 (.force 32 48 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))),
    (0x1000000000500000, .force 5 10 (.force 32 48 (.force 63 42 (.force 3 43 (.force 7 11 (.force 4 6 (.fork 55 38 39))))))),
    (0x1010100000000, .force 42 63 (.force 5 10 (.force 22 20 (.force 2 62 (.force 3 1 (.force 7 11 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8000040000000000, .force 32 48 (.force 5 10 (.force 20 22 (.force 28 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 13 14 (.force 1 9 (.force 45 30 (.fork 61 29 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_840080000020 : Winning 29 0x218001 0x840080000020 :=
  nodePacked 22 1 false
    [(0x3410020000000c8e, .force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.force 26 30 (.fork 48 32 37)))))),
    (0xcbee79de7b9e7350, .force 48 32 (.force 37 26 (.force 7 52 (.force 3 11 (.force 41 60 (.fork 1 2 61)))))),
    (0x1000004000000, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.force 63 62 (.force 45 30 (.force 13 29 (.force 28 24 (.fork 12 14 44))))))))),
    (0x2000000000, .force 32 48 (.force 20 23 (.force 60 40 (.force 30 45 (.force 18 26 (.force 19 17 (.fork 28 24 25)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_618001_840180000020,
     True.intro⟩

public theorem win_218001_840180000000 : Winning 29 0x218001 0x840180000000 :=
  nodePacked 37 1 false
    [(0xffdf7bde7fde7bde, .fork 5 10 53)]
    [5, 10, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000218001_840180000020,
     moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004448008_1011200240000000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000218001_20840180000000,
     True.intro⟩

public theorem win_218001_1800080080000 : Winning 29 0x218001 0x1800080080000 :=
  nodePacked 23 1 false
    [(0x20000f090000000a, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x800000a000000004, .force 20 22 (.force 28 24 (.force 60 40 (.force 12 44 (.force 13 14 (.force 45 30 (.force 61 29 (.force 1 41 (.fork 5 9 10))))))))),
    (0x4ffe70567f067ff0, .force 22 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x1000000000500000, .force 5 10 (.force 37 53 (.force 63 42 (.force 3 43 (.force 7 11 (.force 4 6 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_1840080000000 : Winning 29 0x218001 0x1840080000000 :=
  nodePacked 3 1 false
    [(0x7046, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 20 23 40)))))),
    (0xfffe7bde7fde0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0xea0, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))),
    (0x100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [32, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_1840180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_1842080000000,
     True.intro⟩

public theorem win_218001_20840080000000 : Winning 29 0x218001 0x20840080000000 :=
  nodePacked 3 1 false
    [(0x7366, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0xffdf7bde7fde0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x2000000c80, .force 32 48 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_20840180000000,
     True.intro⟩

public theorem win_218001_400840080000000 : Winning 29 0x218001 0x400840080000000 :=
  nodePacked 3 1 false
    [(0x7346, .force 7 11 (.force 48 32 (.force 37 26 (.force 10 5 (.force 22 52 (.force 33 18 (.fork 41 45 60))))))),
    (0xfbff7bde7fde0010, .force 10 5 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x20000008a0, .force 32 48 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))))]
    [10, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_400840080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_400840180000000,
     True.intro⟩

public theorem win_218001_8000800080000020 : Winning 29 0x218001 0x8000800080000020 :=
  nodePacked 51 1 false
    [(0x6000400020002, .force 48 32 (.force 37 26 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 12 8 25)))))),
    (0x7ff07f9a59dc1ddc, .force 48 32 (.force 37 26 (.force 49 50 (.force 25 13 (.fork 17 29 34))))),
    (0x4026006200, .force 17 34 (.force 18 19 (.force 48 32 (.force 49 50 (.fork 33 1 3))))),
    (0x1002100000000, .force 17 34 (.force 25 29 (.force 19 18 (.force 28 22 (.force 24 20 (.fork 27 26 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000800080000400 : Winning 29 0x218001 0x8000800080000400 :=
  nodePacked 51 1 false
    [(0x60402000c000e, .force 17 34 (.force 25 29 (.force 27 39 (.force 26 24 (.fork 48 32 37))))),
    (0x7ff07bd87fd07bf0, .force 48 32 (.force 49 50 (.force 17 34 (.force 33 1 (.fork 18 3 19))))),
    (0x400020000, .force 39 27 (.force 48 32 (.force 49 50 (.force 37 26 (.force 25 13 (.fork 38 12 36)))))),
    (0x1002100000000, .force 17 34 (.force 19 18 (.force 25 29 (.force 28 22 (.force 24 20 (.fork 27 26 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000800084000000 : Winning 29 0x218001 0x8000800084000000 :=
  nodePacked 3 1 false
    [(0x6, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x5ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x7fff7fff7bde2000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000800180000000 : Winning 29 0x218001 0x8000800180000000 :=
  nodePacked 17 1 false
    [(0x7ff7335000806ffe, .force 25 29 (.force 51 34 (.force 27 39 (.force 24 26 (.force 28 20 (.fork 19 18 22)))))),
    (0x488073501000, .force 18 19 (.force 5 10 (.force 37 53 (.force 48 26 (.force 3 33 (.force 2 1 (.fork 34 50 51))))))),
    (0x8000e0c0c0000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7))))))))]
    [37, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_238001_8000802180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_238001_8000840180000000,
     True.intro⟩

public theorem win_218001_8000802080000000 : Winning 29 0x218001 0x8000802080000000 :=
  nodePacked 17 1 false
    [(0x88700020080000e, .force 25 29 (.force 51 34 (.force 27 39 (.force 24 26 (.force 28 20 (.fork 19 18 22)))))),
    (0x77707bd077507ff0, .force 18 19 (.force 34 51 (.force 2 50 (.force 3 1 (.fork 48 32 33))))),
    (0x80c0000, .force 5 10 (.force 25 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))))),
    (0x8000400000000, .force 5 10 (.force 19 18 (.force 25 29 (.force 28 22 (.force 20 24 (.force 60 40 (.force 12 44 (.force 13 14 (.force 9 1 (.force 6 3 (.fork 4 7 8))))))))))),
    (0x40800000000, .force 32 48 (.force 19 18 (.force 25 29 (.force 28 22 (.force 24 20 (.force 51 34 (.fork 27 26 39)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_238001_8000802180000000,
     True.intro⟩

public theorem win_218001_8001800080000000 : Winning 29 0x218001 0x8001800080000000 :=
  nodePacked 51 1 false
    [(0x7bd03b9b09dc0bde, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 37 49 (.fork 5 10 53)))))),
    (0x6046000006420, .force 17 34 (.force 27 39 (.force 25 29 (.force 24 26 (.force 28 20 (.fork 19 18 22)))))),
    (0x400076001000, .force 17 34 (.force 39 27 (.force 19 18 (.force 3 35 (.force 7 11 (.force 23 55 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))))))]
    [17, 34, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400048_200024000000280,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400048_210024000000200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400048_200024800000200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400048_200124000000200,
     True.intro⟩

end TicTacToe.Qubic
