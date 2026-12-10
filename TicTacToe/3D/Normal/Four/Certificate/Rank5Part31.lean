module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_104480008_1001040000010001 : Winning 28 0x104480008 0x1001040000010001 :=
  nodePacked 20 1 false
    [(0x66eefbfe0100fef6, .force 28 25 (.force 30 18 (.force 31 29 (.fork 23 21 27)))),
    (0x88000000e0060100, .force 21 23 (.force 25 28 (.force 27 24 (.force 51 35 (.force 12 38 (.force 9 6 (.force 15 39 (.force 41 57 (.fork 11 7 56))))))))),
    (0x800000, .force 25 28 (.force 27 24 (.force 30 18 (.force 51 35 (.force 12 38 (.force 9 6 (.force 41 57 (.force 15 39 (.fork 11 7 56))))))))),
    (0x1a000000, .force 18 30 (.force 21 23 (.force 35 51 (.force 34 33 (.force 50 2 (.force 38 14 (.force 4 55 (.force 44 41 (.fork 36 40 52)))))))))]
    [21, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104580008_1001040000210001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104580008_1011040000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104580008_1101040000010001,
     True.intro⟩

public theorem win_104480008_8000842000200000 : Winning 28 0x104480008 0x8000842000200000 :=
  nodePacked 0 1 false
    [(0x7fde7bde3b907fd6, .force 18 30 (.fork 16 17 48)),
    (0x1000040070000, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25))))]
    [5, 15, 31, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480009_8000842000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480009_8000842000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480009_8000842080200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480009_8020842000200000,
     True.intro⟩

public theorem win_104480008_8000842080000000 : Winning 28 0x104480008 0x8000842080000000 :=
  nodePacked 15 0 false
    [(0x6eff79de7b977776, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 25 28 (.force 51 35 (.fork 27 24 39)))]
    [0, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104488008_8000842080000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104488008_8000842080200000,
     True.intro⟩

public theorem win_104480008_8001040000010001 : Winning 28 0x104480008 0x8001040000010001 :=
  nodePacked 21 1 false
    [(0x6bde7afe60067ff6, .force 23 20 (.force 27 31 (.fork 25 24 28))),
    (0x1000810001008000, .force 28 25 (.force 30 18 (.force 31 29 (.fork 23 20 27)))),
    (0x9a900000, .force 18 30 (.force 35 51 (.force 34 33 (.force 50 2 (.force 38 14 (.fork 41 44 60))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104680008_8021040000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104680008_8401040000010001,
     True.intro⟩

public theorem win_104488000_8420c0000000 : Winning 28 0x104488000 0x8420c0000000 :=
  nodePacked 3 0 false
    [(0xeeff79de0bb77777, .force 11 7 (.fork 41 56 60)),
    (0x20000880, .force 28 25 (.force 35 51 (.force 33 34 (.force 48 18 (.force 0 16 (.force 60 41 (.force 40 20 (.fork 44 12 36)))))))),
    (0x1100020000000000, .force 11 7 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 25 24 28)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104488008_8420d0000000,
     True.intro⟩

public theorem win_104680000_e90000000 : Winning 28 0x104680000 0xe90000000 :=
  nodePacked 38 0 false
    [(0xbbbbbbb00b93bbbb, .force 14 50 (.force 6 54 (.force 2 10 (.force 62 42 (.fork 30 18 46))))),
    (0x4404440000044444, .force 4 55 (.force 20 23 (.force 36 52 (.force 40 44 (.force 0 60 (.force 12 8 (.fork 48 16 24))))))),
    (0x20000000, .force 30 18 (.force 6 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))),
    (0x40000000000000, .force 4 55 (.force 20 23 (.force 52 36 (.force 7 37 (.force 6 5 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002600810_b0000000000700,
     True.intro⟩

public theorem win_104680000_842002000100 : Winning 28 0x104680000 0x842002000100 :=
  nodePacked 59 0 false
    [(0xf7fd7bde3990deff, .force 18 30 (.fork 16 17 31)),
    (0x40070000, .force 23 20 (.force 27 31 (.force 11 43 (.force 41 56 (.force 3 60 (.force 15 7 (.fork 51 35 39))))))),
    (0x80000000, .force 18 30 (.force 16 17 (.force 48 0 (.force 23 20 (.force 3 33 (.force 51 35 (.fork 63 43 55)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280080_4010842000400000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280080_10842000400004,
     True.intro⟩

public theorem win_104680000_842002002000 : Winning 28 0x104680000 0x842002002000 :=
  nodePacked 49 0 false
    [(0xf7fd7bde7106deff, .force 23 20 (.fork 31 16 27)),
    (0x88900000, .force 18 30 (.force 17 16 (.force 33 1 (.force 3 48 (.fork 35 34 51)))))]
    [8, 16, 59] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280004_4010842000400000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280004_4000842000410000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280004_4000842000400080,
     True.intro⟩

public theorem win_104680000_842002010000 : Winning 28 0x104680000 0x842002010000 :=
  nodePacked 51 0 false
    [(0x77f5730660065677, .force 3 35 (.force 23 20 (.force 43 63 (.force 27 31 (.force 15 39 (.fork 11 7 59)))))),
    (0x8000000000000008, .force 23 20 (.force 27 31 (.force 15 39 (.force 30 18 (.force 60 45 (.force 54 57 (.force 38 6 (.force 50 14 (.force 55 4 (.force 52 53 (.fork 48 49 56))))))))))),
    (0x5099900880, .force 18 30 (.force 3 35 (.force 33 48 (.force 41 60 (.force 1 61 (.force 0 2 (.fork 17 34 49))))))),
    (0x8000008000, .force 18 30 (.force 20 23 (.force 35 3 (.force 34 33 (.force 50 2 (.force 38 14 (.force 0 17 (.force 60 40 (.fork 54 6 57))))))))),
    (0x80000000000, .force 18 30 (.force 23 20 (.force 27 31 (.force 35 3 (.force 34 33 (.force 50 2 (.force 38 14 (.force 55 4 (.fork 39 7 15)))))))))]
    [8, 13, 35, 49, 59] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280008_10842000410000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280008_4000842000410000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280008_842800410000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280008_842000410004,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106280008_842000410080,
     True.intro⟩

public theorem win_104680000_2842002000000 : Winning 28 0x104680000 0x2842002000000 :=
  nodePacked 13 0 false
    [(0xf7fd7bde3990deff, .force 18 30 (.fork 16 17 31)),
    (0x40060000, .force 23 20 (.fork 31 16 27)),
    (0x80000000, .force 18 30 (.force 16 17 (.force 0 48 (.force 20 23 (.force 28 24 (.force 60 40 (.force 12 44 (.force 15 14 (.force 5 10 (.force 1 9 (.fork 3 2 41)))))))))))]
    [8, 16, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104682000_2842002000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104682000_2842002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104682000_802842002000000,
     True.intro⟩

public theorem win_104680000_800842002000000 : Winning 28 0x104680000 0x800842002000000 :=
  nodePacked 8 0 false
    [(0xf7fd7bde3990deff, .force 18 30 (.fork 16 17 31)),
    (0x40060000, .force 23 20 (.fork 31 16 27)),
    (0x80000000, .force 18 30 (.force 16 17 (.force 0 48 (.force 20 23 (.force 40 60 (.fork 24 28 56))))))]
    [13, 16, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104680100_800842002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104680100_800842002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104680100_802842002000000,
     True.intro⟩

public theorem win_104880008_842002000100 : Winning 28 0x104880008 0x842002000100 :=
  nodePacked 59 0 false
    [(0x77fd73de717756f7, .force 27 31 (.fork 43 11 63)),
    (0x88008800, .force 51 35 (.fork 63 43 55)),
    (0x8000080000000000, .force 31 27 (.force 16 21 (.force 0 48 (.force 17 18 (.fork 51 34 35)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_20201400a_84004084200000,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_20201400a_4004084200010,
     True.intro⟩

public theorem win_104880008_842002002000 : Winning 28 0x104880008 0x842002002000 :=
  nodePacked 49 0 false
    [(0xf7f43b90f970ccd5, .force 35 51 (.force 33 34 (.force 17 1 (.fork 18 16 48)))),
    (0x1404600070222, .force 27 31 (.force 51 35 (.force 39 15 (.force 63 43 (.fork 55 7 59))))),
    (0x8000800001000, .force 31 27 (.force 16 21 (.force 17 18 (.force 0 48 (.fork 1 2 33)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_20200401a_84004084200000,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_20200401a_84004004210000,
     True.intro⟩

public theorem win_104880008_842802000000 : Winning 28 0x104880008 0x842802000000 :=
  nodePacked 39 0 false
    [(0xf7757b5671775677, .force 7 55 (.force 15 11 (.fork 27 31 51))),
    (0x88000000008080, .force 63 43 (.force 31 27 (.force 16 21 (.force 48 0 (.fork 18 17 33))))),
    (0x800, .force 63 43 (.force 27 31 (.force 51 15 (.fork 55 7 59)))),
    (0x88000000, .force 63 43 (.force 7 55 (.force 11 15 (.force 41 56 (.force 22 60 (.force 21 20 (.force 1 61 (.force 0 2 (.force 48 16 (.fork 18 30 33))))))))))]
    [8, 13, 49, 59] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_232018000_8001080000060008,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_232018000_8401000000060008,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_232018000_8021000000060008,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_232018000_8001000000860008,
     True.intro⟩

public theorem win_104880008_2842002000000 : Winning 28 0x104880008 0x2842002000000 :=
  nodePacked 13 0 false
    [(0x7775705671775e77, .force 27 31 (.force 51 35 (.force 39 15 (.force 63 43 (.fork 55 7 59))))),
    (0x80800b8000008080, .force 31 27 (.force 16 21 (.force 0 48 (.force 17 18 (.fork 51 34 35))))),
    (0x8000800000000, .force 31 27 (.force 21 16 (.force 22 20 (.force 30 18 (.force 41 60 (.force 61 1 (.fork 29 28 45)))))))]
    [8, 27, 31, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104882008_2842002000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104882008_284200a000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104882008_2842082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104882008_802842002000000,
     True.intro⟩

public theorem win_104880008_800842002000000 : Winning 28 0x104880008 0x800842002000000 :=
  nodePacked 8 0 false
    [(0x8020000000020021, .force 31 27 (.force 21 16 (.force 22 20 (.force 18 30 (.force 33 48 (.fork 35 34 51)))))),
    (0x77d473d27150d6d6, .force 31 27 (.force 16 21 (.force 17 18 (.force 0 48 (.fork 51 34 35))))),
    (0x80088000800, .force 35 51 (.force 33 34 (.force 18 48 (.force 17 16 (.force 22 30 (.force 21 20 (.force 41 60 (.fork 1 49 61)))))))),
    (0x210000, .force 27 31 (.force 35 51 (.force 33 34 (.force 18 48 (.force 22 30 (.force 41 60 (.force 56 11 (.force 40 24 (.fork 44 36 38))))))))),
    (0xc00040000, .force 31 27 (.force 16 21 (.force 0 48 (.force 1 2 (.force 12 4 (.force 9 6 (.force 10 11 (.force 43 63 (.fork 5 13 15))))))))),
    (0x1000000000000, .force 31 27 (.force 21 16 (.force 22 20 (.force 18 30 (.force 35 51 (.force 34 33 (.force 41 60 (.force 1 61 (.fork 2 0 50))))))))),
    (0x8000000000000, .force 31 27 (.force 21 16 (.force 22 20 (.force 18 30 (.force 33 48 (.force 34 35 (.force 41 60 (.force 1 61 (.fork 2 0 50)))))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104880108_800842002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104880108_802842002000000,
     True.intro⟩

public theorem win_104a08000_842000010800 : Winning 28 0x104a08000 0x842000010800 :=
  nodePacked 38 0 false
    [(0xff677b1e6006770f, .force 55 4 (.force 39 7 (.force 27 51 (.force 19 31 (.force 25 24 (.fork 22 20 28)))))),
    (0x9800808a0000f0, .force 22 20 (.force 30 18 (.force 60 45 (.force 41 3 (.force 61 1 (.force 62 63 (.fork 14 46 50))))))),
    (0x11580000, .force 4 55 (.force 14 50 (.force 12 13 (.force 0 8 (.force 10 5 (.force 2 6 (.force 1 3 (.force 41 61 (.force 35 44 (.force 34 33 (.fork 51 17 25)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104a08000_842000100800 : Winning 28 0x104a08000 0x842000100800 :=
  nodePacked 12 0 false
    [(0xfff77306604067ff, .force 31 16 (.force 27 19 (.force 51 39 (.fork 25 24 38)))),
    (0x808910f0000, .force 14 13 (.force 38 50 (.force 55 4 (.force 39 7 (.fork 51 25 27))))),
    (0x800d00a000000, .force 13 14 (.force 16 31 (.force 0 48 (.force 5 10 (.force 9 1 (.force 6 3 (.fork 4 7 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104a08000_842080000800 : Winning 28 0x104a08000 0x842080000800 :=
  nodePacked 38 0 false
    [(0xb40100000044b5, .force 22 20 (.force 30 18 (.force 60 45 (.force 54 6 (.force 51 57 (.force 25 12 (.fork 27 24 39))))))),
    (0xef0b7a9e7b0f330a, .force 4 55 (.force 22 20 (.force 6 54 (.force 5 7 (.force 10 0 (.fork 14 2 50)))))),
    (0x1040000000500040, .force 4 55 (.force 14 50 (.force 12 13 (.force 0 8 (.force 48 16 (.force 24 36 (.fork 25 27 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104c08000_842008010000 : Winning 28 0x104c08000 0x842008010000 :=
  nodePacked 3 0 false
    [(0xefff59deb3307ff7, .force 30 18 (.fork 60 41 45)),
    (0x10002200400e0000, .force 7 11 (.force 21 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 12 9 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104c08000_842008040000 : Winning 28 0x104c08000 0x842008040000 :=
  nodePacked 3 0 false
    [(0xeeff79def33b7777, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 21 20 (.force 16 31 (.force 0 48 (.force 2 1 (.force 10 5 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104c08000_842008100000 : Winning 28 0x104c08000 0x842008100000 :=
  nodePacked 3 0 false
    [(0xeeff79def32f7777, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 18 30 (.force 33 48 (.force 34 35 (.force 2 50 (.force 0 1 (.force 10 5 (.force 6 14 (.force 38 54 (.force 43 63 (.force 51 17 (.fork 12 9 25)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104c08000_842048000000 : Winning 28 0x104c08000 0x842048000000 :=
  nodePacked 3 0 false
    [(0xeeff79deb33f7777, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 21 20 (.force 16 31 (.force 0 48 (.force 2 1 (.force 10 5 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104c08000_1842008000000 : Winning 28 0x104c08000 0x1842008000000 :=
  nodePacked 3 0 false
    [(0xeffe59deb33b7ff7, .force 30 18 (.fork 60 41 45)),
    (0x1000220040040000, .force 7 11 (.force 21 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 12 9 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_842000200001 : Winning 28 0x10a008008 0x842000200001 :=
  nodePacked 63 1 false
    [(0x77cf73def51f7756, .force 11 7 (.fork 43 23 59)),
    (0x810080000c00880, .force 51 39 (.force 35 19 (.force 33 34 (.force 48 18 (.force 38 12 (.force 50 49 (.fork 26 14 24)))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_214601000_1002000048088,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_214601000_1002000048808,
     True.intro⟩

public theorem win_10a008008_842000200020 : Winning 28 0x10a008008 0x842000200020 :=
  nodePacked 53 0 false
    [(0x7747730675177706, .force 11 7 (.force 43 59 (.force 51 39 (.force 19 35 (.fork 23 31 63))))),
    (0x890080080c008d0, .force 26 24 (.force 51 39 (.force 35 19 (.force 33 34 (.force 48 18 (.force 38 12 (.fork 50 14 49))))))),
    (0x800d800080000, .force 11 7 (.force 43 59 (.force 26 24 (.force 41 56 (.force 57 9 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 63 23 58)))))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_210601800_1002000048088,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_210601800_1000004048088,
     True.intro⟩

public theorem win_10a008008_842004000400 : Winning 28 0x10a008008 0x842004000400 :=
  nodePacked 58 0 false
    [(0xe9b70116e1b760f7, .force 51 39 (.force 38 12 (.force 35 19 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))),
    (0x80010000900, .force 51 39 (.force 35 19 (.force 38 12 (.force 41 44 (.force 60 22 (.fork 57 9 54)))))),
    (0x1200724000081200, .force 11 7 (.force 43 59 (.force 63 23 (.force 48 53 (.force 33 18 (.force 34 35 (.force 0 16 (.force 17 51 (.fork 1 2 49))))))))),
    (0x40000000400000, .force 51 39 (.force 35 19 (.force 38 12 (.force 41 44 (.force 57 9 (.force 59 56 (.fork 11 7 43))))))),
    (0x800000000, .force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 22 28 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 51 38 39))))))))),
    (0x8000000000, .force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 22 28 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 51 35 38))))))))),
    (0x8000000000000, .force 11 7 (.force 59 43 (.force 57 56 (.force 41 9 (.force 22 60 (.force 19 28 (.force 23 31 (.force 21 20 (.force 61 1 (.force 53 49 (.force 48 63 (.force 18 33 (.fork 17 16 29)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_842004080000 : Winning 28 0x10a008008 0x842004080000 :=
  nodePacked 10 0 false
    [(0xff677306f1376037, .force 11 7 (.force 9 8 (.force 51 39 (.fork 12 6 38)))),
    (0x1ac0, .force 51 39 (.force 0 5 (.force 1 2 (.force 17 34 (.force 33 49 (.fork 48 16 18)))))),
    (0x9808d800c00100, .force 5 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_8842004000000 : Winning 28 0x10a008008 0x8842004000000 :=
  nodePacked 10 0 false
    [(0x200005, .force 11 7 (.force 43 59 (.force 63 23 (.force 9 8 (.force 41 57 (.force 12 6 (.force 46 29 (.force 14 13 (.force 62 30 (.fork 60 22 61)))))))))),
    (0x30000000400102, .force 5 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0xffc77bdef19f2010, .force 11 7 (.force 9 8 (.force 6 12 (.force 0 5 (.fork 2 1 14))))),
    (0x20, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 41 57 (.force 48 16 (.force 33 18 (.force 35 34 (.force 38 44 (.fork 22 54 60))))))))))),
    (0x5ac0, .force 0 5 (.force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.force 21 29 (.force 34 35 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 19 28 31)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_20842000000020 : Winning 28 0x10a008008 0x20842000000020 :=
  nodePacked 21 0 false
    [(0x800de200a0001, .force 11 7 (.force 26 24 (.force 16 31 (.force 41 56 (.force 22 60 (.force 43 59 (.fork 23 20 63))))))),
    (0xffd77b00d5d57fd6, .force 17 29 (.force 51 39 (.force 35 19 (.fork 34 0 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_20842000200000 : Winning 28 0x10a008008 0x20842000200000 :=
  nodePacked 5 0 false
    [(0xfbd77b00f1d57bd6, .force 0 10 (.force 51 39 (.force 35 19 (.fork 34 17 33)))),
    (0x4000006040a0400, .force 7 11 (.force 6 4 (.force 51 39 (.fork 12 9 38)))),
    (0x800d800000000, .force 0 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a008028_20842000200001,
     True.intro⟩

public theorem win_10a008008_400842004000000 : Winning 28 0x10a008008 0x400842004000000 :=
  nodePacked 10 0 false
    [(0x200006002a0021, .force 11 7 (.force 9 8 (.force 51 39 (.fork 12 6 38)))),
    (0xfbd77b00f1d57bd6, .force 0 5 (.force 51 39 (.force 35 19 (.fork 34 17 33)))),
    (0x800d800000000, .force 5 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_8000842000000001 : Winning 28 0x10a008008 0x8000842000000001 :=
  nodePacked 21 1 false
    [(0x3fef7bde00047f72, .force 26 24 (.force 31 16 (.force 19 23 (.force 28 22 (.fork 29 17 30))))),
    (0x40100000d5d10084, .force 17 29 (.force 51 39 (.force 35 19 (.force 33 34 (.force 49 1 (.fork 48 18 50)))))),
    (0x200a0000, .force 11 7 (.force 26 24 (.force 16 31 (.force 41 56 (.force 9 57 (.force 12 6 (.fork 51 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a008008_8000842000200000 : Winning 28 0x10a008008 0x8000842000200000 :=
  nodePacked 0 1 false
    [(0x7fd77b00f5d57fd6, .force 51 39 (.force 35 19 (.fork 34 17 33))),
    (0x2800de000a0000, .force 5 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a008009_8000842000200020,
     True.intro⟩

public theorem win_10a008008_8001000000210001 : Winning 28 0x10a008008 0x8001000000210001 :=
  nodePacked 42 1 false
    [(0x73def3eee0ce6676, .force 26 24 (.force 11 7 (.fork 59 8 43))),
    (0x800081011101980, .force 51 39 (.force 35 19 (.force 33 34 (.force 37 47 (.force 41 45 (.force 57 9 (.fork 60 22 54)))))))]
    [26, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000243008_1000020044408000,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000243008_1100020044400000,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000243008_1000020044400800,
     True.intro⟩

public theorem win_10a008008_8001040000010001 : Winning 28 0x10a008008 0x8001040000010001 :=
  nodePacked 21 1 false
    [(0x7bd6737665067ff6, .force 51 39 (.force 19 35 (.force 23 31 (.fork 22 20 28)))),
    (0x880890d80000, .force 7 11 (.force 51 39 (.force 12 38 (.force 6 9 (.force 5 4 (.force 13 14 (.fork 37 49 53))))))),
    (0x8008000000000, .force 11 7 (.force 26 24 (.force 41 56 (.force 1 61 (.force 9 57 (.force 12 6 (.fork 13 5 14)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a208008_8021040000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a208008_8401040000010001,
     True.intro⟩

public theorem win_10a008008_8021000000010001 : Winning 28 0x10a008008 0x8021000000010001 :=
  nodePacked 58 1 false
    [(0x50dcf1fef0de7776, .force 11 7 (.force 59 43 (.force 56 57 (.fork 26 24 41)))),
    (0xb000a0000000880, .force 51 39 (.force 35 19 (.force 34 33 (.force 26 24 (.force 42 10 (.fork 38 12 46)))))),
    (0x2002000005000000, .force 11 7 (.force 59 43 (.force 57 56 (.force 9 41 (.fork 8 10 42)))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000243800_1100020044400000,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000243800_100020044400008,
     True.intro⟩

public theorem win_10a008008_8401000000010001 : Winning 28 0x10a008008 0x8401000000010001 :=
  nodePacked 53 1 false
    [(0x7356b330f5506666, .force 11 7 (.force 59 43 (.force 51 39 (.force 35 19 (.force 42 8 (.force 34 33 (.fork 38 12 46))))))),
    (0x88848cc008e0010, .force 26 24 (.force 11 7 (.force 41 56 (.force 57 9 (.force 49 61 (.force 37 13 (.force 45 33 (.fork 60 22 30)))))))),
    (0x200001980, .force 51 39 (.force 19 35 (.force 23 31 (.force 22 28 (.force 60 41 (.force 57 54 (.force 49 61 (.force 37 13 (.fork 21 5 20)))))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_210601800_100222004008000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_210601800_101222004000000,
     True.intro⟩

public theorem win_10a400008_8842001000000 : Winning 28 0x10a400008 0x8842001000000 :=
  nodePacked 21 0 false
    [(0xfff77bde6406fff7, .force 19 28 (.fork 23 20 31)),
    (0x90890000, .force 17 29 (.force 41 60 (.force 1 61 (.force 2 0 (.force 33 49 (.force 34 35 (.fork 18 48 50))))))),
    (0x100000, .force 17 29 (.force 19 28 (.force 16 18 (.fork 31 23 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c008001_1111001000000 : Winning 28 0x10c008001 0x1111001000000 :=
  nodePacked 12 1 false
    [(0xffe2ee2ef0ef0eee, .force 8 4 (.force 14 13 (.force 38 50 (.fork 51 25 39)))),
    (0x1c00c002106010, .force 10 5 (.force 42 58 (.force 63 21 (.fork 47 31 37))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c009001_1111001000100,
     True.intro⟩

public theorem win_10c008008_1000000070001 : Winning 28 0x10c008008 0x1000000070001 :=
  nodePacked 19 1 false
    [(0xfff6ff76f3f07ff6, .fork 51 35 39),
    (0x8800000000, .force 11 7 (.force 23 31 (.fork 43 59 63)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c088008_9000000070001,
     True.intro⟩

public theorem win_10c008008_10000000d0001 : Winning 28 0x10c008008 0x10000000d0001 :=
  nodePacked 17 1 false
    [(0x7776777673707776, .force 11 7 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))),
    (0x800080000000880, .force 25 24 (.force 21 29 (.force 51 39 (.force 12 38 (.force 9 6 (.force 13 14 (.force 5 1 (.fork 37 49 53)))))))),
    (0x8088808880800000, .force 25 24 (.force 11 7 (.force 59 43 (.force 42 8 (.force 56 41 (.fork 58 10 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c008008_8000e00000001 : Winning 28 0x10c008008 0x8000e00000001 :=
  nodePacked 17 1 false
    [(0x7ff777f040447ff6, .force 25 24 (.force 21 29 (.force 31 16 (.force 23 19 (.fork 63 43 47))))),
    (0x80008800b3b90000, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c008008_8001000000210001 : Winning 28 0x10c008008 0x8001000000210001 :=
  nodePacked 42 1 false
    [(0x70fef1fef3de7376, .force 58 10 (.force 11 7 (.force 59 43 (.fork 56 41 57)))),
    (0xb000a0000000c80, .force 51 39 (.force 35 19 (.force 34 33 (.force 38 46 (.fork 25 12 24)))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_286008008_1000222000400080,
     True.intro⟩

public theorem win_10c008008_8001040000010001 : Winning 28 0x10c008008 0x8001040000010001 :=
  nodePacked 21 1 false
    [(0x7bd6736660066ff6, .force 25 24 (.force 51 39 (.force 19 35 (.force 23 31 (.fork 22 20 28))))),
    (0x881890181000, .force 11 7 (.force 41 56 (.force 51 39 (.force 60 22 (.force 57 54 (.fork 25 9 24)))))),
    (0x8008000c00000, .force 11 7 (.force 25 24 (.force 41 56 (.force 1 61 (.force 9 57 (.force 12 6 (.fork 13 5 14))))))),
    (0x3000000, .force 11 7 (.force 41 56 (.force 51 39 (.force 19 35 (.force 23 31 (.fork 22 20 60))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c208008_8021040000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c208008_8401040000010001,
     True.intro⟩

public theorem win_10c008008_8021000000010001 : Winning 28 0x10c008008 0x8021000000010001 :=
  nodePacked 58 1 false
    [(0x70def1fef3de7776, .force 11 7 (.force 59 43 (.fork 56 41 57))),
    (0xb000a0000200880, .force 42 10 (.force 51 39 (.force 35 19 (.force 34 33 (.force 38 46 (.fork 25 12 24))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_286008080_10222000400008,
     True.intro⟩

public theorem win_10c008008_8401000000010001 : Winning 28 0x10c008008 0x8401000000010001 :=
  nodePacked 53 1 false
    [(0x60cef0eee0ce6076, .force 11 7 (.force 59 43 (.force 25 24 (.force 41 56 (.force 9 57 (.fork 8 10 42)))))),
    (0x1210020000000880, .force 51 39 (.force 25 24 (.force 12 38 (.force 9 6 (.force 13 14 (.force 5 1 (.fork 37 21 49))))))),
    (0x900091013101700, .force 7 11 (.force 39 51 (.force 55 23 (.force 52 54 (.force 22 37 (.force 60 41 (.fork 30 18 45)))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1002208004001_800800200b000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1002208004001_800c00000b000,
     True.intro⟩

public theorem win_10c008080_1040000210001 : Winning 28 0x10c008080 0x1040000210001 :=
  nodePacked 63 1 false
    [(0x7ffe73fe73567776, .force 3 11 (.force 31 47 (.fork 23 19 43))),
    (0x80000000808, .force 31 47 (.force 23 19 (.fork 39 51 55))),
    (0x800080880000, .force 51 39 (.force 59 55 (.fork 11 3 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c008080_8001000000210001 : Winning 28 0x10c008080 0x8001000000210001 :=
  nodePacked 42 1 false
    [(0x19100b0200840c0e, .force 51 39 (.force 25 24 (.force 12 38 (.force 13 14 (.fork 37 47 49))))),
    (0x62eef0fcf35a7370, .force 58 10 (.force 11 3 (.force 41 56 (.fork 43 40 59))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_285008008_1000222000400080,
     True.intro⟩

public theorem win_10c008800_1028000010001 : Winning 28 0x10c008800 0x1028000010001 :=
  nodePacked 63 1 false
    [(0x77fef57ef37e7776, .force 43 59 (.fork 3 7 23)),
    (0x80000800088, .force 47 31 (.force 42 37 (.force 10 58 (.force 8 9 (.fork 25 24 59))))),
    (0x800000000000000, .force 31 47 (.force 3 7 (.fork 23 19 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408008_10000000b0001 : Winning 28 0x180408008 0x10000000b0001 :=
  nodePacked 18 1 false
    [(0xeff6ddfa3bb07ff6, .force 30 26 (.fork 60 41 45)),
    (0x1000220044000000, .force 7 11 (.force 47 63 (.fork 37 42 52)))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180448008_10004000b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180448008_90000000b0001,
     True.intro⟩

public theorem win_180408008_10000000d0001 : Winning 28 0x180408008 0x10000000d0001 :=
  nodePacked 17 1 false
    [(0x7bce7bde7f907776, .force 7 11 (.force 47 63 (.fork 37 42 52))),
    (0x430002000000880, .force 63 47 (.force 23 43 (.force 21 20 (.force 29 25 (.force 60 41 (.fork 30 28 45)))))),
    (0x8000000000200000, .force 7 11 (.force 37 52 (.force 42 47 (.force 62 2 (.force 60 41 (.force 30 45 (.force 28 29 (.force 12 44 (.force 46 14 (.force 6 9 (.fork 38 34 54))))))))))),
    (0x840000000000, .force 7 11 (.force 37 52 (.force 60 41 (.force 30 45 (.force 29 28 (.force 21 25 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408008_9000000030001 : Winning 28 0x180408008 0x9000000030001 :=
  nodePacked 34 1 false
    [(0x73407bda7f907776, .force 47 63 (.force 7 11 (.fork 37 42 52))),
    (0x10000000000880, .force 35 33 (.force 47 63 (.force 42 37 (.force 38 46 (.fork 41 44 60))))),
    (0x8ca0840000200000, .force 7 11 (.force 37 52 (.force 33 35 (.fork 41 45 60)))),
    (0x2000000000, .force 63 47 (.force 43 23 (.force 35 33 (.force 41 60 (.force 44 38 (.fork 40 36 42))))))]
    [18, 19, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_246001002_2000222000202000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_246001002_2000222020200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_246001002_2020222000200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_246001002_2000222000200020,
     True.intro⟩

public theorem win_180408008_9000400010001 : Winning 28 0x180408008 0x9000400010001 :=
  nodePacked 17 1 false
    [(0x73407bda7f9c7776, .force 7 11 (.force 47 63 (.fork 37 42 52))),
    (0xcb0042000000880, .force 63 47 (.force 23 43 (.force 21 20 (.force 25 29 (.fork 19 27 28))))),
    (0x8000000000200000, .force 7 11 (.force 37 52 (.force 60 41 (.force 30 45 (.force 28 29 (.force 12 44 (.force 13 14 (.fork 25 19 49)))))))),
    (0x800000000000, .force 7 11 (.force 37 52 (.force 60 41 (.force 30 45 (.force 28 29 (.force 19 25 (.force 23 27 (.force 21 20 (.force 5 53 (.force 4 6 (.fork 55 38 39)))))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180428008_b000400010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180428008_d000400010001,
     True.intro⟩

public theorem win_180408008_b000000010001 : Winning 28 0x180408008 0xb000000010001 :=
  nodePacked 50 1 false
    [(0x73407bda7f9c7776, .force 47 63 (.force 7 11 (.fork 37 42 52))),
    (0x8cb0840000200880, .force 60 41 (.force 30 45 (.force 26 18 (.force 28 29 (.force 14 38 (.fork 12 13 44)))))),
    (0x2000000000, .force 63 47 (.force 60 41 (.force 62 61 (.force 42 2 (.force 58 54 (.force 26 10 (.fork 30 18 45)))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_246001020_2020222000200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_246001020_20222000200002,
     True.intro⟩

public theorem win_180408008_d000000010001 : Winning 28 0x180408008 0xd000000010001 :=
  nodePacked 49 1 false
    [(0x73407bda7f9c7776, .force 7 11 (.force 47 63 (.fork 37 42 52))),
    (0x8cb0040000200880, .force 60 41 (.force 30 45 (.force 28 29 (.force 25 19 (.force 12 44 (.fork 13 14 37)))))),
    (0x2000000000, .force 63 47 (.force 23 43 (.force 19 27 (.force 28 25 (.force 30 29 (.fork 60 41 45)))))),
    (0x800000000000, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.force 28 29 (.fork 25 13 19))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248200001_74c0000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248200001_17440000,
     True.intro⟩

public theorem win_182400008_1000000090005 : Winning 28 0x182400008 0x1000000090005 :=
  nodePacked 37 1 false
    [(0x6eee7bde7db07772, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x8000840000008880, .force 13 49 (.force 41 60 (.force 9 57 (.force 45 33 (.force 61 29 (.fork 1 5 21)))))),
    (0x1110000000000000, .force 47 42 (.force 63 15 (.force 43 23 (.force 39 35 (.force 38 36 (.force 6 54 (.fork 12 9 51)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400008_10000000b0005,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400008_10000000d0005,
     True.intro⟩

public theorem win_182400008_1000020090001 : Winning 28 0x182400008 0x1000020090001 :=
  nodePacked 37 1 false
    [(0x6eee7bde5db07776, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x8880, .force 41 60 (.force 49 13 (.force 57 9 (.force 61 53 (.force 1 21 (.fork 33 17 45)))))),
    (0x8000840000000000, .force 7 52 (.force 13 49 (.force 15 11 (.force 12 14 (.force 6 9 (.fork 38 51 54)))))),
    (0x1110000000000000, .force 47 42 (.force 63 15 (.force 43 23 (.force 39 35 (.force 38 36 (.force 6 54 (.fork 12 9 51)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400008_10000200b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400008_10000200d0001,
     True.intro⟩

public theorem win_182420000_9000000090001 : Winning 28 0x182420000 0x9000000090001 :=
  nodePacked 37 1 false
    [(0x2200020200042002, .force 7 52 (.force 21 29 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddd4fdd45d90dfd4, .force 49 13 (.force 1 33 (.force 21 29 (.force 61 41 (.fork 53 5 57))))),
    (0x20, .force 42 47 (.force 49 13 (.force 62 2 (.force 29 21 (.force 30 28 (.force 46 14 (.force 34 38 (.fork 33 1 35)))))))),
    (0x20000000200000, .force 49 13 (.force 42 47 (.force 33 1 (.force 35 34 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))),
    (0x20000000, .force 49 13 (.force 33 1 (.force 35 34 (.force 47 42 (.force 39 43 (.force 38 36 (.fork 41 44 45)))))))]
    [3, 35, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420000_9000000090009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420000_9000800090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420000_b000000090001,
     True.intro⟩

public theorem win_182420000_9000000210001 : Winning 28 0x182420000 0x9000000210001 :=
  nodePacked 42 1 false
    [(0x4600000002, .force 28 19 (.force 30 29 (.force 47 37 (.force 15 63 (.force 45 60 (.force 46 44 (.fork 62 2 14))))))),
    (0x40082000002c, .force 59 8 (.force 19 28 (.force 27 23 (.force 24 26 (.force 43 11 (.force 41 40 (.force 37 47 (.force 49 13 (.fork 33 1 45))))))))),
    (0xdff000805d9cddd0, .force 37 47 (.force 49 13 (.force 33 1 (.force 35 34 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))),
    (0x2000bb3000002200, .force 62 2 (.force 28 19 (.force 30 29 (.force 26 18 (.force 58 10 (.force 50 54 (.fork 14 38 46)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2182440000_100000401000d,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2182440000_100000401000b,
     True.intro⟩

public theorem win_182420000_9000020010001 : Winning 28 0x182420000 0x9000020010001 :=
  nodePacked 37 1 false
    [(0x6600735644047f76, .force 7 52 (.force 19 28 (.force 23 27 (.force 39 55 (.force 47 42 (.force 43 35 (.fork 63 3 15))))))),
    (0x8000008800200008, .force 42 47 (.force 49 13 (.force 59 8 (.force 19 28 (.force 27 23 (.force 43 11 (.force 41 40 (.fork 33 1 45)))))))),
    (0x19f4000018988080, .force 49 13 (.force 33 1 (.force 35 34 (.force 47 42 (.force 39 43 (.force 38 36 (.fork 41 44 45))))))),
    (0x1000000, .force 42 47 (.force 49 13 (.force 59 8 (.force 33 1 (.force 34 35 (.force 38 46 (.force 2 62 (.force 50 18 (.force 6 54 (.fork 14 10 26)))))))))),
    (0x8c0000000000, .force 7 52 (.force 19 28 (.force 23 27 (.force 39 55 (.force 38 36 (.force 49 13 (.force 33 1 (.force 35 34 (.fork 41 44 45)))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420000_b000020010001,
     True.intro⟩

public theorem win_182420000_b000000010001 : Winning 28 0x182420000 0xb000000010001 :=
  nodePacked 50 1 false
    [(0xfff0fffe4404fffe, .force 19 28 (.force 21 29 (.fork 23 20 27))),
    (0x80000, .force 29 21 (.force 30 28 (.force 26 18 (.force 14 38 (.force 62 46 (.force 42 2 (.fork 58 10 54))))))),
    (0x9b00000, .force 28 19 (.force 30 29 (.force 26 18 (.force 14 38 (.force 62 46 (.force 58 54 (.fork 42 2 10)))))))]
    [28, 29] (by decide +kernel)
    ⟨moveForcesPacked 21 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_186440002_100005001000d),
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182440002_100004001000d,
     True.intro⟩

public theorem win_182420000_d000000010001 : Winning 28 0x182420000 0xd000000010001 :=
  nodePacked 49 1 false
    [(0x7ff0fbfe0d94fffe, .force 29 21 (.fork 28 19 30)),
    (0x8000000050280000, .force 33 1 (.force 35 34 (.force 37 13 (.force 42 47 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))),
    (0x20000000, .force 19 28 (.force 23 27 (.force 1 33 (.force 13 37 (.force 9 5 (.force 41 57 (.fork 21 20 61))))))),
    (0x40000000000, .force 19 28 (.force 23 27 (.force 1 33 (.force 13 37 (.force 9 5 (.force 41 57 (.fork 21 20 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182600000_842004000400 : Winning 28 0x182600000 0x842004000400 :=
  nodePacked 58 0 false
    [(0x88ee08ce089508ef, .force 28 19 (.fork 29 17 30)),
    (0x7310731061027310, .force 19 28 (.fork 23 20 27)),
    (0x80000, .force 20 23 (.force 29 17 (.force 28 30 (.force 16 24 (.force 48 0 (.force 63 53 (.force 12 46 (.force 44 60 (.force 36 40 (.force 4 52 (.fork 38 51 55))))))))))),
    (0x10000000, .force 17 29 (.force 23 20 (.force 19 27 (.force 16 18 (.force 48 0 (.force 63 53 (.force 3 43 (.force 35 51 (.force 33 34 (.force 1 49 (.fork 41 60 61)))))))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_186400020_8020842000200000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_186400020_20842000200001,
     True.intro⟩

end TicTacToe.Qubic
