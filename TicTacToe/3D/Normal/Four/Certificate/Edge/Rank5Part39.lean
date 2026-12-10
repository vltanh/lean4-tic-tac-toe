module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002600004_8001004020001000 : Winning 28 0x2002600004 0x8001004020001000 :=
  nodePacked 46 0 false
    [(0x2acebb8f089fab0b, .force 7 52 (.force 62 42 (.force 14 30 (.force 6 10 (.fork 5 4 53))))),
    (0x11100000000004f0, .force 13 49 (.force 28 19 (.force 20 23 (.force 24 16 (.force 62 42 (.force 30 14 (.fork 26 18 27))))))),
    (0xd4004000, .force 42 62 (.force 53 5 (.force 7 52 (.force 47 32 (.force 23 20 (.force 39 55 (.force 43 35 (.force 41 40 (.fork 45 33 44))))))))),
    (0x4000040000000000, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.force 0 3 (.force 19 28 (.force 17 33 (.force 18 16 (.fork 34 50 51))))))))),
    (0x400000000000000, .force 53 5 (.force 28 19 (.force 20 23 (.force 24 16 (.force 52 7 (.force 62 42 (.force 30 14 (.fork 26 18 27))))))))]
    [24, 36, 53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600800_1008040000120001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600800_1008040400100001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600800_1048040000100001,
     True.intro⟩

public theorem win_2002600004_8001404020000000 : Winning 28 0x2002600004 0x8001404020000000 :=
  nodePacked 12 0 false
    [(0x6ac03b9b5d9f0b0b, .force 13 49 (.force 14 15 (.force 7 52 (.force 6 10 (.fork 5 4 53))))),
    (0x11e00000000e4f0, .force 20 23 (.force 28 19 (.force 60 44 (.force 0 40 (.fork 3 1 41))))),
    (0x800480000000, .force 42 62 (.force 8 59 (.force 4 0 (.force 7 52 (.fork 5 6 53))))),
    (0x400000000000000, .force 53 5 (.force 13 49 (.force 7 52 (.force 15 14 (.force 3 11 (.force 1 0 (.fork 41 60 61))))))),
    (0x1000000000000000, .force 13 49 (.force 14 15 (.force 6 10 (.force 9 3 (.fork 5 1 53)))))]
    [42, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600108_80010e0000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600108_80210a0000800000,
     True.intro⟩

public theorem win_2002600004_8020000024001000 : Winning 28 0x2002600004 0x8020000024001000 :=
  nodePacked 46 0 false
    [(0x3b0ebb0f090fab0b, .force 7 52 (.force 23 20 (.force 62 42 (.force 14 30 (.force 55 39 (.force 4 38 (.fork 6 5 10))))))),
    (0xd00010509004f0, .force 42 62 (.force 32 47 (.force 34 38 (.force 33 35 (.force 49 13 (.force 1 17 (.fork 41 45 61))))))),
    (0xc000004000, .force 42 62 (.force 47 32 (.force 45 44 (.force 41 33 (.force 60 3 (.force 40 43 (.force 23 20 (.force 8 59 (.force 56 24 (.fork 52 7 48)))))))))),
    (0x4000040080000000, .force 13 49 (.force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.force 5 6 (.force 1 9 (.force 3 0 (.fork 41 60 61)))))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600800_1048000002100001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600800_1240000002100001,
     True.intro⟩

public theorem win_2002600020_20000000000889 : Winning 28 0x2002600020 0x20000000000889 :=
  nodePacked 15 1 false
    [(0xdfd5ddd9dd9d5550, .force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))),
    (0x200a220620022200, .force 23 20 (.force 19 28 (.force 31 27 (.fork 26 16 48))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608020_2000000000088b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608020_2000000000088d,
     True.intro⟩

public theorem win_2002600020_20000000008089 : Winning 28 0x2002600020 0x20000000008089 :=
  nodePacked 11 1 false
    [(0xdddddddfdd9d4510, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x2202220000003240, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))),
    (0x20000, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 8 42 (.force 9 10 (.fork 13 1 49)))))))]
    [1, 2, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600820_2000000000808b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600820_2000000000808d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600820_20000020008089,
     True.intro⟩

public theorem win_2002600020_20000000008881 : Winning 28 0x2002600020 0x20000000008881 :=
  nodePacked 3 1 false
    [(0x3202020000002702, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xcdddfddffd9f5054, .force 13 49 (.force 1 9 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20000000808201 : Winning 28 0x2002600020 0x20000000808201 :=
  nodePacked 60 1 false
    [(0x200222022002200a, .force 28 19 (.force 12 44 (.force 7 52 (.force 4 6 (.fork 38 51 55))))),
    (0xcfd5ddd9dd1d5dd4, .force 29 17 (.force 13 49 (.force 61 45 (.fork 41 1 3)))),
    (0x8000400000000, .force 49 13 (.force 17 29 (.force 1 33 (.fork 41 3 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000000080a001 : Winning 28 0x2002600020 0x2000000080a001 :=
  nodePacked 12 1 false
    [(0xff07ff9ffd1f4f0e, .force 7 52 (.force 4 6 (.fork 38 51 55))),
    (0x100040000000d0, .force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 61 62 (.fork 41 1 3)))))),
    (0xc8000000000000, .force 28 19 (.force 60 44 (.force 3 41 (.force 6 9 (.fork 7 4 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20000000828001 : Winning 28 0x2002600020 0x20000000828001 :=
  nodePacked 51 1 false
    [(0xff07ff9ffd1d6f0e, .force 7 52 (.force 4 6 (.fork 38 12 55))),
    (0xd00040000010d0, .force 19 28 (.force 3 35 (.force 13 49 (.force 1 9 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20000008880001 : Winning 28 0x2002600020 0x20000008880001 :=
  nodePacked 31 1 false
    [(0xffd7ffdb0110ffde, .force 29 17 (.force 30 28 (.fork 26 16 18))),
    (0x8000454050000, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20020000, .force 52 7 (.force 26 16 (.force 18 30 (.force 48 15 (.force 3 33 (.fork 60 41 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000400000b000 : Winning 28 0x2002600020 0x2000400000b000 :=
  nodePacked 14 0 false
    [(0xffdeff8f00040fdf, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xd40b0000, .force 7 52 (.force 6 4 (.force 2 10 (.force 20 23 (.force 42 62 (.force 0 63 (.force 47 32 (.force 3 1 (.fork 60 40 41))))))))),
    (0x1000100000, .force 7 52 (.force 28 19 (.force 29 17 (.force 30 31 (.force 18 26 (.force 62 46 (.force 2 42 (.force 34 50 (.fork 6 4 10))))))))),
    (0x1000009800000, .force 7 52 (.force 6 4 (.force 2 10 (.force 28 19 (.force 29 17 (.force 62 42 (.fork 30 31 46))))))),
    (0x20000000, .force 7 52 (.force 6 4 (.force 2 10 (.force 20 23 (.force 28 19 (.force 16 24 (.force 42 62 (.force 32 47 (.fork 0 48 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000400000e000 : Winning 28 0x2002600020 0x2000400000e000 :=
  nodePacked 12 0 false
    [(0xffdbff9f00040fdf, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xd9990000, .force 7 52 (.force 4 6 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0x20020000, .force 7 52 (.force 6 4 (.force 3 9 (.force 28 19 (.fork 60 41 44)))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600028_20020004008880,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600028_120020000008880,
     True.intro⟩

public theorem win_2002600020_2000400001a000 : Winning 28 0x2002600020 0x2000400001a000 :=
  nodePacked 12 0 false
    [(0x8000440420020101, .force 7 52 (.force 6 4 (.force 3 9 (.force 60 41 (.fork 28 19 44))))),
    (0x7f0fbb9bdd9c4e0e, .force 7 52 (.force 4 6 (.force 0 8 (.force 63 42 (.fork 29 17 46))))),
    (0xd00000000000d0, .force 29 17 (.force 63 46 (.force 42 0 (.force 62 2 (.force 60 61 (.fork 28 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000400002a000 : Winning 28 0x2002600020 0x2000400002a000 :=
  nodePacked 12 0 false
    [(0xff4eff0f64004747, .force 20 23 (.force 28 19 (.force 52 7 (.force 36 4 (.fork 24 16 48))))),
    (0x90009000040898, .force 20 23 (.force 28 19 (.force 16 24 (.force 60 44 (.force 0 40 (.force 32 48 (.fork 42 47 63))))))),
    (0x1000099090000, .force 20 23 (.force 7 52 (.force 6 4 (.force 3 9 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))))),
    (0x900000, .force 28 19 (.force 7 52 (.force 4 6 (.force 60 44 (.force 0 8 (.force 41 3 (.force 61 1 (.fork 63 42 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000400008a000 : Winning 28 0x2002600020 0x2000400008a000 :=
  nodePacked 12 0 false
    [(0xd0000000000191, .force 29 17 (.force 23 20 (.force 63 46 (.force 3 43 (.force 9 6 (.fork 41 57 60)))))),
    (0x7f0fbb9bdd954e0e, .force 7 52 (.force 4 6 (.force 0 8 (.force 63 42 (.fork 29 17 46))))),
    (0x8000440420020040, .force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.force 60 56 (.force 40 0 (.fork 44 28 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000400010a000 : Winning 28 0x2002600020 0x2000400010a000 :=
  nodePacked 12 0 false
    [(0x8000440020020001, .force 28 19 (.force 52 7 (.force 60 44 (.force 48 56 (.force 24 36 (.force 26 27 (.force 18 30 (.fork 3 33 41)))))))),
    (0x7f0fbb9fdd8d4e0e, .force 7 52 (.force 4 6 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0xd00000000001d0, .force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 42 0 (.fork 62 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000400080a000 : Winning 28 0x2002600020 0x2000400080a000 :=
  nodePacked 12 0 false
    [(0x8000440020020101, .force 7 52 (.force 6 4 (.force 3 9 (.force 60 41 (.fork 28 19 44))))),
    (0x7f0fbb9fdd1d4e0e, .force 7 52 (.force 4 6 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0xd00000000000d0, .force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 61 62 (.fork 41 1 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_2000401000a000 : Winning 28 0x2002600020 0x2000401000a000 :=
  nodePacked 12 0 false
    [(0xd0000000000191, .force 29 17 (.force 23 20 (.force 63 46 (.force 3 43 (.force 9 6 (.fork 41 57 60)))))),
    (0x7f0fbb9fcd9d4e0e, .force 7 52 (.force 4 6 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0x400020020040, .force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 60 40 (.force 3 41 (.force 2 1 (.fork 42 62 63)))))))),
    (0x40000000000, .force 7 52 (.force 4 6 (.force 0 8 (.force 20 23 (.force 17 29 (.force 60 40 (.force 41 3 (.force 57 9 (.fork 51 34 54))))))))),
    (0x8000000000000000, .force 20 23 (.force 17 29 (.force 52 7 (.force 4 36 (.force 0 8 (.force 60 40 (.force 51 34 (.force 57 54 (.fork 41 3 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20004028000001 : Winning 28 0x2002600020 0x20004028000001 :=
  nodePacked 60 1 false
    [(0x220202000000220a, .force 20 23 (.force 52 7 (.force 36 4 (.force 48 56 (.force 12 24 (.fork 28 19 44)))))),
    (0xcdddfd9fd59fddd4, .force 13 49 (.force 1 9 (.fork 41 3 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20008008008001 : Winning 28 0x2002600020 0x20008008008001 :=
  nodePacked 51 1 false
    [(0xff07ff1ff59f6f0e, .force 7 52 (.force 4 6 (.fork 38 12 55))),
    (0xd00040000010d0, .force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20014020000001 : Winning 28 0x2002600020 0x20014020000001 :=
  nodePacked 41 1 false
    [(0x802002, .force 7 52 (.force 6 4 (.force 9 57 (.fork 3 12 60)))),
    (0xddddfc9fdd0fdddc, .force 20 23 (.force 1 61 (.fork 13 9 49))),
    (0x2202000000100200, .force 60 3 (.force 52 7 (.force 48 56 (.force 45 33 (.fork 15 26 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_20024000018000 : Winning 28 0x2002600020 0x20024000018000 :=
  nodePacked 63 0 false
    [(0x1001040100000001, .force 23 20 (.force 7 52 (.force 55 39 (.force 43 3 (.force 59 51 (.force 27 11 (.fork 19 28 31))))))),
    (0xcd489909d901dd0, .force 29 17 (.force 13 49 (.force 42 0 (.force 62 2 (.fork 61 45 60))))),
    (0x63026006600e620e, .force 23 20 (.force 7 52 (.force 42 0 (.force 59 8 (.fork 55 39 51))))),
    (0x8000000000000, .force 29 17 (.force 13 49 (.force 61 45 (.force 46 12 (.force 62 60 (.force 30 14 (.fork 28 19 31)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002e00001_2000004004104008,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2002e00001_2000004004104008,
     True.intro⟩

public theorem win_2002600020_20024000028000 : Winning 28 0x2002600020 0x20024000028000 :=
  nodePacked 0 1 false
    [(0xe20204000000220e, .force 7 52 (.force 4 6 (.force 12 8 (.force 20 23 (.force 28 19 (.fork 60 40 44)))))),
    (0x19dc69977d9d5dd0, .force 13 49 (.force 1 9 (.force 42 63 (.fork 2 3 62)))),
    (0x401800080000000, .force 13 49 (.force 1 9 (.force 2 3 (.fork 42 62 63))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600021_20024800028000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600021_20024800108000,
     True.intro⟩

public theorem win_2002600020_20024000088000 : Winning 28 0x2002600020 0x20024000088000 :=
  nodePacked 3 0 false
    [(0xddcded95fd954d05, .force 13 49 (.force 9 1 (.force 6 12 (.fork 7 4 52)))),
    (0x2202000000002202, .force 7 52 (.force 4 6 (.force 23 20 (.force 55 39 (.force 63 43 (.force 42 0 (.fork 59 8 51))))))),
    (0x100002000210d0, .force 13 49 (.force 1 9 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600028_20024800088000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600028_20124000088000,
     True.intro⟩

public theorem win_2002600020_20024080008000 : Winning 28 0x2002600020 0x20024080008000 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 28 19 (.fork 12 44 46)))))),
    (0xcddc0872c0f1dd0, .force 13 49 (.force 23 20 (.force 3 43 (.force 1 9 (.fork 0 2 42))))),
    (0x730229105190620e, .force 7 52 (.force 29 17 (.force 12 46 (.force 4 6 (.fork 0 8 42)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002e00001_400410400a,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2002e00001_400410400a,
     True.intro⟩

public theorem win_2002600020_20024800008000 : Winning 28 0x2002600020 0x20024800008000 :=
  nodePacked 44 0 false
    [(0xffdfed9701007fdf, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xac950000, .force 28 19 (.force 12 60 (.force 13 49 (.force 9 1 (.force 7 52 (.fork 6 3 4)))))),
    (0x500a0000, .force 20 23 (.force 52 7 (.force 36 4 (.force 32 40 (.force 13 49 (.force 1 9 (.force 42 47 (.force 2 62 (.fork 0 3 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_21000000803000 : Winning 28 0x2002600020 0x21000000803000 :=
  nodePacked 63 0 false
    [(0x1, .force 7 52 (.force 4 6 (.force 55 38 (.force 59 51 (.force 42 8 (.force 62 2 (.force 60 61 (.force 3 41 (.force 15 11 (.fork 47 31 32)))))))))),
    (0x7bde7bcf08150bde, .force 0 42 (.force 15 10 (.force 31 47 (.force 29 17 (.fork 28 19 30))))),
    (0x4008000f40a0400, .force 7 52 (.force 4 6 (.force 55 38 (.force 42 0 (.fork 59 8 51))))),
    (0x40000000000, .force 29 17 (.force 28 19 (.force 31 30 (.force 15 47 (.force 7 52 (.force 3 11 (.force 0 10 (.force 1 2 (.fork 41 60 61)))))))))]
    [14, 15, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2002e00001_1000000000128880,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2002e00001_1000000000128088,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2002e00001_1000200000128080,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2002e00001_1000000040128080,
     True.intro⟩

public theorem win_2002600020_22000000808001 : Winning 28 0x2002600020 0x22000000808001 :=
  nodePacked 51 1 false
    [(0xdd05ff9ffd1f6f0e, .force 7 52 (.force 4 6 (.fork 38 12 55))),
    (0xd0000000000090, .force 19 28 (.force 3 35 (.force 12 38 (.force 9 6 (.fork 41 57 60))))),
    (0x4000001040, .force 17 29 (.force 19 28 (.force 3 35 (.force 18 16 (.force 48 33 (.force 52 7 (.fork 60 41 56)))))))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002628000_8200020802001,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002628000_2008000020802001,
     True.intro⟩

public theorem win_2002600020_28008000008001 : Winning 28 0x2002600020 0x28008000008001 :=
  nodePacked 27 1 false
    [(0xffd7ff5b65057fde, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x400000000, .force 17 29 (.force 19 28 (.fork 23 20 31)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002e00200_8000000020101048,
     True.intro⟩

public theorem win_2002600020_70000000000801 : Winning 28 0x2002600020 0x70000000000801 :=
  nodePacked 55 1 false
    [(0xff0fff1ffd0ff70e, .force 4 38 (.force 7 6 (.fork 23 20 39))),
    (0xc0009000d0, .force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_70000000008001 : Winning 28 0x2002600020 0x70000000008001 :=
  nodePacked 55 1 false
    [(0xff0fff1ffd0f7f0e, .force 4 38 (.force 7 6 (.fork 23 20 39))),
    (0xc0009000d0, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_70000000080001 : Winning 28 0x2002600020 0x70000000080001 :=
  nodePacked 55 1 false
    [(0xff0fff1ffd07ff0e, .force 4 38 (.force 7 6 (.fork 23 20 39))),
    (0xc0009000d0, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_70000010000001 : Winning 28 0x2002600020 0x70000010000001 :=
  nodePacked 55 1 false
    [(0xff0fff1fed0fff0e, .force 4 38 (.force 7 6 (.fork 23 20 39))),
    (0xc0009000d0, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_a0000020008001 : Winning 28 0x2002600020 0xa0000020008001 :=
  nodePacked 60 1 false
    [(0x220202000000220a, .force 20 23 (.force 28 19 (.force 12 44 (.force 24 16 (.force 48 36 (.fork 52 7 56)))))),
    (0xcd0dfddfdd9f5dd4, .force 13 49 (.force 1 9 (.fork 41 3 61))),
    (0x40000000000000, .force 52 7 (.force 13 49 (.force 1 9 (.fork 41 3 61))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002628000_2008000020802001,
     True.intro⟩

public theorem win_2002600020_b0000000000801 : Winning 28 0x2002600020 0xb0000000000801 :=
  nodePacked 54 1 false
    [(0x2002200620022202, .force 38 6 (.force 19 28 (.force 51 12 (.force 3 35 (.fork 60 41 57))))),
    (0xdf05ddd9dd9dd5dc, .force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))),
    (0x8020000000000, .force 23 20 (.force 19 28 (.force 17 29 (.force 16 18 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_b0000000008001 : Winning 28 0x2002600020 0xb0000000008001 :=
  nodePacked 54 1 false
    [(0x2202220000002202, .force 28 19 (.force 20 23 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0xdd0ddddfdd9d5ddc, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20020000, .force 38 6 (.force 19 28 (.force 51 12 (.force 3 35 (.fork 60 41 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600020_820004020001000 : Winning 28 0x2002600020 0x820004020001000 :=
  nodePacked 63 0 false
    [(0x401c40484018401, .force 13 49 (.force 23 20 (.force 3 43 (.force 1 9 (.fork 41 60 61))))),
    (0x73de3b9b599e6bde, .force 0 42 (.force 15 10 (.force 31 47 (.fork 26 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1004000888 : Winning 28 0x2002600040 0x1004000888 :=
  nodePacked 15 0 false
    [(0xfeb5fd8ff99f0737, .force 13 49 (.force 12 14 (.fork 38 51 54))),
    (0x4a004000007000, .force 19 28 (.force 5 53 (.force 23 20 (.force 31 27 (.force 63 47 (.fork 0 10 42))))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_21004000888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_100001004000888,
     True.intro⟩

public theorem win_2002600040_1004008088 : Winning 28 0x2002600040 0x1004008088 :=
  nodePacked 11 0 false
    [(0xddddddcfd99d5515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000020222, .force 19 28 (.force 23 20 (.force 27 31 (.force 38 54 (.force 51 12 (.force 59 43 (.fork 55 4 63))))))),
    (0x20002000, .force 23 20 (.force 38 54 (.force 4 55 (.force 12 51 (.force 8 0 (.force 59 42 (.force 27 43 (.fork 19 28 31))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_400000008b : Winning 28 0x2002600040 0x400000008b :=
  nodePacked 2 4 false
    [(0xeffefe9d01007730, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x90090000, .force 5 53 (.force 14 10 (.force 29 17 (.force 62 42 (.force 46 30 (.force 12 63 (.fork 13 15 49))))))),
    (0x200060000, .force 42 62 (.force 10 14 (.force 19 28 (.force 23 20 (.force 27 31 (.fork 26 24 58)))))),
    (0x1001010008900000, .force 14 10 (.force 28 19 (.force 29 17 (.force 62 42 (.fork 30 31 46))))),
    (0x64000000, .force 42 62 (.force 14 10 (.force 13 49 (.force 15 12 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 47 32 63))))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600044_400000088b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600044_400000808b,
     True.intro⟩

public theorem win_2002600040_400000008d : Winning 28 0x2002600040 0x400000008d :=
  nodePacked 1 4 false
    [(0xffddff9ffd9f5510, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600042_400000088d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600042_400000808d,
     True.intro⟩

public theorem win_2002600040_4000000889 : Winning 28 0x2002600040 0x4000000889 :=
  nodePacked 15 1 false
    [(0xe7fef69f60067730, .force 23 20 (.force 19 28 (.force 31 27 (.fork 26 16 48)))),
    (0x180109009d990000, .force 49 13 (.force 53 5 (.force 61 57 (.force 17 29 (.fork 1 33 41)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_400000088b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_400000088d,
     True.intro⟩

public theorem win_2002600040_4000008089 : Winning 28 0x2002600040 0x4000008089 :=
  nodePacked 11 1 false
    [(0xddddcd97dd9d5510, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x2222320800002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x20000, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 42 8 (.force 2 62 (.force 10 14 (.fork 26 24 58))))))))]
    [1, 2, 5, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_400000808b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_400000808d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_40000080a9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_4020008089,
     True.intro⟩

public theorem win_2002600040_400002b000 : Winning 28 0x2002600040 0x400002b000 :=
  nodePacked 14 0 false
    [(0xffcfff9ffd9d0f0f, .force 5 53 (.fork 7 4 52)),
    (0x30000000000090, .force 2 10 (.force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.force 30 29 (.fork 62 42 46)))))))]
    [5] (by decide +kernel)
    ⟨moveForcesPacked 10 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600e00_200001081a8),
     True.intro⟩

public theorem win_2002600040_4000040888 : Winning 28 0x2002600040 0x4000040888 :=
  nodePacked 15 0 false
    [(0x2222000000007425, .force 19 28 (.force 23 20 (.force 27 31 (.fork 26 24 48)))),
    (0xdddcff9dfd9b0312, .force 5 53 (.force 13 49 (.force 14 12 (.fork 10 0 2)))),
    (0x200000000, .force 48 26 (.force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_1004000040888,
     True.intro⟩

public theorem win_2002600040_4000048088 : Winning 28 0x2002600040 0x4000048088 :=
  nodePacked 11 0 false
    [(0xdddcdd9ddd905515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000002222, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x20090000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 59 42 (.force 27 43 (.force 26 24 (.fork 41 56 57)))))))),
    (0x20000, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 42 8 (.force 2 62 (.force 10 14 (.fork 26 24 58))))))))]
    [33, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_4200048088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_1004000048088,
     True.intro⟩

public theorem win_2002600040_4004000888 : Winning 28 0x2002600040 0x4004000888 :=
  nodePacked 15 0 false
    [(0x20000000001427, .force 28 19 (.force 29 17 (.force 30 31 (.force 45 60 (.fork 13 49 61))))),
    (0xfed9fd9ff99f0310, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53)))),
    (0x2000000002000, .force 19 28 (.force 5 53 (.force 23 20 (.force 31 27 (.force 63 47 (.fork 0 10 42))))))]
    [14, 41, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004004888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_24004000888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004004000888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_100004004000888,
     True.intro⟩

public theorem win_2002600040_4004002088 : Winning 28 0x2002600040 0x4004002088 :=
  nodePacked 15 0 false
    [(0x1, .force 20 23 (.force 28 19 (.force 29 17 (.force 31 30 (.force 53 5 (.force 63 47 (.force 12 46 (.force 48 58 (.fork 24 16 36))))))))),
    (0x7fdb7b9f60061b16, .force 19 28 (.force 5 53 (.force 23 20 (.force 31 27 (.force 63 47 (.fork 0 10 42)))))),
    (0x20000000000020, .force 28 19 (.force 29 17 (.force 31 30 (.force 20 23 (.force 16 24 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 12 44 46))))))))),
    (0x400, .force 19 28 (.force 23 20 (.force 31 27 (.force 53 5 (.force 63 47 (.force 42 0 (.force 58 48 (.force 59 8 (.force 55 51 (.force 54 52 (.fork 62 2 50))))))))))),
    (0x8000800000010000, .force 17 29 (.force 5 53 (.force 23 20 (.force 0 10 (.force 51 34 (.force 27 39 (.fork 19 28 31))))))),
    (0x90080000, .force 5 53 (.force 0 10 (.force 17 29 (.force 20 23 (.force 51 34 (.force 60 40 (.force 57 54 (.force 41 9 (.fork 45 30 33))))))))),
    (0x9900000, .force 28 19 (.force 5 53 (.force 29 17 (.force 31 30 (.force 63 47 (.fork 0 10 42)))))),
    (0x40000000000, .force 5 53 (.force 10 0 (.force 28 19 (.force 29 17 (.force 30 31 (.force 60 45 (.force 12 44 (.force 46 63 (.fork 14 2 62)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004006088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004004002088,
     True.intro⟩

public theorem win_2002600040_4004004088 : Winning 28 0x2002600040 0x4004004088 :=
  nodePacked 50 0 false
    [(0xddd9dd9fd99d1515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x220020000000222, .force 17 29 (.force 19 28 (.force 18 16 (.force 49 13 (.force 51 48 (.fork 34 0 2)))))),
    (0x2000000002000, .force 17 29 (.force 19 28 (.force 18 16 (.force 34 2 (.force 0 51 (.force 20 23 (.force 53 5 (.force 60 40 (.force 63 42 (.force 58 48 (.fork 62 54 61))))))))))),
    (0x200020020000, .force 19 28 (.force 49 13 (.force 48 51 (.force 20 23 (.force 53 5 (.force 61 57 (.force 63 58 (.force 60 62 (.fork 0 40 42))))))))),
    (0x2000000000000000, .force 17 29 (.force 19 28 (.force 18 16 (.force 2 34 (.force 53 5 (.force 42 62 (.force 63 0 (.force 48 58 (.fork 49 13 51)))))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002644000_4004804080008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002644000_c004004080008,
     True.intro⟩

public theorem win_2002600040_4004008088 : Winning 28 0x2002600040 0x4004008088 :=
  nodePacked 11 0 false
    [(0xddd9dd9fd99d1515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2000000000000002, .force 5 53 (.force 19 28 (.force 23 20 (.force 27 31 (.force 49 13 (.force 59 43 (.force 42 8 (.force 2 62 (.force 63 0 (.force 51 55 (.force 50 48 (.force 18 34 (.fork 17 16 29))))))))))))),
    (0x220, .force 13 49 (.force 19 28 (.force 23 20 (.force 27 31 (.force 29 17 (.force 45 61 (.force 59 43 (.force 42 8 (.force 47 32 (.force 46 44 (.fork 63 0 12))))))))))),
    (0x200000020000, .force 5 53 (.force 13 49 (.force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 8 42 (.fork 9 1 10)))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 19 28 (.force 23 20 (.force 57 41 (.force 59 42 (.force 58 56 (.fork 27 31 43)))))))))),
    (0x220020000000000, .force 13 49 (.force 19 28 (.force 23 20 (.force 27 31 (.force 29 17 (.force 59 43 (.force 42 8 (.force 32 47 (.force 63 0 (.force 61 45 (.fork 62 2 60)))))))))))]
    [13, 14, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_400400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_400400c088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_2004004008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_4004004008088,
     True.intro⟩

public theorem win_2002600040_400400c008 : Winning 28 0x2002600040 0x400400c008 :=
  nodePacked 50 0 false
    [(0xffcbff9ff99f0f07, .force 7 52 (.fork 5 4 53)),
    (0x10000000001010, .force 13 49 (.force 29 17 (.force 5 53 (.force 1 9 (.fork 61 41 45))))),
    (0x20, .force 17 29 (.force 19 28 (.force 18 16 (.force 34 2 (.force 0 51 (.force 20 23 (.force 60 40 (.force 63 42 (.force 62 61 (.force 58 54 (.force 48 53 (.fork 52 7 56)))))))))))),
    (0x20000000000000, .force 19 28 (.force 7 52 (.force 5 4 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))))]
    [7, 13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002644000_c004004080008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002644000_e004004000008,
     True.intro⟩

public theorem win_2002600040_4004020088 : Winning 28 0x2002600040 0x4004020088 :=
  nodePacked 15 0 false
    [(0x401, .force 5 53 (.force 13 49 (.force 1 9 (.force 20 23 (.force 28 19 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 12 14 44))))))))),
    (0x2000200003006, .force 23 20 (.force 5 53 (.force 19 28 (.force 31 27 (.force 63 47 (.fork 0 10 42)))))),
    (0xffd9ff9df99d0b10, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53)))),
    (0x20000000000020, .force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 8 59 (.force 47 32 (.fork 63 0 31)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004024088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004004020088,
     True.intro⟩

public theorem win_2002600040_4010008028 : Winning 28 0x2002600040 0x4010008028 :=
  nodePacked 0 1 false
    [(0x7767bb0b0c0c7f06, .force 7 52 (.force 17 29 (.force 23 20 (.force 51 34 (.force 55 39 (.fork 63 42 59)))))),
    (0x8980090e1030010, .force 20 23 (.force 49 13 (.force 60 40 (.force 63 42 (.force 61 62 (.force 57 53 (.fork 41 1 9))))))),
    (0x8000000000900000, .force 17 29 (.force 49 13 (.force 51 34 (.force 48 50 (.force 16 32 (.force 18 19 (.fork 26 30 31))))))),
    (0x400400000000, .force 7 52 (.force 13 49 (.force 20 23 (.force 29 17 (.force 60 40 (.force 61 45 (.fork 63 42 62)))))))]
    [7, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_40100080a8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44010008028,
     True.intro⟩

public theorem win_2002600040_4010008088 : Winning 28 0x2002600040 0x4010008088 :=
  nodePacked 11 0 false
    [(0xdddddd9fcd9d5515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x200, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x200020000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 59 42 (.force 27 43 (.force 26 24 (.fork 41 56 57)))))))),
    (0x200000000000000, .force 5 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))]
    [1, 5, 13, 17, 41, 49, 53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_401000808a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_40100080a8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_401000a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_4010028088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_24010008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_2004010008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_20004010008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_2000004010008088,
     True.intro⟩

public theorem win_2002600040_4020040088 : Winning 28 0x2002600040 0x4020040088 :=
  nodePacked 15 0 false
    [(0xfffeff9d40027f37, .force 23 20 (.force 19 28 (.force 31 27 (.fork 26 16 48)))),
    (0x9d990000, .force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12)))),
    (0x200000000, .force 48 26 (.force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_1004020040088,
     True.intro⟩

public theorem win_2002600040_4024000088 : Winning 28 0x2002600040 0x4024000088 :=
  nodePacked 15 0 false
    [(0x1, .force 5 53 (.force 13 49 (.force 14 12 (.force 2 10 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63))))))))),
    (0x2202000000003006, .force 23 20 (.force 5 53 (.force 19 28 (.force 31 27 (.force 63 47 (.fork 0 10 42)))))),
    (0xddd9ff9fd99f0b10, .force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12)))),
    (0x20000000000020, .force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 8 59 (.force 47 32 (.fork 63 0 31))))))),
    (0x400, .force 19 28 (.force 23 20 (.force 31 27 (.force 49 13 (.force 53 5 (.force 61 57 (.force 63 47 (.force 42 0 (.fork 62 2 60)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4024004088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_4004024000088,
     True.intro⟩

public theorem win_2002600040_4200040088 : Winning 28 0x2002600040 0x4200040088 :=
  nodePacked 48 0 false
    [(0xfffeff9d60027737, .force 19 28 (.force 23 20 (.force 31 27 (.fork 26 15 16)))),
    (0x800, .force 15 26 (.force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12))))),
    (0x9d990000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002641000_8000004080248,
     True.intro⟩

public theorem win_2002600040_4400000888 : Winning 28 0x2002600040 0x4400000888 :=
  nodePacked 15 0 false
    [(0xfffebb9b09907737, .force 17 29 (.force 19 28 (.force 26 48 (.fork 18 16 30)))),
    (0x10000f40f0000, .force 5 53 (.force 13 49 (.force 14 12 (.fork 10 0 2))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_44400000888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_404400000888,
     True.intro⟩

public theorem win_2002600040_4400008088 : Winning 28 0x2002600040 0x4400008088 :=
  nodePacked 11 0 false
    [(0xfff7bb1b40007737, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x800809d9d0000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20000, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 42 8 (.force 2 62 (.force 10 14 (.fork 26 24 58)))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 20 23 (.force 28 19 (.force 24 16 (.force 27 26 (.fork 59 42 43)))))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_44400008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_404400008088,
     True.intro⟩

public theorem win_2002600040_c008008010 : Winning 28 0x2002600040 0xc008008010 :=
  nodePacked 51 0 false
    [(0xedf74517a5976da7, .force 19 28 (.force 3 35 (.force 41 60 (.fork 9 12 57)))),
    (0x1000980850081008, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x200220000000200, .force 17 29 (.force 0 34 (.force 19 28 (.force 16 18 (.force 32 48 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_14000000888 : Winning 28 0x2002600040 0x14000000888 :=
  nodePacked 15 0 false
    [(0x22000000007427, .force 17 29 (.force 19 28 (.force 26 48 (.fork 18 16 30)))),
    (0xffddfe9ffd9f0310, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_14000008088 : Winning 28 0x2002600040 0x14000008088 :=
  nodePacked 11 0 false
    [(0xdddddc9fdd9d5515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000002222, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x20000, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 42 8 (.force 2 62 (.force 10 14 (.fork 26 24 58)))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 19 28 (.force 23 20 (.force 59 42 (.fork 27 31 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_24080000210 : Winning 28 0x2002600040 0x24080000210 :=
  nodePacked 44 0 false
    [(0xdd90d9d099d0dad, .force 29 17 (.force 13 49 (.force 45 61 (.force 46 47 (.force 12 63 (.force 15 14 (.fork 60 28 30))))))),
    (0x2002000000002002, .force 29 17 (.force 28 19 (.force 12 60 (.force 63 46 (.force 5 53 (.force 42 0 (.force 8 59 (.force 32 47 (.force 40 36 (.force 24 56 (.fork 20 16 23))))))))))),
    (0x10001000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 23 20 (.force 42 32 (.force 63 0 (.force 8 59 (.force 43 3 (.force 39 35 (.fork 7 52 55))))))))))),
    (0x4004e0026402c000, .force 28 19 (.force 60 12 (.force 53 5 (.force 52 7 (.force 54 55 (.force 57 51 (.fork 49 13 61))))))),
    (0x220000000000000, .force 29 17 (.force 13 49 (.force 28 19 (.force 12 60 (.force 15 14 (.force 46 63 (.fork 45 47 61))))))),
    (0x1000000000000000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 28 19 (.force 53 5 (.force 52 7 (.force 55 54 (.force 42 32 (.force 63 0 (.fork 59 8 51))))))))))),
    (0x8000000000000000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 28 19 (.force 60 12 (.force 15 30 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_24080000220 : Winning 28 0x2002600040 0x24080000220 :=
  nodePacked 35 0 false
    [(0x776775070c065d05, .force 19 28 (.force 3 51 (.force 7 52 (.force 23 20 (.force 43 63 (.fork 39 47 55)))))),
    (0x71010002, .force 13 49 (.force 23 20 (.force 7 52 (.force 39 55 (.force 43 47 (.force 3 63 (.force 15 11 (.fork 51 19 27)))))))),
    (0x80008, .force 17 29 (.force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 42 32 (.force 0 63 (.force 51 34 (.force 15 27 (.force 48 26 (.fork 49 13 50))))))))))),
    (0x880889000900010, .force 19 28 (.force 3 51 (.force 7 52 (.force 13 49 (.force 15 11 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 26 18 48))))))))),
    (0x10000000000080, .force 19 28 (.force 3 51 (.force 23 20 (.force 13 49 (.force 29 17 (.force 61 45 (.force 63 43 (.force 62 60 (.fork 42 0 2))))))))),
    (0x8000000008000, .force 17 29 (.force 49 13 (.force 1 33 (.force 7 52 (.force 23 20 (.force 39 55 (.force 28 19 (.force 47 43 (.force 42 32 (.force 2 62 (.fork 0 3 63))))))))))),
    (0x8000000000000000, .force 19 28 (.force 51 3 (.force 7 52 (.force 23 20 (.force 39 55 (.force 43 47 (.force 15 27 (.force 48 26 (.fork 49 13 50)))))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640800_82020204020000,
     True.intro⟩

end TicTacToe.Qubic
