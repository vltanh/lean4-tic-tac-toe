module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2800b_20080210004 : Winning 28 0x2800b 0x20080210004 :=
  nodePacked 26 4 false
    [(0xfffcfddd7bd87ff0, .force 33 49 (.fork 48 18 37)),
    (0x3002200040000, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_20400200084 : Winning 28 0x2800b 0x20400200084 :=
  nodePacked 37 4 false
    [(0xfefafdd0fbd07770, .force 48 26 (.force 16 32 (.fork 18 19 33))),
    (0x101000004090800, .force 49 33 (.force 13 25 (.fork 5 9 10))),
    (0xb00000000, .force 5 10 (.force 13 9 (.force 25 49 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20200100b_20400240104,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20200100b_4020000240104,
     True.intro⟩

public theorem win_2800b_20400240004 : Winning 28 0x2800b 0x20400240004 :=
  nodePacked 50 4 false
    [(0x1090, .force 5 10 (.force 13 9 (.force 49 33 (.force 48 51 (.fork 37 25 26))))),
    (0x6660, .force 49 33 (.force 51 48 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0xfffbfdfbffd90100, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))),
    (0x800, .force 49 33 (.force 5 10 (.force 9 13 (.force 6 12 (.force 51 48 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 4 55))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_2020000200084 : Winning 28 0x2800b 0x2020000200084 :=
  nodePacked 12 4 false
    [(0xfffdfdffffdd0910, .force 5 10 (.fork 9 6 13)),
    (0x6460, .force 51 34 (.force 19 35 (.force 18 16 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 48 26 33))))))),
    (0x200, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_4020400200004 : Winning 28 0x2800b 0x4020400200004 :=
  nodePacked 18 4 false
    [(0xfff8fdf9ffd97ff0, .fork 33 48 49),
    (0x3000200000000, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_8000070000004 : Winning 28 0x2800b 0x8000070000004 :=
  nodePacked 31 4 false
    [(0x3ff0, .force 33 49 (.force 48 18 (.force 16 32 (.fork 26 21 37)))),
    (0xfff7ffff0ffd4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_80000e0000004 : Winning 28 0x2800b 0x80000e0000004 :=
  nodePacked 28 4 false
    [(0x3770, .force 33 49 (.force 48 18 (.force 7 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x880, .force 33 49 (.force 48 18 (.force 16 32 (.force 24 20 (.force 5 10 (.force 9 13 (.fork 12 6 36))))))),
    (0xfff7ffff0ffd4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_1048000020000004 : Winning 28 0x2800b 0x1048000020000004 :=
  nodePacked 57 4 false
    [(0x1990, .force 49 33 (.force 5 10 (.force 9 13 (.force 61 53 (.fork 41 21 25))))),
    (0x2660, .force 33 49 (.force 48 18 (.force 37 26 (.force 32 16 (.force 42 47 (.force 21 63 (.fork 41 45 61))))))),
    (0xedb7ffffdffd4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_1208000020000004 : Winning 28 0x2800b 0x1208000020000004 :=
  nodePacked 54 4 false
    [(0x1b90, .force 5 10 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))),
    (0x2460, .force 33 49 (.force 48 18 (.force 37 26 (.force 32 16 (.force 42 47 (.force 21 63 (.fork 41 45 61))))))),
    (0xedb7ffffdffd4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_8088000000100004 : Winning 28 0x2800b 0x8088000000100004 :=
  nodePacked 59 4 false
    [(0x7ef0, .force 33 49 (.force 48 18 (.force 32 16 (.force 34 35 (.force 37 26 (.force 42 47 (.force 25 8 (.force 41 45 (.fork 21 29 61))))))))),
    (0x7777ffffffed0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_8088000040000004 : Winning 28 0x2800b 0x8088000040000004 :=
  nodePacked 59 4 false
    [(0x7670, .force 33 49 (.force 48 18 (.force 7 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x880, .force 10 5 (.force 33 49 (.force 48 18 (.force 26 37 (.force 16 32 (.force 42 58 (.force 25 8 (.fork 21 29 31)))))))),
    (0x7777ffffbffd0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_8808000000100004 : Winning 28 0x2800b 0x8808000000100004 :=
  nodePacked 55 4 false
    [(0x80008007670, .force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x880, .force 5 10 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))),
    (0x7777f7fff7ed0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_8808000040000004 : Winning 28 0x2800b 0x8808000040000004 :=
  nodePacked 55 4 false
    [(0x7670, .force 7 11 (.force 23 39 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))),
    (0x80008000880, .force 5 10 (.force 33 49 (.force 48 18 (.force 26 37 (.force 16 32 (.force 21 31 (.force 4 38 (.force 12 8 (.fork 9 6 13))))))))),
    (0x7777f7ffb7fd0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28049_400022001020 : Winning 28 0x28049 0x400022001020 :=
  nodePacked 63 1 false
    [(0x7777b73bd57d6716, .force 7 11 (.force 23 43 (.force 39 55 (.fork 51 27 34)))),
    (0x880088408800880, .force 2 1 (.force 10 14 (.force 42 21 (.force 26 58 (.force 47 31 (.fork 37 32 48)))))),
    (0x4000000000, .force 51 34 (.force 42 21 (.force 27 39 (.force 11 7 (.fork 59 43 55)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2004684000_2004082003000,
     True.intro⟩

public theorem win_28049_400022201000 : Winning 28 0x28049 0x400022201000 :=
  nodePacked 63 1 false
    [(0x7ff7bfbfdddd6306, .force 7 11 (.fork 5 4 10)),
    (0xcb0, .force 31 47 (.force 23 43 (.force 51 34 (.fork 27 19 39))))]
    [38, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_6002612000_700000400d000),
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2004684000_200400200b000,
     True.intro⟩

public theorem win_28049_8000022001020 : Winning 28 0x28049 0x8000022001020 :=
  nodePacked 38 1 false
    [(0x40200006606, .force 7 11 (.force 22 54 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))),
    (0xdb7999d9d9d0990, .force 2 1 (.force 14 10 (.force 22 54 (.force 60 41 (.force 30 45 (.fork 62 42 46)))))),
    (0x7240222040600000, .force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.force 48 33 (.fork 16 19 32))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001409_1202040008200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001409_1001202000008200,
     True.intro⟩

public theorem win_28049_8000022201000 : Winning 28 0x28049 0x8000022201000 :=
  nodePacked 38 1 false
    [(0x7ff7bfbfdddd6306, .force 7 11 (.fork 5 4 10)),
    (0xcb0, .force 22 54 (.force 1 2 (.force 60 41 (.force 33 49 (.force 30 45 (.fork 18 26 48))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001409_1222040008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001409_1001222000008000,
     True.intro⟩

public theorem win_28049_8000000022001020 : Winning 28 0x28049 0x8000000022001020 :=
  nodePacked 46 1 false
    [(0x3000900090006, .force 34 51 (.force 38 42 (.force 22 54 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 14 50 62))))))),
    (0x7ff4bff0ddf06f90, .force 51 34 (.force 19 35 (.force 1 2 (.force 18 16 (.fork 33 48 49))))),
    (0x600040000, .force 7 11 (.force 2 1 (.force 14 10 (.force 62 30 (.force 22 42 (.force 37 52 (.force 38 54 (.fork 26 48 50))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001409_1001202000008200,
     True.intro⟩

public theorem win_28049_8000000022201000 : Winning 28 0x28049 0x8000000022201000 :=
  nodePacked 46 1 false
    [(0x7ff7bfbfdddd6306, .force 7 11 (.fork 5 4 10)),
    (0x4000000cb0, .force 51 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001409_1001222000008000,
     True.intro⟩

public theorem win_28409_2020201020 : Winning 28 0x28409 0x2020201020 :=
  nodePacked 53 1 false
    [(0x7000386052006, .force 7 11 (.force 51 34 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))),
    (0x7fd0bfd059d84bd0, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 1 2 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))),
    (0x800000000, .force 1 2 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 34 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))),
    (0x8000000000000, .force 1 2 (.force 33 49 (.force 48 18 (.force 63 58 (.force 47 31 (.force 43 23 (.force 35 39 (.fork 32 16 34))))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_184600010_801000002010101,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_184600010_1040002010101,
     True.intro⟩

public theorem win_28409_400020201020 : Winning 28 0x28409 0x400020201020 :=
  nodePacked 63 1 false
    [(0x77573753d75d6356, .force 7 11 (.force 23 43 (.force 55 39 (.fork 51 34 59)))),
    (0x880888808800880, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8000400000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 1 2 (.fork 33 48 49))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2004614000_800200008200a000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2004614000_280008200a000,
     True.intro⟩

public theorem win_28409_20000020201020 : Winning 28 0x28409 0x20000020201020 :=
  nodePacked 37 1 false
    [(0x7fdebfdcdbd06bd6, .force 48 26 (.force 16 32 (.fork 18 19 33))),
    (0x10003040d0000, .force 2 1 (.force 7 11 (.force 6 14 (.force 34 51 (.force 22 52 (.force 42 62 (.fork 38 46 54)))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202001049_200220040008200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202001049_1200220000008200,
     True.intro⟩

public theorem win_28409_8000000020201020 : Winning 28 0x28409 0x8000000020201020 :=
  nodePacked 46 1 false
    [(0x6, .force 51 34 (.force 11 7 (.force 35 19 (.force 39 27 (.force 47 43 (.force 45 44 (.force 60 30 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))))))),
    (0x7fd0bfd1dfd06bd0, .force 51 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x7000a000d0000, .force 2 1 (.force 14 6 (.force 34 51 (.force 62 30 (.fork 42 22 38))))),
    (0x8000400000000, .force 2 1 (.force 7 11 (.force 14 6 (.force 62 30 (.force 22 42 (.force 41 60 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001049_1000220002008200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001049_1200220000008200,
     True.intro⟩

public theorem win_29003_2000022200200000 : Winning 28 0x29003 0x2000022200200000 :=
  nodePacked 45 2 false
    [(0xdfffddddffdd09dc, .force 5 10 (.fork 13 9 14)),
    (0x6600, .force 2 3 (.force 34 51 (.force 18 50 (.force 60 30 (.force 28 44 (.force 20 40 (.fork 16 19 24)))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_220003009_2222002000200,
     True.intro⟩

public theorem win_29003_2000220200200000 : Winning 28 0x29003 0x2000220200200000 :=
  nodePacked 37 2 false
    [(0xdfffddddffdd09dc, .force 13 14 (.fork 5 9 10)),
    (0x4620, .force 51 34 (.force 39 27 (.fork 38 25 36)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20200900a_2000020020222000,
     True.intro⟩

public theorem win_29011_4200200120 : Winning 28 0x29011 0x4200200120 :=
  nodePacked 37 1 false
    [(0xf7f0bb90f9dd0ece, .force 13 14 (.force 51 34 (.force 49 25 (.fork 48 26 50)))),
    (0x2006000, .force 51 34 (.force 27 39 (.force 48 26 (.force 50 49 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x800440900000000, .force 13 14 (.force 25 49 (.force 26 48 (.force 27 24 (.fork 51 34 39))))),
    (0xe000400000000, .force 14 13 (.force 48 26 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))]
    [26, 48] (by decide +kernel)
    ⟨moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20200d808_24004022280),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009808_8020004020280,
     True.intro⟩

public theorem win_29011_4200200140 : Winning 28 0x29011 0x4200200140 :=
  nodePacked 20 1 false
    [(0xefaeeeacfe8c6eae, .force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44)))),
    (0x11001100010000, .force 5 10 (.force 14 13 (.force 60 40 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x1000000, .force 5 10 (.force 14 13 (.force 52 36 (.force 60 40 (.force 56 48 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))))),
    (0x10000000000, .force 5 10 (.force 14 13 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))))),
    (0x100000000000, .force 5 10 (.force 14 13 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 40 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))))),
    (0x1000000000000000, .force 5 10 (.force 36 52 (.force 34 51 (.force 48 24 (.force 16 32 (.force 18 19 (.force 13 14 (.force 2 50 (.force 26 37 (.fork 1 3 9))))))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12800b_21002200204,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12800b_200021000200204,
     True.intro⟩

public theorem win_29011_4200200180 : Winning 28 0x29011 0x4200200180 :=
  nodePacked 60 1 false
    [(0xefeeeca46acc6e6e, .force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))),
    (0x11111011110000, .force 13 14 (.force 5 10 (.force 9 1 (.force 51 34 (.force 57 54 (.force 41 25 (.fork 3 6 22))))))),
    (0x20984000000, .force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29011_4200200300 : Winning 28 0x29011 0x4200200300 :=
  nodePacked 60 1 false
    [(0xeeeeeeadeec860e6, .force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))),
    (0x111011001150008, .force 44 28 (.force 13 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0x800, .force 10 5 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x10000000, .force 13 14 (.force 45 30 (.force 20 40 (.force 52 36 (.force 51 34 (.force 54 57 (.force 55 53 (.force 63 59 (.fork 29 46 61))))))))),
    (0x100000000000, .force 51 34 (.force 13 14 (.force 57 54 (.force 45 30 (.force 61 29 (.force 49 53 (.force 37 25 (.fork 48 26 50))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_8004000010110008,
     True.intro⟩

public theorem win_29011_4200200500 : Winning 28 0x29011 0x4200200500 :=
  nodePacked 60 1 false
    [(0xeeeeeeadeec860e6, .force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))),
    (0x111011001150008, .force 14 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))),
    (0x10000000, .force 20 40 (.force 30 45 (.force 14 13 (.force 52 36 (.force 51 34 (.force 54 57 (.force 55 53 (.force 63 59 (.fork 62 46 61))))))))),
    (0x100000000000, .force 20 40 (.force 30 45 (.force 14 13 (.force 36 52 (.force 24 48 (.force 28 16 (.force 46 62 (.fork 29 31 63))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_8004000010110008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_8004000011100008,
     True.intro⟩

public theorem win_29011_4200202100 : Winning 28 0x29011 0x4200202100 :=
  nodePacked 3 1 false
    [(0xffffffbdffdd4006, .force 5 10 (.fork 6 7 9)),
    (0x660, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0x880, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 37 (.force 22 30 (.force 42 62 (.fork 10 5 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29011_4200204100 : Winning 28 0x29011 0x4200204100 :=
  nodePacked 60 1 false
    [(0xeeeaeeadeac82ee6, .force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))),
    (0x111010001100008, .force 51 34 (.force 28 44 (.force 27 39 (.force 30 45 (.force 31 29 (.force 19 23 (.force 22 25 (.fork 18 16 26)))))))),
    (0x10050000, .force 20 40 (.force 30 45 (.force 5 10 (.force 52 36 (.force 51 34 (.force 54 57 (.force 55 53 (.force 39 27 (.fork 7 6 23))))))))),
    (0x1000000000, .force 5 10 (.force 45 30 (.force 20 40 (.force 44 28 (.force 6 7 (.force 9 3 (.force 13 1 (.force 46 47 (.fork 29 61 63))))))))),
    (0x100000000000, .force 51 34 (.force 5 10 (.force 20 40 (.force 57 54 (.force 36 52 (.force 24 48 (.force 16 28 (.force 6 7 (.force 19 18 (.fork 3 9 35))))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_8004000020101008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_8004400020100008,
     True.intro⟩

public theorem win_29028_8000400000013 : Winning 28 0x29028 0x8000400000013 :=
  nodePacked 37 2 false
    [(0xffd5ffdbdddd0fc4, .force 13 14 (.force 21 53 (.fork 25 29 49))),
    (0x22000022206000, .force 48 26 (.force 7 11 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_8000400000211 : Winning 28 0x29028 0x8000400000211 :=
  nodePacked 37 1 false
    [(0xffd5ffdbdddd0dc6, .force 13 14 (.force 21 53 (.fork 25 29 49))),
    (0x22000022206000, .force 48 26 (.force 7 11 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_8000400002011 : Winning 28 0x29028 0x8000400002011 :=
  nodePacked 37 1 false
    [(0x7fd60b9b59dc4fc6, .force 21 53 (.force 29 25 (.force 63 46 (.force 31 47 (.fork 26 16 48))))),
    (0x8020d440a2210000, .force 48 26 (.force 7 11 (.force 33 18 (.force 22 52 (.fork 41 45 60))))),
    (0x1200004000000, .force 7 11 (.force 21 53 (.force 22 52 (.force 29 25 (.force 63 46 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_8000402000201 : Winning 28 0x29028 0x8000402000201 :=
  nodePacked 41 1 false
    [(0xeee6ddd9a9b56556, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x111002204080880, .force 60 22 (.force 28 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62)))))),
    (0x50400000, .force 11 7 (.force 26 56 (.force 37 48 (.force 33 45 (.force 21 53 (.fork 1 49 61)))))),
    (0x1000200000000000, .force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 16 19 (.force 24 36 (.force 21 31 (.force 20 28 (.fork 22 23 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_8002400000041 : Winning 28 0x29028 0x8002400000041 :=
  nodePacked 60 1 false
    [(0xff70fdb8ffd0b92, .force 13 14 (.force 45 30 (.force 29 61 (.force 44 28 (.fork 46 47 63))))),
    (0x6000000000006404, .force 28 44 (.force 30 45 (.force 29 31 (.force 25 21 (.fork 22 19 41))))),
    (0x8000900010000000, .force 13 14 (.force 1 9 (.force 41 22 (.force 45 30 (.fork 61 21 29))))),
    (0x600060000000, .force 14 13 (.force 41 22 (.force 44 28 (.force 38 35 (.force 26 50 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_8002400000201 : Winning 28 0x29028 0x8002400000201 :=
  nodePacked 60 1 false
    [(0xff70fdb8ffd0dd6, .force 13 14 (.force 45 30 (.force 29 61 (.force 44 28 (.fork 46 47 63))))),
    (0x4000c00000006000, .force 28 44 (.force 22 41 (.force 25 19 (.force 29 21 (.fork 30 31 45))))),
    (0x100010000000, .force 22 41 (.force 7 11 (.force 14 13 (.force 6 4 (.force 38 54 (.force 26 50 (.fork 30 18 45))))))),
    (0xa000200060000000, .force 14 13 (.force 41 22 (.force 44 28 (.force 38 35 (.force 26 50 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_8040400000201 : Winning 28 0x29028 0x8040400000201 :=
  nodePacked 38 1 false
    [(0x7755fb9bdddd0002, .force 13 14 (.force 7 11 (.force 4 6 (.force 21 55 (.force 25 29 (.fork 37 49 53)))))),
    (0x2000000006004, .force 7 11 (.force 6 4 (.force 22 54 (.force 37 52 (.force 36 39 (.fork 48 24 26)))))),
    (0x8a0002022000550, .force 11 7 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28)))))),
    (0x880, .force 14 13 (.force 26 50 (.force 48 37 (.force 18 33 (.force 19 16 (.force 24 36 (.force 25 27 (.fork 22 28 30))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1020000440028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1001000000440028,
     True.intro⟩

public theorem win_29028_8040400200001 : Winning 28 0x29028 0x8040400200001 :=
  nodePacked 63 1 false
    [(0x7ff7bbbbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0x4000000ad0, .force 46 29 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002600802_1110020004000008,
     True.intro⟩

public theorem win_29028_8044400000001 : Winning 28 0x29028 0x8044400000001 :=
  nodePacked 46 1 false
    [(0x7ff7bbbbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0x200ad0, .force 63 29 (.force 14 13 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_240001409_1001222000008000,
     True.intro⟩

public theorem win_29028_8440400000001 : Winning 28 0x29028 0x8440400000001 :=
  nodePacked 38 1 false
    [(0x7ff7bbbbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0xad0, .force 14 13 (.force 26 50 (.force 48 37 (.force 18 33 (.force 19 16 (.force 24 36 (.force 25 27 (.fork 22 28 30))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1020040440008,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1001000040440008,
     True.intro⟩

public theorem win_29028_88000400000201 : Winning 28 0x29028 0x88000400000201 :=
  nodePacked 63 1 false
    [(0x2f770ffb0ffd0dd6, .force 47 31 (.force 46 29 (.force 45 44 (.force 14 13 (.fork 30 60 62))))),
    (0x5000b000d0006000, .force 29 46 (.force 21 25 (.force 37 53 (.force 7 11 (.force 23 43 (.fork 22 20 52)))))),
    (0x400020000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 48 33 (.force 53 58 (.fork 37 21 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_888000400000001 : Winning 28 0x29028 0x888000400000001 :=
  nodePacked 63 1 false
    [(0x7777fffbfffd6506, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 47 31 (.force 46 29 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29028_1008000400000201 : Winning 28 0x29028 0x1008000400000201 :=
  nodePacked 21 1 false
    [(0xed95fedbddcd0dd6, .force 13 14 (.force 25 29 (.fork 37 49 53))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 1 49 (.fork 41 45 61))))),
    (0x22002000000000, .force 7 11 (.force 4 6 (.force 29 25 (.force 63 46 (.force 23 43 (.fork 55 38 39))))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1008000400100201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1008010400000201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1048000400000201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1208000400000201,
     True.intro⟩

public theorem win_29028_1008000400100001 : Winning 28 0x29028 0x1008000400100001 :=
  nodePacked 40 1 false
    [(0xedb7fefbffed6506, .force 6 9 (.fork 7 4 11)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))))]
    [9, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200809041_8001080000040028,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200809041_8401080000040008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200809041_8021080000040008,
     True.intro⟩

public theorem win_29028_1008010400000001 : Winning 28 0x29028 0x1008010400000001 :=
  nodePacked 20 1 false
    [(0x8ca78ceb8ced6406, .force 6 9 (.fork 7 4 11)),
    (0x6110721073000990, .force 9 6 (.fork 13 1 14)),
    (0x40, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))),
    (0x200, .force 7 11 (.force 4 6 (.force 36 52 (.force 48 24 (.force 37 26 (.force 21 53 (.fork 38 39 55)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_129028_1048010400000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_129028_1048010400000001,
     True.intro⟩

public theorem win_29028_1048000400000001 : Winning 28 0x29028 0x1048000400000001 :=
  nodePacked 57 1 false
    [(0xedb7fefbffed6506, .force 7 11 (.fork 6 4 9)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 49 33 (.force 37 25 (.fork 53 21 61)))))]
    [9, 20, 40] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280004_4000842000410000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280004_4000842000400080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280004_4010842000400000,
     True.intro⟩

public theorem win_29028_1208000400000001 : Winning 28 0x29028 0x1208000400000001 :=
  nodePacked 54 1 false
    [(0xedb7fefbffed6506, .force 7 11 (.fork 6 4 9)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 21 53 61))))))),
    (0x200, .force 7 11 (.force 6 4 (.force 22 38 (.force 13 14 (.force 37 52 (.force 21 53 (.fork 25 29 49)))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280080_10842000400004,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280080_4010842000400000,
     True.intro⟩

public theorem win_29028_8008000400000201 : Winning 28 0x29028 0x8008000400000201 :=
  nodePacked 38 1 false
    [(0x6506fb0bfa9d6006, .force 7 11 (.force 6 4 (.force 22 54 (.force 37 52 (.force 36 39 (.fork 48 24 26)))))),
    (0x1270000000400dd0, .force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.force 25 27 (.force 21 29 (.force 18 33 (.fork 16 19 31)))))))),
    (0x8005000000, .force 7 11 (.force 6 4 (.force 13 14 (.force 22 54 (.force 37 52 (.force 25 49 (.fork 21 29 53))))))),
    (0x1003000000000, .force 7 11 (.force 6 4 (.force 22 54 (.force 60 41 (.force 28 44 (.force 45 30 (.force 25 19 (.force 13 14 (.fork 29 21 61)))))))))]
    [21, 42, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1001020000040028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1001000000440028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1101000000040028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204009201_1011000000040028,
     True.intro⟩

public theorem win_29028_8008000400200001 : Winning 28 0x29028 0x8008000400200001 :=
  nodePacked 42 1 false
    [(0x7777fbfbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 32 47 (.force 41 45 (.force 40 43 (.fork 36 24 44))))))))),
    (0x200, .force 7 11 (.force 6 4 (.force 14 13 (.force 10 2 (.force 26 58 (.force 48 37 (.force 38 50 (.force 18 33 (.fork 22 30 54)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409201_1101020000040008,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409201_1011020000040008,
     True.intro⟩

public theorem win_29028_8008040400000001 : Winning 28 0x29028 0x8008040400000001 :=
  nodePacked 21 1 false
    [(0x7777bbbbffdd6506, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 13 14 (.force 25 29 (.fork 37 49 53)))]
    [38, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8008044400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8008440400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8088040400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8808040400000001,
     True.intro⟩

public theorem win_29028_8088000400000001 : Winning 28 0x29028 0x8088000400000001 :=
  nodePacked 59 1 false
    [(0x7777fbfbffdd6506, .force 6 9 (.fork 7 4 11)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))))]
    [9, 21, 42] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282600800_100222004080000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282600800_100222004008000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282600800_101222004000000,
     True.intro⟩

public theorem win_29028_8808000400000001 : Winning 28 0x29028 0x8808000400000001 :=
  nodePacked 55 1 false
    [(0x7777fbfbffdd6506, .force 6 9 (.fork 7 4 11)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 21 53 61))))))),
    (0x200, .force 7 11 (.force 23 39 (.force 4 6 (.force 21 38 (.force 37 53 (.fork 22 20 52))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280080_10222000400008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280080_1010222000400000,
     True.intro⟩

public theorem win_29041_22200408 : Winning 28 0x29041 0x22200408 :=
  nodePacked 37 1 false
    [(0xfff2ff09d1d90bb6, .force 26 48 (.force 51 34 (.force 39 27 (.force 38 36 (.fork 14 13 50))))),
    (0x5004004006000, .force 4 8 (.force 7 5 (.force 51 34 (.force 52 22 (.force 20 36 (.force 60 40 (.force 54 57 (.force 55 53 (.fork 39 23 27))))))))),
    (0x8009608040000, .force 4 8 (.force 7 5 (.force 22 52 (.force 38 54 (.force 14 13 (.fork 26 48 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29041_40022200100 : Winning 28 0x29041 0x40022200100 :=
  nodePacked 59 1 false
    [(0xf7dffbdfdddd0a9a, .force 10 5 (.fork 14 2 13)),
    (0x20002000006424, .force 3 9 (.force 11 7 (.force 27 43 (.fork 51 34 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29041_800000022200100 : Winning 28 0x29041 0x800000022200100 :=
  nodePacked 42 1 false
    [(0xf7dffbdfdddd0a9a, .force 10 5 (.fork 14 2 13)),
    (0x20002000006424, .force 3 9 (.force 11 7 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 41 40 (.force 38 44 (.fork 22 54 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29201_22200060 : Winning 28 0x29201 0x22200060 :=
  nodePacked 7 1 false
    [(0xffdfffdfdddd6006, .force 11 3 (.fork 8 4 10)),
    (0x510, .force 3 11 (.force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))]
    [3, 11, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29281_22200068,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29281_22200860,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29281_2022200060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29281_20000022200060,
     True.intro⟩

public theorem win_29201_22200440 : Winning 28 0x29201 0x22200440 :=
  nodePacked 2 1 false
    [(0x6002, .force 34 51 (.force 18 50 (.force 8 4 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))),
    (0x8, .force 4 8 (.force 13 14 (.force 1 5 (.force 49 33 (.force 51 34 (.force 27 39 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xffffffffdddd0990, .force 1 3 (.fork 13 5 14)),
    (0x20, .force 4 8 (.force 13 14 (.force 1 3 (.force 49 33 (.force 51 34 (.force 27 39 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29201_4022200010 : Winning 28 0x29201 0x4022200010 :=
  nodePacked 55 1 false
    [(0x6422, .force 3 6 (.force 7 11 (.force 39 23 (.fork 51 27 34)))),
    (0xff7fffbfdddd09cc, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_29201_40022200100 : Winning 28 0x29201 0x40022200100 :=
  nodePacked 59 1 false
    [(0x6422, .force 3 6 (.force 51 34 (.force 27 39 (.fork 11 7 43)))),
    (0xf7fffbffdddd08dc, .force 13 14 (.fork 5 1 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_29201_80000022200010 : Winning 28 0x29201 0x80000022200010 :=
  nodePacked 38 1 false
    [(0x6422, .force 3 6 (.force 7 11 (.force 51 34 (.force 35 19 (.force 41 44 (.force 39 27 (.force 43 47 (.force 40 42 (.fork 60 20 22))))))))),
    (0xff7fffbfdddd09cc, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_29201_800000022200100 : Winning 28 0x29201 0x800000022200100 :=
  nodePacked 42 1 false
    [(0x6422, .force 3 6 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))),
    (0xf7fffbffdddd08dc, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_8000400000141 : Winning 28 0x29408 0x8000400000141 :=
  nodePacked 60 1 false
    [(0x2ff70ffb0ffd0ab6, .force 28 44 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))),
    (0xc000d000b0006000, .force 22 41 (.force 7 11 (.force 37 52 (.force 30 45 (.fork 26 18 48))))),
    (0x200040000000, .force 13 14 (.force 7 11 (.force 22 41 (.force 37 52 (.force 25 49 (.fork 28 19 44))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
