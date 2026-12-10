module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2080a8_d000000000400800 : Winning 28 0x2080a8 0xd000000000400800 :=
  nodePacked 61 0 false
    [(0x100020004000403, .force 37 53 (.force 4 6 (.force 38 55 (.force 39 36 (.force 51 27 (.force 35 19 (.force 25 12 (.force 13 49 (.fork 29 17 45))))))))),
    (0xefff9fffb9f7350, .force 1 41 (.fork 0 2 10))]
    [2, 42] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_581011_8104800000108,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_581011_8024800000108,
     True.intro⟩

public theorem win_2080c8_2000c01800 : Winning 28 0x2080c8 0x2000c01800 :=
  nodePacked 0 1 false
    [(0xffffffdfff1f6306, .fork 5 4 10),
    (0x10, .force 2 1 (.fork 10 5 14)),
    (0x20, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))),
    (0x400, .force 4 5 (.force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 51 19 (.fork 34 17 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080c8_1000004000400810 : Winning 28 0x2080c8 0x1000004000400810 :=
  nodePacked 63 0 false
    [(0x440400004427, .force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))),
    (0x6fffbbbbff9f3300, .force 0 42 (.force 2 1 (.fork 10 5 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080c8_1000004000400820 : Winning 28 0x2080c8 0x1000004000400820 :=
  nodePacked 63 0 false
    [(0x6777773f77177717, .force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))),
    (0x888888088880000, .force 0 42 (.force 2 1 (.force 14 10 (.fork 12 9 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_200000010a2 : Winning 28 0x208209 0x200000010a2 :=
  nodePacked 51 2 false
    [(0x7ff7717777576d04, .force 35 19 (.force 63 42 (.force 43 23 (.fork 39 27 47)))),
    (0x880080000, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.force 27 39 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 4 14))))))))),
    (0x80008c8008800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_220020002021,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_2000020020002021,
     True.intro⟩

public theorem win_208209_20000001482 : Winning 28 0x208209 0x20000001482 :=
  nodePacked 48 2 false
    [(0xfffefdde7bde6974, .force 16 32 (.fork 26 31 37)),
    (0x180010000, .force 37 26 (.force 53 5 (.fork 63 42 58))),
    (0x2004000000, .force 63 42 (.force 58 53 (.force 33 18 (.force 32 16 (.force 47 31 (.force 43 23 (.fork 35 34 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20004080802 : Winning 28 0x208209 0x20004080802 :=
  nodePacked 56 2 false
    [(0x7677b9bbf9d564a4, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x888004402020110, .force 12 6 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))),
    (0x1040, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 57 59 (.force 61 49 (.force 60 62 (.force 51 54 (.force 17 34 (.force 45 30 (.fork 29 13 25))))))))))),
    (0x440000000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 12 6 (.force 5 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.fork 39 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20004800802 : Winning 28 0x208209 0x20004800802 :=
  nodePacked 56 2 false
    [(0x7677f1bbd15d6404, .force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8880044020201b0, .force 12 6 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))),
    (0x1040, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 57 59 (.force 61 49 (.force 60 62 (.force 51 54 (.force 17 34 (.force 45 30 (.fork 29 13 25))))))))))),
    (0xc0028000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 12 6 (.force 5 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.fork 39 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20044000802 : Winning 28 0x208209 0x20044000802 :=
  nodePacked 56 2 false
    [(0x6afff0ffb00b6004, .force 12 6 (.force 8 4 (.force 63 42 (.force 40 24 (.force 20 60 (.fork 23 22 43)))))),
    (0x2001150, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 59 57 (.force 51 55 (.force 27 39 (.force 19 35 (.fork 31 23 47))))))))),
    (0x14000900099004a0, .force 12 6 (.force 14 13 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0x40000000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 12 6 (.force 5 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.fork 39 27 36)))))))]
    [18, 22] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_1000001040888,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_1000001048088,
     True.intro⟩

