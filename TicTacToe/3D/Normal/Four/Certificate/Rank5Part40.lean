module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000405008_1044000008040 : Winning 28 0x2000405008 0x1044000008040 :=
  nodePacked 20 0 false
    [(0x10101800000181, .force 23 21 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 60 41 61))))),
    (0xefeea083ffaf2e26, .force 52 7 (.force 4 36 (.force 60 41 (.fork 0 8 40)))),
    (0x90000000010, .force 21 23 (.force 5 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))),
    (0x1000020000000000, .force 21 23 (.force 5 53 (.force 52 7 (.force 4 36 (.force 0 8 (.force 1 2 (.force 13 9 (.force 25 49 (.force 17 29 (.force 19 28 (.fork 51 34 35)))))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000505008_1044400008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000505008_1444000008040,
     True.intro⟩

public theorem win_2000405008_1044000008200 : Winning 28 0x2000405008 0x1044000008200 :=
  nodePacked 0 1 false
    [(0xe7eeb88bfdaf2066, .force 4 8 (.force 52 7 (.force 20 36 (.fork 60 40 41)))),
    (0x10, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 52 7 (.force 63 43 (.force 46 29 (.force 30 62 (.force 26 18 (.force 11 56 (.force 31 16 (.force 19 27 (.force 51 35 (.force 55 59 (.fork 53 5 54))))))))))))))),
    (0x80, .force 1 2 (.force 8 4 (.force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 46 29 (.force 30 62 (.force 26 18 (.force 31 16 (.force 56 11 (.force 24 40 (.fork 27 19 25))))))))))))),
    (0x100, .force 41 60 (.force 1 2 (.force 21 61 (.force 45 33 (.force 52 7 (.force 53 5 (.force 23 20 (.force 55 54 (.force 63 43 (.force 46 29 (.force 44 47 (.force 30 62 (.force 26 18 (.force 31 16 (.force 19 27 (.fork 51 35 59)))))))))))))))),
    (0xc00, .force 1 2 (.force 41 60 (.force 21 61 (.force 5 53 (.force 20 23 (.force 52 7 (.fork 4 8 36))))))),
    (0x800031002100000, .force 2 1 (.force 6 10 (.force 7 52 (.fork 4 5 8)))),
    (0x1000000000000000, .force 1 2 (.force 4 8 (.force 52 7 (.force 20 36 (.force 21 23 (.force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))))))))]
    [34, 46, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_1044400008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_1444000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_11044000008200,
     True.intro⟩

public theorem win_2000405008_1044400008000 : Winning 28 0x2000405008 0x1044400008000 :=
  nodePacked 46 0 false
    [(0xffeb99b0fbf2ff7, .force 63 29 (.force 62 30 (.fork 60 41 61))),
    (0xe0000200f0000000, .force 6 9 (.force 7 52 (.force 4 5 (.force 0 8 (.fork 2 1 10))))),
    (0x1000000000000000, .force 30 62 (.force 63 29 (.force 23 43 (.force 21 20 (.force 5 53 (.force 6 9 (.fork 7 4 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000405008_1444000008000 : Winning 28 0x2000405008 0x1444000008000 :=
  nodePacked 34 0 false
    [(0x400000004000d95, .force 9 6 (.force 41 60 (.force 45 33 (.force 25 57 (.force 13 49 (.force 61 29 (.fork 1 5 21))))))),
    (0x2002, .force 9 6 (.force 41 60 (.force 45 33 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 0 (.force 16 18 (.force 21 29 (.force 31 26 (.fork 23 20 27))))))))))),
    (0x20, .force 9 6 (.force 41 60 (.force 45 33 (.force 25 57 (.force 13 49 (.force 19 28 (.force 61 29 (.force 1 21 (.force 0 2 (.fork 51 17 35)))))))))),
    (0xeaeebb9bfbbf0000, .force 6 9 (.force 2 10 (.force 0 1 (.force 7 52 (.fork 4 5 8))))),
    (0x110000000000000, .force 6 9 (.force 2 10 (.force 0 1 (.force 51 17 (.force 35 19 (.force 33 32 (.fork 41 45 60)))))))]
    [6, 9, 60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808011_8000000701020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808011_8000000701400,
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2800c08401_8040004280028),
     True.intro⟩

public theorem win_2000405008_11044000008000 : Winning 28 0x2000405008 0x11044000008000 :=
  nodePacked 28 0 false
    [(0xefeea99befbf2ff7, .fork 60 41 44),
    (0x120000000000, .force 9 6 (.force 25 19 (.force 13 49 (.force 5 1 (.force 21 53 (.force 20 23 (.force 16 24 (.force 31 26 (.fork 29 17 30)))))))))]
    [34, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002081808_3070000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002081808_30e0000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002081808_b060000008000,
     True.intro⟩

public theorem win_200040800a_4200200810 : Winning 28 0x200040800a 0x4200200810 :=
  nodePacked 55 0 false
    [(0xef7edd9dbb9b77e5, .force 26 48 (.force 30 18 (.fork 60 41 45))),
    (0x1001220044040000, .force 2 0 (.force 7 52 (.force 42 62 (.force 23 39 (.force 63 43 (.fork 47 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040800a_80004200200800 : Winning 28 0x200040800a 0x80004200200800 :=
  nodePacked 4 0 false
    [(0xef7edd9dbb9b77e5, .force 26 48 (.force 30 18 (.fork 60 41 45))),
    (0x1001220044040000, .force 7 52 (.force 0 2 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000408208_250000000c0 : Winning 28 0x2000408208 0x250000000c0 :=
  nodePacked 5 0 false
    [(0x2407, .force 21 53 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 26 16 48))))),
    (0xffffed87ffbf5910, .force 1 13 (.fork 0 2 10))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_258000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_1250000000c0,
     True.intro⟩

public theorem win_2000408208_25800000040 : Winning 28 0x2000408208 0x25800000040 :=
  nodePacked 44 0 false
    [(0xffefed87ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 30 18 (.force 60 45 (.force 12 28 (.force 13 14 (.force 5 1 (.force 21 53 (.force 20 23 (.fork 0 10 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000408208_640000000c0 : Winning 28 0x2000408208 0x640000000c0 :=
  nodePacked 5 0 false
    [(0x2407, .force 21 53 (.force 20 23 (.force 26 48 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25))))))),
    (0xffffa093ffbf5910, .force 1 13 (.fork 0 2 10))]
    [34, 35, 40, 43, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_644000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_648000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_740000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_e40000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_1640000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000408228_4640000000c0,
     True.intro⟩

public theorem win_2000408208_64400000040 : Winning 28 0x2000408208 0x64400000040 :=
  nodePacked 46 0 false
    [(0xffefa093ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 30 18 (.force 14 62 (.force 12 13 (.force 63 29 (.force 47 31 (.fork 45 44 60)))))))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428408_a6200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428408_27200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428408_2e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428408_26210020,
     True.intro⟩

public theorem win_2000408208_64800000040 : Winning 28 0x2000408208 0x64800000040 :=
  nodePacked 44 0 false
    [(0xffefa093ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 30 18 (.force 60 45 (.force 28 12 (.force 31 29 (.force 25 19 (.force 24 27 (.fork 16 20 21))))))))]
    [34, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418408_a6200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418408_87200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418408_8e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418408_86220020,
     True.intro⟩

public theorem win_2000408208_74000000040 : Winning 28 0x2000408208 0x74000000040 :=
  nodePacked 43 0 false
    [(0xffefa093ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 23 63 (.force 21 20 (.force 5 53 (.force 1 13 (.fork 0 2 10)))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408408_27200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408408_87200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408408_7210020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408408_7220020,
     True.intro⟩

public theorem win_2000408208_e4000000040 : Winning 28 0x2000408208 0xe4000000040 :=
  nodePacked 40 0 false
    [(0xffefa093ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 5 10 (.fork 1 2 13))))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408408_2e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408408_8e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408408_e210020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408408_e220020,
     True.intro⟩

public theorem win_2000408208_125000000040 : Winning 28 0x2000408208 0x125000000040 :=
  nodePacked 35 0 false
    [(0xffefec86ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 19 51 (.force 25 28 (.force 26 48 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24)))))))]
    [32, 40] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_200840c008_404400c004000000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_200840c008_44400c004000000,
     True.intro⟩

public theorem win_2000408208_164000000040 : Winning 28 0x2000408208 0x164000000040 :=
  nodePacked 35 0 false
    [(0xffefa093ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 19 51 (.force 25 28 (.force 26 48 (.force 27 24 (.force 31 23 (.force 18 30 (.fork 16 17 21)))))))]
    [34, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_200840c008_444c004000000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_200840c008_40404c004000000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_200840c008_404c004000400,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_200840c008_404c404000000,
     True.intro⟩

public theorem win_2000408208_464000000040 : Winning 28 0x2000408208 0x464000000040 :=
  nodePacked 34 0 false
    [(0xffefa093ffbf7537, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 18 30 (.force 2 50 (.force 0 1 (.force 51 17 (.force 27 39 (.force 25 24 (.fork 19 28 35))))))))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002809400_84700020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002809400_4740020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002809400_44700020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002809400_4710020,
     True.intro⟩

public theorem win_2000418001_8000020084000800 : Winning 28 0x2000418001 0x8000020084000800 :=
  nodePacked 56 1 false
    [(0x6eeefdde7bbe777e, .force 52 7 (.fork 48 32 60)),
    (0x1010000000000080, .force 5 10 (.force 21 53 (.force 20 23 (.force 24 28 (.force 8 40 (.force 12 4 (.fork 48 32 36))))))),
    (0x1000100000000, .force 5 10 (.force 7 52 (.force 4 6 (.force 8 12 (.force 24 40 (.force 20 28 (.fork 21 23 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418001_8100020084000000 : Winning 28 0x2000418001 0x8100020084000000 :=
  nodePacked 11 1 false
    [(0x7eeffddf7bbe7776, .fork 7 3 52),
    (0x88, .force 10 5 (.force 8 9 (.force 32 48 (.force 42 47 (.force 25 59 (.force 13 49 (.fork 12 4 14))))))),
    (0x10000000000000, .force 3 7 (.force 2 1 (.force 42 62 (.fork 32 47 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_20044040800 : Winning 28 0x2002400003 0x20044040800 :=
  nodePacked 56 2 false
    [(0x800a000c, .force 7 52 (.force 13 49 (.force 5 9 (.force 21 53 (.force 42 63 (.force 8 59 (.fork 4 6 12))))))),
    (0xfef1fdd109b1d7f0, .force 3 2 (.force 49 13 (.force 17 33 (.force 19 28 (.fork 51 34 35))))),
    (0xe000e30002000, .force 52 7 (.force 48 60 (.force 32 16 (.force 42 47 (.fork 2 3 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_40124000000040 : Winning 28 0x2002400003 0x40124000000040 :=
  nodePacked 35 2 false
    [(0x800001008440c, .force 49 13 (.force 17 33 (.force 7 52 (.force 21 29 (.force 20 23 (.force 53 5 (.force 60 40 (.force 61 57 (.fork 63 42 62))))))))),
    (0xffb7ed97edb7bbb0, .force 3 2 (.fork 19 28 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_1000020004000808 : Winning 28 0x2002400003 0x1000020004000808 :=
  nodePacked 56 2 false
    [(0xeef0edd0e9b04774, .force 49 13 (.force 17 33 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0x1000, .force 49 13 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 47 (.fork 21 29 63))))))),
    (0xd100f100f8000, .force 7 52 (.force 13 49 (.force 5 9 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [7, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002410801_111020004008000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002410801_101020014008000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002410801_101020004088000,
     True.intro⟩

public theorem win_2002400003_1000020004002008 : Winning 28 0x2002400003 0x1000020004002008 :=
  nodePacked 12 2 false
    [(0xeee7fd0ff9af4664, .force 52 7 (.force 4 8 (.force 36 20 (.fork 38 39 51)))),
    (0x10009000108190, .force 19 28 (.force 51 38 (.force 17 34 (.force 16 18 (.force 49 33 (.fork 48 32 50)))))),
    (0x8004000000000, .force 4 8 (.force 7 52 (.force 5 6 (.force 21 53 (.force 29 17 (.fork 63 42 46))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002400019_8004004005080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002400019_c004004001080,
     True.intro⟩

public theorem win_2002400003_1000024000002008 : Winning 28 0x2002400003 0x1000024000002008 :=
  nodePacked 15 2 false
    [(0x6ace6994799b5bd4, .force 10 5 (.force 26 48 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0x8430840080200420, .force 19 28 (.force 48 26 (.force 16 32 (.force 17 18 (.force 49 33 (.fork 51 34 50)))))),
    (0x101000304040000, .force 5 10 (.force 19 28 (.force 21 53 (.force 23 20 (.force 31 27 (.fork 63 42 47))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408003_1000024800002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408003_1000124000002008,
     True.intro⟩

public theorem win_2002400003_1000070000200000 : Winning 28 0x2002400003 0x1000070000200000 :=
  nodePacked 43 2 false
    [(0xe110e000ed90cffc, .force 19 28 (.force 49 13 (.force 17 33 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0xeec10df100f0000, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0x3000, .force 3 2 (.force 7 52 (.force 15 11 (.force 23 63 (.force 39 55 (.force 35 47 (.fork 51 19 27))))))),
    (0x3000000000000, .force 3 2 (.force 19 28 (.force 51 35 (.force 23 63 (.force 27 31 (.force 11 59 (.fork 15 7 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_1000070000800000 : Winning 28 0x2002400003 0x1000070000800000 :=
  nodePacked 43 2 false
    [(0xe110e000ed30cffc, .force 19 28 (.force 49 13 (.force 17 33 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0xeec10df100f0000, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0x3000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 6 4 (.force 21 53 (.force 17 29 (.force 33 49 (.fork 48 18 26))))))))),
    (0x3000000000000, .force 3 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 21 29 (.force 5 53 (.force 9 13 (.fork 12 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_10000e0000200000 : Winning 28 0x2002400003 0x10000e0000200000 :=
  nodePacked 40 2 false
    [(0xc, .force 52 7 (.force 49 13 (.force 17 33 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 51 34 50))))))),
    (0xe008f00efd9a5150, .force 13 49 (.force 5 9 (.force 3 2 (.force 7 52 (.fork 15 10 11))))),
    (0xff500d100058ea0, .force 49 13 (.force 17 33 (.force 3 2 (.force 19 28 (.fork 51 34 35))))),
    (0x2000, .force 19 28 (.force 3 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 7 52 (.force 3 2 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_10000e0000800000 : Winning 28 0x2002400003 0x10000e0000800000 :=
  nodePacked 40 2 false
    [(0x6110e000ed30cff4, .force 49 13 (.force 17 33 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0xeec10df100f0000, .force 13 49 (.force 5 9 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0x8000000000003000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 21 53 (.force 17 29 (.force 33 49 (.fork 48 18 26)))))))),
    (0x3000000000000, .force 3 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 21 29 (.force 5 53 (.force 9 13 (.fork 12 6 38))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002410401_421040004008000,
     True.intro⟩

public theorem win_2002400003_1000124000000008 : Winning 28 0x2002400003 0x1000124000000008 :=
  nodePacked 35 2 false
    [(0xeeeced97edbf0004, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0x110000000008ff0, .force 49 13 (.force 17 33 (.force 51 34 (.force 48 50 (.force 16 32 (.fork 19 18 28)))))),
    (0x5000, .force 28 19 (.force 49 13 (.force 17 33 (.force 34 51 (.force 21 29 (.force 20 23 (.force 16 24 (.force 48 32 (.fork 26 15 31))))))))),
    (0x1000000000000, .force 13 49 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 59 (.fork 21 53 63)))))))]
    [13, 28, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002400803_1102020004000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002400803_1110020004000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002400803_1100020004002008,
     True.intro⟩

public theorem win_2002400003_b000020000200000 : Winning 28 0x2002400003 0xb000020000200000 :=
  nodePacked 62 2 false
    [(0x4000000000c, .force 13 49 (.force 5 9 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0xffff9dffd9ffff0, .fork 2 3 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400003_d000020000200000 : Winning 28 0x2002400003 0xd000020000200000 :=
  nodePacked 61 2 false
    [(0xc, .force 52 7 (.force 49 13 (.force 17 33 (.force 53 57 (.force 54 55 (.force 38 6 (.fork 51 12 34))))))),
    (0x10fd00ed90dff0, .force 49 13 (.force 17 33 (.force 3 2 (.force 51 34 (.fork 19 28 35))))),
    (0xfed00df100f0000, .force 13 49 (.force 5 9 (.force 3 2 (.force 15 10 (.fork 7 52 11))))),
    (0x2000, .force 3 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000a_2000004218000 : Winning 28 0x200240000a 0x2000004218000 :=
  nodePacked 31 0 false
    [(0xeeb5ed97699065b5, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))),
    (0x1100020000001240, .force 0 2 (.force 7 52 (.force 19 28 (.force 23 27 (.force 35 51 (.force 39 55 (.fork 43 47 63))))))),
    (0x1048100e0800, .force 7 52 (.force 41 60 (.force 9 57 (.force 5 13 (.fork 6 4 12))))),
    (0x48000000000000, .force 0 2 (.force 7 52 (.force 28 19 (.force 60 41 (.force 12 44 (.force 4 8 (.fork 6 5 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000a_2000084208000 : Winning 28 0x200240000a 0x2000084208000 :=
  nodePacked 16 0 false
    [(0x1001220340040005, .force 52 7 (.force 28 19 (.force 20 24 (.force 36 4 (.force 38 39 (.force 6 54 (.fork 12 9 51))))))),
    (0x6ffc5ddc399a7ff0, .force 41 60 (.force 0 2 (.force 48 32 (.fork 33 18 45))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200240001a_888004000202000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200240001a_8088004000202000,
     True.intro⟩

public theorem win_200240000a_b000020000800000 : Winning 28 0x200240000a 0xb000020000800000 :=
  nodePacked 62 0 false
    [(0x40000000005, .force 7 52 (.force 15 11 (.force 13 49 (.force 9 5 (.fork 12 6 14))))),
    (0xffff9dffd3ffff0, .fork 2 0 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000a_d000020000800000 : Winning 28 0x200240000a 0xd000020000800000 :=
  nodePacked 61 0 false
    [(0x248dd029d105dd5, .force 13 49 (.force 29 45 (.force 21 17 (.fork 5 9 53)))),
    (0xd9520dd400d8200, .force 49 13 (.force 53 57 (.force 21 5 (.fork 17 33 29)))),
    (0x2000020220000, .force 7 52 (.force 15 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))),
    (0x20000000002020, .force 19 28 (.force 51 35 (.force 0 2 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000c_220220002000 : Winning 28 0x200240000c 0x220220002000 :=
  nodePacked 61 0 false
    [(0xcee6cd1000b75773, .force 7 52 (.force 15 11 (.force 19 28 (.force 51 35 (.force 26 48 (.fork 27 24 39)))))),
    (0x18008000000080, .force 42 62 (.force 0 1 (.force 63 21 (.force 23 43 (.force 47 32 (.force 19 28 (.fork 31 15 27))))))),
    (0x1101104ddd088800, .force 7 52 (.force 42 62 (.force 59 8 (.force 0 1 (.force 63 21 (.force 23 43 (.fork 55 39 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000c_2000220200002000 : Winning 28 0x200240000c 0x2000220200002000 :=
  nodePacked 29 0 false
    [(0xd002040000020001, .force 28 19 (.force 7 52 (.force 30 31 (.force 15 11 (.fork 26 18 48))))),
    (0xffdd9dddd9ddff0, .force 21 17 (.force 42 62 (.fork 0 1 63))),
    (0x200000, .force 1 0 (.force 7 52 (.force 15 11 (.force 28 19 (.force 30 31 (.fork 26 18 48))))))]
    [1] (by decide +kernel)
    ⟨moveForcesPacked 21 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002e01100_8000d000100090),
     True.intro⟩

public theorem win_2002400028_4218040 : Winning 28 0x2002400028 0x4218040 :=
  nodePacked 31 0 false
    [(0xedfddddf399e5d95, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220040002202, .force 7 52 (.force 19 28 (.force 23 27 (.force 55 39 (.force 51 35 (.fork 63 43 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_4218200 : Winning 28 0x2002400028 0x4218200 :=
  nodePacked 31 0 false
    [(0xcffddddd09905dd7, .force 13 49 (.force 41 60 (.force 28 19 (.force 29 30 (.fork 45 33 61))))),
    (0x3002220260062000, .force 7 52 (.force 19 28 (.force 51 35 (.force 6 4 (.fork 38 12 54))))),
    (0x10080000, .force 7 52 (.force 41 60 (.force 45 33 (.force 6 4 (.force 38 54 (.force 44 35 (.force 47 46 (.force 36 39 (.fork 32 40 42)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_4238000 : Winning 28 0x2002400028 0x4238000 :=
  nodePacked 31 0 false
    [(0xedfddddd39905dd5, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220240042202, .force 19 28 (.force 7 52 (.force 51 35 (.force 6 4 (.fork 38 12 54)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_2000020020202008,
     True.intro⟩

public theorem win_2002400028_84208040 : Winning 28 0x2002400028 0x84208040 :=
  nodePacked 16 0 false
    [(0x6dfd5ddf399e5d95, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x202000000002202, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x1000220040000000, .force 7 52 (.force 13 49 (.force 1 9 (.force 0 2 (.force 48 32 (.force 18 33 (.fork 19 17 28)))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_800084208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_8000000084208040,
     True.intro⟩

public theorem win_2002400028_84208200 : Winning 28 0x2002400028 0x84208200 :=
  nodePacked 16 0 false
    [(0x6ffe5ddd09907dd7, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x1001220260060000, .force 7 52 (.force 6 4 (.force 38 54 (.force 51 12 (.fork 19 28 35))))),
    (0x10080000, .force 41 60 (.force 45 33 (.force 7 52 (.force 6 4 (.force 38 54 (.force 36 39 (.force 44 35 (.force 47 46 (.fork 32 40 42)))))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_800084208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_8000000084208200,
     True.intro⟩

public theorem win_2002400028_84228000 : Winning 28 0x2002400028 0x84228000 :=
  nodePacked 16 0 false
    [(0x6dfd5ddd399c5dd5, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220240002002, .force 7 52 (.force 6 4 (.force 12 9 (.fork 38 51 54)))),
    (0x200, .force 19 28 (.force 7 52 (.force 51 35 (.force 6 4 (.fork 38 12 54)))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_800084228000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_8000000084228000,
     True.intro⟩

public theorem win_2002400028_204218000 : Winning 28 0x2002400028 0x204218000 :=
  nodePacked 31 0 false
    [(0xedfddddd399c5dd5, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220040022202, .force 7 52 (.force 19 28 (.force 51 35 (.force 6 4 (.fork 38 12 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_284208000 : Winning 28 0x2002400028 0x284208000 :=
  nodePacked 16 0 false
    [(0x6dfd5ddd399c5dd5, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220040022002, .force 7 52 (.force 6 4 (.force 12 9 (.fork 38 51 54)))),
    (0x200, .force 7 52 (.force 6 4 (.force 19 28 (.force 38 54 (.fork 51 12 35)))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_800284208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410028_8000000284208000,
     True.intro⟩

public theorem win_2002400028_4004208200 : Winning 28 0x2002400028 0x4004208200 :=
  nodePacked 31 0 false
    [(0xcf79dd9d09971dc7, .force 13 49 (.force 41 60 (.force 28 19 (.force 29 30 (.fork 45 33 61))))),
    (0x3002220260002000, .force 7 52 (.force 19 28 (.force 23 27 (.force 63 43 (.force 55 39 (.fork 51 35 59))))))]
    [4, 14, 19, 28, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_80024008200008,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_24808200008,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_24008202008,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_2024008200008,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_124008200008,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08002_24008200018,
     True.intro⟩

public theorem win_2002400028_800d008000 : Winning 28 0x2002400028 0x800d008000 :=
  nodePacked 51 0 false
    [(0xfff7ff57e0b77fd7, .fork 19 28 35),
    (0x810080000, .force 12 38 (.force 9 6 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_700000000c0 : Winning 28 0x2002400028 0x700000000c0 :=
  nodePacked 43 0 false
    [(0x7fdff0dffd0fff17, .force 23 63 (.fork 21 20 53)),
    (0x8020000000b00000, .force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 26 15 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_70000008010 : Winning 28 0x2002400028 0x70000008010 :=
  nodePacked 43 0 false
    [(0x7fdff0dffd0f7fc7, .force 21 53 (.fork 23 20 63)),
    (0x8020000000900000, .force 19 28 (.force 13 49 (.force 9 1 (.force 12 6 (.fork 51 35 38))))),
    (0x200000, .force 7 52 (.force 19 28 (.force 35 51 (.force 39 47 (.fork 23 55 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_70000008040 : Winning 28 0x2002400028 0x70000008040 :=
  nodePacked 43 0 false
    [(0x7fdff0dffd0f7f97, .force 21 53 (.fork 23 20 63)),
    (0x8020000000b00000, .force 7 52 (.force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 18 33 (.force 26 30 (.force 24 27 (.fork 12 36 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_70000008080 : Winning 28 0x2002400028 0x70000008080 :=
  nodePacked 43 0 false
    [(0x7fdff0dffd0f7f57, .force 21 53 (.fork 23 20 63)),
    (0x8020000000900000, .force 19 28 (.force 13 49 (.force 9 1 (.force 12 6 (.fork 51 35 38))))),
    (0x200000, .force 19 28 (.force 35 51 (.force 39 47 (.force 13 49 (.force 38 36 (.force 6 54 (.fork 9 1 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_70000108000 : Winning 28 0x2002400028 0x70000108000 :=
  nodePacked 43 0 false
    [(0x2002000200223242, .force 7 52 (.force 19 28 (.force 35 51 (.force 39 47 (.fork 23 55 63))))),
    (0xcfedf0ddfd8d4d04, .force 13 49 (.force 9 1 (.force 6 12 (.fork 7 4 52)))),
    (0x10000000000090, .force 19 28 (.force 13 49 (.force 9 1 (.force 12 6 (.fork 51 35 38)))))]
    [0, 60] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08400_8420040004000008,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08400_421040004000008,
     True.intro⟩

public theorem win_2002400028_e00000000c0 : Winning 28 0x2002400028 0xe00000000c0 :=
  nodePacked 40 0 false
    [(0x1020000000b04607, .force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 18 33 (.fork 26 15 30)))))),
    (0xefddf0dffd0f9910, .force 13 49 (.force 1 9 (.force 0 2 (.force 20 60 (.fork 21 23 53))))),
    (0x2000000002000, .force 19 28 (.force 21 53 (.force 17 29 (.force 16 18 (.force 23 20 (.fork 31 26 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_e0000008010 : Winning 28 0x2002400028 0xe0000008010 :=
  nodePacked 40 0 false
    [(0x3202000000002207, .force 7 52 (.force 28 19 (.force 21 53 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))),
    (0xcdddf0dffd0f5dc0, .force 13 49 (.force 1 9 (.force 0 2 (.force 21 53 (.fork 20 23 60))))),
    (0x20000000b00000, .force 19 28 (.force 52 7 (.force 51 35 (.force 38 12 (.force 39 36 (.force 54 6 (.force 60 57 (.force 48 56 (.fork 49 13 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_e0000008040 : Winning 28 0x2002400028 0xe0000008040 :=
  nodePacked 40 0 false
    [(0x3202000000002207, .force 28 19 (.force 21 53 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))),
    (0xcdddf0dffd0f5d90, .force 13 49 (.force 1 9 (.force 21 53 (.force 20 23 (.fork 0 2 60))))),
    (0x20000000b00000, .force 7 52 (.force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 18 33 (.force 26 30 (.force 24 27 (.fork 12 36 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_e0000008080 : Winning 28 0x2002400028 0xe0000008080 :=
  nodePacked 40 0 false
    [(0x3202000000002207, .force 21 53 (.force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))),
    (0xcdddf0dffd0f5d50, .force 13 49 (.force 1 9 (.force 0 2 (.force 21 53 (.fork 20 23 60))))),
    (0x20000000b00000, .force 49 13 (.force 19 28 (.force 51 35 (.force 48 50 (.force 18 33 (.force 26 30 (.force 24 27 (.fork 12 36 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_e0000108000 : Winning 28 0x2002400028 0xe0000108000 :=
  nodePacked 40 0 false
    [(0xdfedf0ddfd8d4d05, .force 13 49 (.force 9 1 (.force 6 12 (.fork 7 4 52)))),
    (0x2002000200220202, .force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.fork 7 4 52))))),
    (0x100000000030d0, .force 21 53 (.force 17 29 (.force 19 28 (.force 51 35 (.force 0 34 (.force 1 2 (.force 33 49 (.fork 18 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_1070000000040 : Winning 28 0x2002400028 0x1070000000040 :=
  nodePacked 43 0 false
    [(0x7bdef0dffd0fff97, .force 23 63 (.fork 21 20 53)),
    (0x8420000000b00000, .force 13 49 (.force 7 52 (.force 1 9 (.force 0 2 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_10e0000000040 : Winning 28 0x2002400028 0x10e0000000040 :=
  nodePacked 40 0 false
    [(0x111e00000000ee87, .force 21 53 (.force 20 23 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 16 24 26)))))),
    (0xeee0f0dffdbf1110, .force 13 49 (.force 1 9 (.force 0 2 (.force 7 52 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000004211000 : Winning 28 0x2002400028 0x8000004211000 :=
  nodePacked 31 0 false
    [(0xedf0fddd799ccdd5, .force 13 49 (.force 9 1 (.fork 41 57 60))),
    (0x1207000200022202, .force 7 52 (.force 15 11 (.force 63 47 (.force 23 43 (.fork 19 27 28))))),
    (0x20000000000, .force 7 52 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_800000d008000 : Winning 28 0x2002400028 0x800000d008000 :=
  nodePacked 39 0 false
    [(0xffa7ff0ff0af7f07, .force 7 52 (.force 6 4 (.fork 38 36 54))),
    (0x500050001000d0, .force 13 49 (.force 9 1 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000084201000 : Winning 28 0x2002400028 0x8000084201000 :=
  nodePacked 16 0 false
    [(0xeca0cdcd28906fd7, .force 41 60 (.force 33 45 (.force 18 48 (.fork 19 17 28)))),
    (0x2000000008000, .force 19 28 (.force 18 17 (.force 52 7 (.force 60 41 (.fork 48 33 56))))),
    (0x12453012510e0000, .force 7 52 (.force 15 11 (.force 0 10 (.force 1 2 (.fork 13 9 49))))),
    (0x110020000000000, .force 13 49 (.force 1 9 (.force 0 2 (.force 10 15 (.force 19 28 (.force 18 17 (.fork 48 32 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_10070000000040 : Winning 28 0x2002400028 0x10070000000040 :=
  nodePacked 43 0 false
    [(0x7fcff0dffd0fff97, .force 23 63 (.fork 21 20 53)),
    (0x8020000000b00000, .force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_10070000008000 : Winning 28 0x2002400028 0x10070000008000 :=
  nodePacked 43 0 false
    [(0x7f0ff0dffd0f7fd7, .force 21 53 (.fork 23 20 63)),
    (0x80e0000000900000, .force 19 28 (.force 13 49 (.force 9 1 (.force 12 6 (.fork 51 35 38))))),
    (0x200000, .force 19 28 (.force 35 51 (.force 39 47 (.force 13 49 (.force 38 36 (.force 6 54 (.fork 9 1 12)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
