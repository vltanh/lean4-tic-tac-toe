module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_1000000000000500 : Winning 30 0x200041 0x1000000000000500 :=
  nodePacked 38 1 false
    [(0xed27ff8fff0ff00e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))),
    (0x250003000d000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x8000000000000, .force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b0020000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_e0020000000000,
     True.intro⟩

public theorem win_200041_1000000000000600 : Winning 30 0x200041 0x1000000000000600 :=
  nodePacked 38 1 false
    [(0x6377fbbbd9dde0ae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8c00040426021000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b0020000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_d0020000000000,
     True.intro⟩

public theorem win_200041_1000000000000a00 : Winning 30 0x200041 0x1000000000000a00 :=
  nodePacked 10 1 false
    [(0x218001a022, .force 14 2 (.force 42 63 (.force 26 58 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25)))))))),
    (0xbfefbde7bde519c, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x6401000004000000, .force 2 14 (.force 3 1 (.force 5 15 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))),
    (0x40000000000, .force 2 14 (.force 3 1 (.force 5 15 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 51))))))))))),
    (0x8000000000000000, .force 2 14 (.force 3 1 (.force 5 15 (.force 4 7 (.force 12 8 (.force 37 53 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 22 54 62)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000c00 : Winning 30 0x200041 0x1000000000000c00 :=
  nodePacked 38 1 false
    [(0xf77bbbbdddde0ae, .force 42 63 (.force 34 46 (.force 4 55 (.force 51 17 (.fork 12 8 25))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))),
    (0xe000440422021000, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_e0020000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_d0020000000000,
     True.intro⟩

public theorem win_200041_1000000000001200 : Winning 30 0x200041 0x1000000000001200 :=
  nodePacked 38 1 false
    [(0x258001000502002, .force 63 42 (.force 4 55 (.force 5 7 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))),
    (0xed27ef8fef0fcd0c, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80002000000090, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 18 30 (.fork 48 32 33)))))))))),
    (0x800020, .force 54 22 (.force 63 42 (.force 55 4 (.force 53 52 (.force 48 58 (.force 16 32 (.force 26 31 (.force 50 14 (.fork 51 49 59)))))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10022200000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10222000000000,
     True.intro⟩

public theorem win_200041_1000000000001400 : Winning 30 0x200041 0x1000000000001400 :=
  nodePacked 38 1 false
    [(0xed27ef8fef0feb0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x2000000020, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 3 43 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))))),
    (0x208000000800080, .force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0x500000, .force 4 55 (.force 42 63 (.force 46 34 (.force 5 7 (.force 37 53 (.force 39 36 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))),
    (0x1000000000, .force 63 42 (.force 22 54 (.force 4 55 (.force 7 5 (.force 23 20 (.force 3 43 (.force 15 11 (.force 31 47 (.force 26 16 (.fork 37 48 52)))))))))),
    (0x10000000000000, .force 4 55 (.force 5 7 (.force 54 22 (.force 37 53 (.force 39 36 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 51 27 (.fork 34 17 46)))))))))))]
    [4, 28, 44, 54, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80022000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80022200000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80222000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80022000000800,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80022000000400,
     True.intro⟩

public theorem win_200041_1000000000002200 : Winning 30 0x200041 0x1000000000002200 :=
  nodePacked 5 1 false
    [(0x6bde7bdefbde509e, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x21802100010100, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x400000004008c00, .force 4 7 (.force 38 55 (.force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))),
    (0x8000040000000000, .force 4 7 (.force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000002400 : Winning 30 0x200041 0x1000000000002400 :=
  nodePacked 12 1 false
    [(0x7f7fbbbddddcaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8000000000010, .force 3 9 (.force 1 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 17 25 (.force 23 43 (.force 33 49 (.force 37 45 (.force 48 18 (.fork 53 5 58))))))))))),
    (0x100, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 7 5 (.force 22 54 (.force 57 41 (.force 20 23 (.fork 52 36 37))))))))))),
    (0xe800040420020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x2000000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))),
    (0x4000000000, .force 8 4 (.force 3 9 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 2 1 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000004200 : Winning 30 0x200041 0x1000000000004200 :=
  nodePacked 38 1 false
    [(0x6777fbbbddddacae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000004400 : Winning 30 0x200041 0x1000000000004400 :=
  nodePacked 12 1 false
    [(0x7f3fbbbd9ddaaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8000000000010, .force 3 9 (.force 1 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 17 25 (.force 23 43 (.force 33 49 (.force 37 45 (.force 48 18 (.fork 53 5 58))))))))))),
    (0x100, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 1 61 (.force 5 13 (.force 4 7 (.fork 38 51 55))))))))),
    (0x6804040426020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))),
    (0x4000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000000000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000008200 : Winning 30 0x200041 0x1000000000008200 :=
  nodePacked 38 1 false
    [(0x6777dbbb9ddd6cae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 12 8 (.force 63 42 (.force 48 58 (.force 36 24 (.force 20 52 (.fork 22 23 54)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10024800000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10124000000000,
     True.intro⟩

public theorem win_200041_1000000000008400 : Winning 30 0x200041 0x1000000000008400 :=
  nodePacked 12 1 false
    [(0x7f75bbb1ddd6aae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 3 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51))))))),
    (0x100, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 9 1 3))))))))),
    (0xe8008404a2020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x4000000000, .force 8 4 (.force 3 9 (.force 2 1 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.fork 22 28 62))))))))),
    (0x8000000000000, .force 4 8 (.force 5 7 (.force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8000008008400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8008000008400,
     True.intro⟩

public theorem win_200041_1000000000010200 : Winning 30 0x200041 0x1000000000010200 :=
  nodePacked 38 1 false
    [(0x6777fbbbdddcecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000010400 : Winning 30 0x200041 0x1000000000010400 :=
  nodePacked 22 1 false
    [(0xed27ff0fff0efb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 38 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.fork 7 4 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000020200 : Winning 30 0x200041 0x1000000000020200 :=
  nodePacked 22 1 false
    [(0xed27ff0fff0dfd0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x100000000000b0, .force 23 20 (.force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))))),
    (0x3000900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 42 63 (.force 62 2 (.force 46 34 (.force 14 30 (.force 15 13 (.fork 5 7 10))))))))),
    (0x2c800c000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000020400 : Winning 30 0x200041 0x1000000000020400 :=
  nodePacked 22 1 false
    [(0xed27ff0fff0dfb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x100000000000b0, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 1 2 (.force 12 9 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))))),
    (0x3000900000, .force 38 54 (.force 4 55 (.force 7 5 (.force 12 8 (.force 3 9 (.force 11 15 (.force 42 63 (.fork 2 1 62)))))))),
    (0x2c800c000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 7 4 (.fork 37 52 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000040200 : Winning 30 0x200041 0x1000000000040200 :=
  nodePacked 38 1 false
    [(0x6777ebbbcdd9edae, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.force 37 15 (.fork 53 5 58))))))))))),
    (0x8800140432021000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 63 42 (.force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000040400 : Winning 30 0x200041 0x1000000000040400 :=
  nodePacked 38 1 false
    [(0xed27ff8fff0bfb0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.force 29 46 (.fork 25 17 51))))))),
    (0x250003000d000a0, .force 4 55 (.force 12 8 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000080200 : Winning 30 0x200041 0x1000000000080200 :=
  nodePacked 38 1 false
    [(0x6777fbbbddd5ecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x8800040422021100, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000080400 : Winning 30 0x200041 0x1000000000080400 :=
  nodePacked 22 1 false
    [(0xed07ff8fff07fb0e, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0xb00030009000b0, .force 38 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.fork 7 4 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000100200 : Winning 30 0x200041 0x1000000000100200 :=
  nodePacked 26 1 false
    [(0x6bde7bde7bce7d9e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.fork 34 17 46))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 36 24 (.fork 38 39 55)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000100400 : Winning 30 0x200041 0x1000000000100400 :=
  nodePacked 38 1 false
    [(0xf77bbbbddcdeaae, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x2001100, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.force 44 41 (.fork 46 34 45))))))))),
    (0xe000440420020000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 9 3 (.force 13 1 (.fork 25 49 51))))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000400200 : Winning 30 0x200041 0x1000000000400200 :=
  nodePacked 4 1 false
    [(0x777b9bbdd9deca6, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))),
    (0x888404422021100, .force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0xe000040000000000, .force 5 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25)))))))]
    [3, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_1000000000400208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_1000020000400200,
     True.intro⟩

public theorem win_200041_1000000000400400 : Winning 30 0x200041 0x1000000000400400 :=
  nodePacked 38 1 false
    [(0xf77b9bbdd9deaa6, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.force 2 1 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x2001100, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.force 46 34 (.fork 44 41 45))))))))),
    (0x4000440420020000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 25 51 (.force 13 49 (.fork 9 1 3))))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3))))))))),
    (0xa000000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 12 8 (.force 51 25 (.force 15 27 (.force 13 14 (.fork 9 1 3)))))))))]
    [3, 41] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80020000400008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1080020000000008,
     True.intro⟩