public theorem win_208209_20080001402 : Winning 28 0x208209 0x20080001402 :=
  nodePacked 51 2 false
    [(0x7777f17f775f6174, .force 11 7 (.force 27 39 (.force 43 59 (.fork 63 23 42)))),
    (0x880040000800880, .force 17 34 (.force 25 29 (.force 27 39 (.force 19 35 (.force 16 18 (.force 28 22 (.fork 24 20 26))))))),
    (0x88008000000, .force 17 34 (.force 25 29 (.force 11 7 (.force 19 35 (.force 18 16 (.force 22 28 (.force 30 26 (.force 60 45 (.fork 20 23 40))))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 39 27 (.force 7 11 (.force 23 55 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20084000802 : Winning 28 0x208209 0x20084000802 :=
  nodePacked 56 2 false
    [(0x7677b9bb79dd64a4, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x80000000001010, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 57 59 (.force 61 49 (.force 60 62 (.force 51 54 (.force 17 34 (.force 45 30 (.fork 29 13 25))))))))))),
    (0x8004002000040, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 60 52 (.force 40 20 (.force 24 8 (.fork 36 12 44))))))))),
    (0x8800000000020100, .force 5 10 (.force 6 12 (.force 4 7 (.force 53 37 (.force 55 38 (.force 52 54 (.force 60 48 (.fork 20 36 40)))))))),
    (0x440400000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20200020042 : Winning 28 0x208209 0x20200020042 :=
  nodePacked 49 2 false
    [(0xfffdddddffdd7004, .force 11 7 (.fork 10 5 8)),
    (0xdb0, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 13 (.force 27 24 (.fork 23 19 43)))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206280001_b000010020002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206280001_e000010020002,
     True.intro⟩

public theorem win_208209_20200021002 : Winning 28 0x208209 0x20200021002 :=
  nodePacked 49 2 false
    [(0xfffdddddffdd6054, .force 11 7 (.fork 10 5 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206280001_b000000420002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206280001_e000000420002,
     True.intro⟩

public theorem win_208209_20804000802 : Winning 28 0x208209 0x20804000802 :=
  nodePacked 56 2 false
    [(0x7677a9b3f9dd64a4, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x888000402020110, .force 12 6 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))),
    (0x1040, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 57 59 (.force 61 49 (.force 60 62 (.force 51 54 (.force 17 34 (.force 45 30 (.fork 29 13 25))))))))))),
    (0x440000000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 12 6 (.force 5 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.fork 39 27 36)))))))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_8401000001040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_421000001040008,
     True.intro⟩

