module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29408_8000400000301 : Winning 28 0x29408 0x8000400000301 :=
  nodePacked 22 1 false
    [(0xeee2ddd9fbb96072, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x115002204040884, .force 60 41 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45))))),
    (0x1000220000000000, .force 7 11 (.force 14 13 (.force 2 6 (.force 37 52 (.force 42 62 (.fork 26 48 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_8000400002101 : Winning 28 0x29408 0x8000400002101 :=
  nodePacked 22 1 false
    [(0xeee2ddd9fbb94272, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x115002204040884, .force 60 41 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45))))),
    (0x1000220000000000, .force 7 11 (.force 6 9 (.force 2 14 (.force 37 52 (.force 42 62 (.fork 26 48 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_8000400004101 : Winning 28 0x29408 0x8000400004101 :=
  nodePacked 41 1 false
    [(0xaee69cd9babd2276, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x2200000080, .force 60 22 (.force 9 6 (.force 28 44 (.force 25 57 (.force 30 45 (.fork 29 21 31)))))),
    (0x4111610045400800, .force 9 6 (.force 25 57 (.force 21 29 (.force 1 61 (.force 13 5 (.fork 49 33 37)))))),
    (0x1000000000000000, .force 11 7 (.force 9 6 (.force 26 56 (.force 48 37 (.force 24 36 (.fork 25 27 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_8000404000041 : Winning 28 0x29408 0x8000404000041 :=
  nodePacked 60 1 false
    [(0xff78ffb0bfd0bb6, .force 14 13 (.force 28 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))),
    (0xe000000000006000, .force 28 44 (.force 30 45 (.force 22 41 (.force 25 19 (.fork 29 21 31))))),
    (0x100010000000, .force 45 30 (.force 13 14 (.force 29 61 (.force 25 21 (.force 37 49 (.fork 41 22 33)))))),
    (0x6000e0000000, .force 28 44 (.force 22 41 (.force 25 19 (.force 13 14 (.force 37 49 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_8000404000201 : Winning 28 0x29408 0x8000404000201 :=
  nodePacked 63 1 false
    [(0x7240010000106022, .force 31 47 (.force 29 46 (.force 25 21 (.force 23 43 (.force 19 27 (.fork 28 22 30)))))),
    (0xdb70efb1bed09d4, .force 14 13 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))),
    (0xb000c0000000, .force 29 46 (.force 23 43 (.force 21 25 (.force 22 20 (.force 14 13 (.force 6 2 (.force 7 11 (.force 5 4 (.fork 37 52 53)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002610800_100020004080081,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002610800_110020004080001,
     True.intro⟩

public theorem win_29408_8004400000041 : Winning 28 0x29408 0x8004400000041 :=
  nodePacked 22 1 false
    [(0xeee68993bbb96336, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x111002804040880, .force 60 41 (.force 44 28 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 13 14 61)))))),
    (0x1000320040000000, .force 7 11 (.force 13 14 (.force 37 52 (.force 49 25 (.force 33 1 (.fork 48 18 26))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249201_1022200000028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249201_1202200000028,
     True.intro⟩

public theorem win_29408_8004400000201 : Winning 28 0x29408 0x8004400000201 :=
  nodePacked 42 1 false
    [(0x4044200040446066, .force 11 7 (.force 26 58 (.force 41 56 (.force 43 40 (.force 63 23 (.force 47 31 (.fork 37 32 48))))))),
    (0xabb3d9bbbbb90990, .force 14 13 (.force 2 6 (.force 26 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x1400020004000000, .force 14 13 (.force 2 6 (.force 22 62 (.force 7 11 (.force 37 52 (.force 47 32 (.force 63 31 (.force 29 46 (.force 23 43 (.fork 21 20 25))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_8044400000001 : Winning 28 0x29408 0x8044400000001 :=
  nodePacked 46 1 false
    [(0x7ff7bbbbffdd6036, .force 11 7 (.fork 9 6 8)),
    (0x200bc0, .force 63 29 (.force 14 13 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_240001029_1001222000008000,
     True.intro⟩

public theorem win_29408_8404400000001 : Winning 28 0x29408 0x8404400000001 :=
  nodePacked 42 1 false
    [(0xfff7bbbbfffd6036, .force 11 7 (.fork 9 6 8)),
    (0xbc0, .force 26 58 (.force 48 37 (.force 18 33 (.force 16 19 (.force 21 31 (.force 25 29 (.fork 24 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_808000400000041 : Winning 28 0x29408 0x808000400000041 :=
  nodePacked 63 1 false
    [(0x27f70ffb0ffd0bb6, .force 47 31 (.force 14 13 (.force 46 29 (.force 45 44 (.fork 30 60 62))))),
    (0x5000600060006000, .force 31 47 (.force 23 43 (.force 19 27 (.force 11 7 (.force 18 16 (.force 48 33 (.force 58 53 (.fork 26 37 42)))))))),
    (0x900090000000, .force 13 14 (.force 29 46 (.force 21 25 (.force 45 61 (.force 23 43 (.force 22 20 (.fork 60 30 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_808000400000201 : Winning 28 0x29408 0x808000400000201 :=
  nodePacked 63 1 false
    [(0x900090000022, .force 23 43 (.force 13 14 (.force 29 46 (.force 21 25 (.force 22 20 (.force 45 61 (.fork 60 30 41))))))),
    (0x27f70ffb0ffd09d4, .force 47 31 (.force 14 13 (.force 46 29 (.force 45 44 (.fork 30 60 62))))),
    (0x5000600060006000, .force 23 43 (.force 11 7 (.force 31 47 (.force 19 27 (.force 18 16 (.force 48 33 (.force 24 36 (.force 58 53 (.fork 26 37 42)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_888000400000001 : Winning 28 0x29408 0x888000400000001 :=
  nodePacked 63 1 false
    [(0x7777fffbfffd6036, .force 9 6 (.fork 11 7 8)),
    (0xbc0, .force 31 47 (.force 29 46 (.force 30 28 (.force 13 14 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29408_1008000400000041 : Winning 28 0x29408 0x1008000400000041 :=
  nodePacked 42 1 false
    [(0xe0b7f0fbf1ed6006, .force 11 7 (.force 8 9 (.force 59 25 (.force 43 27 (.force 26 58 (.fork 41 40 56)))))),
    (0x900080000000bb0, .force 26 58 (.force 48 37 (.force 24 36 (.force 25 27 (.force 21 29 (.force 18 33 (.fork 16 19 31))))))),
    (0x2000a000000, .force 13 14 (.force 26 58 (.force 48 37 (.force 33 18 (.force 1 49 (.force 9 5 (.fork 11 7 8))))))),
    (0x400000004000000, .force 11 7 (.force 8 9 (.force 13 14 (.force 25 59 (.force 37 49 (.force 47 32 (.force 29 21 (.fork 63 31 46))))))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8001080000040408,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8001000000840408,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8401000000040408,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8021000000040408,
     True.intro⟩

public theorem win_29408_1008000400000201 : Winning 28 0x29408 0x1008000400000201 :=
  nodePacked 42 1 false
    [(0x8022000100016002, .force 11 7 (.force 26 58 (.force 56 41 (.force 48 37 (.force 24 36 (.force 25 27 (.fork 8 40 59))))))),
    (0x6884d8d8f9ec0174, .force 11 7 (.force 13 14 (.force 26 58 (.force 37 48 (.force 49 25 (.force 33 1 (.fork 41 45 56))))))),
    (0x110222000000880, .force 14 13 (.force 2 6 (.force 26 58 (.force 22 62 (.force 18 30 (.force 19 16 (.force 25 28 (.force 24 27 (.fork 48 33 36))))))))),
    (0x1000002000000, .force 11 7 (.force 14 13 (.force 2 6 (.force 26 58 (.force 62 22 (.force 46 30 (.force 63 29 (.force 43 23 (.fork 41 40 56))))))))),
    (0x400000004000000, .force 7 11 (.force 14 13 (.force 2 6 (.force 22 62 (.force 37 52 (.force 47 32 (.force 63 31 (.force 43 23 (.force 46 29 (.force 45 44 (.fork 41 33 40))))))))))),
    (0x200000000, .force 14 13 (.force 2 6 (.force 26 58 (.force 22 62 (.force 18 30 (.force 19 16 (.force 25 28 (.force 24 27 (.fork 48 36 37)))))))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8001080000040028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8001000000840028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8401000000040028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_8021000000040028,
     True.intro⟩

public theorem win_29408_1008000400100001 : Winning 28 0x29408 0x1008000400100001 :=
  nodePacked 40 1 false
    [(0xedb7fefbffed09b2, .force 6 9 (.fork 14 2 13)),
    (0x6044, .force 11 7 (.force 8 9 (.force 24 56 (.force 48 36 (.force 26 37 (.force 42 58 (.fork 25 27 59)))))))]
    [9, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809041_8001080000040028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809041_8401080000040008,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809041_8021080000040008,
     True.intro⟩

public theorem win_29408_1008010400000001 : Winning 28 0x29408 0x1008010400000001 :=
  nodePacked 20 1 false
    [(0x8ca78ceb8ced09a2, .force 6 9 (.fork 14 2 13)),
    (0x6110721073006014, .force 9 6 (.fork 11 8 7))]
    [6, 9, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_129408_1008010400000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_129408_1008010400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_129408_1048010400000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_129408_1048010400000001,
     True.intro⟩

public theorem win_29408_1048000400000001 : Winning 28 0x29408 0x1048000400000001 :=
  nodePacked 57 1 false
    [(0xedb7fefbffed6036, .force 11 7 (.fork 9 6 8)),
    (0x40, .force 11 7 (.force 9 8 (.force 25 41 (.force 13 14 (.force 49 37 (.fork 1 5 33)))))),
    (0x980, .force 14 13 (.fork 6 2 9))]
    [9, 20, 40] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_104680100_800842002010000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_104680100_800842002002000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_104680100_802842002000000,
     True.intro⟩

public theorem win_29408_1208000400000001 : Winning 28 0x29408 0x1208000400000001 :=
  nodePacked 54 1 false
    [(0xedb7fefbffed09b2, .force 14 13 (.fork 6 2 9)),
    (0x6004, .force 11 7 (.fork 9 6 8)),
    (0x200, .force 14 13 (.force 6 2 (.force 22 38 (.force 7 11 (.force 5 4 (.force 37 52 (.force 21 53 (.force 25 29 (.force 19 28 (.force 18 16 (.fork 26 30 48)))))))))))]
    [6, 20, 40] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104682000_2842002010000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104682000_2842002000100,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104682000_802842002000000,
     True.intro⟩

public theorem win_29408_8008000400000041 : Winning 28 0x29408 0x8008000400000041 :=
  nodePacked 22 1 false
    [(0x677709910d956bb6, .force 60 41 (.force 28 44 (.force 25 19 (.force 30 45 (.fork 29 21 31))))),
    (0x104852080000, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0xc022a0000000, .force 60 41 (.force 28 44 (.force 19 25 (.force 18 16 (.fork 30 26 45))))),
    (0x1000220000000000, .force 7 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.force 18 16 (.fork 26 30 48)))))))]
    [21, 42, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249201_1001000200400028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249201_1001020200000028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249201_1011000200000028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249201_1101000200000028,
     True.intro⟩

public theorem win_29408_8008000400000201 : Winning 28 0x29408 0x8008000400000201 :=
  nodePacked 42 1 false
    [(0x70100000004068e6, .force 26 58 (.force 48 37 (.force 18 33 (.force 16 19 (.force 24 36 (.force 25 27 (.fork 21 29 31))))))),
    (0x366fbdbfbbd0110, .force 7 11 (.force 14 13 (.force 2 6 (.force 22 62 (.force 37 52 (.fork 26 48 58)))))),
    (0x401002004000000, .force 11 7 (.force 14 13 (.force 2 6 (.force 22 62 (.force 60 41 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_1101000000040028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_1011000000040028,
     True.intro⟩

public theorem win_29408_8008000400200001 : Winning 28 0x29408 0x8008000400200001 :=
  nodePacked 42 1 false
    [(0x7777fbfbffdd6036, .force 11 7 (.fork 9 6 8)),
    (0xbc0, .force 26 58 (.force 48 37 (.force 18 33 (.force 19 16 (.force 24 36 (.force 25 27 (.fork 22 28 30)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_1101020000040008,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409041_1011020000040008,
     True.intro⟩

public theorem win_29408_8008040400000001 : Winning 28 0x29408 0x8008040400000001 :=
  nodePacked 21 1 false
    [(0x7777bbbbffdd6036, .force 9 6 (.fork 11 7 8)),
    (0xbc0, .force 13 14 (.force 25 29 (.force 37 49 (.force 5 53 (.force 48 26 (.force 24 36 (.force 33 18 (.force 41 45 (.force 22 60 (.force 20 23 (.fork 28 16 19)))))))))))]
    [38, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8008044400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8008440400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8088040400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8808040400000001,
     True.intro⟩

public theorem win_29408_8088000400000001 : Winning 28 0x29408 0x8088000400000001 :=
  nodePacked 59 1 false
    [(0x7777fbfbffdd09b2, .force 14 13 (.fork 6 2 9)),
    (0x6044, .force 11 7 (.force 8 9 (.force 42 25 (.force 26 58 (.force 43 27 (.fork 41 40 56))))))]
    [9, 21, 42] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202610800_100222004080000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202610800_100222004008000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202610800_101222004000000,
     True.intro⟩

public theorem win_29408_8808000400000001 : Winning 28 0x29408 0x8808000400000001 :=
  nodePacked 55 1 false
    [(0x7777fbfbffdd6036, .force 11 7 (.fork 9 6 8)),
    (0x980, .force 6 9 (.fork 14 2 13))]
    [6, 9, 21, 42] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200080_10222000410000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200080_10222080400000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200080_10222000400008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200080_1010222000400000,
     True.intro⟩

public theorem win_31009_7200004 : Winning 28 0x31009 0x7200004 :=
  nodePacked 27 1 false
    [(0xfffefffcf0d0eff2, .force 48 32 (.fork 18 19 33)),
    (0xc0000, .force 48 32 (.force 8 4 (.force 9 6 (.force 10 11 (.force 51 34 (.force 50 49 (.fork 15 5 39))))))),
    (0x1000300000000, .force 51 34 (.fork 19 18 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_e200004 : Winning 28 0x31009 0xe200004 :=
  nodePacked 24 1 false
    [(0xfffeffeef0dceff2, .fork 48 32 36),
    (0x1001100000000, .force 51 34 (.fork 19 18 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_20004200006 : Winning 28 0x31009 0x20004200006 :=
  nodePacked 61 4 false
    [(0xdef3fdf3fbd0e7f0, .force 51 34 (.fork 19 18 35)),
    (0xc000c000c0000, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204600044_1000041041008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204600044_1001040041008,
     True.intro⟩

public theorem win_31009_20004200804 : Winning 28 0x31009 0x20004200804 :=
  nodePacked 56 1 false
    [(0xdef3fdf3fbd0e7f0, .force 51 34 (.fork 19 18 35)),
    (0xc000c000c0000, .force 48 32 (.force 24 36 (.fork 8 4 40)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200300_1000009041008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200300_1001008041008,
     True.intro⟩

public theorem win_31009_1000404208000 : Winning 28 0x31009 0x1000404208000 :=
  nodePacked 37 1 false
    [(0x2000000002422, .force 19 18 (.force 51 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0x4000200040004, .force 4 8 (.force 6 9 (.force 7 5 (.force 22 52 (.force 60 41 (.force 28 44 (.fork 20 24 40))))))),
    (0xfff8ffd0f9d80990, .force 1 2 (.force 9 6 (.force 49 33 (.fork 13 5 25)))),
    (0x902004240, .force 1 2 (.force 8 4 (.force 33 49 (.force 41 45 (.force 60 22 (.force 20 40 (.fork 28 24 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_4002400200020 : Winning 28 0x31009 0x4002400200020 :=
  nodePacked 53 1 false
    [(0xffdaffd8ffd0efd6, .force 18 19 (.fork 48 32 33)),
    (0xc0000, .force 2 1 (.force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))),
    (0x100000000, .force 18 19 (.force 1 2 (.fork 33 48 49))),
    (0x200000000, .force 19 18 (.force 2 1 (.force 9 6 (.force 51 35 (.force 32 48 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))))),
    (0x1000000000000, .force 19 18 (.force 2 1 (.force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_24000400200020 : Winning 28 0x31009 0x24000400200020 :=
  nodePacked 37 1 false
    [(0xffdaffd8ffd0efd6, .force 18 19 (.fork 48 32 33)),
    (0x2000c0000, .force 2 1 (.force 8 4 (.force 32 48 (.force 42 47 (.force 25 59 (.force 22 62 (.force 41 60 (.fork 9 6 57)))))))),
    (0x100000000, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x1000000000000, .force 19 18 (.force 2 1 (.force 51 35 (.force 25 38 (.force 13 49 (.force 14 15 (.fork 6 9 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_100020004200004 : Winning 28 0x31009 0x100020004200004 :=
  nodePacked 11 1 false
    [(0xdefefdfcfbd0e7f0, .force 18 19 (.fork 48 32 33)),
    (0x10003000c0000, .force 9 6 (.fork 8 4 10))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31809_100020004200006,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31809_2100020004200004,
     True.intro⟩

public theorem win_31009_2000020004200004 : Winning 28 0x31009 0x2000020004200004 :=
  nodePacked 1 4 false
    [(0xdef3fdf3fbd0e7f0, .force 51 34 (.fork 19 18 35)),
    (0xc000c000c0000, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3100b_2000020004200804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3100b_2100020004200004,
     True.intro⟩

public theorem win_38009_84640000 : Winning 28 0x38009 0x84640000 :=
  nodePacked 30 1 false
    [(0xf000f00000006, .force 5 10 (.force 7 11 (.force 6 4 (.force 60 45 (.force 20 40 (.force 28 24 (.fork 12 9 44))))))),
    (0xfff0fff03b087ff0, .force 32 48 (.force 34 51 (.force 33 35 (.fork 1 2 49))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1889008_1e440000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1889008_5e400000,
     True.intro⟩

public theorem win_38009_c4240000 : Winning 28 0x38009 0xc4240000 :=
  nodePacked 22 1 false
    [(0xe000e00000006, .force 7 11 (.force 48 32 (.force 52 37 (.fork 60 41 56)))),
    (0xfff0fff00b987ff0, .force 1 2 (.force 34 51 (.force 33 49 (.fork 32 35 48)))),
    (0x1000100000000, .force 1 2 (.force 33 49 (.force 41 60 (.force 37 45 (.fork 7 11 52)))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2c1009_b2420000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2c1009_72420000,
     True.intro⟩

public theorem win_58009_202480800 : Winning 28 0x58009 0x202480800 :=
  nodePacked 28 1 false
    [(0x7bccd9d069925356, .force 10 5 (.force 48 32 (.force 26 37 (.force 42 58 (.fork 21 31 63))))),
    (0x2000000000420, .force 20 24 (.force 60 40 (.force 30 45 (.force 31 29 (.force 63 47 (.fork 21 26 42)))))),
    (0x8431262d80200080, .force 2 1 (.force 10 5 (.force 6 14 (.force 20 24 (.force 60 40 (.fork 12 9 44)))))),
    (0x2000, .force 1 2 (.force 5 10 (.force 48 32 (.force 37 26 (.force 21 53 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 24 60))))))))),
    (0x4000000, .force 2 1 (.force 10 5 (.force 6 14 (.force 24 20 (.force 48 32 (.fork 12 9 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61009_200480012 : Winning 28 0x61009 0x200480012 :=
  nodePacked 25 2 false
    [(0xfff7ffb9fdb1efe4, .fork 51 34 38),
    (0x8000400000000, .force 21 29 (.force 42 63 (.force 59 8 (.force 9 6 (.force 41 57 (.force 43 40 (.force 11 27 (.force 15 7 (.force 5 10 (.force 37 53 (.fork 13 14 49))))))))))),
    (0x4000000000, .force 6 9 (.force 21 29 (.force 34 51 (.force 2 50 (.force 42 63 (.force 10 14 (.force 26 58 (.force 16 31 (.force 27 24 (.force 48 32 (.fork 15 5 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61009_200480042 : Winning 28 0x61009 0x200480042 :=
  nodePacked 25 2 false
    [(0xffb7ffb9fdb1efb4, .fork 51 34 38),
    (0x40000400000000, .force 38 51 (.force 4 8 (.fork 21 29 55))),
    (0x8000000000000, .force 21 29 (.force 42 63 (.fork 8 4 59)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1501009_21012000210,
     True.intro⟩

public theorem win_61009_200480102 : Winning 28 0x61009 0x200480102 :=
  nodePacked 25 2 false
    [(0xfff7ffb9fdb1eef4, .fork 51 34 38),
    (0x400000000, .force 21 29 (.force 42 63 (.force 9 6 (.force 41 57 (.force 40 43 (.force 60 20 (.force 44 28 (.force 32 36 (.force 47 37 (.force 46 45 (.fork 38 35 51))))))))))),
    (0x4000000000, .force 6 9 (.force 21 29 (.force 34 51 (.force 2 50 (.force 42 63 (.force 10 14 (.force 26 58 (.force 16 31 (.force 27 24 (.force 48 32 (.fork 15 5 37))))))))))),
    (0x8000000000000, .force 21 29 (.force 42 63 (.force 9 6 (.force 41 57 (.force 40 43 (.force 60 20 (.force 44 28 (.force 32 36 (.force 47 37 (.force 46 45 (.fork 38 34 35)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61009_202480002 : Winning 28 0x61009 0x202480002 :=
  nodePacked 28 2 false
    [(0xefeeeeececa0eee4, .force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100, .force 6 9 (.force 34 51 (.force 2 50 (.force 10 14 (.force 5 15 (.force 4 7 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))))),
    (0x1001111101110000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.fork 34 50 51)))))),
    (0x10000000000000, .force 6 9 (.force 34 51 (.force 2 50 (.force 10 14 (.force 5 15 (.fork 4 7 8))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1181009_1012400012,
     True.intro⟩

public theorem win_61009_210480002 : Winning 28 0x61009 0x210480002 :=
  nodePacked 25 2 false
    [(0xfff7ffb9edb1eff4, .fork 51 34 38),
    (0x8004400000000, .force 8 4 (.force 42 59 (.fork 21 29 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_61009_600480002 : Winning 28 0x61009 0x600480002 :=
  nodePacked 25 2 false
    [(0xff77ffb0dd91eee4, .force 4 8 (.force 21 29 (.fork 38 51 55))),
    (0x110, .force 9 6 (.force 21 29 (.force 41 57 (.force 38 51 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))),
    (0x20200000, .force 8 4 (.force 42 59 (.force 9 6 (.force 41 57 (.force 11 10 (.force 40 43 (.fork 56 24 26))))))),
    (0x88004000000000, .force 8 4 (.force 21 29 (.fork 42 59 63)))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1501009_11112000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1501009_111012000010,
     True.intro⟩

public theorem win_61009_4000600200004 : Winning 28 0x61009 0x4000600200004 :=
  nodePacked 60 1 false
    [(0xeffbeef0eec0eff2, .force 28 44 (.force 16 19 (.fork 20 24 40))),
    (0x110011190000, .force 22 41 (.force 26 30 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.fork 15 11 48)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004604004_4044400040000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004604004_4404400040000008,
     True.intro⟩

public theorem win_61009_8000200480002 : Winning 28 0x61009 0x8000200480002 :=
  nodePacked 25 2 false
    [(0x77f7fbfddd91eee4, .force 8 4 (.force 21 29 (.fork 42 59 63))),
    (0x10, .force 9 6 (.force 57 41 (.force 21 29 (.force 42 63 (.force 59 8 (.force 58 56 (.force 26 10 (.force 24 27 (.force 48 36 (.fork 16 31 32)))))))))),
    (0x100, .force 9 6 (.force 21 29 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 32 36 (.force 38 35 (.force 46 34 (.fork 47 37 45))))))))))),
    (0x20200000, .force 8 4 (.force 9 6 (.force 11 10 (.force 41 57 (.force 26 56 (.force 27 24 (.fork 59 42 43))))))),
    (0x8800040000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_62009_2002002010002 : Winning 28 0x62009 0x2002002010002 :=
  nodePacked 15 2 false
    [(0xfffdffdffdf80004, .force 7 11 (.force 5 10 (.force 6 4 (.fork 12 9 14)))),
    (0xb90, .force 10 5 (.force 34 51 (.force 2 50 (.force 48 33 (.fork 14 6 12))))),
    (0x460, .force 7 11 (.force 14 12 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x5000, .force 7 11 (.force 5 10 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_62009_2002002080002 : Winning 28 0x62009 0x2002002080002 :=
  nodePacked 12 2 false
    [(0xfffdffdfedb10004, .force 8 4 (.force 9 6 (.force 10 11 (.fork 15 5 14)))),
    (0x9b0, .force 6 9 (.force 14 15 (.force 34 51 (.fork 2 10 50)))),
    (0xc640, .force 4 8 (.force 34 51 (.force 48 33 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [22, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_63009_2002002480002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_63009_2002012080002,
     True.intro⟩

public theorem win_128009_4e10000 : Winning 28 0x128009 0x4e10000 :=
  nodePacked 31 1 false
    [(0x7ff7777321007ff6, .force 51 34 (.force 35 19 (.force 47 63 (.fork 39 27 43)))),
    (0x8008888c1a080000, .force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2600284_105b,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2600284_114b,
     True.intro⟩

public theorem win_128009_4e40000 : Winning 28 0x128009 0x4e40000 :=
  nodePacked 30 1 false
    [(0xefffdeff3b087ff6, .fork 60 40 45),
    (0x1000210000000000, .force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1849008_4e480000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1849008_5e400000,
     True.intro⟩

public theorem win_128009_27200000 : Winning 28 0x128009 0x27200000 :=
  nodePacked 27 1 false
    [(0xfff7ff7b50cc7ff6, .fork 51 34 39),
    (0x8008400000000, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1841009_4e480000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1841009_5e400000,
     True.intro⟩

public theorem win_128009_2b200000 : Winning 28 0x128009 0x2b200000 :=
  nodePacked 26 1 false
    [(0xeefffcffd08d7676, .force 11 7 (.force 60 40 (.fork 41 22 56))),
    (0x1100030000400980, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_128009_40e40000 : Winning 28 0x128009 0x40e40000 :=
  nodePacked 26 1 false
    [(0x80000000000882, .force 5 10 (.force 51 34 (.force 39 27 (.force 37 48 (.force 38 36 (.force 12 25 (.fork 14 13 50))))))),
    (0xce6ef05fbb097774, .force 11 7 (.force 60 40 (.force 56 41 (.fork 48 37 52)))),
    (0x31110fa000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_128009_80e10000 : Winning 28 0x128009 0x80e10000 :=
  nodePacked 26 1 false
    [(0x4003042200040006, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 9 38))))))),
    (0xbffcfbdd73007ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2601084_26b,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2601084_224b,
     True.intro⟩

public theorem win_141009_2e20000 : Winning 28 0x141009 0x2e20000 :=
  nodePacked 29 1 false
    [(0x2000100010002, .force 4 8 (.force 36 52 (.fork 48 24 33))),
    (0xfffcffeccc00eff4, .force 48 33 (.force 24 36 (.fork 16 28 32))),
    (0x1001201000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1821009_32700000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1821009_22780000,
     True.intro⟩

public theorem win_141009_2e80000 : Winning 28 0x141009 0x2e80000 :=
  nodePacked 28 1 false
    [(0xefffeeff4501eff6, .fork 60 40 44),
    (0x1000110000000000, .force 48 33 (.fork 24 16 36))]
    [17, 27, 29, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10a1009_32700000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10a1009_72600000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10a1009_32e00000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10a1009_b2600000,
     True.intro⟩

public theorem win_141009_8e80000 : Winning 28 0x141009 0x8e80000 :=
  nodePacked 31 1 false
    [(0xfffeffec6402eff6, .force 48 33 (.force 24 36 (.fork 16 28 32))),
    (0x1001301010000, .force 6 9 (.force 2 1 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600482_504d,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600482_424d,
     True.intro⟩

public theorem win_141009_10e80000 : Winning 28 0x141009 0x10e80000 :=
  nodePacked 25 1 false
    [(0xffeeffed6403eee6, .force 4 8 (.force 48 33 (.fork 36 24 52))),
    (0x11001201000110, .force 2 1 (.force 34 50 (.fork 51 17 38)))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1421009_72280000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1421009_b2280000,
     True.intro⟩

public theorem win_141009_20e20000 : Winning 28 0x141009 0x20e20000 :=
  nodePacked 25 1 false
    [(0xffeeffcddc09ee66, .force 4 8 (.force 36 52 (.fork 48 24 33))),
    (0x11003201000190, .force 9 6 (.force 60 40 (.force 57 41 (.fork 51 38 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_141009_80e80000 : Winning 28 0x141009 0x80e80000 :=
  nodePacked 27 1 false
    [(0xfffeffec6002eff6, .force 48 33 (.force 24 36 (.fork 16 28 32))),
    (0x1001301000000, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [16, 25, 26, 28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1828009_10790000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1828009_14710000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1828009_12710000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1828009_90710000,
     True.intro⟩

public theorem win_141009_1000000e00004 : Winning 28 0x141009 0x1000000e00004 :=
  nodePacked 42 1 false
    [(0xe4a6f0bffd0ba8a2, .force 9 6 (.force 40 60 (.force 41 43 (.force 25 57 (.fork 8 4 59))))),
    (0x10, .force 9 6 (.force 40 60 (.force 41 43 (.force 25 57 (.force 8 59 (.force 56 24 (.fork 11 10 26))))))),
    (0x1500a0000004640, .force 8 4 (.force 25 59 (.force 60 40 (.force 28 44 (.force 16 24 (.force 19 17 (.fork 51 35 38))))))),
    (0xa08000002000000, .force 8 4 (.force 9 6 (.force 40 60 (.force 41 43 (.force 56 24 (.fork 11 10 26)))))),
    (0x10000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 25 59 (.force 38 51 (.force 46 34 (.force 41 57 (.force 44 35 (.force 45 47 (.force 60 28 (.fork 15 5 30))))))))))),
    (0x1000000000000000, .force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))]
    [8, 38] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1400201009_1444000000012,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_140020104d_1444000400212)),
     True.intro⟩

public theorem win_141009_1000000e00100 : Winning 28 0x141009 0x1000000e00100 :=
  nodePacked 38 1 false
    [(0x2004020404006e66, .force 60 40 (.force 28 44 (.force 51 25 (.force 19 35 (.fork 16 17 24))))),
    (0xdffafdbbfb0b8090, .force 2 1 (.force 6 9 (.force 50 34 (.fork 14 10 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_141009_1000020040008100 : Winning 28 0x141009 0x1000020040008100 :=
  nodePacked 45 1 false
    [(0xeffeddecaeea6ef6, .force 48 33 (.force 24 36 (.fork 16 28 32))),
    (0x1001311010000, .force 9 6 (.force 1 2 (.force 13 5 (.force 29 61 (.force 63 46 (.force 21 42 (.fork 23 22 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_141009_1000220000008100 : Winning 28 0x141009 0x1000220000008100 :=
  nodePacked 30 1 false
    [(0x2004000c00000006, .force 6 9 (.force 22 26 (.force 38 54 (.force 21 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))))),
    (0xcff0ddd0bfc16ef0, .force 2 1 (.force 34 50 (.force 51 17 (.force 35 19 (.fork 33 32 48))))),
    (0xb0001000a0000, .force 26 22 (.force 2 1 (.force 50 34 (.force 14 38 (.fork 6 9 10))))),
    (0x2000200000, .force 33 48 (.force 26 22 (.force 6 9 (.force 1 2 (.force 17 49 (.force 19 16 (.fork 51 34 35)))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600882_1110020024000000,
     True.intro⟩

public theorem win_149008_2e20000 : Winning 28 0x149008 0x2e20000 :=
  nodePacked 29 0 false
    [(0xeffcceec08006ff5, .force 48 33 (.force 24 36 (.force 28 16 (.force 60 44 (.fork 30 31 45))))),
    (0x10033113c5010002, .force 7 11 (.force 6 9 (.force 5 4 (.force 10 0 (.fork 14 2 13)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1829008_32700000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1829008_22780000,
     True.intro⟩

public theorem win_149008_20e20000 : Winning 28 0x149008 0x20e20000 :=
  nodePacked 25 0 false
    [(0xfffcffcdd0096ff5, .force 48 33 (.force 24 36 (.fork 26 27 37))),
    (0x300320d000002, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
