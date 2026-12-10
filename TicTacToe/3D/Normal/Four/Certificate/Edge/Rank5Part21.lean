module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_241021_74400000 : Winning 28 0x241021 0x74400000 :=
  nodePacked 31 1 false
    [(0x7bff7bff09936bde, .force 15 10 (.fork 63 42 47)),
    (0x400800000008400, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8000040000000000, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14)))))]
    [19, 25] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_612401_d244,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_612401_d04c,
     True.intro⟩

public theorem win_241021_e4400000 : Winning 28 0x241021 0xe4400000 :=
  nodePacked 28 1 false
    [(0xefeeeeee0a8aeece, .force 4 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x110, .force 60 44 (.force 20 40 (.force 24 16 (.force 63 42 (.force 53 37 (.fork 48 36 58)))))),
    (0x1011111101110000, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241021_1000700000008 : Winning 28 0x241021 0x1000700000008 :=
  nodePacked 35 1 false
    [(0x77763b90ddd9eec6, .force 4 8 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x80004000000110, .force 15 10 (.force 14 13 (.force 63 42 (.force 46 29 (.force 47 31 (.force 30 62 (.fork 45 44 60))))))),
    (0x8808c42022020000, .force 4 8 (.force 7 6 (.force 15 10 (.force 38 55 (.force 41 44 (.force 1 61 (.fork 13 9 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241021_1000a00080008 : Winning 28 0x241021 0x1000a00080008 :=
  nodePacked 51 1 false
    [(0xff76ffb0fdd3eec6, .force 4 8 (.fork 38 25 55)),
    (0x80000000000110, .force 25 38 (.fork 17 29 34)),
    (0x4102000000, .force 34 17 (.force 2 50 (.force 10 15 (.force 4 8 (.fork 6 7 14)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004280011_d2440000,
     True.intro⟩

public theorem win_241021_1000e00000008 : Winning 28 0x241021 0x1000e00000008 :=
  nodePacked 32 1 false
    [(0x7bd67bd0ffd3efd6, .force 37 53 (.fork 42 47 63)),
    (0x8420842000000000, .force 4 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.force 22 30 (.fork 6 7 54)))))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100241021_1000e00080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100241021_9000e00000008,
     True.intro⟩

public theorem win_241021_9000200080008 : Winning 28 0x241021 0x9000200080008 :=
  nodePacked 35 1 false
    [(0x200012000000ee06, .force 4 8 (.force 7 6 (.force 37 53 (.force 22 52 (.force 55 38 (.fork 23 20 39)))))),
    (0x80004000000150, .force 15 10 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0xdf70edb5ffd30080, .force 15 10 (.force 13 14 (.force 1 9 (.force 41 61 (.force 38 44 (.fork 4 8 55))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100428048_d000400010001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100428048_b000400010001,
     True.intro⟩

public theorem win_241021_9000a00000008 : Winning 28 0x241021 0x9000a00000008 :=
  nodePacked 19 1 false
    [(0x7ff0bbf0ddd0efd6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022030000, .force 4 8 (.force 7 6 (.force 15 10 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [32, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_9000b00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_9000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_b000a00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_d000a00000008,
     True.intro⟩

public theorem win_241021_b000200000008 : Winning 28 0x241021 0xb000200000008 :=
  nodePacked 50 1 false
    [(0x400000114, .force 15 10 (.force 14 13 (.force 26 38 (.force 31 16 (.fork 63 42 47))))),
    (0x7770bbb1ffd1eec0, .force 4 8 (.force 38 55 (.force 34 2 (.fork 42 46 63)))),
    (0x8880444000000000, .force 2 34 (.force 4 8 (.force 6 7 (.fork 10 14 15))))]
    [1, 17, 19, 35] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216001002_2000222020200000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216001002_2000222000202000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216001002_2000222000200020,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216001002_2020222000200000,
     True.intro⟩

public theorem win_249020_1020200400008 : Winning 28 0x249020 0x1020200400008 :=
  nodePacked 60 0 false
    [(0x8fdc9ddd9d990fd5, .force 13 14 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 37 49 53))))),
    (0x2022002002026002, .force 45 30 (.force 0 10 (.force 63 42 (.force 47 31 (.fork 44 28 46))))),
    (0x4000600060000000, .force 37 53 (.force 14 13 (.force 44 28 (.force 0 10 (.force 40 20 (.force 32 36 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_251001_b000000400080000 : Winning 28 0x251001 0xb000000400080000 :=
  nodePacked 62 1 false
    [(0x7733fbb33122eee, .force 4 8 (.force 26 31 (.force 38 55 (.force 14 50 (.fork 30 22 46))))),
    (0x88cc0400000c110, .force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 26 30 31))))),
    (0x40400000, .force 26 31 (.force 4 8 (.force 48 32 (.force 24 36 (.force 38 55 (.fork 25 27 51)))))),
    (0x8c800000, .force 4 8 (.force 55 38 (.force 48 32 (.force 36 24 (.force 52 20 (.force 53 54 (.force 5 37 (.force 6 7 (.fork 3 9 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_251001_d000000400080000 : Winning 28 0x251001 0xd000000400080000 :=
  nodePacked 61 1 false
    [(0x1020b0000000e, .force 4 8 (.force 26 31 (.force 22 30 (.force 38 55 (.force 14 50 (.force 15 13 (.force 5 10 (.fork 6 7 54)))))))),
    (0xffefdf0ffd2eff0, .force 48 32 (.force 1 41 (.fork 3 2 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_268001_b000000200010000 : Winning 28 0x268001 0xb000000200010000 :=
  nodePacked 62 1 false
    [(0x510fbd9bb987bda, .force 5 10 (.force 34 51 (.force 2 50 (.force 22 42 (.force 26 30 (.fork 37 48 53)))))),
    (0x8c4040044400004, .force 51 34 (.force 39 27 (.force 5 10 (.force 37 53 (.force 38 36 (.fork 25 12 29)))))),
    (0x223002000000420, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 30 22 (.force 14 46 (.fork 12 13 38)))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20420c004_4004222000000400,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20420c004_4000226000000400,
     True.intro⟩

public theorem win_268001_d000000200010000 : Winning 28 0x268001 0xd000000200010000 :=
  nodePacked 61 1 false
    [(0x20000000002, .force 25 29 (.force 5 10 (.force 37 53 (.force 48 26 (.force 49 13 (.fork 51 34 50)))))),
    (0xecf00040000000c, .force 29 25 (.force 13 45 (.force 5 10 (.fork 1 9 41)))),
    (0x130fdf9ffd87ff0, .force 34 51 (.force 2 50 (.fork 1 3 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281003_12400014 : Winning 28 0x281003 0x12400014 :=
  nodePacked 15 3 false
    [(0xbffffbffed970988, .force 5 10 (.fork 13 9 14)),
    (0x6660, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x4000000000000000, .force 42 63 (.force 5 10 (.fork 13 9 14)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_289003_40012400014,
     True.intro⟩

public theorem win_281003_40012400010 : Winning 28 0x281003 0x40012400010 :=
  nodePacked 15 2 false
    [(0xb7fffbffed9708c8, .force 13 14 (.fork 5 9 10)),
    (0x20, .force 61 41 (.force 13 14 (.force 29 45 (.force 63 46 (.force 47 31 (.force 62 60 (.force 3 2 (.force 43 23 (.fork 35 39 51))))))))),
    (0x4000000000006200, .force 2 3 (.force 5 10 (.force 37 53 (.force 26 48 (.force 16 31 (.force 17 18 (.force 33 49 (.fork 41 45 61)))))))),
    (0x400, .force 13 14 (.force 9 5 (.fork 3 2 6)))]
    [2, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_289003_40012400014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_289003_40012400110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_289003_800040012400010,
     True.intro⟩

public theorem win_281009_4d40000 : Winning 28 0x281009 0x4d40000 :=
  nodePacked 30 1 false
    [(0xff77ffb7b903eee6, .force 4 8 (.force 51 35 (.fork 38 25 55))),
    (0x88004802000110, .force 6 9 (.force 2 1 (.force 63 42 (.force 46 29 (.fork 14 10 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_40d40000 : Winning 28 0x281009 0x40d40000 :=
  nodePacked 26 1 false
    [(0xff77ffb7b903eee6, .force 4 8 (.force 51 35 (.fork 38 25 55))),
    (0x88004802000110, .force 2 1 (.force 6 9 (.force 42 63 (.fork 10 14 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_b00400020 : Winning 28 0x281009 0xb00400020 :=
  nodePacked 34 1 false
    [(0x7f7fbbb0ff97eec6, .force 4 8 (.force 38 55 (.fork 42 46 63))),
    (0x8080444000000110, .force 17 51 (.force 18 16 (.fork 2 1 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_b00408000 : Winning 28 0x281009 0xb00408000 :=
  nodePacked 34 1 false
    [(0x7f7fbbb0ff976ee6, .force 4 8 (.force 38 55 (.fork 42 46 63))),
    (0x8080444000000110, .force 2 1 (.force 18 50 (.fork 17 16 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_d00400020 : Winning 28 0x281009 0xd00400020 :=
  nodePacked 33 1 false
    [(0x3000000050006, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0xfffcfff0ff90efd0, .force 18 48 (.force 17 16 (.fork 1 2 49))),
    (0x20000, .force 63 42 (.force 23 43 (.force 31 27 (.force 48 18 (.force 26 16 (.fork 15 37 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_d00408000 : Winning 28 0x281009 0xd00408000 :=
  nodePacked 33 1 false
    [(0x3002004050006, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0xfffcffd0fb906ff0, .force 18 48 (.force 17 16 (.fork 1 2 49))),
    (0x20000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_e00400020 : Winning 28 0x281009 0xe00400020 :=
  nodePacked 32 1 false
    [(0x7ffabbf09990efd2, .force 16 48 (.force 17 18 (.force 29 25 (.fork 63 42 46)))),
    (0x8004440066060004, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x1000000010000, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_e00408000 : Winning 28 0x281009 0xe00408000 :=
  nodePacked 32 1 false
    [(0x7ffabbd099906ff2, .force 16 48 (.force 17 18 (.force 29 25 (.fork 63 42 46)))),
    (0x5400066070004, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 42 47 63))))),
    (0x8000042000000000, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_28004000a0 : Winning 28 0x281009 0x28004000a0 :=
  nodePacked 52 1 false
    [(0x7767bb17dd15ee46, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x20110, .force 6 9 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 48 56 (.force 36 24 (.fork 32 16 44))))))))),
    (0x888844c022800000, .force 4 8 (.force 36 20 (.force 48 24 (.force 18 33 (.fork 16 17 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_20804000802 : Winning 28 0x281009 0x20804000802 :=
  nodePacked 56 2 false
    [(0x7637edb7e997e0a4, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 28 (.fork 6 9 54))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 22 28 (.fork 23 20 43))))),
    (0x88c8000012400640, .force 8 4 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 17 32)))))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206201400_8401000001040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206201400_421000001040008,
     True.intro⟩

public theorem win_281009_24804000002 : Winning 28 0x281009 0x24804000002 :=
  nodePacked 44 2 false
    [(0x6fbe9b7e997a6e4, .force 8 4 (.force 28 60 (.force 42 63 (.fork 25 22 59)))),
    (0x10000110, .force 63 42 (.force 46 29 (.force 47 45 (.force 31 15 (.fork 23 27 43))))),
    (0xe800040002400000, .force 8 4 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x1000000000000000, .force 8 4 (.force 9 6 (.force 63 42 (.force 46 29 (.force 47 45 (.force 15 31 (.fork 10 5 11)))))))]
    [11, 14, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180408009_842002002080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180408009_842002000180,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180408009_800842002000080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180408009_2842002000080,
     True.intro⟩

public theorem win_281009_24810000002 : Winning 28 0x281009 0x24810000002 :=
  nodePacked 44 2 false
    [(0x4fff009507574ff4, .force 63 42 (.force 46 29 (.force 47 45 (.force 31 15 (.fork 23 27 43))))),
    (0x3000e9226000a000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 63 (.force 26 58 (.force 25 59 (.force 27 24 (.fork 31 16 23)))))))),
    (0x88800000, .force 4 8 (.force 6 9 (.force 5 7 (.force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.fork 36 24 40))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180408009_862000010080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180408009_1000842000010080,
     True.intro⟩

public theorem win_281009_120804000002 : Winning 28 0x281009 0x120804000002 :=
  nodePacked 38 2 false
    [(0xfe7fedb7fbd7e6e4, .fork 4 8 55),
    (0x80000000000110, .force 25 51 (.force 22 28 (.fork 6 9 54)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000418009_840102000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000418009_800840102000004,
     True.intro⟩

public theorem win_281009_120810000002 : Winning 28 0x281009 0x120810000002 :=
  nodePacked 38 2 false
    [(0xff7fedb7efd7eee4, .fork 4 8 55),
    (0x80000000000110, .force 42 63 (.force 34 46 (.fork 51 17 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_8020004000802 : Winning 28 0x281009 0x8020004000802 :=
  nodePacked 56 2 false
    [(0x62f7f0fff007e2e4, .force 8 4 (.force 63 42 (.force 23 43 (.force 40 24 (.fork 20 22 60))))),
    (0x1000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 22 28 (.fork 23 20 43))))),
    (0x9c0000000ac00400, .force 8 4 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 17 32))))),
    (0x10000100000, .force 4 8 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 22 28 (.force 38 55 (.fork 6 9 54)))))))),
    (0xc0000000000, .force 9 6 (.force 8 4 (.force 40 24 (.force 60 20 (.force 28 44 (.force 25 22 (.force 17 29 (.force 18 16 (.fork 48 33 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_10002800400020 : Winning 28 0x281009 0x10002800400020 :=
  nodePacked 7 1 false
    [(0xffeeffc7fb876006, .force 8 4 (.force 11 15 (.fork 9 6 10))),
    (0x1001004100750, .force 15 11 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x8800, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281009_100020804000002 : Winning 28 0x281009 0x100020804000002 :=
  nodePacked 11 2 false
    [(0xfeffedb7fbd7e0a4, .force 8 4 (.fork 9 6 10)),
    (0x350, .force 15 7 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x400, .force 7 15 (.force 4 8 (.fork 6 5 9)))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281809_100024804000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281809_100120804000002,
     True.intro⟩

public theorem win_281009_108020004000002 : Winning 28 0x281009 0x108020004000002 :=
  nodePacked 11 2 false
    [(0xfef7fdfffbd7e0a4, .force 8 4 (.fork 9 6 10)),
    (0x350, .force 15 7 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x400, .force 4 8 (.force 6 9 (.fork 7 5 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281021_9000800040008 : Winning 28 0x281021 0x9000800040008 :=
  nodePacked 33 1 false
    [(0x2020222000002202, .force 4 8 (.force 6 7 (.force 38 55 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 22 28 54))))))),
    (0x5bd0ddd5ddd1cdd4, .force 37 53 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x8400000022020000, .force 15 10 (.force 13 14 (.force 1 9 (.force 41 61 (.fork 37 45 53)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200281021_b000800040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200281021_d000800040008,
     True.intro⟩

public theorem win_281021_9000a00000008 : Winning 28 0x281021 0x9000a00000008 :=
  nodePacked 18 1 false
    [(0x7ff0bbf0ddd0efd6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022030000, .force 4 8 (.force 7 6 (.force 15 10 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [32, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_9000b00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_9000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_b000a00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1021_d000a00000008,
     True.intro⟩

public theorem win_281021_b000800000008 : Winning 28 0x281021 0xb000800000008 :=
  nodePacked 50 1 false
    [(0x7770ffb5fbd30ac6, .force 4 8 (.force 38 55 (.force 14 26 (.fork 15 10 13)))),
    (0x80004000000110, .force 15 10 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))),
    (0x880000000400e400, .force 4 8 (.force 7 6 (.force 55 38 (.force 23 39 (.force 27 31 (.force 22 20 (.fork 37 52 53)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216001020_20222000200002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216001020_2020222000200000,
     True.intro⟩

public theorem win_281021_d000800000008 : Winning 28 0x281021 0xd000800000008 :=
  nodePacked 49 1 false
    [(0x7fd0bbd5ddd1cfd6, .force 63 42 (.force 37 53 (.force 25 13 (.fork 29 17 46)))),
    (0x20002000002000, .force 63 42 (.force 29 46 (.force 25 17 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 15 10 47))))))),
    (0x8000440022020000, .force 15 10 (.force 13 14 (.force 1 9 (.force 53 37 (.fork 61 41 57)))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200600211_202222002000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200600211_200222002002000,
     True.intro⟩

public theorem win_281041_72400000 : Winning 28 0x281041 0x72400000 :=
  nodePacked 31 1 false
    [(0xfffefffc0090edb6, .force 16 26 (.force 18 17 (.force 48 32 (.fork 3 9 33)))),
    (0x1000209030208, .force 63 42 (.force 15 47 (.force 10 5 (.fork 14 2 13)))),
    (0x100040000, .force 26 16 (.force 3 9 (.force 23 27 (.fork 63 42 43))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2099020_8ce00000,
     True.intro⟩

public theorem win_281041_b2400000 : Winning 28 0x281041 0xb2400000 :=
  nodePacked 30 1 false
    [(0xeffffdff0d970082, .force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13))))),
    (0x2000000020c, .force 4 8 (.force 5 7 (.force 38 55 (.force 42 63 (.force 46 34 (.force 14 62 (.fork 15 10 13))))))),
    (0x100000000000ed30, .force 3 9 (.force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288003_8088800000008 : Winning 28 0x288003 0x8088800000008 :=
  nodePacked 47 2 false
    [(0x7ff773777fd77ff4, .fork 63 31 42),
    (0x40080000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104088801_9000e00000008,
     True.intro⟩

public theorem win_288003_8808800000008 : Winning 28 0x288003 0x8808800000008 :=
  nodePacked 43 2 false
    [(0x5ff77077ffd77ff4, .force 41 61 (.fork 42 40 63)),
    (0x2000030000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x8000040000000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 41 61 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288003_8000000088800008 : Winning 28 0x288003 0x8000000088800008 :=
  nodePacked 43 2 false
    [(0xfded0dd07437bd4, .force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x1000000000420, .force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))))),
    (0x5000270270140000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x20002000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 41 61 (.force 42 40 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))),
    (0x2000000000000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 16 18 (.fork 48 26 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_800c00024 : Winning 28 0x288009 0x800c00024 :=
  nodePacked 26 1 false
    [(0xbffefbf47b107fd2, .force 16 31 (.force 18 17 (.fork 48 32 33))),
    (0x4001000080070000, .force 42 63 (.force 58 10 (.force 11 7 (.force 56 41 (.force 59 57 (.force 27 43 (.fork 25 8 24))))))),
    (0x100000000, .force 16 31 (.force 18 17 (.fork 48 33 37))),
    (0x200000000, .force 16 31 (.force 18 17 (.fork 48 32 37)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2411009_4100220210,
     True.intro⟩

public theorem win_288009_4084004002 : Winning 28 0x288009 0x4084004002 :=
  nodePacked 50 2 false
    [(0xfff0edb07bd03ff4, .force 51 35 (.force 48 49 (.force 18 33 (.fork 17 16 34)))),
    (0x3120300070000, .force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 51 35 55))))),
    (0x8000c00000000, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_4084014000 : Winning 28 0x288009 0x4084014000 :=
  nodePacked 50 1 false
    [(0x440460006, .force 11 7 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 63 23 42))))),
    (0xfff3ffb33b903ff0, .force 2 1 (.force 34 18 (.fork 51 17 35))),
    (0x8000800000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_4800400042 : Winning 28 0x288009 0x4800400042 :=
  nodePacked 54 2 false
    [(0x4000c98408800004, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x3fbf203377177fb0, .force 63 42 (.force 23 43 (.fork 31 27 47))),
    (0x8000000080000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 17 33))))),
    (0x40000000000, .force 7 11 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 43 47)))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_8021000000810001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_421000000810001,
     True.intro⟩

public theorem win_288009_4800400050 : Winning 28 0x288009 0x4800400050 :=
  nodePacked 54 1 false
    [(0x37bf203377177722, .force 7 11 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x4, .force 7 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0xc800c98088800880, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 17 32))))),
    (0x400000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 42 43)))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 43 47))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_8021000000050001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_421000000050001,
     True.intro⟩

public theorem win_288009_4800500040 : Winning 28 0x288009 0x4800500040 :=
  nodePacked 54 1 false
    [(0x3fbf203377077fb2, .force 63 42 (.force 23 43 (.fork 31 27 47))),
    (0x4000c98408800004, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x8000000080000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 17 32))))),
    (0x40000000000, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_8021000000010005,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_421000000010005,
     True.intro⟩

public theorem win_288009_4800c00040 : Winning 28 0x288009 0x4800c00040 :=
  nodePacked 54 1 false
    [(0xfb9ae990fb103b92, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 17 32))))),
    (0x2400000004, .force 7 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 18 17 (.fork 48 32 33))))))),
    (0x20000000000020, .force 63 42 (.force 31 47 (.force 16 26 (.force 18 17 (.fork 48 32 33))))),
    (0x405000200064400, .force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.fork 1 2 61)))))),
    (0x4010000, .force 7 11 (.force 5 10 (.force 53 37 (.force 55 52 (.force 63 42 (.force 58 48 (.force 51 59 (.force 60 57 (.fork 62 50 61))))))))),
    (0x100000000, .force 7 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 18 17 (.fork 48 33 37))))))),
    (0x40000000000, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 56 (.fork 1 2 61)))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_8021000000010003,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_421000000010003,
     True.intro⟩

public theorem win_288009_8800c00020 : Winning 28 0x288009 0x8800c00020 :=
  nodePacked 4 1 false
    [(0x7f773333fd156046, .force 7 11 (.force 42 63 (.force 12 8 (.force 38 55 (.force 51 25 (.fork 34 17 46)))))),
    (0x80, .force 55 38 (.force 12 8 (.force 6 9 (.force 63 42 (.force 46 29 (.force 14 13 (.force 1 2 (.force 62 30 (.fork 61 41 60))))))))),
    (0x8008400402021700, .force 1 2 (.force 11 7 (.force 55 38 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x4000000800, .force 12 8 (.force 14 13 (.force 63 42 (.force 46 29 (.force 1 2 (.force 62 30 (.fork 61 41 60))))))),
    (0x40000000000, .force 7 11 (.force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61))))))),
    (0x80000000000000, .force 7 11 (.force 1 2 (.force 12 8 (.force 13 14 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288019_88800c00020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288019_808800c00020,
     True.intro⟩

public theorem win_288009_24000400042 : Winning 28 0x288009 0x24000400042 :=
  nodePacked 54 2 false
    [(0x4008c88402801004, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x3fb731337d176fb0, .force 35 51 (.force 63 42 (.force 43 23 (.fork 47 31 39)))),
    (0x8000040080000000, .force 7 11 (.force 5 10 (.force 53 37 (.force 55 52 (.force 39 23 (.fork 51 27 35))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_8021000000810001,
     True.intro⟩

public theorem win_288009_24800400002 : Winning 28 0x288009 0x24800400002 :=
  nodePacked 44 2 false
    [(0xc000c98088800004, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 17 32))))),
    (0x3fbf201277177fb0, .force 63 42 (.force 31 47 (.fork 23 27 43))),
    (0x500000000, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 42 43))))))),
    (0x2000000000, .force 10 5 (.force 7 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 18 17 (.fork 48 32 33))))))),
    (0x40000000000, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 43 47)))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180409008_842004000480,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180409008_400842004000080,
     True.intro⟩

public theorem win_288009_24810000002 : Winning 28 0x288009 0x24810000002 :=
  nodePacked 44 2 false
    [(0x7fff201267577ff4, .force 63 42 (.force 31 47 (.fork 23 27 43))),
    (0x8000c98088800000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 17 33))))),
    (0x500000000, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 42 43))))))),
    (0x2000000000, .force 10 5 (.force 11 7 (.force 42 63 (.force 26 58 (.force 16 31 (.force 18 17 (.fork 48 32 33))))))),
    (0x40000000000, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 23 27 (.fork 63 43 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_40800c00020 : Winning 28 0x288009 0x40800c00020 :=
  nodePacked 26 1 false
    [(0xbffefbd67b167fd2, .force 16 31 (.fork 48 32 37)),
    (0x1000180010000, .force 11 7 (.force 41 56 (.fork 1 2 61))),
    (0x4000002000000000, .force 2 1 (.force 16 31 (.force 18 17 (.fork 48 32 33))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2411009_4100220210,
     True.intro⟩

public theorem win_288009_104800400002 : Winning 28 0x288009 0x104800400002 :=
  nodePacked 41 2 false
    [(0xc000cc8488800004, .force 5 10 (.force 37 53 (.force 11 7 (.fork 26 48 56)))),
    (0x3fbf213377177fb0, .force 63 42 (.force 23 43 (.fork 31 27 47)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002a08001_b000010000100020,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002a08001_d000010000100020,
     True.intro⟩

public theorem win_288009_120800400002 : Winning 28 0x288009 0x120800400002 :=
  nodePacked 38 2 false
    [(0xff7fedb7ff977304, .force 5 10 (.force 4 55 (.fork 7 6 11))),
    (0x80000000000cf0, .force 63 42 (.force 31 47 (.fork 23 27 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_120810000002 : Winning 28 0x288009 0x120810000002 :=
  nodePacked 38 2 false
    [(0xef7fedb7efd76304, .force 5 10 (.force 4 55 (.fork 7 6 11))),
    (0x80000000000cf0, .force 63 42 (.force 31 47 (.fork 23 27 43)))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000411009_840180008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000411009_8000840180000004,
     True.intro⟩

public theorem win_288009_4004084000002 : Winning 28 0x288009 0x4004084000002 :=
  nodePacked 14 2 false
    [(0x400043664, .force 7 11 (.force 51 35 (.force 39 27 (.force 23 55 (.fork 63 42 43))))),
    (0xfffbffbb7bd30990, .force 10 5 (.force 6 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_4004084010000 : Winning 28 0x288009 0x4004084010000 :=
  nodePacked 14 1 false
    [(0x466, .force 7 11 (.force 51 35 (.force 39 27 (.force 23 55 (.fork 63 42 43))))),
    (0xfffbffbf7bd63b90, .force 2 1 (.fork 10 5 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_8000002401010 : Winning 28 0x288009 0x8000002401010 :=
  nodePacked 38 1 false
    [(0x37f770bf75176ee2, .force 63 42 (.force 23 43 (.fork 31 27 47))),
    (0xc8008b0080800104, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 17 32))))),
    (0x40008000000, .force 2 1 (.force 7 11 (.force 10 5 (.force 14 6 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_8000004c40000 : Winning 28 0x288009 0x8000004c40000 :=
  nodePacked 30 1 false
    [(0x4000000000806, .force 10 5 (.force 60 45 (.force 63 42 (.force 62 61 (.force 31 47 (.force 29 28 (.fork 46 12 14))))))),
    (0xef3d9d9bb1377f0, .force 1 2 (.force 60 45 (.force 61 41 (.fork 63 42 62)))),
    (0xf100262600000000, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_8000044c00000 : Winning 28 0x288009 0x8000044c00000 :=
  nodePacked 18 1 false
    [(0xfff6fffcbb107ff6, .force 16 17 (.fork 48 32 33)),
    (0x1000300030000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288009_8004000400050 : Winning 28 0x288009 0x8004000400050 :=
  nodePacked 54 1 false
    [(0x37b730bb75176722, .force 7 11 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x4, .force 7 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0xc800cb0488800880, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 17 32))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 23 27 43))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_1002004050001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102600028_1002000058001,
     True.intro⟩

public theorem win_288009_8004000401010 : Winning 28 0x288009 0x8004000401010 :=
  nodePacked 25 1 false
    [(0x6200060000006626, .force 17 29 (.force 16 18 (.force 48 32 (.fork 26 31 37)))),
    (0x9db7f9bffd970980, .force 1 2 (.force 5 10 (.force 9 13 (.fork 41 57 61))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2288009_8004000401050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2288009_48004000401010,
     True.intro⟩

end TicTacToe.Qubic
