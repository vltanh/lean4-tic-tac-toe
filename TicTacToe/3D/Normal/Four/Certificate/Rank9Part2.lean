module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_304230209_12e2080000042 : Winning 24 0x304230209 0x12e2080000042 :=
  nodePacked 40 2 false
    [(0xfff6d0d07bdcfdb4, .fork 34 35 51),
    (0x8000c00000000, .force 18 19 (.force 22 30 (.fork 20 23 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_304440069_1872040000404 : Winning 24 0x304440069 0x1872040000404 :=
  nodePacked 43 1 false
    [(0xfffe70dcbbbbe802, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 23 63 (.force 21 20 (.force 31 16 (.force 19 27 (.fork 35 34 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_304440069_18e2040000404 : Winning 24 0x304440069 0x18e2040000404 :=
  nodePacked 40 1 false
    [(0xfffe7054bbbbe802, .force 4 7 (.fork 12 8 9)),
    (0x8000001390, .force 35 34 (.force 60 20 (.force 51 19 (.fork 54 38 57))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1507001221_1d46008000500,
     True.intro⟩

public theorem win_306001829_872000040700 : Winning 24 0x306001829 0x872000040700 :=
  nodePacked 43 1 false
    [(0xfffe70ccf0fae0d6, .force 24 27 (.fork 48 16 36)),
    (0x1001008010000, .force 34 35 (.fork 51 17 38))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_60001a8219_8412e000e0,
     True.intro⟩

public theorem win_306001829_8e2000040700 : Winning 24 0x306001829 0x8e2000040700 :=
  nodePacked 40 1 false
    [(0xfffe6044f0fbe0d6, .force 24 27 (.fork 36 44 48)),
    (0x1109009000000, .force 35 34 (.fork 51 19 38))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1504405029_d46001000444,
     True.intro⟩

public theorem win_307680004_1010018150009 : Winning 24 0x307680004 0x1010018150009 :=
  nodePacked 60 1 false
    [(0x2802020022002, .force 34 35 (.force 42 62 (.force 38 46 (.force 6 54 (.fork 14 10 50))))),
    (0xaffc7adcc080dff0, .force 42 62 (.force 37 47 (.force 49 13 (.fork 17 1 29)))),
    (0x4000040000000000, .force 17 29 (.force 35 34 (.force 1 49 (.force 41 61 (.force 57 9 (.force 51 54 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_307680004_1001000018150009 : Winning 24 0x307680004 0x1001000018150009 :=
  nodePacked 40 1 false
    [(0x6eeeafce082eef2, .force 42 62 (.fork 8 56 59)),
    (0xe000040000001100, .force 44 36 (.force 35 34 (.force 38 41 (.force 6 54 (.fork 14 10 50))))),
    (0x810000000000000, .force 56 8 (.force 42 62 (.fork 41 11 43)))]
    [44, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1516640100_90008410b1001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1516640100_d0000410b1001,
     True.intro⟩

public theorem win_316620800_10000200d800b : Winning 24 0x316620800 0x10000200d800b :=
  nodePacked 2 4 false
    [(0xb3f6fbf4c99070d0, .force 42 62 (.force 8 59 (.fork 10 9 58))),
    (0x4c08040000000300, .force 35 34 (.force 41 56 (.force 38 44 (.force 6 54 (.fork 14 10 50)))))]
    [5, 10, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620804_10000200d802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620804_10000200d840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620804_10008200d800b,
     True.intro⟩

public theorem win_316620800_10000200d8029 : Winning 24 0x316620800 0x10000200d8029 :=
  nodePacked 10 1 false
    [(0xdef0fdf4c99073d4, .force 1 49 (.fork 41 56 61)),
    (0x2106020000000000, .force 42 58 (.fork 8 9 59)),
    (0x8000000000000, .force 35 34 (.force 41 56 (.fork 1 49 61)))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620c00_10000200d802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620c00_10008200d8029,
     True.intro⟩

public theorem win_316620800_10000200d8409 : Winning 24 0x316620800 0x10000200d8409 :=
  nodePacked 5 1 false
    [(0xdef0fdf4c99073d4, .force 1 49 (.fork 41 56 61)),
    (0x2104020000000000, .force 37 53 (.fork 49 1 13)),
    (0xa000000000000, .force 35 34 (.force 37 53 (.fork 41 45 56)))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620820_10000200d840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620820_10008200d8409,
     True.intro⟩

public theorem win_316620800_10008200d8009 : Winning 24 0x316620800 0x10008200d8009 :=
  nodePacked 51 1 false
    [(0xdef4fdf4c99073d4, .force 1 49 (.fork 41 56 61)),
    (0x2102020000000000, .force 23 20 (.force 27 24 (.force 59 43 (.force 55 63 (.fork 38 4 12)))))]
    [1, 5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000c86640100_80001400b100d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000c86640100_80001400b1049,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000c86640100_80001400b1209,
     True.intro⟩

public theorem win_386620800_10000200d800b : Winning 24 0x386620800 0x10000200d800b :=
  nodePacked 2 4 false
    [(0xb3f6fbf4599070d0, .force 42 62 (.force 8 59 (.fork 10 9 58))),
    (0x4c08040000000300, .force 35 34 (.force 41 56 (.force 38 44 (.force 6 54 (.fork 14 10 50)))))]
    [5, 10, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620804_10000200d802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620804_10000200d840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620804_10008200d800b,
     True.intro⟩

public theorem win_386620800_10000200d8029 : Winning 24 0x386620800 0x10000200d8029 :=
  nodePacked 10 1 false
    [(0xdef0fdf4599073d4, .force 1 49 (.fork 41 56 61)),
    (0x2106020000000000, .force 42 58 (.fork 8 9 59)),
    (0x8000000000000, .force 35 34 (.force 41 56 (.fork 1 49 61)))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620c00_10000200d802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620c00_10008200d8029,
     True.intro⟩

public theorem win_386620800_10000200d8409 : Winning 24 0x386620800 0x10000200d8409 :=
  nodePacked 5 1 false
    [(0xdef0fdf4599073d4, .force 1 49 (.fork 41 56 61)),
    (0x2104020000000000, .force 37 53 (.fork 49 1 13)),
    (0xa000000000000, .force 35 34 (.force 37 53 (.fork 41 45 56)))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620820_10000200d840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620820_10008200d8409,
     True.intro⟩

public theorem win_386620800_10008200d8009 : Winning 24 0x386620800 0x10008200d8009 :=
  nodePacked 51 1 false
    [(0xdef4fdf4599073d4, .force 1 49 (.fork 41 56 61)),
    (0x2102020000000000, .force 20 23 (.force 24 27 (.force 38 12 (.force 6 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))))]
    [1, 5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000c16640100_80001400b100d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000c16640100_80001400b1049,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000c16640100_80001400b1209,
     True.intro⟩

public theorem win_387600004_1000018170009 : Winning 24 0x387600004 0x1000018170009 :=
  nodePacked 19 1 false
    [(0xabbabab02080bbb2, .force 34 35 (.force 42 62 (.force 38 46 (.force 6 54 (.fork 10 14 58))))),
    (0x444004840004440, .force 42 62 (.force 8 59 (.force 37 47 (.force 41 45 (.fork 40 43 56))))),
    (0x400000000000, .force 42 62 (.force 8 59 (.force 37 47 (.force 40 56 (.fork 41 43 45)))))]
    [34, 40, 42, 60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_387680004_1000418170009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_387680004_1010018170009,
     moveForcesPacked 34 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_787680004_1040818170009),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_387680004_1001000018170009,
     moveForcesPacked 34 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_787680004_4001000818170009),
     True.intro⟩

public theorem win_387600004_1010018150009 : Winning 24 0x387600004 0x1010018150009 :=
  nodePacked 60 1 false
    [(0x2802020002002, .force 34 35 (.force 42 62 (.force 38 46 (.force 54 6 (.fork 51 12 57))))),
    (0xaffc7adc4088dff0, .force 17 29 (.force 42 62 (.force 37 47 (.fork 49 1 13)))),
    (0x4000040000000000, .force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 51 54 (.force 35 34 (.fork 38 12 44)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1008816620800_80002288d8008,
     True.intro⟩

public theorem win_387600004_1001000018150009 : Winning 24 0x387600004 0x1001000018150009 :=
  nodePacked 40 1 false
    [(0x6eeeafc4088eef2, .force 17 29 (.force 42 62 (.fork 8 56 59))),
    (0xe000040000001100, .force 44 36 (.force 35 34 (.force 38 41 (.force 6 54 (.fork 14 10 50))))),
    (0x810000020000000, .force 56 8 (.force 42 62 (.fork 41 11 43)))]
    [17, 44, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1586640100_90000411b1001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1586640100_90008410b1001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1586640100_d0000410b1001,
     True.intro⟩

public theorem win_50428010d_800040282460002 : Winning 24 0x50428010d 0x800040282460002 :=
  nodePacked 49 4 false
    [(0xf7f0fbf07990fef0, .force 51 35 (.fork 48 16 50)),
    (0xd000800010000, .force 12 4 (.force 9 6 (.force 11 10 (.force 56 41 (.force 40 24 (.force 44 36 (.fork 60 20 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504311021_1447080000410 : Winning 24 0x504311021 0x1447080000410 :=
  nodePacked 39 1 false
    [(0xeffeaa0a6aceebce, .force 28 24 (.fork 60 40 44)),
    (0x1000110011000000, .force 17 51 (.force 22 23 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504311021_144e080000410 : Winning 24 0x504311021 0x144e080000410 :=
  nodePacked 36 1 false
    [(0xeffeaa0a7bceebce, .fork 40 44 60),
    (0x1000110000000000, .force 17 51 (.force 24 28 (.fork 25 27 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504311041_1447080000210 : Winning 24 0x504311041 0x1447080000210 :=
  nodePacked 39 1 false
    [(0xeffeaa0a6aceedae, .force 28 24 (.fork 60 40 44)),
    (0x1000110011000000, .force 17 51 (.force 22 23 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504311041_144d080000210 : Winning 24 0x504311041 0x144d080000210 :=
  nodePacked 37 1 false
    [(0xeffeaa0a6aceedae, .force 28 24 (.fork 60 40 44)),
    (0x1000110011000000, .force 17 51 (.force 18 19 (.fork 22 23 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504311041_144e080000210 : Winning 24 0x504311041 0x144e080000210 :=
  nodePacked 36 1 false
    [(0xeffeaa0a7bceedae, .fork 40 44 60),
    (0x1000110000000000, .force 24 28 (.force 25 27 (.fork 17 29 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_516640008_90000400b1011 : Winning 24 0x516640008 0x90000400b1011 :=
  nodePacked 8 1 false
    [(0x7772bbaaa890aee2, .force 50 2 (.force 42 59 (.fork 38 14 46))),
    (0x8880445000004004, .force 24 27 (.force 56 40 (.fork 41 11 60)))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_516640108_90000410b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_516640108_d0000400b1011,
     True.intro⟩

public theorem win_516640008_90000400b1101 : Winning 24 0x516640008 0x90000400b1101 :=
  nodePacked 4 1 false
    [(0xff72ffaaa890aee2, .force 50 2 (.fork 38 14 55)),
    (0x80005000004004, .force 24 27 (.force 33 35 (.force 41 60 (.force 57 9 (.force 61 1 (.force 49 53 (.fork 37 13 45)))))))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_516640018_90000410b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_516640018_d0000400b1101,
     True.intro⟩

public theorem win_516640008_90000410b1001 : Winning 24 0x516640008 0x90000410b1001 :=
  nodePacked 36 1 false
    [(0x1102130a00100002, .force 50 2 (.force 38 14 (.force 37 39 (.fork 42 46 47)))),
    (0xeef0eca0a880eee4, .force 35 33 (.force 44 40 (.fork 41 38 60))),
    (0x4000000000, .force 40 44 (.force 41 60 (.force 42 43 (.fork 2 50 62))))]
    [4, 8, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1516640008_90000410b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1516640008_90000410b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1516640008_d0000410b1001,
     True.intro⟩

public theorem win_516640008_d0000400b1001 : Winning 24 0x516640008 0xd0000400b1001 :=
  nodePacked 49 1 false
    [(0xeff0ddc0a8900ee6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x3a00006000, .force 24 27 (.force 41 60 (.force 57 9 (.fork 61 1 53)))),
    (0x8000, .force 33 35 (.force 41 60 (.force 45 37 (.force 57 9 (.fork 61 1 53))))),
    (0x1000220000000000, .force 35 33 (.force 37 13 (.force 47 42 (.force 43 39 (.fork 23 20 63)))))]
    [4, 8, 24] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000c86640002_88080000400b000d,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000c86640002_80880000400b000d,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000c86640002_80080000408b000d,
     True.intro⟩

public theorem win_516640008_d0200400b0001 : Winning 24 0x516640008 0xd0200400b0001 :=
  nodePacked 49 1 false
    [(0x6ff07050a900dff6, .force 23 20 (.force 35 33 (.force 37 13 (.force 47 42 (.fork 43 39 63))))),
    (0x2000, .force 23 20 (.force 35 33 (.force 43 63 (.force 47 39 (.force 27 24 (.force 59 11 (.fork 42 8 37))))))),
    (0x9000088a00900000, .force 27 24 (.force 37 13 (.force 53 5 (.force 57 61 (.force 42 47 (.force 59 8 (.fork 58 10 56))))))),
    (0x850000000000, .force 27 24 (.force 20 23 (.force 37 13 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))))]
    [37] (by decide +kernel)
    ⟨moveForcesPacked 33 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000e86640002_80221400b000d),
     True.intro⟩

public theorem win_516640008_d8000400b0001 : Winning 24 0x516640008 0xd8000400b0001 :=
  nodePacked 49 1 false
    [(0xeff05550a990dff6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x8aa00002000, .force 41 60 (.force 57 9 (.fork 61 1 53))),
    (0x1000220000000000, .force 20 23 (.force 35 33 (.force 37 13 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_516640100_10400410b1001 : Winning 24 0x516640100 0x10400410b1001 :=
  nodePacked 36 1 false
    [(0xee0afb2a2000ae6a, .force 20 23 (.force 4 52 (.force 38 55 (.fork 50 2 14)))),
    (0x4004000004004, .force 20 23 (.force 33 35 (.force 52 4 (.force 37 7 (.force 41 45 (.force 9 57 (.fork 11 10 56))))))),
    (0x11f0008088900090, .force 35 33 (.force 50 2 (.force 38 14 (.fork 44 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_516640100_90000410b1001 : Winning 24 0x516640100 0x90000410b1001 :=
  nodePacked 36 1 false
    [(0x3770fbe2a890eef2, .force 42 59 (.fork 2 50 62)),
    (0x888004000000000c, .force 35 33 (.force 44 40 (.force 41 38 (.force 9 57 (.fork 11 10 56))))),
    (0x4002000000000000, .force 50 2 (.force 42 59 (.fork 38 14 46)))]
    [35, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1516640100_90008410b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1516640100_d0000410b1001,
     True.intro⟩

public theorem win_516640100_90008400b1001 : Winning 24 0x516640100 0x90008400b1001 :=
  nodePacked 3 1 false
    [(0x7772bba2a890aef2, .force 50 2 (.force 42 59 (.fork 38 14 46))),
    (0x8880445000004004, .force 24 27 (.force 56 40 (.fork 41 11 60)))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_516640108_90008410b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_516640108_d0008400b1001,
     True.intro⟩

public theorem win_516640100_d0000400b1001 : Winning 24 0x516640100 0xd0000400b1001 :=
  nodePacked 49 1 false
    [(0x77707bc0a890cefe, .force 35 33 (.force 42 59 (.fork 37 13 47))),
    (0x8080843200002000, .force 24 27 (.force 56 40 (.force 41 11 (.force 61 1 (.fork 57 9 53))))),
    (0x800000000000000, .force 24 27 (.force 56 40 (.force 37 13 (.force 52 7 (.force 42 47 (.force 10 58 (.fork 11 9 41)))))))]
    [24, 35] (by decide +kernel)
    ⟨transportedSparse sym137 (by decide +kernel) (by decide +kernel) win_6101702180_11001000819031,
     transportedSparse sym137 (by decide +kernel) (by decide +kernel) win_6101702180_111001000819011,
     True.intro⟩

public theorem win_586640100_90000410b1001 : Winning 24 0x586640100 0x90000410b1001 :=
  nodePacked 36 1 false
    [(0x3770fbe23800eef2, .force 20 23 (.force 42 59 (.fork 2 50 62))),
    (0x888004000000000c, .force 35 33 (.force 44 40 (.force 41 38 (.force 9 57 (.fork 11 10 56))))),
    (0x4002000000800000, .force 50 2 (.force 42 59 (.fork 38 14 46)))]
    [20, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1586640100_90000411b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1586640100_90008410b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1586640100_d0000410b1001,
     True.intro⟩

public theorem win_586640100_90008400b1001 : Winning 24 0x586640100 0x90008400b1001 :=
  nodePacked 3 1 false
    [(0x7772bba23890aef2, .force 50 2 (.force 42 59 (.fork 38 14 46))),
    (0x8880445000004004, .force 24 27 (.force 56 40 (.fork 41 11 60)))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_586640108_90008410b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_586640108_d0008400b1001,
     True.intro⟩

public theorem win_586640100_d0000400b1001 : Winning 24 0x586640100 0xd0000400b1001 :=
  nodePacked 49 1 false
    [(0x77707bc03890cefe, .force 35 33 (.force 42 59 (.fork 37 13 47))),
    (0x8080843200002000, .force 24 27 (.force 56 40 (.force 41 11 (.force 57 9 (.fork 61 1 53))))),
    (0x800000000000000, .force 20 23 (.force 24 27 (.force 35 33 (.force 37 13 (.force 40 56 (.force 36 44 (.fork 52 4 7)))))))]
    [24, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000586640100_d0000410b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000586640100_d0008400b1001,
     True.intro⟩

public theorem win_60240401b_84024004240804 : Winning 24 0x60240401b 0x84024004240804 :=
  nodePacked 56 5 false
    [(0xfe73fdb06992b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [16, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020181_8100420024d0004,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020181_48100420024d0000,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020181_8120420024d0000,
     True.intro⟩

public theorem win_60240401b_84024004250004 : Winning 24 0x60240401b 0x84024004250004 :=
  nodePacked 31 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0x2000000020000, .force 19 28 (.fork 35 32 51)),
    (0x8100000000000, .force 35 32 (.force 12 8 (.force 9 6 (.fork 13 5 15))))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420208d_120420024a0102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420208d_120421024a0002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420208d_8120420024a0002,
     True.intro⟩

public theorem win_60240401b_84024084240004 : Winning 24 0x60240401b 0x84024084240004 :=
  nodePacked 16 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 12 8 (.force 9 6 (.fork 13 5 15))))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024084240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024884240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_184024084240004,
     True.intro⟩

public theorem win_60240401b_84024804240004 : Winning 24 0x60240401b 0x84024804240004 :=
  nodePacked 44 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 12 8 (.fork 28 19 60))]
    [11, 16, 31, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802401813_2100124005204100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802401813_2100124005210100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802401813_2100124085200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802401813_2104124005200100,
     True.intro⟩

public theorem win_60240401b_184024004240004 : Winning 24 0x60240401b 0x184024004240004 :=
  nodePacked 11 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 12 8 (.fork 15 7 13)))]
    [16, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240481b_184024004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240481b_184024084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240481b_184024804240004,
     True.intro⟩

public theorem win_60240480b_104024004240014 : Winning 24 0x60240480b 0x104024004240014 :=
  nodePacked 55 5 false
    [(0xfe73fdb06992b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [16, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1014101282005_4012042012510000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1014101282005_4002042012510080,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1014101282005_4002042012510100,
     True.intro⟩

public theorem win_60240480b_104024004250004 : Winning 24 0x60240480b 0x104024004250004 :=
  nodePacked 31 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0x2000000020000, .force 19 28 (.fork 35 32 51)),
    (0x8100000000000, .force 35 32 (.force 15 7 (.force 5 10 (.fork 13 9 12))))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420210d_8020420024a0082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420210d_8020421024a0002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420210d_8120420024a0002,
     True.intro⟩

public theorem win_60240480b_104024084240004 : Winning 24 0x60240480b 0x104024084240004 :=
  nodePacked 16 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 15 7 (.force 5 10 (.fork 13 9 12))))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024084240014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024884240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024084240004,
     True.intro⟩

public theorem win_60240480b_104024804240004 : Winning 24 0x60240480b 0x104024804240004 :=
  nodePacked 44 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 15 7 (.force 12 13 (.fork 28 19 60)))]
    [4, 16, 31, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802405811_104124005200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802405811_104124005210100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802405811_104124085200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802405811_2104124005200100,
     True.intro⟩

public theorem win_60240480b_184024004240004 : Winning 24 0x60240480b 0x184024004240004 :=
  nodePacked 4 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 12 8 (.fork 15 7 13)))]
    [16, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240481b_184024004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240481b_184024084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240481b_184024804240004,
     True.intro⟩

public theorem win_60241080b_104020004264004 : Winning 24 0x60241080b 0x104020004264004 :=
  nodePacked 38 4 false
    [(0xfefafdb0f998b3b0, .fork 32 35 48),
    (0x1000900000400, .force 6 54 (.fork 12 9 51))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_260428010d_802040002462022,
     True.intro⟩

public theorem win_60241080b_1040200042c4004 : Winning 24 0x60241080b 0x1040200042c4004 :=
  nodePacked 38 4 false
    [(0xfefafdb0f992b3b0, .fork 32 35 48),
    (0x1000900000400, .force 6 54 (.fork 51 12 17))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_260428010d_802040002432022,
     True.intro⟩

public theorem win_60241080b_104020014244004 : Winning 24 0x60241080b 0x104020014244004 :=
  nodePacked 38 4 false
    [(0xfefafdb0e99ab3b0, .fork 32 35 48),
    (0x1000900000400, .force 6 54 (.fork 12 9 51))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_260428010d_802040082422022,
     True.intro⟩

public theorem win_60241080b_104020084244004 : Winning 24 0x60241080b 0x104020084244004 :=
  nodePacked 38 4 false
    [(0xfef3fdb97998a3b0, .fork 51 12 17),
    (0x8000000021400, .force 6 54 (.fork 32 35 48))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_260428010d_802040012422022,
     True.intro⟩

public theorem win_60241080b_104024004260004 : Winning 24 0x60241080b 0x104024004260004 :=
  nodePacked 14 4 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024004260014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024804260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024004260004,
     True.intro⟩

public theorem win_60241080b_1040240042c0004 : Winning 24 0x60241080b 0x1040240042c0004 :=
  nodePacked 14 4 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.force 5 10 (.fork 13 9 12)))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_1040240042c0014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_1040248042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_1840240042c0004,
     True.intro⟩

public theorem win_60241080b_104024014240004 : Winning 24 0x60241080b 0x104024014240004 :=
  nodePacked 14 4 false
    [(0xfe71fdb0e998b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.force 5 10 (.fork 13 9 12)))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024014240014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024814240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024014240004,
     True.intro⟩

public theorem win_60241080b_104024084240004 : Winning 24 0x60241080b 0x104024084240004 :=
  nodePacked 14 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 15 7 (.force 5 10 (.fork 13 9 12))))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024084240014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024884240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024084240004,
     True.intro⟩

public theorem win_60241400b_4024004260014 : Winning 24 0x60241400b 0x4024004260014 :=
  nodePacked 55 5 false
    [(0xfe7aedb0f998b7e0, .fork 32 35 48),
    (0x1100000000000, .force 35 32 (.fork 19 28 51))]
    [11, 32, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1048000008898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1008000028898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1008000048898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1208000008898021,
     True.intro⟩

public theorem win_60241400b_4024004260804 : Winning 24 0x60241400b 0x4024004260804 :=
  nodePacked 56 4 false
    [(0xfe7aedb0f998b7e0, .fork 32 35 48),
    (0x1100000000000, .force 35 32 (.fork 19 28 51))]
    [4, 32, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1048000010078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1008000010878401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1008000018078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1208000010078401,
     True.intro⟩

public theorem win_60241400b_40240042c0014 : Winning 24 0x60241400b 0x40240042c0014 :=
  nodePacked 55 5 false
    [(0xfe7aedb0f992b7e0, .fork 32 35 48),
    (0x1000100000000, .fork 17 49 51),
    (0x100000000000, .force 35 32 (.fork 17 49 51))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_10480000088c8021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_10080000488c8021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_12080000088c8021,
     True.intro⟩

public theorem win_60241400b_40240042c0804 : Winning 24 0x60241400b 0x40240042c0804 :=
  nodePacked 56 4 false
    [(0xfe7aedb0f992b7e0, .fork 32 35 48),
    (0x1000100000000, .fork 17 49 51),
    (0x100000000000, .force 35 32 (.fork 17 49 51))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1048000001078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1008000009078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1208000001078401,
     True.intro⟩

public theorem win_60241400b_4024014240014 : Winning 24 0x60241400b 0x4024014240014 :=
  nodePacked 55 5 false
    [(0xfe7aedb0e99ab7e0, .fork 32 35 48),
    (0x1000100000000, .fork 17 49 51),
    (0x100000000000, .force 35 32 (.fork 17 49 51))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1048000208888021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1008000248888021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1208000208888021,
     True.intro⟩

public theorem win_60241400b_4024014240804 : Winning 24 0x60241400b 0x4024014240804 :=
  nodePacked 56 4 false
    [(0xfe7aedb0e99ab7e0, .fork 32 35 48),
    (0x1000100000000, .fork 17 49 51),
    (0x100000000000, .force 35 32 (.fork 51 17 19))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1048001000078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1008001008078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1208001000078401,
     True.intro⟩

public theorem win_60241400b_4024084240014 : Winning 24 0x60241400b 0x4024084240014 :=
  nodePacked 55 5 false
    [(0xfe7aedb0799ab7e0, .fork 32 35 48),
    (0x1000100000000, .fork 17 49 51),
    (0x100000000000, .force 35 32 (.fork 17 49 51))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1048000408888021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1008000448888021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008090720408_1208000408888021,
     True.intro⟩

public theorem win_60241400b_4024084240804 : Winning 24 0x60241400b 0x4024084240804 :=
  nodePacked 56 4 false
    [(0xfe73fdb06992b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 49 17 (.force 13 37 (.force 15 12 (.fork 5 9 10))))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1048010000078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1008010008078401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10004c4581020_1208010000078401,
     True.intro⟩

public theorem win_60241400b_4024104260004 : Winning 24 0x60241400b 0x4024104260004 :=
  nodePacked 15 4 false
    [(0x620, .force 13 12 (.force 37 49 (.fork 7 11 52))),
    (0xfe7bedb0f99801c0, .force 13 12 (.fork 5 9 10)),
    (0x100000000003000, .force 11 7 (.force 10 5 (.force 8 9 (.force 59 42 (.force 43 27 (.force 63 23 (.force 47 31 (.force 19 28 (.fork 35 39 51)))))))))]
    [4, 11, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4024104260014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4024104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4024904260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4124104260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_84024104260004,
     True.intro⟩

end TicTacToe.Qubic
