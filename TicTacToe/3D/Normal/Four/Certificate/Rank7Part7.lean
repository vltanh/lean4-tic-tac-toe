module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20060a408_2220000002e0 : Winning 26 0x20060a408 0x2220000002e0 :=
  nodePacked 4 0 false
    [(0xc000040000005107, .force 18 48 (.force 20 23 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))))),
    (0x3dffd9ddfd9f0800, .force 12 14 (.force 0 8 (.force 2 1 (.fork 42 62 63))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060a418_2220020002e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060a418_2002220000002e0,
     True.intro⟩

public theorem win_20060a408_2220020002a0 : Winning 26 0x20060a408 0x2220020002a0 :=
  nodePacked 57 0 false
    [(0x84000c0000900001, .force 14 12 (.force 6 2 (.force 38 54 (.force 18 48 (.fork 26 30 50))))),
    (0x79fed1ddb90b5906, .force 23 20 (.force 18 48 (.force 26 30 (.force 63 43 (.fork 42 0 58))))),
    (0x1000044040000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.fork 14 6 12)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14028411001_10000007320010,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14028411001_1007320010,
     True.intro⟩

public theorem win_20060a408_2002220000002a0 : Winning 26 0x20060a408 0x2002220000002a0 :=
  nodePacked 25 0 false
    [(0xfdf7dd95ed970907, .force 12 14 (.force 19 28 (.fork 51 35 38))),
    (0x8004810085000, .force 17 29 (.force 1 49 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260a408_2002220000002b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260a408_2002220000002e0,
     True.intro⟩

public theorem win_200612201_222222002000000 : Winning 26 0x200612201 0x222222002000000 :=
  nodePacked 61 1 false
    [(0x100010004002e, .force 20 23 (.force 60 40 (.fork 63 42 62))),
    (0xdddcdddcfd9addd0, .force 1 5 (.force 3 2 (.fork 48 18 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200612201_2202222002000000 : Winning 26 0x200612201 0x2202222002000000 :=
  nodePacked 53 1 false
    [(0x59dc59dcfd9eddfe, .force 48 32 (.fork 63 42 58)),
    (0x8401840100000000, .force 5 1 (.force 15 10 (.force 12 14 (.force 6 3 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200642201_222222002000000 : Winning 26 0x200642201 0x222222002000000 :=
  nodePacked 61 1 false
    [(0x100000000002e, .force 20 23 (.force 60 40 (.fork 63 42 62))),
    (0xdddcddddfd9bddd0, .force 1 5 (.fork 3 2 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_200642201_2202222002000000 : Winning 26 0x200642201 0x2202222002000000 :=
  nodePacked 53 1 false
    [(0x59dcd9ddfd9bddf6, .force 48 3 (.fork 63 42 58)),
    (0x1000000000008, .force 26 30 (.force 42 63 (.force 5 1 (.fork 10 15 58)))),
    (0x8400040000000000, .force 1 5 (.fork 3 2 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064a008_2001220070000000 : Winning 26 0x20064a008 0x2001220070000000 :=
  nodePacked 31 0 false
    [(0x5ffe55fd0e0a5ff7, .force 23 20 (.fork 63 43 47)),
    (0x8000880001910000, .force 7 11 (.force 37 52 (.force 49 25 (.force 1 17 (.fork 5 9 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064a008_20012200e0000000 : Winning 26 0x20064a008 0x20012200e0000000 :=
  nodePacked 28 0 false
    [(0xdffedded04004ff7, .force 20 23 (.force 16 24 (.fork 19 17 25))),
    (0x100b9b1000, .force 7 11 (.force 37 52 (.force 5 53 (.force 0 10 (.fork 1 2 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a0b001_8021080000044008 : Winning 26 0x200a0b001 0x8021080000044008 :=
  nodePacked 58 1 false
    [(0x7b5af73dfb5b0002, .force 5 10 (.force 4 8 (.force 55 38 (.fork 7 6 39)))),
    (0x4008004000004, .force 22 20 (.force 4 8 (.force 5 10 (.force 6 7 (.fork 38 54 55))))),
    (0x80004000000ff0, .force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a0b001_8401080000044008 : Winning 26 0x200a0b001 0x8401080000044008 :=
  nodePacked 53 1 false
    [(0x7bdef7ddff5b0bd6, .fork 5 10 37),
    (0x2000000420, .force 20 22 (.force 4 8 (.force 52 36 (.fork 55 38 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c09041_8021080000040028 : Winning 26 0x200c09041 0x8021080000040028 :=
  nodePacked 58 1 false
    [(0x7b1ef7bdff0b6e86, .force 21 20 (.force 4 8 (.fork 38 54 55))),
    (0x80000000100110, .force 54 38 (.force 14 13 (.force 2 10 (.fork 62 42 50)))),
    (0x40004000000000, .force 14 13 (.force 2 10 (.force 42 62 (.force 8 4 (.force 59 25 (.force 56 57 (.force 40 24 (.fork 20 21 60))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_204401400008c_1000200248e000,
     True.intro⟩

public theorem win_200c09041_8021080000040408 : Winning 26 0x200c09041 0x8021080000040408 :=
  nodePacked 58 1 false
    [(0x7b0ef7bdff0b6aa6, .force 38 54 (.force 21 20 (.fork 4 8 55))),
    (0x10000000300110, .force 54 38 (.force 62 50 (.force 14 13 (.force 30 46 (.force 60 45 (.force 51 57 (.force 27 39 (.force 19 31 (.fork 28 25 44))))))))),
    (0xc0004000000000, .force 4 8 (.force 20 21 (.force 52 36 (.fork 7 5 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c09041_8401080000040028 : Winning 26 0x200c09041 0x8401080000040028 :=
  nodePacked 53 1 false
    [(0x7b1ef7bdff0b6e86, .force 4 8 (.force 21 20 (.fork 38 54 55))),
    (0x300110, .force 38 54 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 7 52 55))))),
    (0xc0004000000000, .force 14 13 (.force 2 10 (.force 20 21 (.force 60 40 (.force 30 45 (.fork 62 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c09041_8401080000040408 : Winning 26 0x200c09041 0x8401080000040408 :=
  nodePacked 53 1 false
    [(0x7bdef3ddfb0b6a06, .force 21 20 (.force 5 37 (.fork 4 7 8))),
    (0x20003001b0, .force 38 54 (.force 14 13 (.force 25 51 (.force 19 28 (.force 27 31 (.fork 26 24 50))))))]
    [26, 42] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800605810_1114124004000000,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800605810_115124004000000,
     True.intro⟩

public theorem win_200c38008_b000d00000001 : Winning 26 0x200c38008 0xb000d00000001 :=
  nodePacked 50 1 false
    [(0x7ff077f077307ff6, .force 19 18 (.force 31 27 (.fork 63 43 47))),
    (0x80008800880c0000, .force 7 11 (.force 37 52 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20140c041_100100404100c : Winning 26 0x20140c041 0x100100404100c :=
  nodePacked 34 1 false
    [(0x7f3ebba9da9b2b02, .force 38 54 (.force 5 10 (.force 42 46 (.force 4 7 (.fork 21 55 63))))),
    (0x800000200004b0, .force 32 35 (.force 38 54 (.force 42 46 (.force 63 21 (.fork 47 31 37))))),
    (0x8000440000200000, .force 51 17 (.force 54 38 (.force 60 57 (.force 45 30 (.force 37 41 (.force 7 52 (.fork 5 4 10))))))),
    (0x40004000000000, .force 5 10 (.force 7 4 (.force 35 32 (.force 51 17 (.force 39 27 (.force 47 43 (.force 55 23 (.fork 63 31 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20140c041_1001004041408 : Winning 26 0x20140c041 0x1001004041408 :=
  nodePacked 42 1 false
    [(0xbfbabba9babb2bb2, .force 38 54 (.force 46 34 (.fork 62 2 30))),
    (0x4004000040000004, .force 38 54 (.force 34 46 (.force 32 35 (.force 47 37 (.fork 63 21 31))))),
    (0x400000000, .force 63 21 (.force 54 38 (.force 62 2 (.force 50 58 (.force 30 46 (.fork 60 45 61)))))),
    (0x40404000000000, .force 62 2 (.force 63 21 (.force 60 61 (.force 40 20 (.force 45 30 (.fork 41 37 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200804b_22000021224 : Winning 26 0x20200804b 0x22000021224 :=
  nodePacked 63 4 false
    [(0x77477555751d6510, .force 11 7 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51))))),
    (0x898000000400880, .force 23 43 (.force 31 47 (.force 27 19 (.force 26 24 (.fork 21 16 42))))),
    (0x800000, .force 11 7 (.force 48 18 (.force 53 58 (.force 42 21 (.force 59 8 (.force 27 43 (.fork 51 39 55))))))),
    (0x800888000000, .force 23 43 (.force 48 18 (.force 53 58 (.force 42 21 (.force 59 8 (.force 55 51 (.fork 7 11 39))))))),
    (0x8000000000, .force 11 7 (.force 47 31 (.force 48 18 (.force 53 58 (.force 42 21 (.force 59 8 (.fork 43 23 27))))))),
    (0x80000000000, .force 47 31 (.force 48 18 (.force 53 58 (.force 42 21 (.force 59 8 (.force 51 55 (.force 19 35 (.force 27 39 (.force 16 32 (.force 24 26 (.fork 28 20 22))))))))))),
    (0x20000000000000, .force 21 42 (.force 11 7 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1000402118009_8000105660000,
     True.intro⟩

public theorem win_20200806a_2000222000202200 : Winning 26 0x20200806a 0x2000222000202200 :=
  nodePacked 29 0 false
    [(0x405, .fork 7 4 11),
    (0xdfffdddddddf5990, .fork 0 2 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_20200806a_2000222020200200 : Winning 26 0x20200806a 0x2000222020200200 :=
  nodePacked 13 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x890, .fork 0 2 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_202009029_222000402480 : Winning 26 0x202009029 0x222000402480 :=
  nodePacked 52 1 false
    [(0xdfeeddcd98ab4a46, .force 48 18 (.force 36 24 (.fork 4 8 20))),
    (0x1001045140110, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_6001602018_8100100000d044,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_6001602018_8100100000d440,
     True.intro⟩

public theorem win_202009029_222020002480 : Winning 26 0x202009029 0x222020002480 :=
  nodePacked 61 1 false
    [(0xdfe7dd00ddb54b56, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x8009d000a0000, .force 8 4 (.force 42 59 (.force 63 21 (.force 2 1 (.fork 62 22 60))))),
    (0x4000000000, .force 1 2 (.force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_6000601482_801000000080404d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_6000601482_1008000080404d,
     True.intro⟩

public theorem win_202009029_10222000002480 : Winning 26 0x202009029 0x10222000002480 :=
  nodePacked 22 1 false
    [(0xdfe7dd95cdb74b56, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 2 1 (.force 42 62 (.fork 8 4 59)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202409029_10222020002480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202409029_2010222000002480,
     True.intro⟩

public theorem win_202009029_2000222000002480 : Winning 26 0x202009029 0x2000222000002480 :=
  nodePacked 29 1 false
    [(0x5fef99dddd9d4b56, .force 21 17 (.fork 63 42 46)),
    (0x20000, .force 8 4 (.force 42 59 (.fork 63 21 46))),
    (0x200000, .force 1 2 (.force 51 38 (.fork 17 34 49))),
    (0x8000440000000000, .force 1 2 (.force 51 38 (.fork 17 21 34)))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009029_2000222000402480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009029_2010222000002480,
     True.intro⟩

public theorem win_202009128_222000400680 : Winning 26 0x202009128 0x222000400680 :=
  nodePacked 52 0 false
    [(0xeeeedccdb8bb6857, .force 48 18 (.force 56 60 (.fork 24 36 40))),
    (0x1101011045040000, .force 0 4 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009128_10222000000680 : Winning 26 0x202009128 0x10222000000680 :=
  nodePacked 22 0 false
    [(0xffe7dd95edb76857, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 42 59 (.force 2 62 (.fork 0 1 4)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200a068_2000222020000202 : Winning 26 0x20200a068 0x2000222020000202 :=
  nodePacked 21 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x890, .force 10 0 (.fork 14 2 12))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200a068_2000222020200200 : Winning 26 0x20200a068 0x2000222020200200 :=
  nodePacked 1 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x890, .fork 0 2 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_20200d808_24004022280 : Winning 26 0x20200d808 0x24004022280 :=
  nodePacked 0 1 false
    [(0x73566994f9d80046, .force 5 10 (.force 8 4 (.force 42 59 (.force 21 63 (.force 37 53 (.force 32 47 (.fork 48 16 18))))))),
    (0x10, .force 2 1 (.force 5 10 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.force 27 39 (.force 59 43 (.force 42 8 (.fork 63 21 55)))))))))),
    (0x8ca8840000200420, .force 1 2 (.force 4 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0x1002100050000, .force 2 1 (.force 5 10 (.force 8 4 (.force 42 59 (.force 21 63 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 28 19 44)))))))))]
    [8, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200d809_24004022380,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200d809_24804022280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200d809_124004022280,
     True.intro⟩

public theorem win_20204100b_102200008a004 : Winning 26 0x20204100b 0x102200008a004 :=
  nodePacked 26 4 false
    [(0xfff4fd99f9f14ff0, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20204100b_1022004082004 : Winning 26 0x20204100b 0x1022004082004 :=
  nodePacked 15 4 false
    [(0xfef4fd99f9f147f0, .force 17 49 (.fork 51 34 38)),
    (0x10a004400020000, .force 11 7 (.force 8 4 (.fork 9 6 10)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20204900b_1022004082804,
     True.intro⟩

public theorem win_20208401a_86004004210000 : Winning 26 0x20208401a 0x86004004210000 :=
  nodePacked 31 0 false
    [(0x8001880408848105, .force 51 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 5 13 (.fork 6 7 12)))))),
    (0x7f7077b971520ee0, .force 23 27 (.force 0 2 (.force 12 8 (.force 15 13 (.fork 63 43 47))))),
    (0x8000000003000, .force 48 18 (.force 2 0 (.force 6 10 (.force 7 5 (.force 15 11 (.force 23 27 (.fork 63 43 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20208401a_86004084200000 : Winning 26 0x20208401a 0x86004084200000 :=
  nodePacked 16 0 false
    [(0xff70ffbd79d0bfe5, .fork 18 17 48),
    (0x8000000020000, .force 48 18 (.fork 0 2 32)),
    (0x1000000040000, .force 51 35 (.force 2 0 (.force 6 10 (.force 9 12 (.fork 5 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20209400a_6004084200010 : Winning 26 0x20209400a 0x6004084200010 :=
  nodePacked 55 0 false
    [(0xff70ffbd79d0bfe5, .fork 18 17 48),
    (0x8000000020000, .force 48 18 (.fork 0 2 32)),
    (0x1000000040000, .force 51 35 (.force 22 28 (.force 2 0 (.force 59 63 (.fork 42 8 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20209400a_86004084200000 : Winning 26 0x20209400a 0x86004084200000 :=
  nodePacked 4 0 false
    [(0xff70ffbd79d0bfe5, .fork 18 17 48),
    (0x8000000020000, .force 48 18 (.fork 0 2 32)),
    (0x1000000040000, .force 51 35 (.force 2 0 (.force 6 10 (.force 9 12 (.fork 5 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200069_222020000021002 : Winning 26 0x202200069 0x222020000021002 :=
  nodePacked 61 2 false
    [(0xddddfdfdfddd6304, .force 7 4 (.fork 15 10 11)),
    (0x8c90, .force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 20 28 (.force 60 40 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20220804a_222020002220 : Winning 26 0x20220804a 0x222020002220 :=
  nodePacked 61 0 false
    [(0x400000005, .force 7 11 (.force 49 17 (.force 53 57 (.force 48 18 (.force 63 58 (.force 23 43 (.force 39 55 (.fork 51 27 50)))))))),
    (0xdff4ddd0ddd85d90, .force 48 18 (.force 17 49 (.force 0 2 (.force 34 51 (.fork 32 16 35))))),
    (0x1000100050000, .force 7 11 (.force 17 49 (.force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))),
    (0xa000800020000, .force 0 2 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208068_2000222020000202 : Winning 26 0x202208068 0x2000222020000202 :=
  nodePacked 13 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x890, .force 10 0 (.fork 14 2 12))]
    [] (by decide +kernel)
    True.intro

public theorem win_20220b001_8001000000844108 : Winning 26 0x20220b001 0x8001000000844108 :=
  nodePacked 43 1 false
    [(0x7bd6f7b9dd590ef6, .force 17 29 (.fork 51 34 38)),
    (0x8004420020000, .force 5 10 (.fork 37 49 53))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2802201821_120124004024000,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2802201821_124124004020000,
     True.intro⟩

public theorem win_20220b001_8001080000044108 : Winning 26 0x20220b001 0x8001080000044108 :=
  nodePacked 23 1 false
    [(0x7bd6f7b9dd590ef6, .force 17 29 (.fork 51 34 38)),
    (0x8004420020000, .force 5 10 (.fork 37 49 53))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202a0b001_8021080000044108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202a0b001_8401080000044108,
     True.intro⟩

public theorem win_20220b001_8021000000044108 : Winning 26 0x20220b001 0x8021000000044108 :=
  nodePacked 58 1 false
    [(0x7bd6f7b9dd590ef6, .force 17 29 (.fork 51 34 38)),
    (0x8004420020000, .force 5 10 (.force 9 1 (.force 41 57 (.fork 37 45 49))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1002802224001_104124024000020,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1002802224001_4124024000820,
     True.intro⟩

public theorem win_20220b001_8401000000044108 : Winning 26 0x20220b001 0x8401000000044108 :=
  nodePacked 53 1 false
    [(0x7bdcf7ddfd5b0ed6, .fork 37 5 49),
    (0x2002000000020, .force 17 29 (.fork 51 34 38))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000604829_124024804100000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000604829_124124004100000,
     True.intro⟩

public theorem win_202218801_111222004000000 : Winning 26 0x202218801 0x111222004000000 :=
  nodePacked 60 1 false
    [(0x62ced9ddf99e705e, .force 10 5 (.force 42 63 (.fork 8 9 59))),
    (0x8c20040000000720, .force 17 29 (.force 1 49 (.fork 3 2 7))),
    (0x400000, .force 7 3 (.force 10 5 (.force 8 9 (.fork 42 59 63))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2203401801_1200044048088,
     True.intro⟩

public theorem win_202218801_1101222004000000 : Winning 26 0x202218801 0x1101222004000000 :=
  nodePacked 52 1 false
    [(0x2000020020086, .force 10 5 (.force 42 63 (.fork 8 9 59))),
    (0xeeecddddd9dc7770, .force 3 7 (.force 1 2 (.fork 17 29 49)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2243001801_1020004448088,
     True.intro⟩

public theorem win_202289008_1000222020400080 : Winning 26 0x202289008 0x1000222020400080 :=
  nodePacked 52 0 false
    [(0xefe7dd95dd970f77, .force 13 14 (.fork 51 35 38)),
    (0x8004800004000, .force 18 48 (.force 16 17 (.force 31 26 (.force 23 27 (.fork 63 43 47)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_240a208108_80040000210b1,
     True.intro⟩

public theorem win_202289008_1000222020402000 : Winning 26 0x202289008 0x1000222020402000 :=
  nodePacked 61 0 false
    [(0xcfe7dd95dd974f77, .fork 51 35 38),
    (0x8004800000000, .force 18 48 (.force 16 17 (.force 31 26 (.force 23 27 (.fork 63 43 47))))),
    (0x10000000000000, .force 7 11 (.fork 51 35 38))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200a208148_80040000210b1,
     True.intro⟩

public theorem win_20240080b_100020004250004 : Winning 26 0x20240080b 0x100020004250004 :=
  nodePacked 31 4 false
    [(0xfef1fdf16880f7f0, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0xa000800020000, .force 19 28 (.force 15 7 (.force 23 27 (.fork 63 43 47)))),
    (0x11180000, .force 17 49 (.force 15 7 (.force 63 47 (.force 43 23 (.force 27 59 (.fork 51 34 39))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240080b_100020404250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240080b_104020004250004,
     True.intro⟩

public theorem win_20240080b_100020084240004 : Winning 26 0x20240080b 0x100020084240004 :=
  nodePacked 16 4 false
    [(0xfee9fdd979985770, .force 49 17 (.force 37 13 (.fork 7 15 52))),
    (0x1200200002a080, .force 19 28 (.force 35 51 (.fork 32 34 48)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_100020484240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_104020084240004,
     True.intro⟩

public theorem win_20240080b_100020404240004 : Winning 26 0x20240080b 0x100020404240004 :=
  nodePacked 50 4 false
    [(0xfef0fdf16990f7f0, .force 49 17 (.force 19 28 (.fork 51 35 48))),
    (0x3000000020000, .force 19 28 (.force 51 35 (.force 15 7 (.force 10 5 (.force 8 9 (.fork 12 4 38)))))),
    (0x8000810080000, .force 7 15 (.force 37 52 (.fork 49 13 17)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_208040d402_4004212230,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_208040d402_80004004212220,
     True.intro⟩

public theorem win_20240080b_104020004240004 : Winning 26 0x20240080b 0x104020004240004 :=
  nodePacked 34 4 false
    [(0xfef3fdb06992b7f0, .force 19 28 (.fork 35 32 51)),
    (0x8000910080000, .force 7 15 (.force 37 52 (.fork 49 13 17)))]
    [14, 16, 31, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104020004244004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104020004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104020084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104024004240004,
     True.intro⟩

public theorem win_202400909_100070005040000 : Winning 26 0x202400909 0x100070005040000 :=
  nodePacked 43 1 false
    [(0xfefff0fdf8bb7056, .force 10 9 (.fork 15 5 7)),
    (0x82a0, .force 19 28 (.force 23 63 (.fork 27 31 59)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2098409400_27310020,
     True.intro⟩

public theorem win_20240401a_84004004230000 : Winning 26 0x20240401a 0x84004004230000 :=
  nodePacked 31 0 false
    [(0xed31dd9d79909dc5, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0x24a202000002220, .force 0 2 (.force 12 8 (.force 60 41 (.fork 28 19 44)))),
    (0x40000, .force 19 28 (.force 41 60 (.force 9 57 (.force 5 13 (.fork 6 7 12))))),
    (0x1000020000080000, .force 18 48 (.force 0 2 (.force 12 8 (.force 9 6 (.fork 13 5 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240401a_84004084220000 : Winning 26 0x20240401a 0x84004084220000 :=
  nodePacked 16 0 false
    [(0x1000500040005, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15)))),
    (0xff7affb87998bfe0, .force 0 2 (.fork 48 18 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408068_222020002280 : Winning 26 0x202408068 0x222020002280 :=
  nodePacked 61 0 false
    [(0xdfb7dd950db74d17, .force 19 28 (.force 51 35 (.fork 38 12 54))),
    (0x48004810081000, .force 10 0 (.force 2 14 (.force 18 48 (.force 42 62 (.fork 26 30 58))))),
    (0xc0000000, .force 38 54 (.force 51 12 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408068_2000222000002280 : Winning 26 0x202408068 0x2000222000002280 :=
  nodePacked 29 0 false
    [(0xdfb7dd95cd974d15, .force 19 28 (.force 38 54 (.fork 51 12 35))),
    (0x48004810081002, .force 21 17 (.force 23 20 (.force 63 43 (.fork 0 10 42))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222408068_2000222000202280,
     True.intro⟩

public theorem win_202408a01_1000045041008 : Winning 26 0x202408a01 0x1000045041008 :=
  nodePacked 36 1 false
    [(0xfffeffedb8bb60d6, .fork 10 5 8),
    (0x520, .force 19 28 (.force 41 57 (.force 37 45 (.force 7 52 (.force 39 38 (.force 23 55 (.fork 27 31 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408a01_1001044041008 : Winning 26 0x202408a01 0x1001044041008 :=
  nodePacked 24 1 false
    [(0xfffeffedb8bb60d6, .fork 10 5 8),
    (0x520, .force 28 19 (.force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 20 16 (.fork 21 23 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20241000b_20004260804 : Winning 26 0x20241000b 0x20004260804 :=
  nodePacked 56 4 false
    [(0xfef2fdf0e990f7f0, .force 19 28 (.force 35 51 (.fork 32 34 48))),
    (0x8000010080000, .force 48 32 (.force 52 60 (.force 37 7 (.force 13 49 (.force 9 5 (.force 12 6 (.force 4 8 (.fork 36 20 24)))))))),
    (0x1000900000000, .force 28 19 (.force 24 20 (.force 8 40 (.force 12 4 (.force 38 51 (.fork 6 9 54))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_4084202260,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_4084202062,
     True.intro⟩

public theorem win_20241000b_200042c0804 : Winning 26 0x20241000b 0x200042c0804 :=
  nodePacked 56 4 false
    [(0xfef0fdf0f990f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0x8000800020000, .force 48 32 (.force 52 60 (.force 37 7 (.force 13 49 (.force 9 5 (.force 12 6 (.force 4 8 (.fork 36 20 24)))))))),
    (0x100000000, .force 49 17 (.force 37 13 (.force 52 7 (.force 60 48 (.force 40 20 (.force 8 24 (.force 12 4 (.force 38 51 (.fork 6 9 54))))))))),
    (0x2000000000000, .force 32 48 (.force 34 35 (.force 51 17 (.force 38 12 (.force 42 46 (.force 59 8 (.force 57 58 (.fork 54 6 60))))))))]
    [34, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_40842022a0,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_28024010d3_10124000202328)),
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_40842020a2,
     True.intro⟩

public theorem win_20241000b_20014240804 : Winning 26 0x20241000b 0x20014240804 :=
  nodePacked 56 4 false
    [(0xfef0fdf0e998f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0x8000800020000, .force 48 32 (.force 52 60 (.force 37 7 (.force 13 49 (.force 9 5 (.force 12 6 (.force 4 8 (.fork 36 20 24)))))))),
    (0x100000000, .force 49 17 (.force 37 13 (.force 52 7 (.force 60 48 (.force 40 20 (.force 8 24 (.force 12 4 (.force 38 51 (.fork 6 9 54))))))))),
    (0x2000000000000, .force 32 48 (.force 34 35 (.force 51 17 (.force 38 12 (.force 42 46 (.force 59 8 (.force 57 58 (.fork 54 6 60))))))))]
    [34, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_10004084202220,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_28024810d3_12124010200328))),
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_10004084202022,
     True.intro⟩

public theorem win_20241000b_20014260004 : Winning 26 0x20241000b 0x20014260004 :=
  nodePacked 35 4 false
    [(0xfefafdf0e998f7f0, .fork 32 34 48),
    (0x100000000, .force 51 19 (.force 12 38 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))),
    (0x5000000000000, .force 34 32 (.force 51 19 (.force 38 12 (.force 42 46 (.force 59 8 (.force 63 55 (.force 43 23 (.force 39 47 (.fork 27 11 15)))))))))]
    [11, 34, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50428000d_40082460102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50428000d_40282460002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50428000d_800040082460002,
     True.intro⟩

public theorem win_20241000b_20084240804 : Winning 26 0x20241000b 0x20084240804 :=
  nodePacked 56 4 false
    [(0xfef0fdf07998f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0xa000800020000, .force 48 32 (.force 60 52 (.force 28 19 (.fork 20 24 40)))),
    (0x1000100000000, .force 17 49 (.force 19 28 (.fork 51 34 35)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_80004084202220,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d410_80004084202022,
     True.intro⟩

public theorem win_20241000b_20104260004 : Winning 26 0x20241000b 0x20104260004 :=
  nodePacked 15 4 false
    [(0x90, .force 5 10 (.force 9 13 (.force 19 28 (.force 51 35 (.fork 12 6 38))))),
    (0x500040000007660, .force 11 7 (.force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfafbf9f8f9980100, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [11, 34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241800b_20104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241800b_20504260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241800b_4020104260004,
     True.intro⟩

end TicTacToe.Qubic
