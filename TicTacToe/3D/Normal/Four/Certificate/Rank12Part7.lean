module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2064020509428_1000012402226281 : Winning 21 0x2064020509428 0x1000012402226281 :=
  nodePacked 51 1 false
    [(0xeff5e893dd850956, .fork 35 19 44),
    (0x100800080000, .force 54 6 (.force 62 2 (.fork 50 48 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2074020409428_1400082402222281 : Winning 21 0x2074020409428 0x1400082402222281 :=
  nodePacked 51 1 false
    [(0xebf5e093dd954956, .fork 35 19 44),
    (0x100800080000, .force 6 54 (.fork 2 14 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_208805420818c_480004200a4b2800 : Winning 21 0x208805420818c 0x480004200a4b2800 :=
  nodePacked 18 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8000000000800000, .force 31 29 (.force 48 33 (.fork 50 34 51))),
    (0x80000100000000, .force 47 35 (.fork 63 23 31))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805424818c_480084200a4b2800,
     True.intro⟩

public theorem win_208805420818c_480004200a4d2800 : Winning 21 0x208805420818c 0x480004200a4d2800 :=
  nodePacked 17 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x800000, .force 31 29 (.fork 47 35 63)),
    (0x8080000100000000, .force 47 35 (.fork 1 0 33))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805422818c_480084200a4d2800,
     True.intro⟩

public theorem win_208805420818c_480084200a492800 : Winning 21 0x208805420818c 0x480084200a492800 :=
  nodePacked 32 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 0 1 (.force 5 10 (.fork 4 6 12))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208815420818c_480084200a4b2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208815420818c_480084200a4d2800,
     True.intro⟩

public theorem win_2088054228188_80004200a4d2804 : Winning 21 0x2088054228188 0x80004200a4d2804 :=
  nodePacked 62 0 false
    [(0x3779735aa1105673, .fork 23 55 63),
    (0x80000000800000, .force 31 29 (.fork 47 35 63)),
    (0x8000000100000000, .force 47 35 (.force 46 14 (.fork 45 44 60)))]
    [34, 47, 50] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1280c01030060d_8004210ac820a2,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1280c01030060d_80042102c821a2,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1280c01030060d_80042182c820a2,
     True.intro⟩

public theorem win_2088054228188_80084200a4d2800 : Winning 21 0x2088054228188 0x80084200a4d2800 :=
  nodePacked 32 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x800000, .force 31 29 (.force 33 1 (.force 34 35 (.force 0 51 (.force 12 4 (.fork 60 44 45)))))),
    (0x8080000000000000, .force 60 45 (.force 44 12 (.force 40 36 (.force 0 20 (.fork 1 2 33)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154228188_80084200a4d2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154228188_480084200a4d2800,
     True.intro⟩

public theorem win_2088054228188_480004200a4d2800 : Winning 21 0x2088054228188 0x480004200a4d2800 :=
  nodePacked 2 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x800000, .force 31 29 (.fork 47 35 63)),
    (0x8080000100000000, .force 47 35 (.fork 1 0 33))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805422818c_480084200a4d2800,
     True.intro⟩

public theorem win_2088054248188_80004200a4b2804 : Winning 21 0x2088054248188 0x80004200a4b2804 :=
  nodePacked 62 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x80000000800000, .force 31 29 (.fork 47 35 63)),
    (0x8000000100000000, .force 47 35 (.force 46 14 (.fork 45 44 60)))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_12804010b0060d_8004a1024821a2,
     True.intro⟩

public theorem win_2088054248188_80084200a4b2800 : Winning 21 0x2088054248188 0x80084200a4b2800 :=
  nodePacked 32 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 33 48 (.force 34 35 (.force 2 50 (.force 0 1 (.force 5 10 (.fork 4 6 12)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154248188_80084200a4b2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154248188_480084200a4b2800,
     True.intro⟩

public theorem win_2088054248188_480004200a4b2800 : Winning 21 0x2088054248188 0x480004200a4b2800 :=
  nodePacked 2 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8000000000800000, .force 31 29 (.force 48 33 (.fork 50 34 51))),
    (0x80000100000000, .force 47 35 (.fork 63 23 31))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805424818c_480084200a4b2800,
     True.intro⟩

public theorem win_2088154208188_80084200a492804 : Winning 21 0x2088154208188 0x80084200a492804 :=
  nodePacked 62 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x800000, .force 31 29 (.force 14 46 (.force 38 50 (.force 4 55 (.force 12 0 (.fork 60 44 45)))))),
    (0x8080000000000000, .force 46 14 (.force 60 45 (.force 12 44 (.force 6 9 (.fork 4 0 5)))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_28481014458a00_84810080e1801048,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_28481014458a00_84010080e18010c8,
     True.intro⟩

public theorem win_2088154208188_80084200a4b2800 : Winning 21 0x2088154208188 0x80084200a4b2800 :=
  nodePacked 18 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 33 48 (.force 34 35 (.force 2 50 (.force 0 1 (.force 5 10 (.fork 4 6 12)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154248188_80084200a4b2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154248188_480084200a4b2800,
     True.intro⟩

public theorem win_2088154208188_80084200a4d2800 : Winning 21 0x2088154208188 0x80084200a4d2800 :=
  nodePacked 17 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x800000, .force 31 29 (.force 33 1 (.force 34 35 (.force 0 51 (.force 12 4 (.fork 60 44 45)))))),
    (0x8080000000000000, .force 60 45 (.force 44 12 (.force 40 36 (.force 0 20 (.fork 1 2 33)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154228188_80084200a4d2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154228188_480084200a4d2800,
     True.intro⟩

public theorem win_2088154208188_480084200a492800 : Winning 21 0x2088154208188 0x480084200a492800 :=
  nodePacked 2 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 0 1 (.force 5 10 (.fork 4 6 12))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208815420818c_480084200a4b2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208815420818c_480084200a4d2800,
     True.intro⟩

public theorem win_20c0220609241_e000222002802128 : Winning 21 0x20c0220609241 0xe000222002802128 :=
  nodePacked 60 1 false
    [(0x248000400020002, .force 20 40 (.force 28 44 (.force 31 30 (.fork 16 24 26)))),
    (0xdb5d199dd1d4c94, .force 17 1 (.force 51 34 (.fork 54 38 57))),
    (0x4000000000, .force 17 1 (.force 40 20 (.force 44 28 (.force 34 51 (.fork 32 35 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c8054248088_80000200a4b2d00 : Winning 21 0x20c8054248088 0x80000200a4b2d00 :=
  nodePacked 9 0 false
    [(0x777df35fa1105077, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 12 6 (.fork 60 44 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20e618c001008_840981880008e000 : Winning 21 0x20e618c001008 0x840981880008e000 :=
  nodePacked 53 0 false
    [(0x7354701673d60fd7, .fork 21 5 16),
    (0x80000000210020, .force 59 11 (.fork 25 8 24))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_18026050600a21_102020080008b1d8,
     True.intro⟩

public theorem win_20e618c001008_880981880008e000 : Winning 21 0x20e618c001008 0x880981880008e000 :=
  nodePacked 55 0 false
    [(0x7354701673d60fe7, .fork 21 4 16),
    (0x20000000210010, .force 58 10 (.force 25 24 (.fork 9 6 57)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_14020a16628001_120b0001200d0888,
     True.intro⟩

public theorem win_2272012408801_3000184204087100 : Winning 21 0x2272012408801 0x3000184204087100 :=
  nodePacked 50 1 false
    [(0x8fe9c09de9b70232, .force 62 2 (.fork 7 3 52)),
    (0x40100000000004cc, .force 63 21 (.fork 47 31 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2272012408801_3004180204087100 : Winning 21 0x2272012408801 0x3004180204087100 :=
  nodePacked 38 1 false
    [(0x4ff9409c699606fe, .force 63 21 (.fork 47 31 32)),
    (0x8000800180210000, .force 62 2 (.fork 7 3 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_3000880621684_800200a09a02b : Winning 21 0x3000880621684 0x800200a09a02b :=
  nodePacked 39 4 false
    [(0xff74ff5770044950, .fork 23 20 55),
    (0x80000004900000, .force 24 36 (.force 8 11 (.force 42 62 (.force 43 47 (.fork 40 41 56)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3008880621684_800200b09a02b,
     True.intro⟩

public theorem win_3000880621684_800a00209a02b : Winning 21 0x3000880621684 0x800a00209a02b :=
  nodePacked 27 4 false
    [(0x8090080001900010, .force 14 6 (.force 42 62 (.force 26 58 (.force 18 30 (.fork 50 34 38))))),
    (0x40000000004040, .force 11 8 (.force 42 62 (.force 43 59 (.force 41 40 (.fork 26 56 58))))),
    (0x7f24f70774040900, .force 6 14 (.force 20 23 (.force 36 24 (.force 4 52 (.fork 38 54 55))))),
    (0x4000000000, .force 36 24 (.force 11 8 (.force 42 62 (.force 43 59 (.force 26 58 (.fork 41 40 56))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3000888621684_800b00209a02b,
     True.intro⟩

public theorem win_30600a8440029_10000002172b0402 : Winning 21 0x30600a8440029 0x10000002172b0402 :=
  nodePacked 20 2 false
    [(0x424c004400000004, .force 43 40 (.force 11 59 (.force 15 7 (.fork 63 23 47)))),
    (0xadb0e9b94080ebd0, .force 50 51 (.fork 2 34 62))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8540029_10000002172b1402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8540029_10001002172b0402,
     True.intro⟩

public theorem win_30600a8500029_1000000217231402 : Winning 21 0x30600a8500029 0x1000000217231402 :=
  nodePacked 44 2 false
    [(0xeff4e9b54004ebd4, .force 19 23 (.fork 35 38 51)),
    (0x800800000, .force 43 40 (.force 11 59 (.force 7 15 (.force 4 6 (.fork 52 36 37))))),
    (0x8000000000000, .force 38 35 (.force 43 40 (.fork 23 19 63)))]
    [19, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31600a8500029_10000002172b1402,
     moveForcesPacked 51 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8500029_1004004217231402),
     True.intro⟩

public theorem win_30600a8500029_10000002172b0402 : Winning 21 0x30600a8500029 0x10000002172b0402 :=
  nodePacked 18 2 false
    [(0x424c004400000004, .force 43 40 (.force 11 59 (.force 15 7 (.fork 63 23 47)))),
    (0xadb0e9b94080ebd0, .force 50 51 (.fork 2 34 62))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8540029_10000002172b1402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8540029_10001002172b0402,
     True.intro⟩

public theorem win_30600a8500029_1000100217230402 : Winning 21 0x30600a8500029 0x1000100217230402 :=
  nodePacked 12 2 false
    [(0xeff0e9f54004ebd4, .force 19 23 (.fork 51 35 50)),
    (0xc000800800000, .force 6 9 (.fork 4 7 8))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8501029_10001002172b0402,
     True.intro⟩

public theorem win_30c0200609241_8040222022802128 : Winning 21 0x30c0200609241 0x8040222022802128 :=
  nodePacked 61 1 false
    [(0x8000400020002, .force 2 62 (.force 10 14 (.force 16 32 (.fork 26 31 58)))),
    (0x5fb0d1d9dd1d4c94, .force 17 1 (.fork 51 34 50)),
    (0x4000000000000, .force 17 1 (.force 32 16 (.fork 34 35 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_30c0200609241_a040222002802128 : Winning 21 0x30c0200609241 0xa040222002802128 :=
  nodePacked 29 1 false
    [(0xc000400020006, .force 16 32 (.force 24 36 (.force 28 20 (.fork 31 26 30)))),
    (0x1fb0d1d9dd1d4c90, .force 62 2 (.force 17 1 (.fork 51 34 50)))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c0220609241_e040222002802128,
     True.intro⟩

public theorem win_30c4014689000_9048003082842008 : Winning 21 0x30c4014689000 0x9048003082842008 :=
  nodePacked 57 0 false
    [(0x4504f08f69134ff5, .force 61 53 (.fork 41 1 40)),
    (0x800000000000002, .force 55 4 (.force 34 46 (.force 41 40 (.force 35 44 (.force 32 33 (.force 0 16 (.fork 10 5 58))))))),
    (0x2030030000000000, .force 62 2 (.force 10 58 (.force 0 5 (.fork 4 8 55))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_905401468a200_100200a042111059,
     True.intro⟩

public theorem win_30c4014689000_9088003082842008 : Winning 21 0x30c4014689000 0x9088003082842008 :=
  nodePacked 59 0 false
    [(0x434f00f61134777, .force 11 27 (.fork 41 40 56)),
    (0x300030008000800, .force 54 6 (.force 58 10 (.fork 62 2 50))),
    (0x2000000000000000, .force 62 2 (.force 54 6 (.fork 58 10 50)))]
    [7, 39, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_905401468a100_101200a042111019,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_905401468a100_100200b042111019,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_905401468a100_100200a042111059,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_905401468a100_100200a04211101d,
     True.intro⟩

public theorem win_30c4014689000_d008003082842008 : Winning 21 0x30c4014689000 0xd008003082842008 :=
  nodePacked 61 0 false
    [(0x554f08f69134ff5, .force 57 53 (.fork 41 1 40)),
    (0x800030000000002, .force 55 4 (.force 54 6 (.fork 53 52 57))),
    (0x220000000000000, .force 54 6 (.fork 41 1 40))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_905401468a002_100200a04211101d,
     True.intro⟩

public theorem win_380401020068d_42102482962 : Winning 21 0x380401020068d 0x42102482962 :=
  nodePacked 59 4 false
    [(0xf7f07b98ed93d010, .force 50 51 (.fork 18 33 34)),
    (0x4000600040000, .force 55 4 (.force 23 39 (.fork 63 43 51))),
    (0x8000000000000, .force 55 4 (.force 23 39 (.force 63 43 (.force 53 58 (.force 52 54 (.force 61 57 (.fork 60 56 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_380401020068d_800042102482862 : Winning 21 0x380401020068d 0x800042102482862 :=
  nodePacked 8 4 false
    [(0x80000000001010, .force 18 33 (.fork 50 34 51)),
    (0xf77c739ee597c000, .fork 4 12 55)]
    [27, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_380401020078d_80004210a482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_380401020078d_8000c2102482862,
     True.intro⟩

public theorem win_901401468a008_100200284a111011 : Winning 21 0x901401468a008 0x100200284a111011 :=
  nodePacked 8 1 false
    [(0xeee4fc87a0864666, .force 56 24 (.fork 11 7 41)),
    (0x80, .force 6 54 (.force 14 50 (.force 10 2 (.force 56 24 (.fork 11 9 41))))),
    (0x100020001000800, .force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 33 34)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_901401468a108_100200384a111011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_901401468a108_101200284a111011,
     True.intro⟩

public theorem win_901401468a100_100200b042111011 : Winning 21 0x901401468a100 0x100200b042111011 :=
  nodePacked 52 1 false
    [(0xeee4ec07a88646e6, .force 56 24 (.force 41 11 (.fork 35 3 44))),
    (0x8, .force 56 24 (.force 14 50 (.force 6 54 (.force 11 41 (.fork 10 2 9))))),
    (0x100120801000800, .force 50 14 (.force 54 6 (.force 53 55 (.fork 58 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_901401468a100_101200a042111011 : Winning 21 0x901401468a100 0x101200a042111011 :=
  nodePacked 36 1 false
    [(0xefe46806a9864ee6, .force 44 32 (.fork 35 3 41)),
    (0x940900000008, .force 56 24 (.force 11 41 (.force 14 50 (.force 6 54 (.fork 10 2 9))))),
    (0x20000000000, .force 3 35 (.force 6 54 (.force 11 7 (.force 14 50 (.fork 10 2 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9014222c40201_80024e2500001048 : Winning 21 0x9014222c40201 0x80024e2500001048 :=
  nodePacked 47 1 false
    [(0x7ff43098dd09edb6, .fork 21 17 20),
    (0x320000, .force 28 19 (.fork 30 26 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_9020483844048_4004a14790010 : Winning 21 0x9020483844048 0x4004a14790010 :=
  nodePacked 55 0 false
    [(0x7762f5a16802bfa7, .fork 63 43 59),
    (0x8810080000000000, .force 36 12 (.force 2 10 (.fork 0 1 17)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_90208a6804940_8100d88009009208,
     True.intro⟩

public theorem win_9020483844048_84004a14790000 : Winning 21 0x9020483844048 0x84004a14790000 :=
  nodePacked 4 0 false
    [(0xff72fda16802ada7, .fork 12 9 36),
    (0x1000001200, .force 0 17 (.fork 2 1 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_9020492844048_4004a0d710010 : Winning 21 0x9020492844048 0x4004a0d710010 :=
  nodePacked 55 0 false
    [(0xfd62fda1600aada7, .fork 9 12 57),
    (0x200000000001200, .fork 63 43 59)]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_90280a6804940_8100d80801089208,
     transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_90280a6804940_8100e80801089208,
     True.intro⟩

public theorem win_9020492844048_84004a0d710000 : Winning 21 0x9020492844048 0x84004a0d710000 :=
  nodePacked 4 0 false
    [(0xfd72fdb1600aada7, .fork 9 12 57),
    (0x200000000001200, .force 0 17 (.fork 2 1 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_9022040411429_1010240106288204 : Winning 21 0x9022040411429 0x1010240106288204 :=
  nodePacked 63 1 false
    [(0x67e6098a000668d2, .force 29 46 (.force 28 31 (.fork 24 20 36))),
    (0x800100, .force 59 55 (.force 24 36 (.force 29 46 (.fork 28 20 31)))),
    (0x901090100000, .force 17 34 (.force 50 49 (.force 58 53 (.force 46 29 (.fork 62 14 54))))),
    (0x4408000000, .force 24 36 (.force 28 20 (.force 4 8 (.force 59 55 (.fork 29 31 46))))),
    (0x20000000, .force 17 34 (.force 23 43 (.force 50 49 (.force 58 53 (.force 54 62 (.force 38 6 (.fork 36 24 39))))))),
    (0x400000000000, .force 24 36 (.force 4 8 (.force 59 55 (.force 6 7 (.force 50 49 (.force 58 53 (.fork 54 38 62))))))),
    (0x800000000000000, .force 8 4 (.force 29 46 (.force 28 31 (.fork 24 20 36))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9062082615020_8024005024088289,
     True.intro⟩

public theorem win_9022040411429_1010240906208204 : Winning 21 0x9022040411429 0x1010240906208204 :=
  nodePacked 63 1 false
    [(0x67e60980008e68d2, .force 29 46 (.force 28 31 (.fork 24 20 36))),
    (0x100, .force 59 55 (.force 29 46 (.force 28 31 (.fork 24 20 36)))),
    (0x500490100000, .force 33 18 (.force 50 49 (.force 23 43 (.force 58 53 (.force 54 62 (.force 38 6 (.fork 36 24 39))))))),
    (0x8000000, .force 24 36 (.force 29 46 (.fork 28 20 31))),
    (0x801020000000, .force 17 34 (.force 33 18 (.force 50 49 (.force 58 53 (.force 54 62 (.force 59 55 (.force 4 8 (.fork 6 7 38)))))))),
    (0x4200000000, .force 34 17 (.force 29 46 (.force 28 31 (.fork 24 20 36)))),
    (0x800000000000000, .force 8 4 (.force 29 46 (.force 28 31 (.fork 24 20 36))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9062082615020_8224005024088089,
     True.intro⟩

public theorem win_9022048401429_1010240007208304 : Winning 21 0x9022048401429 0x1010240007208304 :=
  nodePacked 59 1 false
    [(0x6666d0df101c60d2, .force 43 11 (.fork 63 23 55)),
    (0x8080080080800800, .force 16 32 (.force 19 35 (.fork 17 18 34))),
    (0x20000000, .force 17 34 (.force 16 32 (.fork 19 18 35)))]
    [16, 17, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a100_100200a042111059,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a100_100200a04211101d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a100_101200a042111019,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a100_100200b042111019,
     True.intro⟩

public theorem win_9022048401429_1010240007218204 : Winning 21 0x9022048401429 0x1010240007218204 :=
  nodePacked 31 1 false
    [(0xe7e6d9d7000468d2, .fork 19 23 35),
    (0x100000, .force 28 29 (.force 17 34 (.fork 19 23 35))),
    (0x20800000, .force 17 34 (.force 35 19 (.force 38 44 (.force 6 54 (.fork 4 7 8))))),
    (0x800000800000000, .force 8 4 (.force 23 19 (.force 63 43 (.fork 29 28 46))))]
    [8, 17, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022082615c00_80040050248880a9,
     moveForcesPacked 29 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022082615c04_80040050240880eb),
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022082617c00_80060050240882a9),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022082615c00_80040050240880e9,
     True.intro⟩

public theorem win_9022048401429_1010240007228204 : Winning 21 0x9022048401429 0x1010240007228204 :=
  nodePacked 29 1 false
    [(0xe7e6d9d7001468d2, .force 19 35 (.fork 31 23 28)),
    (0x890080000, .force 16 32 (.force 63 46 (.force 43 23 (.fork 59 11 55)))),
    (0x800000, .force 35 19 (.force 38 44 (.force 6 54 (.fork 4 7 8)))),
    (0x800000000000000, .force 8 4 (.force 19 35 (.fork 31 23 28)))]
    [8, 16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022068401429_1010240007228304,
     moveForcesPacked 31 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022082615c04_80040050240880eb),
     True.intro⟩

public theorem win_9022060401429_1010240006228304 : Winning 21 0x9022060401429 0x1010240006228304 :=
  nodePacked 59 1 false
    [(0x676699df009d68d2, .force 31 28 (.fork 63 46 55)),
    (0x8080400008000000, .force 24 36 (.force 16 32 (.fork 28 20 31))),
    (0x90000000, .force 16 32 (.fork 63 46 55))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a002_100200a04211101d,
     True.intro⟩

public theorem win_9022060401429_1010240007228204 : Winning 21 0x9022060401429 0x1010240007228204 :=
  nodePacked 27 1 false
    [(0xe7e6d9d7001468d2, .force 19 35 (.fork 31 23 28)),
    (0x890080000, .force 16 32 (.force 63 46 (.force 43 23 (.fork 59 11 55)))),
    (0x800000, .force 35 19 (.force 38 44 (.force 6 54 (.fork 4 7 8)))),
    (0x800000000000000, .force 8 4 (.force 19 35 (.fork 31 23 28)))]
    [8, 16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022068401429_1010240007228304,
     moveForcesPacked 31 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022082615c04_80040050240880eb),
     True.intro⟩

public theorem win_9022082615400_80040050240880a9 : Winning 21 0x9022082615400 0x80040050240880a9 :=
  nodePacked 11 1 false
    [(0x104, .force 1 61 (.force 57 9 (.force 60 54 (.force 28 44 (.fork 20 23 24))))),
    (0x10, .force 6 2 (.force 1 61 (.fork 9 8 57))),
    (0x7df2f58f59162000, .fork 9 8 57),
    (0x200080000000000, .force 23 20 (.force 8 9 (.force 42 59 (.fork 2 6 62))))]
    [1, 6, 9, 23] (by decide +kernel)
    ⟨moveForcesPacked 2 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c04_80040050240880eb),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c00_80040050240880e9,
     moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082617c00_80060050240882a9),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c00_80040050248880a9,
     True.intro⟩

public theorem win_9022082615400_8004005024888029 : Winning 21 0x9022082615400 0x8004005024888029 :=
  nodePacked 43 1 false
    [(0x3ff2f08f59162302, .force 2 6 (.fork 42 40 62)),
    (0x50000000054, .force 1 61 (.force 57 9 (.force 60 54 (.fork 52 7 56)))),
    (0x4000000000000800, .force 7 52 (.force 45 33 (.force 42 40 (.force 47 32 (.force 44 46 (.force 60 28 (.fork 57 9 54)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_905401468a200_100200a042111059,
     True.intro⟩

public theorem win_902403844200a_100210a2022a1020 : Winning 21 0x902403844200a 0x100210a2022a1020 :=
  nodePacked 53 0 false
    [(0xefd4ed1d0191cfd5, .fork 30 26 31),
    (0xc4000000, .force 63 58 (.force 59 55 (.fork 43 11 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9024040b001a8_801000b024441011 : Winning 21 0x9024040b001a8 0x801000b024441011 :=
  nodePacked 46 1 false
    [(0x7fe6ad079b03ee46, .fork 35 19 44),
    (0x100800080000, .force 11 15 (.force 9 10 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9024040b001a8_801040b004441011 : Winning 21 0x9024040b001a8 0x801040b004441011 :=
  nodePacked 29 1 false
    [(0x7fe6ad079b03ee46, .fork 35 19 44),
    (0x100800080000, .force 15 11 (.force 61 1 (.fork 45 13 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_902e042218010_8400100c461025 : Winning 21 0x902e042218010 0x8400100c461025 :=
  nodePacked 34 1 false
    [(0x8f72d909b1986fc8, .force 1 61 (.fork 45 33 60)),
    (0x7000200200000000, .force 42 46 (.force 47 32 (.fork 35 43 44)))]
    [1, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_902e442218010_8400100c461027,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_902e442218010_8404100c461025,
     True.intro⟩

public theorem win_902e042218010_8400140c461021 : Winning 21 0x902e042218010 0x8400140c461021 :=
  nodePacked 2 1 false
    [(0xef72dd09b1986fca, .fork 45 33 60),
    (0x200200000000, .force 9 57 (.force 35 44 (.force 3 19 (.force 11 7 (.force 8 10 (.force 42 59 (.fork 43 40 47)))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_902e042218014_108400140c461021,
     True.intro⟩

public theorem win_9052444820028_10022000027c8401 : Winning 21 0x9052444820028 0x10022000027c8401 :=
  nodePacked 28 1 false
    [(0x6ff4d0dba9017bd6, .fork 43 41 63),
    (0x80000a0000000000, .force 38 46 (.force 36 39 (.fork 32 44 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9160088500029_1000004017211412 : Winning 21 0x9160088500029 0x1000004017211412 :=
  nodePacked 55 2 false
    [(0xef72e9b36004abc4, .force 17 34 (.fork 19 23 35)),
    (0xc00884000, .force 50 49 (.force 43 40 (.fork 59 11 63)))]
    [17, 50] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_18a54014421008_d0400000e2308081,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_18a54014421008_90400000e2308481,
     True.intro⟩

public theorem win_9160088500029_1000004017231402 : Winning 21 0x9160088500029 0x1000004017231402 :=
  nodePacked 29 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x4000, .force 50 49 (.force 33 18 (.fork 19 23 35))),
    (0x800800000, .force 43 40 (.force 11 59 (.fork 15 7 39))),
    (0x2000000000000, .force 33 18 (.fork 19 23 35))]
    [4, 19, 33, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8500029_1000004017231412,
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8540029_10040042172b1402)),
     moveForcesPacked 49 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8500029_1004004217231402),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8500029_1004004017231402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8500029_1080004017231402,
     True.intro⟩

public theorem win_9160088500029_1004004017211402 : Winning 21 0x9160088500029 0x1004004017211402 :=
  nodePacked 14 2 false
    [(0xef72e9b74004abc4, .fork 19 23 35),
    (0x820880000, .force 17 34 (.force 15 39 (.force 43 40 (.fork 11 7 59))))]
    [4, 17, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9160088504029_1004004017211412,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9160088504029_1004004017231402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9160088504029_1084004017211402,
     True.intro⟩

public theorem win_9160088500029_1080004017211402 : Winning 21 0x9160088500029 0x1080004017211402 :=
  nodePacked 4 2 false
    [(0xef70e9954004cbc4, .force 50 49 (.fork 19 23 35)),
    (0x2002a20882000, .force 17 34 (.force 7 6 (.fork 15 11 39)))]
    [17, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9160088500039_1080004017231402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9160088500039_1084004017211402,
     True.intro⟩

public theorem win_9240020d00851_108000d042228088 : Winning 21 0x9240020d00851 0x108000d042228088 :=
  nodePacked 37 1 false
    [(0xef765b0e9d0c7726, .fork 32 16 47),
    (0x800100010000, .force 8 12 (.force 10 9 (.fork 2 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9248020500851_1080084042a28088 : Winning 21 0x9248020500851 0x1080084042a28088 :=
  nodePacked 63 1 false
    [(0x6f76933f9d0d6626, .fork 12 8 46),
    (0x400000001100, .force 62 2 (.force 58 53 (.fork 50 49 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9248020500851_9080004042a28088 : Winning 21 0x9248020500851 0x9080004042a28088 :=
  nodePacked 43 1 false
    [(0xf7641169d0c7726, .force 47 35 (.fork 32 16 37)),
    (0x2000122900010000, .force 62 2 (.force 12 8 (.fork 36 24 52))),
    (0x4000000000000000, .force 61 13 (.force 12 8 (.fork 36 24 52)))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_92c0021500c18_9100432214001101,
     True.intro⟩

end TicTacToe.Qubic
