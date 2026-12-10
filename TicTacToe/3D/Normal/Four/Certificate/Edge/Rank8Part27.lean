module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1000816421000_12080200000d0008 : Winning 25 0x1000816421000 0x12080200000d0008 :=
  nodePacked 54 0 false
    [(0xedb6fde7e0b0eff7, .fork 24 27 36),
    (0x1009000000, .force 38 6 (.force 15 37 (.fork 14 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000856401000_10080210000d0008 : Winning 25 0x1000856401000 0x10080210000d0008 :=
  nodePacked 17 0 false
    [(0xedb6fde70990eff7, .fork 29 21 31),
    (0xa0200000, .force 15 37 (.force 14 13 (.force 38 50 (.force 62 46 (.force 2 42 (.fork 6 10 54))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000856421000_10480210000d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000856421000_12080210000d0008,
     True.intro⟩

public theorem win_1000880428201_80000042d0028 : Winning 25 0x1000880428201 0x80000042d0028 :=
  nodePacked 60 1 false
    [(0xfd61f9708802dd6, .force 30 45 (.force 29 28 (.force 63 47 (.force 46 12 (.fork 62 14 61))))),
    (0x6000604060005000, .force 52 56 (.force 37 7 (.force 40 20 (.force 47 63 (.force 43 39 (.fork 42 32 41)))))),
    (0x3100000, .force 63 47 (.force 62 61 (.force 30 45 (.force 46 14 (.fork 29 12 28))))),
    (0x8000800010000000, .force 45 30 (.force 20 40 (.force 52 56 (.force 37 7 (.force 41 33 (.force 38 44 (.fork 36 4 39)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1038004602010_101000700010000b,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1038004602010_1010007000100007,
     True.intro⟩

public theorem win_1000880428201_80000042d0048 : Winning 25 0x1000880428201 0x80000042d0048 :=
  nodePacked 12 1 false
    [(0xffd6ffd77b906006, .force 10 5 (.fork 8 4 11)),
    (0x20002000000db0, .force 63 47 (.force 29 46 (.force 30 28 (.force 45 60 (.fork 13 14 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880428201_80000042d0408 : Winning 25 0x1000880428201 0x80000042d0408 :=
  nodePacked 12 1 false
    [(0x4004000006046, .force 4 8 (.force 36 24 (.force 20 52 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 60 40 45))))))),
    (0xbf219b70b9009b0, .force 13 14 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60))))),
    (0xf000e20070000000, .force 4 8 (.force 13 14 (.force 1 5 (.force 49 33 (.force 37 25 (.force 52 7 (.fork 36 20 24)))))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880429201_80400042d0408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880429201_4080000042d0408,
     True.intro⟩

public theorem win_1000880428201_80000042d1008 : Winning 25 0x1000880428201 0x80000042d1008 :=
  nodePacked 38 1 false
    [(0x2104320700000806, .force 6 54 (.force 5 10 (.force 7 4 (.force 37 52 (.force 47 63 (.fork 39 36 43)))))),
    (0x567201007b1065f0, .force 44 41 (.force 47 63 (.force 46 45 (.force 42 34 (.force 37 32 (.fork 39 36 43)))))),
    (0x88048b000800000, .force 5 10 (.force 1 13 (.force 41 44 (.force 49 33 (.force 57 25 (.force 53 61 (.fork 63 47 58))))))),
    (0x40000000000, .force 6 54 (.force 41 44 (.force 63 47 (.force 5 10 (.force 58 53 (.force 1 13 (.force 7 4 (.force 33 49 (.fork 37 45 52))))))))),
    (0x8000800000000000, .force 6 54 (.force 10 5 (.force 2 14 (.force 8 11 (.force 41 44 (.force 42 62 (.fork 25 57 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880428201_80200042d0008 : Winning 25 0x1000880428201 0x80200042d0008 :=
  nodePacked 1 2 false
    [(0xfef6fdf77b9051d4, .fork 5 10 13),
    (0x20, .force 49 33 (.force 63 47 (.force 53 58 (.force 61 57 (.force 60 62 (.force 45 30 (.force 13 29 (.force 37 25 (.fork 52 7 56))))))))),
    (0x400, .force 13 5 (.force 12 14 (.force 4 8 (.force 49 33 (.force 37 25 (.force 52 7 (.fork 36 20 24))))))),
    (0x2000, .force 10 5 (.force 49 33 (.force 63 47 (.force 53 58 (.force 61 57 (.force 60 62 (.force 8 11 (.force 56 52 (.fork 40 20 24)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880428203_80200042d0808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880428203_1080200042d0008,
     True.intro⟩

public theorem win_1001804003009_100124101008100 : Winning 25 0x1001804003009 0x100124101008100 :=
  nodePacked 40 1 false
    [(0x6, .force 18 33 (.force 20 60 (.force 51 19 (.force 49 50 (.force 37 25 (.force 52 4 (.fork 22 7 30))))))),
    (0xfefeeca6faff4c90, .force 1 2 (.fork 9 5 6)),
    (0x260, .force 1 2 (.force 33 18 (.force 17 49 (.fork 51 19 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1001a04003001_100126001008100 : Winning 25 0x1001a04003001 0x100126001008100 :=
  nodePacked 40 1 false
    [(0xfefeec80fafe4efe, .fork 32 16 34),
    (0x500010000, .force 3 18 (.force 9 6 (.fork 1 2 5)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000403109_840182008014 : Winning 25 0x1002000403109 0x840182008014 :=
  nodePacked 63 1 false
    [(0x6ffe59dc3dbb4ee2, .force 41 60 (.fork 33 18 45)),
    (0x1000220240040000, .force 9 6 (.force 5 1 (.fork 53 21 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000403109_1000040142008014 : Winning 25 0x1002000403109 0x1000040142008014 :=
  nodePacked 45 1 false
    [(0xeffed9dcbdbb4ee2, .fork 33 18 41),
    (0x20200040000, .force 36 24 (.force 38 39 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000403109_1000240102008014 : Winning 25 0x1002000403109 0x1000240102008014 :=
  nodePacked 30 1 false
    [(0xeffedbdcb9bb4ee2, .fork 18 26 33),
    (0x204040000, .force 6 9 (.force 38 54 (.fork 36 24 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000403109_8000840102008014 : Winning 25 0x1002000403109 0x8000840102008014 :=
  nodePacked 31 1 false
    [(0x6ffa59d87dbb4ee2, .force 33 18 (.fork 41 45 60)),
    (0x1004220600040000, .force 36 24 (.force 38 39 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000405418_404045404000080 : Winning 25 0x1002000405418 0x404045404000080 :=
  nodePacked 46 0 false
    [(0xbbfabb8bbbbba923, .force 62 30 (.fork 6 2 9)),
    (0x44, .force 18 33 (.force 15 13 (.fork 0 5 8))),
    (0x40040200, .force 2 6 (.fork 0 1 8))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10040043010a2_1000018e0d,
     True.intro⟩

public theorem win_1002000405418_404445004000080 : Winning 25 0x1002000405418 0x404445004000080 :=
  nodePacked 34 0 false
    [(0xbbbabb8bfbbfa923, .fork 6 2 9),
    (0x244, .force 15 13 (.fork 0 5 8))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002400405418_444445004000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002400405418_4404445004000080,
     True.intro⟩

public theorem win_1002000405418_414045404000000 : Winning 25 0x1002000405418 0x414045404000000 :=
  nodePacked 46 0 false
    [(0xbbeabb8bbbbba9a3, .force 62 30 (.fork 6 2 9)),
    (0x44, .force 18 33 (.force 15 13 (.fork 0 5 8))),
    (0x40040200, .force 2 6 (.fork 0 1 8))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10040043010a2_1018e0d,
     True.intro⟩

public theorem win_1002000405418_414445004000000 : Winning 25 0x1002000405418 0x414445004000000 :=
  nodePacked 34 0 false
    [(0xbbaabb8bfbbfa9a3, .fork 6 2 9),
    (0x244, .force 33 18 (.fork 41 45 60))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002400405418_454445004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002400405418_4414445004000000,
     True.intro⟩

public theorem win_1002000405418_444045004000080 : Winning 25 0x1002000405418 0x444045004000080 :=
  nodePacked 62 0 false
    [(0xbbbabb8bfbbfa923, .fork 6 2 9),
    (0x400000244, .force 46 30 (.force 0 8 (.fork 15 5 13)))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10040043012a0_1000018d0b,
     True.intro⟩

public theorem win_1002000405418_454045004000000 : Winning 25 0x1002000405418 0x454045004000000 :=
  nodePacked 62 0 false
    [(0xbb0abb8bfbbfa9a3, .fork 6 2 9),
    (0x400000244, .force 46 30 (.force 0 8 (.fork 15 5 13)))]
    [46, 53, 55] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10040043012a0_1018d0b,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10040043012a0_100000001018d09,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10040043012a0_10001018d09,
     True.intro⟩

public theorem win_1002000405418_4404045004000080 : Winning 25 0x1002000405418 0x4404045004000080 :=
  nodePacked 54 0 false
    [(0xbbbabb8bfbbfa923, .fork 6 2 9),
    (0x244, .force 15 13 (.fork 0 5 8))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100288a420008_808a888000048000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100288a420008_880a888000048000,
     True.intro⟩

public theorem win_1002000405418_4414045004000000 : Winning 25 0x1002000405418 0x4414045004000000 :=
  nodePacked 54 0 false
    [(0xbbaabb8bfbbfa9a3, .fork 6 2 9),
    (0x244, .force 15 13 (.fork 0 5 8))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100288a420008_808a888200008000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100288a420008_880a888200008000,
     True.intro⟩

public theorem win_1002000c09402_2000400400404d : Winning 25 0x1002000c09402 0x2000400400404d :=
  nodePacked 50 4 false
    [(0x1003300030, .force 7 52 (.force 51 49 (.fork 39 27 55))),
    (0x10000008000080, .force 49 51 (.force 17 33 (.force 25 13 (.fork 21 20 29)))),
    (0xffcaff8ff00f2b00, .force 52 7 (.force 36 24 (.fork 20 4 21)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000c09402_2400000400404d : Winning 25 0x1002000c09402 0x2400000400404d :=
  nodePacked 38 4 false
    [(0xffdaff0bfa3b2bb0, .fork 36 24 39),
    (0x9001000000, .force 21 20 (.force 25 51 (.force 17 29 (.fork 49 13 33))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006000c09402_2400000404404d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006000c09402_2400040400404d,
     True.intro⟩

public theorem win_10020026c4000_c004014020009 : Winning 25 0x10020026c4000 0xc004014020009 :=
  nodePacked 34 1 false
    [(0x900890000008d0, .force 53 5 (.force 23 20 (.force 63 58 (.force 13 49 (.force 31 27 (.fork 15 12 47)))))),
    (0x1900020, .force 13 49 (.force 15 12 (.force 52 7 (.force 60 56 (.force 30 45 (.force 62 46 (.force 63 61 (.force 47 31 (.fork 42 2 32))))))))),
    (0x7f60f70be8010700, .force 20 23 (.force 52 7 (.force 36 4 (.force 12 24 (.fork 13 15 49))))),
    (0x2000000003000, .force 23 20 (.force 31 27 (.force 52 7 (.force 53 5 (.force 60 56 (.force 63 58 (.force 15 47 (.force 30 45 (.fork 62 46 61))))))))),
    (0x8000, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 13 49 (.force 1 9 (.force 20 23 (.force 42 62 (.force 32 47 (.force 33 35 (.fork 41 45 61))))))))))),
    (0x8000000000000000, .force 5 53 (.force 13 49 (.force 15 12 (.force 23 20 (.force 52 7 (.force 60 56 (.force 45 30 (.force 41 33 (.fork 1 9 61)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10024026c4000_c00401402000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10024026c4000_c00401402000d,
     True.intro⟩

public theorem win_10020026c4000_c004414020008 : Winning 25 0x10020026c4000 0xc004414020008 :=
  nodePacked 0 1 false
    [(0x7772739ae910bff6, .force 42 63 (.fork 32 16 47)),
    (0x8880880100810000, .force 5 53 (.force 15 10 (.fork 13 12 49)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020026c4001_c044414020008,
     True.intro⟩

public theorem win_1002002e08010_41402e8 : Winning 25 0x1002002e08010 0x41402e8 :=
  nodePacked 12 0 false
    [(0xfffcffdff90b0d07, .fork 13 14 49),
    (0x2000000004000, .fork 38 51 55)]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002002e09010_41422e8,
     True.intro⟩

public theorem win_1002002e08010_41410e8 : Winning 25 0x1002002e08010 0x41410e8 :=
  nodePacked 9 0 false
    [(0xddfcddddd9094d05, .force 41 57 (.force 1 61 (.force 49 13 (.fork 17 29 33)))),
    (0x2202220220022002, .force 38 55 (.force 39 36 (.force 27 51 (.fork 19 28 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002e08040_10041400b8 : Winning 25 0x1002002e08040 0x10041400b8 :=
  nodePacked 52 0 false
    [(0xffa4ff8ff90b0f07, .force 13 49 (.force 12 14 (.fork 38 51 54))),
    (0x4a004000007000, .force 29 17 (.force 60 56 (.force 30 45 (.fork 28 19 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002e08040_100000041400b8 : Winning 25 0x1002002e08040 0x100000041400b8 :=
  nodePacked 36 0 false
    [(0xffaeff0ff90b7f07, .fork 38 39 54),
    (0x4000c000000000, .force 13 49 (.fork 12 14 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002008245001_147482000 : Winning 25 0x1002008245001 0x147482000 :=
  nodePacked 28 1 false
    [(0x200020e0000066e, .force 4 8 (.force 60 44 (.force 38 55 (.force 36 39 (.fork 20 40 52))))),
    (0xfdfefdd0a0938990, .force 3 33 (.force 6 9 (.fork 2 1 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002008245001_157402000 : Winning 25 0x1002008245001 0x157402000 :=
  nodePacked 19 1 false
    [(0x20020202, .force 31 23 (.force 63 42 (.fork 53 5 58))),
    (0x7bdefbde00908ddc, .force 16 17 (.force 53 5 (.fork 63 42 58))),
    (0x8420040000000020, .force 3 33 (.force 51 35 (.force 34 17 (.fork 50 2 49))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020082c5001_157412000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020082c5001_1d7402000,
     True.intro⟩

public theorem win_1002008285001_117412000 : Winning 25 0x1002008285001 0x117412000 :=
  nodePacked 20 1 false
    [(0xe6eeeacea0828eee, .force 4 8 (.force 52 36 (.fork 60 40 56))),
    (0x1910151000000110, .force 5 53 (.force 10 15 (.force 2 6 (.force 3 1 (.force 18 33 (.force 34 50 (.fork 51 17 35)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008385001_117452000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008385001_157412000,
     True.intro⟩

public theorem win_1002008285001_117442000 : Winning 25 0x1002008285001 0x117442000 :=
  nodePacked 30 1 false
    [(0x3ffebbde80828ffa, .force 46 62 (.fork 63 29 42)),
    (0x4000400020000004, .force 53 5 (.fork 63 42 58)),
    (0x8000040000000000, .force 62 46 (.force 5 53 (.force 10 15 (.force 6 2 (.fork 4 7 8)))))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100200a204841_2000000100b2a8,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100200a204841_2000000100b28a,
     True.intro⟩

public theorem win_1002008285001_117502000 : Winning 25 0x1002008285001 0x117502000 :=
  nodePacked 16 1 false
    [(0x33defbdea0828ada, .force 63 42 (.fork 53 5 58)),
    (0x424, .force 18 17 (.force 3 33 (.force 23 31 (.fork 63 42 43)))),
    (0xcc20040040000100, .force 18 17 (.force 3 33 (.force 6 9 (.fork 2 1 10))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008295001_117542000,
     True.intro⟩

public theorem win_1002008285001_157402000 : Winning 25 0x1002008285001 0x157402000 :=
  nodePacked 18 1 false
    [(0x20020202, .force 31 23 (.force 63 42 (.fork 53 5 58))),
    (0x7bdefbde00908ddc, .force 16 17 (.force 53 5 (.fork 63 42 58))),
    (0x8420040000000020, .force 3 33 (.force 51 35 (.force 34 17 (.fork 50 2 49))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020082c5001_157412000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020082c5001_1d7402000,
     True.intro⟩

public theorem win_100200a204201_20100b0a8 : Winning 25 0x100200a204201 0x20100b0a8 :=
  nodePacked 11 1 false
    [(0x77fefbddf4df0006, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 16 32 (.force 41 57 (.fork 26 31 56)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204a01_20100b0b8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204a01_20100b0e8,
     True.intro⟩

public theorem win_100200a204201_20100b828 : Winning 25 0x100200a204201 0x20100b828 :=
  nodePacked 7 1 false
    [(0xefeeefdd64060556, .force 22 52 (.force 19 28 (.fork 23 20 31))),
    (0x1010100090d90000, .force 17 29 (.force 41 57 (.force 51 34 (.force 50 49 (.force 38 26 (.force 55 4 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200a204201_2000000100b0c8 : Winning 25 0x100200a204201 0x2000000100b0c8 :=
  nodePacked 11 1 false
    [(0x77defbdff4df0006, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 16 32 (.force 41 57 (.fork 26 31 56)))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204a01_2000000100b0d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204a01_2000000100b0e8,
     True.intro⟩

public theorem win_100200a204201_2000000100b848 : Winning 25 0x100200a204201 0x2000000100b848 :=
  nodePacked 7 1 false
    [(0xef0eefdf64060536, .force 22 52 (.force 19 28 (.fork 23 20 31))),
    (0x10d0100090d90000, .force 17 29 (.force 41 57 (.force 51 34 (.force 49 50 (.fork 1 33 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200a204801_2000000100b0c8 : Winning 25 0x100200a204801 0x2000000100b0c8 :=
  nodePacked 9 1 false
    [(0x77defbdff4df0006, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 16 32 (.force 41 57 (.fork 26 31 56)))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204a01_2000000100b0d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204a01_2000000100b0e8,
     True.intro⟩

public theorem win_100200a204801_2000000100b288 : Winning 25 0x100200a204801 0x2000000100b288 :=
  nodePacked 6 1 false
    [(0x77def3dff45f0414, .force 59 43 (.fork 42 8 63)),
    (0x800080000800100, .force 32 16 (.fork 42 47 63)),
    (0x8000040000000000, .force 43 59 (.force 16 32 (.force 31 26 (.force 19 23 (.fork 17 18 29)))))]
    [1, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204841_2000000100b28a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a204841_2000000100b2a8,
     True.intro⟩

public theorem win_100200e204800_4000102b048 : Winning 25 0x100200e204800 0x4000102b048 :=
  nodePacked 9 0 false
    [(0xfcfef9dff0dd05b7, .fork 41 56 57),
    (0x300020000000000, .force 31 16 (.force 38 50 (.force 39 36 (.force 55 4 (.fork 23 7 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200e204800_4000102b208 : Winning 25 0x100200e204800 0x4000102b208 :=
  nodePacked 6 0 false
    [(0xff5afb9ff0dd0507, .force 5 53 (.force 4 7 (.fork 38 50 55))),
    (0xa0000000000090, .force 31 16 (.force 19 23 (.force 38 50 (.fork 22 28 54)))),
    (0x4004000000000, .force 5 53 (.force 7 4 (.force 56 41 (.fork 52 22 60))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200e204840_4000102b228,
     True.intro⟩

public theorem win_1002104401801_404000005808c : Winning 25 0x1002104401801 0x404000005808c :=
  nodePacked 34 1 false
    [(0xfefad9d0fbb06772, .force 41 56 (.fork 33 35 45)),
    (0x80000, .force 17 51 (.force 35 33 (.force 41 56 (.force 38 44 (.fork 36 24 39))))),
    (0x100220a00000000, .force 24 36 (.force 25 27 (.fork 51 17 38)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002504401801_404000007808c,
     True.intro⟩

public theorem win_1002222408008_a088200004042000 : Winning 25 0x1002222408008 0xa088200004042000 :=
  nodePacked 59 0 false
    [(0x766dfddd9bb5777, .fork 7 11 52),
    (0x10000000000880, .force 17 21 (.force 1 49 (.force 42 8 (.fork 2 0 62)))),
    (0x4000000000000000, .force 60 41 (.fork 7 11 52))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005a09002_800308808000d,
     True.intro⟩

public theorem win_1002222408008_a808200004042000 : Winning 25 0x1002222408008 0xa808200004042000 :=
  nodePacked 55 0 false
    [(0x766dfddd9bb5777, .fork 7 11 52),
    (0x10000000000880, .force 21 17 (.force 38 4 (.force 6 54 (.force 36 39 (.fork 12 9 24))))),
    (0x4000000000000000, .force 60 41 (.fork 7 11 52))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005a09004_800308808000b,
     True.intro⟩

public theorem win_1002222408008_b008200004042000 : Winning 25 0x1002222408008 0xb008200004042000 :=
  nodePacked 62 0 false
    [(0x526dfddd9bb5777, .fork 7 11 52),
    (0x10000000000880, .force 17 21 (.force 1 49 (.fork 2 0 42)))]
    [54, 55, 57, 59] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004805a09000_8003488080009,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004805a09000_800308808000d,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004805a09000_80030880a0009,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004805a09000_800308808000b,
     True.intro⟩

public theorem win_1002848001009_1048228200008000 : Winning 25 0x1002848001009 0x1048228200008000 :=
  nodePacked 57 1 false
    [(0x10000000502ee2, .force 32 16 (.force 8 4 (.force 42 47 (.force 25 59 (.fork 24 26 36))))),
    (0xeda6dd45b6af4004, .force 6 9 (.force 4 8 (.force 7 5 (.force 52 22 (.fork 36 20 24))))),
    (0x1001000110, .force 32 16 (.force 42 47 (.force 63 21 (.force 43 23 (.force 59 11 (.fork 58 53 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002848001009_1208228200008000 : Winning 25 0x1002848001009 0x1208228200008000 :=
  nodePacked 54 1 false
    [(0x102000000006c66, .force 32 16 (.force 42 47 (.force 8 4 (.force 24 36 (.fork 25 26 59))))),
    (0xecb4dd45b0ff0190, .force 1 2 (.force 24 36 (.force 9 6 (.force 25 26 (.fork 13 5 49))))),
    (0x1007000000, .force 9 6 (.force 2 1 (.force 32 16 (.force 42 47 (.force 62 22 (.force 46 14 (.fork 63 21 29)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_1046080500802_7110020004210000,
     True.intro⟩

public theorem win_1004000489201_1048120810000008 : Winning 25 0x1004000489201 0x1048120810000008 :=
  nodePacked 57 1 false
    [(0xedb2ed97ebb70df6, .force 14 13 (.fork 26 37 50)),
    (0x4002004006000, .force 10 5 (.fork 8 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301082_101882d : Winning 25 0x1004004301082 0x101882d :=
  nodePacked 10 4 false
    [(0xfff0ffbff8ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 55 4 (.fork 23 22 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301082_1018c0d : Winning 25 0x1004004301082 0x1018c0d :=
  nodePacked 5 4 false
    [(0x50, .force 14 50 (.force 37 53 (.fork 22 23 52))),
    (0xff7effbfface0100, .force 9 13 (.fork 4 6 55)),
    (0x80000000006000, .force 6 4 (.fork 22 23 54))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040043010a2_1018e0d,
     True.intro⟩

public theorem win_1004004301082_100001882d : Winning 25 0x1004004301082 0x100001882d :=
  nodePacked 10 4 false
    [(0xfff0ffaff9ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 55 4 (.fork 23 22 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301082_1000018c0d : Winning 25 0x1004004301082 0x1000018c0d :=
  nodePacked 5 4 false
    [(0x50, .force 14 50 (.force 37 53 (.fork 22 23 52))),
    (0xff7effaffbce0100, .force 9 13 (.fork 4 6 55)),
    (0x80000000006000, .force 6 4 (.fork 22 23 54))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040043010a2_1000018e0d,
     True.intro⟩

public theorem win_1004004301802_10180ad : Winning 25 0x1004004301802 0x10180ad :=
  nodePacked 10 4 false
    [(0x2100020000000040, .force 4 55 (.force 50 14 (.fork 51 25 49))),
    (0xdefefdbfface6300, .fork 41 56 61)]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c02_10180bd,
     True.intro⟩

public theorem win_1004004301802_101848d : Winning 25 0x1004004301802 0x101848d :=
  nodePacked 5 4 false
    [(0xdefefdbfface2310, .fork 41 56 61),
    (0x2100020000000040, .force 14 50 (.force 4 55 (.force 36 52 (.fork 37 39 53))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301822_101c48d,
     True.intro⟩

public theorem win_1004004301802_10000180ad : Winning 25 0x1004004301802 0x10000180ad :=
  nodePacked 10 4 false
    [(0x2100020000000040, .force 4 55 (.force 50 14 (.fork 51 25 49))),
    (0xdefefdaffbce6300, .fork 41 56 61)]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c02_10000180bd,
     True.intro⟩

public theorem win_1004004301802_100001848d : Winning 25 0x1004004301802 0x100001848d :=
  nodePacked 5 4 false
    [(0xdefefdaffbce2310, .fork 41 56 61),
    (0x2100020000000040, .force 14 50 (.force 13 9 (.force 25 51 (.fork 37 49 53))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301822_100001c48d,
     True.intro⟩

public theorem win_1004004301804_10180ab : Winning 25 0x1004004301804 0x10180ab :=
  nodePacked 10 4 false
    [(0xffbeffbffa0e0110, .force 6 14 (.fork 22 23 54)),
    (0x4040, .force 4 55 (.force 42 58 (.fork 22 23 62))),
    (0x40000000c02000, .force 9 8 (.fork 14 6 50))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c04_10182ab,
     True.intro⟩

public theorem win_1004004301804_101848b : Winning 25 0x1004004301804 0x101848b :=
  nodePacked 5 4 false
    [(0xfff0ffbff8ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 4 55 (.force 36 52 (.fork 37 39 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301804_10000180ab : Winning 25 0x1004004301804 0x10000180ab :=
  nodePacked 10 4 false
    [(0x4000000000110, .force 6 14 (.fork 22 23 54)),
    (0x4040, .force 4 55 (.force 42 58 (.fork 22 23 62))),
    (0xfffaffaffbce2000, .force 9 8 (.fork 14 6 50))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c04_10000182ab,
     True.intro⟩

public theorem win_1004004301804_100001848b : Winning 25 0x1004004301804 0x100001848b :=
  nodePacked 5 4 false
    [(0xfff0ffaff9ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 53 37 (.force 55 4 (.force 52 54 (.fork 56 41 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301820_101848b : Winning 25 0x1004004301820 0x101848b :=
  nodePacked 2 4 false
    [(0xfff0ffbff8ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 4 55 (.force 36 52 (.fork 37 39 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301820_101848d : Winning 25 0x1004004301820 0x101848d :=
  nodePacked 1 4 false
    [(0xdefefdbfface2310, .fork 41 56 61),
    (0x2100020000000040, .force 14 50 (.force 4 55 (.force 36 52 (.fork 37 39 53))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301822_101c48d,
     True.intro⟩

end TicTacToe.Qubic