public theorem win_208209_21004000802 : Winning 28 0x208209 0x21004000802 :=
  nodePacked 56 2 false
    [(0x6aeff0eff00f6004, .force 12 6 (.force 8 4 (.force 63 42 (.force 40 24 (.force 20 60 (.fork 23 22 43)))))),
    (0x2000150, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 59 57 (.force 51 55 (.force 43 23 (.force 47 31 (.fork 35 19 39))))))))),
    (0x1410090009d004a0, .force 12 6 (.force 14 13 (.force 4 8 (.force 42 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))),
    (0x1000, .force 5 10 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 60 52 (.force 30 45 (.force 20 40 (.force 22 23 (.force 62 2 (.force 33 18 (.force 34 35 (.fork 46 14 38))))))))))))),
    (0x40000000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 5 10 (.force 53 37 (.force 40 24 (.force 60 20 (.force 52 48 (.force 54 55 (.force 51 57 (.force 17 34 (.fork 25 29 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_22000000842 : Winning 28 0x208209 0x22000000842 :=
  nodePacked 12 2 false
    [(0x76779999f9dd64a4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888004400020110, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))),
    (0x400002000000, .force 4 8 (.force 10 5 (.force 38 55 (.force 42 63 (.force 26 58 (.fork 14 13 50)))))),
    (0x40000000000, .force 4 8 (.force 5 10 (.force 14 13 (.force 38 55 (.force 25 51 (.force 29 17 (.force 26 50 (.force 31 16 (.fork 63 46 47))))))))),
    (0x8000000000000000, .force 4 8 (.force 5 10 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51)))))))))]
    [26, 33, 45, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209049_6004004210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209049_7000004210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209049_e000004210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209049_4006000004210,
     True.intro⟩

public theorem win_208209_22000000860 : Winning 28 0x208209 0x22000000860 :=
  nodePacked 4 1 false
    [(0x7e759999f9dd4486, .force 12 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x2000100, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 20 23 (.force 34 46 (.force 18 50 (.force 60 40 (.fork 30 26 45))))))))),
    (0x2000000003000, .force 1 2 (.force 55 38 (.force 63 42 (.force 43 23 (.force 47 31 (.force 51 59 (.fork 35 19 39))))))),
    (0x88004400020000, .force 12 8 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0x8000400000000000, .force 2 1 (.force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.fork 14 13 26)))))))]
    [26, 33, 45, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208219_22004000860,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208219_22200000860,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208219_222000000860,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208219_100022000000860,
     True.intro⟩

public theorem win_208209_22004000820 : Winning 28 0x208209 0x22004000820 :=
  nodePacked 56 1 false
    [(0x76779999f9dd6486, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x4400001050, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 48 52 (.force 16 32 (.force 28 24 (.force 25 19 (.force 29 17 (.fork 30 31 45))))))))))),
    (0x888000002020100, .force 12 6 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x40000000000, .force 12 6 (.force 13 14 (.force 2 1 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 46 47))))))))))),
    (0x8000400000000000, .force 12 6 (.force 1 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_1101000010040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_1011000010040008,
     True.intro⟩

public theorem win_208209_22200000042 : Winning 28 0x208209 0x22200000042 :=
  nodePacked 45 2 false
    [(0xfffdddddffdd7004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 30 60 (.force 63 42 (.force 47 31 (.force 46 44 (.force 12 29 (.fork 14 13 62))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009028_222020002400,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009028_2000222000002400,
     True.intro⟩

public theorem win_208209_22200000820 : Winning 28 0x208209 0x22200000820 :=
  nodePacked 45 1 false
    [(0x6eefd0ddbb0b7556, .force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x90100d0040d40080, .force 12 6 (.force 4 8 (.force 13 14 (.force 2 1 (.force 29 61 (.force 38 55 (.fork 25 17 51)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009028_222000400280,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009028_10222000000280,
     True.intro⟩

public theorem win_208209_22200001002 : Winning 28 0x208209 0x22200001002 :=
  nodePacked 45 2 false
    [(0xfffdddddffdd6054, .force 10 5 (.fork 11 7 8)),
    (0xd20, .force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x80, .force 10 5 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 8 59)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009028_222020002001,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009028_2000222000002001,
     True.intro⟩

public theorem win_208209_24000400042 : Winning 28 0x208209 0x24000400042 :=
  nodePacked 54 2 false
    [(0xffbfedb7ff9f7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))]
    [5, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_182600008_8001000000890001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_182600008_8021000000810001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_182600008_8401000000810001,
     True.intro⟩

public theorem win_208209_24002001002 : Winning 28 0x208209 0x24002001002 :=
  nodePacked 51 2 false
    [(0xfff7edb7fddf6054, .force 11 7 (.fork 10 5 8)),
    (0x100000000da0, .force 35 19 (.force 39 27 (.force 43 47 (.fork 63 23 42))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_1000020000100029,
     True.intro⟩

public theorem win_208209_24004000802 : Winning 28 0x208209 0x24004000802 :=
  nodePacked 56 2 false
    [(0x40000000403044, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 59 57 (.force 51 55 (.force 47 31 (.force 35 19 (.fork 43 23 39))))))))),
    (0xabb00b31b9f01b0, .force 12 6 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))),
    (0x4000c0000000400, .force 12 6 (.force 8 4 (.force 14 13 (.force 40 24 (.force 60 20 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))))),
    (0x7000e104e0000000, .force 12 6 (.force 8 4 (.force 5 10 (.force 42 63 (.force 25 59 (.force 37 53 (.fork 13 14 49))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 14 13 (.force 5 10 (.force 48 36 (.force 52 60 (.force 37 53 (.force 22 7 (.force 20 23 (.fork 16 28 32)))))))))))]
    [14, 35, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_8001000001840008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_8401000001040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_8021000001040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_8001080001040008,
     True.intro⟩

public theorem win_208209_24800000042 : Winning 28 0x208209 0x24800000042 :=
  nodePacked 44 2 false
    [(0xffbfedb7ff9f7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409028_842004000480,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409028_400842000000480,
     True.intro⟩

public theorem win_208209_24800000402 : Winning 28 0x208209 0x24800000402 :=
  nodePacked 44 2 false
    [(0x7bff00915bdf69b4, .force 63 42 (.force 47 31 (.force 46 45 (.fork 12 6 29)))),
    (0x1040, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x400012604000000, .force 12 6 (.force 60 28 (.force 45 30 (.force 46 47 (.fork 63 29 42))))),
    (0x8000ec00a0000000, .force 12 6 (.force 8 4 (.force 14 13 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_24800000802 : Winning 28 0x208209 0x24800000802 :=
  nodePacked 44 2 false
    [(0x7ebf00b75b9f65b4, .force 12 6 (.force 63 42 (.force 46 29 (.fork 47 31 45)))),
    (0x40e90020401040, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x8000040080000000, .force 12 6 (.force 14 13 (.force 60 28 (.force 8 4 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409028_842002002080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409028_2842000002080,
     True.intro⟩

public theorem win_208209_24800001002 : Winning 28 0x208209 0x24800001002 :=
  nodePacked 44 2 false
    [(0xfff7edb7fddf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409028_842000200081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409028_8000842000000081,
     True.intro⟩

public theorem win_208209_28004000802 : Winning 28 0x208209 0x28004000802 :=
  nodePacked 56 2 false
    [(0x7677b93bf95d6424, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x2800190, .force 12 6 (.force 13 14 (.force 63 42 (.force 29 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x1040, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 57 59 (.force 61 49 (.force 60 62 (.force 51 54 (.force 17 34 (.force 45 30 (.fork 29 13 25))))))))))),
    (0x888404400020000, .force 12 6 (.force 8 4 (.force 63 42 (.force 40 24 (.force 20 60 (.fork 23 22 43)))))),
    (0x40000000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 5 10 (.force 48 36 (.force 18 33 (.force 32 16 (.force 37 53 (.force 42 47 (.force 25 59 (.fork 13 14 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_40000d00004 : Winning 28 0x208209 0x40000d00004 :=
  nodePacked 62 1 false
    [(0xbffffbffff0f7052, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 30 46 (.force 60 45 (.force 61 63 (.force 44 28 (.force 41 1 (.force 25 57 (.fork 38 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_60000001022 : Winning 28 0x208209 0x60000001022 :=
  nodePacked 51 2 false
    [(0x76777077f3576554, .force 35 19 (.force 7 11 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x8980808008800880, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x4000000, .force 35 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_1020100002021,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_1020000012021,
     True.intro⟩

public theorem win_208209_60000001082 : Winning 28 0x208209 0x60000001082 :=
  nodePacked 51 2 false
    [(0xfbd6f0d0fbd06954, .force 35 19 (.force 5 10 (.force 37 53 (.force 34 17 (.force 33 32 (.fork 48 18 26)))))),
    (0x800080420, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x421002704070000, .force 19 35 (.force 10 5 (.force 11 8 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_1020120000021,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_1020020010021,
     True.intro⟩

public theorem win_208209_60000001402 : Winning 28 0x208209 0x60000001402 :=
  nodePacked 43 2 false
    [(0x73f7613773576174, .force 63 23 (.force 47 31 (.force 11 7 (.force 39 35 (.fork 27 51 59))))),
    (0x808900888080000, .force 7 11 (.force 23 63 (.force 22 20 (.force 37 52 (.force 5 53 (.force 55 39 (.fork 4 6 38))))))),
    (0xc000000000, .force 11 7 (.force 27 59 (.force 23 63 (.force 31 19 (.force 22 20 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0x8000000000000000, .force 11 7 (.force 27 59 (.force 51 39 (.force 19 35 (.force 17 34 (.force 16 18 (.fork 31 23 26)))))))]
    [7, 11, 23, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008209_22000001824,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008209_22000001822,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008209_22000041820,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008209_22000201820,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008209_20022000001820,
     True.intro⟩

public theorem win_208209_70000001002 : Winning 28 0x208209 0x70000001002 :=
  nodePacked 43 2 false
    [(0xfffff0ffffdf6054, .force 11 7 (.fork 10 5 8)),
    (0x420, .force 11 7 (.force 27 59 (.force 39 51 (.force 63 23 (.fork 47 31 35))))),
    (0x980, .force 5 10 (.force 37 53 (.force 63 23 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_70000002002 : Winning 28 0x208209 0x70000002002 :=
  nodePacked 43 2 false
    [(0xfffff0ffffdf5054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 12 6 (.force 63 23 (.force 29 46 (.force 25 17 (.force 47 31 (.force 39 35 (.fork 51 27 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_70000004002 : Winning 28 0x208209 0x70000004002 :=
  nodePacked 43 2 false
    [(0xfffff0ffffdf3054, .force 11 7 (.fork 10 5 8)),
    (0x420, .force 11 7 (.force 27 59 (.force 23 63 (.force 51 39 (.fork 19 31 35))))),
    (0x980, .force 63 23 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_70010000002 : Winning 28 0x208209 0x70010000002 :=
  nodePacked 43 2 false
    [(0xfffff0ffefdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 63 23 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_70020000002 : Winning 28 0x208209 0x70020000002 :=
  nodePacked 43 2 false
    [(0xfffff0ffdfdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 63 23 (.force 31 47 (.force 26 16 (.force 38 50 (.force 25 51 (.force 24 27 (.fork 48 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_e0000001002 : Winning 28 0x208209 0xe0000001002 :=
  nodePacked 40 2 false
    [(0xfffff0ffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x20, .force 11 7 (.force 8 10 (.force 60 20 (.force 56 24 (.force 48 52 (.force 16 32 (.fork 26 31 37))))))),
    (0x880, .force 5 10 (.force 20 60 (.force 22 23 (.force 37 53 (.force 26 48 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25))))))))),
    (0x500, .force 20 60 (.force 22 23 (.force 7 11 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 5 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_e0000002002 : Winning 28 0x208209 0xe0000002002 :=
  nodePacked 40 2 false
    [(0xfffff0ffffdf5054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 60 20 (.force 45 30 (.force 12 6 (.force 44 28 (.force 32 36 (.force 16 48 (.force 47 46 (.fork 31 26 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_e0000004002 : Winning 28 0x208209 0xe0000004002 :=
  nodePacked 40 2 false
    [(0xfffff0ffffdf3054, .force 10 5 (.fork 11 7 8)),
    (0x20, .force 6 12 (.force 20 60 (.force 22 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 11 37))))))),
    (0x80, .force 10 5 (.force 8 11 (.fork 12 4 6))),
    (0x500, .force 6 12 (.force 20 60 (.force 22 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 11))))))),
    (0x800, .force 6 12 (.force 20 60 (.force 22 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_e0010000002 : Winning 28 0x208209 0xe0010000002 :=
  nodePacked 40 2 false
    [(0xfffff0ffefdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 14 13 (.force 20 60 (.force 4 8 (.force 36 52 (.force 32 44 (.fork 48 16 24))))))),
    (0x100, .force 5 10 (.force 6 12 (.fork 7 4 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_e0020000002 : Winning 28 0x208209 0xe0020000002 :=
  nodePacked 40 2 false
    [(0xfffff0ffdfdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x100, .force 5 10 (.force 6 12 (.fork 7 4 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_120004000802 : Winning 28 0x208209 0x120004000802 :=
  nodePacked 56 2 false
    [(0x6ebfe0b7b00b6404, .force 12 6 (.force 8 4 (.force 40 24 (.force 20 60 (.force 23 22 (.fork 63 42 43)))))),
    (0x40000003001150, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 59 57 (.force 51 55 (.force 43 23 (.force 47 31 (.fork 35 19 39))))))))),
    (0x40008000020, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 52 20 60))))))))),
    (0x9000090040d40080, .force 12 6 (.force 5 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.fork 39 27 36)))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_421000001040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206411000_8021000001040008,
     True.intro⟩

public theorem win_208209_120010001002 : Winning 28 0x208209 0x120010001002 :=
  nodePacked 60 2 false
    [(0xefffedb7efdf6054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 20 40 (.force 23 22 (.fork 63 42 43)))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006410008_421000000240020,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006410008_8021000000240020,
     True.intro⟩

public theorem win_208209_120800000042 : Winning 28 0x208209 0x120800000042 :=
  nodePacked 38 2 false
    [(0xffffedb7ffdf7004, .force 11 7 (.fork 10 5 8)),
    (0xdb0, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 39 36 (.force 27 51 (.fork 23 19 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_120800000402 : Winning 28 0x208209 0x120800000402 :=
  nodePacked 38 2 false
    [(0xff7fedb7ffdf68a4, .force 4 55 (.fork 12 6 8)),
    (0x80000000001150, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_120800000802 : Winning 28 0x208209 0x120800000802 :=
  nodePacked 38 2 false
    [(0xfe7fedb7fbdf64a4, .force 4 55 (.fork 12 6 8)),
    (0x80000000001150, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401409_840102000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401409_800840100000104,
     True.intro⟩

public theorem win_208209_120800001002 : Winning 28 0x208209 0x120800001002 :=
  nodePacked 38 2 false
    [(0xefffedb7efdf6054, .force 11 7 (.fork 10 5 8)),
    (0x520, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43)))),
    (0x880, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401409_840180008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401409_8000840100008004,
     True.intro⟩

public theorem win_208209_124000000042 : Winning 28 0x208209 0x124000000042 :=
  nodePacked 35 2 false
    [(0xffbfedb7ff9f7004, .force 11 7 (.fork 10 5 8)),
    (0xdb0, .force 63 42 (.force 43 23 (.fork 47 31 39)))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_842000200024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_20842000000024,
     True.intro⟩

public theorem win_208209_124000000402 : Winning 28 0x208209 0x124000000402 :=
  nodePacked 35 2 false
    [(0x7bff21337b5f79f4, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0x400888084800000, .force 12 6 (.force 51 19 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0x8000440400000000, .force 7 11 (.force 6 12 (.force 5 4 (.force 37 53 (.force 22 52 (.force 51 19 (.force 39 27 (.fork 23 20 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_124000000802 : Winning 28 0x208209 0x124000000802 :=
  nodePacked 35 2 false
    [(0x7eff21337b5f75f4, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0x8000cc8080800000, .force 6 12 (.force 5 10 (.force 37 53 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 48 18 26))))))),
    (0x400000000, .force 51 19 (.force 39 27 (.force 43 47 (.fork 63 23 42))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_842002000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_800842000000104,
     True.intro⟩

public theorem win_208209_124000001002 : Winning 28 0x208209 0x124000001002 :=
  nodePacked 35 2 false
    [(0xeff7edb7eddf6054, .force 11 7 (.fork 10 5 8)),
    (0x2000da0, .force 51 19 (.force 39 27 (.force 43 47 (.fork 63 23 42))))]
    [28, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_842080008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_1842000008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100401409_8000842000008004,
     True.intro⟩

public theorem win_208209_220200000042 : Winning 28 0x208209 0x220200000042 :=
  nodePacked 37 2 false
    [(0xffddddddffdd7994, .fork 5 10 53),
    (0x20000000000420, .force 26 48 (.force 31 16 (.fork 63 42 47)))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000208049_8000d00280,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000208049_80000000d00280,
     True.intro⟩

public theorem win_208209_222000000042 : Winning 28 0x208209 0x222000000042 :=
  nodePacked 33 2 false
    [(0xffffddddffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x5b0, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x800, .force 42 63 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 10 5 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_222000000820 : Winning 28 0x208209 0x222000000820 :=
  nodePacked 33 1 false
    [(0x2000002022006, .force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 32 34 (.fork 48 16 18)))))),
    (0xfef4ddd1f9d055d0, .force 18 48 (.force 1 2 (.force 17 49 (.force 51 34 (.fork 19 16 35))))),
    (0x9000c000d0000, .force 1 2 (.force 12 6 (.force 17 49 (.force 63 42 (.fork 29 25 46)))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208209_222004000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208209_100222000000820,
     True.intro⟩

public theorem win_208209_222000001002 : Winning 28 0x208209 0x222000001002 :=
  nodePacked 33 2 false
    [(0xffffddddffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x5a0, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x800, .force 48 18 (.force 10 5 (.force 16 32 (.force 26 31 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_1020001001002 : Winning 28 0x208209 0x1020001001002 :=
  nodePacked 36 2 false
    [(0xfffefdeffedf6054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 37 (.force 55 4 (.fork 51 27 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_1021000001002 : Winning 28 0x208209 0x1021000001002 :=
  nodePacked 24 2 false
    [(0xfffefdeffedf6054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 23 19 43))))),
    (0x100, .force 63 42 (.force 31 47 (.force 16 26 (.force 20 28 (.fork 23 22 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2020000020042 : Winning 28 0x208209 0x2020000020042 :=
  nodePacked 33 2 false
    [(0xfffdfdfdffdd7004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 48 18 (.force 16 32 (.fork 26 31 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2020000021002 : Winning 28 0x208209 0x2020000021002 :=
  nodePacked 33 2 false
    [(0xfffdfdfdffdd6054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 48 18 (.force 16 32 (.fork 26 31 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2020200000042 : Winning 28 0x208209 0x2020200000042 :=
  nodePacked 17 2 false
    [(0xfffdddddffdd7004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 51 34 (.force 27 39 (.force 63 42 (.force 31 47 (.fork 19 23 35)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228209_2022200000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228209_2220200000042,
     True.intro⟩

public theorem win_208209_8004000001012 : Winning 28 0x208209 0x8004000001012 :=
  nodePacked 25 2 false
    [(0xfff7ffbffddf6004, .force 10 5 (.fork 11 7 8)),
    (0xde0, .force 63 42 (.force 23 43 (.force 41 57 (.fork 22 20 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_8020002001002 : Winning 28 0x208209 0x8020002001002 :=
  nodePacked 38 2 false
    [(0xfff7fdbffddf6054, .force 11 7 (.fork 10 5 8)),
    (0x520, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43)))),
    (0x880, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