public theorem win_200041_1000000000800200 : Winning 30 0x200041 0x1000000000800200 :=
  nodePacked 26 1 false
    [(0x6bde7bde73567d9e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x802188098020, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25)))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 36 24 (.fork 38 39 55)))))))),
    (0x421000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000800400 : Winning 30 0x200041 0x1000000000800400 :=
  nodePacked 38 1 false
    [(0x6377fbbbd95deaae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0xc80000004000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x8000422021100, .force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0x40000000000, .force 4 55 (.force 7 5 (.force 12 8 (.force 3 9 (.force 11 15 (.force 1 2 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))))),
    (0x8000000000000000, .force 4 55 (.force 7 5 (.force 12 8 (.force 3 9 (.force 11 15 (.force 1 2 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000001000200 : Winning 30 0x200041 0x1000000001000200 :=
  nodePacked 38 1 false
    [(0x6777fbbbdcddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000001000400 : Winning 30 0x200041 0x1000000001000400 :=
  nodePacked 22 1 false
    [(0xed07ff8ffe0ffb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 38 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 7 4 (.fork 37 52 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000002000200 : Winning 30 0x200041 0x1000000002000200 :=
  nodePacked 4 1 false
    [(0xda005000d02002, .force 5 7 (.force 12 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0xed25fd8ffd0fdd0c, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x20, .force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 39 36 (.force 15 27 (.fork 7 11 52))))))))))))))),
    (0x2000000080, .force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 18 30 (.fork 48 32 33)))))))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_1000020002000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_1200000002000200,
     True.intro⟩

