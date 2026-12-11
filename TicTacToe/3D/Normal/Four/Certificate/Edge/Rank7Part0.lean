module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_168d_40000402862 : Winning 26 0x168d 0x40000402862 :=
  nodePacked 48 4 false
    [(0xffb0fbb8ffb0c110, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.force 34 50 (.force 17 51 (.fork 16 19 28))))))))]
    [16, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_201a630000_280000e1080001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_201a630000_80000e1080009,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_201a630000_80008e1080001,
     True.intro⟩

public theorem win_348d_40000400a62 : Winning 26 0x348d 0x40000400a62 :=
  nodePacked 48 4 false
    [(0xffb0fbb8ffb0c110, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x100010000, .force 36 24 (.force 15 14 (.force 37 26 (.force 38 39 (.fork 25 49 51))))),
    (0xe0006000e0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_204a630000_80000b1080009,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_204a630000_80008b1080001,
     True.intro⟩

public theorem win_348d_40000404a22 : Winning 26 0x348d 0x40000404a22 :=
  nodePacked 48 4 false
    [(0xfff0fbb8fbb08150, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0046040e0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.force 34 50 (.force 17 51 (.fork 16 19 28))))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_204a630000_280000b1040001,
     True.intro⟩

public theorem win_348d_40000408a22 : Winning 26 0x348d 0x40000408a22 :=
  nodePacked 48 4 false
    [(0x1010311051110110, .force 14 6 (.force 18 33 (.force 50 34 (.force 38 26 (.fork 51 25 49))))),
    (0xefeecaeeaeae4040, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100000000, .force 14 6 (.force 8 4 (.force 18 33 (.force 34 50 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_912d_8000404612 : Winning 26 0x912d 0x8000404612 :=
  nodePacked 48 6 false
    [(0xfff2ff70edb028c0, .force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))),
    (0xc000e120f0000, .force 24 36 (.force 11 7 (.force 56 40 (.fork 26 37 41)))),
    (0x100000000, .force 18 33 (.force 24 36 (.force 34 50 (.force 17 51 (.force 40 56 (.force 20 60 (.fork 16 19 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_912d_8001000000000e12 : Winning 26 0x912d 0x8001000000000e12 :=
  nodePacked 22 6 false
    [(0x2bde99bbbbbf00c0, .force 14 13 (.force 62 42 (.force 30 46 (.fork 60 41 45)))),
    (0x604444006000, .force 42 62 (.force 25 59 (.force 28 19 (.fork 60 41 44)))),
    (0x20000000000, .force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))),
    (0x4000040000000000, .force 14 13 (.force 60 41 (.force 30 45 (.force 26 18 (.force 38 50 (.force 54 6 (.fork 51 25 57))))))),
    (0x1000000000000000, .force 14 13 (.force 62 42 (.force 30 46 (.force 26 18 (.force 38 50 (.force 51 25 (.force 39 27 (.force 37 36 (.force 54 6 (.force 53 21 (.fork 52 7 55)))))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20984b_1048000000000784,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20984b_1208000000000784,
     True.intro⟩

public theorem win_1908d_40100404812 : Winning 26 0x1908d 0x40100404812 :=
  nodePacked 51 5 false
    [(0xfff77bd0ffb02760, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))),
    (0x800080000, .force 27 39 (.force 25 38 (.force 26 24 (.force 21 31 (.fork 17 29 34)))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006720040_1048000021840001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006720040_1240000021840001,
     True.intro⟩

public theorem win_2901b_420240184 : Winning 26 0x2901b 0x420240184 :=
  nodePacked 50 5 false
    [(0x6660, .force 49 33 (.force 48 51 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))),
    (0xfffbfffbdfd90800, .force 5 10 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2901b_4000420200184 : Winning 26 0x2901b 0x4000420200184 :=
  nodePacked 18 5 false
    [(0xfff8fff9dfd96e60, .fork 33 48 49),
    (0x3000200000000, .force 5 10 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a039_222002002200400 : Winning 26 0x2a039 0x222002002200400 :=
  nodePacked 61 1 false
    [(0xddddfddffddd5106, .fork 7 6 11),
    (0x40, .force 9 1 (.fork 12 8 14)),
    (0x20000000880, .force 9 1 (.fork 12 6 8))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_206ca0004_8000d10010009,
     True.intro⟩

public theorem win_2a039_2022002002200400 : Winning 26 0x2a039 0x2022002002200400 :=
  nodePacked 57 1 false
    [(0x204, .fork 12 8 14),
    (0xddddffdffddd59c0, .fork 1 2 9)]
    [1] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106ca0004_8000e10040009,
     True.intro⟩

public theorem win_2000bd_1020002000642 : Winning 26 0x2000bd 0x1020002000642 :=
  nodePacked 57 8 false
    [(0x80859cc04801100, .force 11 15 (.force 37 53 (.force 22 52 (.fork 42 62 63)))),
    (0xc0000000000800, .force 8 12 (.force 42 63 (.force 22 62 (.fork 37 52 53)))),
    (0x7136a033f91fe000, .force 63 42 (.force 55 38 (.fork 23 39 43))),
    (0x400000, .force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0x8400040000000000, .force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000bd_201020000000642 : Winning 26 0x2000bd 0x201020000000642 :=
  nodePacked 25 8 false
    [(0x1100, .force 11 15 (.force 42 63 (.force 22 62 (.fork 37 52 53)))),
    (0x88004000000800, .force 8 12 (.fork 42 59 63)),
    (0xfd76fdbffddfe000, .force 38 55 (.fork 12 8 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_20142b_100200200c044 : Winning 26 0x20142b 0x100200200c044 :=
  nodePacked 26 4 false
    [(0x7bfcfbdff9df0b90, .fork 42 58 63),
    (0x8400040000000000, .force 8 4 (.fork 9 11 13)),
    (0x2000000000000, .force 13 9 (.fork 42 58 63))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240824d_8004004007022,
     True.intro⟩

public theorem win_201839_1002000408700 : Winning 26 0x201839 0x1002000408700 :=
  nodePacked 26 1 false
    [(0x3100030001000006, .force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))),
    (0xceeefcdffa9f6040, .force 41 56 (.fork 1 2 61)),
    (0x10000000000000, .force 7 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24081c9_8004000201e10,
     True.intro⟩

public theorem win_20308b_2002004074 : Winning 26 0x20308b 0x2002004074 :=
  nodePacked 10 8 false
    [(0x4800e04560400100, .force 41 61 (.force 11 15 (.force 26 56 (.fork 42 58 63)))),
    (0x17ff199a9d9f8a00, .force 63 42 (.force 29 46 (.fork 61 41 45))),
    (0x20000000000, .force 15 11 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0x40000000000, .force 41 61 (.force 22 60 (.force 20 23 (.force 11 15 (.force 26 56 (.force 16 31 (.force 24 28 (.fork 48 32 36)))))))),
    (0x2000000000000000, .force 11 15 (.force 8 9 (.force 42 63 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22))))))),
    (0x8000000000000000, .force 11 15 (.force 8 9 (.force 41 61 (.force 26 56 (.force 60 22 (.force 40 20 (.fork 42 43 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203a09_2022202000060 : Winning 26 0x203a09 0x2022202000060 :=
  nodePacked 45 1 false
    [(0x4514, .force 7 15 (.force 29 61 (.fork 63 42 46))),
    (0x80, .force 4 8 (.force 29 61 (.fork 63 42 46))),
    (0xfffdddddfddf8000, .force 1 2 (.fork 8 4 10))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2020090a3_2000222000202600,
     True.intro⟩

public theorem win_203a09_2222002000060 : Winning 26 0x203a09 0x2222002000060 :=
  nodePacked 33 1 false
    [(0xfffdddddfddf0506, .fork 15 7 14),
    (0x10, .force 7 15 (.force 10 8 (.force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32)))))),
    (0xc080, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20809b_8000002002002824 : Winning 26 0x20809b 0x8000002002002824 :=
  nodePacked 49 6 false
    [(0x7775f71970554740, .force 55 38 (.force 39 23 (.force 51 27 (.fork 17 33 34)))),
    (0x800080085081000, .force 17 33 (.force 51 34 (.force 55 38 (.fork 39 23 27)))),
    (0x8800c608820000, .force 41 61 (.force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 28 44 (.fork 24 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20809b_8002002000002824 : Winning 26 0x20809b 0x8002002000002824 :=
  nodePacked 25 6 false
    [(0x2200020000005740, .force 55 38 (.force 39 23 (.force 51 27 (.fork 17 29 34)))),
    (0x5dfdfddffddf0000, .force 12 8 (.force 9 6 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a19_8000200000001e2 : Winning 26 0x208a19 0x8000200000001e2 :=
  nodePacked 25 2 false
    [(0xf777fdbbdddd6404, .force 17 29 (.force 51 34 (.fork 38 12 55))),
    (0x88004420021000, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209087_4000042000400038 : Winning 26 0x209087 0x4000042000400038 :=
  nodePacked 60 6 false
    [(0x8fff10de9f9f0f40, .force 13 14 (.force 61 41 (.fork 45 29 30))),
    (0x600060002000, .force 28 44 (.force 41 61 (.force 20 40 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52))))))),
    (0x90000004000, .force 28 44 (.force 30 45 (.force 31 29 (.force 16 26 (.force 24 20 (.fork 48 32 36)))))),
    (0x2000020000000000, .force 14 13 (.force 45 30 (.force 40 20 (.force 44 28 (.force 36 32 (.force 47 46 (.force 24 48 (.force 31 63 (.force 26 16 (.force 25 27 (.fork 38 50 51)))))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204a640008_1048200004888000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204a640008_1208200004888000,
     True.intro⟩

public theorem win_209093_10022000400128 : Winning 26 0x209093 0x10022000400128 :=
  nodePacked 60 2 false
    [(0xfef99df9b9b0e44, .force 45 30 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0x6000400064046000, .force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))),
    (0x8000040000000000, .force 45 30 (.force 13 14 (.force 29 61 (.force 25 17 (.fork 38 51 55)))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200ae40008_b008004188000,
     True.intro⟩

public theorem win_20928c_6000020862 : Winning 26 0x20928c 0x6000020862 :=
  nodePacked 60 0 false
    [(0x41000a0804900001, .force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 14 61))))),
    (0x2efdc105fb0d6510, .force 22 41 (.force 23 20 (.force 42 62 (.fork 63 0 43)))),
    (0x8000040000000000, .force 28 44 (.force 30 45 (.force 31 29 (.force 26 16 (.fork 22 18 41))))),
    (0x100000000000, .force 13 14 (.force 45 30 (.force 61 29 (.force 62 63 (.fork 22 41 42)))))]
    [22, 33, 36, 39, 45, 49] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_204c611000_9000000091048100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_204c611000_9100000091040100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_204c611000_b000000091040100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_204c611000_d000000091040100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_204c611000_9010000091040100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_204c611000_9000010091040100,
     True.intro⟩

public theorem win_20928c_6200000862 : Winning 26 0x20928c 0x6200000862 :=
  nodePacked 45 0 false
    [(0x2fbd0f0d1d9d0511, .force 14 13 (.force 30 60 (.force 46 62 (.force 63 29 (.fork 47 31 44))))),
    (0xc000a2006000, .force 60 30 (.force 22 41 (.force 20 23 (.force 0 40 (.fork 42 62 63))))),
    (0x40000000, .force 13 14 (.force 29 61 (.force 46 63 (.force 44 47 (.force 60 28 (.force 22 41 (.force 20 23 (.force 0 40 (.force 8 4 (.force 42 62 (.fork 25 17 59))))))))))),
    (0x4000100000000000, .force 13 14 (.force 29 61 (.force 30 60 (.force 63 46 (.fork 31 28 47))))),
    (0x1000000000000000, .force 13 14 (.force 29 61 (.force 17 25 (.force 63 46 (.force 23 43 (.force 22 20 (.fork 42 0 62))))))),
    (0x8000000000000000, .force 13 14 (.force 60 30 (.force 22 41 (.force 20 23 (.force 0 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))]
    [17, 22, 36, 39, 49, 54] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20200c829_260020002680,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20200c829_260004002680,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20200c829_270000002680,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20200c829_2e0000002680,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20200c829_2000260000002680,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20200c829_400260000002680,
     True.intro⟩

public theorem win_209c11_20044001e0 : Winning 26 0x209c11 0x20044001e0 :=
  nodePacked 52 1 false
    [(0x7767bb1f9919620e, .force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))),
    (0x88008000820000, .force 13 14 (.force 36 20 (.force 48 24 (.force 63 42 (.force 29 46 (.force 61 45 (.fork 60 56 62))))))),
    (0x22000000, .force 20 36 (.force 60 40 (.force 30 45 (.force 38 55 (.force 42 63 (.force 46 34 (.fork 14 13 62))))))),
    (0x8800440000000000, .force 20 36 (.force 13 14 (.force 60 40 (.force 38 55 (.force 44 28 (.force 41 35 (.force 61 1 (.fork 45 29 30))))))))]
    [18, 30, 38] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2c6220001_10000200d8088,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2c6220001_10000200d8808,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2c6220001_90000200d8008,
     True.intro⟩

public theorem win_209c11_100020040001e0 : Winning 26 0x209c11 0x100020040001e0 :=
  nodePacked 22 1 false
    [(0x77673b9ad99d620e, .force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))),
    (0x88404420020000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x8800840102000000, .force 13 14 (.force 20 23 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209c11_80000020040001e0 : Winning 26 0x209c11 0x80000020040001e0 :=
  nodePacked 22 1 false
    [(0x6b4ee64fea0e6206, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x8, .force 13 14 (.force 23 20 (.force 38 55 (.force 51 25 (.force 27 39 (.force 34 17 (.force 43 59 (.force 42 46 (.force 41 40 (.force 44 35 (.force 61 1 (.force 45 29 (.fork 60 28 30))))))))))))),
    (0x1000100001010000, .force 23 20 (.force 38 55 (.force 51 25 (.force 27 39 (.force 19 31 (.force 3 35 (.force 2 1 (.force 34 17 (.fork 42 46 62))))))))),
    (0x431091010100000, .force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 3 1 (.force 35 19 (.fork 41 44 60)))))))),
    (0x8000000000, .force 14 13 (.force 20 23 (.force 55 38 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609388_1000004002100870,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609388_1010004002000870,
     True.intro⟩

public theorem win_20c80b_2000c0020a4 : Winning 26 0x20c80b 0x2000c0020a4 :=
  nodePacked 25 4 false
    [(0x8880040000001700, .force 17 29 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x7777f9fff1df0000, .force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6)))),
    (0x8000000000000, .force 29 17 (.force 63 42 (.force 31 47 (.force 30 28 (.fork 46 12 62)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b188_2022004854,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b188_2022004c50,
     True.intro⟩

public theorem win_2240c3_be08 : Winning 26 0x2240c3 0xbe08 :=
  nodePacked 8 2 false
    [(0x77ff33ff5d5d0034, .force 42 63 (.fork 25 29 59)),
    (0x8800cc00a2800000, .force 5 4 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224a03_b0d8 : Winning 26 0x224a03 0xb0d8 :=
  nodePacked 5 2 false
    [(0xddddddddffdd0504, .force 33 49 (.force 37 53 (.fork 41 45 61))),
    (0x2222222200000000, .force 8 10 (.force 42 63 (.fork 25 29 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_224a03_b0e8 : Winning 26 0x224a03 0xb0e8 :=
  nodePacked 4 2 false
    [(0xddffddffdddd0504, .force 41 61 (.fork 25 29 57)),
    (0x2200220022000000, .force 51 34 (.force 63 42 (.fork 55 38 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_229301_1020402000070 : Winning 26 0x229301 0x1020402000070 :=
  nodePacked 7 1 false
    [(0xfffefdfbfddd6006, .fork 11 3 10),
    (0xc08, .force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22b00c_2006004004022 : Winning 26 0x22b00c 0x2006004004022 :=
  nodePacked 50 0 false
    [(0x4c08040500000501, .force 29 25 (.force 46 63 (.force 45 61 (.force 60 30 (.fork 44 28 47))))),
    (0x33f13b0a90d90ad0, .force 29 25 (.force 63 46 (.force 0 42 (.fork 34 18 51)))),
    (0x40040000, .force 29 25 (.force 61 45 (.force 63 46 (.force 62 60 (.fork 42 0 22))))),
    (0xc00009000000, .force 25 29 (.force 34 18 (.force 0 51 (.force 42 63 (.fork 8 4 59))))),
    (0x22000000, .force 6 9 (.force 34 18 (.force 0 51 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))),
    (0x8000000000000000, .force 18 34 (.force 19 16 (.force 25 29 (.force 22 28 (.force 20 23 (.force 9 6 (.fork 41 57 60)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_244623000_1101200030040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_244623000_1011200030040008,
     True.intro⟩

public theorem win_22b00c_2006020004022 : Winning 26 0x22b00c 0x2006020004022 :=
  nodePacked 51 0 false
    [(0x121400050001, .force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0xfff1ed03dbd00fd0, .force 19 35 (.force 18 16 (.fork 34 0 50))),
    (0x800080000, .force 39 27 (.force 7 11 (.force 23 55 (.force 0 34 (.fork 63 42 43)))))]
    [26, 39, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200e300088_9008001881800,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200e300088_b008001880800,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200e300088_9009001880800,
     True.intro⟩

public theorem win_22b00c_2007000004022 : Winning 26 0x22b00c 0x2007000004022 :=
  nodePacked 39 0 false
    [(0x7f79b70fd95d0751, .force 7 11 (.force 23 55 (.force 29 25 (.fork 63 43 46)))),
    (0x8080480022800880, .force 51 27 (.force 19 35 (.force 18 16 (.fork 34 0 50))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203008819_100222000400380,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203008819_110222000000380,
     True.intro⟩

public theorem win_22b00c_200e000004022 : Winning 26 0x22b00c 0x200e000004022 :=
  nodePacked 36 0 false
    [(0x4dd90f0f89dd0fd1, .force 29 25 (.force 45 61 (.force 46 63 (.force 60 30 (.fork 44 28 47))))),
    (0xb220500072000000, .force 48 24 (.force 18 33 (.force 16 19 (.force 0 32 (.fork 34 50 51))))),
    (0xa00000000000, .force 9 6 (.force 24 48 (.force 25 29 (.force 26 27 (.force 41 57 (.fork 11 7 56))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200309188_10222004000830,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200309188_110222000000830,
     True.intro⟩

public theorem win_22b00c_6006000004022 : Winning 26 0x22b00c 0x6006000004022 :=
  nodePacked 26 0 false
    [(0x7ff03f0f59dc0fd1, .force 31 16 (.force 29 25 (.fork 63 46 47))),
    (0x8000c00080010000, .force 11 7 (.force 25 29 (.force 41 56 (.fork 9 6 57)))),
    (0x22000000, .force 31 16 (.force 63 47 (.force 23 43 (.force 42 0 (.fork 22 20 62)))))]
    [36, 39, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d003_600e000002044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d003_6007000002044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d003_e006000002044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d003_7006000002044,
     True.intro⟩

public theorem win_249841_444003a0 : Winning 26 0x249841 0x444003a0 :=
  nodePacked 37 1 false
    [(0xbff1bf9b0999041e, .force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))),
    (0x20000b2024000, .force 42 63 (.force 32 47 (.force 48 16 (.force 3 33 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 36 24 44)))))))),
    (0x400c404400000000, .force 42 63 (.force 32 47 (.force 16 48 (.force 17 19 (.force 25 29 (.fork 13 14 49))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000249841_444023a0,
     True.intro⟩

public theorem win_249841_20444000b0 : Winning 26 0x249841 0x20444000b0 :=
  nodePacked 52 1 false
    [(0xefeffddfbb9b0002, .force 9 3 (.force 10 8 (.fork 14 2 13))),
    (0x4, .force 3 9 (.force 48 33 (.force 16 32 (.force 17 19 (.force 25 29 (.fork 51 34 38)))))),
    (0x208, .force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 2 50 (.fork 14 10 13)))))),
    (0x1000020000006500, .force 3 9 (.force 1 2 (.force 33 48 (.force 17 49 (.force 25 29 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_249841_20444001a0 : Winning 26 0x249841 0x20444001a0 :=
  nodePacked 52 1 false
    [(0x2000002, .force 13 14 (.force 3 9 (.force 48 33 (.force 24 36 (.force 60 56 (.force 20 40 (.fork 16 28 32))))))),
    (0xeeeedccdb08b4404, .force 3 9 (.force 48 33 (.force 36 24 (.force 20 4 (.fork 60 40 56))))),
    (0x1101231209100018, .force 42 63 (.force 14 13 (.force 2 10 (.force 34 50 (.force 51 17 (.fork 38 25 46)))))),
    (0x2200, .force 63 42 (.force 47 31 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 20 36 (.force 60 40 (.force 44 28 (.force 41 35 (.fork 61 1 62)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_249841_100000444000b0 : Winning 26 0x249841 0x100000444000b0 :=
  nodePacked 37 1 false
    [(0x7fee7bccbb8a6506, .force 42 63 (.force 32 47 (.force 48 16 (.fork 3 9 33)))),
    (0x8001840300010208, .force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000249841_100000445000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000249841_100010444000b0,
     True.intro⟩

public theorem win_249841_100000444001a0 : Winning 26 0x249841 0x100000444001a0 :=
  nodePacked 37 1 false
    [(0x7fee7bdcbb9a6416, .force 42 63 (.force 32 47 (.force 48 16 (.fork 3 9 33)))),
    (0x8001840300010208, .force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_249901_40444000b0 : Winning 26 0x249901 0x40444000b0 :=
  nodePacked 6 1 false
    [(0xffefff9fbb9b0006, .force 14 13 (.fork 9 3 10)),
    (0x2608, .force 42 63 (.force 25 59 (.force 17 29 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))]
    [14, 37, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249941_40444040b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249941_60444000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249941_100040444000b0,
     True.intro⟩

public theorem win_260a09_100020407000004 : Winning 26 0x260a09 0x100020407000004 :=
  nodePacked 27 1 false
    [(0xfafff9fbf0d9a0a2, .force 8 10 (.fork 12 4 6)),
    (0x400040000005450, .force 16 19 (.fork 48 32 33))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1460509_80004020e000802,
     True.intro⟩

public theorem win_260a09_10002040e000004 : Winning 26 0x260a09 0x10002040e000004 :=
  nodePacked 24 1 false
    [(0xfefffdfbf0d97052, .force 15 7 (.fork 10 5 8)),
    (0x85a0, .force 48 33 (.fork 16 19 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_268109_20044401802 : Winning 26 0x268109 0x20044401802 :=
  nodePacked 56 2 false
    [(0xfef7fdf3bb9066f4, .force 19 16 (.fork 51 34 35)),
    (0x8000c00090000, .force 42 63 (.fork 25 29 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_268109_100000044401802 : Winning 26 0x268109 0x100000044401802 :=
  nodePacked 41 2 false
    [(0xfefefdfcbb9066f4, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 42 63 (.fork 25 29 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_281309_20806000052 : Winning 26 0x281309 0x20806000052 :=
  nodePacked 44 2 false
    [(0xeefeece0e0c6e404, .force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))),
    (0x101001700010000, .force 11 10 (.force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0x10100000, .force 63 42 (.force 46 29 (.force 47 45 (.force 31 15 (.fork 23 27 43))))),
    (0x1000010000000000, .force 63 42 (.force 43 23 (.force 46 29 (.force 47 45 (.force 15 31 (.fork 10 5 11))))))]
    [5, 7, 11, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_18040802b_8020022004c4,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_18040802b_802002204484,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_18040802b_802002202484,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_18040802b_802002220484,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_18040802b_802022200484,
     True.intro⟩

public theorem win_28801d_4000040012400102 : Winning 26 0x28801d 0x4000040012400102 :=
  nodePacked 59 5 false
    [(0x3777fbb7ed977ee0, .force 51 35 (.fork 55 38 63)),
    (0x8088004800000000, .force 7 11 (.fork 5 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_289103_800040012400014 : Winning 26 0x289103 0x800040012400014 :=
  nodePacked 62 3 false
    [(0xb7fffbffed970888, .force 13 14 (.fork 5 9 10)),
    (0x660, .force 14 13 (.force 30 46 (.force 60 45 (.fork 61 41 63)))),
    (0x6000, .force 10 5 (.force 11 9 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_289150_4012400481 : Winning 26 0x289150 0x4012400481 :=
  nodePacked 37 1 false
    [(0x1020000000006026, .force 3 9 (.force 26 48 (.force 51 35 (.force 27 39 (.fork 31 16 23))))),
    (0x20000000208, .force 48 26 (.force 24 36 (.force 56 40 (.force 60 52 (.force 53 5 (.force 58 63 (.force 57 59 (.force 49 61 (.fork 51 50 54))))))))),
    (0xefdffd9fed970800, .force 5 53 (.force 9 3 (.fork 13 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_289150_4012400601 : Winning 26 0x289150 0x4012400601 :=
  nodePacked 41 1 false
    [(0x2002000020020002, .force 5 7 (.force 37 53 (.force 45 33 (.force 48 26 (.force 24 36 (.force 56 40 (.fork 60 30 52))))))),
    (0x600c, .force 5 7 (.force 37 53 (.force 26 48 (.force 16 31 (.force 17 18 (.force 33 45 (.fork 1 49 61))))))),
    (0x20, .force 13 14 (.force 61 1 (.force 45 29 (.force 37 33 (.force 26 48 (.force 11 56 (.force 3 7 (.force 51 35 (.force 27 39 (.fork 31 16 23)))))))))),
    (0x80, .force 13 14 (.force 61 1 (.force 45 29 (.force 37 33 (.force 53 5 (.force 49 57 (.force 48 26 (.force 50 51 (.force 24 36 (.force 56 40 (.fork 60 30 52))))))))))),
    (0xdfdddd9dcd950800, .force 5 7 (.force 37 53 (.force 45 33 (.force 61 1 (.fork 13 14 29))))),
    (0x20202200000000, .force 13 14 (.force 7 5 (.force 11 3 (.force 26 56 (.force 31 16 (.force 27 23 (.force 47 63 (.force 43 59 (.fork 39 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_291809_1040012400024 : Winning 26 0x291809 0x1040012400024 :=
  nodePacked 62 1 false
    [(0xbffefbffed96e002, .force 8 4 (.fork 9 6 10)),
    (0x6d0, .force 51 35 (.fork 17 18 34))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_206508440_1040081041208,
     True.intro⟩

public theorem win_291809_1040012400120 : Winning 26 0x291809 0x1040012400120 :=
  nodePacked 59 1 false
    [(0xb7f6fbf3ed90e6d2, .force 51 35 (.fork 17 18 34)),
    (0x4008000c00060000, .force 2 1 (.force 27 43 (.fork 31 23 26)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206428600_1040081041048,
     True.intro⟩

public theorem win_295009_1040012400024 : Winning 26 0x295009 0x1040012400024 :=
  nodePacked 62 1 false
    [(0xb7f6fbf3ed90aed2, .force 51 35 (.fork 17 18 34)),
    (0x400060000, .force 15 13 (.force 51 35 (.force 27 39 (.fork 31 23 26)))),
    (0x808000800000000, .force 8 4 (.force 31 26 (.force 15 13 (.force 63 47 (.fork 23 27 43)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_206428440_1040081041208,
     True.intro⟩

public theorem win_295009_1040012400120 : Winning 26 0x295009 0x1040012400120 :=
  nodePacked 59 1 false
    [(0x2642, .force 51 35 (.fork 17 18 34)),
    (0xf7fefbffed968890, .force 2 1 (.fork 6 9 10))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206508600_1040081041048,
     True.intro⟩

public theorem win_344015_4000440044400400 : Winning 26 0x344015 0x4000440044400400 :=
  nodePacked 58 1 false
    [(0xbb73bbbbb989aaea, .force 34 50 (.force 51 17 (.force 38 55 (.fork 12 8 25)))),
    (0x88004002021100, .force 34 50 (.force 3 1 (.force 60 40 (.force 52 36 (.fork 48 33 56))))),
    (0x4000400000000, .force 38 55 (.force 3 1 (.force 60 40 (.force 48 33 (.fork 52 36 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5010d1_400400c128 : Winning 26 0x5010d1 0x400400c128 :=
  nodePacked 50 1 false
    [(0xffeaff8ffbaf2e06, .fork 52 36 37),
    (0x1000000000, .force 60 40 (.force 21 23 (.force 63 42 (.force 62 61 (.force 58 54 (.force 48 53 (.fork 52 37 56))))))),
    (0x1000000000000, .force 37 52 (.force 60 40 (.force 21 23 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 63 42 46))))))),
    (0x10000000000000, .force 60 40 (.force 28 44 (.force 21 23 (.force 25 19 (.force 29 17 (.fork 63 42 46))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2022a040a_3022020008021,
     True.intro⟩

public theorem win_5010d1_6004008128 : Winning 26 0x5010d1 0x6004008128 :=
  nodePacked 48 1 false
    [(0xffcaff8ffa8f2e06, .fork 36 24 52),
    (0x1000000, .force 32 16 (.force 40 60 (.fork 36 44 52))),
    (0x10000000000000, .force 32 16 (.force 40 60 (.fork 36 24 44))),
    (0x20000000000000, .force 21 23 (.fork 36 24 52))]
    [14, 21, 36, 50] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2062a000a_3022020008021,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2062a000a_b022020008001,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2062a000a_3022020018001,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2062a000a_3022020008401,
     True.intro⟩

public theorem win_5010d1_4004004008128 : Winning 26 0x5010d1 0x4004004008128 :=
  nodePacked 14 1 false
    [(0xffeaff8ffbaf2e06, .fork 52 36 37),
    (0x10001000000000, .force 21 23 (.force 2 10 (.fork 42 62 63))),
    (0x1000000000000, .force 37 52 (.force 21 23 (.force 2 10 (.fork 42 62 63))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5050d1_4006004008128,
     True.intro⟩

public theorem win_50d044_1000014000002409 : Winning 26 0x50d044 0x1000014000002409 :=
  nodePacked 26 1 false
    [(0xaffebabdbbab0bb2, .force 30 18 (.fork 62 42 46)),
    (0x4000440040040000, .force 21 23 (.force 16 31 (.force 48 37 (.fork 24 28 36)))),
    (0x1000200000000, .force 62 42 (.fork 30 18 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_529018_1008044400000041 : Winning 26 0x529018 0x1008044400000041 :=
  nodePacked 46 1 false
    [(0x6db7bbbbdd0d6fa6, .force 21 23 (.fork 29 25 63)),
    (0xa00000, .force 63 29 (.force 7 11 (.fork 52 36 37))),
    (0x8000000022000000, .force 21 23 (.force 7 11 (.fork 52 36 37)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_24a001809_1208222000008200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_24a001809_1048222000008200,
     True.intro⟩

public theorem win_529018_1008404400000041 : Winning 26 0x529018 0x1008404400000041 :=
  nodePacked 42 1 false
    [(0xeda7bb8bffad6726, .force 7 11 (.fork 52 36 37)),
    (0x880, .force 36 52 (.force 48 24 (.force 26 37 (.fork 18 30 33)))),
    (0x10003000000000, .force 14 13 (.force 23 21 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 18 (.fork 28 24 25)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048405009_104800d000008040,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048405009_120800d000008040,
     True.intro⟩

end TicTacToe.Qubic
