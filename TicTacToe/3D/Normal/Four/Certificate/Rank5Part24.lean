module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_601021_b0002000000080 : Winning 28 0x601021 0xb0002000000080 :=
  nodePacked 54 1 false
    [(0x300002500000024a, .force 42 63 (.force 62 2 (.force 58 50 (.fork 10 15 26)))),
    (0x8000000004, .force 23 20 (.force 63 42 (.force 3 43 (.fork 6 9 38)))),
    (0xcf0ffd0fff1fed10, .force 6 38 (.force 3 9 (.force 1 2 (.fork 41 60 61))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104480009_8000e00020002,
     True.intro⟩

public theorem win_601021_d0002000000080 : Winning 28 0x601021 0xd0002000000080 :=
  nodePacked 53 1 false
    [(0x7707fb0bdd0dee4e, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8808045422120010, .force 15 10 (.force 13 14 (.force 1 9 (.force 41 61 (.fork 3 2 60))))),
    (0x8000000100, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100611001_1111001000100,
     True.intro⟩

public theorem win_601021_1000000044048000 : Winning 28 0x601021 0x1000000044048000 :=
  nodePacked 45 1 false
    [(0xefcfdfdfbb9b6e0e, .force 37 53 (.force 4 8 (.fork 7 6 52))),
    (0x300000000001d0, .force 63 42 (.force 29 46 (.force 13 61 (.force 1 9 (.force 3 2 (.fork 23 20 43))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001201_1020040440008,
     True.intro⟩

public theorem win_601021_1000020002000208 : Winning 28 0x601021 0x1000020002000208 :=
  nodePacked 57 1 false
    [(0xec0efddffd9fec06, .force 37 53 (.force 7 52 (.fork 4 6 8))),
    (0xc00000000001d0, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x131002000000000, .force 4 8 (.force 38 55 (.fork 6 7 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1000020800080008 : Winning 28 0x601021 0x1000020800080008 :=
  nodePacked 51 1 false
    [(0xed77fdb7fd97ecc6, .force 38 25 (.fork 4 8 55)),
    (0x280000002000310, .force 37 53 (.force 34 17 (.force 15 10 (.force 14 13 (.force 26 48 (.force 18 30 (.fork 50 2 38)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004200019_1000020040448000,
     True.intro⟩

public theorem win_601021_1000024800000008 : Winning 28 0x601021 0x1000024800000008 :=
  nodePacked 44 1 false
    [(0xefc7ed97ff97ee06, .force 4 8 (.force 7 6 (.fork 37 52 53))),
    (0x300020000001d0, .force 15 10 (.force 63 42 (.force 46 29 (.fork 47 31 45))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104400049_1842080008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104400049_8001842000008000,
     True.intro⟩

public theorem win_601021_1000070000000008 : Winning 28 0x601021 0x1000070000000008 :=
  nodePacked 43 1 false
    [(0xe63ff0bffc9fee06, .force 4 8 (.force 38 55 (.fork 6 7 54))),
    (0x80000000000190, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 30 18 28))))))),
    (0x940004003000040, .force 20 23 (.force 37 53 (.force 52 7 (.fork 4 8 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1000120800000008 : Winning 28 0x601021 0x1000120800000008 :=
  nodePacked 38 1 false
    [(0xef77edb7ff97eec6, .fork 4 8 55),
    (0x80000000080110, .force 51 25 (.force 34 17 (.fork 42 46 63)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000208019_1000220044400000,
     True.intro⟩

public theorem win_601021_1000124000000008 : Winning 28 0x601021 0x1000124000000008 :=
  nodePacked 35 1 false
    [(0xefcfed97ff9fee06, .force 4 8 (.force 7 6 (.fork 37 52 53))),
    (0x300020000001d0, .force 15 10 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1008020000080008 : Winning 28 0x601021 0x1008020000080008 :=
  nodePacked 35 1 false
    [(0xed37fd37ff07ee06, .force 4 8 (.force 7 6 (.force 23 20 (.fork 55 38 39)))),
    (0x8000c0009001d0, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100608048_8021040000010001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100608048_8401040000010001,
     True.intro⟩

public theorem win_601021_1008020800000008 : Winning 28 0x601021 0x1008020800000008 :=
  nodePacked 19 1 false
    [(0x6db7a9b7cd95efd6, .force 25 28 (.force 29 17 (.fork 63 42 46))),
    (0x8000440032020000, .force 4 8 (.force 6 7 (.fork 38 54 55)))]
    [38, 44, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_611201_1208024002000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_611201_248024002000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_611201_208124002000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_611201_208024802000000,
     True.intro⟩

public theorem win_601021_1048004000000040 : Winning 28 0x601021 0x1048004000000040 :=
  nodePacked 57 1 false
    [(0xed87ff8fff0fee0e, .force 20 23 (.force 4 8 (.force 52 36 (.fork 37 7 53)))),
    (0x30003000900190, .force 15 10 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1048020000000008 : Winning 28 0x601021 0x1048020000000008 :=
  nodePacked 57 1 false
    [(0xed37fd37ff07ee06, .force 23 20 (.force 4 8 (.force 7 6 (.fork 55 38 39)))),
    (0x8000c0009001d0, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_100688008_1842004000400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_100688008_401842004000000,
     True.intro⟩

public theorem win_601021_1200020000000208 : Winning 28 0x601021 0x1200020000000208 :=
  nodePacked 25 1 false
    [(0xedf7edb3dd9dedd6, .force 51 38 (.fork 17 29 34)),
    (0x104c20020000, .force 8 4 (.fork 42 59 63))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_611009_8024802080000,
     True.intro⟩

public theorem win_601021_1200020002000008 : Winning 28 0x601021 0x1200020002000008 :=
  nodePacked 9 1 false
    [(0xe402, .force 4 8 (.force 38 55 (.fork 6 7 54))),
    (0xedb7fdfffd9f09d4, .force 13 1 (.fork 15 10 14))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_1208020002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_1240020002000008,
     True.intro⟩

public theorem win_601021_1208020000000008 : Winning 28 0x601021 0x1208020000000008 :=
  nodePacked 54 1 false
    [(0xedb7fdb7fd97ec06, .force 4 8 (.fork 6 7 38)),
    (0x40000001d0, .force 42 63 (.force 62 2 (.force 58 50 (.fork 10 15 26))))]
    [9, 19, 25, 35] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104480009_8000842080200000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104480009_8000842000200020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104480009_8000842000208000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104480009_8020842000200000,
     True.intro⟩

public theorem win_601021_1240004000000040 : Winning 28 0x601021 0x1240004000000040 :=
  nodePacked 51 1 false
    [(0x6db7b9bbdd9ded9e, .force 17 34 (.force 29 25 (.fork 63 42 46))),
    (0x8000460422020200, .force 20 23 (.force 4 8 (.force 52 36 (.fork 37 7 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1240020000000008 : Winning 28 0x601021 0x1240020000000008 :=
  nodePacked 51 1 false
    [(0xedb7edb3dd9defd6, .force 25 38 (.fork 17 29 34)),
    (0x104c20020000, .force 4 8 (.force 7 6 (.fork 37 52 53)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004200019_1101020000400800,
     True.intro⟩

public theorem win_601028_8002004008040 : Winning 28 0x601028 0x8002004008040 :=
  nodePacked 48 0 false
    [(0xeff6ed0fe20e6f97, .force 24 36 (.force 20 23 (.force 28 16 (.fork 60 41 44)))),
    (0x105011910000, .force 33 18 (.force 41 60 (.force 1 61 (.force 17 49 (.force 9 13 (.fork 25 29 57)))))),
    (0x1000020000000000, .force 20 23 (.force 36 24 (.force 4 52 (.force 0 8 (.force 2 1 (.fork 42 62 63))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002400019_c004004001080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002400019_8004004005080,
     True.intro⟩

public theorem win_601028_8002008008040 : Winning 28 0x601028 0x8002008008040 :=
  nodePacked 39 0 false
    [(0x800c0000000191, .force 20 23 (.force 60 41 (.force 28 44 (.force 19 25 (.force 16 24 (.force 26 31 (.fork 18 17 30))))))),
    (0x7f76f31ff30f6e06, .force 23 20 (.force 55 7 (.force 4 38 (.force 0 8 (.fork 63 42 43))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 29 46 (.force 9 13 (.fork 25 17 57))))))),
    (0x8000004000000000, .force 20 23 (.force 60 41 (.force 40 0 (.force 44 28 (.force 36 32 (.force 48 24 (.fork 52 4 56)))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_1020000440028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_1001020000040028,
     True.intro⟩

public theorem win_601028_8004008008040 : Winning 28 0x601028 0x8004008008040 :=
  nodePacked 39 0 false
    [(0xff47ff1ff70f6f17, .force 23 20 (.force 37 53 (.fork 7 52 55))),
    (0xb0002000000080, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601028_800a000008040 : Winning 28 0x601028 0x800a000008040 :=
  nodePacked 27 0 false
    [(0x8000880000900001, .force 60 41 (.force 28 44 (.force 25 19 (.force 26 24 (.force 31 16 (.fork 30 18 29)))))),
    (0x7ff6370b40046f96, .force 23 20 (.force 19 31 (.force 25 28 (.force 29 17 (.fork 63 43 46))))),
    (0x4004b30b0000, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61)))))]
    [26, 36, 38, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_1005002001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_100d000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_1007000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_9005000001020,
     True.intro⟩

public theorem win_601028_800c000008040 : Winning 28 0x601028 0x800c000008040 :=
  nodePacked 27 0 false
    [(0x7ff7330345056f97, .force 23 20 (.force 19 31 (.force 63 43 (.force 29 46 (.fork 25 17 28))))),
    (0x8000000002020000, .force 20 23 (.force 37 53 (.force 60 41 (.force 0 40 (.force 4 8 (.fork 52 7 36)))))),
    (0xcc1cb0980000, .force 37 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_1007000001020,
     True.intro⟩

public theorem win_601028_9000008008040 : Winning 28 0x601028 0x9000008008040 :=
  nodePacked 39 0 false
    [(0xff40ff0ff30f6f07, .force 23 20 (.force 55 7 (.force 38 4 (.fork 37 36 53)))),
    (0xb0005000000090, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x4900000, .force 37 53 (.force 38 36 (.force 4 55 (.force 0 8 (.force 2 1 (.fork 42 62 63))))))]
    [37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_1001020000040028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_1101000000040028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_1011000000040028,
     True.intro⟩

public theorem win_601028_9002000008040 : Winning 28 0x601028 0x9002000008040 :=
  nodePacked 26 0 false
    [(0x1000020000000001, .force 30 18 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 31 16 28))))),
    (0xeff0ed5e03906f96, .force 31 16 (.force 30 18 (.force 28 29 (.fork 60 41 44)))),
    (0x1001f00f0000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))]
    [27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2418009_1006004084000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2418009_5006004080000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2418009_1007004080000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2418009_100e004080000,
     True.intro⟩

public theorem win_601028_9008000008040 : Winning 28 0x601028 0x9008000008040 :=
  nodePacked 27 0 false
    [(0xeff0ed1761076f97, .force 23 20 (.force 60 41 (.force 28 44 (.fork 19 25 31)))),
    (0x104894980000, .force 37 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0x1000020002000000, .force 23 20 (.force 31 19 (.force 26 16 (.force 63 43 (.force 29 46 (.fork 30 18 28))))))]
    [37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_9005000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_d001000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_b001000001020,
     True.intro⟩

public theorem win_601028_a000008008040 : Winning 28 0x601028 0xa000008008040 :=
  nodePacked 39 0 false
    [(0xdd40ff5ff70f6f17, .force 23 20 (.force 37 53 (.fork 7 52 55))),
    (0x22b0002000000080, .force 60 41 (.force 20 23 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 36 38 (.force 48 24 (.force 33 18 (.fork 41 45 60)))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_1101000000040028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208201_111000000040028,
     True.intro⟩

public theorem win_601028_a008000008040 : Winning 28 0x601028 0xa008000008040 :=
  nodePacked 27 0 false
    [(0x7ff0377745056f97, .force 23 20 (.force 19 31 (.force 63 43 (.force 29 46 (.fork 25 17 28))))),
    (0xc008b20a0000, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x8000080000900000, .force 60 41 (.force 28 44 (.force 25 19 (.force 26 24 (.force 31 16 (.fork 30 18 29))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_d001000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608041_7001000001020,
     True.intro⟩

public theorem win_601028_b000000008040 : Winning 28 0x601028 0xb000000008040 :=
  nodePacked 50 0 false
    [(0x2000000000004407, .force 60 41 (.force 23 20 (.force 28 44 (.force 25 19 (.force 63 43 (.fork 29 17 46)))))),
    (0x4ff0f05ff30f2b90, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 9 13 (.force 0 2 (.force 63 42 (.force 29 46 (.fork 25 17 57))))))),
    (0x1000020004000000, .force 37 53 (.force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 2 1 (.fork 42 62 63))))))),
    (0x80000d0000000000, .force 20 23 (.force 60 41 (.force 28 44 (.force 19 25 (.force 16 24 (.force 18 17 (.fork 26 30 31)))))))]
    [27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201001_222000410080,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201001_1000222000410000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201001_10222000410000,
     True.intro⟩

public theorem win_601028_d000000008040 : Winning 28 0x601028 0xd000000008040 :=
  nodePacked 49 0 false
    [(0xcc80dd5fb39f6f95, .force 41 60 (.force 61 1 (.fork 53 37 57))),
    (0x2350200044000002, .force 37 53 (.force 25 13 (.force 28 19 (.fork 60 41 44)))),
    (0x1020020000000000, .force 23 20 (.force 63 43 (.force 29 46 (.force 17 25 (.force 1 33 (.fork 0 2 42))))))]
    [27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202411001_222014000800,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202411001_1222014000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202411001_100222014000000,
     True.intro⟩

public theorem win_601028_e000000008040 : Winning 28 0x601028 0xe000000008040 :=
  nodePacked 48 0 false
    [(0xccc0fd5ff79f6f17, .force 37 53 (.force 52 7 (.fork 60 41 56))),
    (0x3330022000000080, .force 20 23 (.force 18 33 (.force 24 36 (.force 16 28 (.fork 26 30 31)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002400019_400400d000080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002400019_400d004080,
     True.intro⟩

public theorem win_601041_24002008200 : Winning 28 0x601041 0x24002008200 :=
  nodePacked 57 1 false
    [(0xf5efe907fd0f600e, .force 20 23 (.force 4 8 (.force 52 36 (.fork 7 5 37)))),
    (0x10001000000910, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 31 16 (.force 30 18 (.fork 28 29 44))))))))),
    (0x80004a0000004a0, .force 20 23 (.force 8 4 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))),
    (0x800000, .force 4 8 (.force 7 5 (.force 52 37 (.force 36 20 (.force 48 24 (.force 16 32 (.force 26 31 (.force 30 18 (.force 56 60 (.force 58 59 (.fork 42 10 63)))))))))))]
    [20, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180608008_8001000002010081,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180608008_8401000002010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180608008_8021000002010001,
     True.intro⟩

public theorem win_601041_24802008000 : Winning 28 0x601041 0x24802008000 :=
  nodePacked 44 1 false
    [(0xedffecb7ed0f6dbe, .force 20 23 (.fork 60 28 40)),
    (0x10010900000, .force 42 63 (.force 2 62 (.fork 3 1 9))),
    (0x1200000000000000, .force 9 3 (.force 20 23 (.force 4 8 (.force 7 5 (.fork 52 36 37)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104400409_842000201020,
     True.intro⟩

public theorem win_601041_24810000008 : Winning 28 0x601041 0x24810000008 :=
  nodePacked 44 1 false
    [(0x6fe7e4a6ef07eea6, .force 4 8 (.force 20 23 (.force 40 60 (.fork 36 32 52)))),
    (0x110, .force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))),
    (0x10001000900000, .force 4 8 (.force 5 7 (.force 15 10 (.force 63 42 (.force 46 29 (.fork 47 31 45)))))),
    (0x9000090100000000, .force 4 8 (.force 7 5 (.force 52 37 (.fork 20 23 36))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104400409_842080018000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104400409_8000842000018000,
     True.intro⟩

public theorem win_601041_124002008000 : Winning 28 0x601041 0x124002008000 :=
  nodePacked 35 1 false
    [(0xf00080008000000e, .force 4 8 (.force 7 5 (.force 20 23 (.fork 52 36 37)))),
    (0xdff69b77d9f6db0, .force 42 63 (.force 2 62 (.fork 3 1 9))),
    (0x200040000000000, .force 9 3 (.force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100608028_842004001400,
     True.intro⟩

public theorem win_601041_124010000008 : Winning 28 0x601041 0x124010000008 :=
  nodePacked 35 1 false
    [(0xffefcd05ef0fee06, .force 4 8 (.force 7 5 (.force 52 37 (.fork 20 23 36)))),
    (0x10209200100190, .force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))),
    (0x2000000020, .force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 8 4 (.force 25 59 (.fork 24 27 36))))))))),
    (0x800000, .force 4 8 (.force 5 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601041_200004002008200 : Winning 28 0x601041 0x200004002008200 :=
  nodePacked 41 1 false
    [(0x302200000000000e, .force 4 8 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0xcdddfdbffd9f6db0, .force 1 61 (.fork 3 2 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_26a : Winning 28 0x601081 0x26a :=
  nodePacked 13 2 false
    [(0xff7fff3fff0fcc04, .force 23 20 (.force 55 39 (.fork 4 8 38))),
    (0x8000c000900110, .force 37 52 (.force 25 49 (.force 63 42 (.fork 29 17 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_64c : Winning 28 0x601081 0x64c :=
  nodePacked 14 1 false
    [(0xff7fff3fff0fa022, .force 23 20 (.force 55 39 (.fork 4 8 38))),
    (0x8000c000900010, .force 13 15 (.force 37 52 (.force 25 49 (.force 63 42 (.fork 29 17 46))))),
    (0x800, .force 8 4 (.force 13 15 (.force 37 52 (.force 25 49 (.fork 42 59 63)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605081_74c,
     True.intro⟩

public theorem win_601081_748 : Winning 28 0x601081 0x748 :=
  nodePacked 11 1 false
    [(0x6eeef6cffe0fa022, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 40 56))))),
    (0x1100091001900010, .force 37 52 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))),
    (0x11002000000000, .force 63 42 (.force 29 46 (.force 25 17 (.force 20 23 (.force 60 40 (.fork 28 19 44)))))),
    (0x8000000000000000, .force 23 20 (.force 37 52 (.force 39 55 (.force 36 38 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601881_74c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601881_4748,
     True.intro⟩

public theorem win_601081_224a : Winning 28 0x601081 0x224a :=
  nodePacked 5 2 false
    [(0xffcfffdfff9fcd14, .fork 37 52 53),
    (0x30002000000000, .force 23 20 (.force 55 39 (.fork 4 8 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_424c : Winning 28 0x601081 0x424c :=
  nodePacked 10 1 false
    [(0xffcfffdfff9f2912, .force 5 15 (.fork 37 52 53)),
    (0x30002000008020, .force 4 8 (.force 23 20 (.fork 55 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_4648 : Winning 28 0x601081 0x4648 :=
  nodePacked 2 1 false
    [(0x3ffffbffff9fa032, .fork 42 62 63),
    (0x800, .force 8 4 (.fork 42 62 63)),
    (0xc000040000000000, .force 23 20 (.force 55 39 (.fork 4 8 38)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601085_4748,
     True.intro⟩

public theorem win_601081_10404c : Winning 28 0x601081 0x10404c :=
  nodePacked 10 1 false
    [(0xffcfffdfff8f2b12, .force 5 15 (.fork 37 52 53)),
    (0x30002000008020, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_104448 : Winning 28 0x601081 0x104448 :=
  nodePacked 2 1 false
    [(0x3ffffbffff8fab32, .fork 42 62 63),
    (0xc000040000000000, .force 4 8 (.force 37 52 (.force 38 55 (.force 36 39 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_1000000010110020 : Winning 28 0x601081 0x1000000010110020 :=
  nodePacked 24 1 false
    [(0xee6eff0fee8eee4e, .force 4 8 (.force 36 48 (.force 38 55 (.fork 37 39 52)))),
    (0x80000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 52 (.fork 36 39 48)))))),
    (0x11100b000000000, .force 4 8 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x4000000000, .force 4 8 (.force 48 36 (.force 63 42 (.force 37 52 (.force 26 15 (.force 25 27 (.fork 29 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_1000000011100020 : Winning 28 0x601081 0x1000000011100020 :=
  nodePacked 16 1 false
    [(0xefeeffde0a8e6f5e, .force 26 31 (.force 48 32 (.fork 37 15 52))),
    (0x110021e4008000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601081_800000000080004a : Winning 28 0x601081 0x800000000080004a :=
  nodePacked 43 2 false
    [(0x7606f60e7a1e6e24, .force 4 8 (.force 38 55 (.force 37 52 (.force 36 39 (.force 48 24 (.force 16 32 (.fork 26 15 31))))))),
    (0x80800c080000110, .force 37 52 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 40 41 (.fork 36 24 44)))))))),
    (0x70000004008000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 40 (.force 35 44 (.force 47 39 (.fork 32 33 37))))))))),
    (0x101010100010000, .force 4 8 (.force 38 55 (.force 37 52 (.force 39 36 (.force 51 25 (.force 15 27 (.fork 5 10 53))))))),
    (0x1001000000, .force 4 8 (.force 38 55 (.force 37 52 (.force 51 25 (.force 34 17 (.force 42 46 (.force 47 32 (.force 35 39 (.fork 41 40 44))))))))),
    (0x2000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 40 41 (.force 20 60 (.force 36 52 (.force 32 44 (.fork 48 16 24)))))))))),
    (0x80000000000000, .force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 16 32 (.force 26 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 60 44 56))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_e202 : Winning 28 0x601088 0xe202 :=
  nodePacked 5 0 false
    [(0xffcfffdfff9f0d55, .fork 37 52 53),
    (0x30002000000000, .force 23 20 (.force 55 39 (.fork 4 6 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_e220 : Winning 28 0x601088 0xe220 :=
  nodePacked 1 0 false
    [(0xcffffdffff9f0954, .fork 41 60 61),
    (0x3000020000000000, .force 23 20 (.force 63 43 (.fork 0 2 42)))]
    [0, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60108a_e221,
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60108b_e624),
     True.intro⟩

public theorem win_601088_40002000111 : Winning 28 0x601088 0x40002000111 :=
  nodePacked 59 1 false
    [(0x6767f26ffd0fee66, .force 23 20 (.force 55 39 (.fork 63 43 51))),
    (0x9098099000900000, .force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.force 38 54 (.force 26 50 (.force 31 16 (.force 18 30 (.fork 48 33 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_44002008100 : Winning 28 0x601088 0x44002008100 :=
  nodePacked 59 0 false
    [(0xf70fbb9bfd9f6c07, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0x70002000000270, .force 23 20 (.force 63 43 (.fork 55 39 51))),
    (0x80000000000000, .force 6 9 (.force 5 4 (.fork 37 52 53)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_222409000_1101000000240008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_222409000_1011000000240008,
     True.intro⟩

public theorem win_601088_44402008000 : Winning 28 0x601088 0x44402008000 :=
  nodePacked 46 0 false
    [(0x77ffb3bbdd0f6e77, .force 23 20 (.fork 63 29 43)),
    (0x8000080020900000, .force 6 9 (.force 5 4 (.fork 37 52 53)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001108_222000400081,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001108_10222000400001,
     True.intro⟩

public theorem win_601088_444002008000 : Winning 28 0x601088 0x444002008000 :=
  nodePacked 34 0 false
    [(0xf70fbb9bfd9f6c07, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0x30002000000270, .force 41 60 (.force 1 61 (.force 0 2 (.force 51 17 (.force 23 20 (.force 63 43 (.fork 55 39 59))))))),
    (0xc0000000000000, .force 6 9 (.force 5 4 (.fork 37 52 53)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200608011_222004001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200608011_100222004001000,
     True.intro⟩

public theorem win_601088_1003001008000 : Winning 28 0x601088 0x1003001008000 :=
  nodePacked 26 0 false
    [(0xff3eff0ffa9f6d07, .force 6 9 (.force 38 54 (.fork 4 5 55))),
    (0xc0000000000270, .force 30 18 (.force 31 16 (.force 28 29 (.fork 60 41 44))))]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2448009_b002004002000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2448009_7002004002000,
     True.intro⟩

public theorem win_601088_1007001000000 : Winning 28 0x601088 0x1007001000000 :=
  nodePacked 39 0 false
    [(0xff7eff0ffa0f6f77, .fork 23 20 55),
    (0x80000004900000, .force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208003_1000222040000008,
     True.intro⟩

public theorem win_601088_100b001000000 : Winning 28 0x601088 0x100b001000000 :=
  nodePacked 38 0 false
    [(0xffbeff0ffa9f6d37, .fork 6 9 54),
    (0x40000004000240, .force 15 11 (.force 25 51 (.force 28 19 (.fork 60 41 44))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000408049_2004002007000,
     True.intro⟩

public theorem win_601088_8004002020001 : Winning 28 0x601088 0x8004002020001 :=
  nodePacked 34 1 false
    [(0xff07ff9bfd9ded06, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0xf0002000000270, .force 15 11 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 29 46 (.fork 30 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_8004402000001 : Winning 28 0x601088 0x8004402000001 :=
  nodePacked 17 1 false
    [(0xff07bb9bfd9ded06, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0xa0000000000270, .force 41 60 (.force 37 52 (.force 33 45 (.fork 1 49 61)))),
    (0x50002000000000, .force 9 6 (.force 15 11 (.force 13 14 (.force 1 5 (.fork 41 60 61)))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_621088_8044402000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_621088_8404402000001,
     True.intro⟩

public theorem win_601088_8004402020000 : Winning 28 0x601088 0x8004402020000 :=
  nodePacked 0 1 false
    [(0xeff7b8bbfd0def76, .force 20 23 (.fork 60 40 41)),
    (0x1000430000900000, .force 42 63 (.fork 2 1 62))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601089_8044402020000,
     True.intro⟩

public theorem win_601088_8044002000100 : Winning 28 0x601088 0x8044002000100 :=
  nodePacked 59 0 false
    [(0x77f7b3bbf50f6677, .force 23 20 (.force 43 63 (.fork 11 15 27))),
    (0x8000080008908800, .force 37 52 (.force 5 53 (.fork 6 4 9)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_222409000_1101020000040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_222409000_1011020000040008,
     True.intro⟩

public theorem win_601088_8044402000000 : Winning 28 0x601088 0x8044402000000 :=
  nodePacked 46 0 false
    [(0x77f7b3bbdd0dee76, .force 23 20 (.fork 63 29 43)),
    (0x8000080020900000, .force 6 9 (.force 5 4 (.fork 37 52 53)))]
    [0, 8, 17, 59] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001108_1000222000408000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001108_1000222000400080,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001108_1000222040400000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001108_1010222000400000,
     True.intro⟩

public theorem win_601088_8404402000000 : Winning 28 0x601088 0x8404402000000 :=
  nodePacked 42 0 false
    [(0xc880000000000006, .force 6 9 (.force 5 4 (.fork 37 52 53))),
    (0x3777bbbbfd9fef70, .force 0 63 (.fork 2 1 62))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_200440100c_800d002008000,
     True.intro⟩

public theorem win_601088_8444002000000 : Winning 28 0x601088 0x8444002000000 :=
  nodePacked 34 0 false
    [(0xf707bb9bfd9fec07, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0xe0000000000270, .force 15 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x10002000000000, .force 6 9 (.force 5 4 (.force 15 11 (.force 10 0 (.fork 14 2 13)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200608011_1222004000800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200608011_101222004000000,
     True.intro⟩

end TicTacToe.Qubic