public theorem win_200041_1000000004000200 : Winning 30 0x200041 0x1000000004000200 :=
  nodePacked 38 1 false
    [(0xed27ff0ffb0ffd0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x25000b000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 15 10 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000004000400 : Winning 30 0x200041 0x1000000004000400 :=
  nodePacked 38 1 false
    [(0xf77bbbbd9ddeaae, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x80000000000010, .force 42 63 (.force 22 54 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0xe000400422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 42 63 (.force 34 46 (.force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 36 39 (.force 32 47 (.force 44 40 (.fork 35 33 41))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8088020000000000,
     True.intro⟩

public theorem win_200041_1000000008000200 : Winning 30 0x200041 0x1000000008000200 :=
  nodePacked 38 1 false
    [(0xf77bbbbd5ddecae, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0xe000440422021100, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 63 42 (.force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000008000400 : Winning 30 0x200041 0x1000000008000400 :=
  nodePacked 38 1 false
    [(0xed27ff8ff70ffb0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 22 54 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x250003000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000010000200 : Winning 30 0x200041 0x1000000010000200 :=
  nodePacked 38 1 false
    [(0x6777ebbbcdddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x8800040422020100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10022200000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10220200000000,
     True.intro⟩

public theorem win_200041_1000000010000400 : Winning 30 0x200041 0x1000000010000400 :=
  nodePacked 12 1 false
    [(0x7f7fbbbcdddeaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 1 61 (.force 13 5 (.force 15 14 (.force 31 47 (.force 26 16 (.fork 37 48 49))))))))))),
    (0x6800040422020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))),
    (0x4000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000000000000, .force 4 8 (.force 7 5 (.force 3 9 (.force 11 15 (.force 55 38 (.force 63 42 (.fork 23 39 43))))))),
    (0x8000000000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000020000200 : Winning 30 0x200041 0x1000000020000200 :=
  nodePacked 38 1 false
    [(0xed27ff0fdf0ffd0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x25000b000d000a0, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000020000400 : Winning 30 0x200041 0x1000000020000400 :=
  nodePacked 4 1 false
    [(0xed27ff8fdf0ffb0e, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x250003000d000a0, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88004000000000, .force 12 8 (.force 63 42 (.force 9 3 (.force 5 7 (.force 13 1 (.force 15 14 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000040000200 : Winning 30 0x200041 0x1000000040000200 :=
  nodePacked 38 1 false
    [(0x6777dbbb9ddd6cae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 63 42 (.force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))]
    [15, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10024800000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10120800000000,
     True.intro⟩

public theorem win_200041_1000000040000400 : Winning 30 0x200041 0x1000000040000400 :=
  nodePacked 38 1 false
    [(0xed27df8fbf0f7b0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x250003000d000a0, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [15, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80024800000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80120800000000,
     True.intro⟩

public theorem win_200041_1000000080000200 : Winning 30 0x200041 0x1000000080000200 :=
  nodePacked 38 1 false
    [(0x6777fbbb5dddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000080000400 : Winning 30 0x200041 0x1000000080000400 :=
  nodePacked 22 1 false
    [(0xed07ff8f7f0ffb0e, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x280000000000010, .force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.force 29 46 (.force 25 17 (.fork 38 51 54))))))),
    (0x300030009000a0, .force 63 42 (.force 38 54 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29)))))),
    (0x48004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 7 4 (.fork 37 52 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000100000200 : Winning 30 0x200041 0x1000000100000200 :=
  nodePacked 38 1 false
    [(0xf77bbbaddddecae, .force 42 63 (.force 34 46 (.force 4 55 (.force 51 17 (.fork 12 8 25))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0xe000440422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000100000400 : Winning 30 0x200041 0x1000000100000400 :=
  nodePacked 22 1 false
    [(0xed07ff8eff0ffb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 38 54 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.fork 7 4 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000200000200 : Winning 30 0x200041 0x1000000200000200 :=
  nodePacked 38 1 false
    [(0x6777ebb9cdddedae, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800140432021000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 54 22 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000200000400 : Winning 30 0x200041 0x1000000200000400 :=
  nodePacked 38 1 false
    [(0xed07ff8dff0ffb0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 22 54 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x270003000d000a0, .force 4 55 (.force 12 8 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 3 (.fork 13 1 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000400000200 : Winning 30 0x200041 0x1000000400000200 :=
  nodePacked 38 1 false
    [(0x6777bbbbdddde0ae, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x8800440022021d00, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000400000400 : Winning 30 0x200041 0x1000000400000400 :=
  nodePacked 12 1 false
    [(0x6537bbbbdddde0ae, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000010, .force 3 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51))))))),
    (0x8800440022020800, .force 9 3 (.force 4 8 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x248004000000000, .force 9 3 (.force 42 63 (.force 4 8 (.force 5 7 (.force 13 1 (.force 15 14 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8010000000404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8010000000440,
     True.intro⟩

public theorem win_200041_1000000800000200 : Winning 30 0x200041 0x1000000800000200 :=
  nodePacked 38 1 false
    [(0x6777ebb3cdddedae, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x8800140432021000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000800000400 : Winning 30 0x200041 0x1000000800000400 :=
  nodePacked 22 1 false
    [(0xed27ff07ff0ffb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 38 54 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.fork 7 4 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000001000000200 : Winning 30 0x200041 0x1000001000000200 :=
  nodePacked 22 1 false
    [(0x6527fbabdd8decae, .force 63 42 (.force 38 54 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29)))))),
    (0x10000000001010, .force 20 23 (.force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0xac8004422020100, .force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 10 14 (.force 5 15 (.force 37 53 (.fork 7 4 52)))))))),
    (0x8000000000100000, .force 38 54 (.force 4 55 (.force 5 7 (.force 12 8 (.force 51 25 (.force 34 17 (.force 10 15 (.force 2 14 (.fork 42 46 62))))))))),
    (0x40000000000, .force 23 20 (.force 38 54 (.force 4 55 (.force 5 7 (.force 12 8 (.force 10 15 (.force 2 14 (.force 3 1 (.force 63 43 (.force 29 46 (.fork 25 17 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000001000000400 : Winning 30 0x200041 0x1000001000000400 :=
  nodePacked 38 1 false
    [(0x6366ebabc8cdebae, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x90000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x2001000, .force 63 42 (.force 22 54 (.force 4 55 (.force 7 5 (.force 23 20 (.force 3 43 (.force 15 11 (.force 31 47 (.force 26 16 (.fork 37 48 52)))))))))),
    (0x8c01140435120000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 9 3 (.force 13 1 (.fork 25 49 51))))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000002000000200 : Winning 30 0x200041 0x1000002000000200 :=
  nodePacked 38 1 false
    [(0x67773b9edddde0ae, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x80000000000c10, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x808c00122021100, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))),
    (0x40000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 5 7 (.force 12 8 (.force 10 15 (.force 2 14 (.force 3 1 (.force 63 43 (.force 29 46 (.fork 25 17 51))))))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 5 7 (.force 12 8 (.force 51 25 (.force 34 17 (.force 10 15 (.force 2 14 (.fork 42 46 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000002000000400 : Winning 30 0x200041 0x1000002000000400 :=
  nodePacked 38 1 false
    [(0x63776b9ac9ddebae, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x1000, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 3 43 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))))),
    (0x800100432020000, .force 22 54 (.force 23 20 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x400840104000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 25 51 (.force 9 3 (.force 1 13 (.fork 41 57 61))))))),
    (0x8000000000000, .force 4 55 (.force 7 5 (.force 12 8 (.force 3 9 (.force 11 15 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))),
    (0x8000000000000000, .force 4 55 (.force 7 5 (.force 12 8 (.force 3 9 (.force 11 15 (.force 1 2 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000004000000200 : Winning 30 0x200041 0x1000004000000200 :=
  nodePacked 12 1 false
    [(0xbde7b9e7bde600e, .force 4 8 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x6000000080010000, .force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.force 3 1 (.force 53 37 (.force 63 42 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52))))))))))),
    (0x4000000, .force 4 8 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 40 44 (.force 41 43 (.force 45 33 (.force 61 1 (.force 13 29 (.fork 15 10 14))))))))))))),
    (0x400800000000000, .force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.force 3 1 (.force 37 53 (.force 63 42 (.force 23 43 (.force 20 22 (.force 36 52 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 29 25 46)))))))))))))))]
    [4, 5, 7, 8, 10, 11, 15, 32, 37, 42, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000000042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000002040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000000044,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020d_8020000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000004040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020100000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8022000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8060000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_9020000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_28020000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8008020000000040,
     True.intro⟩

public theorem win_200041_1000004000000400 : Winning 30 0x200041 0x1000004000000400 :=
  nodePacked 12 1 false
    [(0x20000000000802, .force 8 4 (.force 3 9 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 28 22 (.force 24 20 (.fork 26 27 31))))))))))),
    (0x419599bbd99d4004, .force 9 3 (.force 4 8 (.force 63 42 (.force 5 7 (.force 1 13 (.force 41 61 (.force 25 57 (.fork 29 17 46)))))))),
    (0x8, .force 4 8 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 36 24 (.force 20 52 (.force 40 44 (.force 23 22 (.force 41 43 (.force 45 33 (.force 61 1 (.fork 13 14 29))))))))))))))),
    (0x2000440a0a0, .force 3 9 (.force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.force 51 34 (.force 1 2 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))),
    (0x2a4a600422020000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x40000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 39))))))))))),
    (0x8400000000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 27 39 (.fork 26 24 48)))))))))))]
    [4, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8020000000402,
     moveForcesPacked 3 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201049_1000004000000700),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020d_8020000000442),
     True.intro⟩

public theorem win_200041_1000008000000200 : Winning 30 0x200041 0x1000008000000200 :=
  nodePacked 38 1 false
    [(0x6777fb3bddddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 54 22 (.force 63 42 (.force 55 4 (.force 53 52 (.force 48 58 (.force 16 32 (.force 26 31 (.fork 37 5 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000008000000400 : Winning 30 0x200041 0x1000008000000400 :=
  nodePacked 22 1 false
    [(0xed07ff0fff0ffb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 38 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.fork 7 4 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000010000000200 : Winning 30 0x200041 0x1000010000000200 :=
  nodePacked 26 1 false
    [(0x6bde60ce7bde7d9e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.fork 34 17 46))))))))),
    (0x9a3180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 38 55 (.fork 36 24 39)))))))),
    (0x421000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000010000000400 : Winning 30 0x200041 0x1000010000000400 :=
  nodePacked 38 1 false
    [(0xed27fe8fff0ffb0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x250003000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000020000000200 : Winning 30 0x200041 0x1000020000000200 :=
  nodePacked 25 1 false
    [(0x7f7e9b3dd9deca6, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x10, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 12 (.force 22 54 (.force 23 20 (.force 39 7 (.force 27 15 (.fork 19 28 31)))))))))),
    (0x2000040000000100, .force 17 29 (.force 51 34 (.force 38 12 (.force 22 54 (.force 20 23 (.force 28 19 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))))),
    (0x1000, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 39 7 (.force 27 15 (.fork 19 28 31)))))))))),
    (0x4c00020000, .force 42 63 (.force 8 59 (.force 4 12 (.force 5 7 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))),
    (0x8100000000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))),
    (0xc800000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))))]
    [3, 22, 29] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_1000020010400000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_1000020010000008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_1000020010000100,
     True.intro⟩

public theorem win_200041_1000020000000400 : Winning 30 0x200041 0x1000020000000400 :=
  nodePacked 38 1 false
    [(0xed07fd8fff0ffb0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x2700030009000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3))))))))),
    (0x80000000000000, .force 22 54 (.force 20 23 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 4 8 (.force 7 5 (.fork 52 36 37)))))))))]
    [4, 22] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1080020000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1080020000000008,
     True.intro⟩

public theorem win_200041_1000040000000200 : Winning 30 0x200041 0x1000040000000200 :=
  nodePacked 38 1 false
    [(0xed27fb0fff0ffd0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x200001000500000, .force 4 55 (.force 5 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 14 50 (.fork 12 8 13))))))),
    (0xa000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 5 7 (.force 12 8 (.force 10 15 (.force 2 14 (.force 3 1 (.force 63 43 (.force 29 46 (.fork 25 17 51))))))))))),
    (0x58000000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 10 15 (.force 14 2 (.force 26 50 (.force 16 31 (.force 48 32 (.force 36 24 (.fork 37 39 53))))))))))]
    [4, 5, 7, 23, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8010020000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8010020000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8010020000000040,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8010020000000004,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8010020000000400,
     True.intro⟩

public theorem win_200041_1000040000000400 : Winning 30 0x200041 0x1000040000000400 :=
  nodePacked 38 1 false
    [(0xe907fb8ffb0ffb0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xa0, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 9 3 (.force 25 51 (.force 57 41 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))))),
    (0x1000500000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 25 51 (.force 13 49 (.fork 9 1 3))))))),
    (0x270002000800000, .force 4 55 (.force 7 5 (.force 12 8 (.force 3 9 (.force 11 15 (.force 1 2 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 9 3 (.force 13 1 (.force 15 14 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 25 17 49))))))))))))]
    [4, 26, 55, 58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8080020000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8088020000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8080020000000400,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8880020000000000,
     True.intro⟩

public theorem win_200041_1000080000000200 : Winning 30 0x200041 0x1000080000000200 :=
  nodePacked 26 1 false
    [(0x6bde70de7bde7d9e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x832180018020, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25)))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 36 24 (.fork 38 39 55)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
